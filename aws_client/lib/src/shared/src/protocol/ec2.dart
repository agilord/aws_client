import 'package:http/http.dart';
import 'package:xml/xml.dart';

import '../credentials.dart';
import 'endpoint.dart';
import 'query.dart';
import 'retry.dart';
import 'shared.dart';
import 'sign.dart';

/// The EC2 query protocol (`aws.protocols#ec2Query`).
///
/// Requests are the query protocol's form-encoded `Action`/`Version` bodies;
/// the generated client applies EC2's own naming and list rules when it builds
/// the `data` passed to [send]. Responses differ from the query protocol: the
/// output members sit directly under the root `<OperationResponse>` element,
/// with no `<OperationResult>` wrapper, and errors come as
/// `<Response><Errors><Error>…</Error></Errors></Response>`.
class Ec2Protocol {
  final QueryProtocol _query;

  Ec2Protocol._(this._query);

  factory Ec2Protocol({
    Client? client,
    Endpoint Function()? endpointBuilder,
    ServiceMetadata? service,
    String? region,
    String? endpointUrl,
    AwsClientCredentials? credentials,
    AwsClientCredentialsProvider? credentialsProvider,
    RequestSigner requestSigner = signAws4HmacSha256,
    bool disableHostPrefix = false,
    RetryOptions? retryOptions,
  }) =>
      Ec2Protocol._(QueryProtocol(
        client: client,
        endpointBuilder: endpointBuilder,
        service: service,
        region: region,
        endpointUrl: endpointUrl,
        credentials: credentials,
        credentialsProvider: credentialsProvider,
        requestSigner: requestSigner,
        disableHostPrefix: disableHostPrefix,
        retryOptions: retryOptions,
      ));

  /// Sends the request and returns the root element of the response.
  Future<XmlElement> send(
    Map<String, String> data, {
    required String method,
    required String requestUri,
    required Map<String, AwsExceptionFn> exceptionFnMap,
    bool signed = true,
    required String version,
    required String action,
    Endpoint? endpoint,
    String? hostPrefix,
  }) =>
      _query.send(
        data,
        method: method,
        requestUri: requestUri,
        exceptionFnMap: exceptionFnMap,
        signed: signed,
        version: version,
        action: action,
        endpoint: endpoint,
        hostPrefix: hostPrefix,
      );

  void close() => _query.close();
}
