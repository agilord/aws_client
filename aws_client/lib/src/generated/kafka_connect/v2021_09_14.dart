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

import 'v2021_09_14.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// <p/>
class KafkaConnect {
  final _s.RestJsonProtocol _protocol;
  factory KafkaConnect({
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
      endpointPrefix: 'kafkaconnect',
    );
    return KafkaConnect._(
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
  KafkaConnect._({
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

  /// Creates a connector using the specified properties.
  ///
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [ForbiddenException].
  /// May throw [InternalServerErrorException].
  /// May throw [NotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [capacity] :
  /// Information about the capacity allocated to the connector. Exactly one of
  /// the two properties must be specified.
  ///
  /// Parameter [connectorConfiguration] :
  /// A map of keys to values that represent the configuration for the
  /// connector.
  ///
  /// Parameter [connectorName] :
  /// The name of the connector.
  ///
  /// Parameter [kafkaCluster] :
  /// Specifies which Apache Kafka cluster to connect to.
  ///
  /// Parameter [kafkaClusterClientAuthentication] :
  /// Details of the client authentication used by the Apache Kafka cluster.
  ///
  /// Parameter [kafkaClusterEncryptionInTransit] :
  /// Details of encryption in transit to the Apache Kafka cluster.
  ///
  /// Parameter [kafkaConnectVersion] :
  /// The version of Kafka Connect. It has to be compatible with both the Apache
  /// Kafka cluster's version and the plugins.
  ///
  /// Parameter [plugins] :
  /// <important>
  /// Amazon MSK Connect does not currently support specifying multiple plugins
  /// as a list. To use more than one plugin for your connector, you can create
  /// a single custom plugin using a ZIP file that bundles multiple plugins
  /// together.
  /// </important>
  /// Specifies which plugin to use for the connector. You must specify a
  /// single-element list containing one <code>customPlugin</code> object.
  ///
  /// Parameter [serviceExecutionRoleArn] :
  /// The Amazon Resource Name (ARN) of the IAM role used by the connector to
  /// access the Amazon Web Services resources that it needs. The types of
  /// resources depends on the logic of the connector. For example, a connector
  /// that has Amazon S3 as a destination must have permissions that allow it to
  /// write to the S3 destination bucket.
  ///
  /// Parameter [connectorDescription] :
  /// A summary description of the connector.
  ///
  /// Parameter [logDelivery] :
  /// Details about log delivery.
  ///
  /// Parameter [networkType] :
  /// The network type of the connector. It gives connectors connectivity to
  /// either IPv4 (IPV4) or IPv4 and IPv6 (DUAL) destinations. Defaults to IPV4.
  ///
  /// Parameter [tags] :
  /// The tags you want to attach to the connector.
  ///
  /// Parameter [workerConfiguration] :
  /// Specifies which worker configuration to use with the connector.
  Future<CreateConnectorResponse> createConnector({
    required Capacity capacity,
    required Map<String, String> connectorConfiguration,
    required String connectorName,
    required KafkaCluster kafkaCluster,
    required KafkaClusterClientAuthentication kafkaClusterClientAuthentication,
    required KafkaClusterEncryptionInTransit kafkaClusterEncryptionInTransit,
    required String kafkaConnectVersion,
    required List<Plugin> plugins,
    required String serviceExecutionRoleArn,
    String? connectorDescription,
    LogDelivery? logDelivery,
    NetworkType? networkType,
    Map<String, String>? tags,
    WorkerConfiguration? workerConfiguration,
  }) async {
    final $payload = <String, dynamic>{
      'capacity': capacity,
      'connectorConfiguration': connectorConfiguration,
      'connectorName': connectorName,
      'kafkaCluster': kafkaCluster,
      'kafkaClusterClientAuthentication': kafkaClusterClientAuthentication,
      'kafkaClusterEncryptionInTransit': kafkaClusterEncryptionInTransit,
      'kafkaConnectVersion': kafkaConnectVersion,
      'plugins': plugins,
      'serviceExecutionRoleArn': serviceExecutionRoleArn,
      if (connectorDescription != null)
        'connectorDescription': connectorDescription,
      if (logDelivery != null) 'logDelivery': logDelivery,
      if (networkType != null) 'networkType': networkType.value,
      if (tags != null) 'tags': tags,
      if (workerConfiguration != null)
        'workerConfiguration': workerConfiguration,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/v1/connectors',
      exceptionFnMap: _exceptionFns,
    );
    return CreateConnectorResponse.fromJson(response);
  }

  /// Creates a custom plugin using the specified properties.
  ///
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [ForbiddenException].
  /// May throw [InternalServerErrorException].
  /// May throw [NotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [contentType] :
  /// The type of the plugin file.
  ///
  /// Parameter [location] :
  /// Information about the location of a custom plugin.
  ///
  /// Parameter [name] :
  /// The name of the custom plugin.
  ///
  /// Parameter [description] :
  /// A summary description of the custom plugin.
  ///
  /// Parameter [tags] :
  /// The tags you want to attach to the custom plugin.
  Future<CreateCustomPluginResponse> createCustomPlugin({
    required CustomPluginContentType contentType,
    required CustomPluginLocation location,
    required String name,
    String? description,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'contentType': contentType.value,
      'location': location,
      'name': name,
      if (description != null) 'description': description,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/v1/custom-plugins',
      exceptionFnMap: _exceptionFns,
    );
    return CreateCustomPluginResponse.fromJson(response);
  }

  /// Creates a worker configuration using the specified properties.
  ///
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [ForbiddenException].
  /// May throw [InternalServerErrorException].
  /// May throw [NotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [name] :
  /// The name of the worker configuration.
  ///
  /// Parameter [propertiesFileContent] :
  /// Base64 encoded contents of connect-distributed.properties file.
  ///
  /// Parameter [description] :
  /// A summary description of the worker configuration.
  ///
  /// Parameter [tags] :
  /// The tags you want to attach to the worker configuration.
  Future<CreateWorkerConfigurationResponse> createWorkerConfiguration({
    required String name,
    required String propertiesFileContent,
    String? description,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'name': name,
      'propertiesFileContent': propertiesFileContent,
      if (description != null) 'description': description,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/v1/worker-configurations',
      exceptionFnMap: _exceptionFns,
    );
    return CreateWorkerConfigurationResponse.fromJson(response);
  }

  /// Deletes the specified connector.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [InternalServerErrorException].
  /// May throw [NotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [connectorArn] :
  /// The Amazon Resource Name (ARN) of the connector that you want to delete.
  ///
  /// Parameter [currentVersion] :
  /// The current version of the connector that you want to delete.
  Future<DeleteConnectorResponse> deleteConnector({
    required String connectorArn,
    String? currentVersion,
  }) async {
    final $query = <String, List<String>>{
      if (currentVersion != null) 'currentVersion': [currentVersion],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/v1/connectors/${Uri.encodeComponent(connectorArn)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return DeleteConnectorResponse.fromJson(response);
  }

  /// Deletes a custom plugin.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [InternalServerErrorException].
  /// May throw [NotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [customPluginArn] :
  /// The Amazon Resource Name (ARN) of the custom plugin that you want to
  /// delete.
  Future<DeleteCustomPluginResponse> deleteCustomPlugin({
    required String customPluginArn,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/v1/custom-plugins/${Uri.encodeComponent(customPluginArn)}',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteCustomPluginResponse.fromJson(response);
  }

  /// Deletes the specified worker configuration.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [InternalServerErrorException].
  /// May throw [NotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [workerConfigurationArn] :
  /// The Amazon Resource Name (ARN) of the worker configuration that you want
  /// to delete.
  Future<DeleteWorkerConfigurationResponse> deleteWorkerConfiguration({
    required String workerConfigurationArn,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/v1/worker-configurations/${Uri.encodeComponent(workerConfigurationArn)}',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteWorkerConfigurationResponse.fromJson(response);
  }

  /// Returns summary information about the connector.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [InternalServerErrorException].
  /// May throw [NotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [connectorArn] :
  /// The Amazon Resource Name (ARN) of the connector that you want to describe.
  Future<DescribeConnectorResponse> describeConnector({
    required String connectorArn,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/v1/connectors/${Uri.encodeComponent(connectorArn)}',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeConnectorResponse.fromJson(response);
  }

  /// Returns information about the specified connector's operations.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [InternalServerErrorException].
  /// May throw [NotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [connectorOperationArn] :
  /// ARN of the connector operation to be described.
  Future<DescribeConnectorOperationResponse> describeConnectorOperation({
    required String connectorOperationArn,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/v1/connectorOperations/${Uri.encodeComponent(connectorOperationArn)}',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeConnectorOperationResponse.fromJson(response);
  }

  /// A summary description of the custom plugin.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [InternalServerErrorException].
  /// May throw [NotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [customPluginArn] :
  /// Returns information about a custom plugin.
  Future<DescribeCustomPluginResponse> describeCustomPlugin({
    required String customPluginArn,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/v1/custom-plugins/${Uri.encodeComponent(customPluginArn)}',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeCustomPluginResponse.fromJson(response);
  }

  /// Returns information about a worker configuration.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [InternalServerErrorException].
  /// May throw [NotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [workerConfigurationArn] :
  /// The Amazon Resource Name (ARN) of the worker configuration that you want
  /// to get information about.
  Future<DescribeWorkerConfigurationResponse> describeWorkerConfiguration({
    required String workerConfigurationArn,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/v1/worker-configurations/${Uri.encodeComponent(workerConfigurationArn)}',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeWorkerConfigurationResponse.fromJson(response);
  }

  /// Lists information about a connector's operation(s).
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [InternalServerErrorException].
  /// May throw [NotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [connectorArn] :
  /// The Amazon Resource Name (ARN) of the connector for which to list
  /// operations.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of connector operations to fetch in one get request.
  ///
  /// Parameter [nextToken] :
  /// If the response is truncated, it includes a NextToken. Send this NextToken
  /// in a subsequent request to continue listing from where it left off.
  Future<ListConnectorOperationsResponse> listConnectorOperations({
    required String connectorArn,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/v1/connectors/${Uri.encodeComponent(connectorArn)}/operations',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListConnectorOperationsResponse.fromJson(response);
  }

  /// Returns a list of all the connectors in this account and Region. The list
  /// is limited to connectors whose name starts with the specified prefix. The
  /// response also includes a description of each of the listed connectors.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [InternalServerErrorException].
  /// May throw [NotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [connectorNamePrefix] :
  /// The name prefix that you want to use to search for and list connectors.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of connectors to list in one response.
  ///
  /// Parameter [nextToken] :
  /// If the response of a ListConnectors operation is truncated, it will
  /// include a NextToken. Send this NextToken in a subsequent request to
  /// continue listing from where the previous operation left off.
  Future<ListConnectorsResponse> listConnectors({
    String? connectorNamePrefix,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $query = <String, List<String>>{
      if (connectorNamePrefix != null)
        'connectorNamePrefix': [connectorNamePrefix],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/v1/connectors',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListConnectorsResponse.fromJson(response);
  }

  /// Returns a list of all of the custom plugins in this account and Region.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [InternalServerErrorException].
  /// May throw [NotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of custom plugins to list in one response.
  ///
  /// Parameter [namePrefix] :
  /// Lists custom plugin names that start with the specified text string.
  ///
  /// Parameter [nextToken] :
  /// If the response of a ListCustomPlugins operation is truncated, it will
  /// include a NextToken. Send this NextToken in a subsequent request to
  /// continue listing from where the previous operation left off.
  Future<ListCustomPluginsResponse> listCustomPlugins({
    int? maxResults,
    String? namePrefix,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (namePrefix != null) 'namePrefix': [namePrefix],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/v1/custom-plugins',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListCustomPluginsResponse.fromJson(response);
  }

  /// Lists all the tags attached to the specified resource.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [InternalServerErrorException].
  /// May throw [NotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) of the resource for which you want to list
  /// all attached tags.
  Future<ListTagsForResourceResponse> listTagsForResource({
    required String resourceArn,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/v1/tags/${Uri.encodeComponent(resourceArn)}',
      exceptionFnMap: _exceptionFns,
    );
    return ListTagsForResourceResponse.fromJson(response);
  }

  /// Returns a list of all of the worker configurations in this account and
  /// Region.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [InternalServerErrorException].
  /// May throw [NotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of worker configurations to list in one response.
  ///
  /// Parameter [namePrefix] :
  /// Lists worker configuration names that start with the specified text
  /// string.
  ///
  /// Parameter [nextToken] :
  /// If the response of a ListWorkerConfigurations operation is truncated, it
  /// will include a NextToken. Send this NextToken in a subsequent request to
  /// continue listing from where the previous operation left off.
  Future<ListWorkerConfigurationsResponse> listWorkerConfigurations({
    int? maxResults,
    String? namePrefix,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (namePrefix != null) 'namePrefix': [namePrefix],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/v1/worker-configurations',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListWorkerConfigurationsResponse.fromJson(response);
  }

  /// Attaches tags to the specified resource.
  ///
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [ForbiddenException].
  /// May throw [InternalServerErrorException].
  /// May throw [NotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) of the resource to which you want to attach
  /// tags.
  ///
  /// Parameter [tags] :
  /// The tags that you want to attach to the resource.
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
      requestUri: '/v1/tags/${Uri.encodeComponent(resourceArn)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Removes tags from the specified resource.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [InternalServerErrorException].
  /// May throw [NotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) of the resource from which you want to
  /// remove tags.
  ///
  /// Parameter [tagKeys] :
  /// The keys of the tags that you want to remove from the resource.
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
      requestUri: '/v1/tags/${Uri.encodeComponent(resourceArn)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Updates the specified connector. For request body, specify only one
  /// parameter: either <code>capacity</code> or
  /// <code>connectorConfiguration</code>.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [InternalServerErrorException].
  /// May throw [NotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [connectorArn] :
  /// The Amazon Resource Name (ARN) of the connector that you want to update.
  ///
  /// Parameter [currentVersion] :
  /// The current version of the connector that you want to update.
  ///
  /// Parameter [capacity] :
  /// The target capacity.
  ///
  /// Parameter [connectorConfiguration] :
  /// A map of keys to values that represent the configuration for the
  /// connector.
  Future<UpdateConnectorResponse> updateConnector({
    required String connectorArn,
    required String currentVersion,
    CapacityUpdate? capacity,
    Map<String, String>? connectorConfiguration,
  }) async {
    final $query = <String, List<String>>{
      'currentVersion': [currentVersion],
    };
    final $payload = <String, dynamic>{
      if (capacity != null) 'capacity': capacity,
      if (connectorConfiguration != null)
        'connectorConfiguration': connectorConfiguration,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/v1/connectors/${Uri.encodeComponent(connectorArn)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return UpdateConnectorResponse.fromJson(response);
  }
}

/// @nodoc
class CreateConnectorResponse {
  /// The Amazon Resource Name (ARN) that Amazon assigned to the connector.
  final String? connectorArn;

  /// The name of the connector.
  final String? connectorName;

  /// The state of the connector.
  final ConnectorState? connectorState;

  CreateConnectorResponse({
    this.connectorArn,
    this.connectorName,
    this.connectorState,
  });

  factory CreateConnectorResponse.fromJson(Map<String, dynamic> json) {
    return CreateConnectorResponse(
      connectorArn: json['connectorArn'] as String?,
      connectorName: json['connectorName'] as String?,
      connectorState:
          (json['connectorState'] as String?)?.let(ConnectorState.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final connectorArn = this.connectorArn;
    final connectorName = this.connectorName;
    final connectorState = this.connectorState;
    return {
      if (connectorArn != null) 'connectorArn': connectorArn,
      if (connectorName != null) 'connectorName': connectorName,
      if (connectorState != null) 'connectorState': connectorState.value,
    };
  }
}

/// @nodoc
class CreateCustomPluginResponse {
  /// The Amazon Resource Name (ARN) that Amazon assigned to the custom plugin.
  final String? customPluginArn;

  /// The state of the custom plugin.
  final CustomPluginState? customPluginState;

  /// The name of the custom plugin.
  final String? name;

  /// The revision of the custom plugin.
  final int? revision;

  CreateCustomPluginResponse({
    this.customPluginArn,
    this.customPluginState,
    this.name,
    this.revision,
  });

  factory CreateCustomPluginResponse.fromJson(Map<String, dynamic> json) {
    return CreateCustomPluginResponse(
      customPluginArn: json['customPluginArn'] as String?,
      customPluginState: (json['customPluginState'] as String?)
          ?.let(CustomPluginState.fromString),
      name: json['name'] as String?,
      revision: json['revision'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final customPluginArn = this.customPluginArn;
    final customPluginState = this.customPluginState;
    final name = this.name;
    final revision = this.revision;
    return {
      if (customPluginArn != null) 'customPluginArn': customPluginArn,
      if (customPluginState != null)
        'customPluginState': customPluginState.value,
      if (name != null) 'name': name,
      if (revision != null) 'revision': revision,
    };
  }
}

/// @nodoc
class CreateWorkerConfigurationResponse {
  /// The time that the worker configuration was created.
  final DateTime? creationTime;

  /// The latest revision of the worker configuration.
  final WorkerConfigurationRevisionSummary? latestRevision;

  /// The name of the worker configuration.
  final String? name;

  /// The Amazon Resource Name (ARN) that Amazon assigned to the worker
  /// configuration.
  final String? workerConfigurationArn;

  /// The state of the worker configuration.
  final WorkerConfigurationState? workerConfigurationState;

  CreateWorkerConfigurationResponse({
    this.creationTime,
    this.latestRevision,
    this.name,
    this.workerConfigurationArn,
    this.workerConfigurationState,
  });

  factory CreateWorkerConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return CreateWorkerConfigurationResponse(
      creationTime: timeStampFromJson(json['creationTime']),
      latestRevision: json['latestRevision'] != null
          ? WorkerConfigurationRevisionSummary.fromJson(
              json['latestRevision'] as Map<String, dynamic>)
          : null,
      name: json['name'] as String?,
      workerConfigurationArn: json['workerConfigurationArn'] as String?,
      workerConfigurationState: (json['workerConfigurationState'] as String?)
          ?.let(WorkerConfigurationState.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final creationTime = this.creationTime;
    final latestRevision = this.latestRevision;
    final name = this.name;
    final workerConfigurationArn = this.workerConfigurationArn;
    final workerConfigurationState = this.workerConfigurationState;
    return {
      if (creationTime != null) 'creationTime': iso8601ToJson(creationTime),
      if (latestRevision != null) 'latestRevision': latestRevision,
      if (name != null) 'name': name,
      if (workerConfigurationArn != null)
        'workerConfigurationArn': workerConfigurationArn,
      if (workerConfigurationState != null)
        'workerConfigurationState': workerConfigurationState.value,
    };
  }
}

/// @nodoc
class DeleteConnectorResponse {
  /// The Amazon Resource Name (ARN) of the connector that you requested to
  /// delete.
  final String? connectorArn;

  /// The state of the connector that you requested to delete.
  final ConnectorState? connectorState;

  DeleteConnectorResponse({
    this.connectorArn,
    this.connectorState,
  });

  factory DeleteConnectorResponse.fromJson(Map<String, dynamic> json) {
    return DeleteConnectorResponse(
      connectorArn: json['connectorArn'] as String?,
      connectorState:
          (json['connectorState'] as String?)?.let(ConnectorState.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final connectorArn = this.connectorArn;
    final connectorState = this.connectorState;
    return {
      if (connectorArn != null) 'connectorArn': connectorArn,
      if (connectorState != null) 'connectorState': connectorState.value,
    };
  }
}

/// @nodoc
class DeleteCustomPluginResponse {
  /// The Amazon Resource Name (ARN) of the custom plugin that you requested to
  /// delete.
  final String? customPluginArn;

  /// The state of the custom plugin.
  final CustomPluginState? customPluginState;

  DeleteCustomPluginResponse({
    this.customPluginArn,
    this.customPluginState,
  });

  factory DeleteCustomPluginResponse.fromJson(Map<String, dynamic> json) {
    return DeleteCustomPluginResponse(
      customPluginArn: json['customPluginArn'] as String?,
      customPluginState: (json['customPluginState'] as String?)
          ?.let(CustomPluginState.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final customPluginArn = this.customPluginArn;
    final customPluginState = this.customPluginState;
    return {
      if (customPluginArn != null) 'customPluginArn': customPluginArn,
      if (customPluginState != null)
        'customPluginState': customPluginState.value,
    };
  }
}

/// @nodoc
class DeleteWorkerConfigurationResponse {
  /// The Amazon Resource Name (ARN) of the worker configuration that you
  /// requested to delete.
  final String? workerConfigurationArn;

  /// The state of the worker configuration.
  final WorkerConfigurationState? workerConfigurationState;

  DeleteWorkerConfigurationResponse({
    this.workerConfigurationArn,
    this.workerConfigurationState,
  });

  factory DeleteWorkerConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return DeleteWorkerConfigurationResponse(
      workerConfigurationArn: json['workerConfigurationArn'] as String?,
      workerConfigurationState: (json['workerConfigurationState'] as String?)
          ?.let(WorkerConfigurationState.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final workerConfigurationArn = this.workerConfigurationArn;
    final workerConfigurationState = this.workerConfigurationState;
    return {
      if (workerConfigurationArn != null)
        'workerConfigurationArn': workerConfigurationArn,
      if (workerConfigurationState != null)
        'workerConfigurationState': workerConfigurationState.value,
    };
  }
}

/// @nodoc
class DescribeConnectorResponse {
  /// Information about the capacity of the connector, whether it is auto scaled
  /// or provisioned.
  final CapacityDescription? capacity;

  /// The Amazon Resource Name (ARN) of the connector.
  final String? connectorArn;

  /// A map of keys to values that represent the configuration for the connector.
  final Map<String, String>? connectorConfiguration;

  /// A summary description of the connector.
  final String? connectorDescription;

  /// The name of the connector.
  final String? connectorName;

  /// The state of the connector.
  final ConnectorState? connectorState;

  /// The time the connector was created.
  final DateTime? creationTime;

  /// The current version of the connector.
  final String? currentVersion;

  /// The Apache Kafka cluster that the connector is connected to.
  final KafkaClusterDescription? kafkaCluster;

  /// The type of client authentication used to connect to the Apache Kafka
  /// cluster. The value is NONE when no client authentication is used.
  final KafkaClusterClientAuthenticationDescription?
      kafkaClusterClientAuthentication;

  /// Details of encryption in transit to the Apache Kafka cluster.
  final KafkaClusterEncryptionInTransitDescription?
      kafkaClusterEncryptionInTransit;

  /// The version of Kafka Connect. It has to be compatible with both the Apache
  /// Kafka cluster's version and the plugins.
  final String? kafkaConnectVersion;

  /// Details about delivering logs to Amazon CloudWatch Logs.
  final LogDeliveryDescription? logDelivery;

  /// The network type of the connector. It gives connectors connectivity to
  /// either IPv4 (IPV4) or IPv4 and IPv6 (DUAL) destinations. Defaults to IPV4.
  final NetworkType? networkType;

  /// Specifies which plugins were used for this connector.
  final List<PluginDescription>? plugins;

  /// The Amazon Resource Name (ARN) of the IAM role used by the connector to
  /// access Amazon Web Services resources.
  final String? serviceExecutionRoleArn;

  /// Details about the state of a connector.
  final StateDescription? stateDescription;

  /// Specifies which worker configuration was used for the connector.
  final WorkerConfigurationDescription? workerConfiguration;

  DescribeConnectorResponse({
    this.capacity,
    this.connectorArn,
    this.connectorConfiguration,
    this.connectorDescription,
    this.connectorName,
    this.connectorState,
    this.creationTime,
    this.currentVersion,
    this.kafkaCluster,
    this.kafkaClusterClientAuthentication,
    this.kafkaClusterEncryptionInTransit,
    this.kafkaConnectVersion,
    this.logDelivery,
    this.networkType,
    this.plugins,
    this.serviceExecutionRoleArn,
    this.stateDescription,
    this.workerConfiguration,
  });

  factory DescribeConnectorResponse.fromJson(Map<String, dynamic> json) {
    return DescribeConnectorResponse(
      capacity: json['capacity'] != null
          ? CapacityDescription.fromJson(
              json['capacity'] as Map<String, dynamic>)
          : null,
      connectorArn: json['connectorArn'] as String?,
      connectorConfiguration:
          (json['connectorConfiguration'] as Map<String, dynamic>?)
              ?.map((k, e) => MapEntry(k, e as String)),
      connectorDescription: json['connectorDescription'] as String?,
      connectorName: json['connectorName'] as String?,
      connectorState:
          (json['connectorState'] as String?)?.let(ConnectorState.fromString),
      creationTime: timeStampFromJson(json['creationTime']),
      currentVersion: json['currentVersion'] as String?,
      kafkaCluster: json['kafkaCluster'] != null
          ? KafkaClusterDescription.fromJson(
              json['kafkaCluster'] as Map<String, dynamic>)
          : null,
      kafkaClusterClientAuthentication:
          json['kafkaClusterClientAuthentication'] != null
              ? KafkaClusterClientAuthenticationDescription.fromJson(
                  json['kafkaClusterClientAuthentication']
                      as Map<String, dynamic>)
              : null,
      kafkaClusterEncryptionInTransit:
          json['kafkaClusterEncryptionInTransit'] != null
              ? KafkaClusterEncryptionInTransitDescription.fromJson(
                  json['kafkaClusterEncryptionInTransit']
                      as Map<String, dynamic>)
              : null,
      kafkaConnectVersion: json['kafkaConnectVersion'] as String?,
      logDelivery: json['logDelivery'] != null
          ? LogDeliveryDescription.fromJson(
              json['logDelivery'] as Map<String, dynamic>)
          : null,
      networkType:
          (json['networkType'] as String?)?.let(NetworkType.fromString),
      plugins: (json['plugins'] as List?)
          ?.nonNulls
          .map((e) => PluginDescription.fromJson(e as Map<String, dynamic>))
          .toList(),
      serviceExecutionRoleArn: json['serviceExecutionRoleArn'] as String?,
      stateDescription: json['stateDescription'] != null
          ? StateDescription.fromJson(
              json['stateDescription'] as Map<String, dynamic>)
          : null,
      workerConfiguration: json['workerConfiguration'] != null
          ? WorkerConfigurationDescription.fromJson(
              json['workerConfiguration'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final capacity = this.capacity;
    final connectorArn = this.connectorArn;
    final connectorConfiguration = this.connectorConfiguration;
    final connectorDescription = this.connectorDescription;
    final connectorName = this.connectorName;
    final connectorState = this.connectorState;
    final creationTime = this.creationTime;
    final currentVersion = this.currentVersion;
    final kafkaCluster = this.kafkaCluster;
    final kafkaClusterClientAuthentication =
        this.kafkaClusterClientAuthentication;
    final kafkaClusterEncryptionInTransit =
        this.kafkaClusterEncryptionInTransit;
    final kafkaConnectVersion = this.kafkaConnectVersion;
    final logDelivery = this.logDelivery;
    final networkType = this.networkType;
    final plugins = this.plugins;
    final serviceExecutionRoleArn = this.serviceExecutionRoleArn;
    final stateDescription = this.stateDescription;
    final workerConfiguration = this.workerConfiguration;
    return {
      if (capacity != null) 'capacity': capacity,
      if (connectorArn != null) 'connectorArn': connectorArn,
      if (connectorConfiguration != null)
        'connectorConfiguration': connectorConfiguration,
      if (connectorDescription != null)
        'connectorDescription': connectorDescription,
      if (connectorName != null) 'connectorName': connectorName,
      if (connectorState != null) 'connectorState': connectorState.value,
      if (creationTime != null) 'creationTime': iso8601ToJson(creationTime),
      if (currentVersion != null) 'currentVersion': currentVersion,
      if (kafkaCluster != null) 'kafkaCluster': kafkaCluster,
      if (kafkaClusterClientAuthentication != null)
        'kafkaClusterClientAuthentication': kafkaClusterClientAuthentication,
      if (kafkaClusterEncryptionInTransit != null)
        'kafkaClusterEncryptionInTransit': kafkaClusterEncryptionInTransit,
      if (kafkaConnectVersion != null)
        'kafkaConnectVersion': kafkaConnectVersion,
      if (logDelivery != null) 'logDelivery': logDelivery,
      if (networkType != null) 'networkType': networkType.value,
      if (plugins != null) 'plugins': plugins,
      if (serviceExecutionRoleArn != null)
        'serviceExecutionRoleArn': serviceExecutionRoleArn,
      if (stateDescription != null) 'stateDescription': stateDescription,
      if (workerConfiguration != null)
        'workerConfiguration': workerConfiguration,
    };
  }
}

/// @nodoc
class DescribeConnectorOperationResponse {
  /// The Amazon Resource Name (ARN) of the connector.
  final String? connectorArn;

  /// The Amazon Resource Name (ARN) of the connector operation.
  final String? connectorOperationArn;

  /// The state of the connector operation.
  final ConnectorOperationState? connectorOperationState;

  /// The type of connector operation performed.
  final ConnectorOperationType? connectorOperationType;

  /// The time when the operation was created.
  final DateTime? creationTime;

  /// The time when the operation ended.
  final DateTime? endTime;
  final StateDescription? errorInfo;

  /// The array of operation steps taken.
  final List<ConnectorOperationStep>? operationSteps;

  /// The origin connector configuration.
  final Map<String, String>? originConnectorConfiguration;

  /// The origin worker setting.
  final WorkerSetting? originWorkerSetting;

  /// The target connector configuration.
  final Map<String, String>? targetConnectorConfiguration;

  /// The target worker setting.
  final WorkerSetting? targetWorkerSetting;

  DescribeConnectorOperationResponse({
    this.connectorArn,
    this.connectorOperationArn,
    this.connectorOperationState,
    this.connectorOperationType,
    this.creationTime,
    this.endTime,
    this.errorInfo,
    this.operationSteps,
    this.originConnectorConfiguration,
    this.originWorkerSetting,
    this.targetConnectorConfiguration,
    this.targetWorkerSetting,
  });

  factory DescribeConnectorOperationResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeConnectorOperationResponse(
      connectorArn: json['connectorArn'] as String?,
      connectorOperationArn: json['connectorOperationArn'] as String?,
      connectorOperationState: (json['connectorOperationState'] as String?)
          ?.let(ConnectorOperationState.fromString),
      connectorOperationType: (json['connectorOperationType'] as String?)
          ?.let(ConnectorOperationType.fromString),
      creationTime: timeStampFromJson(json['creationTime']),
      endTime: timeStampFromJson(json['endTime']),
      errorInfo: json['errorInfo'] != null
          ? StateDescription.fromJson(json['errorInfo'] as Map<String, dynamic>)
          : null,
      operationSteps: (json['operationSteps'] as List?)
          ?.nonNulls
          .map(
              (e) => ConnectorOperationStep.fromJson(e as Map<String, dynamic>))
          .toList(),
      originConnectorConfiguration:
          (json['originConnectorConfiguration'] as Map<String, dynamic>?)
              ?.map((k, e) => MapEntry(k, e as String)),
      originWorkerSetting: json['originWorkerSetting'] != null
          ? WorkerSetting.fromJson(
              json['originWorkerSetting'] as Map<String, dynamic>)
          : null,
      targetConnectorConfiguration:
          (json['targetConnectorConfiguration'] as Map<String, dynamic>?)
              ?.map((k, e) => MapEntry(k, e as String)),
      targetWorkerSetting: json['targetWorkerSetting'] != null
          ? WorkerSetting.fromJson(
              json['targetWorkerSetting'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final connectorArn = this.connectorArn;
    final connectorOperationArn = this.connectorOperationArn;
    final connectorOperationState = this.connectorOperationState;
    final connectorOperationType = this.connectorOperationType;
    final creationTime = this.creationTime;
    final endTime = this.endTime;
    final errorInfo = this.errorInfo;
    final operationSteps = this.operationSteps;
    final originConnectorConfiguration = this.originConnectorConfiguration;
    final originWorkerSetting = this.originWorkerSetting;
    final targetConnectorConfiguration = this.targetConnectorConfiguration;
    final targetWorkerSetting = this.targetWorkerSetting;
    return {
      if (connectorArn != null) 'connectorArn': connectorArn,
      if (connectorOperationArn != null)
        'connectorOperationArn': connectorOperationArn,
      if (connectorOperationState != null)
        'connectorOperationState': connectorOperationState.value,
      if (connectorOperationType != null)
        'connectorOperationType': connectorOperationType.value,
      if (creationTime != null) 'creationTime': iso8601ToJson(creationTime),
      if (endTime != null) 'endTime': iso8601ToJson(endTime),
      if (errorInfo != null) 'errorInfo': errorInfo,
      if (operationSteps != null) 'operationSteps': operationSteps,
      if (originConnectorConfiguration != null)
        'originConnectorConfiguration': originConnectorConfiguration,
      if (originWorkerSetting != null)
        'originWorkerSetting': originWorkerSetting,
      if (targetConnectorConfiguration != null)
        'targetConnectorConfiguration': targetConnectorConfiguration,
      if (targetWorkerSetting != null)
        'targetWorkerSetting': targetWorkerSetting,
    };
  }
}

/// @nodoc
class DescribeCustomPluginResponse {
  /// The time that the custom plugin was created.
  final DateTime? creationTime;

  /// The Amazon Resource Name (ARN) of the custom plugin.
  final String? customPluginArn;

  /// The state of the custom plugin.
  final CustomPluginState? customPluginState;

  /// The description of the custom plugin.
  final String? description;

  /// The latest successfully created revision of the custom plugin. If there are
  /// no successfully created revisions, this field will be absent.
  final CustomPluginRevisionSummary? latestRevision;

  /// The name of the custom plugin.
  final String? name;

  /// Details about the state of a custom plugin.
  final StateDescription? stateDescription;

  DescribeCustomPluginResponse({
    this.creationTime,
    this.customPluginArn,
    this.customPluginState,
    this.description,
    this.latestRevision,
    this.name,
    this.stateDescription,
  });

  factory DescribeCustomPluginResponse.fromJson(Map<String, dynamic> json) {
    return DescribeCustomPluginResponse(
      creationTime: timeStampFromJson(json['creationTime']),
      customPluginArn: json['customPluginArn'] as String?,
      customPluginState: (json['customPluginState'] as String?)
          ?.let(CustomPluginState.fromString),
      description: json['description'] as String?,
      latestRevision: json['latestRevision'] != null
          ? CustomPluginRevisionSummary.fromJson(
              json['latestRevision'] as Map<String, dynamic>)
          : null,
      name: json['name'] as String?,
      stateDescription: json['stateDescription'] != null
          ? StateDescription.fromJson(
              json['stateDescription'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final creationTime = this.creationTime;
    final customPluginArn = this.customPluginArn;
    final customPluginState = this.customPluginState;
    final description = this.description;
    final latestRevision = this.latestRevision;
    final name = this.name;
    final stateDescription = this.stateDescription;
    return {
      if (creationTime != null) 'creationTime': iso8601ToJson(creationTime),
      if (customPluginArn != null) 'customPluginArn': customPluginArn,
      if (customPluginState != null)
        'customPluginState': customPluginState.value,
      if (description != null) 'description': description,
      if (latestRevision != null) 'latestRevision': latestRevision,
      if (name != null) 'name': name,
      if (stateDescription != null) 'stateDescription': stateDescription,
    };
  }
}

/// @nodoc
class DescribeWorkerConfigurationResponse {
  /// The time that the worker configuration was created.
  final DateTime? creationTime;

  /// The description of the worker configuration.
  final String? description;

  /// The latest revision of the custom configuration.
  final WorkerConfigurationRevisionDescription? latestRevision;

  /// The name of the worker configuration.
  final String? name;

  /// The Amazon Resource Name (ARN) of the custom configuration.
  final String? workerConfigurationArn;

  /// The state of the worker configuration.
  final WorkerConfigurationState? workerConfigurationState;

  DescribeWorkerConfigurationResponse({
    this.creationTime,
    this.description,
    this.latestRevision,
    this.name,
    this.workerConfigurationArn,
    this.workerConfigurationState,
  });

  factory DescribeWorkerConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeWorkerConfigurationResponse(
      creationTime: timeStampFromJson(json['creationTime']),
      description: json['description'] as String?,
      latestRevision: json['latestRevision'] != null
          ? WorkerConfigurationRevisionDescription.fromJson(
              json['latestRevision'] as Map<String, dynamic>)
          : null,
      name: json['name'] as String?,
      workerConfigurationArn: json['workerConfigurationArn'] as String?,
      workerConfigurationState: (json['workerConfigurationState'] as String?)
          ?.let(WorkerConfigurationState.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final creationTime = this.creationTime;
    final description = this.description;
    final latestRevision = this.latestRevision;
    final name = this.name;
    final workerConfigurationArn = this.workerConfigurationArn;
    final workerConfigurationState = this.workerConfigurationState;
    return {
      if (creationTime != null) 'creationTime': iso8601ToJson(creationTime),
      if (description != null) 'description': description,
      if (latestRevision != null) 'latestRevision': latestRevision,
      if (name != null) 'name': name,
      if (workerConfigurationArn != null)
        'workerConfigurationArn': workerConfigurationArn,
      if (workerConfigurationState != null)
        'workerConfigurationState': workerConfigurationState.value,
    };
  }
}

/// @nodoc
class ListConnectorOperationsResponse {
  /// An array of connector operation descriptions.
  final List<ConnectorOperationSummary>? connectorOperations;

  /// If the response is truncated, it includes a NextToken. Send this NextToken
  /// in a subsequent request to continue listing from where it left off.
  final String? nextToken;

  ListConnectorOperationsResponse({
    this.connectorOperations,
    this.nextToken,
  });

  factory ListConnectorOperationsResponse.fromJson(Map<String, dynamic> json) {
    return ListConnectorOperationsResponse(
      connectorOperations: (json['connectorOperations'] as List?)
          ?.nonNulls
          .map((e) =>
              ConnectorOperationSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final connectorOperations = this.connectorOperations;
    final nextToken = this.nextToken;
    return {
      if (connectorOperations != null)
        'connectorOperations': connectorOperations,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListConnectorsResponse {
  /// An array of connector descriptions.
  final List<ConnectorSummary>? connectors;

  /// If the response of a ListConnectors operation is truncated, it will include
  /// a NextToken. Send this NextToken in a subsequent request to continue listing
  /// from where it left off.
  final String? nextToken;

  ListConnectorsResponse({
    this.connectors,
    this.nextToken,
  });

  factory ListConnectorsResponse.fromJson(Map<String, dynamic> json) {
    return ListConnectorsResponse(
      connectors: (json['connectors'] as List?)
          ?.nonNulls
          .map((e) => ConnectorSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final connectors = this.connectors;
    final nextToken = this.nextToken;
    return {
      if (connectors != null) 'connectors': connectors,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListCustomPluginsResponse {
  /// An array of custom plugin descriptions.
  final List<CustomPluginSummary>? customPlugins;

  /// If the response of a ListCustomPlugins operation is truncated, it will
  /// include a NextToken. Send this NextToken in a subsequent request to continue
  /// listing from where the previous operation left off.
  final String? nextToken;

  ListCustomPluginsResponse({
    this.customPlugins,
    this.nextToken,
  });

  factory ListCustomPluginsResponse.fromJson(Map<String, dynamic> json) {
    return ListCustomPluginsResponse(
      customPlugins: (json['customPlugins'] as List?)
          ?.nonNulls
          .map((e) => CustomPluginSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final customPlugins = this.customPlugins;
    final nextToken = this.nextToken;
    return {
      if (customPlugins != null) 'customPlugins': customPlugins,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListTagsForResourceResponse {
  /// Lists the tags attached to the specified resource in the corresponding
  /// request.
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
class ListWorkerConfigurationsResponse {
  /// If the response of a ListWorkerConfigurations operation is truncated, it
  /// will include a NextToken. Send this NextToken in a subsequent request to
  /// continue listing from where the previous operation left off.
  final String? nextToken;

  /// An array of worker configuration descriptions.
  final List<WorkerConfigurationSummary>? workerConfigurations;

  ListWorkerConfigurationsResponse({
    this.nextToken,
    this.workerConfigurations,
  });

  factory ListWorkerConfigurationsResponse.fromJson(Map<String, dynamic> json) {
    return ListWorkerConfigurationsResponse(
      nextToken: json['nextToken'] as String?,
      workerConfigurations: (json['workerConfigurations'] as List?)
          ?.nonNulls
          .map((e) =>
              WorkerConfigurationSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final workerConfigurations = this.workerConfigurations;
    return {
      if (nextToken != null) 'nextToken': nextToken,
      if (workerConfigurations != null)
        'workerConfigurations': workerConfigurations,
    };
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
class UpdateConnectorResponse {
  /// The Amazon Resource Name (ARN) of the connector.
  final String? connectorArn;

  /// The Amazon Resource Name (ARN) of the connector operation.
  final String? connectorOperationArn;

  /// The state of the connector.
  final ConnectorState? connectorState;

  UpdateConnectorResponse({
    this.connectorArn,
    this.connectorOperationArn,
    this.connectorState,
  });

  factory UpdateConnectorResponse.fromJson(Map<String, dynamic> json) {
    return UpdateConnectorResponse(
      connectorArn: json['connectorArn'] as String?,
      connectorOperationArn: json['connectorOperationArn'] as String?,
      connectorState:
          (json['connectorState'] as String?)?.let(ConnectorState.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final connectorArn = this.connectorArn;
    final connectorOperationArn = this.connectorOperationArn;
    final connectorState = this.connectorState;
    return {
      if (connectorArn != null) 'connectorArn': connectorArn,
      if (connectorOperationArn != null)
        'connectorOperationArn': connectorOperationArn,
      if (connectorState != null) 'connectorState': connectorState.value,
    };
  }
}

/// @nodoc
class ConnectorState {
  static const running = ConnectorState._('RUNNING');
  static const creating = ConnectorState._('CREATING');
  static const updating = ConnectorState._('UPDATING');
  static const deleting = ConnectorState._('DELETING');
  static const failed = ConnectorState._('FAILED');

  final String value;

  const ConnectorState._(this.value);

  static const values = [running, creating, updating, deleting, failed];

  static ConnectorState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ConnectorState._(value));

  @override
  bool operator ==(other) => other is ConnectorState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The target capacity for the connector. The capacity can be auto scaled or
/// provisioned.
///
/// @nodoc
class CapacityUpdate {
  /// The target auto scaling setting.
  final AutoScalingUpdate? autoScaling;

  /// The target settings for provisioned capacity.
  final ProvisionedCapacityUpdate? provisionedCapacity;

  CapacityUpdate({
    this.autoScaling,
    this.provisionedCapacity,
  });

  Map<String, dynamic> toJson() {
    final autoScaling = this.autoScaling;
    final provisionedCapacity = this.provisionedCapacity;
    return {
      if (autoScaling != null) 'autoScaling': autoScaling,
      if (provisionedCapacity != null)
        'provisionedCapacity': provisionedCapacity,
    };
  }
}

/// The updates to the auto scaling parameters for the connector.
///
/// @nodoc
class AutoScalingUpdate {
  /// The target maximum number of workers allocated to the connector.
  final int maxWorkerCount;

  /// The target number of microcontroller units (MCUs) allocated to each
  /// connector worker. The valid values are 1,2,4,8.
  final int mcuCount;

  /// The target minimum number of workers allocated to the connector.
  final int minWorkerCount;

  /// The target scale-in policy for the connector.
  final ScaleInPolicyUpdate scaleInPolicy;

  /// The target scale-out policy for the connector.
  final ScaleOutPolicyUpdate scaleOutPolicy;

  /// The maximum number of tasks allocated to the connector during autoscaling
  /// operations. Must be at least equal to maxWorkerCount.
  final int? maxAutoscalingTaskCount;

  AutoScalingUpdate({
    required this.maxWorkerCount,
    required this.mcuCount,
    required this.minWorkerCount,
    required this.scaleInPolicy,
    required this.scaleOutPolicy,
    this.maxAutoscalingTaskCount,
  });

  Map<String, dynamic> toJson() {
    final maxWorkerCount = this.maxWorkerCount;
    final mcuCount = this.mcuCount;
    final minWorkerCount = this.minWorkerCount;
    final scaleInPolicy = this.scaleInPolicy;
    final scaleOutPolicy = this.scaleOutPolicy;
    final maxAutoscalingTaskCount = this.maxAutoscalingTaskCount;
    return {
      'maxWorkerCount': maxWorkerCount,
      'mcuCount': mcuCount,
      'minWorkerCount': minWorkerCount,
      'scaleInPolicy': scaleInPolicy,
      'scaleOutPolicy': scaleOutPolicy,
      if (maxAutoscalingTaskCount != null)
        'maxAutoscalingTaskCount': maxAutoscalingTaskCount,
    };
  }
}

/// An update to a connector's fixed capacity.
///
/// @nodoc
class ProvisionedCapacityUpdate {
  /// The number of microcontroller units (MCUs) allocated to each connector
  /// worker. The valid values are 1,2,4,8.
  final int mcuCount;

  /// The number of workers that are allocated to the connector.
  final int workerCount;

  ProvisionedCapacityUpdate({
    required this.mcuCount,
    required this.workerCount,
  });

  Map<String, dynamic> toJson() {
    final mcuCount = this.mcuCount;
    final workerCount = this.workerCount;
    return {
      'mcuCount': mcuCount,
      'workerCount': workerCount,
    };
  }
}

/// An update to the connector's scale-in policy.
///
/// @nodoc
class ScaleInPolicyUpdate {
  /// The target CPU utilization percentage threshold at which you want connector
  /// scale in to be triggered.
  final int cpuUtilizationPercentage;

  ScaleInPolicyUpdate({
    required this.cpuUtilizationPercentage,
  });

  Map<String, dynamic> toJson() {
    final cpuUtilizationPercentage = this.cpuUtilizationPercentage;
    return {
      'cpuUtilizationPercentage': cpuUtilizationPercentage,
    };
  }
}

/// An update to the connector's scale-out policy.
///
/// @nodoc
class ScaleOutPolicyUpdate {
  /// The target CPU utilization percentage threshold at which you want connector
  /// scale out to be triggered.
  final int cpuUtilizationPercentage;

  ScaleOutPolicyUpdate({
    required this.cpuUtilizationPercentage,
  });

  Map<String, dynamic> toJson() {
    final cpuUtilizationPercentage = this.cpuUtilizationPercentage;
    return {
      'cpuUtilizationPercentage': cpuUtilizationPercentage,
    };
  }
}

/// The summary of a worker configuration.
///
/// @nodoc
class WorkerConfigurationSummary {
  /// The time that a worker configuration was created.
  final DateTime? creationTime;

  /// The description of a worker configuration.
  final String? description;

  /// The latest revision of a worker configuration.
  final WorkerConfigurationRevisionSummary? latestRevision;

  /// The name of the worker configuration.
  final String? name;

  /// The Amazon Resource Name (ARN) of the worker configuration.
  final String? workerConfigurationArn;

  /// The state of the worker configuration.
  final WorkerConfigurationState? workerConfigurationState;

  WorkerConfigurationSummary({
    this.creationTime,
    this.description,
    this.latestRevision,
    this.name,
    this.workerConfigurationArn,
    this.workerConfigurationState,
  });

  factory WorkerConfigurationSummary.fromJson(Map<String, dynamic> json) {
    return WorkerConfigurationSummary(
      creationTime: timeStampFromJson(json['creationTime']),
      description: json['description'] as String?,
      latestRevision: json['latestRevision'] != null
          ? WorkerConfigurationRevisionSummary.fromJson(
              json['latestRevision'] as Map<String, dynamic>)
          : null,
      name: json['name'] as String?,
      workerConfigurationArn: json['workerConfigurationArn'] as String?,
      workerConfigurationState: (json['workerConfigurationState'] as String?)
          ?.let(WorkerConfigurationState.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final creationTime = this.creationTime;
    final description = this.description;
    final latestRevision = this.latestRevision;
    final name = this.name;
    final workerConfigurationArn = this.workerConfigurationArn;
    final workerConfigurationState = this.workerConfigurationState;
    return {
      if (creationTime != null) 'creationTime': iso8601ToJson(creationTime),
      if (description != null) 'description': description,
      if (latestRevision != null) 'latestRevision': latestRevision,
      if (name != null) 'name': name,
      if (workerConfigurationArn != null)
        'workerConfigurationArn': workerConfigurationArn,
      if (workerConfigurationState != null)
        'workerConfigurationState': workerConfigurationState.value,
    };
  }
}

/// The summary of a worker configuration revision.
///
/// @nodoc
class WorkerConfigurationRevisionSummary {
  /// The time that a worker configuration revision was created.
  final DateTime? creationTime;

  /// The description of a worker configuration revision.
  final String? description;

  /// The revision of a worker configuration.
  final int? revision;

  WorkerConfigurationRevisionSummary({
    this.creationTime,
    this.description,
    this.revision,
  });

  factory WorkerConfigurationRevisionSummary.fromJson(
      Map<String, dynamic> json) {
    return WorkerConfigurationRevisionSummary(
      creationTime: timeStampFromJson(json['creationTime']),
      description: json['description'] as String?,
      revision: json['revision'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final creationTime = this.creationTime;
    final description = this.description;
    final revision = this.revision;
    return {
      if (creationTime != null) 'creationTime': iso8601ToJson(creationTime),
      if (description != null) 'description': description,
      if (revision != null) 'revision': revision,
    };
  }
}

/// @nodoc
class WorkerConfigurationState {
  static const active = WorkerConfigurationState._('ACTIVE');
  static const deleting = WorkerConfigurationState._('DELETING');

  final String value;

  const WorkerConfigurationState._(this.value);

  static const values = [active, deleting];

  static WorkerConfigurationState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => WorkerConfigurationState._(value));

  @override
  bool operator ==(other) =>
      other is WorkerConfigurationState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A summary of the custom plugin.
///
/// @nodoc
class CustomPluginSummary {
  /// The time that the custom plugin was created.
  final DateTime? creationTime;

  /// The Amazon Resource Name (ARN) of the custom plugin.
  final String? customPluginArn;

  /// The state of the custom plugin.
  final CustomPluginState? customPluginState;

  /// A description of the custom plugin.
  final String? description;

  /// The latest revision of the custom plugin.
  final CustomPluginRevisionSummary? latestRevision;

  /// The name of the custom plugin.
  final String? name;

  CustomPluginSummary({
    this.creationTime,
    this.customPluginArn,
    this.customPluginState,
    this.description,
    this.latestRevision,
    this.name,
  });

  factory CustomPluginSummary.fromJson(Map<String, dynamic> json) {
    return CustomPluginSummary(
      creationTime: timeStampFromJson(json['creationTime']),
      customPluginArn: json['customPluginArn'] as String?,
      customPluginState: (json['customPluginState'] as String?)
          ?.let(CustomPluginState.fromString),
      description: json['description'] as String?,
      latestRevision: json['latestRevision'] != null
          ? CustomPluginRevisionSummary.fromJson(
              json['latestRevision'] as Map<String, dynamic>)
          : null,
      name: json['name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final creationTime = this.creationTime;
    final customPluginArn = this.customPluginArn;
    final customPluginState = this.customPluginState;
    final description = this.description;
    final latestRevision = this.latestRevision;
    final name = this.name;
    return {
      if (creationTime != null) 'creationTime': iso8601ToJson(creationTime),
      if (customPluginArn != null) 'customPluginArn': customPluginArn,
      if (customPluginState != null)
        'customPluginState': customPluginState.value,
      if (description != null) 'description': description,
      if (latestRevision != null) 'latestRevision': latestRevision,
      if (name != null) 'name': name,
    };
  }
}

/// @nodoc
class CustomPluginState {
  static const creating = CustomPluginState._('CREATING');
  static const createFailed = CustomPluginState._('CREATE_FAILED');
  static const active = CustomPluginState._('ACTIVE');
  static const updating = CustomPluginState._('UPDATING');
  static const updateFailed = CustomPluginState._('UPDATE_FAILED');
  static const deleting = CustomPluginState._('DELETING');

  final String value;

  const CustomPluginState._(this.value);

  static const values = [
    creating,
    createFailed,
    active,
    updating,
    updateFailed,
    deleting
  ];

  static CustomPluginState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => CustomPluginState._(value));

  @override
  bool operator ==(other) => other is CustomPluginState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Details about the revision of a custom plugin.
///
/// @nodoc
class CustomPluginRevisionSummary {
  /// The format of the plugin file.
  final CustomPluginContentType? contentType;

  /// The time that the custom plugin was created.
  final DateTime? creationTime;

  /// The description of the custom plugin.
  final String? description;

  /// Details about the custom plugin file.
  final CustomPluginFileDescription? fileDescription;

  /// Information about the location of the custom plugin.
  final CustomPluginLocationDescription? location;

  /// The revision of the custom plugin.
  final int? revision;

  CustomPluginRevisionSummary({
    this.contentType,
    this.creationTime,
    this.description,
    this.fileDescription,
    this.location,
    this.revision,
  });

  factory CustomPluginRevisionSummary.fromJson(Map<String, dynamic> json) {
    return CustomPluginRevisionSummary(
      contentType: (json['contentType'] as String?)
          ?.let(CustomPluginContentType.fromString),
      creationTime: timeStampFromJson(json['creationTime']),
      description: json['description'] as String?,
      fileDescription: json['fileDescription'] != null
          ? CustomPluginFileDescription.fromJson(
              json['fileDescription'] as Map<String, dynamic>)
          : null,
      location: json['location'] != null
          ? CustomPluginLocationDescription.fromJson(
              json['location'] as Map<String, dynamic>)
          : null,
      revision: json['revision'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final contentType = this.contentType;
    final creationTime = this.creationTime;
    final description = this.description;
    final fileDescription = this.fileDescription;
    final location = this.location;
    final revision = this.revision;
    return {
      if (contentType != null) 'contentType': contentType.value,
      if (creationTime != null) 'creationTime': iso8601ToJson(creationTime),
      if (description != null) 'description': description,
      if (fileDescription != null) 'fileDescription': fileDescription,
      if (location != null) 'location': location,
      if (revision != null) 'revision': revision,
    };
  }
}

/// @nodoc
class CustomPluginContentType {
  static const jar = CustomPluginContentType._('JAR');
  static const zip = CustomPluginContentType._('ZIP');

  final String value;

  const CustomPluginContentType._(this.value);

  static const values = [jar, zip];

  static CustomPluginContentType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => CustomPluginContentType._(value));

  @override
  bool operator ==(other) =>
      other is CustomPluginContentType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Details about a custom plugin file.
///
/// @nodoc
class CustomPluginFileDescription {
  /// The hex-encoded MD5 checksum of the custom plugin file. You can use it to
  /// validate the file.
  final String? fileMd5;

  /// The size in bytes of the custom plugin file. You can use it to validate the
  /// file.
  final int? fileSize;

  CustomPluginFileDescription({
    this.fileMd5,
    this.fileSize,
  });

  factory CustomPluginFileDescription.fromJson(Map<String, dynamic> json) {
    return CustomPluginFileDescription(
      fileMd5: json['fileMd5'] as String?,
      fileSize: json['fileSize'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final fileMd5 = this.fileMd5;
    final fileSize = this.fileSize;
    return {
      if (fileMd5 != null) 'fileMd5': fileMd5,
      if (fileSize != null) 'fileSize': fileSize,
    };
  }
}

/// Information about the location of a custom plugin.
///
/// @nodoc
class CustomPluginLocationDescription {
  /// The S3 bucket Amazon Resource Name (ARN), file key, and object version of
  /// the plugin file stored in Amazon S3.
  final S3LocationDescription? s3Location;

  CustomPluginLocationDescription({
    this.s3Location,
  });

  factory CustomPluginLocationDescription.fromJson(Map<String, dynamic> json) {
    return CustomPluginLocationDescription(
      s3Location: json['s3Location'] != null
          ? S3LocationDescription.fromJson(
              json['s3Location'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final s3Location = this.s3Location;
    return {
      if (s3Location != null) 's3Location': s3Location,
    };
  }
}

/// The description of the location of an object in Amazon S3.
///
/// @nodoc
class S3LocationDescription {
  /// The Amazon Resource Name (ARN) of an S3 bucket.
  final String? bucketArn;

  /// The file key for an object in an S3 bucket.
  final String? fileKey;

  /// The version of an object in an S3 bucket.
  final String? objectVersion;

  S3LocationDescription({
    this.bucketArn,
    this.fileKey,
    this.objectVersion,
  });

  factory S3LocationDescription.fromJson(Map<String, dynamic> json) {
    return S3LocationDescription(
      bucketArn: json['bucketArn'] as String?,
      fileKey: json['fileKey'] as String?,
      objectVersion: json['objectVersion'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final bucketArn = this.bucketArn;
    final fileKey = this.fileKey;
    final objectVersion = this.objectVersion;
    return {
      if (bucketArn != null) 'bucketArn': bucketArn,
      if (fileKey != null) 'fileKey': fileKey,
      if (objectVersion != null) 'objectVersion': objectVersion,
    };
  }
}

/// Summary of a connector.
///
/// @nodoc
class ConnectorSummary {
  /// The connector's compute capacity settings.
  final CapacityDescription? capacity;

  /// The Amazon Resource Name (ARN) of the connector.
  final String? connectorArn;

  /// The description of the connector.
  final String? connectorDescription;

  /// The name of the connector.
  final String? connectorName;

  /// The state of the connector.
  final ConnectorState? connectorState;

  /// The time that the connector was created.
  final DateTime? creationTime;

  /// The current version of the connector.
  final String? currentVersion;

  /// The details of the Apache Kafka cluster to which the connector is connected.
  final KafkaClusterDescription? kafkaCluster;

  /// The type of client authentication used to connect to the Apache Kafka
  /// cluster. The value is NONE when no client authentication is used.
  final KafkaClusterClientAuthenticationDescription?
      kafkaClusterClientAuthentication;

  /// Details of encryption in transit to the Apache Kafka cluster.
  final KafkaClusterEncryptionInTransitDescription?
      kafkaClusterEncryptionInTransit;

  /// The version of Kafka Connect. It has to be compatible with both the Apache
  /// Kafka cluster's version and the plugins.
  final String? kafkaConnectVersion;

  /// The settings for delivering connector logs to Amazon CloudWatch Logs.
  final LogDeliveryDescription? logDelivery;

  /// The network type of the connector. It gives connectors connectivity to
  /// either IPv4 (IPV4) or IPv4 and IPv6 (DUAL) destinations. Defaults to IPV4.
  final NetworkType? networkType;

  /// Specifies which plugins were used for this connector.
  final List<PluginDescription>? plugins;

  /// The Amazon Resource Name (ARN) of the IAM role used by the connector to
  /// access Amazon Web Services resources.
  final String? serviceExecutionRoleArn;

  /// The worker configurations that are in use with the connector.
  final WorkerConfigurationDescription? workerConfiguration;

  ConnectorSummary({
    this.capacity,
    this.connectorArn,
    this.connectorDescription,
    this.connectorName,
    this.connectorState,
    this.creationTime,
    this.currentVersion,
    this.kafkaCluster,
    this.kafkaClusterClientAuthentication,
    this.kafkaClusterEncryptionInTransit,
    this.kafkaConnectVersion,
    this.logDelivery,
    this.networkType,
    this.plugins,
    this.serviceExecutionRoleArn,
    this.workerConfiguration,
  });

  factory ConnectorSummary.fromJson(Map<String, dynamic> json) {
    return ConnectorSummary(
      capacity: json['capacity'] != null
          ? CapacityDescription.fromJson(
              json['capacity'] as Map<String, dynamic>)
          : null,
      connectorArn: json['connectorArn'] as String?,
      connectorDescription: json['connectorDescription'] as String?,
      connectorName: json['connectorName'] as String?,
      connectorState:
          (json['connectorState'] as String?)?.let(ConnectorState.fromString),
      creationTime: timeStampFromJson(json['creationTime']),
      currentVersion: json['currentVersion'] as String?,
      kafkaCluster: json['kafkaCluster'] != null
          ? KafkaClusterDescription.fromJson(
              json['kafkaCluster'] as Map<String, dynamic>)
          : null,
      kafkaClusterClientAuthentication:
          json['kafkaClusterClientAuthentication'] != null
              ? KafkaClusterClientAuthenticationDescription.fromJson(
                  json['kafkaClusterClientAuthentication']
                      as Map<String, dynamic>)
              : null,
      kafkaClusterEncryptionInTransit:
          json['kafkaClusterEncryptionInTransit'] != null
              ? KafkaClusterEncryptionInTransitDescription.fromJson(
                  json['kafkaClusterEncryptionInTransit']
                      as Map<String, dynamic>)
              : null,
      kafkaConnectVersion: json['kafkaConnectVersion'] as String?,
      logDelivery: json['logDelivery'] != null
          ? LogDeliveryDescription.fromJson(
              json['logDelivery'] as Map<String, dynamic>)
          : null,
      networkType:
          (json['networkType'] as String?)?.let(NetworkType.fromString),
      plugins: (json['plugins'] as List?)
          ?.nonNulls
          .map((e) => PluginDescription.fromJson(e as Map<String, dynamic>))
          .toList(),
      serviceExecutionRoleArn: json['serviceExecutionRoleArn'] as String?,
      workerConfiguration: json['workerConfiguration'] != null
          ? WorkerConfigurationDescription.fromJson(
              json['workerConfiguration'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final capacity = this.capacity;
    final connectorArn = this.connectorArn;
    final connectorDescription = this.connectorDescription;
    final connectorName = this.connectorName;
    final connectorState = this.connectorState;
    final creationTime = this.creationTime;
    final currentVersion = this.currentVersion;
    final kafkaCluster = this.kafkaCluster;
    final kafkaClusterClientAuthentication =
        this.kafkaClusterClientAuthentication;
    final kafkaClusterEncryptionInTransit =
        this.kafkaClusterEncryptionInTransit;
    final kafkaConnectVersion = this.kafkaConnectVersion;
    final logDelivery = this.logDelivery;
    final networkType = this.networkType;
    final plugins = this.plugins;
    final serviceExecutionRoleArn = this.serviceExecutionRoleArn;
    final workerConfiguration = this.workerConfiguration;
    return {
      if (capacity != null) 'capacity': capacity,
      if (connectorArn != null) 'connectorArn': connectorArn,
      if (connectorDescription != null)
        'connectorDescription': connectorDescription,
      if (connectorName != null) 'connectorName': connectorName,
      if (connectorState != null) 'connectorState': connectorState.value,
      if (creationTime != null) 'creationTime': iso8601ToJson(creationTime),
      if (currentVersion != null) 'currentVersion': currentVersion,
      if (kafkaCluster != null) 'kafkaCluster': kafkaCluster,
      if (kafkaClusterClientAuthentication != null)
        'kafkaClusterClientAuthentication': kafkaClusterClientAuthentication,
      if (kafkaClusterEncryptionInTransit != null)
        'kafkaClusterEncryptionInTransit': kafkaClusterEncryptionInTransit,
      if (kafkaConnectVersion != null)
        'kafkaConnectVersion': kafkaConnectVersion,
      if (logDelivery != null) 'logDelivery': logDelivery,
      if (networkType != null) 'networkType': networkType.value,
      if (plugins != null) 'plugins': plugins,
      if (serviceExecutionRoleArn != null)
        'serviceExecutionRoleArn': serviceExecutionRoleArn,
      if (workerConfiguration != null)
        'workerConfiguration': workerConfiguration,
    };
  }
}

/// A description of the connector's capacity.
///
/// @nodoc
class CapacityDescription {
  /// Describes the connector's auto scaling capacity.
  final AutoScalingDescription? autoScaling;

  /// Describes a connector's provisioned capacity.
  final ProvisionedCapacityDescription? provisionedCapacity;

  CapacityDescription({
    this.autoScaling,
    this.provisionedCapacity,
  });

  factory CapacityDescription.fromJson(Map<String, dynamic> json) {
    return CapacityDescription(
      autoScaling: json['autoScaling'] != null
          ? AutoScalingDescription.fromJson(
              json['autoScaling'] as Map<String, dynamic>)
          : null,
      provisionedCapacity: json['provisionedCapacity'] != null
          ? ProvisionedCapacityDescription.fromJson(
              json['provisionedCapacity'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final autoScaling = this.autoScaling;
    final provisionedCapacity = this.provisionedCapacity;
    return {
      if (autoScaling != null) 'autoScaling': autoScaling,
      if (provisionedCapacity != null)
        'provisionedCapacity': provisionedCapacity,
    };
  }
}

/// Details of how to connect to the Apache Kafka cluster.
///
/// @nodoc
class KafkaClusterDescription {
  /// The Apache Kafka cluster to which the connector is connected.
  final ApacheKafkaClusterDescription? apacheKafkaCluster;

  KafkaClusterDescription({
    this.apacheKafkaCluster,
  });

  factory KafkaClusterDescription.fromJson(Map<String, dynamic> json) {
    return KafkaClusterDescription(
      apacheKafkaCluster: json['apacheKafkaCluster'] != null
          ? ApacheKafkaClusterDescription.fromJson(
              json['apacheKafkaCluster'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final apacheKafkaCluster = this.apacheKafkaCluster;
    return {
      if (apacheKafkaCluster != null) 'apacheKafkaCluster': apacheKafkaCluster,
    };
  }
}

/// The client authentication information used in order to authenticate with the
/// Apache Kafka cluster.
///
/// @nodoc
class KafkaClusterClientAuthenticationDescription {
  /// The type of client authentication used to connect to the Apache Kafka
  /// cluster. Value NONE means that no client authentication is used.
  final KafkaClusterClientAuthenticationType? authenticationType;

  KafkaClusterClientAuthenticationDescription({
    this.authenticationType,
  });

  factory KafkaClusterClientAuthenticationDescription.fromJson(
      Map<String, dynamic> json) {
    return KafkaClusterClientAuthenticationDescription(
      authenticationType: (json['authenticationType'] as String?)
          ?.let(KafkaClusterClientAuthenticationType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final authenticationType = this.authenticationType;
    return {
      if (authenticationType != null)
        'authenticationType': authenticationType.value,
    };
  }
}

/// The description of the encryption in transit to the Apache Kafka cluster.
///
/// @nodoc
class KafkaClusterEncryptionInTransitDescription {
  /// The type of encryption in transit to the Apache Kafka cluster.
  final KafkaClusterEncryptionInTransitType? encryptionType;

  KafkaClusterEncryptionInTransitDescription({
    this.encryptionType,
  });

  factory KafkaClusterEncryptionInTransitDescription.fromJson(
      Map<String, dynamic> json) {
    return KafkaClusterEncryptionInTransitDescription(
      encryptionType: (json['encryptionType'] as String?)
          ?.let(KafkaClusterEncryptionInTransitType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final encryptionType = this.encryptionType;
    return {
      if (encryptionType != null) 'encryptionType': encryptionType.value,
    };
  }
}

/// The description of the log delivery settings.
///
/// @nodoc
class LogDeliveryDescription {
  /// The workers can send worker logs to different destination types. This
  /// configuration specifies the details of these destinations.
  final WorkerLogDeliveryDescription? workerLogDelivery;

  LogDeliveryDescription({
    this.workerLogDelivery,
  });

  factory LogDeliveryDescription.fromJson(Map<String, dynamic> json) {
    return LogDeliveryDescription(
      workerLogDelivery: json['workerLogDelivery'] != null
          ? WorkerLogDeliveryDescription.fromJson(
              json['workerLogDelivery'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final workerLogDelivery = this.workerLogDelivery;
    return {
      if (workerLogDelivery != null) 'workerLogDelivery': workerLogDelivery,
    };
  }
}

/// The network type of a connector.
///
/// @nodoc
class NetworkType {
  static const ipv4 = NetworkType._('IPV4');
  static const dual = NetworkType._('DUAL');

  final String value;

  const NetworkType._(this.value);

  static const values = [ipv4, dual];

  static NetworkType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => NetworkType._(value));

  @override
  bool operator ==(other) => other is NetworkType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The description of the worker configuration.
///
/// @nodoc
class WorkerConfigurationDescription {
  /// The revision of the worker configuration.
  final int? revision;

  /// The Amazon Resource Name (ARN) of the worker configuration.
  final String? workerConfigurationArn;

  WorkerConfigurationDescription({
    this.revision,
    this.workerConfigurationArn,
  });

  factory WorkerConfigurationDescription.fromJson(Map<String, dynamic> json) {
    return WorkerConfigurationDescription(
      revision: json['revision'] as int?,
      workerConfigurationArn: json['workerConfigurationArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final revision = this.revision;
    final workerConfigurationArn = this.workerConfigurationArn;
    return {
      if (revision != null) 'revision': revision,
      if (workerConfigurationArn != null)
        'workerConfigurationArn': workerConfigurationArn,
    };
  }
}

/// The description of the plugin.
///
/// @nodoc
class PluginDescription {
  /// Details about a custom plugin.
  final CustomPluginDescription? customPlugin;

  PluginDescription({
    this.customPlugin,
  });

  factory PluginDescription.fromJson(Map<String, dynamic> json) {
    return PluginDescription(
      customPlugin: json['customPlugin'] != null
          ? CustomPluginDescription.fromJson(
              json['customPlugin'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final customPlugin = this.customPlugin;
    return {
      if (customPlugin != null) 'customPlugin': customPlugin,
    };
  }
}

/// Details about a custom plugin.
///
/// @nodoc
class CustomPluginDescription {
  /// The Amazon Resource Name (ARN) of the custom plugin.
  final String? customPluginArn;

  /// The revision of the custom plugin.
  final int? revision;

  CustomPluginDescription({
    this.customPluginArn,
    this.revision,
  });

  factory CustomPluginDescription.fromJson(Map<String, dynamic> json) {
    return CustomPluginDescription(
      customPluginArn: json['customPluginArn'] as String?,
      revision: json['revision'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final customPluginArn = this.customPluginArn;
    final revision = this.revision;
    return {
      if (customPluginArn != null) 'customPluginArn': customPluginArn,
      if (revision != null) 'revision': revision,
    };
  }
}

/// Workers can send worker logs to different destination types. This
/// configuration specifies the details of these destinations.
///
/// @nodoc
class WorkerLogDeliveryDescription {
  /// Details about delivering logs to Amazon CloudWatch Logs.
  final CloudWatchLogsLogDeliveryDescription? cloudWatchLogs;

  /// Details about delivering logs to Amazon Kinesis Data Firehose.
  final FirehoseLogDeliveryDescription? firehose;

  /// Details about delivering logs to Amazon S3.
  final S3LogDeliveryDescription? s3;

  WorkerLogDeliveryDescription({
    this.cloudWatchLogs,
    this.firehose,
    this.s3,
  });

  factory WorkerLogDeliveryDescription.fromJson(Map<String, dynamic> json) {
    return WorkerLogDeliveryDescription(
      cloudWatchLogs: json['cloudWatchLogs'] != null
          ? CloudWatchLogsLogDeliveryDescription.fromJson(
              json['cloudWatchLogs'] as Map<String, dynamic>)
          : null,
      firehose: json['firehose'] != null
          ? FirehoseLogDeliveryDescription.fromJson(
              json['firehose'] as Map<String, dynamic>)
          : null,
      s3: json['s3'] != null
          ? S3LogDeliveryDescription.fromJson(
              json['s3'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final cloudWatchLogs = this.cloudWatchLogs;
    final firehose = this.firehose;
    final s3 = this.s3;
    return {
      if (cloudWatchLogs != null) 'cloudWatchLogs': cloudWatchLogs,
      if (firehose != null) 'firehose': firehose,
      if (s3 != null) 's3': s3,
    };
  }
}

/// A description of the log delivery settings.
///
/// @nodoc
class CloudWatchLogsLogDeliveryDescription {
  /// Whether log delivery to Amazon CloudWatch Logs is enabled.
  final bool? enabled;

  /// The name of the CloudWatch log group that is the destination for log
  /// delivery.
  final String? logGroup;

  CloudWatchLogsLogDeliveryDescription({
    this.enabled,
    this.logGroup,
  });

  factory CloudWatchLogsLogDeliveryDescription.fromJson(
      Map<String, dynamic> json) {
    return CloudWatchLogsLogDeliveryDescription(
      enabled: json['enabled'] as bool?,
      logGroup: json['logGroup'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final enabled = this.enabled;
    final logGroup = this.logGroup;
    return {
      if (enabled != null) 'enabled': enabled,
      if (logGroup != null) 'logGroup': logGroup,
    };
  }
}

/// A description of the settings for delivering logs to Amazon Kinesis Data
/// Firehose.
///
/// @nodoc
class FirehoseLogDeliveryDescription {
  /// The name of the Kinesis Data Firehose delivery stream that is the
  /// destination for log delivery.
  final String? deliveryStream;

  /// Specifies whether connector logs get delivered to Amazon Kinesis Data
  /// Firehose.
  final bool? enabled;

  FirehoseLogDeliveryDescription({
    this.deliveryStream,
    this.enabled,
  });

  factory FirehoseLogDeliveryDescription.fromJson(Map<String, dynamic> json) {
    return FirehoseLogDeliveryDescription(
      deliveryStream: json['deliveryStream'] as String?,
      enabled: json['enabled'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final deliveryStream = this.deliveryStream;
    final enabled = this.enabled;
    return {
      if (deliveryStream != null) 'deliveryStream': deliveryStream,
      if (enabled != null) 'enabled': enabled,
    };
  }
}

/// The description of the details about delivering logs to Amazon S3.
///
/// @nodoc
class S3LogDeliveryDescription {
  /// The name of the S3 bucket that is the destination for log delivery.
  final String? bucket;

  /// Specifies whether connector logs get sent to the specified Amazon S3
  /// destination.
  final bool? enabled;

  /// The S3 prefix that is the destination for log delivery.
  final String? prefix;

  S3LogDeliveryDescription({
    this.bucket,
    this.enabled,
    this.prefix,
  });

  factory S3LogDeliveryDescription.fromJson(Map<String, dynamic> json) {
    return S3LogDeliveryDescription(
      bucket: json['bucket'] as String?,
      enabled: json['enabled'] as bool?,
      prefix: json['prefix'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final bucket = this.bucket;
    final enabled = this.enabled;
    final prefix = this.prefix;
    return {
      if (bucket != null) 'bucket': bucket,
      if (enabled != null) 'enabled': enabled,
      if (prefix != null) 'prefix': prefix,
    };
  }
}

/// @nodoc
class KafkaClusterEncryptionInTransitType {
  static const plaintext = KafkaClusterEncryptionInTransitType._('PLAINTEXT');
  static const tls = KafkaClusterEncryptionInTransitType._('TLS');

  final String value;

  const KafkaClusterEncryptionInTransitType._(this.value);

  static const values = [plaintext, tls];

  static KafkaClusterEncryptionInTransitType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => KafkaClusterEncryptionInTransitType._(value));

  @override
  bool operator ==(other) =>
      other is KafkaClusterEncryptionInTransitType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class KafkaClusterClientAuthenticationType {
  static const none = KafkaClusterClientAuthenticationType._('NONE');
  static const iam = KafkaClusterClientAuthenticationType._('IAM');

  final String value;

  const KafkaClusterClientAuthenticationType._(this.value);

  static const values = [none, iam];

  static KafkaClusterClientAuthenticationType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => KafkaClusterClientAuthenticationType._(value));

  @override
  bool operator ==(other) =>
      other is KafkaClusterClientAuthenticationType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The description of the Apache Kafka cluster to which the connector is
/// connected.
///
/// @nodoc
class ApacheKafkaClusterDescription {
  /// The bootstrap servers of the cluster.
  final String? bootstrapServers;

  /// Details of an Amazon VPC which has network connectivity to the Apache Kafka
  /// cluster.
  final VpcDescription? vpc;

  ApacheKafkaClusterDescription({
    this.bootstrapServers,
    this.vpc,
  });

  factory ApacheKafkaClusterDescription.fromJson(Map<String, dynamic> json) {
    return ApacheKafkaClusterDescription(
      bootstrapServers: json['bootstrapServers'] as String?,
      vpc: json['vpc'] != null
          ? VpcDescription.fromJson(json['vpc'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final bootstrapServers = this.bootstrapServers;
    final vpc = this.vpc;
    return {
      if (bootstrapServers != null) 'bootstrapServers': bootstrapServers,
      if (vpc != null) 'vpc': vpc,
    };
  }
}

/// The description of the VPC in which the connector resides.
///
/// @nodoc
class VpcDescription {
  /// The security groups for the connector.
  final List<String>? securityGroups;

  /// The subnets for the connector.
  final List<String>? subnets;

  VpcDescription({
    this.securityGroups,
    this.subnets,
  });

  factory VpcDescription.fromJson(Map<String, dynamic> json) {
    return VpcDescription(
      securityGroups: (json['securityGroups'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      subnets:
          (json['subnets'] as List?)?.nonNulls.map((e) => e as String).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final securityGroups = this.securityGroups;
    final subnets = this.subnets;
    return {
      if (securityGroups != null) 'securityGroups': securityGroups,
      if (subnets != null) 'subnets': subnets,
    };
  }
}

/// Information about the auto scaling parameters for the connector.
///
/// @nodoc
class AutoScalingDescription {
  /// The maximum number of tasks allocated to the connector during autoscaling
  /// operations. Must be at least equal to maxWorkerCount.
  final int? maxAutoscalingTaskCount;

  /// The maximum number of workers allocated to the connector.
  final int? maxWorkerCount;

  /// The number of microcontroller units (MCUs) allocated to each connector
  /// worker. The valid values are 1,2,4,8.
  final int? mcuCount;

  /// The minimum number of workers allocated to the connector.
  final int? minWorkerCount;

  /// The scale-in policy for the connector.
  final ScaleInPolicyDescription? scaleInPolicy;

  /// The scale-out policy for the connector.
  final ScaleOutPolicyDescription? scaleOutPolicy;

  AutoScalingDescription({
    this.maxAutoscalingTaskCount,
    this.maxWorkerCount,
    this.mcuCount,
    this.minWorkerCount,
    this.scaleInPolicy,
    this.scaleOutPolicy,
  });

  factory AutoScalingDescription.fromJson(Map<String, dynamic> json) {
    return AutoScalingDescription(
      maxAutoscalingTaskCount: json['maxAutoscalingTaskCount'] as int?,
      maxWorkerCount: json['maxWorkerCount'] as int?,
      mcuCount: json['mcuCount'] as int?,
      minWorkerCount: json['minWorkerCount'] as int?,
      scaleInPolicy: json['scaleInPolicy'] != null
          ? ScaleInPolicyDescription.fromJson(
              json['scaleInPolicy'] as Map<String, dynamic>)
          : null,
      scaleOutPolicy: json['scaleOutPolicy'] != null
          ? ScaleOutPolicyDescription.fromJson(
              json['scaleOutPolicy'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final maxAutoscalingTaskCount = this.maxAutoscalingTaskCount;
    final maxWorkerCount = this.maxWorkerCount;
    final mcuCount = this.mcuCount;
    final minWorkerCount = this.minWorkerCount;
    final scaleInPolicy = this.scaleInPolicy;
    final scaleOutPolicy = this.scaleOutPolicy;
    return {
      if (maxAutoscalingTaskCount != null)
        'maxAutoscalingTaskCount': maxAutoscalingTaskCount,
      if (maxWorkerCount != null) 'maxWorkerCount': maxWorkerCount,
      if (mcuCount != null) 'mcuCount': mcuCount,
      if (minWorkerCount != null) 'minWorkerCount': minWorkerCount,
      if (scaleInPolicy != null) 'scaleInPolicy': scaleInPolicy,
      if (scaleOutPolicy != null) 'scaleOutPolicy': scaleOutPolicy,
    };
  }
}

/// The description of a connector's provisioned capacity.
///
/// @nodoc
class ProvisionedCapacityDescription {
  /// The number of microcontroller units (MCUs) allocated to each connector
  /// worker. The valid values are 1,2,4,8.
  final int? mcuCount;

  /// The number of workers that are allocated to the connector.
  final int? workerCount;

  ProvisionedCapacityDescription({
    this.mcuCount,
    this.workerCount,
  });

  factory ProvisionedCapacityDescription.fromJson(Map<String, dynamic> json) {
    return ProvisionedCapacityDescription(
      mcuCount: json['mcuCount'] as int?,
      workerCount: json['workerCount'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final mcuCount = this.mcuCount;
    final workerCount = this.workerCount;
    return {
      if (mcuCount != null) 'mcuCount': mcuCount,
      if (workerCount != null) 'workerCount': workerCount,
    };
  }
}

/// The description of the scale-in policy for the connector.
///
/// @nodoc
class ScaleInPolicyDescription {
  /// Specifies the CPU utilization percentage threshold at which you want
  /// connector scale in to be triggered.
  final int? cpuUtilizationPercentage;

  ScaleInPolicyDescription({
    this.cpuUtilizationPercentage,
  });

  factory ScaleInPolicyDescription.fromJson(Map<String, dynamic> json) {
    return ScaleInPolicyDescription(
      cpuUtilizationPercentage: json['cpuUtilizationPercentage'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final cpuUtilizationPercentage = this.cpuUtilizationPercentage;
    return {
      if (cpuUtilizationPercentage != null)
        'cpuUtilizationPercentage': cpuUtilizationPercentage,
    };
  }
}

/// The description of the scale-out policy for the connector.
///
/// @nodoc
class ScaleOutPolicyDescription {
  /// The CPU utilization percentage threshold at which you want connector scale
  /// out to be triggered.
  final int? cpuUtilizationPercentage;

  ScaleOutPolicyDescription({
    this.cpuUtilizationPercentage,
  });

  factory ScaleOutPolicyDescription.fromJson(Map<String, dynamic> json) {
    return ScaleOutPolicyDescription(
      cpuUtilizationPercentage: json['cpuUtilizationPercentage'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final cpuUtilizationPercentage = this.cpuUtilizationPercentage;
    return {
      if (cpuUtilizationPercentage != null)
        'cpuUtilizationPercentage': cpuUtilizationPercentage,
    };
  }
}

/// Summary of a connector operation.
///
/// @nodoc
class ConnectorOperationSummary {
  /// The Amazon Resource Name (ARN) of the connector operation.
  final String? connectorOperationArn;

  /// The state of the connector operation.
  final ConnectorOperationState? connectorOperationState;

  /// The type of connector operation performed.
  final ConnectorOperationType? connectorOperationType;

  /// The time when operation was created.
  final DateTime? creationTime;

  /// The time when operation ended.
  final DateTime? endTime;

  ConnectorOperationSummary({
    this.connectorOperationArn,
    this.connectorOperationState,
    this.connectorOperationType,
    this.creationTime,
    this.endTime,
  });

  factory ConnectorOperationSummary.fromJson(Map<String, dynamic> json) {
    return ConnectorOperationSummary(
      connectorOperationArn: json['connectorOperationArn'] as String?,
      connectorOperationState: (json['connectorOperationState'] as String?)
          ?.let(ConnectorOperationState.fromString),
      connectorOperationType: (json['connectorOperationType'] as String?)
          ?.let(ConnectorOperationType.fromString),
      creationTime: timeStampFromJson(json['creationTime']),
      endTime: timeStampFromJson(json['endTime']),
    );
  }

  Map<String, dynamic> toJson() {
    final connectorOperationArn = this.connectorOperationArn;
    final connectorOperationState = this.connectorOperationState;
    final connectorOperationType = this.connectorOperationType;
    final creationTime = this.creationTime;
    final endTime = this.endTime;
    return {
      if (connectorOperationArn != null)
        'connectorOperationArn': connectorOperationArn,
      if (connectorOperationState != null)
        'connectorOperationState': connectorOperationState.value,
      if (connectorOperationType != null)
        'connectorOperationType': connectorOperationType.value,
      if (creationTime != null) 'creationTime': iso8601ToJson(creationTime),
      if (endTime != null) 'endTime': iso8601ToJson(endTime),
    };
  }
}

/// @nodoc
class ConnectorOperationType {
  static const updateWorkerSetting =
      ConnectorOperationType._('UPDATE_WORKER_SETTING');
  static const updateConnectorConfiguration =
      ConnectorOperationType._('UPDATE_CONNECTOR_CONFIGURATION');
  static const isolateConnector = ConnectorOperationType._('ISOLATE_CONNECTOR');
  static const restoreConnector = ConnectorOperationType._('RESTORE_CONNECTOR');

  final String value;

  const ConnectorOperationType._(this.value);

  static const values = [
    updateWorkerSetting,
    updateConnectorConfiguration,
    isolateConnector,
    restoreConnector
  ];

  static ConnectorOperationType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ConnectorOperationType._(value));

  @override
  bool operator ==(other) =>
      other is ConnectorOperationType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ConnectorOperationState {
  static const pending = ConnectorOperationState._('PENDING');
  static const updateInProgress =
      ConnectorOperationState._('UPDATE_IN_PROGRESS');
  static const updateComplete = ConnectorOperationState._('UPDATE_COMPLETE');
  static const updateFailed = ConnectorOperationState._('UPDATE_FAILED');
  static const rollbackInProgress =
      ConnectorOperationState._('ROLLBACK_IN_PROGRESS');
  static const rollbackFailed = ConnectorOperationState._('ROLLBACK_FAILED');
  static const rollbackComplete =
      ConnectorOperationState._('ROLLBACK_COMPLETE');

  final String value;

  const ConnectorOperationState._(this.value);

  static const values = [
    pending,
    updateInProgress,
    updateComplete,
    updateFailed,
    rollbackInProgress,
    rollbackFailed,
    rollbackComplete
  ];

  static ConnectorOperationState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ConnectorOperationState._(value));

  @override
  bool operator ==(other) =>
      other is ConnectorOperationState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The description of the worker configuration revision.
///
/// @nodoc
class WorkerConfigurationRevisionDescription {
  /// The time that the worker configuration was created.
  final DateTime? creationTime;

  /// The description of the worker configuration revision.
  final String? description;

  /// Base64 encoded contents of the connect-distributed.properties file.
  final String? propertiesFileContent;

  /// The description of a revision of the worker configuration.
  final int? revision;

  WorkerConfigurationRevisionDescription({
    this.creationTime,
    this.description,
    this.propertiesFileContent,
    this.revision,
  });

  factory WorkerConfigurationRevisionDescription.fromJson(
      Map<String, dynamic> json) {
    return WorkerConfigurationRevisionDescription(
      creationTime: timeStampFromJson(json['creationTime']),
      description: json['description'] as String?,
      propertiesFileContent: json['propertiesFileContent'] as String?,
      revision: json['revision'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final creationTime = this.creationTime;
    final description = this.description;
    final propertiesFileContent = this.propertiesFileContent;
    final revision = this.revision;
    return {
      if (creationTime != null) 'creationTime': iso8601ToJson(creationTime),
      if (description != null) 'description': description,
      if (propertiesFileContent != null)
        'propertiesFileContent': propertiesFileContent,
      if (revision != null) 'revision': revision,
    };
  }
}

/// Details about the state of a resource.
///
/// @nodoc
class StateDescription {
  /// A code that describes the state of a resource.
  final String? code;

  /// A message that describes the state of a resource.
  final String? message;

  StateDescription({
    this.code,
    this.message,
  });

  factory StateDescription.fromJson(Map<String, dynamic> json) {
    return StateDescription(
      code: json['code'] as String?,
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final code = this.code;
    final message = this.message;
    return {
      if (code != null) 'code': code,
      if (message != null) 'message': message,
    };
  }
}

/// Details about worker setting of a connector
///
/// @nodoc
class WorkerSetting {
  final CapacityDescription? capacity;

  WorkerSetting({
    this.capacity,
  });

  factory WorkerSetting.fromJson(Map<String, dynamic> json) {
    return WorkerSetting(
      capacity: json['capacity'] != null
          ? CapacityDescription.fromJson(
              json['capacity'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final capacity = this.capacity;
    return {
      if (capacity != null) 'capacity': capacity,
    };
  }
}

/// Details of a step that is involved in a connector's operation.
///
/// @nodoc
class ConnectorOperationStep {
  /// The step state of the operation.
  final ConnectorOperationStepState? stepState;

  /// The step type of the operation.
  final ConnectorOperationStepType? stepType;

  ConnectorOperationStep({
    this.stepState,
    this.stepType,
  });

  factory ConnectorOperationStep.fromJson(Map<String, dynamic> json) {
    return ConnectorOperationStep(
      stepState: (json['stepState'] as String?)
          ?.let(ConnectorOperationStepState.fromString),
      stepType: (json['stepType'] as String?)
          ?.let(ConnectorOperationStepType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final stepState = this.stepState;
    final stepType = this.stepType;
    return {
      if (stepState != null) 'stepState': stepState.value,
      if (stepType != null) 'stepType': stepType.value,
    };
  }
}

/// @nodoc
class ConnectorOperationStepType {
  static const initializeUpdate =
      ConnectorOperationStepType._('INITIALIZE_UPDATE');
  static const finalizeUpdate = ConnectorOperationStepType._('FINALIZE_UPDATE');
  static const updateWorkerSetting =
      ConnectorOperationStepType._('UPDATE_WORKER_SETTING');
  static const updateConnectorConfiguration =
      ConnectorOperationStepType._('UPDATE_CONNECTOR_CONFIGURATION');
  static const validateUpdate = ConnectorOperationStepType._('VALIDATE_UPDATE');

  final String value;

  const ConnectorOperationStepType._(this.value);

  static const values = [
    initializeUpdate,
    finalizeUpdate,
    updateWorkerSetting,
    updateConnectorConfiguration,
    validateUpdate
  ];

  static ConnectorOperationStepType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ConnectorOperationStepType._(value));

  @override
  bool operator ==(other) =>
      other is ConnectorOperationStepType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ConnectorOperationStepState {
  static const pending = ConnectorOperationStepState._('PENDING');
  static const inProgress = ConnectorOperationStepState._('IN_PROGRESS');
  static const completed = ConnectorOperationStepState._('COMPLETED');
  static const failed = ConnectorOperationStepState._('FAILED');
  static const cancelled = ConnectorOperationStepState._('CANCELLED');

  final String value;

  const ConnectorOperationStepState._(this.value);

  static const values = [pending, inProgress, completed, failed, cancelled];

  static ConnectorOperationStepState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ConnectorOperationStepState._(value));

  @override
  bool operator ==(other) =>
      other is ConnectorOperationStepState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information about the location of a custom plugin.
///
/// @nodoc
class CustomPluginLocation {
  /// The S3 bucket Amazon Resource Name (ARN), file key, and object version of
  /// the plugin file stored in Amazon S3.
  final S3Location s3Location;

  CustomPluginLocation({
    required this.s3Location,
  });

  Map<String, dynamic> toJson() {
    final s3Location = this.s3Location;
    return {
      's3Location': s3Location,
    };
  }
}

/// The location of an object in Amazon S3.
///
/// @nodoc
class S3Location {
  /// The Amazon Resource Name (ARN) of an S3 bucket.
  final String bucketArn;

  /// The file key for an object in an S3 bucket.
  final String fileKey;

  /// The version of an object in an S3 bucket.
  final String? objectVersion;

  S3Location({
    required this.bucketArn,
    required this.fileKey,
    this.objectVersion,
  });

  Map<String, dynamic> toJson() {
    final bucketArn = this.bucketArn;
    final fileKey = this.fileKey;
    final objectVersion = this.objectVersion;
    return {
      'bucketArn': bucketArn,
      'fileKey': fileKey,
      if (objectVersion != null) 'objectVersion': objectVersion,
    };
  }
}

/// Information about the capacity of the connector, whether it is auto scaled
/// or provisioned.
///
/// @nodoc
class Capacity {
  /// Information about the auto scaling parameters for the connector.
  final AutoScaling? autoScaling;

  /// Details about a fixed capacity allocated to a connector.
  final ProvisionedCapacity? provisionedCapacity;

  Capacity({
    this.autoScaling,
    this.provisionedCapacity,
  });

  Map<String, dynamic> toJson() {
    final autoScaling = this.autoScaling;
    final provisionedCapacity = this.provisionedCapacity;
    return {
      if (autoScaling != null) 'autoScaling': autoScaling,
      if (provisionedCapacity != null)
        'provisionedCapacity': provisionedCapacity,
    };
  }
}

/// The details of the Apache Kafka cluster to which the connector is connected.
///
/// @nodoc
class KafkaCluster {
  /// The Apache Kafka cluster to which the connector is connected.
  final ApacheKafkaCluster apacheKafkaCluster;

  KafkaCluster({
    required this.apacheKafkaCluster,
  });

  Map<String, dynamic> toJson() {
    final apacheKafkaCluster = this.apacheKafkaCluster;
    return {
      'apacheKafkaCluster': apacheKafkaCluster,
    };
  }
}

/// The client authentication information used in order to authenticate with the
/// Apache Kafka cluster.
///
/// @nodoc
class KafkaClusterClientAuthentication {
  /// The type of client authentication used to connect to the Apache Kafka
  /// cluster. Value NONE means that no client authentication is used.
  final KafkaClusterClientAuthenticationType authenticationType;

  KafkaClusterClientAuthentication({
    required this.authenticationType,
  });

  Map<String, dynamic> toJson() {
    final authenticationType = this.authenticationType;
    return {
      'authenticationType': authenticationType.value,
    };
  }
}

/// Details of encryption in transit to the Apache Kafka cluster.
///
/// @nodoc
class KafkaClusterEncryptionInTransit {
  /// The type of encryption in transit to the Apache Kafka cluster.
  final KafkaClusterEncryptionInTransitType encryptionType;

  KafkaClusterEncryptionInTransit({
    required this.encryptionType,
  });

  Map<String, dynamic> toJson() {
    final encryptionType = this.encryptionType;
    return {
      'encryptionType': encryptionType.value,
    };
  }
}

/// Details about log delivery.
///
/// @nodoc
class LogDelivery {
  /// The workers can send worker logs to different destination types. This
  /// configuration specifies the details of these destinations.
  final WorkerLogDelivery workerLogDelivery;

  LogDelivery({
    required this.workerLogDelivery,
  });

  Map<String, dynamic> toJson() {
    final workerLogDelivery = this.workerLogDelivery;
    return {
      'workerLogDelivery': workerLogDelivery,
    };
  }
}

/// The configuration of the workers, which are the processes that run the
/// connector logic.
///
/// @nodoc
class WorkerConfiguration {
  /// The revision of the worker configuration.
  final int revision;

  /// The Amazon Resource Name (ARN) of the worker configuration.
  final String workerConfigurationArn;

  WorkerConfiguration({
    required this.revision,
    required this.workerConfigurationArn,
  });

  Map<String, dynamic> toJson() {
    final revision = this.revision;
    final workerConfigurationArn = this.workerConfigurationArn;
    return {
      'revision': revision,
      'workerConfigurationArn': workerConfigurationArn,
    };
  }
}

/// A plugin is an Amazon Web Services resource that contains the code that
/// defines your connector logic.
///
/// @nodoc
class Plugin {
  /// Details about a custom plugin.
  final CustomPlugin customPlugin;

  Plugin({
    required this.customPlugin,
  });

  Map<String, dynamic> toJson() {
    final customPlugin = this.customPlugin;
    return {
      'customPlugin': customPlugin,
    };
  }
}

/// A plugin is an Amazon Web Services resource that contains the code that
/// defines a connector's logic.
///
/// @nodoc
class CustomPlugin {
  /// The Amazon Resource Name (ARN) of the custom plugin.
  final String customPluginArn;

  /// The revision of the custom plugin.
  final int revision;

  CustomPlugin({
    required this.customPluginArn,
    required this.revision,
  });

  Map<String, dynamic> toJson() {
    final customPluginArn = this.customPluginArn;
    final revision = this.revision;
    return {
      'customPluginArn': customPluginArn,
      'revision': revision,
    };
  }
}

/// Workers can send worker logs to different destination types. This
/// configuration specifies the details of these destinations.
///
/// @nodoc
class WorkerLogDelivery {
  /// Details about delivering logs to Amazon CloudWatch Logs.
  final CloudWatchLogsLogDelivery? cloudWatchLogs;

  /// Details about delivering logs to Amazon Kinesis Data Firehose.
  final FirehoseLogDelivery? firehose;

  /// Details about delivering logs to Amazon S3.
  final S3LogDelivery? s3;

  WorkerLogDelivery({
    this.cloudWatchLogs,
    this.firehose,
    this.s3,
  });

  Map<String, dynamic> toJson() {
    final cloudWatchLogs = this.cloudWatchLogs;
    final firehose = this.firehose;
    final s3 = this.s3;
    return {
      if (cloudWatchLogs != null) 'cloudWatchLogs': cloudWatchLogs,
      if (firehose != null) 'firehose': firehose,
      if (s3 != null) 's3': s3,
    };
  }
}

/// The settings for delivering connector logs to Amazon CloudWatch Logs.
///
/// @nodoc
class CloudWatchLogsLogDelivery {
  /// Whether log delivery to Amazon CloudWatch Logs is enabled.
  final bool enabled;

  /// The name of the CloudWatch log group that is the destination for log
  /// delivery.
  final String? logGroup;

  CloudWatchLogsLogDelivery({
    required this.enabled,
    this.logGroup,
  });

  Map<String, dynamic> toJson() {
    final enabled = this.enabled;
    final logGroup = this.logGroup;
    return {
      'enabled': enabled,
      if (logGroup != null) 'logGroup': logGroup,
    };
  }
}

/// The settings for delivering logs to Amazon Kinesis Data Firehose.
///
/// @nodoc
class FirehoseLogDelivery {
  /// Specifies whether connector logs get delivered to Amazon Kinesis Data
  /// Firehose.
  final bool enabled;

  /// The name of the Kinesis Data Firehose delivery stream that is the
  /// destination for log delivery.
  final String? deliveryStream;

  FirehoseLogDelivery({
    required this.enabled,
    this.deliveryStream,
  });

  Map<String, dynamic> toJson() {
    final enabled = this.enabled;
    final deliveryStream = this.deliveryStream;
    return {
      'enabled': enabled,
      if (deliveryStream != null) 'deliveryStream': deliveryStream,
    };
  }
}

/// Details about delivering logs to Amazon S3.
///
/// @nodoc
class S3LogDelivery {
  /// Specifies whether connector logs get sent to the specified Amazon S3
  /// destination.
  final bool enabled;

  /// The name of the S3 bucket that is the destination for log delivery.
  final String? bucket;

  /// The S3 prefix that is the destination for log delivery.
  final String? prefix;

  S3LogDelivery({
    required this.enabled,
    this.bucket,
    this.prefix,
  });

  Map<String, dynamic> toJson() {
    final enabled = this.enabled;
    final bucket = this.bucket;
    final prefix = this.prefix;
    return {
      'enabled': enabled,
      if (bucket != null) 'bucket': bucket,
      if (prefix != null) 'prefix': prefix,
    };
  }
}

/// The details of the Apache Kafka cluster to which the connector is connected.
///
/// @nodoc
class ApacheKafkaCluster {
  /// The bootstrap servers of the cluster.
  final String bootstrapServers;

  /// Details of an Amazon VPC which has network connectivity to the Apache Kafka
  /// cluster.
  final Vpc vpc;

  ApacheKafkaCluster({
    required this.bootstrapServers,
    required this.vpc,
  });

  Map<String, dynamic> toJson() {
    final bootstrapServers = this.bootstrapServers;
    final vpc = this.vpc;
    return {
      'bootstrapServers': bootstrapServers,
      'vpc': vpc,
    };
  }
}

/// Information about the VPC in which the connector resides.
///
/// @nodoc
class Vpc {
  /// The subnets for the connector.
  final List<String> subnets;

  /// The security groups for the connector.
  final List<String>? securityGroups;

  Vpc({
    required this.subnets,
    this.securityGroups,
  });

  Map<String, dynamic> toJson() {
    final subnets = this.subnets;
    final securityGroups = this.securityGroups;
    return {
      'subnets': subnets,
      if (securityGroups != null) 'securityGroups': securityGroups,
    };
  }
}

/// Specifies how the connector scales.
///
/// @nodoc
class AutoScaling {
  /// The maximum number of workers allocated to the connector.
  final int maxWorkerCount;

  /// The number of microcontroller units (MCUs) allocated to each connector
  /// worker. The valid values are 1,2,4,8.
  final int mcuCount;

  /// The minimum number of workers allocated to the connector.
  final int minWorkerCount;

  /// The maximum number of tasks allocated to the connector during autoscaling
  /// operations. Must be at least equal to maxWorkerCount.
  final int? maxAutoscalingTaskCount;

  /// The scale-in policy for the connector.
  final ScaleInPolicy? scaleInPolicy;

  /// The scale-out policy for the connector.
  final ScaleOutPolicy? scaleOutPolicy;

  AutoScaling({
    required this.maxWorkerCount,
    required this.mcuCount,
    required this.minWorkerCount,
    this.maxAutoscalingTaskCount,
    this.scaleInPolicy,
    this.scaleOutPolicy,
  });

  Map<String, dynamic> toJson() {
    final maxWorkerCount = this.maxWorkerCount;
    final mcuCount = this.mcuCount;
    final minWorkerCount = this.minWorkerCount;
    final maxAutoscalingTaskCount = this.maxAutoscalingTaskCount;
    final scaleInPolicy = this.scaleInPolicy;
    final scaleOutPolicy = this.scaleOutPolicy;
    return {
      'maxWorkerCount': maxWorkerCount,
      'mcuCount': mcuCount,
      'minWorkerCount': minWorkerCount,
      if (maxAutoscalingTaskCount != null)
        'maxAutoscalingTaskCount': maxAutoscalingTaskCount,
      if (scaleInPolicy != null) 'scaleInPolicy': scaleInPolicy,
      if (scaleOutPolicy != null) 'scaleOutPolicy': scaleOutPolicy,
    };
  }
}

/// Details about a connector's provisioned capacity.
///
/// @nodoc
class ProvisionedCapacity {
  /// The number of microcontroller units (MCUs) allocated to each connector
  /// worker. The valid values are 1,2,4,8.
  final int mcuCount;

  /// The number of workers that are allocated to the connector.
  final int workerCount;

  ProvisionedCapacity({
    required this.mcuCount,
    required this.workerCount,
  });

  Map<String, dynamic> toJson() {
    final mcuCount = this.mcuCount;
    final workerCount = this.workerCount;
    return {
      'mcuCount': mcuCount,
      'workerCount': workerCount,
    };
  }
}

/// The scale-in policy for the connector.
///
/// @nodoc
class ScaleInPolicy {
  /// Specifies the CPU utilization percentage threshold at which you want
  /// connector scale in to be triggered.
  final int cpuUtilizationPercentage;

  ScaleInPolicy({
    required this.cpuUtilizationPercentage,
  });

  Map<String, dynamic> toJson() {
    final cpuUtilizationPercentage = this.cpuUtilizationPercentage;
    return {
      'cpuUtilizationPercentage': cpuUtilizationPercentage,
    };
  }
}

/// The scale-out policy for the connector.
///
/// @nodoc
class ScaleOutPolicy {
  /// The CPU utilization percentage threshold at which you want connector scale
  /// out to be triggered.
  final int cpuUtilizationPercentage;

  ScaleOutPolicy({
    required this.cpuUtilizationPercentage,
  });

  Map<String, dynamic> toJson() {
    final cpuUtilizationPercentage = this.cpuUtilizationPercentage;
    return {
      'cpuUtilizationPercentage': cpuUtilizationPercentage,
    };
  }
}

/// @nodoc
class BadRequestException extends _s.GenericAwsException {
  BadRequestException({String? type, String? message})
      : super(type: type, code: 'BadRequestException', message: message);
}

/// @nodoc
class ConflictException extends _s.GenericAwsException {
  ConflictException({String? type, String? message})
      : super(type: type, code: 'ConflictException', message: message);
}

/// @nodoc
class ForbiddenException extends _s.GenericAwsException {
  ForbiddenException({String? type, String? message})
      : super(type: type, code: 'ForbiddenException', message: message);
}

/// @nodoc
class InternalServerErrorException extends _s.GenericAwsException {
  InternalServerErrorException({String? type, String? message})
      : super(
            type: type, code: 'InternalServerErrorException', message: message);
}

/// @nodoc
class NotFoundException extends _s.GenericAwsException {
  NotFoundException({String? type, String? message})
      : super(type: type, code: 'NotFoundException', message: message);
}

/// @nodoc
class ServiceUnavailableException extends _s.GenericAwsException {
  ServiceUnavailableException({String? type, String? message})
      : super(
            type: type, code: 'ServiceUnavailableException', message: message);
}

/// @nodoc
class TooManyRequestsException extends _s.GenericAwsException {
  TooManyRequestsException({String? type, String? message})
      : super(type: type, code: 'TooManyRequestsException', message: message);
}

/// @nodoc
class UnauthorizedException extends _s.GenericAwsException {
  UnauthorizedException({String? type, String? message})
      : super(type: type, code: 'UnauthorizedException', message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'BadRequestException': (type, message) =>
      BadRequestException(type: type, message: message),
  'ConflictException': (type, message) =>
      ConflictException(type: type, message: message),
  'ForbiddenException': (type, message) =>
      ForbiddenException(type: type, message: message),
  'InternalServerErrorException': (type, message) =>
      InternalServerErrorException(type: type, message: message),
  'NotFoundException': (type, message) =>
      NotFoundException(type: type, message: message),
  'ServiceUnavailableException': (type, message) =>
      ServiceUnavailableException(type: type, message: message),
  'TooManyRequestsException': (type, message) =>
      TooManyRequestsException(type: type, message: message),
  'UnauthorizedException': (type, message) =>
      UnauthorizedException(type: type, message: message),
};
