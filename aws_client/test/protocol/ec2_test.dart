import 'package:aws_client/src/shared/src/credentials.dart';
import 'package:aws_client/src/shared/src/protocol/ec2.dart';
import 'package:aws_client/src/shared/src/protocol/endpoint.dart';
import 'package:aws_client/src/shared/src/protocol/retry.dart';
import 'package:aws_client/src/shared/src/protocol/shared.dart';
import 'package:http/http.dart';
import 'package:http/testing.dart';
import 'package:test/test.dart';
import 'package:xml/xml.dart';

void main() {
  Ec2Protocol protocol(Client client, {RetryOptions? retryOptions}) =>
      Ec2Protocol(
        client: client,
        endpointUrl: 'https://ec2.us-east-1.amazonaws.com',
        service: ServiceMetadata(endpointPrefix: 'ec2'),
        region: 'us-east-1',
        credentials: AwsClientCredentials(accessKey: 'a', secretKey: 's'),
        retryOptions: retryOptions,
      );

  Future<void> send(Ec2Protocol p) => p.send({'InstanceId.1': 'i-1'},
      action: 'DescribeInstances',
      version: '2016-11-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: {});

  const errorBody = '<?xml version="1.0" encoding="UTF-8"?>'
      '<Response><Errors><Error>'
      '<Code>InvalidInstanceID.NotFound</Code>'
      "<Message>The instance ID 'i-1' does not exist</Message>"
      '</Error></Errors><RequestID>req-1</RequestID></Response>';

  test('sends a form-encoded query request', () async {
    late Request sent;
    final p = protocol(MockClient((request) async {
      sent = request;
      return Response(
          '<DescribeInstancesResponse xmlns="http://ec2.amazonaws.com/doc/2016-11-15/">'
          '<requestId>req-1</requestId><reservationSet/>'
          '</DescribeInstancesResponse>',
          200);
    }));
    final root = await p.send({'InstanceId.1': 'i-1'},
        action: 'DescribeInstances',
        version: '2016-11-15',
        method: 'POST',
        requestUri: '/',
        exceptionFnMap: {});
    expect(sent.method, 'POST');
    expect(sent.headers['Content-Type'],
        startsWith('application/x-www-form-urlencoded'));
    expect(sent.body,
        'Action=DescribeInstances&InstanceId.1=i-1&Version=2016-11-15');
    expect(sent.headers['Authorization'], contains('/us-east-1/ec2/'));
    // No result wrapper: the output members are children of the root.
    expect(root.name.local, 'DescribeInstancesResponse');
    expect(root.findElements('reservationSet'), hasLength(1));
  });

  test('parses the <Response><Errors><Error> envelope', () async {
    final p = protocol(MockClient((_) async => Response(errorBody, 400)));
    await expectLater(
      send(p),
      throwsA(isA<GenericAwsException>()
          .having((e) => e.code, 'code', 'InvalidInstanceID.NotFound')
          .having((e) => e.message, 'message',
              "The instance ID 'i-1' does not exist")
          .having((e) => e.statusCode, 'statusCode', 400)),
    );
  });

  test('maps a modeled error code to its exception', () async {
    final p = protocol(MockClient((_) async => Response(errorBody, 400)));
    await expectLater(
      p.send({},
          action: 'DescribeInstances',
          version: '2016-11-15',
          method: 'POST',
          requestUri: '/',
          exceptionFnMap: {
            'InvalidInstanceID.NotFound': (type, message) => _NotFound(message),
          }),
      throwsA(isA<_NotFound>().having(
          (e) => e.message, 'message', "The instance ID 'i-1' does not exist")),
    );
  });

  test('retries RequestLimitExceeded', () async {
    var calls = 0;
    final p = protocol(
      MockClient((_) async {
        calls++;
        if (calls == 1) {
          return Response(
              '<Response><Errors><Error><Code>RequestLimitExceeded</Code>'
              '<Message>Request limit exceeded.</Message></Error></Errors>'
              '<RequestID>req-1</RequestID></Response>',
              503);
        }
        return Response('<DescribeInstancesResponse/>', 200);
      }),
      retryOptions: RetryOptions(sleeper: (_) async {}),
    );
    await send(p);
    expect(calls, 2);
  });
}

class _NotFound implements AwsException {
  final String message;
  _NotFound(this.message);
}
