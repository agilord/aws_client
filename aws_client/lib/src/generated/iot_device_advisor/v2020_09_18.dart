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

import 'v2020_09_18.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// Amazon Web Services IoT Core Device Advisor is a cloud-based, fully managed
/// test capability for validating IoT devices during device software
/// development. Device Advisor provides pre-built tests that you can use to
/// validate IoT devices for reliable and secure connectivity with Amazon Web
/// Services IoT Core before deploying devices to production. By using Device
/// Advisor, you can confirm that your devices can connect to Amazon Web
/// Services IoT Core, follow security best practices and, if applicable,
/// receive software updates from IoT Device Management. You can also download
/// signed qualification reports to submit to the Amazon Web Services Partner
/// Network to get your device qualified for the Amazon Web Services Partner
/// Device Catalog without the need to send your device in and wait for it to be
/// tested.
class IotDeviceAdvisor {
  final _s.RestJsonProtocol _protocol;
  factory IotDeviceAdvisor({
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
      endpointPrefix: 'api.iotdeviceadvisor',
      signingName: 'iotdeviceadvisor',
    );
    return IotDeviceAdvisor._(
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
  IotDeviceAdvisor._({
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

  /// Creates a Device Advisor test suite.
  ///
  /// Requires permission to access the <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions">CreateSuiteDefinition</a>
  /// action.
  ///
  /// May throw [InternalServerException].
  /// May throw [ValidationException].
  ///
  /// Parameter [suiteDefinitionConfiguration] :
  /// Creates a Device Advisor test suite with suite definition configuration.
  ///
  /// Parameter [clientToken] :
  /// The client token for the test suite definition creation. This token is
  /// used for tracking test suite definition creation using retries and
  /// obtaining its status. This parameter is optional.
  ///
  /// Parameter [tags] :
  /// The tags to be attached to the suite definition.
  Future<CreateSuiteDefinitionResponse> createSuiteDefinition({
    required SuiteDefinitionConfiguration suiteDefinitionConfiguration,
    String? clientToken,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'suiteDefinitionConfiguration': suiteDefinitionConfiguration,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/suiteDefinitions',
      exceptionFnMap: _exceptionFns,
    );
    return CreateSuiteDefinitionResponse.fromJson(response);
  }

  /// Deletes a Device Advisor test suite.
  ///
  /// Requires permission to access the <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions">DeleteSuiteDefinition</a>
  /// action.
  ///
  /// May throw [InternalServerException].
  /// May throw [ValidationException].
  ///
  /// Parameter [suiteDefinitionId] :
  /// Suite definition ID of the test suite to be deleted.
  Future<void> deleteSuiteDefinition({
    required String suiteDefinitionId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/suiteDefinitions/${Uri.encodeComponent(suiteDefinitionId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Gets information about an Device Advisor endpoint.
  ///
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [authenticationMethod] :
  /// The authentication method used during the device connection.
  ///
  /// Parameter [certificateArn] :
  /// The certificate ARN of the device. This is an optional parameter.
  ///
  /// Parameter [deviceRoleArn] :
  /// The device role ARN of the device. This is an optional parameter.
  ///
  /// Parameter [thingArn] :
  /// The thing ARN of the device. This is an optional parameter.
  Future<GetEndpointResponse> getEndpoint({
    AuthenticationMethod? authenticationMethod,
    String? certificateArn,
    String? deviceRoleArn,
    String? thingArn,
  }) async {
    final $query = <String, List<String>>{
      if (authenticationMethod != null)
        'authenticationMethod': [authenticationMethod.value],
      if (certificateArn != null) 'certificateArn': [certificateArn],
      if (deviceRoleArn != null) 'deviceRoleArn': [deviceRoleArn],
      if (thingArn != null) 'thingArn': [thingArn],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/endpoint',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return GetEndpointResponse.fromJson(response);
  }

  /// Gets information about a Device Advisor test suite.
  ///
  /// Requires permission to access the <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions">GetSuiteDefinition</a>
  /// action.
  ///
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [suiteDefinitionId] :
  /// Suite definition ID of the test suite to get.
  ///
  /// Parameter [suiteDefinitionVersion] :
  /// Suite definition version of the test suite to get.
  Future<GetSuiteDefinitionResponse> getSuiteDefinition({
    required String suiteDefinitionId,
    String? suiteDefinitionVersion,
  }) async {
    final $query = <String, List<String>>{
      if (suiteDefinitionVersion != null)
        'suiteDefinitionVersion': [suiteDefinitionVersion],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/suiteDefinitions/${Uri.encodeComponent(suiteDefinitionId)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return GetSuiteDefinitionResponse.fromJson(response);
  }

  /// Gets information about a Device Advisor test suite run.
  ///
  /// Requires permission to access the <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions">GetSuiteRun</a>
  /// action.
  ///
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [suiteDefinitionId] :
  /// Suite definition ID for the test suite run.
  ///
  /// Parameter [suiteRunId] :
  /// Suite run ID for the test suite run.
  Future<GetSuiteRunResponse> getSuiteRun({
    required String suiteDefinitionId,
    required String suiteRunId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/suiteDefinitions/${Uri.encodeComponent(suiteDefinitionId)}/suiteRuns/${Uri.encodeComponent(suiteRunId)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetSuiteRunResponse.fromJson(response);
  }

  /// Gets a report download link for a successful Device Advisor qualifying
  /// test suite run.
  ///
  /// Requires permission to access the <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions">GetSuiteRunReport</a>
  /// action.
  ///
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [suiteDefinitionId] :
  /// Suite definition ID of the test suite.
  ///
  /// Parameter [suiteRunId] :
  /// Suite run ID of the test suite run.
  Future<GetSuiteRunReportResponse> getSuiteRunReport({
    required String suiteDefinitionId,
    required String suiteRunId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/suiteDefinitions/${Uri.encodeComponent(suiteDefinitionId)}/suiteRuns/${Uri.encodeComponent(suiteRunId)}/report',
      exceptionFnMap: _exceptionFns,
    );
    return GetSuiteRunReportResponse.fromJson(response);
  }

  /// Lists the Device Advisor test suites you have created.
  ///
  /// Requires permission to access the <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions">ListSuiteDefinitions</a>
  /// action.
  ///
  /// May throw [InternalServerException].
  /// May throw [ValidationException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return at once.
  ///
  /// Parameter [nextToken] :
  /// A token used to get the next set of results.
  Future<ListSuiteDefinitionsResponse> listSuiteDefinitions({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      50,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/suiteDefinitions',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListSuiteDefinitionsResponse.fromJson(response);
  }

  /// Lists runs of the specified Device Advisor test suite. You can list all
  /// runs of the test suite, or the runs of a specific version of the test
  /// suite.
  ///
  /// Requires permission to access the <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions">ListSuiteRuns</a>
  /// action.
  ///
  /// May throw [InternalServerException].
  /// May throw [ValidationException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return at once.
  ///
  /// Parameter [nextToken] :
  /// A token to retrieve the next set of results.
  ///
  /// Parameter [suiteDefinitionId] :
  /// Lists the test suite runs of the specified test suite based on suite
  /// definition ID.
  ///
  /// Parameter [suiteDefinitionVersion] :
  /// Must be passed along with <code>suiteDefinitionId</code>. Lists the test
  /// suite runs of the specified test suite based on suite definition version.
  Future<ListSuiteRunsResponse> listSuiteRuns({
    int? maxResults,
    String? nextToken,
    String? suiteDefinitionId,
    String? suiteDefinitionVersion,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      50,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
      if (suiteDefinitionId != null) 'suiteDefinitionId': [suiteDefinitionId],
      if (suiteDefinitionVersion != null)
        'suiteDefinitionVersion': [suiteDefinitionVersion],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/suiteRuns',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListSuiteRunsResponse.fromJson(response);
  }

  /// Lists the tags attached to an IoT Device Advisor resource.
  ///
  /// Requires permission to access the <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions">ListTagsForResource</a>
  /// action.
  ///
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [resourceArn] :
  /// The resource ARN of the IoT Device Advisor resource. This can be
  /// SuiteDefinition ARN or SuiteRun ARN.
  Future<ListTagsForResourceResponse> listTagsForResource({
    required String resourceArn,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/tags/${Uri.encodeComponent(resourceArn)}',
      exceptionFnMap: _exceptionFns,
    );
    return ListTagsForResourceResponse.fromJson(response);
  }

  /// Starts a Device Advisor test suite run.
  ///
  /// Requires permission to access the <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions">StartSuiteRun</a>
  /// action.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ValidationException].
  ///
  /// Parameter [suiteDefinitionId] :
  /// Suite definition ID of the test suite.
  ///
  /// Parameter [suiteRunConfiguration] :
  /// Suite run configuration.
  ///
  /// Parameter [suiteDefinitionVersion] :
  /// Suite definition version of the test suite.
  ///
  /// Parameter [tags] :
  /// The tags to be attached to the suite run.
  Future<StartSuiteRunResponse> startSuiteRun({
    required String suiteDefinitionId,
    required SuiteRunConfiguration suiteRunConfiguration,
    String? suiteDefinitionVersion,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'suiteRunConfiguration': suiteRunConfiguration,
      if (suiteDefinitionVersion != null)
        'suiteDefinitionVersion': suiteDefinitionVersion,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/suiteDefinitions/${Uri.encodeComponent(suiteDefinitionId)}/suiteRuns',
      exceptionFnMap: _exceptionFns,
    );
    return StartSuiteRunResponse.fromJson(response);
  }

  /// Stops a Device Advisor test suite run that is currently running.
  ///
  /// Requires permission to access the <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions">StopSuiteRun</a>
  /// action.
  ///
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [suiteDefinitionId] :
  /// Suite definition ID of the test suite run to be stopped.
  ///
  /// Parameter [suiteRunId] :
  /// Suite run ID of the test suite run to be stopped.
  Future<void> stopSuiteRun({
    required String suiteDefinitionId,
    required String suiteRunId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'POST',
      requestUri:
          '/suiteDefinitions/${Uri.encodeComponent(suiteDefinitionId)}/suiteRuns/${Uri.encodeComponent(suiteRunId)}/stop',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Adds to and modifies existing tags of an IoT Device Advisor resource.
  ///
  /// Requires permission to access the <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions">TagResource</a>
  /// action.
  ///
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [resourceArn] :
  /// The resource ARN of an IoT Device Advisor resource. This can be
  /// SuiteDefinition ARN or SuiteRun ARN.
  ///
  /// Parameter [tags] :
  /// The tags to be attached to the IoT Device Advisor resource.
  Future<void> tagResource({
    required String resourceArn,
    required Map<String, String> tags,
  }) async {
    final $payload = <String, dynamic>{
      'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/tags/${Uri.encodeComponent(resourceArn)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Removes tags from an IoT Device Advisor resource.
  ///
  /// Requires permission to access the <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions">UntagResource</a>
  /// action.
  ///
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [resourceArn] :
  /// The resource ARN of an IoT Device Advisor resource. This can be
  /// SuiteDefinition ARN or SuiteRun ARN.
  ///
  /// Parameter [tagKeys] :
  /// List of tag keys to remove from the IoT Device Advisor resource.
  Future<void> untagResource({
    required String resourceArn,
    required List<String> tagKeys,
  }) async {
    final $query = <String, List<String>>{
      'tagKeys': tagKeys,
    };
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/tags/${Uri.encodeComponent(resourceArn)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Updates a Device Advisor test suite.
  ///
  /// Requires permission to access the <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions">UpdateSuiteDefinition</a>
  /// action.
  ///
  /// May throw [InternalServerException].
  /// May throw [ValidationException].
  ///
  /// Parameter [suiteDefinitionConfiguration] :
  /// Updates a Device Advisor test suite with suite definition configuration.
  ///
  /// Parameter [suiteDefinitionId] :
  /// Suite definition ID of the test suite to be updated.
  Future<UpdateSuiteDefinitionResponse> updateSuiteDefinition({
    required SuiteDefinitionConfiguration suiteDefinitionConfiguration,
    required String suiteDefinitionId,
  }) async {
    final $payload = <String, dynamic>{
      'suiteDefinitionConfiguration': suiteDefinitionConfiguration,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PATCH',
      requestUri: '/suiteDefinitions/${Uri.encodeComponent(suiteDefinitionId)}',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateSuiteDefinitionResponse.fromJson(response);
  }
}

/// @nodoc
class CreateSuiteDefinitionResponse {
  /// The timestamp of when the test suite was created.
  final DateTime? createdAt;

  /// The Amazon Resource Name (ARN) of the test suite.
  final String? suiteDefinitionArn;

  /// The UUID of the test suite created.
  final String? suiteDefinitionId;

  /// The suite definition name of the test suite. This is a required parameter.
  final String? suiteDefinitionName;

  CreateSuiteDefinitionResponse({
    this.createdAt,
    this.suiteDefinitionArn,
    this.suiteDefinitionId,
    this.suiteDefinitionName,
  });

  factory CreateSuiteDefinitionResponse.fromJson(Map<String, dynamic> json) {
    return CreateSuiteDefinitionResponse(
      createdAt: timeStampFromJson(json['createdAt']),
      suiteDefinitionArn: json['suiteDefinitionArn'] as String?,
      suiteDefinitionId: json['suiteDefinitionId'] as String?,
      suiteDefinitionName: json['suiteDefinitionName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final createdAt = this.createdAt;
    final suiteDefinitionArn = this.suiteDefinitionArn;
    final suiteDefinitionId = this.suiteDefinitionId;
    final suiteDefinitionName = this.suiteDefinitionName;
    return {
      if (createdAt != null) 'createdAt': unixTimestampToJson(createdAt),
      if (suiteDefinitionArn != null) 'suiteDefinitionArn': suiteDefinitionArn,
      if (suiteDefinitionId != null) 'suiteDefinitionId': suiteDefinitionId,
      if (suiteDefinitionName != null)
        'suiteDefinitionName': suiteDefinitionName,
    };
  }
}

/// @nodoc
class DeleteSuiteDefinitionResponse {
  DeleteSuiteDefinitionResponse();

  factory DeleteSuiteDefinitionResponse.fromJson(Map<String, dynamic> _) {
    return DeleteSuiteDefinitionResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class GetEndpointResponse {
  /// The response of an Device Advisor endpoint.
  final String? endpoint;

  GetEndpointResponse({
    this.endpoint,
  });

  factory GetEndpointResponse.fromJson(Map<String, dynamic> json) {
    return GetEndpointResponse(
      endpoint: json['endpoint'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final endpoint = this.endpoint;
    return {
      if (endpoint != null) 'endpoint': endpoint,
    };
  }
}

/// @nodoc
class GetSuiteDefinitionResponse {
  /// Date (in Unix epoch time) when the suite definition was created.
  final DateTime? createdAt;

  /// Date (in Unix epoch time) when the suite definition was last modified.
  final DateTime? lastModifiedAt;

  /// Latest suite definition version of the suite definition.
  final String? latestVersion;

  /// The ARN of the suite definition.
  final String? suiteDefinitionArn;

  /// Suite configuration of the suite definition.
  final SuiteDefinitionConfiguration? suiteDefinitionConfiguration;

  /// Suite definition ID of the suite definition.
  final String? suiteDefinitionId;

  /// Suite definition version of the suite definition.
  final String? suiteDefinitionVersion;

  /// Tags attached to the suite definition.
  final Map<String, String>? tags;

  GetSuiteDefinitionResponse({
    this.createdAt,
    this.lastModifiedAt,
    this.latestVersion,
    this.suiteDefinitionArn,
    this.suiteDefinitionConfiguration,
    this.suiteDefinitionId,
    this.suiteDefinitionVersion,
    this.tags,
  });

  factory GetSuiteDefinitionResponse.fromJson(Map<String, dynamic> json) {
    return GetSuiteDefinitionResponse(
      createdAt: timeStampFromJson(json['createdAt']),
      lastModifiedAt: timeStampFromJson(json['lastModifiedAt']),
      latestVersion: json['latestVersion'] as String?,
      suiteDefinitionArn: json['suiteDefinitionArn'] as String?,
      suiteDefinitionConfiguration: json['suiteDefinitionConfiguration'] != null
          ? SuiteDefinitionConfiguration.fromJson(
              json['suiteDefinitionConfiguration'] as Map<String, dynamic>)
          : null,
      suiteDefinitionId: json['suiteDefinitionId'] as String?,
      suiteDefinitionVersion: json['suiteDefinitionVersion'] as String?,
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final createdAt = this.createdAt;
    final lastModifiedAt = this.lastModifiedAt;
    final latestVersion = this.latestVersion;
    final suiteDefinitionArn = this.suiteDefinitionArn;
    final suiteDefinitionConfiguration = this.suiteDefinitionConfiguration;
    final suiteDefinitionId = this.suiteDefinitionId;
    final suiteDefinitionVersion = this.suiteDefinitionVersion;
    final tags = this.tags;
    return {
      if (createdAt != null) 'createdAt': unixTimestampToJson(createdAt),
      if (lastModifiedAt != null)
        'lastModifiedAt': unixTimestampToJson(lastModifiedAt),
      if (latestVersion != null) 'latestVersion': latestVersion,
      if (suiteDefinitionArn != null) 'suiteDefinitionArn': suiteDefinitionArn,
      if (suiteDefinitionConfiguration != null)
        'suiteDefinitionConfiguration': suiteDefinitionConfiguration,
      if (suiteDefinitionId != null) 'suiteDefinitionId': suiteDefinitionId,
      if (suiteDefinitionVersion != null)
        'suiteDefinitionVersion': suiteDefinitionVersion,
      if (tags != null) 'tags': tags,
    };
  }
}

/// @nodoc
class GetSuiteRunResponse {
  /// Date (in Unix epoch time) when the test suite run ended.
  final DateTime? endTime;

  /// Error reason for any test suite run failure.
  final String? errorReason;

  /// Date (in Unix epoch time) when the test suite run started.
  final DateTime? startTime;

  /// Status for the test suite run.
  final SuiteRunStatus? status;

  /// Suite definition ID for the test suite run.
  final String? suiteDefinitionId;

  /// Suite definition version for the test suite run.
  final String? suiteDefinitionVersion;

  /// The ARN of the suite run.
  final String? suiteRunArn;

  /// Suite run configuration for the test suite run.
  final SuiteRunConfiguration? suiteRunConfiguration;

  /// Suite run ID for the test suite run.
  final String? suiteRunId;

  /// The tags attached to the suite run.
  final Map<String, String>? tags;

  /// Test results for the test suite run.
  final TestResult? testResult;

  GetSuiteRunResponse({
    this.endTime,
    this.errorReason,
    this.startTime,
    this.status,
    this.suiteDefinitionId,
    this.suiteDefinitionVersion,
    this.suiteRunArn,
    this.suiteRunConfiguration,
    this.suiteRunId,
    this.tags,
    this.testResult,
  });

  factory GetSuiteRunResponse.fromJson(Map<String, dynamic> json) {
    return GetSuiteRunResponse(
      endTime: timeStampFromJson(json['endTime']),
      errorReason: json['errorReason'] as String?,
      startTime: timeStampFromJson(json['startTime']),
      status: (json['status'] as String?)?.let(SuiteRunStatus.fromString),
      suiteDefinitionId: json['suiteDefinitionId'] as String?,
      suiteDefinitionVersion: json['suiteDefinitionVersion'] as String?,
      suiteRunArn: json['suiteRunArn'] as String?,
      suiteRunConfiguration: json['suiteRunConfiguration'] != null
          ? SuiteRunConfiguration.fromJson(
              json['suiteRunConfiguration'] as Map<String, dynamic>)
          : null,
      suiteRunId: json['suiteRunId'] as String?,
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      testResult: json['testResult'] != null
          ? TestResult.fromJson(json['testResult'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final endTime = this.endTime;
    final errorReason = this.errorReason;
    final startTime = this.startTime;
    final status = this.status;
    final suiteDefinitionId = this.suiteDefinitionId;
    final suiteDefinitionVersion = this.suiteDefinitionVersion;
    final suiteRunArn = this.suiteRunArn;
    final suiteRunConfiguration = this.suiteRunConfiguration;
    final suiteRunId = this.suiteRunId;
    final tags = this.tags;
    final testResult = this.testResult;
    return {
      if (endTime != null) 'endTime': unixTimestampToJson(endTime),
      if (errorReason != null) 'errorReason': errorReason,
      if (startTime != null) 'startTime': unixTimestampToJson(startTime),
      if (status != null) 'status': status.value,
      if (suiteDefinitionId != null) 'suiteDefinitionId': suiteDefinitionId,
      if (suiteDefinitionVersion != null)
        'suiteDefinitionVersion': suiteDefinitionVersion,
      if (suiteRunArn != null) 'suiteRunArn': suiteRunArn,
      if (suiteRunConfiguration != null)
        'suiteRunConfiguration': suiteRunConfiguration,
      if (suiteRunId != null) 'suiteRunId': suiteRunId,
      if (tags != null) 'tags': tags,
      if (testResult != null) 'testResult': testResult,
    };
  }
}

/// @nodoc
class GetSuiteRunReportResponse {
  /// Download URL of the qualification report.
  final String? qualificationReportDownloadUrl;

  GetSuiteRunReportResponse({
    this.qualificationReportDownloadUrl,
  });

  factory GetSuiteRunReportResponse.fromJson(Map<String, dynamic> json) {
    return GetSuiteRunReportResponse(
      qualificationReportDownloadUrl:
          json['qualificationReportDownloadUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final qualificationReportDownloadUrl = this.qualificationReportDownloadUrl;
    return {
      if (qualificationReportDownloadUrl != null)
        'qualificationReportDownloadUrl': qualificationReportDownloadUrl,
    };
  }
}

/// @nodoc
class ListSuiteDefinitionsResponse {
  /// A token used to get the next set of results.
  final String? nextToken;

  /// An array of objects that provide summaries of information about the suite
  /// definitions in the list.
  final List<SuiteDefinitionInformation>? suiteDefinitionInformationList;

  ListSuiteDefinitionsResponse({
    this.nextToken,
    this.suiteDefinitionInformationList,
  });

  factory ListSuiteDefinitionsResponse.fromJson(Map<String, dynamic> json) {
    return ListSuiteDefinitionsResponse(
      nextToken: json['nextToken'] as String?,
      suiteDefinitionInformationList: (json['suiteDefinitionInformationList']
              as List?)
          ?.nonNulls
          .map((e) =>
              SuiteDefinitionInformation.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final suiteDefinitionInformationList = this.suiteDefinitionInformationList;
    return {
      if (nextToken != null) 'nextToken': nextToken,
      if (suiteDefinitionInformationList != null)
        'suiteDefinitionInformationList': suiteDefinitionInformationList,
    };
  }
}

/// @nodoc
class ListSuiteRunsResponse {
  /// A token to retrieve the next set of results.
  final String? nextToken;

  /// An array of objects that provide summaries of information about the suite
  /// runs in the list.
  final List<SuiteRunInformation>? suiteRunsList;

  ListSuiteRunsResponse({
    this.nextToken,
    this.suiteRunsList,
  });

  factory ListSuiteRunsResponse.fromJson(Map<String, dynamic> json) {
    return ListSuiteRunsResponse(
      nextToken: json['nextToken'] as String?,
      suiteRunsList: (json['suiteRunsList'] as List?)
          ?.nonNulls
          .map((e) => SuiteRunInformation.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final suiteRunsList = this.suiteRunsList;
    return {
      if (nextToken != null) 'nextToken': nextToken,
      if (suiteRunsList != null) 'suiteRunsList': suiteRunsList,
    };
  }
}

/// @nodoc
class ListTagsForResourceResponse {
  /// The tags attached to the IoT Device Advisor resource.
  final Map<String, String>? tags;

  ListTagsForResourceResponse({
    this.tags,
  });

  factory ListTagsForResourceResponse.fromJson(Map<String, dynamic> json) {
    return ListTagsForResourceResponse(
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final tags = this.tags;
    return {
      if (tags != null) 'tags': tags,
    };
  }
}

/// @nodoc
class StartSuiteRunResponse {
  /// Starts a Device Advisor test suite run based on suite create time.
  final DateTime? createdAt;

  /// The response of an Device Advisor test endpoint.
  final String? endpoint;

  /// Amazon Resource Name (ARN) of the started suite run.
  final String? suiteRunArn;

  /// Suite Run ID of the started suite run.
  final String? suiteRunId;

  StartSuiteRunResponse({
    this.createdAt,
    this.endpoint,
    this.suiteRunArn,
    this.suiteRunId,
  });

  factory StartSuiteRunResponse.fromJson(Map<String, dynamic> json) {
    return StartSuiteRunResponse(
      createdAt: timeStampFromJson(json['createdAt']),
      endpoint: json['endpoint'] as String?,
      suiteRunArn: json['suiteRunArn'] as String?,
      suiteRunId: json['suiteRunId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final createdAt = this.createdAt;
    final endpoint = this.endpoint;
    final suiteRunArn = this.suiteRunArn;
    final suiteRunId = this.suiteRunId;
    return {
      if (createdAt != null) 'createdAt': unixTimestampToJson(createdAt),
      if (endpoint != null) 'endpoint': endpoint,
      if (suiteRunArn != null) 'suiteRunArn': suiteRunArn,
      if (suiteRunId != null) 'suiteRunId': suiteRunId,
    };
  }
}

/// @nodoc
class StopSuiteRunResponse {
  StopSuiteRunResponse();

  factory StopSuiteRunResponse.fromJson(Map<String, dynamic> _) {
    return StopSuiteRunResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class TagResourceResponse {
  TagResourceResponse();

  factory TagResourceResponse.fromJson(Map<String, dynamic> _) {
    return TagResourceResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UntagResourceResponse {
  UntagResourceResponse();

  factory UntagResourceResponse.fromJson(Map<String, dynamic> _) {
    return UntagResourceResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdateSuiteDefinitionResponse {
  /// Timestamp of when the test suite was created.
  final DateTime? createdAt;

  /// Timestamp of when the test suite was updated.
  final DateTime? lastUpdatedAt;

  /// Amazon Resource Name (ARN) of the updated test suite.
  final String? suiteDefinitionArn;

  /// Suite definition ID of the updated test suite.
  final String? suiteDefinitionId;

  /// Updates the suite definition name. This is a required parameter.
  final String? suiteDefinitionName;

  /// Suite definition version of the updated test suite.
  final String? suiteDefinitionVersion;

  UpdateSuiteDefinitionResponse({
    this.createdAt,
    this.lastUpdatedAt,
    this.suiteDefinitionArn,
    this.suiteDefinitionId,
    this.suiteDefinitionName,
    this.suiteDefinitionVersion,
  });

  factory UpdateSuiteDefinitionResponse.fromJson(Map<String, dynamic> json) {
    return UpdateSuiteDefinitionResponse(
      createdAt: timeStampFromJson(json['createdAt']),
      lastUpdatedAt: timeStampFromJson(json['lastUpdatedAt']),
      suiteDefinitionArn: json['suiteDefinitionArn'] as String?,
      suiteDefinitionId: json['suiteDefinitionId'] as String?,
      suiteDefinitionName: json['suiteDefinitionName'] as String?,
      suiteDefinitionVersion: json['suiteDefinitionVersion'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final createdAt = this.createdAt;
    final lastUpdatedAt = this.lastUpdatedAt;
    final suiteDefinitionArn = this.suiteDefinitionArn;
    final suiteDefinitionId = this.suiteDefinitionId;
    final suiteDefinitionName = this.suiteDefinitionName;
    final suiteDefinitionVersion = this.suiteDefinitionVersion;
    return {
      if (createdAt != null) 'createdAt': unixTimestampToJson(createdAt),
      if (lastUpdatedAt != null)
        'lastUpdatedAt': unixTimestampToJson(lastUpdatedAt),
      if (suiteDefinitionArn != null) 'suiteDefinitionArn': suiteDefinitionArn,
      if (suiteDefinitionId != null) 'suiteDefinitionId': suiteDefinitionId,
      if (suiteDefinitionName != null)
        'suiteDefinitionName': suiteDefinitionName,
      if (suiteDefinitionVersion != null)
        'suiteDefinitionVersion': suiteDefinitionVersion,
    };
  }
}

/// Gets the suite definition configuration.
///
/// @nodoc
class SuiteDefinitionConfiguration {
  /// Gets the device permission ARN. This is a required parameter.
  final String devicePermissionRoleArn;

  /// Gets the test suite root group. This is a required parameter. For updating
  /// or creating the latest qualification suite, if
  /// <code>intendedForQualification</code> is set to true, <code>rootGroup</code>
  /// can be an empty string. If <code>intendedForQualification</code> is false,
  /// <code>rootGroup</code> cannot be an empty string. If <code>rootGroup</code>
  /// is empty, and <code>intendedForQualification</code> is set to true, all the
  /// qualification tests are included, and the configuration is default.
  ///
  /// For a qualification suite, the minimum length is 0, and the maximum is 2048.
  /// For a non-qualification suite, the minimum length is 1, and the maximum is
  /// 2048.
  final String rootGroup;

  /// Gets the suite definition name. This is a required parameter.
  final String suiteDefinitionName;

  /// Gets the devices configured.
  final List<DeviceUnderTest>? devices;

  /// Gets the tests intended for qualification in a suite.
  final bool? intendedForQualification;

  /// Verifies if the test suite is a long duration test.
  final bool? isLongDurationTest;

  /// Sets the MQTT protocol that is configured in the suite definition.
  final Protocol? protocol;

  SuiteDefinitionConfiguration({
    required this.devicePermissionRoleArn,
    required this.rootGroup,
    required this.suiteDefinitionName,
    this.devices,
    this.intendedForQualification,
    this.isLongDurationTest,
    this.protocol,
  });

  factory SuiteDefinitionConfiguration.fromJson(Map<String, dynamic> json) {
    return SuiteDefinitionConfiguration(
      devicePermissionRoleArn:
          (json['devicePermissionRoleArn'] as String?) ?? '',
      rootGroup: (json['rootGroup'] as String?) ?? '',
      suiteDefinitionName: (json['suiteDefinitionName'] as String?) ?? '',
      devices: (json['devices'] as List?)
          ?.nonNulls
          .map((e) => DeviceUnderTest.fromJson(e as Map<String, dynamic>))
          .toList(),
      intendedForQualification: json['intendedForQualification'] as bool?,
      isLongDurationTest: json['isLongDurationTest'] as bool?,
      protocol: (json['protocol'] as String?)?.let(Protocol.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final devicePermissionRoleArn = this.devicePermissionRoleArn;
    final rootGroup = this.rootGroup;
    final suiteDefinitionName = this.suiteDefinitionName;
    final devices = this.devices;
    final intendedForQualification = this.intendedForQualification;
    final isLongDurationTest = this.isLongDurationTest;
    final protocol = this.protocol;
    return {
      'devicePermissionRoleArn': devicePermissionRoleArn,
      'rootGroup': rootGroup,
      'suiteDefinitionName': suiteDefinitionName,
      if (devices != null) 'devices': devices,
      if (intendedForQualification != null)
        'intendedForQualification': intendedForQualification,
      if (isLongDurationTest != null) 'isLongDurationTest': isLongDurationTest,
      if (protocol != null) 'protocol': protocol.value,
    };
  }
}

/// @nodoc
class Protocol {
  static const mqttV3_1_1 = Protocol._('MqttV3_1_1');
  static const mqttV5 = Protocol._('MqttV5');
  static const mqttV3_1_1OverWebSocket = Protocol._('MqttV3_1_1_OverWebSocket');
  static const mqttV5OverWebSocket = Protocol._('MqttV5_OverWebSocket');

  final String value;

  const Protocol._(this.value);

  static const values = [
    mqttV3_1_1,
    mqttV5,
    mqttV3_1_1OverWebSocket,
    mqttV5OverWebSocket
  ];

  static Protocol fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => Protocol._(value));

  @override
  bool operator ==(other) => other is Protocol && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information of a test device. A thing ARN, certificate ARN or device role
/// ARN is required.
///
/// @nodoc
class DeviceUnderTest {
  /// Lists device's certificate ARN.
  final String? certificateArn;

  /// Lists device's role ARN.
  final String? deviceRoleArn;

  /// Lists device's thing ARN.
  final String? thingArn;

  DeviceUnderTest({
    this.certificateArn,
    this.deviceRoleArn,
    this.thingArn,
  });

  factory DeviceUnderTest.fromJson(Map<String, dynamic> json) {
    return DeviceUnderTest(
      certificateArn: json['certificateArn'] as String?,
      deviceRoleArn: json['deviceRoleArn'] as String?,
      thingArn: json['thingArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final certificateArn = this.certificateArn;
    final deviceRoleArn = this.deviceRoleArn;
    final thingArn = this.thingArn;
    return {
      if (certificateArn != null) 'certificateArn': certificateArn,
      if (deviceRoleArn != null) 'deviceRoleArn': deviceRoleArn,
      if (thingArn != null) 'thingArn': thingArn,
    };
  }
}

/// Gets suite run configuration.
///
/// @nodoc
class SuiteRunConfiguration {
  /// Sets the primary device for the test suite run. This requires a thing ARN or
  /// a certificate ARN.
  final DeviceUnderTest primaryDevice;

  /// TRUE if multiple test suites run in parallel.
  final bool? parallelRun;

  /// Sets test case list.
  final List<String>? selectedTestList;

  SuiteRunConfiguration({
    required this.primaryDevice,
    this.parallelRun,
    this.selectedTestList,
  });

  factory SuiteRunConfiguration.fromJson(Map<String, dynamic> json) {
    return SuiteRunConfiguration(
      primaryDevice: DeviceUnderTest.fromJson(
          (json['primaryDevice'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      parallelRun: json['parallelRun'] as bool?,
      selectedTestList: (json['selectedTestList'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final primaryDevice = this.primaryDevice;
    final parallelRun = this.parallelRun;
    final selectedTestList = this.selectedTestList;
    return {
      'primaryDevice': primaryDevice,
      if (parallelRun != null) 'parallelRun': parallelRun,
      if (selectedTestList != null) 'selectedTestList': selectedTestList,
    };
  }
}

/// Information about the suite run.
///
/// Requires permission to access the <a
/// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions">SuiteRunInformation</a>
/// action.
///
/// @nodoc
class SuiteRunInformation {
  /// Date (in Unix epoch time) when the suite run was created.
  final DateTime? createdAt;

  /// Date (in Unix epoch time) when the suite run ended.
  final DateTime? endAt;

  /// Number of test cases that failed in the suite run.
  final int? failed;

  /// Number of test cases that passed in the suite run.
  final int? passed;

  /// Date (in Unix epoch time) when the suite run was started.
  final DateTime? startedAt;

  /// Status of the suite run.
  final SuiteRunStatus? status;

  /// Suite definition ID of the suite run.
  final String? suiteDefinitionId;

  /// Suite definition name of the suite run.
  final String? suiteDefinitionName;

  /// Suite definition version of the suite run.
  final String? suiteDefinitionVersion;

  /// Suite run ID of the suite run.
  final String? suiteRunId;

  SuiteRunInformation({
    this.createdAt,
    this.endAt,
    this.failed,
    this.passed,
    this.startedAt,
    this.status,
    this.suiteDefinitionId,
    this.suiteDefinitionName,
    this.suiteDefinitionVersion,
    this.suiteRunId,
  });

  factory SuiteRunInformation.fromJson(Map<String, dynamic> json) {
    return SuiteRunInformation(
      createdAt: timeStampFromJson(json['createdAt']),
      endAt: timeStampFromJson(json['endAt']),
      failed: json['failed'] as int?,
      passed: json['passed'] as int?,
      startedAt: timeStampFromJson(json['startedAt']),
      status: (json['status'] as String?)?.let(SuiteRunStatus.fromString),
      suiteDefinitionId: json['suiteDefinitionId'] as String?,
      suiteDefinitionName: json['suiteDefinitionName'] as String?,
      suiteDefinitionVersion: json['suiteDefinitionVersion'] as String?,
      suiteRunId: json['suiteRunId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final createdAt = this.createdAt;
    final endAt = this.endAt;
    final failed = this.failed;
    final passed = this.passed;
    final startedAt = this.startedAt;
    final status = this.status;
    final suiteDefinitionId = this.suiteDefinitionId;
    final suiteDefinitionName = this.suiteDefinitionName;
    final suiteDefinitionVersion = this.suiteDefinitionVersion;
    final suiteRunId = this.suiteRunId;
    return {
      if (createdAt != null) 'createdAt': unixTimestampToJson(createdAt),
      if (endAt != null) 'endAt': unixTimestampToJson(endAt),
      if (failed != null) 'failed': failed,
      if (passed != null) 'passed': passed,
      if (startedAt != null) 'startedAt': unixTimestampToJson(startedAt),
      if (status != null) 'status': status.value,
      if (suiteDefinitionId != null) 'suiteDefinitionId': suiteDefinitionId,
      if (suiteDefinitionName != null)
        'suiteDefinitionName': suiteDefinitionName,
      if (suiteDefinitionVersion != null)
        'suiteDefinitionVersion': suiteDefinitionVersion,
      if (suiteRunId != null) 'suiteRunId': suiteRunId,
    };
  }
}

/// @nodoc
class SuiteRunStatus {
  static const pass = SuiteRunStatus._('PASS');
  static const fail = SuiteRunStatus._('FAIL');
  static const canceled = SuiteRunStatus._('CANCELED');
  static const pending = SuiteRunStatus._('PENDING');
  static const running = SuiteRunStatus._('RUNNING');
  static const stopping = SuiteRunStatus._('STOPPING');
  static const stopped = SuiteRunStatus._('STOPPED');
  static const passWithWarnings = SuiteRunStatus._('PASS_WITH_WARNINGS');
  static const error = SuiteRunStatus._('ERROR');

  final String value;

  const SuiteRunStatus._(this.value);

  static const values = [
    pass,
    fail,
    canceled,
    pending,
    running,
    stopping,
    stopped,
    passWithWarnings,
    error
  ];

  static SuiteRunStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => SuiteRunStatus._(value));

  @override
  bool operator ==(other) => other is SuiteRunStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information about the suite definition.
///
/// @nodoc
class SuiteDefinitionInformation {
  /// Date (in Unix epoch time) when the test suite was created.
  final DateTime? createdAt;

  /// Specifies the devices that are under test for the test suite.
  final List<DeviceUnderTest>? defaultDevices;

  /// Specifies if the test suite is intended for qualification.
  final bool? intendedForQualification;

  /// Verifies if the test suite is a long duration test.
  final bool? isLongDurationTest;

  /// Gets the MQTT protocol that is configured in the suite definition.
  final Protocol? protocol;

  /// Suite definition ID of the test suite.
  final String? suiteDefinitionId;

  /// Suite name of the test suite.
  final String? suiteDefinitionName;

  SuiteDefinitionInformation({
    this.createdAt,
    this.defaultDevices,
    this.intendedForQualification,
    this.isLongDurationTest,
    this.protocol,
    this.suiteDefinitionId,
    this.suiteDefinitionName,
  });

  factory SuiteDefinitionInformation.fromJson(Map<String, dynamic> json) {
    return SuiteDefinitionInformation(
      createdAt: timeStampFromJson(json['createdAt']),
      defaultDevices: (json['defaultDevices'] as List?)
          ?.nonNulls
          .map((e) => DeviceUnderTest.fromJson(e as Map<String, dynamic>))
          .toList(),
      intendedForQualification: json['intendedForQualification'] as bool?,
      isLongDurationTest: json['isLongDurationTest'] as bool?,
      protocol: (json['protocol'] as String?)?.let(Protocol.fromString),
      suiteDefinitionId: json['suiteDefinitionId'] as String?,
      suiteDefinitionName: json['suiteDefinitionName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final createdAt = this.createdAt;
    final defaultDevices = this.defaultDevices;
    final intendedForQualification = this.intendedForQualification;
    final isLongDurationTest = this.isLongDurationTest;
    final protocol = this.protocol;
    final suiteDefinitionId = this.suiteDefinitionId;
    final suiteDefinitionName = this.suiteDefinitionName;
    return {
      if (createdAt != null) 'createdAt': unixTimestampToJson(createdAt),
      if (defaultDevices != null) 'defaultDevices': defaultDevices,
      if (intendedForQualification != null)
        'intendedForQualification': intendedForQualification,
      if (isLongDurationTest != null) 'isLongDurationTest': isLongDurationTest,
      if (protocol != null) 'protocol': protocol.value,
      if (suiteDefinitionId != null) 'suiteDefinitionId': suiteDefinitionId,
      if (suiteDefinitionName != null)
        'suiteDefinitionName': suiteDefinitionName,
    };
  }
}

/// Show each group result.
///
/// @nodoc
class TestResult {
  /// Show each group of test results.
  final List<GroupResult>? groups;

  TestResult({
    this.groups,
  });

  factory TestResult.fromJson(Map<String, dynamic> json) {
    return TestResult(
      groups: (json['groups'] as List?)
          ?.nonNulls
          .map((e) => GroupResult.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final groups = this.groups;
    return {
      if (groups != null) 'groups': groups,
    };
  }
}

/// Show Group Result.
///
/// @nodoc
class GroupResult {
  /// Group result ID.
  final String? groupId;

  /// Group Result Name.
  final String? groupName;

  /// Tests under Group Result.
  final List<TestCaseRun>? tests;

  GroupResult({
    this.groupId,
    this.groupName,
    this.tests,
  });

  factory GroupResult.fromJson(Map<String, dynamic> json) {
    return GroupResult(
      groupId: json['groupId'] as String?,
      groupName: json['groupName'] as String?,
      tests: (json['tests'] as List?)
          ?.nonNulls
          .map((e) => TestCaseRun.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final groupId = this.groupId;
    final groupName = this.groupName;
    final tests = this.tests;
    return {
      if (groupId != null) 'groupId': groupId,
      if (groupName != null) 'groupName': groupName,
      if (tests != null) 'tests': tests,
    };
  }
}

/// Provides the test case run.
///
/// @nodoc
class TestCaseRun {
  /// Provides test case run end time.
  final DateTime? endTime;

  /// Provides test case run failure result.
  final String? failure;

  /// Provides test case run log URL.
  final String? logUrl;

  /// Provides test case run start time.
  final DateTime? startTime;

  /// Provides the test case run status. Status is one of the following:
  ///
  /// <ul>
  /// <li>
  /// <code>PASS</code>: Test passed.
  /// </li>
  /// <li>
  /// <code>FAIL</code>: Test failed.
  /// </li>
  /// <li>
  /// <code>PENDING</code>: Test has not started running but is scheduled.
  /// </li>
  /// <li>
  /// <code>RUNNING</code>: Test is running.
  /// </li>
  /// <li>
  /// <code>STOPPING</code>: Test is performing cleanup steps. You will see this
  /// status only if you stop a suite run.
  /// </li>
  /// <li>
  /// <code>STOPPED</code> Test is stopped. You will see this status only if you
  /// stop a suite run.
  /// </li>
  /// <li>
  /// <code>PASS_WITH_WARNINGS</code>: Test passed with warnings.
  /// </li>
  /// <li>
  /// <code>ERORR</code>: Test faced an error when running due to an internal
  /// issue.
  /// </li>
  /// </ul>
  final Status? status;

  /// Provides the test case run definition ID.
  final String? testCaseDefinitionId;

  /// Provides the test case run definition name.
  final String? testCaseDefinitionName;

  /// Provides the test case run ID.
  final String? testCaseRunId;

  /// Provides the test scenarios for the test case run.
  final List<TestCaseScenario>? testScenarios;

  /// Provides test case run warnings.
  final String? warnings;

  TestCaseRun({
    this.endTime,
    this.failure,
    this.logUrl,
    this.startTime,
    this.status,
    this.testCaseDefinitionId,
    this.testCaseDefinitionName,
    this.testCaseRunId,
    this.testScenarios,
    this.warnings,
  });

  factory TestCaseRun.fromJson(Map<String, dynamic> json) {
    return TestCaseRun(
      endTime: timeStampFromJson(json['endTime']),
      failure: json['failure'] as String?,
      logUrl: json['logUrl'] as String?,
      startTime: timeStampFromJson(json['startTime']),
      status: (json['status'] as String?)?.let(Status.fromString),
      testCaseDefinitionId: json['testCaseDefinitionId'] as String?,
      testCaseDefinitionName: json['testCaseDefinitionName'] as String?,
      testCaseRunId: json['testCaseRunId'] as String?,
      testScenarios: (json['testScenarios'] as List?)
          ?.nonNulls
          .map((e) => TestCaseScenario.fromJson(e as Map<String, dynamic>))
          .toList(),
      warnings: json['warnings'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final endTime = this.endTime;
    final failure = this.failure;
    final logUrl = this.logUrl;
    final startTime = this.startTime;
    final status = this.status;
    final testCaseDefinitionId = this.testCaseDefinitionId;
    final testCaseDefinitionName = this.testCaseDefinitionName;
    final testCaseRunId = this.testCaseRunId;
    final testScenarios = this.testScenarios;
    final warnings = this.warnings;
    return {
      if (endTime != null) 'endTime': unixTimestampToJson(endTime),
      if (failure != null) 'failure': failure,
      if (logUrl != null) 'logUrl': logUrl,
      if (startTime != null) 'startTime': unixTimestampToJson(startTime),
      if (status != null) 'status': status.value,
      if (testCaseDefinitionId != null)
        'testCaseDefinitionId': testCaseDefinitionId,
      if (testCaseDefinitionName != null)
        'testCaseDefinitionName': testCaseDefinitionName,
      if (testCaseRunId != null) 'testCaseRunId': testCaseRunId,
      if (testScenarios != null) 'testScenarios': testScenarios,
      if (warnings != null) 'warnings': warnings,
    };
  }
}

/// @nodoc
class Status {
  static const pass = Status._('PASS');
  static const fail = Status._('FAIL');
  static const canceled = Status._('CANCELED');
  static const pending = Status._('PENDING');
  static const running = Status._('RUNNING');
  static const stopping = Status._('STOPPING');
  static const stopped = Status._('STOPPED');
  static const passWithWarnings = Status._('PASS_WITH_WARNINGS');
  static const error = Status._('ERROR');

  final String value;

  const Status._(this.value);

  static const values = [
    pass,
    fail,
    canceled,
    pending,
    running,
    stopping,
    stopped,
    passWithWarnings,
    error
  ];

  static Status fromString(String value) =>
      values.firstWhere((e) => e.value == value, orElse: () => Status._(value));

  @override
  bool operator ==(other) => other is Status && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Provides test case scenario.
///
/// @nodoc
class TestCaseScenario {
  /// Provides test case scenario failure result.
  final String? failure;

  /// Provides the test case scenario status. Status is one of the following:
  ///
  /// <ul>
  /// <li>
  /// <code>PASS</code>: Test passed.
  /// </li>
  /// <li>
  /// <code>FAIL</code>: Test failed.
  /// </li>
  /// <li>
  /// <code>PENDING</code>: Test has not started running but is scheduled.
  /// </li>
  /// <li>
  /// <code>RUNNING</code>: Test is running.
  /// </li>
  /// <li>
  /// <code>STOPPING</code>: Test is performing cleanup steps. You will see this
  /// status only if you stop a suite run.
  /// </li>
  /// <li>
  /// <code>STOPPED</code> Test is stopped. You will see this status only if you
  /// stop a suite run.
  /// </li>
  /// <li>
  /// <code>PASS_WITH_WARNINGS</code>: Test passed with warnings.
  /// </li>
  /// <li>
  /// <code>ERORR</code>: Test faced an error when running due to an internal
  /// issue.
  /// </li>
  /// </ul>
  final TestCaseScenarioStatus? status;

  /// Provides test case scenario system messages if any.
  final String? systemMessage;

  /// Provides test case scenario ID.
  final String? testCaseScenarioId;

  /// Provides test case scenario type. Type is one of the following:
  ///
  /// <ul>
  /// <li>
  /// Advanced
  /// </li>
  /// <li>
  /// Basic
  /// </li>
  /// </ul>
  final TestCaseScenarioType? testCaseScenarioType;

  TestCaseScenario({
    this.failure,
    this.status,
    this.systemMessage,
    this.testCaseScenarioId,
    this.testCaseScenarioType,
  });

  factory TestCaseScenario.fromJson(Map<String, dynamic> json) {
    return TestCaseScenario(
      failure: json['failure'] as String?,
      status:
          (json['status'] as String?)?.let(TestCaseScenarioStatus.fromString),
      systemMessage: json['systemMessage'] as String?,
      testCaseScenarioId: json['testCaseScenarioId'] as String?,
      testCaseScenarioType: (json['testCaseScenarioType'] as String?)
          ?.let(TestCaseScenarioType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final failure = this.failure;
    final status = this.status;
    final systemMessage = this.systemMessage;
    final testCaseScenarioId = this.testCaseScenarioId;
    final testCaseScenarioType = this.testCaseScenarioType;
    return {
      if (failure != null) 'failure': failure,
      if (status != null) 'status': status.value,
      if (systemMessage != null) 'systemMessage': systemMessage,
      if (testCaseScenarioId != null) 'testCaseScenarioId': testCaseScenarioId,
      if (testCaseScenarioType != null)
        'testCaseScenarioType': testCaseScenarioType.value,
    };
  }
}

/// @nodoc
class TestCaseScenarioType {
  static const advanced = TestCaseScenarioType._('Advanced');
  static const basic = TestCaseScenarioType._('Basic');

  final String value;

  const TestCaseScenarioType._(this.value);

  static const values = [advanced, basic];

  static TestCaseScenarioType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TestCaseScenarioType._(value));

  @override
  bool operator ==(other) =>
      other is TestCaseScenarioType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class TestCaseScenarioStatus {
  static const pass = TestCaseScenarioStatus._('PASS');
  static const fail = TestCaseScenarioStatus._('FAIL');
  static const canceled = TestCaseScenarioStatus._('CANCELED');
  static const pending = TestCaseScenarioStatus._('PENDING');
  static const running = TestCaseScenarioStatus._('RUNNING');
  static const stopping = TestCaseScenarioStatus._('STOPPING');
  static const stopped = TestCaseScenarioStatus._('STOPPED');
  static const passWithWarnings =
      TestCaseScenarioStatus._('PASS_WITH_WARNINGS');
  static const error = TestCaseScenarioStatus._('ERROR');

  final String value;

  const TestCaseScenarioStatus._(this.value);

  static const values = [
    pass,
    fail,
    canceled,
    pending,
    running,
    stopping,
    stopped,
    passWithWarnings,
    error
  ];

  static TestCaseScenarioStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TestCaseScenarioStatus._(value));

  @override
  bool operator ==(other) =>
      other is TestCaseScenarioStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AuthenticationMethod {
  static const x509ClientCertificate =
      AuthenticationMethod._('X509ClientCertificate');
  static const signatureVersion4 = AuthenticationMethod._('SignatureVersion4');

  final String value;

  const AuthenticationMethod._(this.value);

  static const values = [x509ClientCertificate, signatureVersion4];

  static AuthenticationMethod fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AuthenticationMethod._(value));

  @override
  bool operator ==(other) =>
      other is AuthenticationMethod && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ConflictException extends _s.GenericAwsException {
  ConflictException({String? type, String? message})
      : super(type: type, code: 'ConflictException', message: message);
}

/// @nodoc
class InternalServerException extends _s.GenericAwsException {
  InternalServerException({String? type, String? message})
      : super(type: type, code: 'InternalServerException', message: message);
}

/// @nodoc
class ResourceNotFoundException extends _s.GenericAwsException {
  ResourceNotFoundException({String? type, String? message})
      : super(type: type, code: 'ResourceNotFoundException', message: message);
}

/// @nodoc
class ValidationException extends _s.GenericAwsException {
  ValidationException({String? type, String? message})
      : super(type: type, code: 'ValidationException', message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'ConflictException': (type, message) =>
      ConflictException(type: type, message: message),
  'InternalServerException': (type, message) =>
      InternalServerException(type: type, message: message),
  'ResourceNotFoundException': (type, message) =>
      ResourceNotFoundException(type: type, message: message),
  'ValidationException': (type, message) =>
      ValidationException(type: type, message: message),
};
