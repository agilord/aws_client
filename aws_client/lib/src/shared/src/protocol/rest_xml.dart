import 'dart:typed_data';

import 'package:http/http.dart';
import 'package:xml/xml.dart';

import '../credentials.dart';
import 'aws_request_body.dart';
import 'default_credentials.dart';
import 'endpoint.dart';
import 'retry.dart';
import 'shared.dart';
import 'sign.dart';

class RestXmlProtocol {
  final Client _client;
  // Resolved lazily; some services only have a usable endpoint per-operation.
  final Endpoint Function() _endpointBuilder;
  Endpoint? _cachedEndpoint;
  Endpoint get _endpoint => _cachedEndpoint ??= _endpointBuilder();
  final AwsClientCredentialsProvider? _credentialsProvider;
  final RequestSigner _requestSigner;
  final bool _manageHttpClient;
  final bool _disableHostPrefix;
  final RetryOptions _retryOptions;
  bool _closed = false;

  RestXmlProtocol._(
    this._client,
    this._endpointBuilder,
    this._credentialsProvider,
    this._requestSigner,
    this._manageHttpClient,
    this._disableHostPrefix,
    this._retryOptions,
  );

  factory RestXmlProtocol({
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
  }) {
    final manageHttpClient = client == null;
    client ??= Client();
    endpointBuilder ??= () => Endpoint.forProtocol(
        service: service, region: region, endpointUrl: endpointUrl);

    // If credentials are provided, override credentials provider
    if (credentials != null) {
      credentialsProvider = ({Client? client}) => Future.value(credentials);
    } else {
      credentialsProvider ??= defaultCredentialsProvider;
    }

    return RestXmlProtocol._(
      client,
      endpointBuilder,
      credentialsProvider,
      requestSigner,
      manageHttpClient,
      disableHostPrefix,
      retryOptions ?? RetryOptions(),
    );
  }

  Future<StreamedResponse> sendRaw({
    required String method,
    required String requestUri,
    required Map<String, AwsExceptionFn> exceptionFnMap,
    bool signed = true,
    Map<String, List<String>>? queryParams,
    Map<String, String>? headers,
    dynamic payload,
    bool unsignedPayload = false,
    bool requiresLength = false,
    String? resultWrapper,
    Endpoint? endpoint,
    String? hostPrefix,
  }) async {
    if (payload is AwsRequestBody) {
      payload = await payloadOf(payload,
          unsignedPayload: unsignedPayload, requiresLength: requiresLength);
    }
    return sendWithRetry(
      options:
          payload is AwsRequestBody ? RetryOptions.disabled() : _retryOptions,
      attempt: () async {
        // Rebuilt and re-signed on every attempt so retries carry a fresh
        // timestamp and signature.
        final rs = await _client.send(await _buildRequest(
          endpoint ?? _endpoint,
          method,
          requestUri,
          signed,
          queryParams,
          payload,
          headers,
          hostPrefix,
        ));

        if (rs.statusCode < 200 || rs.statusCode >= 300) {
          throwXmlException(
              rs, await rs.stream.bytesToString(), exceptionFnMap);
        }
        return rs;
      },
    );
  }

  Future<RestXmlResponse> send({
    required String method,
    required String requestUri,
    required Map<String, AwsExceptionFn> exceptionFnMap,
    bool signed = true,
    Map<String, List<String>>? queryParams,
    Map<String, String>? headers,
    dynamic payload,
    bool unsignedPayload = false,
    bool requiresLength = false,
    String? resultWrapper,
    Endpoint? endpoint,
    String? hostPrefix,
  }) async {
    final rs = await sendRaw(
      method: method,
      requestUri: requestUri,
      exceptionFnMap: exceptionFnMap,
      signed: signed,
      queryParams: queryParams,
      headers: headers,
      payload: payload,
      unsignedPayload: unsignedPayload,
      requiresLength: requiresLength,
      resultWrapper: resultWrapper,
      endpoint: endpoint,
      hostPrefix: hostPrefix,
    );

    final elem = await xmlFromResponse(rs, resultWrapper: resultWrapper);
    return RestXmlResponse(rs.headers, elem);
  }

  Future<BaseRequest> _buildRequest(
    Endpoint endpoint,
    String method,
    String requestUri,
    bool signed,
    Map<String, List<String>>? queryParams,
    dynamic payload,
    Map<String, String>? headers,
    String? hostPrefix,
  ) async {
    var uri = Uri.parse('${endpoint.url}$requestUri');
    uri = applyHostPrefix(uri, hostPrefix, disabled: _disableHostPrefix);
    uri = uri.replace(queryParameters: {
      ...uri.queryParametersAll,
      ...?queryParams,
    });

    final rq = Request(
      method,
      uri,
    );

    rq.headers.addAll(headers ?? {});

    if (payload is XmlElement) {
      rq.body = payload.toXmlString();
      rq.headers['Content-Type'] = 'application/xml';
    } else if (payload is String) {
      rq.body = payload;
    } else if (payload is Uint8List) {
      rq.bodyBytes = payload;
    } else if (payload is AwsRequestBody) {
      if (payload.length case final length?) {
        rq.headers['content-length'] = '$length';
      }
      rq.headers['x-amz-content-sha256'] = unsignedPayloadHash;
    } else if (payload != null) {
      throw UnimplementedError(
          'Not implemented payload type: ${payload.runtimeType}');
    }
    if (signed) {
      final credentials = await _credentialsProvider?.call(client: _client);

      if (credentials == null) {
        throw Exception('credentials for signing request is null');
      }

      _requestSigner(
        rq: rq,
        service: endpoint.service,
        region: endpoint.signingRegion,
        credentials: credentials,
      );
    }

    return payload is AwsRequestBody ? withStreamedBody(rq, payload) : rq;
  }

  void close() {
    if (_closed) {
      return;
    }

    _closed = true;

    if (_manageHttpClient) {
      _client.close();
    }
  }
}

class RestXmlResponse {
  final Map<String, String> headers;
  final XmlElement body;

  RestXmlResponse(this.headers, this.body);
}
