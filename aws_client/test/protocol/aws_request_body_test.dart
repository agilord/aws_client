import 'dart:async';
import 'dart:convert';

import 'package:aws_client/src/shared/src/credentials.dart';
import 'package:aws_client/src/shared/src/protocol/aws_request_body.dart';
import 'package:aws_client/src/shared/src/protocol/endpoint.dart';
import 'package:aws_client/src/shared/src/protocol/rest_json.dart';
import 'package:aws_client/src/shared/src/protocol/rest_xml.dart';
import 'package:aws_client/src/shared/src/protocol/retry.dart';
import 'package:aws_client/src/shared/src/protocol/sign.dart';
import 'package:crypto/crypto.dart';
import 'package:http/http.dart';
import 'package:test/test.dart';

void main() {
  final credentials = AwsClientCredentials(accessKey: 'a', secretKey: 'b');
  final body = utf8.encode('hello world');

  RestXmlProtocol restXml(Client client) => RestXmlProtocol(
        client: client,
        endpointUrl: 'https://s3.us-east-1.amazonaws.com',
        service: ServiceMetadata(endpointPrefix: 's3'),
        region: 'us-east-1',
        credentials: credentials,
        retryOptions: RetryOptions(sleeper: (_) async {}),
      );

  Future<void> send(
    Client client,
    AwsRequestBody body, {
    bool unsignedPayload = true,
    bool requiresLength = true,
  }) =>
      restXml(client).sendRaw(
        method: 'PUT',
        requestUri: '/bucket/key',
        exceptionFnMap: {},
        payload: body,
        unsignedPayload: unsignedPayload,
        requiresLength: requiresLength,
      );

  group('AwsRequestBody.stream', () {
    test('is signed UNSIGNED-PAYLOAD and read only as it is sent', () async {
      final source = _WatchedStream(body);
      final client = _RecordingClient(onSend: () {
        expect(source.listened, isFalse,
            reason: 'nothing reads the body before the client sends it');
      });
      await send(
          client, AwsRequestBody.stream(source.stream, length: body.length));
      final sent = client.requests.single;
      expect(sent.headers['x-amz-content-sha256'], 'UNSIGNED-PAYLOAD');
      expect(sent.contentLength, body.length);
      expect(client.bodies.single, body);
    });

    test('is tried once, since it cannot be read again', () async {
      final client = _RecordingClient(status: 503);
      await expectLater(
        send(client,
            AwsRequestBody.stream(Stream.value(body), length: body.length)),
        throwsA(anything),
      );
      expect(client.requests, hasLength(1));
    });

    test('is read whole where the service must hash it', () async {
      final client = _RecordingClient();
      await RestJsonProtocol(
        client: client,
        endpointUrl: 'https://glacier.us-east-1.amazonaws.com',
        service: ServiceMetadata(endpointPrefix: 'glacier'),
        region: 'us-east-1',
        credentials: credentials,
      ).sendRaw(
        method: 'POST',
        requestUri: '/-/vaults/v/archives',
        exceptionFnMap: {},
        payload: AwsRequestBody.stream(Stream.value(body), length: body.length),
      );
      final sent = client.requests.single;
      expect(sent.headers['x-amz-content-sha256'],
          sha256.convert(body).toString());
      expect(sent.headers['content-type'], 'application/octet-stream');
      expect(client.bodies.single, body);
    });
  });

  group('AwsRequestBody.chunked', () {
    test('is sent chunked where the service takes it', () async {
      final client = _RecordingClient();
      await send(client, AwsRequestBody.chunked(Stream.value(body)),
          requiresLength: false);
      final sent = client.requests.single;
      expect(sent.headers['x-amz-content-sha256'], 'UNSIGNED-PAYLOAD');
      expect(sent.contentLength, isNull);
      expect(client.bodies.single, body);
    });

    test('is refused before anything is sent where the length is needed',
        () async {
      final client = _RecordingClient();
      await expectLater(
        send(client, AwsRequestBody.chunked(Stream.value(body))),
        throwsArgumentError,
      );
      expect(client.requests, isEmpty);
    });
  });

  test('AwsRequestBody.bytes is hashed, and tried again', () async {
    final client = _RecordingClient(status: 503);
    await expectLater(
        send(client, AwsRequestBody.bytes(body)), throwsA(anything));
    expect(client.requests, hasLength(3));
    expect(client.requests.first.headers['x-amz-content-sha256'],
        sha256.convert(body).toString());
    expect(client.requests.first.contentLength, body.length);
  });

  test('rest-json sends a stream as it is read', () async {
    final source = _WatchedStream(body);
    final client = _RecordingClient(onSend: () {
      expect(source.listened, isFalse);
    });
    await RestJsonProtocol(
      client: client,
      endpointUrl: 'https://data.mediastore.us-east-1.amazonaws.com',
      service: ServiceMetadata(endpointPrefix: 'data.mediastore'),
      region: 'us-east-1',
      credentials: credentials,
    ).sendRaw(
      method: 'PUT',
      requestUri: '/path',
      exceptionFnMap: {},
      payload: AwsRequestBody.chunked(source.stream),
      unsignedPayload: true,
    );
    final sent = client.requests.single;
    expect(sent.headers['x-amz-content-sha256'], 'UNSIGNED-PAYLOAD');
    expect(sent.headers['content-type'], 'application/octet-stream');
    expect(client.bodies.single, body);
  });

  test('a payload hash set beforehand is the one signed', () {
    String signed(List<int> body) {
      final rq = Request('PUT', Uri.parse('https://s3.amazonaws.com/b/k'))
        ..bodyBytes = body
        ..headers['x-amz-content-sha256'] = 'UNSIGNED-PAYLOAD';
      signAws4HmacSha256(
        rq: rq,
        service: ServiceMetadata(endpointPrefix: 's3'),
        region: 'us-east-1',
        credentials: credentials,
      );
      return '${rq.headers['X-Amz-Date']} ${rq.headers['Authorization']}';
    }

    String one, two;
    // Signed within the same second, so that only the bodies differ.
    do {
      one = signed(utf8.encode('one'));
      two = signed(utf8.encode('two'));
    } while (one.split(' ').first != two.split(' ').first);
    expect(one, two);
  });
}

final class _WatchedStream {
  final List<int> _bytes;
  var listened = false;

  _WatchedStream(this._bytes);

  Stream<List<int>> get stream {
    final controller = StreamController<List<int>>();
    controller.onListen = () {
      listened = true;
      controller
        ..add(_bytes)
        ..close();
    };
    return controller.stream;
  }
}

final class _RecordingClient extends BaseClient {
  final int status;
  final void Function()? onSend;
  final requests = <BaseRequest>[];
  final bodies = <List<int>>[];

  _RecordingClient({this.status = 200, this.onSend});

  @override
  Future<StreamedResponse> send(BaseRequest request) async {
    onSend?.call();
    requests.add(request);
    bodies.add(await request.finalize().toBytes());
    return StreamedResponse(
        Stream.value(utf8.encode(status == 200 ? '' : '<Error/>')), status);
  }
}
