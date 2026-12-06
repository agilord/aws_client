import 'dart:async';
import 'dart:convert';

import 'package:aws_client/src/shared/src/credentials.dart';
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

  group('a stream the service takes unhashed', () {
    test('is signed UNSIGNED-PAYLOAD and read only as it is sent', () async {
      final source = _WatchedStream(body);
      final client = _RecordingClient(onSend: () {
        expect(source.listened, isFalse,
            reason: 'nothing reads the body before the client sends it');
      });
      await restXml(client).sendRaw(
        method: 'PUT',
        requestUri: '/bucket/key',
        exceptionFnMap: {},
        headers: {'Content-Length': '${body.length}'},
        payload: source.stream,
        unsignedPayload: true,
        requiresLength: true,
      );
      final sent = client.requests.single;
      expect(sent.headers['x-amz-content-sha256'], 'UNSIGNED-PAYLOAD');
      expect(sent.contentLength, body.length);
      expect(client.bodies.single, body);
    });

    test('is sent chunked when the operation needs no length', () async {
      final client = _RecordingClient();
      await restXml(client).sendRaw(
        method: 'PUT',
        requestUri: '/bucket/key',
        exceptionFnMap: {},
        payload: Stream.value(body),
        unsignedPayload: true,
      );
      final sent = client.requests.single;
      expect(sent.headers['x-amz-content-sha256'], 'UNSIGNED-PAYLOAD');
      expect(sent.contentLength, isNull);
      expect(client.bodies.single, body);
    });

    test('is tried once, since it cannot be read again', () async {
      final client = _RecordingClient(status: 503);
      await expectLater(
        restXml(client).sendRaw(
          method: 'PUT',
          requestUri: '/bucket/key',
          exceptionFnMap: {},
          headers: {'Content-Length': '${body.length}'},
          payload: Stream.value(body),
          unsignedPayload: true,
          requiresLength: true,
        ),
        throwsA(anything),
      );
      expect(client.requests, hasLength(1));
    });
  });

  group('a stream read whole first', () {
    test('when the operation requires a length it was not given', () async {
      final client = _RecordingClient(status: 503);
      await expectLater(
        restXml(client).sendRaw(
          method: 'PUT',
          requestUri: '/bucket/key',
          exceptionFnMap: {},
          payload: Stream.value(body),
          unsignedPayload: true,
          requiresLength: true,
        ),
        throwsA(anything),
      );
      expect(client.requests.first.headers['x-amz-content-sha256'],
          sha256.convert(body).toString());
      expect(client.requests.first.contentLength, body.length);
      expect(client.requests, hasLength(3),
          reason: 'bytes held whole are tried again');
    });

    test('when the service must hash the body', () async {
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
        payload: Stream.value(body),
      );
      final sent = client.requests.single;
      expect(sent.headers['x-amz-content-sha256'],
          sha256.convert(body).toString());
      expect(sent.headers['content-type'], 'application/octet-stream');
      expect(client.bodies.single, body);
    });
  });

  test('rest-json sends an unhashed stream as it is read', () async {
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
      payload: source.stream,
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
