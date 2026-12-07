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

import 'v2020_07_29.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// <ul>
/// <li>
/// <a
/// href="https://docs.aws.amazon.com/connect/latest/APIReference/API_Operations_Amazon_AppIntegrations_Service.html">Amazon
/// AppIntegrations actions</a>
/// </li>
/// <li>
/// <a
/// href="https://docs.aws.amazon.com/connect/latest/APIReference/API_Types_Amazon_AppIntegrations_Service.html">Amazon
/// AppIntegrations data types</a>
/// </li>
/// </ul>
/// The Amazon AppIntegrations service enables you to configure and reuse
/// connections to external applications.
///
/// For information about how you can use external applications with Connect
/// Customer, see the following topics in the <i>Connect Customer Administrator
/// Guide</i>:
///
/// <ul>
/// <li>
/// <a
/// href="https://docs.aws.amazon.com/connect/latest/adminguide/3p-apps.html">Third-party
/// applications (3p apps) in the agent workspace</a>
/// </li>
/// <li>
/// <a
/// href="https://docs.aws.amazon.com/connect/latest/adminguide/amazon-q-connect.html">Use
/// Amazon Q in Connect for generative AI–powered agent assistance in
/// real-time</a>
/// </li>
/// </ul>
class AppIntegrations {
  final _s.RestJsonProtocol _protocol;
  factory AppIntegrations({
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
      endpointPrefix: 'app-integrations',
    );
    return AppIntegrations._(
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
  AppIntegrations._({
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

  /// Creates and persists an Application resource.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [DuplicateResourceException].
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [applicationSourceConfig] :
  /// The configuration for where the application should be loaded from.
  ///
  /// Parameter [name] :
  /// The name of the application.
  ///
  /// Parameter [namespace] :
  /// The namespace of the application.
  ///
  /// Parameter [applicationConfig] :
  /// The configuration settings for the application.
  ///
  /// Parameter [applicationType] :
  /// The type of application.
  ///
  /// Parameter [clientToken] :
  /// A unique, case-sensitive identifier that you provide to ensure the
  /// idempotency of the request. If not provided, the Amazon Web Services SDK
  /// populates this field. For more information about idempotency, see <a
  /// href="https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/">Making
  /// retries safe with idempotent APIs</a>.
  ///
  /// Parameter [description] :
  /// The description of the application.
  ///
  /// Parameter [iframeConfig] :
  /// The iframe configuration for the application.
  ///
  /// Parameter [initializationTimeout] :
  /// The maximum time in milliseconds allowed to establish a connection with
  /// the workspace.
  ///
  /// Parameter [isService] :
  /// Indicates whether the application is a service.
  ///
  /// Parameter [permissions] :
  /// The configuration of events or requests that the application has access
  /// to.
  ///
  /// Parameter [publications] :
  /// The events that the application publishes.
  ///
  /// Parameter [subscriptions] :
  /// The events that the application subscribes.
  ///
  /// Parameter [tags] :
  /// The tags used to organize, track, or control access for this resource. For
  /// example, { "tags": {"key1":"value1", "key2":"value2"} }.
  Future<CreateApplicationResponse> createApplication({
    required ApplicationSourceConfig applicationSourceConfig,
    required String name,
    required String namespace,
    ApplicationConfig? applicationConfig,
    ApplicationType? applicationType,
    String? clientToken,
    String? description,
    IframeConfig? iframeConfig,
    int? initializationTimeout,
    bool? isService,
    List<String>? permissions,
    List<Publication>? publications,
    List<Subscription>? subscriptions,
    Map<String, String>? tags,
  }) async {
    _s.validateNumRange(
      'initializationTimeout',
      initializationTimeout,
      1,
      600000,
    );
    final $payload = <String, dynamic>{
      'ApplicationSourceConfig': applicationSourceConfig,
      'Name': name,
      'Namespace': namespace,
      if (applicationConfig != null) 'ApplicationConfig': applicationConfig,
      if (applicationType != null) 'ApplicationType': applicationType.value,
      'ClientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (description != null) 'Description': description,
      if (iframeConfig != null) 'IframeConfig': iframeConfig,
      if (initializationTimeout != null)
        'InitializationTimeout': initializationTimeout,
      if (isService != null) 'IsService': isService,
      if (permissions != null) 'Permissions': permissions,
      if (publications != null) 'Publications': publications,
      if (subscriptions != null) 'Subscriptions': subscriptions,
      if (tags != null) 'Tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/applications',
      exceptionFnMap: _exceptionFns,
    );
    return CreateApplicationResponse.fromJson(response);
  }

  /// Creates and persists a DataIntegration resource.
  /// <note>
  /// You cannot create a DataIntegration association for a DataIntegration that
  /// has been previously associated. Use a different DataIntegration, or
  /// recreate the DataIntegration using the <code>CreateDataIntegration</code>
  /// API.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [DuplicateResourceException].
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceQuotaExceededException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [kmsKey] :
  /// The KMS key ARN for the DataIntegration.
  ///
  /// Parameter [name] :
  /// The name of the DataIntegration.
  ///
  /// Parameter [clientToken] :
  /// A unique, case-sensitive identifier that you provide to ensure the
  /// idempotency of the request. If not provided, the Amazon Web Services SDK
  /// populates this field. For more information about idempotency, see <a
  /// href="https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/">Making
  /// retries safe with idempotent APIs</a>.
  ///
  /// Parameter [description] :
  /// A description of the DataIntegration.
  ///
  /// Parameter [fileConfiguration] :
  /// The configuration for what files should be pulled from the source.
  ///
  /// Parameter [objectConfiguration] :
  /// The configuration for what data should be pulled from the source.
  ///
  /// Parameter [scheduleConfig] :
  /// The name of the data and how often it should be pulled from the source.
  ///
  /// Parameter [sourceURI] :
  /// The URI of the data source.
  ///
  /// Parameter [tags] :
  /// The tags used to organize, track, or control access for this resource. For
  /// example, { "tags": {"key1":"value1", "key2":"value2"} }.
  Future<CreateDataIntegrationResponse> createDataIntegration({
    required String kmsKey,
    required String name,
    String? clientToken,
    String? description,
    FileConfiguration? fileConfiguration,
    Map<String, Map<String, List<String>>>? objectConfiguration,
    ScheduleConfiguration? scheduleConfig,
    String? sourceURI,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'KmsKey': kmsKey,
      'Name': name,
      'ClientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (description != null) 'Description': description,
      if (fileConfiguration != null) 'FileConfiguration': fileConfiguration,
      if (objectConfiguration != null)
        'ObjectConfiguration': objectConfiguration,
      if (scheduleConfig != null) 'ScheduleConfig': scheduleConfig,
      if (sourceURI != null) 'SourceURI': sourceURI,
      if (tags != null) 'Tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/dataIntegrations',
      exceptionFnMap: _exceptionFns,
    );
    return CreateDataIntegrationResponse.fromJson(response);
  }

  /// Creates and persists a DataIntegrationAssociation resource.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ResourceQuotaExceededException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [dataIntegrationIdentifier] :
  /// A unique identifier for the DataIntegration.
  ///
  /// Parameter [clientAssociationMetadata] :
  /// The mapping of metadata to be extracted from the data.
  ///
  /// Parameter [clientId] :
  /// The identifier for the client that is associated with the DataIntegration
  /// association.
  ///
  /// Parameter [clientToken] :
  /// A unique, case-sensitive identifier that you provide to ensure the
  /// idempotency of the request. If not provided, the Amazon Web Services SDK
  /// populates this field. For more information about idempotency, see <a
  /// href="https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/">Making
  /// retries safe with idempotent APIs</a>.
  ///
  /// Parameter [destinationURI] :
  /// The URI of the data destination.
  ///
  /// Parameter [executionConfiguration] :
  /// The configuration for how the files should be pulled from the source.
  Future<CreateDataIntegrationAssociationResponse>
      createDataIntegrationAssociation({
    required String dataIntegrationIdentifier,
    Map<String, String>? clientAssociationMetadata,
    String? clientId,
    String? clientToken,
    String? destinationURI,
    ExecutionConfiguration? executionConfiguration,
    Map<String, Map<String, List<String>>>? objectConfiguration,
  }) async {
    final $payload = <String, dynamic>{
      if (clientAssociationMetadata != null)
        'ClientAssociationMetadata': clientAssociationMetadata,
      if (clientId != null) 'ClientId': clientId,
      'ClientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (destinationURI != null) 'DestinationURI': destinationURI,
      if (executionConfiguration != null)
        'ExecutionConfiguration': executionConfiguration,
      if (objectConfiguration != null)
        'ObjectConfiguration': objectConfiguration,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/dataIntegrations/${Uri.encodeComponent(dataIntegrationIdentifier)}/associations',
      exceptionFnMap: _exceptionFns,
    );
    return CreateDataIntegrationAssociationResponse.fromJson(response);
  }

  /// Creates an EventIntegration, given a specified name, description, and a
  /// reference to an Amazon EventBridge bus in your account and a partner event
  /// source that pushes events to that bus. No objects are created in the your
  /// account, only metadata that is persisted on the EventIntegration control
  /// plane.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [DuplicateResourceException].
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceQuotaExceededException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [eventBridgeBus] :
  /// The EventBridge bus.
  ///
  /// Parameter [eventFilter] :
  /// The event filter.
  ///
  /// Parameter [name] :
  /// The name of the event integration.
  ///
  /// Parameter [clientToken] :
  /// A unique, case-sensitive identifier that you provide to ensure the
  /// idempotency of the request. If not provided, the Amazon Web Services SDK
  /// populates this field. For more information about idempotency, see <a
  /// href="https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/">Making
  /// retries safe with idempotent APIs</a>.
  ///
  /// Parameter [description] :
  /// The description of the event integration.
  ///
  /// Parameter [tags] :
  /// The tags used to organize, track, or control access for this resource. For
  /// example, { "tags": {"key1":"value1", "key2":"value2"} }.
  Future<CreateEventIntegrationResponse> createEventIntegration({
    required String eventBridgeBus,
    required EventFilter eventFilter,
    required String name,
    String? clientToken,
    String? description,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'EventBridgeBus': eventBridgeBus,
      'EventFilter': eventFilter,
      'Name': name,
      'ClientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (description != null) 'Description': description,
      if (tags != null) 'Tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/eventIntegrations',
      exceptionFnMap: _exceptionFns,
    );
    return CreateEventIntegrationResponse.fromJson(response);
  }

  /// Deletes the Application. Only Applications that don't have any Application
  /// Associations can be deleted.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [arn] :
  /// The Amazon Resource Name (ARN) of the Application.
  Future<void> deleteApplication({
    required String arn,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/applications/${Uri.encodeComponent(arn)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes the DataIntegration. Only DataIntegrations that don't have any
  /// DataIntegrationAssociations can be deleted. Deleting a DataIntegration
  /// also deletes the underlying Amazon AppFlow flow and service linked role.
  /// <note>
  /// You cannot create a DataIntegration association for a DataIntegration that
  /// has been previously associated. Use a different DataIntegration, or
  /// recreate the DataIntegration using the <a
  /// href="https://docs.aws.amazon.com/appintegrations/latest/APIReference/API_CreateDataIntegration.html">CreateDataIntegration</a>
  /// API.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [dataIntegrationIdentifier] :
  /// A unique identifier for the DataIntegration.
  Future<void> deleteDataIntegration({
    required String dataIntegrationIdentifier,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/dataIntegrations/${Uri.encodeComponent(dataIntegrationIdentifier)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes the specified existing event integration. If the event integration
  /// is associated with clients, the request is rejected.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [name] :
  /// The name of the event integration.
  Future<void> deleteEventIntegration({
    required String name,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/eventIntegrations/${Uri.encodeComponent(name)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Get an Application resource.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [arn] :
  /// The Amazon Resource Name (ARN) of the Application.
  Future<GetApplicationResponse> getApplication({
    required String arn,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/applications/${Uri.encodeComponent(arn)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetApplicationResponse.fromJson(response);
  }

  /// Returns information about the DataIntegration.
  /// <note>
  /// You cannot create a DataIntegration association for a DataIntegration that
  /// has been previously associated. Use a different DataIntegration, or
  /// recreate the DataIntegration using the <a
  /// href="https://docs.aws.amazon.com/appintegrations/latest/APIReference/API_CreateDataIntegration.html">CreateDataIntegration</a>
  /// API.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [identifier] :
  /// A unique identifier.
  Future<GetDataIntegrationResponse> getDataIntegration({
    required String identifier,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/dataIntegrations/${Uri.encodeComponent(identifier)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetDataIntegrationResponse.fromJson(response);
  }

  /// Returns information about the event integration.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [name] :
  /// The name of the event integration.
  Future<GetEventIntegrationResponse> getEventIntegration({
    required String name,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/eventIntegrations/${Uri.encodeComponent(name)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetEventIntegrationResponse.fromJson(response);
  }

  /// Returns a paginated list of application associations for an application.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [applicationId] :
  /// A unique identifier for the Application.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return per page.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of results. Use the value returned in the
  /// previous response in the next request to retrieve the next set of results.
  Future<ListApplicationAssociationsResponse> listApplicationAssociations({
    required String applicationId,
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
      requestUri:
          '/applications/${Uri.encodeComponent(applicationId)}/associations',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListApplicationAssociationsResponse.fromJson(response);
  }

  /// Lists applications in the account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [applicationType] :
  /// The type of application.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return per page.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of results. Use the value returned in the
  /// previous response in the next request to retrieve the next set of results.
  Future<ListApplicationsResponse> listApplications({
    ApplicationType? applicationType,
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
      if (applicationType != null) 'applicationType': [applicationType.value],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/applications',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListApplicationsResponse.fromJson(response);
  }

  /// Returns a paginated list of DataIntegration associations in the account.
  /// <note>
  /// You cannot create a DataIntegration association for a DataIntegration that
  /// has been previously associated. Use a different DataIntegration, or
  /// recreate the DataIntegration using the <a
  /// href="https://docs.aws.amazon.com/appintegrations/latest/APIReference/API_CreateDataIntegration.html">CreateDataIntegration</a>
  /// API.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [dataIntegrationIdentifier] :
  /// A unique identifier for the DataIntegration.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return per page.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of results. Use the value returned in the
  /// previous response in the next request to retrieve the next set of results.
  Future<ListDataIntegrationAssociationsResponse>
      listDataIntegrationAssociations({
    required String dataIntegrationIdentifier,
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
      requestUri:
          '/dataIntegrations/${Uri.encodeComponent(dataIntegrationIdentifier)}/associations',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListDataIntegrationAssociationsResponse.fromJson(response);
  }

  /// Returns a paginated list of DataIntegrations in the account.
  /// <note>
  /// You cannot create a DataIntegration association for a DataIntegration that
  /// has been previously associated. Use a different DataIntegration, or
  /// recreate the DataIntegration using the <a
  /// href="https://docs.aws.amazon.com/appintegrations/latest/APIReference/API_CreateDataIntegration.html">CreateDataIntegration</a>
  /// API.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return per page.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of results. Use the value returned in the
  /// previous response in the next request to retrieve the next set of results.
  Future<ListDataIntegrationsResponse> listDataIntegrations({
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
      requestUri: '/dataIntegrations',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListDataIntegrationsResponse.fromJson(response);
  }

  /// Returns a paginated list of event integration associations in the account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [eventIntegrationName] :
  /// The name of the event integration.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return per page.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of results. Use the value returned in the
  /// previous response in the next request to retrieve the next set of results.
  Future<ListEventIntegrationAssociationsResponse>
      listEventIntegrationAssociations({
    required String eventIntegrationName,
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
      requestUri:
          '/eventIntegrations/${Uri.encodeComponent(eventIntegrationName)}/associations',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListEventIntegrationAssociationsResponse.fromJson(response);
  }

  /// Returns a paginated list of event integrations in the account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return per page.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of results. Use the value returned in the
  /// previous response in the next request to retrieve the next set of results.
  Future<ListEventIntegrationsResponse> listEventIntegrations({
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
      requestUri: '/eventIntegrations',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListEventIntegrationsResponse.fromJson(response);
  }

  /// Lists the tags for the specified resource.
  ///
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) of the resource.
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

  /// Adds the specified tags to the specified resource.
  ///
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) of the resource.
  ///
  /// Parameter [tags] :
  /// The tags used to organize, track, or control access for this resource. For
  /// example, { "tags": {"key1":"value1", "key2":"value2"} }.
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

  /// Removes the specified tags from the specified resource.
  ///
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) of the resource.
  ///
  /// Parameter [tagKeys] :
  /// The tag keys.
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

  /// Updates and persists an Application resource.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [arn] :
  /// The Amazon Resource Name (ARN) of the Application.
  ///
  /// Parameter [applicationConfig] :
  /// The configuration settings for the application.
  ///
  /// Parameter [applicationSourceConfig] :
  /// The configuration for where the application should be loaded from.
  ///
  /// Parameter [applicationType] :
  /// The type of application.
  ///
  /// Parameter [description] :
  /// The description of the application.
  ///
  /// Parameter [iframeConfig] :
  /// The iframe configuration for the application.
  ///
  /// Parameter [initializationTimeout] :
  /// The maximum time in milliseconds allowed to establish a connection with
  /// the workspace.
  ///
  /// Parameter [isService] :
  /// Indicates whether the application is a service.
  ///
  /// Parameter [name] :
  /// The name of the application.
  ///
  /// Parameter [permissions] :
  /// The configuration of events or requests that the application has access
  /// to.
  ///
  /// Parameter [publications] :
  /// The events that the application publishes.
  ///
  /// Parameter [subscriptions] :
  /// The events that the application subscribes.
  Future<void> updateApplication({
    required String arn,
    ApplicationConfig? applicationConfig,
    ApplicationSourceConfig? applicationSourceConfig,
    ApplicationType? applicationType,
    String? description,
    IframeConfig? iframeConfig,
    int? initializationTimeout,
    bool? isService,
    String? name,
    List<String>? permissions,
    List<Publication>? publications,
    List<Subscription>? subscriptions,
  }) async {
    _s.validateNumRange(
      'initializationTimeout',
      initializationTimeout,
      1,
      600000,
    );
    final $payload = <String, dynamic>{
      if (applicationConfig != null) 'ApplicationConfig': applicationConfig,
      if (applicationSourceConfig != null)
        'ApplicationSourceConfig': applicationSourceConfig,
      if (applicationType != null) 'ApplicationType': applicationType.value,
      if (description != null) 'Description': description,
      if (iframeConfig != null) 'IframeConfig': iframeConfig,
      if (initializationTimeout != null)
        'InitializationTimeout': initializationTimeout,
      if (isService != null) 'IsService': isService,
      if (name != null) 'Name': name,
      if (permissions != null) 'Permissions': permissions,
      if (publications != null) 'Publications': publications,
      if (subscriptions != null) 'Subscriptions': subscriptions,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PATCH',
      requestUri: '/applications/${Uri.encodeComponent(arn)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Updates the description of a DataIntegration.
  /// <note>
  /// You cannot create a DataIntegration association for a DataIntegration that
  /// has been previously associated. Use a different DataIntegration, or
  /// recreate the DataIntegration using the <a
  /// href="https://docs.aws.amazon.com/appintegrations/latest/APIReference/API_CreateDataIntegration.html">CreateDataIntegration</a>
  /// API.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [identifier] :
  /// A unique identifier for the DataIntegration.
  ///
  /// Parameter [description] :
  /// A description of the DataIntegration.
  ///
  /// Parameter [name] :
  /// The name of the DataIntegration.
  Future<void> updateDataIntegration({
    required String identifier,
    String? description,
    String? name,
  }) async {
    final $payload = <String, dynamic>{
      if (description != null) 'Description': description,
      if (name != null) 'Name': name,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PATCH',
      requestUri: '/dataIntegrations/${Uri.encodeComponent(identifier)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Updates and persists a DataIntegrationAssociation resource.
  /// <note>
  /// Updating a DataIntegrationAssociation with ExecutionConfiguration will
  /// rerun the on-demand job.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [dataIntegrationAssociationIdentifier] :
  /// A unique identifier. of the DataIntegrationAssociation resource
  ///
  /// Parameter [dataIntegrationIdentifier] :
  /// A unique identifier for the DataIntegration.
  ///
  /// Parameter [executionConfiguration] :
  /// The configuration for how the files should be pulled from the source.
  Future<void> updateDataIntegrationAssociation({
    required String dataIntegrationAssociationIdentifier,
    required String dataIntegrationIdentifier,
    required ExecutionConfiguration executionConfiguration,
  }) async {
    final $payload = <String, dynamic>{
      'ExecutionConfiguration': executionConfiguration,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PATCH',
      requestUri:
          '/dataIntegrations/${Uri.encodeComponent(dataIntegrationIdentifier)}/associations/${Uri.encodeComponent(dataIntegrationAssociationIdentifier)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Updates the description of an event integration.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServiceError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [name] :
  /// The name of the event integration.
  ///
  /// Parameter [description] :
  /// The description of the event integration.
  Future<void> updateEventIntegration({
    required String name,
    String? description,
  }) async {
    final $payload = <String, dynamic>{
      if (description != null) 'Description': description,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PATCH',
      requestUri: '/eventIntegrations/${Uri.encodeComponent(name)}',
      exceptionFnMap: _exceptionFns,
    );
  }
}

/// @nodoc
class CreateApplicationResponse {
  /// The Amazon Resource Name (ARN) of the Application.
  final String? arn;

  /// A unique identifier for the Application.
  final String? id;

  CreateApplicationResponse({
    this.arn,
    this.id,
  });

  factory CreateApplicationResponse.fromJson(Map<String, dynamic> json) {
    return CreateApplicationResponse(
      arn: json['Arn'] as String?,
      id: json['Id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final id = this.id;
    return {
      if (arn != null) 'Arn': arn,
      if (id != null) 'Id': id,
    };
  }
}

/// @nodoc
class CreateDataIntegrationResponse {
  /// The Amazon Resource Name (ARN)
  final String? arn;

  /// A unique, case-sensitive identifier that you provide to ensure the
  /// idempotency of the request. If not provided, the Amazon Web Services SDK
  /// populates this field. For more information about idempotency, see <a
  /// href="https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/">Making
  /// retries safe with idempotent APIs</a>.
  final String? clientToken;

  /// A description of the DataIntegration.
  final String? description;

  /// The configuration for what files should be pulled from the source.
  final FileConfiguration? fileConfiguration;

  /// A unique identifier.
  final String? id;

  /// The KMS key ARN for the DataIntegration.
  final String? kmsKey;

  /// The name of the DataIntegration.
  final String? name;

  /// The configuration for what data should be pulled from the source.
  final Map<String, Map<String, List<String>>>? objectConfiguration;

  /// The name of the data and how often it should be pulled from the source.
  final ScheduleConfiguration? scheduleConfiguration;

  /// The URI of the data source.
  final String? sourceURI;

  /// The tags used to organize, track, or control access for this resource. For
  /// example, { "tags": {"key1":"value1", "key2":"value2"} }.
  final Map<String, String>? tags;

  CreateDataIntegrationResponse({
    this.arn,
    this.clientToken,
    this.description,
    this.fileConfiguration,
    this.id,
    this.kmsKey,
    this.name,
    this.objectConfiguration,
    this.scheduleConfiguration,
    this.sourceURI,
    this.tags,
  });

  factory CreateDataIntegrationResponse.fromJson(Map<String, dynamic> json) {
    return CreateDataIntegrationResponse(
      arn: json['Arn'] as String?,
      clientToken: json['ClientToken'] as String?,
      description: json['Description'] as String?,
      fileConfiguration: json['FileConfiguration'] != null
          ? FileConfiguration.fromJson(
              json['FileConfiguration'] as Map<String, dynamic>)
          : null,
      id: json['Id'] as String?,
      kmsKey: json['KmsKey'] as String?,
      name: json['Name'] as String?,
      objectConfiguration: (json['ObjectConfiguration']
              as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(
              k,
              (e as Map<String, dynamic>).map((k, e) => MapEntry(
                  k, (e as List).nonNulls.map((e) => e as String).toList())))),
      scheduleConfiguration: json['ScheduleConfiguration'] != null
          ? ScheduleConfiguration.fromJson(
              json['ScheduleConfiguration'] as Map<String, dynamic>)
          : null,
      sourceURI: json['SourceURI'] as String?,
      tags: (json['Tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final clientToken = this.clientToken;
    final description = this.description;
    final fileConfiguration = this.fileConfiguration;
    final id = this.id;
    final kmsKey = this.kmsKey;
    final name = this.name;
    final objectConfiguration = this.objectConfiguration;
    final scheduleConfiguration = this.scheduleConfiguration;
    final sourceURI = this.sourceURI;
    final tags = this.tags;
    return {
      if (arn != null) 'Arn': arn,
      if (clientToken != null) 'ClientToken': clientToken,
      if (description != null) 'Description': description,
      if (fileConfiguration != null) 'FileConfiguration': fileConfiguration,
      if (id != null) 'Id': id,
      if (kmsKey != null) 'KmsKey': kmsKey,
      if (name != null) 'Name': name,
      if (objectConfiguration != null)
        'ObjectConfiguration': objectConfiguration,
      if (scheduleConfiguration != null)
        'ScheduleConfiguration': scheduleConfiguration,
      if (sourceURI != null) 'SourceURI': sourceURI,
      if (tags != null) 'Tags': tags,
    };
  }
}

/// @nodoc
class CreateDataIntegrationAssociationResponse {
  /// The Amazon Resource Name (ARN) for the DataIntegration.
  final String? dataIntegrationArn;

  /// A unique identifier. for the DataIntegrationAssociation.
  final String? dataIntegrationAssociationId;

  CreateDataIntegrationAssociationResponse({
    this.dataIntegrationArn,
    this.dataIntegrationAssociationId,
  });

  factory CreateDataIntegrationAssociationResponse.fromJson(
      Map<String, dynamic> json) {
    return CreateDataIntegrationAssociationResponse(
      dataIntegrationArn: json['DataIntegrationArn'] as String?,
      dataIntegrationAssociationId:
          json['DataIntegrationAssociationId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dataIntegrationArn = this.dataIntegrationArn;
    final dataIntegrationAssociationId = this.dataIntegrationAssociationId;
    return {
      if (dataIntegrationArn != null) 'DataIntegrationArn': dataIntegrationArn,
      if (dataIntegrationAssociationId != null)
        'DataIntegrationAssociationId': dataIntegrationAssociationId,
    };
  }
}

/// @nodoc
class CreateEventIntegrationResponse {
  /// The Amazon Resource Name (ARN) of the event integration.
  final String? eventIntegrationArn;

  CreateEventIntegrationResponse({
    this.eventIntegrationArn,
  });

  factory CreateEventIntegrationResponse.fromJson(Map<String, dynamic> json) {
    return CreateEventIntegrationResponse(
      eventIntegrationArn: json['EventIntegrationArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final eventIntegrationArn = this.eventIntegrationArn;
    return {
      if (eventIntegrationArn != null)
        'EventIntegrationArn': eventIntegrationArn,
    };
  }
}

/// @nodoc
class DeleteApplicationResponse {
  DeleteApplicationResponse();

  factory DeleteApplicationResponse.fromJson(Map<String, dynamic> _) {
    return DeleteApplicationResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteDataIntegrationResponse {
  DeleteDataIntegrationResponse();

  factory DeleteDataIntegrationResponse.fromJson(Map<String, dynamic> _) {
    return DeleteDataIntegrationResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteEventIntegrationResponse {
  DeleteEventIntegrationResponse();

  factory DeleteEventIntegrationResponse.fromJson(Map<String, dynamic> _) {
    return DeleteEventIntegrationResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class GetApplicationResponse {
  /// The configuration settings for the application.
  final ApplicationConfig? applicationConfig;

  /// The configuration for where the application should be loaded from.
  final ApplicationSourceConfig? applicationSourceConfig;

  /// The type of application.
  final ApplicationType? applicationType;

  /// The Amazon Resource Name (ARN) of the Application.
  final String? arn;

  /// The created time of the Application.
  final DateTime? createdTime;

  /// The description of the application.
  final String? description;

  /// A unique identifier for the Application.
  final String? id;

  /// The iframe configuration for the application.
  final IframeConfig? iframeConfig;

  /// The maximum time in milliseconds allowed to establish a connection with the
  /// workspace.
  final int? initializationTimeout;

  /// Indicates whether the application is a service.
  final bool? isService;

  /// The last modified time of the Application.
  final DateTime? lastModifiedTime;

  /// The name of the application.
  final String? name;

  /// The namespace of the application.
  final String? namespace;

  /// The configuration of events or requests that the application has access to.
  final List<String>? permissions;

  /// The events that the application publishes.
  final List<Publication>? publications;

  /// The events that the application subscribes.
  final List<Subscription>? subscriptions;

  /// The tags used to organize, track, or control access for this resource. For
  /// example, { "tags": {"key1":"value1", "key2":"value2"} }.
  final Map<String, String>? tags;

  GetApplicationResponse({
    this.applicationConfig,
    this.applicationSourceConfig,
    this.applicationType,
    this.arn,
    this.createdTime,
    this.description,
    this.id,
    this.iframeConfig,
    this.initializationTimeout,
    this.isService,
    this.lastModifiedTime,
    this.name,
    this.namespace,
    this.permissions,
    this.publications,
    this.subscriptions,
    this.tags,
  });

  factory GetApplicationResponse.fromJson(Map<String, dynamic> json) {
    return GetApplicationResponse(
      applicationConfig: json['ApplicationConfig'] != null
          ? ApplicationConfig.fromJson(
              json['ApplicationConfig'] as Map<String, dynamic>)
          : null,
      applicationSourceConfig: json['ApplicationSourceConfig'] != null
          ? ApplicationSourceConfig.fromJson(
              json['ApplicationSourceConfig'] as Map<String, dynamic>)
          : null,
      applicationType:
          (json['ApplicationType'] as String?)?.let(ApplicationType.fromString),
      arn: json['Arn'] as String?,
      createdTime: timeStampFromJson(json['CreatedTime']),
      description: json['Description'] as String?,
      id: json['Id'] as String?,
      iframeConfig: json['IframeConfig'] != null
          ? IframeConfig.fromJson(json['IframeConfig'] as Map<String, dynamic>)
          : null,
      initializationTimeout: json['InitializationTimeout'] as int?,
      isService: json['IsService'] as bool?,
      lastModifiedTime: timeStampFromJson(json['LastModifiedTime']),
      name: json['Name'] as String?,
      namespace: json['Namespace'] as String?,
      permissions: (json['Permissions'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      publications: (json['Publications'] as List?)
          ?.nonNulls
          .map((e) => Publication.fromJson(e as Map<String, dynamic>))
          .toList(),
      subscriptions: (json['Subscriptions'] as List?)
          ?.nonNulls
          .map((e) => Subscription.fromJson(e as Map<String, dynamic>))
          .toList(),
      tags: (json['Tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final applicationConfig = this.applicationConfig;
    final applicationSourceConfig = this.applicationSourceConfig;
    final applicationType = this.applicationType;
    final arn = this.arn;
    final createdTime = this.createdTime;
    final description = this.description;
    final id = this.id;
    final iframeConfig = this.iframeConfig;
    final initializationTimeout = this.initializationTimeout;
    final isService = this.isService;
    final lastModifiedTime = this.lastModifiedTime;
    final name = this.name;
    final namespace = this.namespace;
    final permissions = this.permissions;
    final publications = this.publications;
    final subscriptions = this.subscriptions;
    final tags = this.tags;
    return {
      if (applicationConfig != null) 'ApplicationConfig': applicationConfig,
      if (applicationSourceConfig != null)
        'ApplicationSourceConfig': applicationSourceConfig,
      if (applicationType != null) 'ApplicationType': applicationType.value,
      if (arn != null) 'Arn': arn,
      if (createdTime != null) 'CreatedTime': unixTimestampToJson(createdTime),
      if (description != null) 'Description': description,
      if (id != null) 'Id': id,
      if (iframeConfig != null) 'IframeConfig': iframeConfig,
      if (initializationTimeout != null)
        'InitializationTimeout': initializationTimeout,
      if (isService != null) 'IsService': isService,
      if (lastModifiedTime != null)
        'LastModifiedTime': unixTimestampToJson(lastModifiedTime),
      if (name != null) 'Name': name,
      if (namespace != null) 'Namespace': namespace,
      if (permissions != null) 'Permissions': permissions,
      if (publications != null) 'Publications': publications,
      if (subscriptions != null) 'Subscriptions': subscriptions,
      if (tags != null) 'Tags': tags,
    };
  }
}

/// @nodoc
class GetDataIntegrationResponse {
  /// The Amazon Resource Name (ARN) for the DataIntegration.
  final String? arn;

  /// The KMS key ARN for the DataIntegration.
  final String? description;

  /// The configuration for what files should be pulled from the source.
  final FileConfiguration? fileConfiguration;

  /// A unique identifier.
  final String? id;

  /// The KMS key ARN for the DataIntegration.
  final String? kmsKey;

  /// The name of the DataIntegration.
  final String? name;

  /// The configuration for what data should be pulled from the source.
  final Map<String, Map<String, List<String>>>? objectConfiguration;

  /// The name of the data and how often it should be pulled from the source.
  final ScheduleConfiguration? scheduleConfiguration;

  /// The URI of the data source.
  final String? sourceURI;

  /// The tags used to organize, track, or control access for this resource. For
  /// example, { "tags": {"key1":"value1", "key2":"value2"} }.
  final Map<String, String>? tags;

  GetDataIntegrationResponse({
    this.arn,
    this.description,
    this.fileConfiguration,
    this.id,
    this.kmsKey,
    this.name,
    this.objectConfiguration,
    this.scheduleConfiguration,
    this.sourceURI,
    this.tags,
  });

  factory GetDataIntegrationResponse.fromJson(Map<String, dynamic> json) {
    return GetDataIntegrationResponse(
      arn: json['Arn'] as String?,
      description: json['Description'] as String?,
      fileConfiguration: json['FileConfiguration'] != null
          ? FileConfiguration.fromJson(
              json['FileConfiguration'] as Map<String, dynamic>)
          : null,
      id: json['Id'] as String?,
      kmsKey: json['KmsKey'] as String?,
      name: json['Name'] as String?,
      objectConfiguration: (json['ObjectConfiguration']
              as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(
              k,
              (e as Map<String, dynamic>).map((k, e) => MapEntry(
                  k, (e as List).nonNulls.map((e) => e as String).toList())))),
      scheduleConfiguration: json['ScheduleConfiguration'] != null
          ? ScheduleConfiguration.fromJson(
              json['ScheduleConfiguration'] as Map<String, dynamic>)
          : null,
      sourceURI: json['SourceURI'] as String?,
      tags: (json['Tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final description = this.description;
    final fileConfiguration = this.fileConfiguration;
    final id = this.id;
    final kmsKey = this.kmsKey;
    final name = this.name;
    final objectConfiguration = this.objectConfiguration;
    final scheduleConfiguration = this.scheduleConfiguration;
    final sourceURI = this.sourceURI;
    final tags = this.tags;
    return {
      if (arn != null) 'Arn': arn,
      if (description != null) 'Description': description,
      if (fileConfiguration != null) 'FileConfiguration': fileConfiguration,
      if (id != null) 'Id': id,
      if (kmsKey != null) 'KmsKey': kmsKey,
      if (name != null) 'Name': name,
      if (objectConfiguration != null)
        'ObjectConfiguration': objectConfiguration,
      if (scheduleConfiguration != null)
        'ScheduleConfiguration': scheduleConfiguration,
      if (sourceURI != null) 'SourceURI': sourceURI,
      if (tags != null) 'Tags': tags,
    };
  }
}

/// @nodoc
class GetEventIntegrationResponse {
  /// The description of the event integration.
  final String? description;

  /// The EventBridge bus.
  final String? eventBridgeBus;

  /// The event filter.
  final EventFilter? eventFilter;

  /// The Amazon Resource Name (ARN) for the event integration.
  final String? eventIntegrationArn;

  /// The name of the event integration.
  final String? name;

  /// The tags used to organize, track, or control access for this resource. For
  /// example, { "tags": {"key1":"value1", "key2":"value2"} }.
  final Map<String, String>? tags;

  GetEventIntegrationResponse({
    this.description,
    this.eventBridgeBus,
    this.eventFilter,
    this.eventIntegrationArn,
    this.name,
    this.tags,
  });

  factory GetEventIntegrationResponse.fromJson(Map<String, dynamic> json) {
    return GetEventIntegrationResponse(
      description: json['Description'] as String?,
      eventBridgeBus: json['EventBridgeBus'] as String?,
      eventFilter: json['EventFilter'] != null
          ? EventFilter.fromJson(json['EventFilter'] as Map<String, dynamic>)
          : null,
      eventIntegrationArn: json['EventIntegrationArn'] as String?,
      name: json['Name'] as String?,
      tags: (json['Tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final description = this.description;
    final eventBridgeBus = this.eventBridgeBus;
    final eventFilter = this.eventFilter;
    final eventIntegrationArn = this.eventIntegrationArn;
    final name = this.name;
    final tags = this.tags;
    return {
      if (description != null) 'Description': description,
      if (eventBridgeBus != null) 'EventBridgeBus': eventBridgeBus,
      if (eventFilter != null) 'EventFilter': eventFilter,
      if (eventIntegrationArn != null)
        'EventIntegrationArn': eventIntegrationArn,
      if (name != null) 'Name': name,
      if (tags != null) 'Tags': tags,
    };
  }
}

/// @nodoc
class ListApplicationAssociationsResponse {
  /// List of Application Associations for the Application.
  final List<ApplicationAssociationSummary>? applicationAssociations;

  /// If there are additional results, this is the token for the next set of
  /// results.
  final String? nextToken;

  ListApplicationAssociationsResponse({
    this.applicationAssociations,
    this.nextToken,
  });

  factory ListApplicationAssociationsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListApplicationAssociationsResponse(
      applicationAssociations: (json['ApplicationAssociations'] as List?)
          ?.nonNulls
          .map((e) =>
              ApplicationAssociationSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final applicationAssociations = this.applicationAssociations;
    final nextToken = this.nextToken;
    return {
      if (applicationAssociations != null)
        'ApplicationAssociations': applicationAssociations,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListApplicationsResponse {
  /// The Applications associated with this account.
  final List<ApplicationSummary>? applications;

  /// If there are additional results, this is the token for the next set of
  /// results.
  final String? nextToken;

  ListApplicationsResponse({
    this.applications,
    this.nextToken,
  });

  factory ListApplicationsResponse.fromJson(Map<String, dynamic> json) {
    return ListApplicationsResponse(
      applications: (json['Applications'] as List?)
          ?.nonNulls
          .map((e) => ApplicationSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final applications = this.applications;
    final nextToken = this.nextToken;
    return {
      if (applications != null) 'Applications': applications,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListDataIntegrationAssociationsResponse {
  /// The Amazon Resource Name (ARN) and unique ID of the DataIntegration
  /// association.
  final List<DataIntegrationAssociationSummary>? dataIntegrationAssociations;

  /// If there are additional results, this is the token for the next set of
  /// results.
  final String? nextToken;

  ListDataIntegrationAssociationsResponse({
    this.dataIntegrationAssociations,
    this.nextToken,
  });

  factory ListDataIntegrationAssociationsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListDataIntegrationAssociationsResponse(
      dataIntegrationAssociations:
          (json['DataIntegrationAssociations'] as List?)
              ?.nonNulls
              .map((e) => DataIntegrationAssociationSummary.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dataIntegrationAssociations = this.dataIntegrationAssociations;
    final nextToken = this.nextToken;
    return {
      if (dataIntegrationAssociations != null)
        'DataIntegrationAssociations': dataIntegrationAssociations,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListDataIntegrationsResponse {
  /// The DataIntegrations associated with this account.
  final List<DataIntegrationSummary>? dataIntegrations;

  /// If there are additional results, this is the token for the next set of
  /// results.
  final String? nextToken;

  ListDataIntegrationsResponse({
    this.dataIntegrations,
    this.nextToken,
  });

  factory ListDataIntegrationsResponse.fromJson(Map<String, dynamic> json) {
    return ListDataIntegrationsResponse(
      dataIntegrations: (json['DataIntegrations'] as List?)
          ?.nonNulls
          .map(
              (e) => DataIntegrationSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dataIntegrations = this.dataIntegrations;
    final nextToken = this.nextToken;
    return {
      if (dataIntegrations != null) 'DataIntegrations': dataIntegrations,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListEventIntegrationAssociationsResponse {
  /// The event integration associations.
  final List<EventIntegrationAssociation>? eventIntegrationAssociations;

  /// If there are additional results, this is the token for the next set of
  /// results.
  final String? nextToken;

  ListEventIntegrationAssociationsResponse({
    this.eventIntegrationAssociations,
    this.nextToken,
  });

  factory ListEventIntegrationAssociationsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListEventIntegrationAssociationsResponse(
      eventIntegrationAssociations: (json['EventIntegrationAssociations']
              as List?)
          ?.nonNulls
          .map((e) =>
              EventIntegrationAssociation.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final eventIntegrationAssociations = this.eventIntegrationAssociations;
    final nextToken = this.nextToken;
    return {
      if (eventIntegrationAssociations != null)
        'EventIntegrationAssociations': eventIntegrationAssociations,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListEventIntegrationsResponse {
  /// The event integrations.
  final List<EventIntegration>? eventIntegrations;

  /// If there are additional results, this is the token for the next set of
  /// results.
  final String? nextToken;

  ListEventIntegrationsResponse({
    this.eventIntegrations,
    this.nextToken,
  });

  factory ListEventIntegrationsResponse.fromJson(Map<String, dynamic> json) {
    return ListEventIntegrationsResponse(
      eventIntegrations: (json['EventIntegrations'] as List?)
          ?.nonNulls
          .map((e) => EventIntegration.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final eventIntegrations = this.eventIntegrations;
    final nextToken = this.nextToken;
    return {
      if (eventIntegrations != null) 'EventIntegrations': eventIntegrations,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListTagsForResourceResponse {
  /// Information about the tags.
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
class UpdateApplicationResponse {
  UpdateApplicationResponse();

  factory UpdateApplicationResponse.fromJson(Map<String, dynamic> _) {
    return UpdateApplicationResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdateDataIntegrationResponse {
  UpdateDataIntegrationResponse();

  factory UpdateDataIntegrationResponse.fromJson(Map<String, dynamic> _) {
    return UpdateDataIntegrationResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdateDataIntegrationAssociationResponse {
  UpdateDataIntegrationAssociationResponse();

  factory UpdateDataIntegrationAssociationResponse.fromJson(
      Map<String, dynamic> _) {
    return UpdateDataIntegrationAssociationResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdateEventIntegrationResponse {
  UpdateEventIntegrationResponse();

  factory UpdateEventIntegrationResponse.fromJson(Map<String, dynamic> _) {
    return UpdateEventIntegrationResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// The configuration for how the files should be pulled from the source.
///
/// @nodoc
class ExecutionConfiguration {
  /// The mode for data import/export execution.
  final ExecutionMode executionMode;
  final OnDemandConfiguration? onDemandConfiguration;
  final ScheduleConfiguration? scheduleConfiguration;

  ExecutionConfiguration({
    required this.executionMode,
    this.onDemandConfiguration,
    this.scheduleConfiguration,
  });

  factory ExecutionConfiguration.fromJson(Map<String, dynamic> json) {
    return ExecutionConfiguration(
      executionMode:
          ExecutionMode.fromString((json['ExecutionMode'] as String?) ?? ''),
      onDemandConfiguration: json['OnDemandConfiguration'] != null
          ? OnDemandConfiguration.fromJson(
              json['OnDemandConfiguration'] as Map<String, dynamic>)
          : null,
      scheduleConfiguration: json['ScheduleConfiguration'] != null
          ? ScheduleConfiguration.fromJson(
              json['ScheduleConfiguration'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final executionMode = this.executionMode;
    final onDemandConfiguration = this.onDemandConfiguration;
    final scheduleConfiguration = this.scheduleConfiguration;
    return {
      'ExecutionMode': executionMode.value,
      if (onDemandConfiguration != null)
        'OnDemandConfiguration': onDemandConfiguration,
      if (scheduleConfiguration != null)
        'ScheduleConfiguration': scheduleConfiguration,
    };
  }
}

/// @nodoc
class ExecutionMode {
  static const onDemand = ExecutionMode._('ON_DEMAND');
  static const scheduled = ExecutionMode._('SCHEDULED');

  final String value;

  const ExecutionMode._(this.value);

  static const values = [onDemand, scheduled];

  static ExecutionMode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ExecutionMode._(value));

  @override
  bool operator ==(other) => other is ExecutionMode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The start and end time for data pull from the source.
///
/// @nodoc
class OnDemandConfiguration {
  /// The start time for data pull from the source as an Unix/epoch string in
  /// milliseconds
  final String startTime;

  /// The end time for data pull from the source as an Unix/epoch string in
  /// milliseconds
  final String? endTime;

  OnDemandConfiguration({
    required this.startTime,
    this.endTime,
  });

  factory OnDemandConfiguration.fromJson(Map<String, dynamic> json) {
    return OnDemandConfiguration(
      startTime: (json['StartTime'] as String?) ?? '',
      endTime: json['EndTime'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final startTime = this.startTime;
    final endTime = this.endTime;
    return {
      'StartTime': startTime,
      if (endTime != null) 'EndTime': endTime,
    };
  }
}

/// The name of the data and how often it should be pulled from the source.
///
/// @nodoc
class ScheduleConfiguration {
  /// How often the data should be pulled from data source.
  final String scheduleExpression;

  /// The start date for objects to import in the first flow run as an Unix/epoch
  /// timestamp in milliseconds or in ISO-8601 format.
  final String? firstExecutionFrom;

  /// The name of the object to pull from the data source.
  final String? object;

  ScheduleConfiguration({
    required this.scheduleExpression,
    this.firstExecutionFrom,
    this.object,
  });

  factory ScheduleConfiguration.fromJson(Map<String, dynamic> json) {
    return ScheduleConfiguration(
      scheduleExpression: (json['ScheduleExpression'] as String?) ?? '',
      firstExecutionFrom: json['FirstExecutionFrom'] as String?,
      object: json['Object'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final scheduleExpression = this.scheduleExpression;
    final firstExecutionFrom = this.firstExecutionFrom;
    final object = this.object;
    return {
      'ScheduleExpression': scheduleExpression,
      if (firstExecutionFrom != null) 'FirstExecutionFrom': firstExecutionFrom,
      if (object != null) 'Object': object,
    };
  }
}

/// The configuration for where the application should be loaded from.
///
/// @nodoc
class ApplicationSourceConfig {
  /// The external URL source for the application.
  final ExternalUrlConfig? externalUrlConfig;

  ApplicationSourceConfig({
    this.externalUrlConfig,
  });

  factory ApplicationSourceConfig.fromJson(Map<String, dynamic> json) {
    return ApplicationSourceConfig(
      externalUrlConfig: json['ExternalUrlConfig'] != null
          ? ExternalUrlConfig.fromJson(
              json['ExternalUrlConfig'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final externalUrlConfig = this.externalUrlConfig;
    return {
      if (externalUrlConfig != null) 'ExternalUrlConfig': externalUrlConfig,
    };
  }
}

/// The configuration settings for the application.
///
/// @nodoc
class ApplicationConfig {
  /// The contact handling configuration for the application.
  final ContactHandling? contactHandling;

  ApplicationConfig({
    this.contactHandling,
  });

  factory ApplicationConfig.fromJson(Map<String, dynamic> json) {
    return ApplicationConfig(
      contactHandling: json['ContactHandling'] != null
          ? ContactHandling.fromJson(
              json['ContactHandling'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final contactHandling = this.contactHandling;
    return {
      if (contactHandling != null) 'ContactHandling': contactHandling,
    };
  }
}

/// The iframe configuration for the application.
///
/// @nodoc
class IframeConfig {
  /// The list of features that are allowed in the iframe.
  final List<String>? allow;

  /// The list of sandbox attributes for the iframe.
  final List<String>? sandbox;

  IframeConfig({
    this.allow,
    this.sandbox,
  });

  factory IframeConfig.fromJson(Map<String, dynamic> json) {
    return IframeConfig(
      allow:
          (json['Allow'] as List?)?.nonNulls.map((e) => e as String).toList(),
      sandbox:
          (json['Sandbox'] as List?)?.nonNulls.map((e) => e as String).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final allow = this.allow;
    final sandbox = this.sandbox;
    return {
      if (allow != null) 'Allow': allow,
      if (sandbox != null) 'Sandbox': sandbox,
    };
  }
}

/// <value>The type of application</value>
///
/// @nodoc
class ApplicationType {
  static const standard = ApplicationType._('STANDARD');
  static const service = ApplicationType._('SERVICE');
  static const mcpServer = ApplicationType._('MCP_SERVER');

  final String value;

  const ApplicationType._(this.value);

  static const values = [standard, service, mcpServer];

  static ApplicationType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ApplicationType._(value));

  @override
  bool operator ==(other) => other is ApplicationType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The contact handling configuration for the application.
///
/// @nodoc
class ContactHandling {
  /// Indicates whether the application refreshes for each contact or refreshes
  /// only with each new browser session.
  final ContactHandlingScope? scope;

  ContactHandling({
    this.scope,
  });

  factory ContactHandling.fromJson(Map<String, dynamic> json) {
    return ContactHandling(
      scope: (json['Scope'] as String?)?.let(ContactHandlingScope.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final scope = this.scope;
    return {
      if (scope != null) 'Scope': scope.value,
    };
  }
}

/// @nodoc
class ContactHandlingScope {
  static const crossContacts = ContactHandlingScope._('CROSS_CONTACTS');
  static const perContact = ContactHandlingScope._('PER_CONTACT');

  final String value;

  const ContactHandlingScope._(this.value);

  static const values = [crossContacts, perContact];

  static ContactHandlingScope fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ContactHandlingScope._(value));

  @override
  bool operator ==(other) =>
      other is ContactHandlingScope && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The configuration of an event that the application publishes.
///
/// @nodoc
class Publication {
  /// The name of the publication.
  final String event;

  /// The JSON schema of the publication event.
  final String schema;

  /// The description of the publication.
  final String? description;

  Publication({
    required this.event,
    required this.schema,
    this.description,
  });

  factory Publication.fromJson(Map<String, dynamic> json) {
    return Publication(
      event: (json['Event'] as String?) ?? '',
      schema: (json['Schema'] as String?) ?? '',
      description: json['Description'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final event = this.event;
    final schema = this.schema;
    final description = this.description;
    return {
      'Event': event,
      'Schema': schema,
      if (description != null) 'Description': description,
    };
  }
}

/// The configuration of an event that the application subscribes.
///
/// @nodoc
class Subscription {
  /// The name of the subscription.
  final String event;

  /// The description of the subscription.
  final String? description;

  Subscription({
    required this.event,
    this.description,
  });

  factory Subscription.fromJson(Map<String, dynamic> json) {
    return Subscription(
      event: (json['Event'] as String?) ?? '',
      description: json['Description'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final event = this.event;
    final description = this.description;
    return {
      'Event': event,
      if (description != null) 'Description': description,
    };
  }
}

/// The external URL source for the application.
///
/// @nodoc
class ExternalUrlConfig {
  /// The URL to access the application.
  final String accessUrl;

  /// Additional URLs to allow list if different than the access URL.
  final List<String>? approvedOrigins;

  ExternalUrlConfig({
    required this.accessUrl,
    this.approvedOrigins,
  });

  factory ExternalUrlConfig.fromJson(Map<String, dynamic> json) {
    return ExternalUrlConfig(
      accessUrl: (json['AccessUrl'] as String?) ?? '',
      approvedOrigins: (json['ApprovedOrigins'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final accessUrl = this.accessUrl;
    final approvedOrigins = this.approvedOrigins;
    return {
      'AccessUrl': accessUrl,
      if (approvedOrigins != null) 'ApprovedOrigins': approvedOrigins,
    };
  }
}

/// The event integration.
///
/// @nodoc
class EventIntegration {
  /// The event integration description.
  final String? description;

  /// The Amazon EventBridge bus for the event integration.
  final String? eventBridgeBus;

  /// The event integration filter.
  final EventFilter? eventFilter;

  /// The Amazon Resource Name (ARN) of the event integration.
  final String? eventIntegrationArn;

  /// The name of the event integration.
  final String? name;

  /// The tags used to organize, track, or control access for this resource. For
  /// example, { "tags": {"key1":"value1", "key2":"value2"} }.
  final Map<String, String>? tags;

  EventIntegration({
    this.description,
    this.eventBridgeBus,
    this.eventFilter,
    this.eventIntegrationArn,
    this.name,
    this.tags,
  });

  factory EventIntegration.fromJson(Map<String, dynamic> json) {
    return EventIntegration(
      description: json['Description'] as String?,
      eventBridgeBus: json['EventBridgeBus'] as String?,
      eventFilter: json['EventFilter'] != null
          ? EventFilter.fromJson(json['EventFilter'] as Map<String, dynamic>)
          : null,
      eventIntegrationArn: json['EventIntegrationArn'] as String?,
      name: json['Name'] as String?,
      tags: (json['Tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final description = this.description;
    final eventBridgeBus = this.eventBridgeBus;
    final eventFilter = this.eventFilter;
    final eventIntegrationArn = this.eventIntegrationArn;
    final name = this.name;
    final tags = this.tags;
    return {
      if (description != null) 'Description': description,
      if (eventBridgeBus != null) 'EventBridgeBus': eventBridgeBus,
      if (eventFilter != null) 'EventFilter': eventFilter,
      if (eventIntegrationArn != null)
        'EventIntegrationArn': eventIntegrationArn,
      if (name != null) 'Name': name,
      if (tags != null) 'Tags': tags,
    };
  }
}

/// The event filter.
///
/// @nodoc
class EventFilter {
  /// The source of the events.
  final String source;

  EventFilter({
    required this.source,
  });

  factory EventFilter.fromJson(Map<String, dynamic> json) {
    return EventFilter(
      source: (json['Source'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final source = this.source;
    return {
      'Source': source,
    };
  }
}

/// The event integration association.
///
/// @nodoc
class EventIntegrationAssociation {
  /// The metadata associated with the client.
  final Map<String, String>? clientAssociationMetadata;

  /// The identifier for the client that is associated with the event integration.
  final String? clientId;

  /// The name of the EventBridge rule.
  final String? eventBridgeRuleName;

  /// The Amazon Resource Name (ARN) for the event integration association.
  final String? eventIntegrationAssociationArn;

  /// The identifier for the event integration association.
  final String? eventIntegrationAssociationId;

  /// The name of the event integration.
  final String? eventIntegrationName;

  EventIntegrationAssociation({
    this.clientAssociationMetadata,
    this.clientId,
    this.eventBridgeRuleName,
    this.eventIntegrationAssociationArn,
    this.eventIntegrationAssociationId,
    this.eventIntegrationName,
  });

  factory EventIntegrationAssociation.fromJson(Map<String, dynamic> json) {
    return EventIntegrationAssociation(
      clientAssociationMetadata:
          (json['ClientAssociationMetadata'] as Map<String, dynamic>?)
              ?.map((k, e) => MapEntry(k, e as String)),
      clientId: json['ClientId'] as String?,
      eventBridgeRuleName: json['EventBridgeRuleName'] as String?,
      eventIntegrationAssociationArn:
          json['EventIntegrationAssociationArn'] as String?,
      eventIntegrationAssociationId:
          json['EventIntegrationAssociationId'] as String?,
      eventIntegrationName: json['EventIntegrationName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final clientAssociationMetadata = this.clientAssociationMetadata;
    final clientId = this.clientId;
    final eventBridgeRuleName = this.eventBridgeRuleName;
    final eventIntegrationAssociationArn = this.eventIntegrationAssociationArn;
    final eventIntegrationAssociationId = this.eventIntegrationAssociationId;
    final eventIntegrationName = this.eventIntegrationName;
    return {
      if (clientAssociationMetadata != null)
        'ClientAssociationMetadata': clientAssociationMetadata,
      if (clientId != null) 'ClientId': clientId,
      if (eventBridgeRuleName != null)
        'EventBridgeRuleName': eventBridgeRuleName,
      if (eventIntegrationAssociationArn != null)
        'EventIntegrationAssociationArn': eventIntegrationAssociationArn,
      if (eventIntegrationAssociationId != null)
        'EventIntegrationAssociationId': eventIntegrationAssociationId,
      if (eventIntegrationName != null)
        'EventIntegrationName': eventIntegrationName,
    };
  }
}

/// Summary information about the DataIntegration.
///
/// @nodoc
class DataIntegrationSummary {
  /// The Amazon Resource Name (ARN) of the DataIntegration.
  final String? arn;

  /// The name of the DataIntegration.
  final String? name;

  /// The URI of the data source.
  final String? sourceURI;

  DataIntegrationSummary({
    this.arn,
    this.name,
    this.sourceURI,
  });

  factory DataIntegrationSummary.fromJson(Map<String, dynamic> json) {
    return DataIntegrationSummary(
      arn: json['Arn'] as String?,
      name: json['Name'] as String?,
      sourceURI: json['SourceURI'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final name = this.name;
    final sourceURI = this.sourceURI;
    return {
      if (arn != null) 'Arn': arn,
      if (name != null) 'Name': name,
      if (sourceURI != null) 'SourceURI': sourceURI,
    };
  }
}

/// Summary information about the DataIntegration association.
///
/// @nodoc
class DataIntegrationAssociationSummary {
  /// The identifier for the client that is associated with the DataIntegration
  /// association.
  final String? clientId;

  /// The Amazon Resource Name (ARN) of the DataIntegration.
  final String? dataIntegrationArn;

  /// The Amazon Resource Name (ARN) of the DataIntegration association.
  final String? dataIntegrationAssociationArn;

  /// The URI of the data destination.
  final String? destinationURI;
  final ExecutionConfiguration? executionConfiguration;

  /// The execution status of the last job.
  final LastExecutionStatus? lastExecutionStatus;

  DataIntegrationAssociationSummary({
    this.clientId,
    this.dataIntegrationArn,
    this.dataIntegrationAssociationArn,
    this.destinationURI,
    this.executionConfiguration,
    this.lastExecutionStatus,
  });

  factory DataIntegrationAssociationSummary.fromJson(
      Map<String, dynamic> json) {
    return DataIntegrationAssociationSummary(
      clientId: json['ClientId'] as String?,
      dataIntegrationArn: json['DataIntegrationArn'] as String?,
      dataIntegrationAssociationArn:
          json['DataIntegrationAssociationArn'] as String?,
      destinationURI: json['DestinationURI'] as String?,
      executionConfiguration: json['ExecutionConfiguration'] != null
          ? ExecutionConfiguration.fromJson(
              json['ExecutionConfiguration'] as Map<String, dynamic>)
          : null,
      lastExecutionStatus: json['LastExecutionStatus'] != null
          ? LastExecutionStatus.fromJson(
              json['LastExecutionStatus'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final clientId = this.clientId;
    final dataIntegrationArn = this.dataIntegrationArn;
    final dataIntegrationAssociationArn = this.dataIntegrationAssociationArn;
    final destinationURI = this.destinationURI;
    final executionConfiguration = this.executionConfiguration;
    final lastExecutionStatus = this.lastExecutionStatus;
    return {
      if (clientId != null) 'ClientId': clientId,
      if (dataIntegrationArn != null) 'DataIntegrationArn': dataIntegrationArn,
      if (dataIntegrationAssociationArn != null)
        'DataIntegrationAssociationArn': dataIntegrationAssociationArn,
      if (destinationURI != null) 'DestinationURI': destinationURI,
      if (executionConfiguration != null)
        'ExecutionConfiguration': executionConfiguration,
      if (lastExecutionStatus != null)
        'LastExecutionStatus': lastExecutionStatus,
    };
  }
}

/// The execution status of the last job.
///
/// @nodoc
class LastExecutionStatus {
  /// The job status enum string.
  final ExecutionStatus? executionStatus;

  /// The status message of a job.
  final String? statusMessage;

  LastExecutionStatus({
    this.executionStatus,
    this.statusMessage,
  });

  factory LastExecutionStatus.fromJson(Map<String, dynamic> json) {
    return LastExecutionStatus(
      executionStatus:
          (json['ExecutionStatus'] as String?)?.let(ExecutionStatus.fromString),
      statusMessage: json['StatusMessage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final executionStatus = this.executionStatus;
    final statusMessage = this.statusMessage;
    return {
      if (executionStatus != null) 'ExecutionStatus': executionStatus.value,
      if (statusMessage != null) 'StatusMessage': statusMessage,
    };
  }
}

/// @nodoc
class ExecutionStatus {
  static const completed = ExecutionStatus._('COMPLETED');
  static const inProgress = ExecutionStatus._('IN_PROGRESS');
  static const failed = ExecutionStatus._('FAILED');

  final String value;

  const ExecutionStatus._(this.value);

  static const values = [completed, inProgress, failed];

  static ExecutionStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ExecutionStatus._(value));

  @override
  bool operator ==(other) => other is ExecutionStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Summary information about the Application.
///
/// @nodoc
class ApplicationSummary {
  /// The type of application.
  final ApplicationType? applicationType;

  /// The Amazon Resource Name (ARN) of the Application.
  final String? arn;

  /// The time when the application was created.
  final DateTime? createdTime;

  /// A unique identifier for the Application.
  final String? id;

  /// Indicates whether the application is a service.
  final bool? isService;

  /// The time when the application was last modified.
  final DateTime? lastModifiedTime;

  /// The name of the application.
  final String? name;

  /// The namespace of the application.
  final String? namespace;

  ApplicationSummary({
    this.applicationType,
    this.arn,
    this.createdTime,
    this.id,
    this.isService,
    this.lastModifiedTime,
    this.name,
    this.namespace,
  });

  factory ApplicationSummary.fromJson(Map<String, dynamic> json) {
    return ApplicationSummary(
      applicationType:
          (json['ApplicationType'] as String?)?.let(ApplicationType.fromString),
      arn: json['Arn'] as String?,
      createdTime: timeStampFromJson(json['CreatedTime']),
      id: json['Id'] as String?,
      isService: json['IsService'] as bool?,
      lastModifiedTime: timeStampFromJson(json['LastModifiedTime']),
      name: json['Name'] as String?,
      namespace: json['Namespace'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final applicationType = this.applicationType;
    final arn = this.arn;
    final createdTime = this.createdTime;
    final id = this.id;
    final isService = this.isService;
    final lastModifiedTime = this.lastModifiedTime;
    final name = this.name;
    final namespace = this.namespace;
    return {
      if (applicationType != null) 'ApplicationType': applicationType.value,
      if (arn != null) 'Arn': arn,
      if (createdTime != null) 'CreatedTime': unixTimestampToJson(createdTime),
      if (id != null) 'Id': id,
      if (isService != null) 'IsService': isService,
      if (lastModifiedTime != null)
        'LastModifiedTime': unixTimestampToJson(lastModifiedTime),
      if (name != null) 'Name': name,
      if (namespace != null) 'Namespace': namespace,
    };
  }
}

/// Summary information about the Application Association.
///
/// @nodoc
class ApplicationAssociationSummary {
  /// The Amazon Resource Name (ARN) of the Application.
  final String? applicationArn;

  /// The Amazon Resource Name (ARN) of the Application Association.
  final String? applicationAssociationArn;

  /// The identifier for the client that is associated with the Application
  /// Association.
  final String? clientId;

  ApplicationAssociationSummary({
    this.applicationArn,
    this.applicationAssociationArn,
    this.clientId,
  });

  factory ApplicationAssociationSummary.fromJson(Map<String, dynamic> json) {
    return ApplicationAssociationSummary(
      applicationArn: json['ApplicationArn'] as String?,
      applicationAssociationArn: json['ApplicationAssociationArn'] as String?,
      clientId: json['ClientId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final applicationArn = this.applicationArn;
    final applicationAssociationArn = this.applicationAssociationArn;
    final clientId = this.clientId;
    return {
      if (applicationArn != null) 'ApplicationArn': applicationArn,
      if (applicationAssociationArn != null)
        'ApplicationAssociationArn': applicationAssociationArn,
      if (clientId != null) 'ClientId': clientId,
    };
  }
}

/// The configuration for what files should be pulled from the source.
///
/// @nodoc
class FileConfiguration {
  /// Identifiers for the source folders to pull all files from recursively.
  final List<String> folders;

  /// Restrictions for what files should be pulled from the source.
  final Map<String, List<String>>? filters;

  FileConfiguration({
    required this.folders,
    this.filters,
  });

  factory FileConfiguration.fromJson(Map<String, dynamic> json) {
    return FileConfiguration(
      folders: ((json['Folders'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
      filters: (json['Filters'] as Map<String, dynamic>?)?.map((k, e) =>
          MapEntry(k, (e as List).nonNulls.map((e) => e as String).toList())),
    );
  }

  Map<String, dynamic> toJson() {
    final folders = this.folders;
    final filters = this.filters;
    return {
      'Folders': folders,
      if (filters != null) 'Filters': filters,
    };
  }
}

/// @nodoc
class AccessDeniedException extends _s.GenericAwsException {
  AccessDeniedException({String? type, String? message})
      : super(type: type, code: 'AccessDeniedException', message: message);
}

/// @nodoc
class DuplicateResourceException extends _s.GenericAwsException {
  DuplicateResourceException({String? type, String? message})
      : super(type: type, code: 'DuplicateResourceException', message: message);
}

/// @nodoc
class InternalServiceError extends _s.GenericAwsException {
  InternalServiceError({String? type, String? message})
      : super(type: type, code: 'InternalServiceError', message: message);
}

/// @nodoc
class InvalidRequestException extends _s.GenericAwsException {
  InvalidRequestException({String? type, String? message})
      : super(type: type, code: 'InvalidRequestException', message: message);
}

/// @nodoc
class ResourceNotFoundException extends _s.GenericAwsException {
  ResourceNotFoundException({String? type, String? message})
      : super(type: type, code: 'ResourceNotFoundException', message: message);
}

/// @nodoc
class ResourceQuotaExceededException extends _s.GenericAwsException {
  ResourceQuotaExceededException({String? type, String? message})
      : super(
            type: type,
            code: 'ResourceQuotaExceededException',
            message: message);
}

/// @nodoc
class ThrottlingException extends _s.GenericAwsException {
  ThrottlingException({String? type, String? message})
      : super(type: type, code: 'ThrottlingException', message: message);
}

/// @nodoc
class UnsupportedOperationException extends _s.GenericAwsException {
  UnsupportedOperationException({String? type, String? message})
      : super(
            type: type,
            code: 'UnsupportedOperationException',
            message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'AccessDeniedException': (type, message) =>
      AccessDeniedException(type: type, message: message),
  'DuplicateResourceException': (type, message) =>
      DuplicateResourceException(type: type, message: message),
  'InternalServiceError': (type, message) =>
      InternalServiceError(type: type, message: message),
  'InvalidRequestException': (type, message) =>
      InvalidRequestException(type: type, message: message),
  'ResourceNotFoundException': (type, message) =>
      ResourceNotFoundException(type: type, message: message),
  'ResourceQuotaExceededException': (type, message) =>
      ResourceQuotaExceededException(type: type, message: message),
  'ThrottlingException': (type, message) =>
      ThrottlingException(type: type, message: message),
  'UnsupportedOperationException': (type, message) =>
      UnsupportedOperationException(type: type, message: message),
};
