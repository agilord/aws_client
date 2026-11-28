// Driven by default_credentials_test.dart in a child process: the default
// chain reads Platform.environment and the user's home directory, so each
// scenario needs an environment of its own.
//
// Builds a protocol with neither `credentials` nor `credentialsProvider`,
// sends requests through a MockClient that also stands in for STS, and prints
// what it saw, one `key value` per line. In the `imds` and `unreachable` modes
// a mock also stands in for the instance metadata service; in the `network`
// mode the chain reaches the link-local endpoints with a real HTTP client.
import 'dart:async';
import 'dart:convert';

import 'package:aws_client/src/credential_providers/src/default_providers/metadata_client.dart';
import 'package:aws_client/src/shared/shared.dart';
import 'package:http/http.dart';
import 'package:http/testing.dart';

const _imdsCredentials = {
  'AccessKeyId': 'AKIAIMDS',
  'SecretAccessKey': 'secret',
  'Token': 'imds-session',
  'Expiration': '2030-01-01T00:00:00Z',
};

const _stsResponse = '''
<AssumeRoleWithWebIdentityResponse>
  <AssumeRoleWithWebIdentityResult>
    <Credentials>
      <AccessKeyId>AKIAWEB</AccessKeyId>
      <SecretAccessKey>secret</SecretAccessKey>
      <SessionToken>web-session</SessionToken>
      <Expiration>2030-01-01T00:00:00Z</Expiration>
    </Credentials>
  </AssumeRoleWithWebIdentityResult>
</AssumeRoleWithWebIdentityResponse>''';

// Stands in for the client the default chain creates for the link-local
// endpoints, reporting when the chain closes it.
class _MetadataClient extends MockClient {
  _MetadataClient(super.fn);

  @override
  void close() => print('metadata-client closed');
}

Future<void> main(List<String> args) async {
  final mode = args.first;
  final requests = args.length > 1 ? int.parse(args[1]) : 1;
  final imdsReachable = mode == 'imds';

  if (mode != 'network') {
    overrideMetadataClient(() => _MetadataClient((rq) async {
          if (rq.url.host != '169.254.169.254') {
            throw StateError('metadata client sent a request to ${rq.url}');
          }
          print('imds ${rq.method} ${rq.url.path}');
          if (!imdsReachable) {
            return Completer<Response>().future;
          }
          if (rq.method == 'PUT') return Response('the-token', 200);
          if (rq.url.path.endsWith('/')) return Response('my-role', 200);
          return Response(jsonEncode(_imdsCredentials), 200);
        }));
  }

  final client = MockClient((rq) async {
    final host = rq.url.host;
    if (host == '169.254.169.254' || host == '127.0.0.1') {
      throw StateError('service client sent a request to ${rq.url}');
    }
    if (host.startsWith('sts.')) {
      print('sts ${rq.url}');
      return Response(_stsResponse, 200);
    }
    print('authorization ${rq.headers['Authorization']}');
    print('session-token ${rq.headers['X-Amz-Security-Token']}');
    return Response('{}', 200);
  });

  final protocol = JsonProtocol(
    client: client,
    service: const ServiceMetadata(endpointPrefix: 'demo'),
    region: 'us-east-1',
  );

  final stopwatch = Stopwatch()..start();
  for (var i = 0; i < requests; i++) {
    try {
      await protocol.send(
        method: 'POST',
        requestUri: '/',
        exceptionFnMap: {},
        payload: {},
      );
    } catch (e) {
      print('error $e');
    }
  }
  print('elapsed-ms ${stopwatch.elapsedMilliseconds}');
}
