import 'dart:math';

import 'package:aws_client/src/shared/src/credentials.dart';
import 'package:aws_client/src/shared/src/protocol/endpoint.dart';
import 'package:aws_client/src/shared/src/protocol/json.dart';
import 'package:aws_client/src/shared/src/protocol/query.dart';
import 'package:aws_client/src/shared/src/protocol/rest_xml.dart';
import 'package:aws_client/src/shared/src/protocol/retry.dart';
import 'package:aws_client/src/shared/src/protocol/shared.dart';
import 'package:http/http.dart';
import 'package:http/testing.dart';
import 'package:test/test.dart';
import 'package:xml/xml.dart';

RetryOptions _noSleep({
  int maxAttempts = 3,
  List<Duration>? delays,
}) =>
    RetryOptions(
      maxAttempts: maxAttempts,
      sleeper: (d) async => delays?.add(d),
    );

GenericAwsException _awsError({
  String code = 'ServerError',
  int? statusCode,
  Duration? retryAfter,
}) =>
    GenericAwsException(code: code)
      ..statusCode = statusCode
      ..retryAfter = retryAfter;

void main() {
  group('sendWithRetry', () {
    test('returns immediately on success', () async {
      var attempts = 0;
      final rs = await sendWithRetry(
        options: _noSleep(),
        attempt: () async {
          attempts++;
          return 'ok';
        },
      );

      expect(attempts, 1);
      expect(rs, 'ok');
    });

    test('retries a retryable status then succeeds', () async {
      var attempts = 0;
      final delays = <Duration>[];
      final rs = await sendWithRetry(
        options: _noSleep(delays: delays),
        attempt: () async {
          attempts++;
          if (attempts == 1) throw _awsError(statusCode: 500);
          return 'ok';
        },
      );

      expect(attempts, 2);
      expect(delays, hasLength(1));
      expect(rs, 'ok');
    });

    test('retries a throttling error code then succeeds', () async {
      var attempts = 0;
      final rs = await sendWithRetry(
        options: _noSleep(),
        attempt: () async {
          attempts++;
          if (attempts == 1) {
            throw _awsError(code: 'ThrottlingException', statusCode: 400);
          }
          return 'ok';
        },
      );

      expect(attempts, 2);
      expect(rs, 'ok');
    });

    test('does not retry a non-retryable AWS error', () async {
      var attempts = 0;

      await expectLater(
        sendWithRetry(
          options: _noSleep(),
          attempt: () async {
            attempts++;
            throw _awsError(code: 'ValidationException', statusCode: 400);
          },
        ),
        throwsA(isA<GenericAwsException>()),
      );
      expect(attempts, 1, reason: 'validation errors are terminal');
    });

    test('gives up after maxAttempts and rethrows the last error', () async {
      var attempts = 0;
      final delays = <Duration>[];

      await expectLater(
        sendWithRetry(
          options: _noSleep(maxAttempts: 3, delays: delays),
          attempt: () async {
            attempts++;
            throw _awsError(statusCode: 503);
          },
        ),
        throwsA(isA<GenericAwsException>()),
      );

      expect(attempts, 3);
      expect(delays, hasLength(2), reason: 'one delay between each attempt');
    });

    test('retries a transport error then succeeds', () async {
      var attempts = 0;
      final rs = await sendWithRetry(
        options: _noSleep(),
        attempt: () async {
          attempts++;
          if (attempts == 1) throw ClientException('connection reset');
          return 'ok';
        },
      );

      expect(attempts, 2);
      expect(rs, 'ok');
    });

    test('rethrows a transport error on the last attempt', () async {
      var attempts = 0;

      await expectLater(
        sendWithRetry(
          options: _noSleep(maxAttempts: 2),
          attempt: () async {
            attempts++;
            throw ClientException('connection reset');
          },
        ),
        throwsA(isA<ClientException>()),
      );
      expect(attempts, 2);
    });

    test('maxAttempts: 1 disables retrying', () async {
      var attempts = 0;

      await expectLater(
        sendWithRetry(
          options: RetryOptions.disabled(),
          attempt: () async {
            attempts++;
            throw _awsError(statusCode: 500);
          },
        ),
        throwsA(isA<GenericAwsException>()),
      );
      expect(attempts, 1);
    });

    test('does not retry an unrelated error', () async {
      var attempts = 0;

      await expectLater(
        sendWithRetry(
          options: _noSleep(),
          attempt: () async {
            attempts++;
            throw StateError('no credentials');
          },
        ),
        throwsA(isA<StateError>()),
      );
      expect(attempts, 1, reason: 'only AWS and transport errors are retried');
    });

    test('honors a Retry-After on the exception', () async {
      var attempts = 0;
      final delays = <Duration>[];

      await sendWithRetry(
        options: _noSleep(delays: delays),
        attempt: () async {
          attempts++;
          if (attempts == 1) {
            throw _awsError(
                statusCode: 503, retryAfter: const Duration(seconds: 2));
          }
          return 'ok';
        },
      );

      expect(delays.single, const Duration(seconds: 2));
    });
  });

  group('RetryOptions.backoffFor', () {
    test('full-jitter delay stays within the exponential cap', () {
      final options = RetryOptions(
        baseDelay: const Duration(milliseconds: 100),
        random: Random(1),
      );
      for (var attempt = 0; attempt < 5; attempt++) {
        final cap = 100 * pow(2, attempt);
        for (var i = 0; i < 50; i++) {
          final delay = options.backoffFor(attempt);
          expect(delay.inMilliseconds, inInclusiveRange(0, cap));
        }
      }
    });

    test('backoff is capped by maxBackoff', () {
      final options = RetryOptions(
        baseDelay: const Duration(seconds: 1),
        maxBackoff: const Duration(seconds: 5),
        random: Random(1),
      );
      for (var i = 0; i < 100; i++) {
        expect(options.backoffFor(20).inMilliseconds, lessThanOrEqualTo(5000));
      }
    });

    test('a Retry-After is clamped to maxBackoff', () {
      final options = RetryOptions(maxBackoff: const Duration(seconds: 5));
      expect(options.backoffFor(0, retryAfter: const Duration(seconds: 30)),
          const Duration(seconds: 5));
    });
  });

  group('protocol integration', () {
    test('JsonProtocol retries a 500 and returns the parsed body', () async {
      var attempts = 0;
      final client = MockClient((rq) async {
        attempts++;
        return attempts == 1
            ? Response('{}', 500)
            : Response('{"value":"ok"}', 200);
      });

      final protocol = JsonProtocol(
        client: client,
        service: ServiceMetadata(endpointPrefix: 'test'),
        region: 'us-east-1',
        credentials: AwsClientCredentials(accessKey: 'ak', secretKey: 'sk'),
        retryOptions: _noSleep(),
      );

      final rs = await protocol.send(
        method: 'POST',
        requestUri: '/',
        exceptionFnMap: const {},
        payload: const {},
      );

      expect(attempts, 2);
      expect(rs.body['value'], 'ok');
    });

    test('JsonProtocol retries throttling reported via JSON __type', () async {
      var attempts = 0;
      final client = MockClient((rq) async {
        attempts++;
        return attempts == 1
            ? Response('{"__type":"ThrottlingException"}', 400)
            : Response('{"value":"ok"}', 200);
      });

      final protocol = JsonProtocol(
        client: client,
        service: ServiceMetadata(endpointPrefix: 'test'),
        region: 'us-east-1',
        credentials: AwsClientCredentials(accessKey: 'ak', secretKey: 'sk'),
        retryOptions: _noSleep(),
      );

      final rs = await protocol.send(
        method: 'POST',
        requestUri: '/',
        exceptionFnMap: const {},
        payload: const {},
      );

      expect(attempts, 2);
      expect(rs.body['value'], 'ok');
    });

    test('QueryProtocol retries throttling reported via XML <Code>', () async {
      var attempts = 0;
      final client = MockClient((rq) async {
        attempts++;
        return attempts == 1
            ? Response(
                '<ErrorResponse><Error><Code>Throttling</Code></Error></ErrorResponse>',
                400)
            : Response('<DoResponse/>', 200);
      });

      final protocol = QueryProtocol(
        client: client,
        service: ServiceMetadata(endpointPrefix: 'test'),
        region: 'us-east-1',
        credentials: AwsClientCredentials(accessKey: 'ak', secretKey: 'sk'),
        retryOptions: _noSleep(),
      );

      final elem = await protocol.send(
        const {},
        method: 'POST',
        requestUri: '/',
        exceptionFnMap: const {},
        version: '2011-01-01',
        action: 'Do',
      );

      expect(attempts, 2);
      expect(elem.name.local, 'DoResponse');
    });

    // A 5xx from a proxy or load balancer often has no XML body.
    const nonXmlBodies = {
      'an empty': '',
      'an HTML': '<html><body><h1>503 Service Unavailable</h1></body>',
      'a plain-text': 'Service Unavailable',
    };

    QueryProtocol queryProtocol(Client client, {int maxAttempts = 3}) =>
        QueryProtocol(
          client: client,
          service: ServiceMetadata(endpointPrefix: 'test'),
          region: 'us-east-1',
          credentials: AwsClientCredentials(accessKey: 'ak', secretKey: 'sk'),
          retryOptions: _noSleep(maxAttempts: maxAttempts),
        );

    Future<XmlElement> sendQuery(QueryProtocol protocol) => protocol.send(
          const {},
          method: 'POST',
          requestUri: '/',
          exceptionFnMap: const {},
          version: '2011-01-01',
          action: 'Do',
        );

    RestXmlProtocol restXmlProtocol(Client client, {int maxAttempts = 3}) =>
        RestXmlProtocol(
          client: client,
          service: ServiceMetadata(endpointPrefix: 'test'),
          region: 'us-east-1',
          credentials: AwsClientCredentials(accessKey: 'ak', secretKey: 'sk'),
          retryOptions: _noSleep(maxAttempts: maxAttempts),
        );

    Future<RestXmlResponse> sendRestXml(RestXmlProtocol protocol) =>
        protocol.send(
          method: 'GET',
          requestUri: '/',
          exceptionFnMap: const {},
        );

    for (final MapEntry(key: label, value: body) in nonXmlBodies.entries) {
      test('QueryProtocol retries a 503 with $label body', () async {
        var attempts = 0;
        final client = MockClient((rq) async {
          attempts++;
          return attempts == 1
              ? Response(body, 503)
              : Response('<DoResponse/>', 200);
        });

        final elem = await sendQuery(queryProtocol(client));

        expect(attempts, 2);
        expect(elem.name.local, 'DoResponse');
      });

      test('RestXmlProtocol retries a 503 with $label body', () async {
        var attempts = 0;
        final client = MockClient((rq) async {
          attempts++;
          return attempts == 1 ? Response(body, 503) : Response('<Ok/>', 200);
        });

        final rs = await sendRestXml(restXmlProtocol(client));

        expect(attempts, 2);
        expect(rs.body.name.local, 'Ok');
      });
    }

    test('QueryProtocol surfaces a non-XML 5xx as a GenericAwsException',
        () async {
      final client = MockClient((rq) async => Response('<html>', 502));

      await expectLater(
        sendQuery(queryProtocol(client, maxAttempts: 1)),
        throwsA(isA<GenericAwsException>()
            .having((e) => e.statusCode, 'statusCode', 502)
            .having((e) => e.code, 'code', '502')),
      );
    });

    test('QueryProtocol surfaces an XML error of another shape by status',
        () async {
      final client = MockClient(
          (rq) async => Response('<html><body>Bad Gateway</body></html>', 502));

      await expectLater(
        sendQuery(queryProtocol(client, maxAttempts: 1)),
        throwsA(isA<GenericAwsException>()
            .having((e) => e.statusCode, 'statusCode', 502)),
      );
    });

    test('QueryProtocol still maps a bare <Error> to its code', () async {
      final client = MockClient((rq) async => Response(
          '<Error><Code>AccessDenied</Code><Message>no</Message></Error>',
          403));

      await expectLater(
        sendQuery(queryProtocol(client)),
        throwsA(isA<GenericAwsException>()
            .having((e) => e.code, 'code', 'AccessDenied')
            .having((e) => e.message, 'message', 'no')
            .having((e) => e.statusCode, 'statusCode', 403)),
      );
    });
  });
}
