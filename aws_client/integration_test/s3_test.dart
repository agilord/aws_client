import 'dart:convert';
import 'dart:typed_data';

import 'package:aws_client/s3.dart';
import 'package:http/http.dart' show ByteStream;
import 'package:test/test.dart';

import 'harness.dart';

void main() {
  late S3 s3;
  late String bucket;

  setUp(() async {
    // LocalStack needs path-style addressing; the default is virtual-host.
    s3 = S3(
      region: testRegion,
      credentials: testCredentials,
      endpointUrl: testEndpoint,
      forcePathStyle: true,
    );
    bucket = uniqueName();
    await s3.createBucket(bucket: bucket);
  });
  tearDown(() => s3.close());

  Future<String> text(Stream<List<int>>? body) =>
      utf8.decoder.bind(body!).join();

  Future<void> putText(String key, String body, {String? contentType}) =>
      s3.putObject(
        bucket: bucket,
        key: key,
        body: Stream.value(utf8.encode(body)),
        contentType: contentType,
      );

  test('put then get object, with content-type and list round-trip', () async {
    await putText('folder/object.txt', 'rest-xml-payload',
        contentType: 'text/plain');

    final got = await s3.getObject(bucket: bucket, key: 'folder/object.txt');
    expect(await text(got.body), equals('rest-xml-payload'));
    expect(got.contentType, contains('text/plain'));

    expectRecent(got.lastModified);

    final listed = await s3.listObjectsV2(bucket: bucket);
    final keys = (listed.contents ?? []).map((o) => o.key);
    expect(keys, contains('folder/object.txt'));
  });

  test('a body of known length is sent as it is read', () async {
    final chunks = [
      for (var i = 0; i < 4; i++)
        Uint8List(256 * 1024)..fillRange(0, 256 * 1024, 0x30 + i),
    ];
    final length = chunks.fold(0, (sum, c) => sum + c.length);
    var read = 0;
    await s3.putObject(
      bucket: bucket,
      key: 'streamed.bin',
      body: Stream.fromIterable(chunks).map((c) {
        read += c.length;
        return c;
      }),
      contentLength: length,
    );
    expect(read, equals(length));

    final got = await s3.getObject(bucket: bucket, key: 'streamed.bin');
    final bytes = await ByteStream(got.body!).toBytes();
    expect(bytes, equals(chunks.expand((c) => c).toList()));
  });

  test('copy an object, then head the copy', () async {
    await putText('source.txt', 'original');

    final copied = await s3.copyObject(
      bucket: bucket,
      key: 'copy.txt',
      copySource: '$bucket/source.txt',
    );
    expect(copied.copyObjectResult?.eTag, isNotNull);

    final head = await s3.headObject(bucket: bucket, key: 'copy.txt');
    expect(head.contentLength, equals('original'.length));
    expect(head.eTag, isNotNull);
  });

  test('custom object metadata round-trips through headers', () async {
    await s3.putObject(
      bucket: bucket,
      key: 'tagged.txt',
      body: Stream.value(utf8.encode('payload')),
      metadata: {'project': 'aws-client'},
    );

    final head = await s3.headObject(bucket: bucket, key: 'tagged.txt');
    expect(head.metadata?['project'], equals('aws-client'));
  });

  test('batch delete removes multiple objects', () async {
    await putText('a.txt', 'a');
    await putText('b.txt', 'b');

    final deleted = await s3.deleteObjects(
      bucket: bucket,
      delete: Delete(
        objects: [
          ObjectIdentifier(key: 'a.txt'),
          ObjectIdentifier(key: 'b.txt'),
        ],
      ),
    );
    final deletedKeys = (deleted.deleted ?? []).map((o) => o.key);
    expect(deletedKeys, containsAll(['a.txt', 'b.txt']));

    final remaining = await s3.listObjectsV2(bucket: bucket);
    expect(remaining.contents ?? [], isEmpty);
  });

  test('multipart upload then download reassembles the object', () async {
    const key = 'multipart.bin';
    // S3 requires every part except the last to be at least 5 MiB.
    final part1 = Uint8List(5 * 1024 * 1024)
      ..fillRange(0, 5 * 1024 * 1024, 0x61);
    final part2 = Uint8List.fromList(utf8.encode('tail'));

    final upload = await s3.createMultipartUpload(bucket: bucket, key: key);
    final uploadId = upload.uploadId!;

    final partOne = await s3.uploadPart(
      bucket: bucket,
      key: key,
      uploadId: uploadId,
      partNumber: 1,
      body: Stream.value(part1),
      contentLength: part1.length,
    );
    final partTwo = await s3.uploadPart(
      bucket: bucket,
      key: key,
      uploadId: uploadId,
      partNumber: 2,
      body: Stream.value(part2),
      contentLength: part2.length,
    );

    await s3.completeMultipartUpload(
      bucket: bucket,
      key: key,
      uploadId: uploadId,
      multipartUpload: CompletedMultipartUpload(
        parts: [
          CompletedPart(partNumber: 1, eTag: partOne.eTag),
          CompletedPart(partNumber: 2, eTag: partTwo.eTag),
        ],
      ),
    );

    final got = await s3.getObject(bucket: bucket, key: key);
    final bytes = await ByteStream(got.body!).toBytes();
    expect(bytes.length, equals(part1.length + part2.length));
    expect(utf8.decode(bytes.sublist(part1.length)), equals('tail'));
  });

  test('object keys with XML-special characters survive batch delete',
      () async {
    const key = 'a & b < c > d.txt';
    await putText(key, 'data');

    final got = await s3.getObject(bucket: bucket, key: key);
    expect(await text(got.body), equals('data'));

    final deleted = await s3.deleteObjects(
      bucket: bucket,
      delete: Delete(objects: [ObjectIdentifier(key: key)]),
    );
    expect((deleted.deleted ?? []).map((o) => o.key), contains(key));
  });

  test('list objects paginates with a continuation token', () async {
    await putText('k1', '1');
    await putText('k2', '2');
    await putText('k3', '3');

    final firstPage = await s3.listObjectsV2(bucket: bucket, maxKeys: 2);
    expect(firstPage.contents, hasLength(2));
    expect(firstPage.isTruncated, isTrue);
    expect(firstPage.nextContinuationToken, isNotNull);

    final secondPage = await s3.listObjectsV2(
      bucket: bucket,
      continuationToken: firstPage.nextContinuationToken,
    );
    expect(secondPage.contents, hasLength(1));
    expect(secondPage.isTruncated, isFalse);
  });

  test('list buckets includes the created bucket', () async {
    final listed = await s3.listBuckets();
    final names = (listed.buckets ?? []).map((b) => b.name);
    expect(names, contains(bucket));
  });

  test('range GET returns only the requested byte slice', () async {
    await putText('ranged.txt', 'abcdefghij');

    final got = await s3.getObject(
      bucket: bucket,
      key: 'ranged.txt',
      range: 'bytes=2-5',
    );
    expect(await text(got.body), equals('cdef'));
  });

  test('object tagging round-trips through put and get', () async {
    await putText('tagged-object.txt', 'data');

    await s3.putObjectTagging(
      bucket: bucket,
      key: 'tagged-object.txt',
      tagging: Tagging(tagSet: [
        Tag(key: 'env', value: 'smoke'),
        Tag(key: 'team', value: 'aws-client'),
      ]),
    );

    final tags = await s3.getObjectTagging(
      bucket: bucket,
      key: 'tagged-object.txt',
    );
    final asMap = {for (final t in tags.tagSet) t.key: t.value};
    expect(asMap, equals({'env': 'smoke', 'team': 'aws-client'}));
  });

  test('bucket versioning status round-trips as an enum', () async {
    await s3.putBucketVersioning(
      bucket: bucket,
      versioningConfiguration:
          VersioningConfiguration(status: BucketVersioningStatus.enabled),
    );

    final got = await s3.getBucketVersioning(bucket: bucket);
    expect(got.status, equals(BucketVersioningStatus.enabled));

    await s3.putBucketVersioning(
      bucket: bucket,
      versioningConfiguration:
          VersioningConfiguration(status: BucketVersioningStatus.suspended),
    );
    final suspended = await s3.getBucketVersioning(bucket: bucket);
    expect(suspended.status, equals(BucketVersioningStatus.suspended));
  });

  test('storage class enum round-trips through put and head', () async {
    await s3.putObject(
      bucket: bucket,
      key: 'cold.txt',
      body: Stream.value(utf8.encode('archive me')),
      storageClass: StorageClass.standardIa,
    );

    final head = await s3.headObject(bucket: bucket, key: 'cold.txt');
    expect(head.storageClass, equals(StorageClass.standardIa));
  });

  test('object ACL exposes grant permission and grantee enums', () async {
    await putText('acl.txt', 'data');

    final acl = await s3.getObjectAcl(bucket: bucket, key: 'acl.txt');
    expect(acl.grants, isNotEmpty);
    for (final grant in acl.grants!) {
      expect(Permission.values, contains(grant.permission));
      expect(Type.values, contains(grant.grantee!.type));
    }
  });

  test('listObjectVersions reports versions after enabling versioning',
      () async {
    await s3.putBucketVersioning(
      bucket: bucket,
      versioningConfiguration:
          VersioningConfiguration(status: BucketVersioningStatus.enabled),
    );
    await putText('v.txt', 'one');
    await putText('v.txt', 'two');

    final versions = await s3.listObjectVersions(bucket: bucket);
    final forKey =
        (versions.versions ?? []).where((v) => v.key == 'v.txt').toList();
    expect(forKey.length, greaterThanOrEqualTo(2));
    expect(forKey.where((v) => v.isLatest == true), hasLength(1));
  });
}
