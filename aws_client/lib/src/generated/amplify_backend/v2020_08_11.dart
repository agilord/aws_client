// ignore_for_file: deprecated_member_use_from_same_package
// ignore_for_file: unintended_html_in_doc_comment
// ignore_for_file: unused_element
// ignore_for_file: unused_field
// ignore_for_file: unused_import
// ignore_for_file: unused_local_variable
// ignore_for_file: unused_shown_name
// ignore_for_file: unnecessary_brace_in_string_interps

import 'dart:convert';
import 'dart:typed_data';

import '../../shared/shared.dart' as _s;
import '../../shared/shared.dart'
    show
        rfc822ToJson,
        iso8601ToJson,
        unixTimestampToJson,
        nonNullableTimeStampFromJson,
        timeStampFromJson;

import 'v2020_08_11.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// AWS Amplify Admin API
class AmplifyBackend {
  final _s.RestJsonProtocol _protocol;
  factory AmplifyBackend({
    required String region,
    _s.AwsClientCredentials? credentials,
    _s.AwsClientCredentialsProvider? credentialsProvider,
    _s.Client? client,
    String? endpointUrl,
    _s.RetryOptions? retryOptions,
    bool useFipsEndpoint = false,
    bool useDualStackEndpoint = false,
  }) {
    final service = _s.ServiceMetadata(
      endpointPrefix: 'amplifybackend',
    );
    return AmplifyBackend._(
      protocol: _s.RestJsonProtocol(
        client: client,
        endpointBuilder: () => _s.Endpoint.fromResolved(
            _endpoints.resolveEndpoint(
                region: region,
                endpoint: endpointUrl,
                useFips: useFipsEndpoint,
                useDualStack: useDualStackEndpoint),
            service: service,
            region: region),
        credentials: credentials,
        credentialsProvider: credentialsProvider,
        retryOptions: retryOptions,
      ),
    );
  }
  AmplifyBackend._({
    required _s.RestJsonProtocol protocol,
  }) : _protocol = protocol;

  /// Closes the internal HTTP client if none was provided at creation.
  /// If a client was passed as a constructor argument, this becomes a noop.
  ///
  /// It's important to close all clients when it's done being used; failing to
  /// do so can cause the Dart process to hang.
  void close() {
    _protocol.close();
  }

  /// This operation clones an existing backend.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  ///
  /// Parameter [targetEnvironmentName] :
  /// The name of the destination backend environment to be created.
  Future<CloneBackendResponse> cloneBackend({
    required String appId,
    required String backendEnvironmentName,
    required String targetEnvironmentName,
  }) async {
    final $payload = <String, dynamic>{
      'targetEnvironmentName': targetEnvironmentName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/backend/${Uri.encodeComponent(appId)}/environments/${Uri.encodeComponent(backendEnvironmentName)}/clone',
      exceptionFnMap: _exceptionFns,
    );
    return CloneBackendResponse.fromJson(response);
  }

  /// This operation creates a backend for an Amplify app. Backends are
  /// automatically created at the time of app creation.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [appName] :
  /// The name of the app.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  ///
  /// Parameter [resourceConfig] :
  /// The resource configuration for creating a backend.
  ///
  /// Parameter [resourceName] :
  /// The name of the resource.
  Future<CreateBackendResponse> createBackend({
    required String appId,
    required String appName,
    required String backendEnvironmentName,
    ResourceConfig? resourceConfig,
    String? resourceName,
  }) async {
    final $payload = <String, dynamic>{
      'appId': appId,
      'appName': appName,
      'backendEnvironmentName': backendEnvironmentName,
      if (resourceConfig != null) 'resourceConfig': resourceConfig,
      if (resourceName != null) 'resourceName': resourceName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/backend',
      exceptionFnMap: _exceptionFns,
    );
    return CreateBackendResponse.fromJson(response);
  }

  /// Creates a new backend API resource.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  ///
  /// Parameter [resourceConfig] :
  /// The resource configuration for this request.
  ///
  /// Parameter [resourceName] :
  /// The name of this resource.
  Future<CreateBackendAPIResponse> createBackendAPI({
    required String appId,
    required String backendEnvironmentName,
    required BackendAPIResourceConfig resourceConfig,
    required String resourceName,
  }) async {
    final $payload = <String, dynamic>{
      'backendEnvironmentName': backendEnvironmentName,
      'resourceConfig': resourceConfig,
      'resourceName': resourceName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/backend/${Uri.encodeComponent(appId)}/api',
      exceptionFnMap: _exceptionFns,
    );
    return CreateBackendAPIResponse.fromJson(response);
  }

  /// Creates a new backend authentication resource.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  ///
  /// Parameter [resourceConfig] :
  /// The resource configuration for this request object.
  ///
  /// Parameter [resourceName] :
  /// The name of this resource.
  Future<CreateBackendAuthResponse> createBackendAuth({
    required String appId,
    required String backendEnvironmentName,
    required CreateBackendAuthResourceConfig resourceConfig,
    required String resourceName,
  }) async {
    final $payload = <String, dynamic>{
      'backendEnvironmentName': backendEnvironmentName,
      'resourceConfig': resourceConfig,
      'resourceName': resourceName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/backend/${Uri.encodeComponent(appId)}/auth',
      exceptionFnMap: _exceptionFns,
    );
    return CreateBackendAuthResponse.fromJson(response);
  }

  /// Creates a config object for a backend.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendManagerAppId] :
  /// The app ID for the backend manager.
  Future<CreateBackendConfigResponse> createBackendConfig({
    required String appId,
    String? backendManagerAppId,
  }) async {
    final $payload = <String, dynamic>{
      if (backendManagerAppId != null)
        'backendManagerAppId': backendManagerAppId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/backend/${Uri.encodeComponent(appId)}/config',
      exceptionFnMap: _exceptionFns,
    );
    return CreateBackendConfigResponse.fromJson(response);
  }

  /// Creates a backend storage resource.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  ///
  /// Parameter [resourceConfig] :
  /// The resource configuration for creating backend storage.
  ///
  /// Parameter [resourceName] :
  /// The name of the storage resource.
  Future<CreateBackendStorageResponse> createBackendStorage({
    required String appId,
    required String backendEnvironmentName,
    required CreateBackendStorageResourceConfig resourceConfig,
    required String resourceName,
  }) async {
    final $payload = <String, dynamic>{
      'backendEnvironmentName': backendEnvironmentName,
      'resourceConfig': resourceConfig,
      'resourceName': resourceName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/backend/${Uri.encodeComponent(appId)}/storage',
      exceptionFnMap: _exceptionFns,
    );
    return CreateBackendStorageResponse.fromJson(response);
  }

  /// Generates a one-time challenge code to authenticate a user into your
  /// Amplify Admin UI.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  Future<CreateTokenResponse> createToken({
    required String appId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'POST',
      requestUri: '/backend/${Uri.encodeComponent(appId)}/challenge',
      exceptionFnMap: _exceptionFns,
    );
    return CreateTokenResponse.fromJson(response);
  }

  /// Removes an existing environment from your Amplify project.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  Future<DeleteBackendResponse> deleteBackend({
    required String appId,
    required String backendEnvironmentName,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'POST',
      requestUri:
          '/backend/${Uri.encodeComponent(appId)}/environments/${Uri.encodeComponent(backendEnvironmentName)}/remove',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteBackendResponse.fromJson(response);
  }

  /// Deletes an existing backend API resource.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  ///
  /// Parameter [resourceName] :
  /// The name of this resource.
  ///
  /// Parameter [resourceConfig] :
  /// Defines the resource configuration for the data model in your Amplify
  /// project.
  Future<DeleteBackendAPIResponse> deleteBackendAPI({
    required String appId,
    required String backendEnvironmentName,
    required String resourceName,
    BackendAPIResourceConfig? resourceConfig,
  }) async {
    final $payload = <String, dynamic>{
      'resourceName': resourceName,
      if (resourceConfig != null) 'resourceConfig': resourceConfig,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/backend/${Uri.encodeComponent(appId)}/api/${Uri.encodeComponent(backendEnvironmentName)}/remove',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteBackendAPIResponse.fromJson(response);
  }

  /// Deletes an existing backend authentication resource.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  ///
  /// Parameter [resourceName] :
  /// The name of this resource.
  Future<DeleteBackendAuthResponse> deleteBackendAuth({
    required String appId,
    required String backendEnvironmentName,
    required String resourceName,
  }) async {
    final $payload = <String, dynamic>{
      'resourceName': resourceName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/backend/${Uri.encodeComponent(appId)}/auth/${Uri.encodeComponent(backendEnvironmentName)}/remove',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteBackendAuthResponse.fromJson(response);
  }

  /// Removes the specified backend storage resource.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  ///
  /// Parameter [resourceName] :
  /// The name of the storage resource.
  ///
  /// Parameter [serviceName] :
  /// The name of the storage service.
  Future<DeleteBackendStorageResponse> deleteBackendStorage({
    required String appId,
    required String backendEnvironmentName,
    required String resourceName,
    required ServiceName serviceName,
  }) async {
    final $payload = <String, dynamic>{
      'resourceName': resourceName,
      'serviceName': serviceName.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/backend/${Uri.encodeComponent(appId)}/storage/${Uri.encodeComponent(backendEnvironmentName)}/remove',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteBackendStorageResponse.fromJson(response);
  }

  /// Deletes the challenge token based on the given appId and sessionId.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [sessionId] :
  /// The session ID.
  Future<DeleteTokenResponse> deleteToken({
    required String appId,
    required String sessionId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'POST',
      requestUri:
          '/backend/${Uri.encodeComponent(appId)}/challenge/${Uri.encodeComponent(sessionId)}/remove',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteTokenResponse.fromJson(response);
  }

  /// Generates a model schema for an existing backend API resource.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  ///
  /// Parameter [resourceName] :
  /// The name of this resource.
  Future<GenerateBackendAPIModelsResponse> generateBackendAPIModels({
    required String appId,
    required String backendEnvironmentName,
    required String resourceName,
  }) async {
    final $payload = <String, dynamic>{
      'resourceName': resourceName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/backend/${Uri.encodeComponent(appId)}/api/${Uri.encodeComponent(backendEnvironmentName)}/generateModels',
      exceptionFnMap: _exceptionFns,
    );
    return GenerateBackendAPIModelsResponse.fromJson(response);
  }

  /// Provides project-level details for your Amplify UI project.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  Future<GetBackendResponse> getBackend({
    required String appId,
    String? backendEnvironmentName,
  }) async {
    final $payload = <String, dynamic>{
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/backend/${Uri.encodeComponent(appId)}/details',
      exceptionFnMap: _exceptionFns,
    );
    return GetBackendResponse.fromJson(response);
  }

  /// Gets the details for a backend API.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  ///
  /// Parameter [resourceName] :
  /// The name of this resource.
  ///
  /// Parameter [resourceConfig] :
  /// Defines the resource configuration for the data model in your Amplify
  /// project.
  Future<GetBackendAPIResponse> getBackendAPI({
    required String appId,
    required String backendEnvironmentName,
    required String resourceName,
    BackendAPIResourceConfig? resourceConfig,
  }) async {
    final $payload = <String, dynamic>{
      'resourceName': resourceName,
      if (resourceConfig != null) 'resourceConfig': resourceConfig,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/backend/${Uri.encodeComponent(appId)}/api/${Uri.encodeComponent(backendEnvironmentName)}/details',
      exceptionFnMap: _exceptionFns,
    );
    return GetBackendAPIResponse.fromJson(response);
  }

  /// Gets a model introspection schema for an existing backend API resource.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  ///
  /// Parameter [resourceName] :
  /// The name of this resource.
  Future<GetBackendAPIModelsResponse> getBackendAPIModels({
    required String appId,
    required String backendEnvironmentName,
    required String resourceName,
  }) async {
    final $payload = <String, dynamic>{
      'resourceName': resourceName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/backend/${Uri.encodeComponent(appId)}/api/${Uri.encodeComponent(backendEnvironmentName)}/getModels',
      exceptionFnMap: _exceptionFns,
    );
    return GetBackendAPIModelsResponse.fromJson(response);
  }

  /// Gets a backend auth details.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  ///
  /// Parameter [resourceName] :
  /// The name of this resource.
  Future<GetBackendAuthResponse> getBackendAuth({
    required String appId,
    required String backendEnvironmentName,
    required String resourceName,
  }) async {
    final $payload = <String, dynamic>{
      'resourceName': resourceName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/backend/${Uri.encodeComponent(appId)}/auth/${Uri.encodeComponent(backendEnvironmentName)}/details',
      exceptionFnMap: _exceptionFns,
    );
    return GetBackendAuthResponse.fromJson(response);
  }

  /// Returns information about a specific job.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  ///
  /// Parameter [jobId] :
  /// The ID for the job.
  Future<GetBackendJobResponse> getBackendJob({
    required String appId,
    required String backendEnvironmentName,
    required String jobId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/backend/${Uri.encodeComponent(appId)}/job/${Uri.encodeComponent(backendEnvironmentName)}/${Uri.encodeComponent(jobId)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetBackendJobResponse.fromJson(response);
  }

  /// Gets details for a backend storage resource.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  ///
  /// Parameter [resourceName] :
  /// The name of the storage resource.
  Future<GetBackendStorageResponse> getBackendStorage({
    required String appId,
    required String backendEnvironmentName,
    required String resourceName,
  }) async {
    final $payload = <String, dynamic>{
      'resourceName': resourceName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/backend/${Uri.encodeComponent(appId)}/storage/${Uri.encodeComponent(backendEnvironmentName)}/details',
      exceptionFnMap: _exceptionFns,
    );
    return GetBackendStorageResponse.fromJson(response);
  }

  /// Gets the challenge token based on the given appId and sessionId.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [sessionId] :
  /// The session ID.
  Future<GetTokenResponse> getToken({
    required String appId,
    required String sessionId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/backend/${Uri.encodeComponent(appId)}/challenge/${Uri.encodeComponent(sessionId)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetTokenResponse.fromJson(response);
  }

  /// Imports an existing backend authentication resource.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  ///
  /// Parameter [nativeClientId] :
  /// The ID of the Amazon Cognito native client.
  ///
  /// Parameter [userPoolId] :
  /// The ID of the Amazon Cognito user pool.
  ///
  /// Parameter [webClientId] :
  /// The ID of the Amazon Cognito web client.
  ///
  /// Parameter [identityPoolId] :
  /// The ID of the Amazon Cognito identity pool.
  Future<ImportBackendAuthResponse> importBackendAuth({
    required String appId,
    required String backendEnvironmentName,
    required String nativeClientId,
    required String userPoolId,
    required String webClientId,
    String? identityPoolId,
  }) async {
    final $payload = <String, dynamic>{
      'nativeClientId': nativeClientId,
      'userPoolId': userPoolId,
      'webClientId': webClientId,
      if (identityPoolId != null) 'identityPoolId': identityPoolId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/backend/${Uri.encodeComponent(appId)}/auth/${Uri.encodeComponent(backendEnvironmentName)}/import',
      exceptionFnMap: _exceptionFns,
    );
    return ImportBackendAuthResponse.fromJson(response);
  }

  /// Imports an existing backend storage resource.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  ///
  /// Parameter [serviceName] :
  /// The name of the storage service.
  ///
  /// Parameter [bucketName] :
  /// The name of the S3 bucket.
  Future<ImportBackendStorageResponse> importBackendStorage({
    required String appId,
    required String backendEnvironmentName,
    required ServiceName serviceName,
    String? bucketName,
  }) async {
    final $payload = <String, dynamic>{
      'serviceName': serviceName.value,
      if (bucketName != null) 'bucketName': bucketName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/backend/${Uri.encodeComponent(appId)}/storage/${Uri.encodeComponent(backendEnvironmentName)}/import',
      exceptionFnMap: _exceptionFns,
    );
    return ImportBackendStorageResponse.fromJson(response);
  }

  /// Lists the jobs for the backend of an Amplify app.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  ///
  /// Parameter [jobId] :
  /// The ID for the job.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results that you want in the response.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of results.
  ///
  /// Parameter [operation] :
  /// Filters the list of response objects to include only those with the
  /// specified operation name.
  ///
  /// Parameter [status] :
  /// Filters the list of response objects to include only those with the
  /// specified status.
  Future<ListBackendJobsResponse> listBackendJobs({
    required String appId,
    required String backendEnvironmentName,
    String? jobId,
    int? maxResults,
    String? nextToken,
    String? operation,
    String? status,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      25,
    );
    final $payload = <String, dynamic>{
      if (jobId != null) 'jobId': jobId,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
      if (operation != null) 'operation': operation,
      if (status != null) 'status': status,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/backend/${Uri.encodeComponent(appId)}/job/${Uri.encodeComponent(backendEnvironmentName)}',
      exceptionFnMap: _exceptionFns,
    );
    return ListBackendJobsResponse.fromJson(response);
  }

  /// The list of S3 buckets in your account.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [nextToken] :
  /// Reserved for future use.
  Future<ListS3BucketsResponse> listS3Buckets({
    String? nextToken,
  }) async {
    final $payload = <String, dynamic>{
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/s3Buckets',
      exceptionFnMap: _exceptionFns,
    );
    return ListS3BucketsResponse.fromJson(response);
  }

  /// Removes all backend environments from your Amplify project.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [cleanAmplifyApp] :
  /// Cleans up the Amplify Console app if this value is set to true.
  Future<RemoveAllBackendsResponse> removeAllBackends({
    required String appId,
    bool? cleanAmplifyApp,
  }) async {
    final $payload = <String, dynamic>{
      if (cleanAmplifyApp != null) 'cleanAmplifyApp': cleanAmplifyApp,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/backend/${Uri.encodeComponent(appId)}/remove',
      exceptionFnMap: _exceptionFns,
    );
    return RemoveAllBackendsResponse.fromJson(response);
  }

  /// Removes the AWS resources required to access the Amplify Admin UI.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  Future<RemoveBackendConfigResponse> removeBackendConfig({
    required String appId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'POST',
      requestUri: '/backend/${Uri.encodeComponent(appId)}/config/remove',
      exceptionFnMap: _exceptionFns,
    );
    return RemoveBackendConfigResponse.fromJson(response);
  }

  /// Updates an existing backend API resource.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  ///
  /// Parameter [resourceName] :
  /// The name of this resource.
  ///
  /// Parameter [resourceConfig] :
  /// Defines the resource configuration for the data model in your Amplify
  /// project.
  Future<UpdateBackendAPIResponse> updateBackendAPI({
    required String appId,
    required String backendEnvironmentName,
    required String resourceName,
    BackendAPIResourceConfig? resourceConfig,
  }) async {
    final $payload = <String, dynamic>{
      'resourceName': resourceName,
      if (resourceConfig != null) 'resourceConfig': resourceConfig,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/backend/${Uri.encodeComponent(appId)}/api/${Uri.encodeComponent(backendEnvironmentName)}',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateBackendAPIResponse.fromJson(response);
  }

  /// Updates an existing backend authentication resource.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  ///
  /// Parameter [resourceConfig] :
  /// The resource configuration for this request object.
  ///
  /// Parameter [resourceName] :
  /// The name of this resource.
  Future<UpdateBackendAuthResponse> updateBackendAuth({
    required String appId,
    required String backendEnvironmentName,
    required UpdateBackendAuthResourceConfig resourceConfig,
    required String resourceName,
  }) async {
    final $payload = <String, dynamic>{
      'resourceConfig': resourceConfig,
      'resourceName': resourceName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/backend/${Uri.encodeComponent(appId)}/auth/${Uri.encodeComponent(backendEnvironmentName)}',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateBackendAuthResponse.fromJson(response);
  }

  /// Updates the AWS resources required to access the Amplify Admin UI.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [loginAuthConfig] :
  /// Describes the Amazon Cognito configuration for Admin UI access.
  Future<UpdateBackendConfigResponse> updateBackendConfig({
    required String appId,
    LoginAuthConfigReqObj? loginAuthConfig,
  }) async {
    final $payload = <String, dynamic>{
      if (loginAuthConfig != null) 'loginAuthConfig': loginAuthConfig,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/backend/${Uri.encodeComponent(appId)}/config/update',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateBackendConfigResponse.fromJson(response);
  }

  /// Updates a specific job.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  ///
  /// Parameter [jobId] :
  /// The ID for the job.
  ///
  /// Parameter [operation] :
  /// Filters the list of response objects to include only those with the
  /// specified operation name.
  ///
  /// Parameter [status] :
  /// Filters the list of response objects to include only those with the
  /// specified status.
  Future<UpdateBackendJobResponse> updateBackendJob({
    required String appId,
    required String backendEnvironmentName,
    required String jobId,
    String? operation,
    String? status,
  }) async {
    final $payload = <String, dynamic>{
      if (operation != null) 'operation': operation,
      if (status != null) 'status': status,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/backend/${Uri.encodeComponent(appId)}/job/${Uri.encodeComponent(backendEnvironmentName)}/${Uri.encodeComponent(jobId)}',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateBackendJobResponse.fromJson(response);
  }

  /// Updates an existing backend storage resource.
  ///
  /// May throw [BadRequestException].
  /// May throw [GatewayTimeoutException].
  /// May throw [NotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [appId] :
  /// The app ID.
  ///
  /// Parameter [backendEnvironmentName] :
  /// The name of the backend environment.
  ///
  /// Parameter [resourceConfig] :
  /// The resource configuration for updating backend storage.
  ///
  /// Parameter [resourceName] :
  /// The name of the storage resource.
  Future<UpdateBackendStorageResponse> updateBackendStorage({
    required String appId,
    required String backendEnvironmentName,
    required UpdateBackendStorageResourceConfig resourceConfig,
    required String resourceName,
  }) async {
    final $payload = <String, dynamic>{
      'resourceConfig': resourceConfig,
      'resourceName': resourceName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/backend/${Uri.encodeComponent(appId)}/storage/${Uri.encodeComponent(backendEnvironmentName)}',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateBackendStorageResponse.fromJson(response);
  }
}

/// @nodoc
class CloneBackendResponse {
  /// The app ID.
  final String? appId;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// If the request fails, this error is returned.
  final String? error;

  /// The ID for the job.
  final String? jobId;

  /// The name of the operation.
  final String? operation;

  /// The current status of the request.
  final String? status;

  CloneBackendResponse({
    this.appId,
    this.backendEnvironmentName,
    this.error,
    this.jobId,
    this.operation,
    this.status,
  });

  factory CloneBackendResponse.fromJson(Map<String, dynamic> json) {
    return CloneBackendResponse(
      appId: json['appId'] as String?,
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      error: json['error'] as String?,
      jobId: json['jobId'] as String?,
      operation: json['operation'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final error = this.error;
    final jobId = this.jobId;
    final operation = this.operation;
    final status = this.status;
    return {
      if (appId != null) 'appId': appId,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (error != null) 'error': error,
      if (jobId != null) 'jobId': jobId,
      if (operation != null) 'operation': operation,
      if (status != null) 'status': status,
    };
  }
}

/// @nodoc
class CreateBackendResponse {
  /// The app ID.
  final String? appId;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// If the request fails, this error is returned.
  final String? error;

  /// The ID for the job.
  final String? jobId;

  /// The name of the operation.
  final String? operation;

  /// The current status of the request.
  final String? status;

  CreateBackendResponse({
    this.appId,
    this.backendEnvironmentName,
    this.error,
    this.jobId,
    this.operation,
    this.status,
  });

  factory CreateBackendResponse.fromJson(Map<String, dynamic> json) {
    return CreateBackendResponse(
      appId: json['appId'] as String?,
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      error: json['error'] as String?,
      jobId: json['jobId'] as String?,
      operation: json['operation'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final error = this.error;
    final jobId = this.jobId;
    final operation = this.operation;
    final status = this.status;
    return {
      if (appId != null) 'appId': appId,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (error != null) 'error': error,
      if (jobId != null) 'jobId': jobId,
      if (operation != null) 'operation': operation,
      if (status != null) 'status': status,
    };
  }
}

/// @nodoc
class CreateBackendAPIResponse {
  /// The app ID.
  final String? appId;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// If the request fails, this error is returned.
  final String? error;

  /// The ID for the job.
  final String? jobId;

  /// The name of the operation.
  final String? operation;

  /// The current status of the request.
  final String? status;

  CreateBackendAPIResponse({
    this.appId,
    this.backendEnvironmentName,
    this.error,
    this.jobId,
    this.operation,
    this.status,
  });

  factory CreateBackendAPIResponse.fromJson(Map<String, dynamic> json) {
    return CreateBackendAPIResponse(
      appId: json['appId'] as String?,
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      error: json['error'] as String?,
      jobId: json['jobId'] as String?,
      operation: json['operation'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final error = this.error;
    final jobId = this.jobId;
    final operation = this.operation;
    final status = this.status;
    return {
      if (appId != null) 'appId': appId,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (error != null) 'error': error,
      if (jobId != null) 'jobId': jobId,
      if (operation != null) 'operation': operation,
      if (status != null) 'status': status,
    };
  }
}

/// @nodoc
class CreateBackendAuthResponse {
  /// The app ID.
  final String? appId;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// If the request fails, this error is returned.
  final String? error;

  /// The ID for the job.
  final String? jobId;

  /// The name of the operation.
  final String? operation;

  /// The current status of the request.
  final String? status;

  CreateBackendAuthResponse({
    this.appId,
    this.backendEnvironmentName,
    this.error,
    this.jobId,
    this.operation,
    this.status,
  });

  factory CreateBackendAuthResponse.fromJson(Map<String, dynamic> json) {
    return CreateBackendAuthResponse(
      appId: json['appId'] as String?,
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      error: json['error'] as String?,
      jobId: json['jobId'] as String?,
      operation: json['operation'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final error = this.error;
    final jobId = this.jobId;
    final operation = this.operation;
    final status = this.status;
    return {
      if (appId != null) 'appId': appId,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (error != null) 'error': error,
      if (jobId != null) 'jobId': jobId,
      if (operation != null) 'operation': operation,
      if (status != null) 'status': status,
    };
  }
}

/// @nodoc
class CreateBackendConfigResponse {
  /// The app ID.
  final String? appId;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// The ID for the job.
  final String? jobId;

  /// The current status of the request.
  final String? status;

  CreateBackendConfigResponse({
    this.appId,
    this.backendEnvironmentName,
    this.jobId,
    this.status,
  });

  factory CreateBackendConfigResponse.fromJson(Map<String, dynamic> json) {
    return CreateBackendConfigResponse(
      appId: json['appId'] as String?,
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      jobId: json['jobId'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final jobId = this.jobId;
    final status = this.status;
    return {
      if (appId != null) 'appId': appId,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (jobId != null) 'jobId': jobId,
      if (status != null) 'status': status,
    };
  }
}

/// @nodoc
class CreateBackendStorageResponse {
  /// The app ID.
  final String? appId;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// The ID for the job.
  final String? jobId;

  /// The current status of the request.
  final String? status;

  CreateBackendStorageResponse({
    this.appId,
    this.backendEnvironmentName,
    this.jobId,
    this.status,
  });

  factory CreateBackendStorageResponse.fromJson(Map<String, dynamic> json) {
    return CreateBackendStorageResponse(
      appId: json['appId'] as String?,
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      jobId: json['jobId'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final jobId = this.jobId;
    final status = this.status;
    return {
      if (appId != null) 'appId': appId,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (jobId != null) 'jobId': jobId,
      if (status != null) 'status': status,
    };
  }
}

/// @nodoc
class CreateTokenResponse {
  /// The app ID.
  final String? appId;

  /// One-time challenge code for authenticating into the Amplify Admin UI.
  final String? challengeCode;

  /// A unique ID provided when creating a new challenge token.
  final String? sessionId;

  /// The expiry time for the one-time generated token code.
  final String? ttl;

  CreateTokenResponse({
    this.appId,
    this.challengeCode,
    this.sessionId,
    this.ttl,
  });

  factory CreateTokenResponse.fromJson(Map<String, dynamic> json) {
    return CreateTokenResponse(
      appId: json['appId'] as String?,
      challengeCode: json['challengeCode'] as String?,
      sessionId: json['sessionId'] as String?,
      ttl: json['ttl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final challengeCode = this.challengeCode;
    final sessionId = this.sessionId;
    final ttl = this.ttl;
    return {
      if (appId != null) 'appId': appId,
      if (challengeCode != null) 'challengeCode': challengeCode,
      if (sessionId != null) 'sessionId': sessionId,
      if (ttl != null) 'ttl': ttl,
    };
  }
}

/// @nodoc
class DeleteBackendResponse {
  /// The app ID.
  final String? appId;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// If the request fails, this error is returned.
  final String? error;

  /// The ID for the job.
  final String? jobId;

  /// The name of the operation.
  final String? operation;

  /// The current status of the request.
  final String? status;

  DeleteBackendResponse({
    this.appId,
    this.backendEnvironmentName,
    this.error,
    this.jobId,
    this.operation,
    this.status,
  });

  factory DeleteBackendResponse.fromJson(Map<String, dynamic> json) {
    return DeleteBackendResponse(
      appId: json['appId'] as String?,
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      error: json['error'] as String?,
      jobId: json['jobId'] as String?,
      operation: json['operation'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final error = this.error;
    final jobId = this.jobId;
    final operation = this.operation;
    final status = this.status;
    return {
      if (appId != null) 'appId': appId,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (error != null) 'error': error,
      if (jobId != null) 'jobId': jobId,
      if (operation != null) 'operation': operation,
      if (status != null) 'status': status,
    };
  }
}

/// @nodoc
class DeleteBackendAPIResponse {
  /// The app ID.
  final String? appId;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// If the request fails, this error is returned.
  final String? error;

  /// The ID for the job.
  final String? jobId;

  /// The name of the operation.
  final String? operation;

  /// The current status of the request.
  final String? status;

  DeleteBackendAPIResponse({
    this.appId,
    this.backendEnvironmentName,
    this.error,
    this.jobId,
    this.operation,
    this.status,
  });

  factory DeleteBackendAPIResponse.fromJson(Map<String, dynamic> json) {
    return DeleteBackendAPIResponse(
      appId: json['appId'] as String?,
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      error: json['error'] as String?,
      jobId: json['jobId'] as String?,
      operation: json['operation'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final error = this.error;
    final jobId = this.jobId;
    final operation = this.operation;
    final status = this.status;
    return {
      if (appId != null) 'appId': appId,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (error != null) 'error': error,
      if (jobId != null) 'jobId': jobId,
      if (operation != null) 'operation': operation,
      if (status != null) 'status': status,
    };
  }
}

/// @nodoc
class DeleteBackendAuthResponse {
  /// The app ID.
  final String? appId;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// If the request fails, this error is returned.
  final String? error;

  /// The ID for the job.
  final String? jobId;

  /// The name of the operation.
  final String? operation;

  /// The current status of the request.
  final String? status;

  DeleteBackendAuthResponse({
    this.appId,
    this.backendEnvironmentName,
    this.error,
    this.jobId,
    this.operation,
    this.status,
  });

  factory DeleteBackendAuthResponse.fromJson(Map<String, dynamic> json) {
    return DeleteBackendAuthResponse(
      appId: json['appId'] as String?,
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      error: json['error'] as String?,
      jobId: json['jobId'] as String?,
      operation: json['operation'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final error = this.error;
    final jobId = this.jobId;
    final operation = this.operation;
    final status = this.status;
    return {
      if (appId != null) 'appId': appId,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (error != null) 'error': error,
      if (jobId != null) 'jobId': jobId,
      if (operation != null) 'operation': operation,
      if (status != null) 'status': status,
    };
  }
}

/// @nodoc
class DeleteBackendStorageResponse {
  /// The app ID.
  final String? appId;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// The ID for the job.
  final String? jobId;

  /// The current status of the request.
  final String? status;

  DeleteBackendStorageResponse({
    this.appId,
    this.backendEnvironmentName,
    this.jobId,
    this.status,
  });

  factory DeleteBackendStorageResponse.fromJson(Map<String, dynamic> json) {
    return DeleteBackendStorageResponse(
      appId: json['appId'] as String?,
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      jobId: json['jobId'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final jobId = this.jobId;
    final status = this.status;
    return {
      if (appId != null) 'appId': appId,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (jobId != null) 'jobId': jobId,
      if (status != null) 'status': status,
    };
  }
}

/// @nodoc
class DeleteTokenResponse {
  /// Indicates whether the request succeeded or failed.
  final bool? isSuccess;

  DeleteTokenResponse({
    this.isSuccess,
  });

  factory DeleteTokenResponse.fromJson(Map<String, dynamic> json) {
    return DeleteTokenResponse(
      isSuccess: json['isSuccess'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final isSuccess = this.isSuccess;
    return {
      if (isSuccess != null) 'isSuccess': isSuccess,
    };
  }
}

/// @nodoc
class GenerateBackendAPIModelsResponse {
  /// The app ID.
  final String? appId;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// If the request fails, this error is returned.
  final String? error;

  /// The ID for the job.
  final String? jobId;

  /// The name of the operation.
  final String? operation;

  /// The current status of the request.
  final String? status;

  GenerateBackendAPIModelsResponse({
    this.appId,
    this.backendEnvironmentName,
    this.error,
    this.jobId,
    this.operation,
    this.status,
  });

  factory GenerateBackendAPIModelsResponse.fromJson(Map<String, dynamic> json) {
    return GenerateBackendAPIModelsResponse(
      appId: json['appId'] as String?,
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      error: json['error'] as String?,
      jobId: json['jobId'] as String?,
      operation: json['operation'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final error = this.error;
    final jobId = this.jobId;
    final operation = this.operation;
    final status = this.status;
    return {
      if (appId != null) 'appId': appId,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (error != null) 'error': error,
      if (jobId != null) 'jobId': jobId,
      if (operation != null) 'operation': operation,
      if (status != null) 'status': status,
    };
  }
}

/// @nodoc
class GetBackendResponse {
  /// A stringified version of the cli.json file for your Amplify project.
  final String? amplifyFeatureFlags;

  /// A stringified version of the current configs for your Amplify project.
  final String? amplifyMetaConfig;

  /// The app ID.
  final String? appId;

  /// The name of the app.
  final String? appName;

  /// A list of backend environments in an array.
  final List<String>? backendEnvironmentList;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// If the request failed, this is the returned error.
  final String? error;

  GetBackendResponse({
    this.amplifyFeatureFlags,
    this.amplifyMetaConfig,
    this.appId,
    this.appName,
    this.backendEnvironmentList,
    this.backendEnvironmentName,
    this.error,
  });

  factory GetBackendResponse.fromJson(Map<String, dynamic> json) {
    return GetBackendResponse(
      amplifyFeatureFlags: json['amplifyFeatureFlags'] as String?,
      amplifyMetaConfig: json['amplifyMetaConfig'] as String?,
      appId: json['appId'] as String?,
      appName: json['appName'] as String?,
      backendEnvironmentList: (json['backendEnvironmentList'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      error: json['error'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final amplifyFeatureFlags = this.amplifyFeatureFlags;
    final amplifyMetaConfig = this.amplifyMetaConfig;
    final appId = this.appId;
    final appName = this.appName;
    final backendEnvironmentList = this.backendEnvironmentList;
    final backendEnvironmentName = this.backendEnvironmentName;
    final error = this.error;
    return {
      if (amplifyFeatureFlags != null)
        'amplifyFeatureFlags': amplifyFeatureFlags,
      if (amplifyMetaConfig != null) 'amplifyMetaConfig': amplifyMetaConfig,
      if (appId != null) 'appId': appId,
      if (appName != null) 'appName': appName,
      if (backendEnvironmentList != null)
        'backendEnvironmentList': backendEnvironmentList,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (error != null) 'error': error,
    };
  }
}

/// @nodoc
class GetBackendAPIResponse {
  /// The app ID.
  final String? appId;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// If the request fails, this error is returned.
  final String? error;

  /// The resource configuration for this response object.
  final BackendAPIResourceConfig? resourceConfig;

  /// The name of this resource.
  final String? resourceName;

  GetBackendAPIResponse({
    this.appId,
    this.backendEnvironmentName,
    this.error,
    this.resourceConfig,
    this.resourceName,
  });

  factory GetBackendAPIResponse.fromJson(Map<String, dynamic> json) {
    return GetBackendAPIResponse(
      appId: json['appId'] as String?,
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      error: json['error'] as String?,
      resourceConfig: json['resourceConfig'] != null
          ? BackendAPIResourceConfig.fromJson(
              json['resourceConfig'] as Map<String, dynamic>)
          : null,
      resourceName: json['resourceName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final error = this.error;
    final resourceConfig = this.resourceConfig;
    final resourceName = this.resourceName;
    return {
      if (appId != null) 'appId': appId,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (error != null) 'error': error,
      if (resourceConfig != null) 'resourceConfig': resourceConfig,
      if (resourceName != null) 'resourceName': resourceName,
    };
  }
}

/// @nodoc
class GetBackendAPIModelsResponse {
  /// Stringified JSON of the model introspection schema for an existing backend
  /// API resource.
  final String? modelIntrospectionSchema;

  /// Stringified JSON of the datastore model.
  final String? models;

  /// The current status of the request.
  final Status? status;

  GetBackendAPIModelsResponse({
    this.modelIntrospectionSchema,
    this.models,
    this.status,
  });

  factory GetBackendAPIModelsResponse.fromJson(Map<String, dynamic> json) {
    return GetBackendAPIModelsResponse(
      modelIntrospectionSchema: json['modelIntrospectionSchema'] as String?,
      models: json['models'] as String?,
      status: (json['status'] as String?)?.let(Status.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final modelIntrospectionSchema = this.modelIntrospectionSchema;
    final models = this.models;
    final status = this.status;
    return {
      if (modelIntrospectionSchema != null)
        'modelIntrospectionSchema': modelIntrospectionSchema,
      if (models != null) 'models': models,
      if (status != null) 'status': status.value,
    };
  }
}

/// @nodoc
class GetBackendAuthResponse {
  /// The app ID.
  final String? appId;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// If the request fails, this error is returned.
  final String? error;

  /// The resource configuration for authorization requests to the backend of your
  /// Amplify project.
  final CreateBackendAuthResourceConfig? resourceConfig;

  /// The name of this resource.
  final String? resourceName;

  GetBackendAuthResponse({
    this.appId,
    this.backendEnvironmentName,
    this.error,
    this.resourceConfig,
    this.resourceName,
  });

  factory GetBackendAuthResponse.fromJson(Map<String, dynamic> json) {
    return GetBackendAuthResponse(
      appId: json['appId'] as String?,
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      error: json['error'] as String?,
      resourceConfig: json['resourceConfig'] != null
          ? CreateBackendAuthResourceConfig.fromJson(
              json['resourceConfig'] as Map<String, dynamic>)
          : null,
      resourceName: json['resourceName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final error = this.error;
    final resourceConfig = this.resourceConfig;
    final resourceName = this.resourceName;
    return {
      if (appId != null) 'appId': appId,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (error != null) 'error': error,
      if (resourceConfig != null) 'resourceConfig': resourceConfig,
      if (resourceName != null) 'resourceName': resourceName,
    };
  }
}

/// @nodoc
class GetBackendJobResponse {
  /// The app ID.
  final String? appId;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// The time when the job was created.
  final String? createTime;

  /// If the request fails, this error is returned.
  final String? error;

  /// The ID for the job.
  final String? jobId;

  /// The name of the operation.
  final String? operation;

  /// The current status of the request.
  final String? status;

  /// The time when the job was last updated.
  final String? updateTime;

  GetBackendJobResponse({
    this.appId,
    this.backendEnvironmentName,
    this.createTime,
    this.error,
    this.jobId,
    this.operation,
    this.status,
    this.updateTime,
  });

  factory GetBackendJobResponse.fromJson(Map<String, dynamic> json) {
    return GetBackendJobResponse(
      appId: json['appId'] as String?,
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      createTime: json['createTime'] as String?,
      error: json['error'] as String?,
      jobId: json['jobId'] as String?,
      operation: json['operation'] as String?,
      status: json['status'] as String?,
      updateTime: json['updateTime'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final createTime = this.createTime;
    final error = this.error;
    final jobId = this.jobId;
    final operation = this.operation;
    final status = this.status;
    final updateTime = this.updateTime;
    return {
      if (appId != null) 'appId': appId,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (createTime != null) 'createTime': createTime,
      if (error != null) 'error': error,
      if (jobId != null) 'jobId': jobId,
      if (operation != null) 'operation': operation,
      if (status != null) 'status': status,
      if (updateTime != null) 'updateTime': updateTime,
    };
  }
}

/// @nodoc
class GetBackendStorageResponse {
  /// The app ID.
  final String? appId;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// The resource configuration for the backend storage resource.
  final GetBackendStorageResourceConfig? resourceConfig;

  /// The name of the storage resource.
  final String? resourceName;

  GetBackendStorageResponse({
    this.appId,
    this.backendEnvironmentName,
    this.resourceConfig,
    this.resourceName,
  });

  factory GetBackendStorageResponse.fromJson(Map<String, dynamic> json) {
    return GetBackendStorageResponse(
      appId: json['appId'] as String?,
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      resourceConfig: json['resourceConfig'] != null
          ? GetBackendStorageResourceConfig.fromJson(
              json['resourceConfig'] as Map<String, dynamic>)
          : null,
      resourceName: json['resourceName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final resourceConfig = this.resourceConfig;
    final resourceName = this.resourceName;
    return {
      if (appId != null) 'appId': appId,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (resourceConfig != null) 'resourceConfig': resourceConfig,
      if (resourceName != null) 'resourceName': resourceName,
    };
  }
}

/// @nodoc
class GetTokenResponse {
  /// The app ID.
  final String? appId;

  /// The one-time challenge code for authenticating into the Amplify Admin UI.
  final String? challengeCode;

  /// A unique ID provided when creating a new challenge token.
  final String? sessionId;

  /// The expiry time for the one-time generated token code.
  final String? ttl;

  GetTokenResponse({
    this.appId,
    this.challengeCode,
    this.sessionId,
    this.ttl,
  });

  factory GetTokenResponse.fromJson(Map<String, dynamic> json) {
    return GetTokenResponse(
      appId: json['appId'] as String?,
      challengeCode: json['challengeCode'] as String?,
      sessionId: json['sessionId'] as String?,
      ttl: json['ttl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final challengeCode = this.challengeCode;
    final sessionId = this.sessionId;
    final ttl = this.ttl;
    return {
      if (appId != null) 'appId': appId,
      if (challengeCode != null) 'challengeCode': challengeCode,
      if (sessionId != null) 'sessionId': sessionId,
      if (ttl != null) 'ttl': ttl,
    };
  }
}

/// @nodoc
class ImportBackendAuthResponse {
  /// The app ID.
  final String? appId;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// If the request fails, this error is returned.
  final String? error;

  /// The ID for the job.
  final String? jobId;

  /// The name of the operation.
  final String? operation;

  /// The current status of the request.
  final String? status;

  ImportBackendAuthResponse({
    this.appId,
    this.backendEnvironmentName,
    this.error,
    this.jobId,
    this.operation,
    this.status,
  });

  factory ImportBackendAuthResponse.fromJson(Map<String, dynamic> json) {
    return ImportBackendAuthResponse(
      appId: json['appId'] as String?,
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      error: json['error'] as String?,
      jobId: json['jobId'] as String?,
      operation: json['operation'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final error = this.error;
    final jobId = this.jobId;
    final operation = this.operation;
    final status = this.status;
    return {
      if (appId != null) 'appId': appId,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (error != null) 'error': error,
      if (jobId != null) 'jobId': jobId,
      if (operation != null) 'operation': operation,
      if (status != null) 'status': status,
    };
  }
}

/// @nodoc
class ImportBackendStorageResponse {
  /// The app ID.
  final String? appId;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// The ID for the job.
  final String? jobId;

  /// The current status of the request.
  final String? status;

  ImportBackendStorageResponse({
    this.appId,
    this.backendEnvironmentName,
    this.jobId,
    this.status,
  });

  factory ImportBackendStorageResponse.fromJson(Map<String, dynamic> json) {
    return ImportBackendStorageResponse(
      appId: json['appId'] as String?,
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      jobId: json['jobId'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final jobId = this.jobId;
    final status = this.status;
    return {
      if (appId != null) 'appId': appId,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (jobId != null) 'jobId': jobId,
      if (status != null) 'status': status,
    };
  }
}

/// @nodoc
class ListBackendJobsResponse {
  /// An array of jobs and their properties.
  final List<BackendJobRespObj>? jobs;

  /// The token for the next set of results.
  final String? nextToken;

  ListBackendJobsResponse({
    this.jobs,
    this.nextToken,
  });

  factory ListBackendJobsResponse.fromJson(Map<String, dynamic> json) {
    return ListBackendJobsResponse(
      jobs: (json['jobs'] as List?)
          ?.nonNulls
          .map((e) => BackendJobRespObj.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final jobs = this.jobs;
    final nextToken = this.nextToken;
    return {
      if (jobs != null) 'jobs': jobs,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListS3BucketsResponse {
  /// The list of S3 buckets.
  final List<S3BucketInfo>? buckets;

  /// Reserved for future use.
  final String? nextToken;

  ListS3BucketsResponse({
    this.buckets,
    this.nextToken,
  });

  factory ListS3BucketsResponse.fromJson(Map<String, dynamic> json) {
    return ListS3BucketsResponse(
      buckets: (json['buckets'] as List?)
          ?.nonNulls
          .map((e) => S3BucketInfo.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final buckets = this.buckets;
    final nextToken = this.nextToken;
    return {
      if (buckets != null) 'buckets': buckets,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class RemoveAllBackendsResponse {
  /// The app ID.
  final String? appId;

  /// If the request fails, this error is returned.
  final String? error;

  /// The ID for the job.
  final String? jobId;

  /// The name of the operation.
  final String? operation;

  /// The current status of the request.
  final String? status;

  RemoveAllBackendsResponse({
    this.appId,
    this.error,
    this.jobId,
    this.operation,
    this.status,
  });

  factory RemoveAllBackendsResponse.fromJson(Map<String, dynamic> json) {
    return RemoveAllBackendsResponse(
      appId: json['appId'] as String?,
      error: json['error'] as String?,
      jobId: json['jobId'] as String?,
      operation: json['operation'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final error = this.error;
    final jobId = this.jobId;
    final operation = this.operation;
    final status = this.status;
    return {
      if (appId != null) 'appId': appId,
      if (error != null) 'error': error,
      if (jobId != null) 'jobId': jobId,
      if (operation != null) 'operation': operation,
      if (status != null) 'status': status,
    };
  }
}

/// @nodoc
class RemoveBackendConfigResponse {
  /// If the request fails, this error is returned.
  final String? error;

  RemoveBackendConfigResponse({
    this.error,
  });

  factory RemoveBackendConfigResponse.fromJson(Map<String, dynamic> json) {
    return RemoveBackendConfigResponse(
      error: json['error'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final error = this.error;
    return {
      if (error != null) 'error': error,
    };
  }
}

/// @nodoc
class UpdateBackendAPIResponse {
  /// The app ID.
  final String? appId;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// If the request fails, this error is returned.
  final String? error;

  /// The ID for the job.
  final String? jobId;

  /// The name of the operation.
  final String? operation;

  /// The current status of the request.
  final String? status;

  UpdateBackendAPIResponse({
    this.appId,
    this.backendEnvironmentName,
    this.error,
    this.jobId,
    this.operation,
    this.status,
  });

  factory UpdateBackendAPIResponse.fromJson(Map<String, dynamic> json) {
    return UpdateBackendAPIResponse(
      appId: json['appId'] as String?,
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      error: json['error'] as String?,
      jobId: json['jobId'] as String?,
      operation: json['operation'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final error = this.error;
    final jobId = this.jobId;
    final operation = this.operation;
    final status = this.status;
    return {
      if (appId != null) 'appId': appId,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (error != null) 'error': error,
      if (jobId != null) 'jobId': jobId,
      if (operation != null) 'operation': operation,
      if (status != null) 'status': status,
    };
  }
}

/// @nodoc
class UpdateBackendAuthResponse {
  /// The app ID.
  final String? appId;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// If the request fails, this error is returned.
  final String? error;

  /// The ID for the job.
  final String? jobId;

  /// The name of the operation.
  final String? operation;

  /// The current status of the request.
  final String? status;

  UpdateBackendAuthResponse({
    this.appId,
    this.backendEnvironmentName,
    this.error,
    this.jobId,
    this.operation,
    this.status,
  });

  factory UpdateBackendAuthResponse.fromJson(Map<String, dynamic> json) {
    return UpdateBackendAuthResponse(
      appId: json['appId'] as String?,
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      error: json['error'] as String?,
      jobId: json['jobId'] as String?,
      operation: json['operation'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final error = this.error;
    final jobId = this.jobId;
    final operation = this.operation;
    final status = this.status;
    return {
      if (appId != null) 'appId': appId,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (error != null) 'error': error,
      if (jobId != null) 'jobId': jobId,
      if (operation != null) 'operation': operation,
      if (status != null) 'status': status,
    };
  }
}

/// @nodoc
class UpdateBackendConfigResponse {
  /// The app ID.
  final String? appId;

  /// The app ID for the backend manager.
  final String? backendManagerAppId;

  /// If the request fails, this error is returned.
  final String? error;

  /// Describes the Amazon Cognito configurations for the Admin UI auth resource
  /// to log in with.
  final LoginAuthConfigReqObj? loginAuthConfig;

  UpdateBackendConfigResponse({
    this.appId,
    this.backendManagerAppId,
    this.error,
    this.loginAuthConfig,
  });

  factory UpdateBackendConfigResponse.fromJson(Map<String, dynamic> json) {
    return UpdateBackendConfigResponse(
      appId: json['appId'] as String?,
      backendManagerAppId: json['backendManagerAppId'] as String?,
      error: json['error'] as String?,
      loginAuthConfig: json['loginAuthConfig'] != null
          ? LoginAuthConfigReqObj.fromJson(
              json['loginAuthConfig'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendManagerAppId = this.backendManagerAppId;
    final error = this.error;
    final loginAuthConfig = this.loginAuthConfig;
    return {
      if (appId != null) 'appId': appId,
      if (backendManagerAppId != null)
        'backendManagerAppId': backendManagerAppId,
      if (error != null) 'error': error,
      if (loginAuthConfig != null) 'loginAuthConfig': loginAuthConfig,
    };
  }
}

/// @nodoc
class UpdateBackendJobResponse {
  /// The app ID.
  final String? appId;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// The time when the job was created.
  final String? createTime;

  /// If the request fails, this error is returned.
  final String? error;

  /// The ID for the job.
  final String? jobId;

  /// The name of the operation.
  final String? operation;

  /// The current status of the request.
  final String? status;

  /// The time when the job was last updated.
  final String? updateTime;

  UpdateBackendJobResponse({
    this.appId,
    this.backendEnvironmentName,
    this.createTime,
    this.error,
    this.jobId,
    this.operation,
    this.status,
    this.updateTime,
  });

  factory UpdateBackendJobResponse.fromJson(Map<String, dynamic> json) {
    return UpdateBackendJobResponse(
      appId: json['appId'] as String?,
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      createTime: json['createTime'] as String?,
      error: json['error'] as String?,
      jobId: json['jobId'] as String?,
      operation: json['operation'] as String?,
      status: json['status'] as String?,
      updateTime: json['updateTime'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final createTime = this.createTime;
    final error = this.error;
    final jobId = this.jobId;
    final operation = this.operation;
    final status = this.status;
    final updateTime = this.updateTime;
    return {
      if (appId != null) 'appId': appId,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (createTime != null) 'createTime': createTime,
      if (error != null) 'error': error,
      if (jobId != null) 'jobId': jobId,
      if (operation != null) 'operation': operation,
      if (status != null) 'status': status,
      if (updateTime != null) 'updateTime': updateTime,
    };
  }
}

/// @nodoc
class UpdateBackendStorageResponse {
  /// The app ID.
  final String? appId;

  /// The name of the backend environment.
  final String? backendEnvironmentName;

  /// The ID for the job.
  final String? jobId;

  /// The current status of the request.
  final String? status;

  UpdateBackendStorageResponse({
    this.appId,
    this.backendEnvironmentName,
    this.jobId,
    this.status,
  });

  factory UpdateBackendStorageResponse.fromJson(Map<String, dynamic> json) {
    return UpdateBackendStorageResponse(
      appId: json['appId'] as String?,
      backendEnvironmentName: json['backendEnvironmentName'] as String?,
      jobId: json['jobId'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final jobId = this.jobId;
    final status = this.status;
    return {
      if (appId != null) 'appId': appId,
      if (backendEnvironmentName != null)
        'backendEnvironmentName': backendEnvironmentName,
      if (jobId != null) 'jobId': jobId,
      if (status != null) 'status': status,
    };
  }
}

/// The resource configuration for updating backend storage.
///
/// @nodoc
class UpdateBackendStorageResourceConfig {
  /// The authorization configuration for the storage S3 bucket.
  final BackendStoragePermissions permissions;

  /// The name of the storage service.
  final ServiceName serviceName;

  UpdateBackendStorageResourceConfig({
    required this.permissions,
    required this.serviceName,
  });

  Map<String, dynamic> toJson() {
    final permissions = this.permissions;
    final serviceName = this.serviceName;
    return {
      'permissions': permissions,
      'serviceName': serviceName.value,
    };
  }
}

/// Describes the read, write, and delete permissions users have against your
/// storage S3 bucket.
///
/// @nodoc
class BackendStoragePermissions {
  /// Lists all authenticated user read, write, and delete permissions for your S3
  /// bucket.
  final List<AuthenticatedElement> authenticated;

  /// Lists all unauthenticated user read, write, and delete permissions for your
  /// S3 bucket.
  final List<UnAuthenticatedElement>? unAuthenticated;

  BackendStoragePermissions({
    required this.authenticated,
    this.unAuthenticated,
  });

  factory BackendStoragePermissions.fromJson(Map<String, dynamic> json) {
    return BackendStoragePermissions(
      authenticated: ((json['authenticated'] as List?) ?? const [])
          .nonNulls
          .map((e) => AuthenticatedElement.fromString((e as String)))
          .toList(),
      unAuthenticated: (json['unAuthenticated'] as List?)
          ?.nonNulls
          .map((e) => UnAuthenticatedElement.fromString((e as String)))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final authenticated = this.authenticated;
    final unAuthenticated = this.unAuthenticated;
    return {
      'authenticated': authenticated.map((e) => e.value).toList(),
      if (unAuthenticated != null)
        'unAuthenticated': unAuthenticated.map((e) => e.value).toList(),
    };
  }
}

/// @nodoc
class ServiceName {
  static const s3 = ServiceName._('S3');

  final String value;

  const ServiceName._(this.value);

  static const values = [s3];

  static ServiceName fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ServiceName._(value));

  @override
  bool operator ==(other) => other is ServiceName && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class UnAuthenticatedElement {
  static const read = UnAuthenticatedElement._('READ');
  static const createAndUpdate = UnAuthenticatedElement._('CREATE_AND_UPDATE');
  static const delete = UnAuthenticatedElement._('DELETE');

  final String value;

  const UnAuthenticatedElement._(this.value);

  static const values = [read, createAndUpdate, delete];

  static UnAuthenticatedElement fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => UnAuthenticatedElement._(value));

  @override
  bool operator ==(other) =>
      other is UnAuthenticatedElement && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AuthenticatedElement {
  static const read = AuthenticatedElement._('READ');
  static const createAndUpdate = AuthenticatedElement._('CREATE_AND_UPDATE');
  static const delete = AuthenticatedElement._('DELETE');

  final String value;

  const AuthenticatedElement._(this.value);

  static const values = [read, createAndUpdate, delete];

  static AuthenticatedElement fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AuthenticatedElement._(value));

  @override
  bool operator ==(other) =>
      other is AuthenticatedElement && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The request object for this operation.
///
/// @nodoc
class LoginAuthConfigReqObj {
  /// The Amazon Cognito identity pool ID used for the Amplify Admin UI login
  /// authorization.
  final String? awsCognitoIdentityPoolId;

  /// The AWS Region for the Amplify Admin UI login.
  final String? awsCognitoRegion;

  /// The Amazon Cognito user pool ID used for Amplify Admin UI login
  /// authentication.
  final String? awsUserPoolsId;

  /// The web client ID for the Amazon Cognito user pools.
  final String? awsUserPoolsWebClientId;

  LoginAuthConfigReqObj({
    this.awsCognitoIdentityPoolId,
    this.awsCognitoRegion,
    this.awsUserPoolsId,
    this.awsUserPoolsWebClientId,
  });

  factory LoginAuthConfigReqObj.fromJson(Map<String, dynamic> json) {
    return LoginAuthConfigReqObj(
      awsCognitoIdentityPoolId: json['aws_cognito_identity_pool_id'] as String?,
      awsCognitoRegion: json['aws_cognito_region'] as String?,
      awsUserPoolsId: json['aws_user_pools_id'] as String?,
      awsUserPoolsWebClientId: json['aws_user_pools_web_client_id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final awsCognitoIdentityPoolId = this.awsCognitoIdentityPoolId;
    final awsCognitoRegion = this.awsCognitoRegion;
    final awsUserPoolsId = this.awsUserPoolsId;
    final awsUserPoolsWebClientId = this.awsUserPoolsWebClientId;
    return {
      if (awsCognitoIdentityPoolId != null)
        'aws_cognito_identity_pool_id': awsCognitoIdentityPoolId,
      if (awsCognitoRegion != null) 'aws_cognito_region': awsCognitoRegion,
      if (awsUserPoolsId != null) 'aws_user_pools_id': awsUserPoolsId,
      if (awsUserPoolsWebClientId != null)
        'aws_user_pools_web_client_id': awsUserPoolsWebClientId,
    };
  }
}

/// Defines the resource configuration when updating an authentication resource
/// in your Amplify project.
///
/// @nodoc
class UpdateBackendAuthResourceConfig {
  /// Defines the service name to use when configuring an authentication resource
  /// in your Amplify project.
  final AuthResources authResources;

  /// Defines the service name to use when configuring an authentication resource
  /// in your Amplify project.
  final Service service;

  /// Describes the authentication configuration for the Amazon Cognito user pool,
  /// provisioned as a part of your auth resource in the Amplify project.
  final UpdateBackendAuthUserPoolConfig userPoolConfigs;

  /// Describes the authorization configuration for the Amazon Cognito identity
  /// pool, provisioned as a part of your auth resource in the Amplify project.
  final UpdateBackendAuthIdentityPoolConfig? identityPoolConfigs;

  UpdateBackendAuthResourceConfig({
    required this.authResources,
    required this.service,
    required this.userPoolConfigs,
    this.identityPoolConfigs,
  });

  Map<String, dynamic> toJson() {
    final authResources = this.authResources;
    final service = this.service;
    final userPoolConfigs = this.userPoolConfigs;
    final identityPoolConfigs = this.identityPoolConfigs;
    return {
      'authResources': authResources.value,
      'service': service.value,
      'userPoolConfigs': userPoolConfigs,
      if (identityPoolConfigs != null)
        'identityPoolConfigs': identityPoolConfigs,
    };
  }
}

/// @nodoc
class AuthResources {
  static const userPoolOnly = AuthResources._('USER_POOL_ONLY');
  static const identityPoolAndUserPool =
      AuthResources._('IDENTITY_POOL_AND_USER_POOL');

  final String value;

  const AuthResources._(this.value);

  static const values = [userPoolOnly, identityPoolAndUserPool];

  static AuthResources fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AuthResources._(value));

  @override
  bool operator ==(other) => other is AuthResources && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the authorization configuration for the Amazon Cognito identity
/// pool, provisioned as a part of your auth resource in the Amplify project.
///
/// @nodoc
class UpdateBackendAuthIdentityPoolConfig {
  /// A boolean value that can be set to allow or disallow guest-level
  /// authorization into your Amplify app.
  final bool? unauthenticatedLogin;

  UpdateBackendAuthIdentityPoolConfig({
    this.unauthenticatedLogin,
  });

  Map<String, dynamic> toJson() {
    final unauthenticatedLogin = this.unauthenticatedLogin;
    return {
      if (unauthenticatedLogin != null)
        'unauthenticatedLogin': unauthenticatedLogin,
    };
  }
}

/// @nodoc
class Service {
  static const cognito = Service._('COGNITO');

  final String value;

  const Service._(this.value);

  static const values = [cognito];

  static Service fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => Service._(value));

  @override
  bool operator ==(other) => other is Service && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the Amazon Cognito user pool configuration for the authorization
/// resource to be configured for your Amplify project on an update.
///
/// @nodoc
class UpdateBackendAuthUserPoolConfig {
  /// <b>(DEPRECATED)</b> Describes the forgot password policy for your Amazon
  /// Cognito user pool, configured as a part of your Amplify project.
  final UpdateBackendAuthForgotPasswordConfig? forgotPassword;

  /// Describes whether to apply multi-factor authentication policies for your
  /// Amazon Cognito user pool configured as a part of your Amplify project.
  final UpdateBackendAuthMFAConfig? mfa;

  /// Describes the OAuth policy and rules for your Amazon Cognito user pool,
  /// configured as a part of your Amplify project.
  final UpdateBackendAuthOAuthConfig? oAuth;

  /// Describes the password policy for your Amazon Cognito user pool, configured
  /// as a part of your Amplify project.
  final UpdateBackendAuthPasswordPolicyConfig? passwordPolicy;

  /// Describes the email or SMS verification message for your Amazon Cognito user
  /// pool, configured as a part of your Amplify project.
  final UpdateBackendAuthVerificationMessageConfig? verificationMessage;

  UpdateBackendAuthUserPoolConfig({
    this.forgotPassword,
    this.mfa,
    this.oAuth,
    this.passwordPolicy,
    this.verificationMessage,
  });

  Map<String, dynamic> toJson() {
    final forgotPassword = this.forgotPassword;
    final mfa = this.mfa;
    final oAuth = this.oAuth;
    final passwordPolicy = this.passwordPolicy;
    final verificationMessage = this.verificationMessage;
    return {
      if (forgotPassword != null) 'forgotPassword': forgotPassword,
      if (mfa != null) 'mfa': mfa,
      if (oAuth != null) 'oAuth': oAuth,
      if (passwordPolicy != null) 'passwordPolicy': passwordPolicy,
      if (verificationMessage != null)
        'verificationMessage': verificationMessage,
    };
  }
}

/// <b>(DEPRECATED)</b> Describes the forgot password policy for authenticating
/// into the Amplify app.
///
/// @nodoc
class UpdateBackendAuthForgotPasswordConfig {
  /// <b>(DEPRECATED)</b> Describes which mode to use (either SMS or email) to
  /// deliver messages to app users that want to recover their password.
  final DeliveryMethod? deliveryMethod;

  /// <b>(DEPRECATED)</b> The configuration for the email sent when an app user
  /// forgets their password.
  final EmailSettings? emailSettings;

  /// <b>(DEPRECATED)</b> The configuration for the SMS message sent when an
  /// Amplify app user forgets their password.
  final SmsSettings? smsSettings;

  UpdateBackendAuthForgotPasswordConfig({
    this.deliveryMethod,
    this.emailSettings,
    this.smsSettings,
  });

  Map<String, dynamic> toJson() {
    final deliveryMethod = this.deliveryMethod;
    final emailSettings = this.emailSettings;
    final smsSettings = this.smsSettings;
    return {
      if (deliveryMethod != null) 'deliveryMethod': deliveryMethod.value,
      if (emailSettings != null) 'emailSettings': emailSettings,
      if (smsSettings != null) 'smsSettings': smsSettings,
    };
  }
}

/// Updates the multi-factor authentication (MFA) configuration for the backend
/// of your Amplify project.
///
/// @nodoc
class UpdateBackendAuthMFAConfig {
  /// The MFA mode for the backend of your Amplify project.
  final MFAMode? mFAMode;

  /// The settings of your MFA configuration for the backend of your Amplify
  /// project.
  final Settings? settings;

  UpdateBackendAuthMFAConfig({
    this.mFAMode,
    this.settings,
  });

  Map<String, dynamic> toJson() {
    final mFAMode = this.mFAMode;
    final settings = this.settings;
    return {
      if (mFAMode != null) 'MFAMode': mFAMode.value,
      if (settings != null) 'settings': settings,
    };
  }
}

/// The OAuth configurations for authenticating users into your Amplify app.
///
/// @nodoc
class UpdateBackendAuthOAuthConfig {
  /// The Amazon Cognito domain prefix used to create a hosted UI for
  /// authentication.
  final String? domainPrefix;

  /// The OAuth grant type to allow app users to authenticate from your Amplify
  /// app.
  final OAuthGrantType? oAuthGrantType;

  /// The list of OAuth-related flows that can allow users to authenticate from
  /// your Amplify app.
  final List<OAuthScopesElement>? oAuthScopes;

  /// Redirect URLs that OAuth uses when a user signs in to an Amplify app.
  final List<String>? redirectSignInURIs;

  /// Redirect URLs that OAuth uses when a user signs out of an Amplify app.
  final List<String>? redirectSignOutURIs;

  /// Describes third-party social federation configurations for allowing your
  /// users to sign in with OAuth.
  final SocialProviderSettings? socialProviderSettings;

  UpdateBackendAuthOAuthConfig({
    this.domainPrefix,
    this.oAuthGrantType,
    this.oAuthScopes,
    this.redirectSignInURIs,
    this.redirectSignOutURIs,
    this.socialProviderSettings,
  });

  Map<String, dynamic> toJson() {
    final domainPrefix = this.domainPrefix;
    final oAuthGrantType = this.oAuthGrantType;
    final oAuthScopes = this.oAuthScopes;
    final redirectSignInURIs = this.redirectSignInURIs;
    final redirectSignOutURIs = this.redirectSignOutURIs;
    final socialProviderSettings = this.socialProviderSettings;
    return {
      if (domainPrefix != null) 'domainPrefix': domainPrefix,
      if (oAuthGrantType != null) 'oAuthGrantType': oAuthGrantType.value,
      if (oAuthScopes != null)
        'oAuthScopes': oAuthScopes.map((e) => e.value).toList(),
      if (redirectSignInURIs != null) 'redirectSignInURIs': redirectSignInURIs,
      if (redirectSignOutURIs != null)
        'redirectSignOutURIs': redirectSignOutURIs,
      if (socialProviderSettings != null)
        'socialProviderSettings': socialProviderSettings,
    };
  }
}

/// Describes the password policy for your Amazon Cognito user pool configured
/// as a part of your Amplify project.
///
/// @nodoc
class UpdateBackendAuthPasswordPolicyConfig {
  /// Describes additional constraints on password requirements to sign in to the
  /// auth resource, configured as a part of your Amplify project.
  final List<AdditionalConstraintsElement>? additionalConstraints;

  /// Describes the minimum length of the password required to sign in to the auth
  /// resource, configured as a part of your Amplify project.
  final double? minimumLength;

  UpdateBackendAuthPasswordPolicyConfig({
    this.additionalConstraints,
    this.minimumLength,
  });

  Map<String, dynamic> toJson() {
    final additionalConstraints = this.additionalConstraints;
    final minimumLength = this.minimumLength;
    return {
      if (additionalConstraints != null)
        'additionalConstraints':
            additionalConstraints.map((e) => e.value).toList(),
      if (minimumLength != null)
        'minimumLength': _s.encodeJsonDouble(minimumLength),
    };
  }
}

/// Updates the configuration of the email or SMS message for the auth resource
/// configured for your Amplify project.
///
/// @nodoc
class UpdateBackendAuthVerificationMessageConfig {
  /// The type of verification message to send.
  final DeliveryMethod deliveryMethod;

  /// The settings for the email message.
  final EmailSettings? emailSettings;

  /// The settings for the SMS message.
  final SmsSettings? smsSettings;

  UpdateBackendAuthVerificationMessageConfig({
    required this.deliveryMethod,
    this.emailSettings,
    this.smsSettings,
  });

  Map<String, dynamic> toJson() {
    final deliveryMethod = this.deliveryMethod;
    final emailSettings = this.emailSettings;
    final smsSettings = this.smsSettings;
    return {
      'deliveryMethod': deliveryMethod.value,
      if (emailSettings != null) 'emailSettings': emailSettings,
      if (smsSettings != null) 'smsSettings': smsSettings,
    };
  }
}

/// The type of verification message to send.
///
/// @nodoc
class DeliveryMethod {
  static const email = DeliveryMethod._('EMAIL');
  static const sms = DeliveryMethod._('SMS');

  final String value;

  const DeliveryMethod._(this.value);

  static const values = [email, sms];

  static DeliveryMethod fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DeliveryMethod._(value));

  @override
  bool operator ==(other) => other is DeliveryMethod && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The configuration for the email sent when an app user forgets their
/// password.
///
/// @nodoc
class EmailSettings {
  /// The contents of the email message.
  final String? emailMessage;

  /// The contents of the subject line of the email message.
  final String? emailSubject;

  EmailSettings({
    this.emailMessage,
    this.emailSubject,
  });

  factory EmailSettings.fromJson(Map<String, dynamic> json) {
    return EmailSettings(
      emailMessage: json['emailMessage'] as String?,
      emailSubject: json['emailSubject'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final emailMessage = this.emailMessage;
    final emailSubject = this.emailSubject;
    return {
      if (emailMessage != null) 'emailMessage': emailMessage,
      if (emailSubject != null) 'emailSubject': emailSubject,
    };
  }
}

/// SMS settings for authentication.
///
/// @nodoc
class SmsSettings {
  /// The contents of the SMS message.
  final String? smsMessage;

  SmsSettings({
    this.smsMessage,
  });

  factory SmsSettings.fromJson(Map<String, dynamic> json) {
    return SmsSettings(
      smsMessage: json['smsMessage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final smsMessage = this.smsMessage;
    return {
      if (smsMessage != null) 'smsMessage': smsMessage,
    };
  }
}

/// @nodoc
class AdditionalConstraintsElement {
  static const requireDigit = AdditionalConstraintsElement._('REQUIRE_DIGIT');
  static const requireLowercase =
      AdditionalConstraintsElement._('REQUIRE_LOWERCASE');
  static const requireSymbol = AdditionalConstraintsElement._('REQUIRE_SYMBOL');
  static const requireUppercase =
      AdditionalConstraintsElement._('REQUIRE_UPPERCASE');

  final String value;

  const AdditionalConstraintsElement._(this.value);

  static const values = [
    requireDigit,
    requireLowercase,
    requireSymbol,
    requireUppercase
  ];

  static AdditionalConstraintsElement fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AdditionalConstraintsElement._(value));

  @override
  bool operator ==(other) =>
      other is AdditionalConstraintsElement && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class OAuthGrantType {
  static const code = OAuthGrantType._('CODE');
  static const implicit = OAuthGrantType._('IMPLICIT');

  final String value;

  const OAuthGrantType._(this.value);

  static const values = [code, implicit];

  static OAuthGrantType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => OAuthGrantType._(value));

  @override
  bool operator ==(other) => other is OAuthGrantType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The settings for using the social identity providers for access to your
/// Amplify app.
///
/// @nodoc
class SocialProviderSettings {
  final BackendAuthSocialProviderConfig? facebook;
  final BackendAuthSocialProviderConfig? google;
  final BackendAuthSocialProviderConfig? loginWithAmazon;
  final BackendAuthAppleProviderConfig? signInWithApple;

  SocialProviderSettings({
    this.facebook,
    this.google,
    this.loginWithAmazon,
    this.signInWithApple,
  });

  factory SocialProviderSettings.fromJson(Map<String, dynamic> json) {
    return SocialProviderSettings(
      facebook: json['Facebook'] != null
          ? BackendAuthSocialProviderConfig.fromJson(
              json['Facebook'] as Map<String, dynamic>)
          : null,
      google: json['Google'] != null
          ? BackendAuthSocialProviderConfig.fromJson(
              json['Google'] as Map<String, dynamic>)
          : null,
      loginWithAmazon: json['LoginWithAmazon'] != null
          ? BackendAuthSocialProviderConfig.fromJson(
              json['LoginWithAmazon'] as Map<String, dynamic>)
          : null,
      signInWithApple: json['SignInWithApple'] != null
          ? BackendAuthAppleProviderConfig.fromJson(
              json['SignInWithApple'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final facebook = this.facebook;
    final google = this.google;
    final loginWithAmazon = this.loginWithAmazon;
    final signInWithApple = this.signInWithApple;
    return {
      if (facebook != null) 'Facebook': facebook,
      if (google != null) 'Google': google,
      if (loginWithAmazon != null) 'LoginWithAmazon': loginWithAmazon,
      if (signInWithApple != null) 'SignInWithApple': signInWithApple,
    };
  }
}

/// Describes third-party social federation configurations for allowing your app
/// users to sign in using OAuth.
///
/// @nodoc
class BackendAuthSocialProviderConfig {
  /// Describes the client_id, which can be obtained from the third-party social
  /// federation provider.
  final String? clientId;

  /// Describes the client_secret, which can be obtained from third-party social
  /// federation providers.
  final String? clientSecret;

  BackendAuthSocialProviderConfig({
    this.clientId,
    this.clientSecret,
  });

  factory BackendAuthSocialProviderConfig.fromJson(Map<String, dynamic> json) {
    return BackendAuthSocialProviderConfig(
      clientId: json['client_id'] as String?,
      clientSecret: json['client_secret'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final clientId = this.clientId;
    final clientSecret = this.clientSecret;
    return {
      if (clientId != null) 'client_id': clientId,
      if (clientSecret != null) 'client_secret': clientSecret,
    };
  }
}

/// Describes Apple social federation configurations for allowing your app users
/// to sign in using OAuth.
///
/// @nodoc
class BackendAuthAppleProviderConfig {
  /// Describes the client_id (also called Services ID) that comes from Apple.
  final String? clientId;

  /// Describes the key_id that comes from Apple.
  final String? keyId;

  /// Describes the private_key that comes from Apple.
  final String? privateKey;

  /// Describes the team_id that comes from Apple.
  final String? teamId;

  BackendAuthAppleProviderConfig({
    this.clientId,
    this.keyId,
    this.privateKey,
    this.teamId,
  });

  factory BackendAuthAppleProviderConfig.fromJson(Map<String, dynamic> json) {
    return BackendAuthAppleProviderConfig(
      clientId: json['client_id'] as String?,
      keyId: json['key_id'] as String?,
      privateKey: json['private_key'] as String?,
      teamId: json['team_id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final clientId = this.clientId;
    final keyId = this.keyId;
    final privateKey = this.privateKey;
    final teamId = this.teamId;
    return {
      if (clientId != null) 'client_id': clientId,
      if (keyId != null) 'key_id': keyId,
      if (privateKey != null) 'private_key': privateKey,
      if (teamId != null) 'team_id': teamId,
    };
  }
}

/// @nodoc
class OAuthScopesElement {
  static const phone = OAuthScopesElement._('PHONE');
  static const email = OAuthScopesElement._('EMAIL');
  static const openid = OAuthScopesElement._('OPENID');
  static const profile = OAuthScopesElement._('PROFILE');
  static const awsCognitoSigninUserAdmin =
      OAuthScopesElement._('AWS_COGNITO_SIGNIN_USER_ADMIN');

  final String value;

  const OAuthScopesElement._(this.value);

  static const values = [
    phone,
    email,
    openid,
    profile,
    awsCognitoSigninUserAdmin
  ];

  static OAuthScopesElement fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => OAuthScopesElement._(value));

  @override
  bool operator ==(other) =>
      other is OAuthScopesElement && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class MFAMode {
  static const on = MFAMode._('ON');
  static const off = MFAMode._('OFF');
  static const optional = MFAMode._('OPTIONAL');

  final String value;

  const MFAMode._(this.value);

  static const values = [on, off, optional];

  static MFAMode fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => MFAMode._(value));

  @override
  bool operator ==(other) => other is MFAMode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The settings of your MFA configuration for the backend of your Amplify
/// project.
///
/// @nodoc
class Settings {
  /// The supported MFA types.
  final List<MfaTypesElement>? mfaTypes;

  /// The body of the SMS message.
  final String? smsMessage;

  Settings({
    this.mfaTypes,
    this.smsMessage,
  });

  factory Settings.fromJson(Map<String, dynamic> json) {
    return Settings(
      mfaTypes: (json['mfaTypes'] as List?)
          ?.nonNulls
          .map((e) => MfaTypesElement.fromString((e as String)))
          .toList(),
      smsMessage: json['smsMessage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final mfaTypes = this.mfaTypes;
    final smsMessage = this.smsMessage;
    return {
      if (mfaTypes != null) 'mfaTypes': mfaTypes.map((e) => e.value).toList(),
      if (smsMessage != null) 'smsMessage': smsMessage,
    };
  }
}

/// @nodoc
class MfaTypesElement {
  static const sms = MfaTypesElement._('SMS');
  static const totp = MfaTypesElement._('TOTP');

  final String value;

  const MfaTypesElement._(this.value);

  static const values = [sms, totp];

  static MfaTypesElement fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => MfaTypesElement._(value));

  @override
  bool operator ==(other) => other is MfaTypesElement && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The resource config for the data model, configured as a part of the Amplify
/// project.
///
/// @nodoc
class BackendAPIResourceConfig {
  /// Additional authentication methods used to interact with your data models.
  final List<BackendAPIAuthType>? additionalAuthTypes;

  /// The API name used to interact with the data model, configured as a part of
  /// your Amplify project.
  final String? apiName;

  /// The conflict resolution strategy for your data stored in the data models.
  final BackendAPIConflictResolution? conflictResolution;

  /// The default authentication type for interacting with the configured data
  /// models in your Amplify project.
  final BackendAPIAuthType? defaultAuthType;

  /// The service used to provision and interact with the data model.
  final String? service;

  /// The definition of the data model in the annotated transform of the GraphQL
  /// schema.
  final String? transformSchema;

  BackendAPIResourceConfig({
    this.additionalAuthTypes,
    this.apiName,
    this.conflictResolution,
    this.defaultAuthType,
    this.service,
    this.transformSchema,
  });

  factory BackendAPIResourceConfig.fromJson(Map<String, dynamic> json) {
    return BackendAPIResourceConfig(
      additionalAuthTypes: (json['additionalAuthTypes'] as List?)
          ?.nonNulls
          .map((e) => BackendAPIAuthType.fromJson(e as Map<String, dynamic>))
          .toList(),
      apiName: json['apiName'] as String?,
      conflictResolution: json['conflictResolution'] != null
          ? BackendAPIConflictResolution.fromJson(
              json['conflictResolution'] as Map<String, dynamic>)
          : null,
      defaultAuthType: json['defaultAuthType'] != null
          ? BackendAPIAuthType.fromJson(
              json['defaultAuthType'] as Map<String, dynamic>)
          : null,
      service: json['service'] as String?,
      transformSchema: json['transformSchema'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final additionalAuthTypes = this.additionalAuthTypes;
    final apiName = this.apiName;
    final conflictResolution = this.conflictResolution;
    final defaultAuthType = this.defaultAuthType;
    final service = this.service;
    final transformSchema = this.transformSchema;
    return {
      if (additionalAuthTypes != null)
        'additionalAuthTypes': additionalAuthTypes,
      if (apiName != null) 'apiName': apiName,
      if (conflictResolution != null) 'conflictResolution': conflictResolution,
      if (defaultAuthType != null) 'defaultAuthType': defaultAuthType,
      if (service != null) 'service': service,
      if (transformSchema != null) 'transformSchema': transformSchema,
    };
  }
}

/// Describes the conflict resolution configuration for your data model
/// configured in your Amplify project.
///
/// @nodoc
class BackendAPIConflictResolution {
  /// The strategy for conflict resolution.
  final ResolutionStrategy? resolutionStrategy;

  BackendAPIConflictResolution({
    this.resolutionStrategy,
  });

  factory BackendAPIConflictResolution.fromJson(Map<String, dynamic> json) {
    return BackendAPIConflictResolution(
      resolutionStrategy: (json['resolutionStrategy'] as String?)
          ?.let(ResolutionStrategy.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final resolutionStrategy = this.resolutionStrategy;
    return {
      if (resolutionStrategy != null)
        'resolutionStrategy': resolutionStrategy.value,
    };
  }
}

/// Describes the auth types for your configured data models.
///
/// @nodoc
class BackendAPIAuthType {
  /// Describes the authentication mode.
  final Mode? mode;

  /// Describes settings for the authentication mode.
  final BackendAPIAppSyncAuthSettings? settings;

  BackendAPIAuthType({
    this.mode,
    this.settings,
  });

  factory BackendAPIAuthType.fromJson(Map<String, dynamic> json) {
    return BackendAPIAuthType(
      mode: (json['mode'] as String?)?.let(Mode.fromString),
      settings: json['settings'] != null
          ? BackendAPIAppSyncAuthSettings.fromJson(
              json['settings'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final mode = this.mode;
    final settings = this.settings;
    return {
      if (mode != null) 'mode': mode.value,
      if (settings != null) 'settings': settings,
    };
  }
}

/// @nodoc
class Mode {
  static const apiKey = Mode._('API_KEY');
  static const awsIam = Mode._('AWS_IAM');
  static const amazonCognitoUserPools = Mode._('AMAZON_COGNITO_USER_POOLS');
  static const openidConnect = Mode._('OPENID_CONNECT');

  final String value;

  const Mode._(this.value);

  static const values = [apiKey, awsIam, amazonCognitoUserPools, openidConnect];

  static Mode fromString(String value) =>
      values.firstWhere((e) => e.value == value, orElse: () => Mode._(value));

  @override
  bool operator ==(other) => other is Mode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The authentication settings for accessing provisioned data models in your
/// Amplify project.
///
/// @nodoc
class BackendAPIAppSyncAuthSettings {
  /// The Amazon Cognito user pool ID, if Amazon Cognito was used as an
  /// authentication setting to access your data models.
  final String? cognitoUserPoolId;

  /// The API key description for API_KEY, if it was used as an authentication
  /// mechanism to access your data models.
  final String? description;

  /// The API key expiration time for API_KEY, if it was used as an authentication
  /// mechanism to access your data models.
  final double? expirationTime;

  /// The expiry time for the OpenID authentication mechanism.
  final String? openIDAuthTTL;

  /// The clientID for openID, if openID was used as an authentication setting to
  /// access your data models.
  final String? openIDClientId;

  /// The expiry time for the OpenID authentication mechanism.
  final String? openIDIatTTL;

  /// The openID issuer URL, if openID was used as an authentication setting to
  /// access your data models.
  final String? openIDIssueURL;

  /// The OpenID provider name, if OpenID was used as an authentication mechanism
  /// to access your data models.
  final String? openIDProviderName;

  BackendAPIAppSyncAuthSettings({
    this.cognitoUserPoolId,
    this.description,
    this.expirationTime,
    this.openIDAuthTTL,
    this.openIDClientId,
    this.openIDIatTTL,
    this.openIDIssueURL,
    this.openIDProviderName,
  });

  factory BackendAPIAppSyncAuthSettings.fromJson(Map<String, dynamic> json) {
    return BackendAPIAppSyncAuthSettings(
      cognitoUserPoolId: json['cognitoUserPoolId'] as String?,
      description: json['description'] as String?,
      expirationTime: _s.parseJsonDouble(json['expirationTime']),
      openIDAuthTTL: json['openIDAuthTTL'] as String?,
      openIDClientId: json['openIDClientId'] as String?,
      openIDIatTTL: json['openIDIatTTL'] as String?,
      openIDIssueURL: json['openIDIssueURL'] as String?,
      openIDProviderName: json['openIDProviderName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final cognitoUserPoolId = this.cognitoUserPoolId;
    final description = this.description;
    final expirationTime = this.expirationTime;
    final openIDAuthTTL = this.openIDAuthTTL;
    final openIDClientId = this.openIDClientId;
    final openIDIatTTL = this.openIDIatTTL;
    final openIDIssueURL = this.openIDIssueURL;
    final openIDProviderName = this.openIDProviderName;
    return {
      if (cognitoUserPoolId != null) 'cognitoUserPoolId': cognitoUserPoolId,
      if (description != null) 'description': description,
      if (expirationTime != null)
        'expirationTime': _s.encodeJsonDouble(expirationTime),
      if (openIDAuthTTL != null) 'openIDAuthTTL': openIDAuthTTL,
      if (openIDClientId != null) 'openIDClientId': openIDClientId,
      if (openIDIatTTL != null) 'openIDIatTTL': openIDIatTTL,
      if (openIDIssueURL != null) 'openIDIssueURL': openIDIssueURL,
      if (openIDProviderName != null) 'openIDProviderName': openIDProviderName,
    };
  }
}

/// @nodoc
class ResolutionStrategy {
  static const optimisticConcurrency =
      ResolutionStrategy._('OPTIMISTIC_CONCURRENCY');
  static const lambda = ResolutionStrategy._('LAMBDA');
  static const automerge = ResolutionStrategy._('AUTOMERGE');
  static const none = ResolutionStrategy._('NONE');

  final String value;

  const ResolutionStrategy._(this.value);

  static const values = [optimisticConcurrency, lambda, automerge, none];

  static ResolutionStrategy fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResolutionStrategy._(value));

  @override
  bool operator ==(other) =>
      other is ResolutionStrategy && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the metadata of the S3 bucket.
///
/// @nodoc
class S3BucketInfo {
  /// The creation date of the S3 bucket.
  final String? creationDate;

  /// The name of the S3 bucket.
  final String? name;

  S3BucketInfo({
    this.creationDate,
    this.name,
  });

  factory S3BucketInfo.fromJson(Map<String, dynamic> json) {
    return S3BucketInfo(
      creationDate: json['creationDate'] as String?,
      name: json['name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final creationDate = this.creationDate;
    final name = this.name;
    return {
      if (creationDate != null) 'creationDate': creationDate,
      if (name != null) 'name': name,
    };
  }
}

/// The response object for this operation.
///
/// @nodoc
class BackendJobRespObj {
  /// The app ID.
  final String appId;

  /// The name of the backend environment.
  final String backendEnvironmentName;

  /// The time when the job was created.
  final String? createTime;

  /// If the request fails, this error is returned.
  final String? error;

  /// The ID for the job.
  final String? jobId;

  /// The name of the operation.
  final String? operation;

  /// The current status of the request.
  final String? status;

  /// The time when the job was last updated.
  final String? updateTime;

  BackendJobRespObj({
    required this.appId,
    required this.backendEnvironmentName,
    this.createTime,
    this.error,
    this.jobId,
    this.operation,
    this.status,
    this.updateTime,
  });

  factory BackendJobRespObj.fromJson(Map<String, dynamic> json) {
    return BackendJobRespObj(
      appId: (json['appId'] as String?) ?? '',
      backendEnvironmentName: (json['backendEnvironmentName'] as String?) ?? '',
      createTime: json['createTime'] as String?,
      error: json['error'] as String?,
      jobId: json['jobId'] as String?,
      operation: json['operation'] as String?,
      status: json['status'] as String?,
      updateTime: json['updateTime'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appId = this.appId;
    final backendEnvironmentName = this.backendEnvironmentName;
    final createTime = this.createTime;
    final error = this.error;
    final jobId = this.jobId;
    final operation = this.operation;
    final status = this.status;
    final updateTime = this.updateTime;
    return {
      'appId': appId,
      'backendEnvironmentName': backendEnvironmentName,
      if (createTime != null) 'createTime': createTime,
      if (error != null) 'error': error,
      if (jobId != null) 'jobId': jobId,
      if (operation != null) 'operation': operation,
      if (status != null) 'status': status,
      if (updateTime != null) 'updateTime': updateTime,
    };
  }
}

/// The details for a backend storage resource.
///
/// @nodoc
class GetBackendStorageResourceConfig {
  /// Returns True if the storage resource has been imported.
  final bool imported;

  /// The name of the storage service.
  final ServiceName serviceName;

  /// The name of the S3 bucket.
  final String? bucketName;

  /// The authorization configuration for the storage S3 bucket.
  final BackendStoragePermissions? permissions;

  GetBackendStorageResourceConfig({
    required this.imported,
    required this.serviceName,
    this.bucketName,
    this.permissions,
  });

  factory GetBackendStorageResourceConfig.fromJson(Map<String, dynamic> json) {
    return GetBackendStorageResourceConfig(
      imported: (json['imported'] as bool?) ?? false,
      serviceName:
          ServiceName.fromString((json['serviceName'] as String?) ?? ''),
      bucketName: json['bucketName'] as String?,
      permissions: json['permissions'] != null
          ? BackendStoragePermissions.fromJson(
              json['permissions'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final imported = this.imported;
    final serviceName = this.serviceName;
    final bucketName = this.bucketName;
    final permissions = this.permissions;
    return {
      'imported': imported,
      'serviceName': serviceName.value,
      if (bucketName != null) 'bucketName': bucketName,
      if (permissions != null) 'permissions': permissions,
    };
  }
}

/// Defines the resource configuration when creating an auth resource in your
/// Amplify project.
///
/// @nodoc
class CreateBackendAuthResourceConfig {
  /// Defines whether you want to configure only authentication or both
  /// authentication and authorization settings.
  final AuthResources authResources;

  /// Defines the service name to use when configuring an authentication resource
  /// in your Amplify project.
  final Service service;

  /// Describes authentication configuration for the Amazon Cognito user pool,
  /// provisioned as a part of your auth resource in the Amplify project.
  final CreateBackendAuthUserPoolConfig userPoolConfigs;

  /// Describes the authorization configuration for the Amazon Cognito identity
  /// pool, provisioned as a part of your auth resource in the Amplify project.
  final CreateBackendAuthIdentityPoolConfig? identityPoolConfigs;

  CreateBackendAuthResourceConfig({
    required this.authResources,
    required this.service,
    required this.userPoolConfigs,
    this.identityPoolConfigs,
  });

  factory CreateBackendAuthResourceConfig.fromJson(Map<String, dynamic> json) {
    return CreateBackendAuthResourceConfig(
      authResources:
          AuthResources.fromString((json['authResources'] as String?) ?? ''),
      service: Service.fromString((json['service'] as String?) ?? ''),
      userPoolConfigs: CreateBackendAuthUserPoolConfig.fromJson(
          (json['userPoolConfigs'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      identityPoolConfigs: json['identityPoolConfigs'] != null
          ? CreateBackendAuthIdentityPoolConfig.fromJson(
              json['identityPoolConfigs'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final authResources = this.authResources;
    final service = this.service;
    final userPoolConfigs = this.userPoolConfigs;
    final identityPoolConfigs = this.identityPoolConfigs;
    return {
      'authResources': authResources.value,
      'service': service.value,
      'userPoolConfigs': userPoolConfigs,
      if (identityPoolConfigs != null)
        'identityPoolConfigs': identityPoolConfigs,
    };
  }
}

/// Describes authorization configurations for the auth resources, configured as
/// a part of your Amplify project.
///
/// @nodoc
class CreateBackendAuthIdentityPoolConfig {
  /// Name of the Amazon Cognito identity pool used for authorization.
  final String identityPoolName;

  /// Set to true or false based on whether you want to enable guest authorization
  /// to your Amplify app.
  final bool unauthenticatedLogin;

  CreateBackendAuthIdentityPoolConfig({
    required this.identityPoolName,
    required this.unauthenticatedLogin,
  });

  factory CreateBackendAuthIdentityPoolConfig.fromJson(
      Map<String, dynamic> json) {
    return CreateBackendAuthIdentityPoolConfig(
      identityPoolName: (json['identityPoolName'] as String?) ?? '',
      unauthenticatedLogin: (json['unauthenticatedLogin'] as bool?) ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    final identityPoolName = this.identityPoolName;
    final unauthenticatedLogin = this.unauthenticatedLogin;
    return {
      'identityPoolName': identityPoolName,
      'unauthenticatedLogin': unauthenticatedLogin,
    };
  }
}

/// Describes the Amazon Cognito user pool configuration for the auth resource
/// to be configured for your Amplify project.
///
/// @nodoc
class CreateBackendAuthUserPoolConfig {
  /// The required attributes to sign up new users in the user pool.
  final List<RequiredSignUpAttributesElement> requiredSignUpAttributes;

  /// Describes the sign-in methods that your Amplify app users use to log in
  /// using the Amazon Cognito user pool, configured as a part of your Amplify
  /// project.
  final SignInMethod signInMethod;

  /// The Amazon Cognito user pool name.
  final String userPoolName;

  /// <b>(DEPRECATED)</b> Describes the forgotten password policy for your Amazon
  /// Cognito user pool, configured as a part of your Amplify project.
  final CreateBackendAuthForgotPasswordConfig? forgotPassword;

  /// Describes whether to apply multi-factor authentication policies for your
  /// Amazon Cognito user pool configured as a part of your Amplify project.
  final CreateBackendAuthMFAConfig? mfa;

  /// Describes the OAuth policy and rules for your Amazon Cognito user pool,
  /// configured as a part of your Amplify project.
  final CreateBackendAuthOAuthConfig? oAuth;

  /// Describes the password policy for your Amazon Cognito user pool, configured
  /// as a part of your Amplify project.
  final CreateBackendAuthPasswordPolicyConfig? passwordPolicy;

  /// Describes the email or SMS verification message for your Amazon Cognito user
  /// pool, configured as a part of your Amplify project.
  final CreateBackendAuthVerificationMessageConfig? verificationMessage;

  CreateBackendAuthUserPoolConfig({
    required this.requiredSignUpAttributes,
    required this.signInMethod,
    required this.userPoolName,
    this.forgotPassword,
    this.mfa,
    this.oAuth,
    this.passwordPolicy,
    this.verificationMessage,
  });

  factory CreateBackendAuthUserPoolConfig.fromJson(Map<String, dynamic> json) {
    return CreateBackendAuthUserPoolConfig(
      requiredSignUpAttributes: ((json['requiredSignUpAttributes'] as List?) ??
              const [])
          .nonNulls
          .map((e) => RequiredSignUpAttributesElement.fromString((e as String)))
          .toList(),
      signInMethod:
          SignInMethod.fromString((json['signInMethod'] as String?) ?? ''),
      userPoolName: (json['userPoolName'] as String?) ?? '',
      forgotPassword: json['forgotPassword'] != null
          ? CreateBackendAuthForgotPasswordConfig.fromJson(
              json['forgotPassword'] as Map<String, dynamic>)
          : null,
      mfa: json['mfa'] != null
          ? CreateBackendAuthMFAConfig.fromJson(
              json['mfa'] as Map<String, dynamic>)
          : null,
      oAuth: json['oAuth'] != null
          ? CreateBackendAuthOAuthConfig.fromJson(
              json['oAuth'] as Map<String, dynamic>)
          : null,
      passwordPolicy: json['passwordPolicy'] != null
          ? CreateBackendAuthPasswordPolicyConfig.fromJson(
              json['passwordPolicy'] as Map<String, dynamic>)
          : null,
      verificationMessage: json['verificationMessage'] != null
          ? CreateBackendAuthVerificationMessageConfig.fromJson(
              json['verificationMessage'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final requiredSignUpAttributes = this.requiredSignUpAttributes;
    final signInMethod = this.signInMethod;
    final userPoolName = this.userPoolName;
    final forgotPassword = this.forgotPassword;
    final mfa = this.mfa;
    final oAuth = this.oAuth;
    final passwordPolicy = this.passwordPolicy;
    final verificationMessage = this.verificationMessage;
    return {
      'requiredSignUpAttributes':
          requiredSignUpAttributes.map((e) => e.value).toList(),
      'signInMethod': signInMethod.value,
      'userPoolName': userPoolName,
      if (forgotPassword != null) 'forgotPassword': forgotPassword,
      if (mfa != null) 'mfa': mfa,
      if (oAuth != null) 'oAuth': oAuth,
      if (passwordPolicy != null) 'passwordPolicy': passwordPolicy,
      if (verificationMessage != null)
        'verificationMessage': verificationMessage,
    };
  }
}

/// <b>(DEPRECATED)</b> Describes the forgot password policy for authenticating
/// into the Amplify app.
///
/// @nodoc
class CreateBackendAuthForgotPasswordConfig {
  /// <b>(DEPRECATED)</b> Describes which mode to use (either SMS or email) to
  /// deliver messages to app users who want to recover their password.
  final DeliveryMethod deliveryMethod;

  /// <b>(DEPRECATED)</b> The configuration for the email sent when an app user
  /// forgets their password.
  final EmailSettings? emailSettings;

  /// <b>(DEPRECATED)</b> The configuration for the SMS message sent when an app
  /// user forgets their password.
  final SmsSettings? smsSettings;

  CreateBackendAuthForgotPasswordConfig({
    required this.deliveryMethod,
    this.emailSettings,
    this.smsSettings,
  });

  factory CreateBackendAuthForgotPasswordConfig.fromJson(
      Map<String, dynamic> json) {
    return CreateBackendAuthForgotPasswordConfig(
      deliveryMethod:
          DeliveryMethod.fromString((json['deliveryMethod'] as String?) ?? ''),
      emailSettings: json['emailSettings'] != null
          ? EmailSettings.fromJson(
              json['emailSettings'] as Map<String, dynamic>)
          : null,
      smsSettings: json['smsSettings'] != null
          ? SmsSettings.fromJson(json['smsSettings'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final deliveryMethod = this.deliveryMethod;
    final emailSettings = this.emailSettings;
    final smsSettings = this.smsSettings;
    return {
      'deliveryMethod': deliveryMethod.value,
      if (emailSettings != null) 'emailSettings': emailSettings,
      if (smsSettings != null) 'smsSettings': smsSettings,
    };
  }
}

/// Describes whether to apply multi-factor authentication policies for your
/// Amazon Cognito user pool configured as a part of your Amplify project.
///
/// @nodoc
class CreateBackendAuthMFAConfig {
  /// Describes whether MFA should be \[ON, OFF, or OPTIONAL\] for authentication
  /// in your Amplify project.
  final MFAMode mFAMode;

  /// Describes the configuration settings and methods for your Amplify app users
  /// to use MFA.
  final Settings? settings;

  CreateBackendAuthMFAConfig({
    required this.mFAMode,
    this.settings,
  });

  factory CreateBackendAuthMFAConfig.fromJson(Map<String, dynamic> json) {
    return CreateBackendAuthMFAConfig(
      mFAMode: MFAMode.fromString((json['MFAMode'] as String?) ?? ''),
      settings: json['settings'] != null
          ? Settings.fromJson(json['settings'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final mFAMode = this.mFAMode;
    final settings = this.settings;
    return {
      'MFAMode': mFAMode.value,
      if (settings != null) 'settings': settings,
    };
  }
}

/// Creates the OAuth configuration for your Amplify project.
///
/// @nodoc
class CreateBackendAuthOAuthConfig {
  /// The OAuth grant type that you use to allow app users to authenticate from
  /// your Amplify app.
  final OAuthGrantType oAuthGrantType;

  /// List of OAuth-related flows used to allow your app users to authenticate
  /// from your Amplify app.
  final List<OAuthScopesElement> oAuthScopes;

  /// The redirected URI for signing in to your Amplify app.
  final List<String> redirectSignInURIs;

  /// Redirect URLs that OAuth uses when a user signs out of an Amplify app.
  final List<String> redirectSignOutURIs;

  /// The domain prefix for your Amplify app.
  final String? domainPrefix;

  /// The settings for using social providers to access your Amplify app.
  final SocialProviderSettings? socialProviderSettings;

  CreateBackendAuthOAuthConfig({
    required this.oAuthGrantType,
    required this.oAuthScopes,
    required this.redirectSignInURIs,
    required this.redirectSignOutURIs,
    this.domainPrefix,
    this.socialProviderSettings,
  });

  factory CreateBackendAuthOAuthConfig.fromJson(Map<String, dynamic> json) {
    return CreateBackendAuthOAuthConfig(
      oAuthGrantType:
          OAuthGrantType.fromString((json['oAuthGrantType'] as String?) ?? ''),
      oAuthScopes: ((json['oAuthScopes'] as List?) ?? const [])
          .nonNulls
          .map((e) => OAuthScopesElement.fromString((e as String)))
          .toList(),
      redirectSignInURIs: ((json['redirectSignInURIs'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
      redirectSignOutURIs: ((json['redirectSignOutURIs'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
      domainPrefix: json['domainPrefix'] as String?,
      socialProviderSettings: json['socialProviderSettings'] != null
          ? SocialProviderSettings.fromJson(
              json['socialProviderSettings'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final oAuthGrantType = this.oAuthGrantType;
    final oAuthScopes = this.oAuthScopes;
    final redirectSignInURIs = this.redirectSignInURIs;
    final redirectSignOutURIs = this.redirectSignOutURIs;
    final domainPrefix = this.domainPrefix;
    final socialProviderSettings = this.socialProviderSettings;
    return {
      'oAuthGrantType': oAuthGrantType.value,
      'oAuthScopes': oAuthScopes.map((e) => e.value).toList(),
      'redirectSignInURIs': redirectSignInURIs,
      'redirectSignOutURIs': redirectSignOutURIs,
      if (domainPrefix != null) 'domainPrefix': domainPrefix,
      if (socialProviderSettings != null)
        'socialProviderSettings': socialProviderSettings,
    };
  }
}

/// The password policy configuration for the backend to your Amplify project.
///
/// @nodoc
class CreateBackendAuthPasswordPolicyConfig {
  /// The minimum length of the password used to access the backend of your
  /// Amplify project.
  final double minimumLength;

  /// Additional constraints for the password used to access the backend of your
  /// Amplify project.
  final List<AdditionalConstraintsElement>? additionalConstraints;

  CreateBackendAuthPasswordPolicyConfig({
    required this.minimumLength,
    this.additionalConstraints,
  });

  factory CreateBackendAuthPasswordPolicyConfig.fromJson(
      Map<String, dynamic> json) {
    return CreateBackendAuthPasswordPolicyConfig(
      minimumLength: _s.parseJsonDouble(json['minimumLength']) ?? 0,
      additionalConstraints: (json['additionalConstraints'] as List?)
          ?.nonNulls
          .map((e) => AdditionalConstraintsElement.fromString((e as String)))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final minimumLength = this.minimumLength;
    final additionalConstraints = this.additionalConstraints;
    return {
      'minimumLength': _s.encodeJsonDouble(minimumLength),
      if (additionalConstraints != null)
        'additionalConstraints':
            additionalConstraints.map((e) => e.value).toList(),
    };
  }
}

/// @nodoc
class SignInMethod {
  static const email = SignInMethod._('EMAIL');
  static const emailAndPhoneNumber = SignInMethod._('EMAIL_AND_PHONE_NUMBER');
  static const phoneNumber = SignInMethod._('PHONE_NUMBER');
  static const username = SignInMethod._('USERNAME');

  final String value;

  const SignInMethod._(this.value);

  static const values = [email, emailAndPhoneNumber, phoneNumber, username];

  static SignInMethod fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => SignInMethod._(value));

  @override
  bool operator ==(other) => other is SignInMethod && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Creates an email or SMS verification message for the auth resource
/// configured for your Amplify project.
///
/// @nodoc
class CreateBackendAuthVerificationMessageConfig {
  /// The type of verification message to send.
  final DeliveryMethod deliveryMethod;

  /// The settings for the email message.
  final EmailSettings? emailSettings;

  /// The settings for the SMS message.
  final SmsSettings? smsSettings;

  CreateBackendAuthVerificationMessageConfig({
    required this.deliveryMethod,
    this.emailSettings,
    this.smsSettings,
  });

  factory CreateBackendAuthVerificationMessageConfig.fromJson(
      Map<String, dynamic> json) {
    return CreateBackendAuthVerificationMessageConfig(
      deliveryMethod:
          DeliveryMethod.fromString((json['deliveryMethod'] as String?) ?? ''),
      emailSettings: json['emailSettings'] != null
          ? EmailSettings.fromJson(
              json['emailSettings'] as Map<String, dynamic>)
          : null,
      smsSettings: json['smsSettings'] != null
          ? SmsSettings.fromJson(json['smsSettings'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final deliveryMethod = this.deliveryMethod;
    final emailSettings = this.emailSettings;
    final smsSettings = this.smsSettings;
    return {
      'deliveryMethod': deliveryMethod.value,
      if (emailSettings != null) 'emailSettings': emailSettings,
      if (smsSettings != null) 'smsSettings': smsSettings,
    };
  }
}

/// @nodoc
class RequiredSignUpAttributesElement {
  static const address = RequiredSignUpAttributesElement._('ADDRESS');
  static const birthdate = RequiredSignUpAttributesElement._('BIRTHDATE');
  static const email = RequiredSignUpAttributesElement._('EMAIL');
  static const familyName = RequiredSignUpAttributesElement._('FAMILY_NAME');
  static const gender = RequiredSignUpAttributesElement._('GENDER');
  static const givenName = RequiredSignUpAttributesElement._('GIVEN_NAME');
  static const locale = RequiredSignUpAttributesElement._('LOCALE');
  static const middleName = RequiredSignUpAttributesElement._('MIDDLE_NAME');
  static const name = RequiredSignUpAttributesElement._('NAME');
  static const nickname = RequiredSignUpAttributesElement._('NICKNAME');
  static const phoneNumber = RequiredSignUpAttributesElement._('PHONE_NUMBER');
  static const picture = RequiredSignUpAttributesElement._('PICTURE');
  static const preferredUsername =
      RequiredSignUpAttributesElement._('PREFERRED_USERNAME');
  static const profile = RequiredSignUpAttributesElement._('PROFILE');
  static const updatedAt = RequiredSignUpAttributesElement._('UPDATED_AT');
  static const website = RequiredSignUpAttributesElement._('WEBSITE');
  static const zoneInfo = RequiredSignUpAttributesElement._('ZONE_INFO');

  final String value;

  const RequiredSignUpAttributesElement._(this.value);

  static const values = [
    address,
    birthdate,
    email,
    familyName,
    gender,
    givenName,
    locale,
    middleName,
    name,
    nickname,
    phoneNumber,
    picture,
    preferredUsername,
    profile,
    updatedAt,
    website,
    zoneInfo
  ];

  static RequiredSignUpAttributesElement fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => RequiredSignUpAttributesElement._(value));

  @override
  bool operator ==(other) =>
      other is RequiredSignUpAttributesElement && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class Status {
  static const latest = Status._('LATEST');
  static const stale = Status._('STALE');

  final String value;

  const Status._(this.value);

  static const values = [latest, stale];

  static Status fromString(String value) =>
      values.firstWhere((e) => e.value == value, orElse: () => Status._(value));

  @override
  bool operator ==(other) => other is Status && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The resource configuration for creating backend storage.
///
/// @nodoc
class CreateBackendStorageResourceConfig {
  /// The authorization configuration for the storage S3 bucket.
  final BackendStoragePermissions permissions;

  /// The name of the storage service.
  final ServiceName serviceName;

  /// The name of the S3 bucket.
  final String? bucketName;

  CreateBackendStorageResourceConfig({
    required this.permissions,
    required this.serviceName,
    this.bucketName,
  });

  Map<String, dynamic> toJson() {
    final permissions = this.permissions;
    final serviceName = this.serviceName;
    final bucketName = this.bucketName;
    return {
      'permissions': permissions,
      'serviceName': serviceName.value,
      if (bucketName != null) 'bucketName': bucketName,
    };
  }
}

/// Defines the resource configuration for the data model in your Amplify
/// project.
///
/// @nodoc
class ResourceConfig {
  ResourceConfig();

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class BadRequestException extends _s.GenericAwsException {
  BadRequestException({String? type, String? message})
      : super(type: type, code: 'BadRequestException', message: message);
}

/// @nodoc
class GatewayTimeoutException extends _s.GenericAwsException {
  GatewayTimeoutException({String? type, String? message})
      : super(type: type, code: 'GatewayTimeoutException', message: message);
}

/// @nodoc
class NotFoundException extends _s.GenericAwsException {
  NotFoundException({String? type, String? message})
      : super(type: type, code: 'NotFoundException', message: message);
}

/// @nodoc
class TooManyRequestsException extends _s.GenericAwsException {
  TooManyRequestsException({String? type, String? message})
      : super(type: type, code: 'TooManyRequestsException', message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'BadRequestException': (type, message) =>
      BadRequestException(type: type, message: message),
  'GatewayTimeoutException': (type, message) =>
      GatewayTimeoutException(type: type, message: message),
  'NotFoundException': (type, message) =>
      NotFoundException(type: type, message: message),
  'TooManyRequestsException': (type, message) =>
      TooManyRequestsException(type: type, message: message),
};
