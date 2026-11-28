import 'package:aws_client/src/shared/src/credentials.dart';
import 'package:aws_client/src/shared/src/protocol/endpoint.dart';
import 'package:aws_client/src/shared/src/protocol/query.dart';
import 'package:aws_client/src/shared/src/protocol/retry.dart';
import 'package:aws_client/src/shared/src/protocol/shared.dart';
import 'package:http/http.dart';
import 'package:http/testing.dart';
import 'package:test/test.dart';

void main() {
  group('QueryProtocol.sendRaw', () {
    test('throws an exception with a status code upon request failure status',
        () async {
      final client = MockClient((request) async {
        return Response('', 500);
      });
      final protocol = QueryProtocol(
        client: client,
        endpointUrl: 'endpointUrl',
        service: ServiceMetadata(endpointPrefix: 'endpointPrefix'),
        region: 'us-west-2',
        credentials: AwsClientCredentials(accessKey: '', secretKey: ''),
        retryOptions: RetryOptions.disabled(),
      );
      await expectLater(
        protocol.send({},
            action: 'action',
            version: 'version',
            method: 'POST',
            requestUri: 'requestUri',
            exceptionFnMap: {}),
        throwsA(isA<GenericAwsException>()
            .having((e) => e.code, 'code', '500')
            .having((e) => e.statusCode, 'statusCode', 500)),
      );
    });

    test('surfaces a service error whose ErrorResponse omits <Type>', () async {
      final client = MockClient((request) async {
        return Response(
          '<ErrorResponse><Error>'
          '<Code>InternalFailure</Code>'
          '<Message>not implemented</Message>'
          '</Error></ErrorResponse>',
          400,
        );
      });
      final protocol = QueryProtocol(
        client: client,
        endpointUrl: 'endpointUrl',
        service: ServiceMetadata(endpointPrefix: 'endpointPrefix'),
        region: 'us-west-2',
        credentials: AwsClientCredentials(accessKey: '', secretKey: ''),
      );
      await expectLater(
        protocol.send({},
            action: 'action',
            version: 'version',
            method: 'POST',
            requestUri: 'requestUri',
            exceptionFnMap: {}),
        throwsA(
          isA<Exception>()
              .having(
                  (e) => e.toString(), 'message', contains('not implemented'))
              .having((e) => e.toString(), 'message',
                  isNot(contains('No element'))),
        ),
      );
    });
  });

  group('QueryProtocol.flatQueryParams', () {
    test('handles a value of type double', () {
      expect(() => flatQueryParams(0.0, null, {}, 'version', 'action'),
          returnsNormally);
    });

    test('correct output for a value of type double', () {
      final result = flatQueryParams(123.4, null, {}, 'version', 'action');
      expect(result[''], '123.4');
    });
  });
}
