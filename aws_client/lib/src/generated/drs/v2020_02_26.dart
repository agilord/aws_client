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

import 'v2020_02_26.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// AWS Elastic Disaster Recovery Service.
class Drs {
  final _s.RestJsonProtocol _protocol;
  factory Drs({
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
      endpointPrefix: 'drs',
    );
    return Drs._(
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
  Drs._({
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

  /// Create an extended source server in the target Account based on the source
  /// server in staging account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [sourceServerArn] :
  /// This defines the ARN of the source server in staging Account based on
  /// which you want to create an extended source server.
  ///
  /// Parameter [tags] :
  /// A list of tags associated with the extended source server.
  Future<CreateExtendedSourceServerResponse> createExtendedSourceServer({
    required String sourceServerArn,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'sourceServerArn': sourceServerArn,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/CreateExtendedSourceServer',
      exceptionFnMap: _exceptionFns,
    );
    return CreateExtendedSourceServerResponse.fromJson(response);
  }

  /// Deletes a resource launch action.
  ///
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  Future<void> deleteLaunchAction({
    required String actionId,
    required String resourceId,
  }) async {
    final $payload = <String, dynamic>{
      'actionId': actionId,
      'resourceId': resourceId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/DeleteLaunchAction',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Initialize Elastic Disaster Recovery.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  Future<void> initializeService() async {
    final response = await _protocol.send(
      payload: null,
      method: 'POST',
      requestUri: '/InitializeService',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Returns a list of source servers on a staging account that are extensible,
  /// which means that: a. The source server is not already extended into this
  /// Account. b. The source server on the Account we’re reading from is not an
  /// extension of another source server.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [stagingAccountID] :
  /// The Id of the staging Account to retrieve extensible source servers from.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of extensible source servers to retrieve.
  ///
  /// Parameter [nextToken] :
  /// The token of the next extensible source server to retrieve.
  Future<ListExtensibleSourceServersResponse> listExtensibleSourceServers({
    required String stagingAccountID,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      300,
    );
    final $payload = <String, dynamic>{
      'stagingAccountID': stagingAccountID,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/ListExtensibleSourceServers',
      exceptionFnMap: _exceptionFns,
    );
    return ListExtensibleSourceServersResponse.fromJson(response);
  }

  /// Lists resource launch actions.
  ///
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  ///
  /// Parameter [filters] :
  /// Filters to apply when listing resource launch actions.
  ///
  /// Parameter [maxResults] :
  /// Maximum amount of items to return when listing resource launch actions.
  ///
  /// Parameter [nextToken] :
  /// Next token to use when listing resource launch actions.
  Future<ListLaunchActionsResponse> listLaunchActions({
    required String resourceId,
    LaunchActionsRequestFilters? filters,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1000,
    );
    final $payload = <String, dynamic>{
      'resourceId': resourceId,
      if (filters != null) 'filters': filters,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/ListLaunchActions',
      exceptionFnMap: _exceptionFns,
    );
    return ListLaunchActionsResponse.fromJson(response);
  }

  /// Returns an array of staging accounts for existing extended source servers.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of staging Accounts to retrieve.
  ///
  /// Parameter [nextToken] :
  /// The token of the next staging Account to retrieve.
  Future<ListStagingAccountsResponse> listStagingAccounts({
    int? maxResults,
    String? nextToken,
  }) async {
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/ListStagingAccounts',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListStagingAccountsResponse.fromJson(response);
  }

  /// List all tags for your Elastic Disaster Recovery resources.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [resourceArn] :
  /// The ARN of the resource whose tags should be returned.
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

  /// Puts a resource launch action.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [actionCode] :
  /// Launch action code.
  ///
  /// Parameter [active] :
  /// Whether the launch action is active.
  ///
  /// Parameter [optional] :
  /// Whether the launch will not be marked as failed if this action fails.
  Future<PutLaunchActionResponse> putLaunchAction({
    required String actionCode,
    required String actionId,
    required String actionVersion,
    required bool active,
    required LaunchActionCategory category,
    required String description,
    required String name,
    required bool optional,
    required int order,
    required String resourceId,
    Map<String, LaunchActionParameter>? parameters,
  }) async {
    _s.validateNumRange(
      'order',
      order,
      2,
      10000,
      isRequired: true,
    );
    final $payload = <String, dynamic>{
      'actionCode': actionCode,
      'actionId': actionId,
      'actionVersion': actionVersion,
      'active': active,
      'category': category.value,
      'description': description,
      'name': name,
      'optional': optional,
      'order': order,
      'resourceId': resourceId,
      if (parameters != null) 'parameters': parameters,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/PutLaunchAction',
      exceptionFnMap: _exceptionFns,
    );
    return PutLaunchActionResponse.fromJson(response);
  }

  /// Adds or overwrites only the specified tags for the specified Elastic
  /// Disaster Recovery resource or resources. When you specify an existing tag
  /// key, the value is overwritten with the new value. Each resource can have a
  /// maximum of 50 tags. Each tag consists of a key and optional value.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [resourceArn] :
  /// ARN of the resource for which tags are to be added or updated.
  ///
  /// Parameter [tags] :
  /// Array of tags to be added or updated.
  Future<void> tagResource({
    required String resourceArn,
    required Map<String, String> tags,
  }) async {
    final $payload = <String, dynamic>{
      'tags': tags,
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/tags/${Uri.encodeComponent(resourceArn)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes the specified set of tags from the specified set of Elastic
  /// Disaster Recovery resources.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [resourceArn] :
  /// ARN of the resource for which tags are to be removed.
  ///
  /// Parameter [tagKeys] :
  /// Array of tags to be removed.
  Future<void> untagResource({
    required String resourceArn,
    required List<String> tagKeys,
  }) async {
    final $query = <String, List<String>>{
      'tagKeys': tagKeys,
    };
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/tags/${Uri.encodeComponent(resourceArn)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes a single Job by ID.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  ///
  /// Parameter [jobID] :
  /// The ID of the Job to be deleted.
  Future<void> deleteJob({
    required String jobID,
  }) async {
    final $payload = <String, dynamic>{
      'jobID': jobID,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/DeleteJob',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Returns a list of Jobs. Use the JobsID and fromDate and toDate filters to
  /// limit which jobs are returned. The response is sorted by creationDataTime
  /// - latest date first. Jobs are created by the StartRecovery,
  /// TerminateRecoveryInstances and StartFailbackLaunch APIs. Jobs are also
  /// created by DiagnosticLaunch and TerminateDiagnosticInstances, which are
  /// APIs available only to *Support* and only used in response to relevant
  /// support tickets.
  ///
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [filters] :
  /// A set of filters by which to return Jobs.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of Jobs to retrieve.
  ///
  /// Parameter [nextToken] :
  /// The token of the next Job to retrieve.
  Future<DescribeJobsResponse> describeJobs({
    DescribeJobsRequestFilters? filters,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1152921504606846976,
    );
    final $payload = <String, dynamic>{
      if (filters != null) 'filters': filters,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/DescribeJobs',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeJobsResponse.fromJson(response);
  }

  /// Retrieves a detailed Job log with pagination.
  ///
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [jobID] :
  /// The ID of the Job for which Job log items will be retrieved.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of Job log items to retrieve.
  ///
  /// Parameter [nextToken] :
  /// The token of the next Job log items to retrieve.
  Future<DescribeJobLogItemsResponse> describeJobLogItems({
    required String jobID,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1152921504606846976,
    );
    final $payload = <String, dynamic>{
      'jobID': jobID,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/DescribeJobLogItems',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeJobLogItemsResponse.fromJson(response);
  }

  /// Creates a new Launch Configuration Template.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [copyPrivateIp] :
  /// Copy private IP.
  ///
  /// Parameter [copyTags] :
  /// Copy tags.
  ///
  /// Parameter [exportBucketArn] :
  /// S3 bucket ARN to export Source Network templates.
  ///
  /// Parameter [launchDisposition] :
  /// Launch disposition.
  ///
  /// Parameter [launchIntoSourceInstance] :
  /// DRS will set the 'launch into instance ID' of any source server when
  /// performing a drill, recovery or failback to the previous region or
  /// availability zone, using the instance ID of the source instance.
  ///
  /// Parameter [licensing] :
  /// Licensing.
  ///
  /// Parameter [postLaunchEnabled] :
  /// Whether we want to activate post-launch actions.
  ///
  /// Parameter [recoveryMode] :
  /// Recovery mode.
  ///
  /// Parameter [tags] :
  /// Request to associate tags during creation of a Launch Configuration
  /// Template.
  ///
  /// Parameter [targetInstanceTypeRightSizingMethod] :
  /// Target instance type right-sizing method.
  Future<CreateLaunchConfigurationTemplateResponse>
      createLaunchConfigurationTemplate({
    bool? copyPrivateIp,
    bool? copyTags,
    String? exportBucketArn,
    LaunchDisposition? launchDisposition,
    bool? launchIntoSourceInstance,
    Licensing? licensing,
    bool? postLaunchEnabled,
    RecoveryMode? recoveryMode,
    Map<String, String>? tags,
    TargetInstanceTypeRightSizingMethod? targetInstanceTypeRightSizingMethod,
  }) async {
    final $payload = <String, dynamic>{
      if (copyPrivateIp != null) 'copyPrivateIp': copyPrivateIp,
      if (copyTags != null) 'copyTags': copyTags,
      if (exportBucketArn != null) 'exportBucketArn': exportBucketArn,
      if (launchDisposition != null)
        'launchDisposition': launchDisposition.value,
      if (launchIntoSourceInstance != null)
        'launchIntoSourceInstance': launchIntoSourceInstance,
      if (licensing != null) 'licensing': licensing,
      if (postLaunchEnabled != null) 'postLaunchEnabled': postLaunchEnabled,
      if (recoveryMode != null) 'recoveryMode': recoveryMode.value,
      if (tags != null) 'tags': tags,
      if (targetInstanceTypeRightSizingMethod != null)
        'targetInstanceTypeRightSizingMethod':
            targetInstanceTypeRightSizingMethod.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/CreateLaunchConfigurationTemplate',
      exceptionFnMap: _exceptionFns,
    );
    return CreateLaunchConfigurationTemplateResponse.fromJson(response);
  }

  /// Updates an existing Launch Configuration Template by ID.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [launchConfigurationTemplateID] :
  /// Launch Configuration Template ID.
  ///
  /// Parameter [copyPrivateIp] :
  /// Copy private IP.
  ///
  /// Parameter [copyTags] :
  /// Copy tags.
  ///
  /// Parameter [exportBucketArn] :
  /// S3 bucket ARN to export Source Network templates.
  ///
  /// Parameter [launchDisposition] :
  /// Launch disposition.
  ///
  /// Parameter [launchIntoSourceInstance] :
  /// DRS will set the 'launch into instance ID' of any source server when
  /// performing a drill, recovery or failback to the previous region or
  /// availability zone, using the instance ID of the source instance.
  ///
  /// Parameter [licensing] :
  /// Licensing.
  ///
  /// Parameter [postLaunchEnabled] :
  /// Whether we want to activate post-launch actions.
  ///
  /// Parameter [recoveryMode] :
  /// Recovery mode.
  ///
  /// Parameter [targetInstanceTypeRightSizingMethod] :
  /// Target instance type right-sizing method.
  Future<UpdateLaunchConfigurationTemplateResponse>
      updateLaunchConfigurationTemplate({
    required String launchConfigurationTemplateID,
    bool? copyPrivateIp,
    bool? copyTags,
    String? exportBucketArn,
    LaunchDisposition? launchDisposition,
    bool? launchIntoSourceInstance,
    Licensing? licensing,
    bool? postLaunchEnabled,
    RecoveryMode? recoveryMode,
    TargetInstanceTypeRightSizingMethod? targetInstanceTypeRightSizingMethod,
  }) async {
    final $payload = <String, dynamic>{
      'launchConfigurationTemplateID': launchConfigurationTemplateID,
      if (copyPrivateIp != null) 'copyPrivateIp': copyPrivateIp,
      if (copyTags != null) 'copyTags': copyTags,
      if (exportBucketArn != null) 'exportBucketArn': exportBucketArn,
      if (launchDisposition != null)
        'launchDisposition': launchDisposition.value,
      if (launchIntoSourceInstance != null)
        'launchIntoSourceInstance': launchIntoSourceInstance,
      if (licensing != null) 'licensing': licensing,
      if (postLaunchEnabled != null) 'postLaunchEnabled': postLaunchEnabled,
      if (recoveryMode != null) 'recoveryMode': recoveryMode.value,
      if (targetInstanceTypeRightSizingMethod != null)
        'targetInstanceTypeRightSizingMethod':
            targetInstanceTypeRightSizingMethod.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/UpdateLaunchConfigurationTemplate',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateLaunchConfigurationTemplateResponse.fromJson(response);
  }

  /// Deletes a single Launch Configuration Template by ID.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  ///
  /// Parameter [launchConfigurationTemplateID] :
  /// The ID of the Launch Configuration Template to be deleted.
  Future<void> deleteLaunchConfigurationTemplate({
    required String launchConfigurationTemplateID,
  }) async {
    final $payload = <String, dynamic>{
      'launchConfigurationTemplateID': launchConfigurationTemplateID,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/DeleteLaunchConfigurationTemplate',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Lists all Launch Configuration Templates, filtered by Launch Configuration
  /// Template IDs
  ///
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [launchConfigurationTemplateIDs] :
  /// Request to filter Launch Configuration Templates list by Launch
  /// Configuration Template ID.
  ///
  /// Parameter [maxResults] :
  /// Maximum results to be returned in DescribeLaunchConfigurationTemplates.
  ///
  /// Parameter [nextToken] :
  /// The token of the next Launch Configuration Template to retrieve.
  Future<DescribeLaunchConfigurationTemplatesResponse>
      describeLaunchConfigurationTemplates({
    List<String>? launchConfigurationTemplateIDs,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1000,
    );
    final $payload = <String, dynamic>{
      if (launchConfigurationTemplateIDs != null)
        'launchConfigurationTemplateIDs': launchConfigurationTemplateIDs,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/DescribeLaunchConfigurationTemplates',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeLaunchConfigurationTemplatesResponse.fromJson(response);
  }

  /// Lists all Recovery Instances or multiple Recovery Instances by ID.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  ///
  /// Parameter [filters] :
  /// A set of filters by which to return Recovery Instances.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of Recovery Instances to retrieve.
  ///
  /// Parameter [nextToken] :
  /// The token of the next Recovery Instance to retrieve.
  Future<DescribeRecoveryInstancesResponse> describeRecoveryInstances({
    DescribeRecoveryInstancesRequestFilters? filters,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1152921504606846976,
    );
    final $payload = <String, dynamic>{
      if (filters != null) 'filters': filters,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/DescribeRecoveryInstances',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeRecoveryInstancesResponse.fromJson(response);
  }

  /// Deletes a single Recovery Instance by ID. This deletes the Recovery
  /// Instance resource from Elastic Disaster Recovery. The Recovery Instance
  /// must be disconnected first in order to delete it.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  ///
  /// Parameter [recoveryInstanceID] :
  /// The ID of the Recovery Instance to be deleted.
  Future<void> deleteRecoveryInstance({
    required String recoveryInstanceID,
  }) async {
    final $payload = <String, dynamic>{
      'recoveryInstanceID': recoveryInstanceID,
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/DeleteRecoveryInstance',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Disconnect a Recovery Instance from Elastic Disaster Recovery. Data
  /// replication is stopped immediately. All AWS resources created by Elastic
  /// Disaster Recovery for enabling the replication of the Recovery Instance
  /// will be terminated / deleted within 90 minutes. If the agent on the
  /// Recovery Instance has not been prevented from communicating with the
  /// Elastic Disaster Recovery service, then it will receive a command to
  /// uninstall itself (within approximately 10 minutes). The following
  /// properties of the Recovery Instance will be changed immediately:
  /// dataReplicationInfo.dataReplicationState will be set to DISCONNECTED; The
  /// totalStorageBytes property for each of dataReplicationInfo.replicatedDisks
  /// will be set to zero; dataReplicationInfo.lagDuration and
  /// dataReplicationInfo.lagDuration will be nullified.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  ///
  /// Parameter [recoveryInstanceID] :
  /// The ID of the Recovery Instance to disconnect.
  Future<void> disconnectRecoveryInstance({
    required String recoveryInstanceID,
  }) async {
    final $payload = <String, dynamic>{
      'recoveryInstanceID': recoveryInstanceID,
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/DisconnectRecoveryInstance',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Lists all Failback ReplicationConfigurations, filtered by Recovery
  /// Instance ID.
  ///
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  ///
  /// Parameter [recoveryInstanceID] :
  /// The ID of the Recovery Instance whose failback replication configuration
  /// should be returned.
  Future<GetFailbackReplicationConfigurationResponse>
      getFailbackReplicationConfiguration({
    required String recoveryInstanceID,
  }) async {
    final $payload = <String, dynamic>{
      'recoveryInstanceID': recoveryInstanceID,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/GetFailbackReplicationConfiguration',
      exceptionFnMap: _exceptionFns,
    );
    return GetFailbackReplicationConfigurationResponse.fromJson(response);
  }

  /// Start replication to origin / target region - applies only to protected
  /// instances that originated in EC2. For recovery instances on target region
  /// - starts replication back to origin region. For failback instances on
  /// origin region - starts replication to target region to re-protect them.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [recoveryInstanceID] :
  /// The ID of the Recovery Instance that we want to reverse the replication
  /// for.
  Future<ReverseReplicationResponse> reverseReplication({
    required String recoveryInstanceID,
  }) async {
    final $payload = <String, dynamic>{
      'recoveryInstanceID': recoveryInstanceID,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/ReverseReplication',
      exceptionFnMap: _exceptionFns,
    );
    return ReverseReplicationResponse.fromJson(response);
  }

  /// Stops the failback process for a specified Recovery Instance. This changes
  /// the Failback State of the Recovery Instance back to FAILBACK_NOT_STARTED.
  ///
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  ///
  /// Parameter [recoveryInstanceID] :
  /// The ID of the Recovery Instance we want to stop failback for.
  Future<void> stopFailback({
    required String recoveryInstanceID,
  }) async {
    final $payload = <String, dynamic>{
      'recoveryInstanceID': recoveryInstanceID,
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/StopFailback',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Allows you to update the failback replication configuration of a Recovery
  /// Instance by ID.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  ///
  /// Parameter [recoveryInstanceID] :
  /// The ID of the Recovery Instance.
  ///
  /// Parameter [bandwidthThrottling] :
  /// Configure bandwidth throttling for the outbound data transfer rate of the
  /// Recovery Instance in Mbps.
  ///
  /// Parameter [internetProtocol] :
  /// Which version of the Internet Protocol to use for replication of data.
  /// (IPv4 or IPv6)
  ///
  /// Parameter [name] :
  /// The name of the Failback Replication Configuration.
  ///
  /// Parameter [usePrivateIP] :
  /// Whether to use Private IP for the failback replication of the Recovery
  /// Instance.
  Future<void> updateFailbackReplicationConfiguration({
    required String recoveryInstanceID,
    int? bandwidthThrottling,
    InternetProtocol? internetProtocol,
    String? name,
    bool? usePrivateIP,
  }) async {
    _s.validateNumRange(
      'bandwidthThrottling',
      bandwidthThrottling,
      0,
      1152921504606846976,
    );
    final $payload = <String, dynamic>{
      'recoveryInstanceID': recoveryInstanceID,
      if (bandwidthThrottling != null)
        'bandwidthThrottling': bandwidthThrottling,
      if (internetProtocol != null) 'internetProtocol': internetProtocol.value,
      if (name != null) 'name': name,
      if (usePrivateIP != null) 'usePrivateIP': usePrivateIP,
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/UpdateFailbackReplicationConfiguration',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Initiates a Job for launching the machine that is being failed back to
  /// from the specified Recovery Instance. This will run conversion on the
  /// failback client and will reboot your machine, thus completing the failback
  /// process.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [recoveryInstanceIDs] :
  /// The IDs of the Recovery Instance whose failback launch we want to request.
  ///
  /// Parameter [tags] :
  /// The tags to be associated with the failback launch Job.
  Future<StartFailbackLaunchResponse> startFailbackLaunch({
    required List<String> recoveryInstanceIDs,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'recoveryInstanceIDs': recoveryInstanceIDs,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/StartFailbackLaunch',
      exceptionFnMap: _exceptionFns,
    );
    return StartFailbackLaunchResponse.fromJson(response);
  }

  /// Initiates a Job for terminating the EC2 resources associated with the
  /// specified Recovery Instances, and then will delete the Recovery Instances
  /// from the Elastic Disaster Recovery service.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  ///
  /// Parameter [recoveryInstanceIDs] :
  /// The IDs of the Recovery Instances that should be terminated.
  Future<TerminateRecoveryInstancesResponse> terminateRecoveryInstances({
    required List<String> recoveryInstanceIDs,
  }) async {
    final $payload = <String, dynamic>{
      'recoveryInstanceIDs': recoveryInstanceIDs,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/TerminateRecoveryInstances',
      exceptionFnMap: _exceptionFns,
    );
    return TerminateRecoveryInstancesResponse.fromJson(response);
  }

  /// Creates a new ReplicationConfigurationTemplate.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [bandwidthThrottling] :
  /// Configure bandwidth throttling for the outbound data transfer rate of the
  /// Source Server in Mbps.
  ///
  /// Parameter [ebsEncryption] :
  /// The type of EBS encryption to be used during replication.
  ///
  /// Parameter [pitPolicy] :
  /// The Point in time (PIT) policy to manage snapshots taken during
  /// replication.
  ///
  /// Parameter [replicationServersSecurityGroupsIDs] :
  /// The security group IDs that will be used by the replication server.
  ///
  /// Parameter [stagingAreaSubnetId] :
  /// The subnet to be used by the replication staging area.
  ///
  /// Parameter [stagingAreaTags] :
  /// A set of tags to be associated with all resources created in the
  /// replication staging area: EC2 replication server, EBS volumes, EBS
  /// snapshots, etc.
  ///
  /// Parameter [associateDefaultSecurityGroup] :
  /// Whether to associate the default Elastic Disaster Recovery Security group
  /// with the Replication Configuration Template.
  ///
  /// Parameter [autoReplicateNewDisks] :
  /// Whether to allow the AWS replication agent to automatically replicate
  /// newly added disks.
  ///
  /// Parameter [createPublicIP] :
  /// Whether to create a Public IP for the Recovery Instance by default.
  ///
  /// Parameter [dataPlaneRouting] :
  /// The data plane routing mechanism that will be used for replication.
  ///
  /// Parameter [defaultLargeStagingDiskType] :
  /// The Staging Disk EBS volume type to be used during replication.
  ///
  /// Parameter [ebsEncryptionKeyArn] :
  /// The ARN of the EBS encryption key to be used during replication.
  ///
  /// Parameter [internetProtocol] :
  /// Which version of the Internet Protocol to use for replication of data.
  /// (IPv4 or IPv6)
  ///
  /// Parameter [replicationServerInstanceType] :
  /// The instance type to be used for the replication server.
  ///
  /// Parameter [tags] :
  /// A set of tags to be associated with the Replication Configuration Template
  /// resource.
  ///
  /// Parameter [useDedicatedReplicationServer] :
  /// Whether to use a dedicated Replication Server in the replication staging
  /// area.
  Future<ReplicationConfigurationTemplate>
      createReplicationConfigurationTemplate({
    required int bandwidthThrottling,
    required ReplicationConfigurationEbsEncryption ebsEncryption,
    required List<PITPolicyRule> pitPolicy,
    required List<String> replicationServersSecurityGroupsIDs,
    required String stagingAreaSubnetId,
    required Map<String, String> stagingAreaTags,
    bool? associateDefaultSecurityGroup,
    bool? autoReplicateNewDisks,
    bool? createPublicIP,
    ReplicationConfigurationDataPlaneRouting? dataPlaneRouting,
    ReplicationConfigurationDefaultLargeStagingDiskType?
        defaultLargeStagingDiskType,
    String? ebsEncryptionKeyArn,
    InternetProtocol? internetProtocol,
    String? replicationServerInstanceType,
    Map<String, String>? tags,
    bool? useDedicatedReplicationServer,
  }) async {
    _s.validateNumRange(
      'bandwidthThrottling',
      bandwidthThrottling,
      0,
      1152921504606846976,
      isRequired: true,
    );
    final $payload = <String, dynamic>{
      'bandwidthThrottling': bandwidthThrottling,
      'ebsEncryption': ebsEncryption.value,
      'pitPolicy': pitPolicy,
      'replicationServersSecurityGroupsIDs':
          replicationServersSecurityGroupsIDs,
      'stagingAreaSubnetId': stagingAreaSubnetId,
      'stagingAreaTags': stagingAreaTags,
      if (associateDefaultSecurityGroup != null)
        'associateDefaultSecurityGroup': associateDefaultSecurityGroup,
      if (autoReplicateNewDisks != null)
        'autoReplicateNewDisks': autoReplicateNewDisks,
      if (createPublicIP != null) 'createPublicIP': createPublicIP,
      if (dataPlaneRouting != null) 'dataPlaneRouting': dataPlaneRouting.value,
      if (defaultLargeStagingDiskType != null)
        'defaultLargeStagingDiskType': defaultLargeStagingDiskType.value,
      if (ebsEncryptionKeyArn != null)
        'ebsEncryptionKeyArn': ebsEncryptionKeyArn,
      if (internetProtocol != null) 'internetProtocol': internetProtocol.value,
      if (replicationServerInstanceType != null)
        'replicationServerInstanceType': replicationServerInstanceType,
      if (tags != null) 'tags': tags,
      if (useDedicatedReplicationServer != null)
        'useDedicatedReplicationServer': useDedicatedReplicationServer,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/CreateReplicationConfigurationTemplate',
      exceptionFnMap: _exceptionFns,
    );
    return ReplicationConfigurationTemplate.fromJson(response);
  }

  /// Updates a ReplicationConfigurationTemplate by ID.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [replicationConfigurationTemplateID] :
  /// The Replication Configuration Template ID.
  ///
  /// Parameter [arn] :
  /// The Replication Configuration Template ARN.
  ///
  /// Parameter [associateDefaultSecurityGroup] :
  /// Whether to associate the default Elastic Disaster Recovery Security group
  /// with the Replication Configuration Template.
  ///
  /// Parameter [autoReplicateNewDisks] :
  /// Whether to allow the AWS replication agent to automatically replicate
  /// newly added disks.
  ///
  /// Parameter [bandwidthThrottling] :
  /// Configure bandwidth throttling for the outbound data transfer rate of the
  /// Source Server in Mbps.
  ///
  /// Parameter [createPublicIP] :
  /// Whether to create a Public IP for the Recovery Instance by default.
  ///
  /// Parameter [dataPlaneRouting] :
  /// The data plane routing mechanism that will be used for replication.
  ///
  /// Parameter [defaultLargeStagingDiskType] :
  /// The Staging Disk EBS volume type to be used during replication.
  ///
  /// Parameter [ebsEncryption] :
  /// The type of EBS encryption to be used during replication.
  ///
  /// Parameter [ebsEncryptionKeyArn] :
  /// The ARN of the EBS encryption key to be used during replication.
  ///
  /// Parameter [internetProtocol] :
  /// Which version of the Internet Protocol to use for replication of data.
  /// (IPv4 or IPv6)
  ///
  /// Parameter [pitPolicy] :
  /// The Point in time (PIT) policy to manage snapshots taken during
  /// replication.
  ///
  /// Parameter [replicationServerInstanceType] :
  /// The instance type to be used for the replication server.
  ///
  /// Parameter [replicationServersSecurityGroupsIDs] :
  /// The security group IDs that will be used by the replication server.
  ///
  /// Parameter [stagingAreaSubnetId] :
  /// The subnet to be used by the replication staging area.
  ///
  /// Parameter [stagingAreaTags] :
  /// A set of tags to be associated with all resources created in the
  /// replication staging area: EC2 replication server, EBS volumes, EBS
  /// snapshots, etc.
  ///
  /// Parameter [useDedicatedReplicationServer] :
  /// Whether to use a dedicated Replication Server in the replication staging
  /// area.
  Future<ReplicationConfigurationTemplate>
      updateReplicationConfigurationTemplate({
    required String replicationConfigurationTemplateID,
    String? arn,
    bool? associateDefaultSecurityGroup,
    bool? autoReplicateNewDisks,
    int? bandwidthThrottling,
    bool? createPublicIP,
    ReplicationConfigurationDataPlaneRouting? dataPlaneRouting,
    ReplicationConfigurationDefaultLargeStagingDiskType?
        defaultLargeStagingDiskType,
    ReplicationConfigurationEbsEncryption? ebsEncryption,
    String? ebsEncryptionKeyArn,
    InternetProtocol? internetProtocol,
    List<PITPolicyRule>? pitPolicy,
    String? replicationServerInstanceType,
    List<String>? replicationServersSecurityGroupsIDs,
    String? stagingAreaSubnetId,
    Map<String, String>? stagingAreaTags,
    bool? useDedicatedReplicationServer,
  }) async {
    _s.validateNumRange(
      'bandwidthThrottling',
      bandwidthThrottling,
      0,
      1152921504606846976,
    );
    final $payload = <String, dynamic>{
      'replicationConfigurationTemplateID': replicationConfigurationTemplateID,
      if (arn != null) 'arn': arn,
      if (associateDefaultSecurityGroup != null)
        'associateDefaultSecurityGroup': associateDefaultSecurityGroup,
      if (autoReplicateNewDisks != null)
        'autoReplicateNewDisks': autoReplicateNewDisks,
      if (bandwidthThrottling != null)
        'bandwidthThrottling': bandwidthThrottling,
      if (createPublicIP != null) 'createPublicIP': createPublicIP,
      if (dataPlaneRouting != null) 'dataPlaneRouting': dataPlaneRouting.value,
      if (defaultLargeStagingDiskType != null)
        'defaultLargeStagingDiskType': defaultLargeStagingDiskType.value,
      if (ebsEncryption != null) 'ebsEncryption': ebsEncryption.value,
      if (ebsEncryptionKeyArn != null)
        'ebsEncryptionKeyArn': ebsEncryptionKeyArn,
      if (internetProtocol != null) 'internetProtocol': internetProtocol.value,
      if (pitPolicy != null) 'pitPolicy': pitPolicy,
      if (replicationServerInstanceType != null)
        'replicationServerInstanceType': replicationServerInstanceType,
      if (replicationServersSecurityGroupsIDs != null)
        'replicationServersSecurityGroupsIDs':
            replicationServersSecurityGroupsIDs,
      if (stagingAreaSubnetId != null)
        'stagingAreaSubnetId': stagingAreaSubnetId,
      if (stagingAreaTags != null) 'stagingAreaTags': stagingAreaTags,
      if (useDedicatedReplicationServer != null)
        'useDedicatedReplicationServer': useDedicatedReplicationServer,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/UpdateReplicationConfigurationTemplate',
      exceptionFnMap: _exceptionFns,
    );
    return ReplicationConfigurationTemplate.fromJson(response);
  }

  /// Deletes a single Replication Configuration Template by ID
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  ///
  /// Parameter [replicationConfigurationTemplateID] :
  /// The ID of the Replication Configuration Template to be deleted.
  Future<void> deleteReplicationConfigurationTemplate({
    required String replicationConfigurationTemplateID,
  }) async {
    final $payload = <String, dynamic>{
      'replicationConfigurationTemplateID': replicationConfigurationTemplateID,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/DeleteReplicationConfigurationTemplate',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Lists all ReplicationConfigurationTemplates, filtered by Source Server
  /// IDs.
  ///
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [maxResults] :
  /// Maximum number of Replication Configuration Templates to retrieve.
  ///
  /// Parameter [nextToken] :
  /// The token of the next Replication Configuration Template to retrieve.
  ///
  /// Parameter [replicationConfigurationTemplateIDs] :
  /// The IDs of the Replication Configuration Templates to retrieve. An empty
  /// list means all Replication Configuration Templates.
  Future<DescribeReplicationConfigurationTemplatesResponse>
      describeReplicationConfigurationTemplates({
    int? maxResults,
    String? nextToken,
    List<String>? replicationConfigurationTemplateIDs,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1152921504606846976,
    );
    final $payload = <String, dynamic>{
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
      if (replicationConfigurationTemplateIDs != null)
        'replicationConfigurationTemplateIDs':
            replicationConfigurationTemplateIDs,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/DescribeReplicationConfigurationTemplates',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeReplicationConfigurationTemplatesResponse.fromJson(response);
  }

  /// Create a new Source Network resource for a provided VPC ID.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [originAccountID] :
  /// Account containing the VPC to protect.
  ///
  /// Parameter [originRegion] :
  /// Region containing the VPC to protect.
  ///
  /// Parameter [vpcID] :
  /// Which VPC ID to protect.
  ///
  /// Parameter [tags] :
  /// A set of tags to be associated with the Source Network resource.
  Future<CreateSourceNetworkResponse> createSourceNetwork({
    required String originAccountID,
    required String originRegion,
    required String vpcID,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'originAccountID': originAccountID,
      'originRegion': originRegion,
      'vpcID': vpcID,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/CreateSourceNetwork',
      exceptionFnMap: _exceptionFns,
    );
    return CreateSourceNetworkResponse.fromJson(response);
  }

  /// Delete Source Network resource.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  ///
  /// Parameter [sourceNetworkID] :
  /// ID of the Source Network to delete.
  Future<void> deleteSourceNetwork({
    required String sourceNetworkID,
  }) async {
    final $payload = <String, dynamic>{
      'sourceNetworkID': sourceNetworkID,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/DeleteSourceNetwork',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Lists all Source Networks or multiple Source Networks filtered by ID.
  ///
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [filters] :
  /// A set of filters by which to return Source Networks.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of Source Networks to retrieve.
  ///
  /// Parameter [nextToken] :
  /// The token of the next Source Networks to retrieve.
  Future<DescribeSourceNetworksResponse> describeSourceNetworks({
    DescribeSourceNetworksRequestFilters? filters,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1152921504606846976,
    );
    final $payload = <String, dynamic>{
      if (filters != null) 'filters': filters,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/DescribeSourceNetworks',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeSourceNetworksResponse.fromJson(response);
  }

  /// Associate a Source Network to an existing CloudFormation Stack and modify
  /// launch templates to use this network. Can be used for reverting to
  /// previously deployed CloudFormation stacks.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [cfnStackName] :
  /// CloudFormation template to associate with a Source Network.
  ///
  /// Parameter [sourceNetworkID] :
  /// The Source Network ID to associate with CloudFormation template.
  Future<AssociateSourceNetworkStackResponse> associateSourceNetworkStack({
    required String cfnStackName,
    required String sourceNetworkID,
  }) async {
    final $payload = <String, dynamic>{
      'cfnStackName': cfnStackName,
      'sourceNetworkID': sourceNetworkID,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/AssociateSourceNetworkStack',
      exceptionFnMap: _exceptionFns,
    );
    return AssociateSourceNetworkStackResponse.fromJson(response);
  }

  /// Export the Source Network CloudFormation template to an S3 bucket.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [sourceNetworkID] :
  /// The Source Network ID to export its CloudFormation template to an S3
  /// bucket.
  Future<ExportSourceNetworkCfnTemplateResponse>
      exportSourceNetworkCfnTemplate({
    required String sourceNetworkID,
  }) async {
    final $payload = <String, dynamic>{
      'sourceNetworkID': sourceNetworkID,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/ExportSourceNetworkCfnTemplate',
      exceptionFnMap: _exceptionFns,
    );
    return ExportSourceNetworkCfnTemplateResponse.fromJson(response);
  }

  /// Starts replication for a Source Network. This action would make the Source
  /// Network protected.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  ///
  /// Parameter [sourceNetworkID] :
  /// ID of the Source Network to replicate.
  Future<StartSourceNetworkReplicationResponse> startSourceNetworkReplication({
    required String sourceNetworkID,
  }) async {
    final $payload = <String, dynamic>{
      'sourceNetworkID': sourceNetworkID,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/StartSourceNetworkReplication',
      exceptionFnMap: _exceptionFns,
    );
    return StartSourceNetworkReplicationResponse.fromJson(response);
  }

  /// Stops replication for a Source Network. This action would make the Source
  /// Network unprotected.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [sourceNetworkID] :
  /// ID of the Source Network to stop replication.
  Future<StopSourceNetworkReplicationResponse> stopSourceNetworkReplication({
    required String sourceNetworkID,
  }) async {
    final $payload = <String, dynamic>{
      'sourceNetworkID': sourceNetworkID,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/StopSourceNetworkReplication',
      exceptionFnMap: _exceptionFns,
    );
    return StopSourceNetworkReplicationResponse.fromJson(response);
  }

  /// Deploy VPC for the specified Source Network and modify launch templates to
  /// use this network. The VPC will be deployed using a dedicated
  /// CloudFormation stack.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [sourceNetworks] :
  /// The Source Networks that we want to start a Recovery Job for.
  ///
  /// Parameter [deployAsNew] :
  /// Don't update existing CloudFormation Stack, recover the network using a
  /// new stack.
  ///
  /// Parameter [tags] :
  /// The tags to be associated with the Source Network recovery Job.
  Future<StartSourceNetworkRecoveryResponse> startSourceNetworkRecovery({
    required List<StartSourceNetworkRecoveryRequestNetworkEntry> sourceNetworks,
    bool? deployAsNew,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'sourceNetworks': sourceNetworks,
      if (deployAsNew != null) 'deployAsNew': deployAsNew,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/StartSourceNetworkRecovery',
      exceptionFnMap: _exceptionFns,
    );
    return StartSourceNetworkRecoveryResponse.fromJson(response);
  }

  /// Deletes a single Source Server by ID. The Source Server must be
  /// disconnected first.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  ///
  /// Parameter [sourceServerID] :
  /// The ID of the Source Server to be deleted.
  Future<void> deleteSourceServer({
    required String sourceServerID,
  }) async {
    final $payload = <String, dynamic>{
      'sourceServerID': sourceServerID,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/DeleteSourceServer',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Lists all Source Servers or multiple Source Servers filtered by ID.
  ///
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [filters] :
  /// A set of filters by which to return Source Servers.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of Source Servers to retrieve.
  ///
  /// Parameter [nextToken] :
  /// The token of the next Source Server to retrieve.
  Future<DescribeSourceServersResponse> describeSourceServers({
    DescribeSourceServersRequestFilters? filters,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1152921504606846976,
    );
    final $payload = <String, dynamic>{
      if (filters != null) 'filters': filters,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/DescribeSourceServers',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeSourceServersResponse.fromJson(response);
  }

  /// Lists all Recovery Snapshots for a single Source Server.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [sourceServerID] :
  /// Filter Recovery Snapshots by Source Server ID.
  ///
  /// Parameter [filters] :
  /// A set of filters by which to return Recovery Snapshots.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of Recovery Snapshots to retrieve.
  ///
  /// Parameter [nextToken] :
  /// The token of the next Recovery Snapshot to retrieve.
  ///
  /// Parameter [order] :
  /// The sorted ordering by which to return Recovery Snapshots.
  Future<DescribeRecoverySnapshotsResponse> describeRecoverySnapshots({
    required String sourceServerID,
    DescribeRecoverySnapshotsRequestFilters? filters,
    int? maxResults,
    String? nextToken,
    RecoverySnapshotsOrder? order,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1152921504606846976,
    );
    final $payload = <String, dynamic>{
      'sourceServerID': sourceServerID,
      if (filters != null) 'filters': filters,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
      if (order != null) 'order': order.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/DescribeRecoverySnapshots',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeRecoverySnapshotsResponse.fromJson(response);
  }

  /// Disconnects a specific Source Server from Elastic Disaster Recovery. Data
  /// replication is stopped immediately. All AWS resources created by Elastic
  /// Disaster Recovery for enabling the replication of the Source Server will
  /// be terminated / deleted within 90 minutes. You cannot disconnect a Source
  /// Server if it has a Recovery Instance. If the agent on the Source Server
  /// has not been prevented from communicating with the Elastic Disaster
  /// Recovery service, then it will receive a command to uninstall itself
  /// (within approximately 10 minutes). The following properties of the
  /// SourceServer will be changed immediately:
  /// dataReplicationInfo.dataReplicationState will be set to DISCONNECTED; The
  /// totalStorageBytes property for each of dataReplicationInfo.replicatedDisks
  /// will be set to zero; dataReplicationInfo.lagDuration and
  /// dataReplicationInfo.lagDuration will be nullified.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  ///
  /// Parameter [sourceServerID] :
  /// The ID of the Source Server to disconnect.
  Future<SourceServer> disconnectSourceServer({
    required String sourceServerID,
  }) async {
    final $payload = <String, dynamic>{
      'sourceServerID': sourceServerID,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/DisconnectSourceServer',
      exceptionFnMap: _exceptionFns,
    );
    return SourceServer.fromJson(response);
  }

  /// Gets a LaunchConfiguration, filtered by Source Server IDs.
  ///
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  ///
  /// Parameter [sourceServerID] :
  /// The ID of the Source Server that we want to retrieve a Launch
  /// Configuration for.
  Future<LaunchConfiguration> getLaunchConfiguration({
    required String sourceServerID,
  }) async {
    final $payload = <String, dynamic>{
      'sourceServerID': sourceServerID,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/GetLaunchConfiguration',
      exceptionFnMap: _exceptionFns,
    );
    return LaunchConfiguration.fromJson(response);
  }

  /// Gets a ReplicationConfiguration, filtered by Source Server ID.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  ///
  /// Parameter [sourceServerID] :
  /// The ID of the Source Serve for this Replication Configuration.r
  Future<ReplicationConfiguration> getReplicationConfiguration({
    required String sourceServerID,
  }) async {
    final $payload = <String, dynamic>{
      'sourceServerID': sourceServerID,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/GetReplicationConfiguration',
      exceptionFnMap: _exceptionFns,
    );
    return ReplicationConfiguration.fromJson(response);
  }

  /// WARNING: RetryDataReplication is deprecated. Causes the data replication
  /// initiation sequence to begin immediately upon next Handshake for the
  /// specified Source Server ID, regardless of when the previous initiation
  /// started. This command will work only if the Source Server is stalled or is
  /// in a DISCONNECTED or STOPPED state.
  ///
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [sourceServerID] :
  /// The ID of the Source Server whose data replication should be retried.
  Future<SourceServer> retryDataReplication({
    required String sourceServerID,
  }) async {
    final $payload = <String, dynamic>{
      'sourceServerID': sourceServerID,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/RetryDataReplication',
      exceptionFnMap: _exceptionFns,
    );
    return SourceServer.fromJson(response);
  }

  /// Starts replication for a stopped Source Server. This action would make the
  /// Source Server protected again and restart billing for it.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  ///
  /// Parameter [sourceServerID] :
  /// The ID of the Source Server to start replication for.
  Future<StartReplicationResponse> startReplication({
    required String sourceServerID,
  }) async {
    final $payload = <String, dynamic>{
      'sourceServerID': sourceServerID,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/StartReplication',
      exceptionFnMap: _exceptionFns,
    );
    return StartReplicationResponse.fromJson(response);
  }

  /// Stops replication for a Source Server. This action would make the Source
  /// Server unprotected, delete its existing snapshots and stop billing for it.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  ///
  /// Parameter [sourceServerID] :
  /// The ID of the Source Server to stop replication for.
  Future<StopReplicationResponse> stopReplication({
    required String sourceServerID,
  }) async {
    final $payload = <String, dynamic>{
      'sourceServerID': sourceServerID,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/StopReplication',
      exceptionFnMap: _exceptionFns,
    );
    return StopReplicationResponse.fromJson(response);
  }

  /// Updates a LaunchConfiguration by Source Server ID.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [sourceServerID] :
  /// The ID of the Source Server that we want to retrieve a Launch
  /// Configuration for.
  ///
  /// Parameter [copyPrivateIp] :
  /// Whether we should copy the Private IP of the Source Server to the Recovery
  /// Instance.
  ///
  /// Parameter [copyTags] :
  /// Whether we want to copy the tags of the Source Server to the EC2 machine
  /// of the Recovery Instance.
  ///
  /// Parameter [launchDisposition] :
  /// The state of the Recovery Instance in EC2 after the recovery operation.
  ///
  /// Parameter [launchIntoInstanceProperties] :
  /// Launch into existing instance properties.
  ///
  /// Parameter [licensing] :
  /// The licensing configuration to be used for this launch configuration.
  ///
  /// Parameter [name] :
  /// The name of the launch configuration.
  ///
  /// Parameter [postLaunchEnabled] :
  /// Whether we want to enable post-launch actions for the Source Server.
  ///
  /// Parameter [recoveryMode] :
  /// Recovery mode.
  ///
  /// Parameter [targetInstanceTypeRightSizingMethod] :
  /// Whether Elastic Disaster Recovery should try to automatically choose the
  /// instance type that best matches the OS, CPU, and RAM of your Source
  /// Server.
  Future<LaunchConfiguration> updateLaunchConfiguration({
    required String sourceServerID,
    bool? copyPrivateIp,
    bool? copyTags,
    LaunchDisposition? launchDisposition,
    LaunchIntoInstanceProperties? launchIntoInstanceProperties,
    Licensing? licensing,
    String? name,
    bool? postLaunchEnabled,
    RecoveryMode? recoveryMode,
    TargetInstanceTypeRightSizingMethod? targetInstanceTypeRightSizingMethod,
  }) async {
    final $payload = <String, dynamic>{
      'sourceServerID': sourceServerID,
      if (copyPrivateIp != null) 'copyPrivateIp': copyPrivateIp,
      if (copyTags != null) 'copyTags': copyTags,
      if (launchDisposition != null)
        'launchDisposition': launchDisposition.value,
      if (launchIntoInstanceProperties != null)
        'launchIntoInstanceProperties': launchIntoInstanceProperties,
      if (licensing != null) 'licensing': licensing,
      if (name != null) 'name': name,
      if (postLaunchEnabled != null) 'postLaunchEnabled': postLaunchEnabled,
      if (recoveryMode != null) 'recoveryMode': recoveryMode.value,
      if (targetInstanceTypeRightSizingMethod != null)
        'targetInstanceTypeRightSizingMethod':
            targetInstanceTypeRightSizingMethod.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/UpdateLaunchConfiguration',
      exceptionFnMap: _exceptionFns,
    );
    return LaunchConfiguration.fromJson(response);
  }

  /// Allows you to update a ReplicationConfiguration by Source Server ID.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  /// May throw [ValidationException].
  ///
  /// Parameter [sourceServerID] :
  /// The ID of the Source Server for this Replication Configuration.
  ///
  /// Parameter [associateDefaultSecurityGroup] :
  /// Whether to associate the default Elastic Disaster Recovery Security group
  /// with the Replication Configuration.
  ///
  /// Parameter [autoReplicateNewDisks] :
  /// Whether to allow the AWS replication agent to automatically replicate
  /// newly added disks.
  ///
  /// Parameter [bandwidthThrottling] :
  /// Configure bandwidth throttling for the outbound data transfer rate of the
  /// Source Server in Mbps.
  ///
  /// Parameter [createPublicIP] :
  /// Whether to create a Public IP for the Recovery Instance by default.
  ///
  /// Parameter [dataPlaneRouting] :
  /// The data plane routing mechanism that will be used for replication.
  ///
  /// Parameter [defaultLargeStagingDiskType] :
  /// The Staging Disk EBS volume type to be used during replication.
  ///
  /// Parameter [ebsEncryption] :
  /// The type of EBS encryption to be used during replication.
  ///
  /// Parameter [ebsEncryptionKeyArn] :
  /// The ARN of the EBS encryption key to be used during replication.
  ///
  /// Parameter [internetProtocol] :
  /// Which version of the Internet Protocol to use for replication of data.
  /// (IPv4 or IPv6)
  ///
  /// Parameter [name] :
  /// The name of the Replication Configuration.
  ///
  /// Parameter [pitPolicy] :
  /// The Point in time (PIT) policy to manage snapshots taken during
  /// replication.
  ///
  /// Parameter [replicatedDisks] :
  /// The configuration of the disks of the Source Server to be replicated.
  ///
  /// Parameter [replicationServerInstanceType] :
  /// The instance type to be used for the replication server.
  ///
  /// Parameter [replicationServersSecurityGroupsIDs] :
  /// The security group IDs that will be used by the replication server.
  ///
  /// Parameter [stagingAreaSubnetId] :
  /// The subnet to be used by the replication staging area.
  ///
  /// Parameter [stagingAreaTags] :
  /// A set of tags to be associated with all resources created in the
  /// replication staging area: EC2 replication server, EBS volumes, EBS
  /// snapshots, etc.
  ///
  /// Parameter [useDedicatedReplicationServer] :
  /// Whether to use a dedicated Replication Server in the replication staging
  /// area.
  Future<ReplicationConfiguration> updateReplicationConfiguration({
    required String sourceServerID,
    bool? associateDefaultSecurityGroup,
    bool? autoReplicateNewDisks,
    int? bandwidthThrottling,
    bool? createPublicIP,
    ReplicationConfigurationDataPlaneRouting? dataPlaneRouting,
    ReplicationConfigurationDefaultLargeStagingDiskType?
        defaultLargeStagingDiskType,
    ReplicationConfigurationEbsEncryption? ebsEncryption,
    String? ebsEncryptionKeyArn,
    InternetProtocol? internetProtocol,
    String? name,
    List<PITPolicyRule>? pitPolicy,
    List<ReplicationConfigurationReplicatedDisk>? replicatedDisks,
    String? replicationServerInstanceType,
    List<String>? replicationServersSecurityGroupsIDs,
    String? stagingAreaSubnetId,
    Map<String, String>? stagingAreaTags,
    bool? useDedicatedReplicationServer,
  }) async {
    _s.validateNumRange(
      'bandwidthThrottling',
      bandwidthThrottling,
      0,
      1152921504606846976,
    );
    final $payload = <String, dynamic>{
      'sourceServerID': sourceServerID,
      if (associateDefaultSecurityGroup != null)
        'associateDefaultSecurityGroup': associateDefaultSecurityGroup,
      if (autoReplicateNewDisks != null)
        'autoReplicateNewDisks': autoReplicateNewDisks,
      if (bandwidthThrottling != null)
        'bandwidthThrottling': bandwidthThrottling,
      if (createPublicIP != null) 'createPublicIP': createPublicIP,
      if (dataPlaneRouting != null) 'dataPlaneRouting': dataPlaneRouting.value,
      if (defaultLargeStagingDiskType != null)
        'defaultLargeStagingDiskType': defaultLargeStagingDiskType.value,
      if (ebsEncryption != null) 'ebsEncryption': ebsEncryption.value,
      if (ebsEncryptionKeyArn != null)
        'ebsEncryptionKeyArn': ebsEncryptionKeyArn,
      if (internetProtocol != null) 'internetProtocol': internetProtocol.value,
      if (name != null) 'name': name,
      if (pitPolicy != null) 'pitPolicy': pitPolicy,
      if (replicatedDisks != null) 'replicatedDisks': replicatedDisks,
      if (replicationServerInstanceType != null)
        'replicationServerInstanceType': replicationServerInstanceType,
      if (replicationServersSecurityGroupsIDs != null)
        'replicationServersSecurityGroupsIDs':
            replicationServersSecurityGroupsIDs,
      if (stagingAreaSubnetId != null)
        'stagingAreaSubnetId': stagingAreaSubnetId,
      if (stagingAreaTags != null) 'stagingAreaTags': stagingAreaTags,
      if (useDedicatedReplicationServer != null)
        'useDedicatedReplicationServer': useDedicatedReplicationServer,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/UpdateReplicationConfiguration',
      exceptionFnMap: _exceptionFns,
    );
    return ReplicationConfiguration.fromJson(response);
  }

  /// Launches Recovery Instances for the specified Source Servers. For each
  /// Source Server you may choose a point in time snapshot to launch from, or
  /// use an on demand snapshot.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [UninitializedAccountException].
  ///
  /// Parameter [sourceServers] :
  /// The Source Servers that we want to start a Recovery Job for.
  ///
  /// Parameter [isDrill] :
  /// Whether this Source Server Recovery operation is a drill or not.
  ///
  /// Parameter [tags] :
  /// The tags to be associated with the Recovery Job.
  Future<StartRecoveryResponse> startRecovery({
    required List<StartRecoveryRequestSourceServer> sourceServers,
    bool? isDrill,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'sourceServers': sourceServers,
      if (isDrill != null) 'isDrill': isDrill,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/StartRecovery',
      exceptionFnMap: _exceptionFns,
    );
    return StartRecoveryResponse.fromJson(response);
  }
}

/// @nodoc
class CreateExtendedSourceServerResponse {
  /// Created extended source server.
  final SourceServer? sourceServer;

  CreateExtendedSourceServerResponse({
    this.sourceServer,
  });

  factory CreateExtendedSourceServerResponse.fromJson(
      Map<String, dynamic> json) {
    return CreateExtendedSourceServerResponse(
      sourceServer: json['sourceServer'] != null
          ? SourceServer.fromJson(json['sourceServer'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final sourceServer = this.sourceServer;
    return {
      if (sourceServer != null) 'sourceServer': sourceServer,
    };
  }
}

/// @nodoc
class DeleteLaunchActionResponse {
  DeleteLaunchActionResponse();

  factory DeleteLaunchActionResponse.fromJson(Map<String, dynamic> _) {
    return DeleteLaunchActionResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class InitializeServiceResponse {
  InitializeServiceResponse();

  factory InitializeServiceResponse.fromJson(Map<String, dynamic> _) {
    return InitializeServiceResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class ListExtensibleSourceServersResponse {
  /// A list of source servers on a staging Account that are extensible.
  final List<StagingSourceServer>? items;

  /// The token of the next extensible source server to retrieve.
  final String? nextToken;

  ListExtensibleSourceServersResponse({
    this.items,
    this.nextToken,
  });

  factory ListExtensibleSourceServersResponse.fromJson(
      Map<String, dynamic> json) {
    return ListExtensibleSourceServersResponse(
      items: (json['items'] as List?)
          ?.nonNulls
          .map((e) => StagingSourceServer.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'items': items,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListLaunchActionsResponse {
  /// List of resource launch actions.
  final List<LaunchAction>? items;

  /// Next token returned when listing resource launch actions.
  final String? nextToken;

  ListLaunchActionsResponse({
    this.items,
    this.nextToken,
  });

  factory ListLaunchActionsResponse.fromJson(Map<String, dynamic> json) {
    return ListLaunchActionsResponse(
      items: (json['items'] as List?)
          ?.nonNulls
          .map((e) => LaunchAction.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'items': items,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListStagingAccountsResponse {
  /// An array of staging AWS Accounts.
  final List<Account>? accounts;

  /// The token of the next staging Account to retrieve.
  final String? nextToken;

  ListStagingAccountsResponse({
    this.accounts,
    this.nextToken,
  });

  factory ListStagingAccountsResponse.fromJson(Map<String, dynamic> json) {
    return ListStagingAccountsResponse(
      accounts: (json['accounts'] as List?)
          ?.nonNulls
          .map((e) => Account.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accounts = this.accounts;
    final nextToken = this.nextToken;
    return {
      if (accounts != null) 'accounts': accounts,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListTagsForResourceResponse {
  /// The tags of the requested resource.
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
class PutLaunchActionResponse {
  /// Launch action code.
  final String? actionCode;
  final String? actionId;
  final String? actionVersion;

  /// Whether the launch action is active.
  final bool? active;
  final LaunchActionCategory? category;
  final String? description;
  final String? name;

  /// Whether the launch will not be marked as failed if this action fails.
  final bool? optional;
  final int? order;
  final Map<String, LaunchActionParameter>? parameters;
  final String? resourceId;

  /// Launch action type.
  final LaunchActionType? type;

  PutLaunchActionResponse({
    this.actionCode,
    this.actionId,
    this.actionVersion,
    this.active,
    this.category,
    this.description,
    this.name,
    this.optional,
    this.order,
    this.parameters,
    this.resourceId,
    this.type,
  });

  factory PutLaunchActionResponse.fromJson(Map<String, dynamic> json) {
    return PutLaunchActionResponse(
      actionCode: json['actionCode'] as String?,
      actionId: json['actionId'] as String?,
      actionVersion: json['actionVersion'] as String?,
      active: json['active'] as bool?,
      category:
          (json['category'] as String?)?.let(LaunchActionCategory.fromString),
      description: json['description'] as String?,
      name: json['name'] as String?,
      optional: json['optional'] as bool?,
      order: json['order'] as int?,
      parameters: (json['parameters'] as Map<String, dynamic>?)?.map((k, e) =>
          MapEntry(
              k, LaunchActionParameter.fromJson(e as Map<String, dynamic>))),
      resourceId: json['resourceId'] as String?,
      type: (json['type'] as String?)?.let(LaunchActionType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final actionCode = this.actionCode;
    final actionId = this.actionId;
    final actionVersion = this.actionVersion;
    final active = this.active;
    final category = this.category;
    final description = this.description;
    final name = this.name;
    final optional = this.optional;
    final order = this.order;
    final parameters = this.parameters;
    final resourceId = this.resourceId;
    final type = this.type;
    return {
      if (actionCode != null) 'actionCode': actionCode,
      if (actionId != null) 'actionId': actionId,
      if (actionVersion != null) 'actionVersion': actionVersion,
      if (active != null) 'active': active,
      if (category != null) 'category': category.value,
      if (description != null) 'description': description,
      if (name != null) 'name': name,
      if (optional != null) 'optional': optional,
      if (order != null) 'order': order,
      if (parameters != null) 'parameters': parameters,
      if (resourceId != null) 'resourceId': resourceId,
      if (type != null) 'type': type.value,
    };
  }
}

/// @nodoc
class DeleteJobResponse {
  DeleteJobResponse();

  factory DeleteJobResponse.fromJson(Map<String, dynamic> _) {
    return DeleteJobResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DescribeJobsResponse {
  /// An array of Jobs.
  final List<Job>? items;

  /// The token of the next Job to retrieve.
  final String? nextToken;

  DescribeJobsResponse({
    this.items,
    this.nextToken,
  });

  factory DescribeJobsResponse.fromJson(Map<String, dynamic> json) {
    return DescribeJobsResponse(
      items: (json['items'] as List?)
          ?.nonNulls
          .map((e) => Job.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'items': items,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeJobLogItemsResponse {
  /// An array of Job log items.
  final List<JobLog>? items;

  /// The token of the next Job log items to retrieve.
  final String? nextToken;

  DescribeJobLogItemsResponse({
    this.items,
    this.nextToken,
  });

  factory DescribeJobLogItemsResponse.fromJson(Map<String, dynamic> json) {
    return DescribeJobLogItemsResponse(
      items: (json['items'] as List?)
          ?.nonNulls
          .map((e) => JobLog.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'items': items,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class CreateLaunchConfigurationTemplateResponse {
  /// Created Launch Configuration Template.
  final LaunchConfigurationTemplate? launchConfigurationTemplate;

  CreateLaunchConfigurationTemplateResponse({
    this.launchConfigurationTemplate,
  });

  factory CreateLaunchConfigurationTemplateResponse.fromJson(
      Map<String, dynamic> json) {
    return CreateLaunchConfigurationTemplateResponse(
      launchConfigurationTemplate: json['launchConfigurationTemplate'] != null
          ? LaunchConfigurationTemplate.fromJson(
              json['launchConfigurationTemplate'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final launchConfigurationTemplate = this.launchConfigurationTemplate;
    return {
      if (launchConfigurationTemplate != null)
        'launchConfigurationTemplate': launchConfigurationTemplate,
    };
  }
}

/// @nodoc
class UpdateLaunchConfigurationTemplateResponse {
  /// Updated Launch Configuration Template.
  final LaunchConfigurationTemplate? launchConfigurationTemplate;

  UpdateLaunchConfigurationTemplateResponse({
    this.launchConfigurationTemplate,
  });

  factory UpdateLaunchConfigurationTemplateResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdateLaunchConfigurationTemplateResponse(
      launchConfigurationTemplate: json['launchConfigurationTemplate'] != null
          ? LaunchConfigurationTemplate.fromJson(
              json['launchConfigurationTemplate'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final launchConfigurationTemplate = this.launchConfigurationTemplate;
    return {
      if (launchConfigurationTemplate != null)
        'launchConfigurationTemplate': launchConfigurationTemplate,
    };
  }
}

/// @nodoc
class DeleteLaunchConfigurationTemplateResponse {
  DeleteLaunchConfigurationTemplateResponse();

  factory DeleteLaunchConfigurationTemplateResponse.fromJson(
      Map<String, dynamic> _) {
    return DeleteLaunchConfigurationTemplateResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DescribeLaunchConfigurationTemplatesResponse {
  /// List of items returned by DescribeLaunchConfigurationTemplates.
  final List<LaunchConfigurationTemplate>? items;

  /// The token of the next Launch Configuration Template to retrieve.
  final String? nextToken;

  DescribeLaunchConfigurationTemplatesResponse({
    this.items,
    this.nextToken,
  });

  factory DescribeLaunchConfigurationTemplatesResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeLaunchConfigurationTemplatesResponse(
      items: (json['items'] as List?)
          ?.nonNulls
          .map((e) =>
              LaunchConfigurationTemplate.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'items': items,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeRecoveryInstancesResponse {
  /// An array of Recovery Instances.
  final List<RecoveryInstance>? items;

  /// The token of the next Recovery Instance to retrieve.
  final String? nextToken;

  DescribeRecoveryInstancesResponse({
    this.items,
    this.nextToken,
  });

  factory DescribeRecoveryInstancesResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeRecoveryInstancesResponse(
      items: (json['items'] as List?)
          ?.nonNulls
          .map((e) => RecoveryInstance.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'items': items,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class GetFailbackReplicationConfigurationResponse {
  /// The ID of the Recovery Instance.
  final String recoveryInstanceID;

  /// Configure bandwidth throttling for the outbound data transfer rate of the
  /// Recovery Instance in Mbps.
  final int? bandwidthThrottling;

  /// Which version of the Internet Protocol to use for replication of data. (IPv4
  /// or IPv6)
  final InternetProtocol? internetProtocol;

  /// The name of the Failback Replication Configuration.
  final String? name;

  /// Whether to use Private IP for the failback replication of the Recovery
  /// Instance.
  final bool? usePrivateIP;

  GetFailbackReplicationConfigurationResponse({
    required this.recoveryInstanceID,
    this.bandwidthThrottling,
    this.internetProtocol,
    this.name,
    this.usePrivateIP,
  });

  factory GetFailbackReplicationConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return GetFailbackReplicationConfigurationResponse(
      recoveryInstanceID: (json['recoveryInstanceID'] as String?) ?? '',
      bandwidthThrottling: json['bandwidthThrottling'] as int?,
      internetProtocol: (json['internetProtocol'] as String?)
          ?.let(InternetProtocol.fromString),
      name: json['name'] as String?,
      usePrivateIP: json['usePrivateIP'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final recoveryInstanceID = this.recoveryInstanceID;
    final bandwidthThrottling = this.bandwidthThrottling;
    final internetProtocol = this.internetProtocol;
    final name = this.name;
    final usePrivateIP = this.usePrivateIP;
    return {
      'recoveryInstanceID': recoveryInstanceID,
      if (bandwidthThrottling != null)
        'bandwidthThrottling': bandwidthThrottling,
      if (internetProtocol != null) 'internetProtocol': internetProtocol.value,
      if (name != null) 'name': name,
      if (usePrivateIP != null) 'usePrivateIP': usePrivateIP,
    };
  }
}

/// @nodoc
class ReverseReplicationResponse {
  /// ARN of created SourceServer.
  final String? reversedDirectionSourceServerArn;

  ReverseReplicationResponse({
    this.reversedDirectionSourceServerArn,
  });

  factory ReverseReplicationResponse.fromJson(Map<String, dynamic> json) {
    return ReverseReplicationResponse(
      reversedDirectionSourceServerArn:
          json['reversedDirectionSourceServerArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final reversedDirectionSourceServerArn =
        this.reversedDirectionSourceServerArn;
    return {
      if (reversedDirectionSourceServerArn != null)
        'reversedDirectionSourceServerArn': reversedDirectionSourceServerArn,
    };
  }
}

/// @nodoc
class StartFailbackLaunchResponse {
  /// The failback launch Job.
  final Job? job;

  StartFailbackLaunchResponse({
    this.job,
  });

  factory StartFailbackLaunchResponse.fromJson(Map<String, dynamic> json) {
    return StartFailbackLaunchResponse(
      job: json['job'] != null
          ? Job.fromJson(json['job'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final job = this.job;
    return {
      if (job != null) 'job': job,
    };
  }
}

/// @nodoc
class TerminateRecoveryInstancesResponse {
  /// The Job for terminating the Recovery Instances.
  final Job? job;

  TerminateRecoveryInstancesResponse({
    this.job,
  });

  factory TerminateRecoveryInstancesResponse.fromJson(
      Map<String, dynamic> json) {
    return TerminateRecoveryInstancesResponse(
      job: json['job'] != null
          ? Job.fromJson(json['job'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final job = this.job;
    return {
      if (job != null) 'job': job,
    };
  }
}

/// @nodoc
class ReplicationConfigurationTemplate {
  /// The Replication Configuration Template ID.
  final String replicationConfigurationTemplateID;

  /// The Replication Configuration Template ARN.
  final String? arn;

  /// Whether to associate the default Elastic Disaster Recovery Security group
  /// with the Replication Configuration Template.
  final bool? associateDefaultSecurityGroup;

  /// Whether to allow the AWS replication agent to automatically replicate newly
  /// added disks.
  final bool? autoReplicateNewDisks;

  /// Configure bandwidth throttling for the outbound data transfer rate of the
  /// Source Server in Mbps.
  final int? bandwidthThrottling;

  /// Whether to create a Public IP for the Recovery Instance by default.
  final bool? createPublicIP;

  /// The data plane routing mechanism that will be used for replication.
  final ReplicationConfigurationDataPlaneRouting? dataPlaneRouting;

  /// The Staging Disk EBS volume type to be used during replication.
  final ReplicationConfigurationDefaultLargeStagingDiskType?
      defaultLargeStagingDiskType;

  /// The type of EBS encryption to be used during replication.
  final ReplicationConfigurationEbsEncryption? ebsEncryption;

  /// The ARN of the EBS encryption key to be used during replication.
  final String? ebsEncryptionKeyArn;

  /// Which version of the Internet Protocol to use for replication of data. (IPv4
  /// or IPv6)
  final InternetProtocol? internetProtocol;

  /// The Point in time (PIT) policy to manage snapshots taken during replication.
  final List<PITPolicyRule>? pitPolicy;

  /// The instance type to be used for the replication server.
  final String? replicationServerInstanceType;

  /// The security group IDs that will be used by the replication server.
  final List<String>? replicationServersSecurityGroupsIDs;

  /// The subnet to be used by the replication staging area.
  final String? stagingAreaSubnetId;

  /// A set of tags to be associated with all resources created in the replication
  /// staging area: EC2 replication server, EBS volumes, EBS snapshots, etc.
  final Map<String, String>? stagingAreaTags;

  /// A set of tags to be associated with the Replication Configuration Template
  /// resource.
  final Map<String, String>? tags;

  /// Whether to use a dedicated Replication Server in the replication staging
  /// area.
  final bool? useDedicatedReplicationServer;

  ReplicationConfigurationTemplate({
    required this.replicationConfigurationTemplateID,
    this.arn,
    this.associateDefaultSecurityGroup,
    this.autoReplicateNewDisks,
    this.bandwidthThrottling,
    this.createPublicIP,
    this.dataPlaneRouting,
    this.defaultLargeStagingDiskType,
    this.ebsEncryption,
    this.ebsEncryptionKeyArn,
    this.internetProtocol,
    this.pitPolicy,
    this.replicationServerInstanceType,
    this.replicationServersSecurityGroupsIDs,
    this.stagingAreaSubnetId,
    this.stagingAreaTags,
    this.tags,
    this.useDedicatedReplicationServer,
  });

  factory ReplicationConfigurationTemplate.fromJson(Map<String, dynamic> json) {
    return ReplicationConfigurationTemplate(
      replicationConfigurationTemplateID:
          (json['replicationConfigurationTemplateID'] as String?) ?? '',
      arn: json['arn'] as String?,
      associateDefaultSecurityGroup:
          json['associateDefaultSecurityGroup'] as bool?,
      autoReplicateNewDisks: json['autoReplicateNewDisks'] as bool?,
      bandwidthThrottling: json['bandwidthThrottling'] as int?,
      createPublicIP: json['createPublicIP'] as bool?,
      dataPlaneRouting: (json['dataPlaneRouting'] as String?)
          ?.let(ReplicationConfigurationDataPlaneRouting.fromString),
      defaultLargeStagingDiskType: (json['defaultLargeStagingDiskType']
              as String?)
          ?.let(ReplicationConfigurationDefaultLargeStagingDiskType.fromString),
      ebsEncryption: (json['ebsEncryption'] as String?)
          ?.let(ReplicationConfigurationEbsEncryption.fromString),
      ebsEncryptionKeyArn: json['ebsEncryptionKeyArn'] as String?,
      internetProtocol: (json['internetProtocol'] as String?)
          ?.let(InternetProtocol.fromString),
      pitPolicy: (json['pitPolicy'] as List?)
          ?.nonNulls
          .map((e) => PITPolicyRule.fromJson(e as Map<String, dynamic>))
          .toList(),
      replicationServerInstanceType:
          json['replicationServerInstanceType'] as String?,
      replicationServersSecurityGroupsIDs:
          (json['replicationServersSecurityGroupsIDs'] as List?)
              ?.nonNulls
              .map((e) => e as String)
              .toList(),
      stagingAreaSubnetId: json['stagingAreaSubnetId'] as String?,
      stagingAreaTags: (json['stagingAreaTags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      useDedicatedReplicationServer:
          json['useDedicatedReplicationServer'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final replicationConfigurationTemplateID =
        this.replicationConfigurationTemplateID;
    final arn = this.arn;
    final associateDefaultSecurityGroup = this.associateDefaultSecurityGroup;
    final autoReplicateNewDisks = this.autoReplicateNewDisks;
    final bandwidthThrottling = this.bandwidthThrottling;
    final createPublicIP = this.createPublicIP;
    final dataPlaneRouting = this.dataPlaneRouting;
    final defaultLargeStagingDiskType = this.defaultLargeStagingDiskType;
    final ebsEncryption = this.ebsEncryption;
    final ebsEncryptionKeyArn = this.ebsEncryptionKeyArn;
    final internetProtocol = this.internetProtocol;
    final pitPolicy = this.pitPolicy;
    final replicationServerInstanceType = this.replicationServerInstanceType;
    final replicationServersSecurityGroupsIDs =
        this.replicationServersSecurityGroupsIDs;
    final stagingAreaSubnetId = this.stagingAreaSubnetId;
    final stagingAreaTags = this.stagingAreaTags;
    final tags = this.tags;
    final useDedicatedReplicationServer = this.useDedicatedReplicationServer;
    return {
      'replicationConfigurationTemplateID': replicationConfigurationTemplateID,
      if (arn != null) 'arn': arn,
      if (associateDefaultSecurityGroup != null)
        'associateDefaultSecurityGroup': associateDefaultSecurityGroup,
      if (autoReplicateNewDisks != null)
        'autoReplicateNewDisks': autoReplicateNewDisks,
      if (bandwidthThrottling != null)
        'bandwidthThrottling': bandwidthThrottling,
      if (createPublicIP != null) 'createPublicIP': createPublicIP,
      if (dataPlaneRouting != null) 'dataPlaneRouting': dataPlaneRouting.value,
      if (defaultLargeStagingDiskType != null)
        'defaultLargeStagingDiskType': defaultLargeStagingDiskType.value,
      if (ebsEncryption != null) 'ebsEncryption': ebsEncryption.value,
      if (ebsEncryptionKeyArn != null)
        'ebsEncryptionKeyArn': ebsEncryptionKeyArn,
      if (internetProtocol != null) 'internetProtocol': internetProtocol.value,
      if (pitPolicy != null) 'pitPolicy': pitPolicy,
      if (replicationServerInstanceType != null)
        'replicationServerInstanceType': replicationServerInstanceType,
      if (replicationServersSecurityGroupsIDs != null)
        'replicationServersSecurityGroupsIDs':
            replicationServersSecurityGroupsIDs,
      if (stagingAreaSubnetId != null)
        'stagingAreaSubnetId': stagingAreaSubnetId,
      if (stagingAreaTags != null) 'stagingAreaTags': stagingAreaTags,
      if (tags != null) 'tags': tags,
      if (useDedicatedReplicationServer != null)
        'useDedicatedReplicationServer': useDedicatedReplicationServer,
    };
  }
}

/// @nodoc
class DeleteReplicationConfigurationTemplateResponse {
  DeleteReplicationConfigurationTemplateResponse();

  factory DeleteReplicationConfigurationTemplateResponse.fromJson(
      Map<String, dynamic> _) {
    return DeleteReplicationConfigurationTemplateResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DescribeReplicationConfigurationTemplatesResponse {
  /// An array of Replication Configuration Templates.
  final List<ReplicationConfigurationTemplate>? items;

  /// The token of the next Replication Configuration Template to retrieve.
  final String? nextToken;

  DescribeReplicationConfigurationTemplatesResponse({
    this.items,
    this.nextToken,
  });

  factory DescribeReplicationConfigurationTemplatesResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeReplicationConfigurationTemplatesResponse(
      items: (json['items'] as List?)
          ?.nonNulls
          .map((e) => ReplicationConfigurationTemplate.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'items': items,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class CreateSourceNetworkResponse {
  /// ID of the created Source Network.
  final String? sourceNetworkID;

  CreateSourceNetworkResponse({
    this.sourceNetworkID,
  });

  factory CreateSourceNetworkResponse.fromJson(Map<String, dynamic> json) {
    return CreateSourceNetworkResponse(
      sourceNetworkID: json['sourceNetworkID'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final sourceNetworkID = this.sourceNetworkID;
    return {
      if (sourceNetworkID != null) 'sourceNetworkID': sourceNetworkID,
    };
  }
}

/// @nodoc
class DeleteSourceNetworkResponse {
  DeleteSourceNetworkResponse();

  factory DeleteSourceNetworkResponse.fromJson(Map<String, dynamic> _) {
    return DeleteSourceNetworkResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DescribeSourceNetworksResponse {
  /// An array of Source Networks.
  final List<SourceNetwork>? items;

  /// The token of the next Source Networks to retrieve.
  final String? nextToken;

  DescribeSourceNetworksResponse({
    this.items,
    this.nextToken,
  });

  factory DescribeSourceNetworksResponse.fromJson(Map<String, dynamic> json) {
    return DescribeSourceNetworksResponse(
      items: (json['items'] as List?)
          ?.nonNulls
          .map((e) => SourceNetwork.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'items': items,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class AssociateSourceNetworkStackResponse {
  /// The Source Network association Job.
  final Job? job;

  AssociateSourceNetworkStackResponse({
    this.job,
  });

  factory AssociateSourceNetworkStackResponse.fromJson(
      Map<String, dynamic> json) {
    return AssociateSourceNetworkStackResponse(
      job: json['job'] != null
          ? Job.fromJson(json['job'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final job = this.job;
    return {
      if (job != null) 'job': job,
    };
  }
}

/// @nodoc
class ExportSourceNetworkCfnTemplateResponse {
  /// S3 bucket URL where the Source Network CloudFormation template was exported
  /// to.
  final String? s3DestinationUrl;

  ExportSourceNetworkCfnTemplateResponse({
    this.s3DestinationUrl,
  });

  factory ExportSourceNetworkCfnTemplateResponse.fromJson(
      Map<String, dynamic> json) {
    return ExportSourceNetworkCfnTemplateResponse(
      s3DestinationUrl: json['s3DestinationUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final s3DestinationUrl = this.s3DestinationUrl;
    return {
      if (s3DestinationUrl != null) 's3DestinationUrl': s3DestinationUrl,
    };
  }
}

/// @nodoc
class StartSourceNetworkReplicationResponse {
  /// Source Network which was requested for replication.
  final SourceNetwork? sourceNetwork;

  StartSourceNetworkReplicationResponse({
    this.sourceNetwork,
  });

  factory StartSourceNetworkReplicationResponse.fromJson(
      Map<String, dynamic> json) {
    return StartSourceNetworkReplicationResponse(
      sourceNetwork: json['sourceNetwork'] != null
          ? SourceNetwork.fromJson(
              json['sourceNetwork'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final sourceNetwork = this.sourceNetwork;
    return {
      if (sourceNetwork != null) 'sourceNetwork': sourceNetwork,
    };
  }
}

/// @nodoc
class StopSourceNetworkReplicationResponse {
  /// Source Network which was requested to stop replication.
  final SourceNetwork? sourceNetwork;

  StopSourceNetworkReplicationResponse({
    this.sourceNetwork,
  });

  factory StopSourceNetworkReplicationResponse.fromJson(
      Map<String, dynamic> json) {
    return StopSourceNetworkReplicationResponse(
      sourceNetwork: json['sourceNetwork'] != null
          ? SourceNetwork.fromJson(
              json['sourceNetwork'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final sourceNetwork = this.sourceNetwork;
    return {
      if (sourceNetwork != null) 'sourceNetwork': sourceNetwork,
    };
  }
}

/// @nodoc
class StartSourceNetworkRecoveryResponse {
  /// The Source Network recovery Job.
  final Job? job;

  StartSourceNetworkRecoveryResponse({
    this.job,
  });

  factory StartSourceNetworkRecoveryResponse.fromJson(
      Map<String, dynamic> json) {
    return StartSourceNetworkRecoveryResponse(
      job: json['job'] != null
          ? Job.fromJson(json['job'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final job = this.job;
    return {
      if (job != null) 'job': job,
    };
  }
}

/// @nodoc
class DeleteSourceServerResponse {
  DeleteSourceServerResponse();

  factory DeleteSourceServerResponse.fromJson(Map<String, dynamic> _) {
    return DeleteSourceServerResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DescribeSourceServersResponse {
  /// An array of Source Servers.
  final List<SourceServer>? items;

  /// The token of the next Source Server to retrieve.
  final String? nextToken;

  DescribeSourceServersResponse({
    this.items,
    this.nextToken,
  });

  factory DescribeSourceServersResponse.fromJson(Map<String, dynamic> json) {
    return DescribeSourceServersResponse(
      items: (json['items'] as List?)
          ?.nonNulls
          .map((e) => SourceServer.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'items': items,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeRecoverySnapshotsResponse {
  /// An array of Recovery Snapshots.
  final List<RecoverySnapshot>? items;

  /// The token of the next Recovery Snapshot to retrieve.
  final String? nextToken;

  DescribeRecoverySnapshotsResponse({
    this.items,
    this.nextToken,
  });

  factory DescribeRecoverySnapshotsResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeRecoverySnapshotsResponse(
      items: (json['items'] as List?)
          ?.nonNulls
          .map((e) => RecoverySnapshot.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'items': items,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class SourceServer {
  /// The version of the DRS agent installed on the source server
  final String? agentVersion;

  /// The ARN of the Source Server.
  final String? arn;

  /// The Data Replication Info of the Source Server.
  final DataReplicationInfo? dataReplicationInfo;

  /// The status of the last recovery launch of this Source Server.
  final LastLaunchResult? lastLaunchResult;

  /// The lifecycle information of this Source Server.
  final LifeCycle? lifeCycle;

  /// The ID of the Recovery Instance associated with this Source Server.
  final String? recoveryInstanceId;

  /// Replication direction of the Source Server.
  final ReplicationDirection? replicationDirection;

  /// For EC2-originated Source Servers which have been failed over and then
  /// failed back, this value will mean the ARN of the Source Server on the
  /// opposite replication direction.
  final String? reversedDirectionSourceServerArn;

  /// Source cloud properties of the Source Server.
  final SourceCloudProperties? sourceCloudProperties;

  /// ID of the Source Network which is protecting this Source Server's network.
  final String? sourceNetworkID;

  /// The source properties of the Source Server.
  final SourceProperties? sourceProperties;

  /// The ID of the Source Server.
  final String? sourceServerID;

  /// The staging area of the source server.
  final StagingArea? stagingArea;

  /// The tags associated with the Source Server.
  final Map<String, String>? tags;

  SourceServer({
    this.agentVersion,
    this.arn,
    this.dataReplicationInfo,
    this.lastLaunchResult,
    this.lifeCycle,
    this.recoveryInstanceId,
    this.replicationDirection,
    this.reversedDirectionSourceServerArn,
    this.sourceCloudProperties,
    this.sourceNetworkID,
    this.sourceProperties,
    this.sourceServerID,
    this.stagingArea,
    this.tags,
  });

  factory SourceServer.fromJson(Map<String, dynamic> json) {
    return SourceServer(
      agentVersion: json['agentVersion'] as String?,
      arn: json['arn'] as String?,
      dataReplicationInfo: json['dataReplicationInfo'] != null
          ? DataReplicationInfo.fromJson(
              json['dataReplicationInfo'] as Map<String, dynamic>)
          : null,
      lastLaunchResult: (json['lastLaunchResult'] as String?)
          ?.let(LastLaunchResult.fromString),
      lifeCycle: json['lifeCycle'] != null
          ? LifeCycle.fromJson(json['lifeCycle'] as Map<String, dynamic>)
          : null,
      recoveryInstanceId: json['recoveryInstanceId'] as String?,
      replicationDirection: (json['replicationDirection'] as String?)
          ?.let(ReplicationDirection.fromString),
      reversedDirectionSourceServerArn:
          json['reversedDirectionSourceServerArn'] as String?,
      sourceCloudProperties: json['sourceCloudProperties'] != null
          ? SourceCloudProperties.fromJson(
              json['sourceCloudProperties'] as Map<String, dynamic>)
          : null,
      sourceNetworkID: json['sourceNetworkID'] as String?,
      sourceProperties: json['sourceProperties'] != null
          ? SourceProperties.fromJson(
              json['sourceProperties'] as Map<String, dynamic>)
          : null,
      sourceServerID: json['sourceServerID'] as String?,
      stagingArea: json['stagingArea'] != null
          ? StagingArea.fromJson(json['stagingArea'] as Map<String, dynamic>)
          : null,
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final agentVersion = this.agentVersion;
    final arn = this.arn;
    final dataReplicationInfo = this.dataReplicationInfo;
    final lastLaunchResult = this.lastLaunchResult;
    final lifeCycle = this.lifeCycle;
    final recoveryInstanceId = this.recoveryInstanceId;
    final replicationDirection = this.replicationDirection;
    final reversedDirectionSourceServerArn =
        this.reversedDirectionSourceServerArn;
    final sourceCloudProperties = this.sourceCloudProperties;
    final sourceNetworkID = this.sourceNetworkID;
    final sourceProperties = this.sourceProperties;
    final sourceServerID = this.sourceServerID;
    final stagingArea = this.stagingArea;
    final tags = this.tags;
    return {
      if (agentVersion != null) 'agentVersion': agentVersion,
      if (arn != null) 'arn': arn,
      if (dataReplicationInfo != null)
        'dataReplicationInfo': dataReplicationInfo,
      if (lastLaunchResult != null) 'lastLaunchResult': lastLaunchResult.value,
      if (lifeCycle != null) 'lifeCycle': lifeCycle,
      if (recoveryInstanceId != null) 'recoveryInstanceId': recoveryInstanceId,
      if (replicationDirection != null)
        'replicationDirection': replicationDirection.value,
      if (reversedDirectionSourceServerArn != null)
        'reversedDirectionSourceServerArn': reversedDirectionSourceServerArn,
      if (sourceCloudProperties != null)
        'sourceCloudProperties': sourceCloudProperties,
      if (sourceNetworkID != null) 'sourceNetworkID': sourceNetworkID,
      if (sourceProperties != null) 'sourceProperties': sourceProperties,
      if (sourceServerID != null) 'sourceServerID': sourceServerID,
      if (stagingArea != null) 'stagingArea': stagingArea,
      if (tags != null) 'tags': tags,
    };
  }
}

/// @nodoc
class LaunchConfiguration {
  /// Whether we should copy the Private IP of the Source Server to the Recovery
  /// Instance.
  final bool? copyPrivateIp;

  /// Whether we want to copy the tags of the Source Server to the EC2 machine of
  /// the Recovery Instance.
  final bool? copyTags;

  /// The EC2 launch template ID of this launch configuration.
  final String? ec2LaunchTemplateID;

  /// The state of the Recovery Instance in EC2 after the recovery operation.
  final LaunchDisposition? launchDisposition;

  /// Launch into existing instance properties.
  final LaunchIntoInstanceProperties? launchIntoInstanceProperties;

  /// The licensing configuration to be used for this launch configuration.
  final Licensing? licensing;

  /// The name of the launch configuration.
  final String? name;

  /// Whether we want to activate post-launch actions for the Source Server.
  final bool? postLaunchEnabled;

  /// Recovery mode.
  final RecoveryMode? recoveryMode;

  /// The ID of the Source Server for this launch configuration.
  final String? sourceServerID;

  /// Whether Elastic Disaster Recovery should try to automatically choose the
  /// instance type that best matches the OS, CPU, and RAM of your Source Server.
  final TargetInstanceTypeRightSizingMethod?
      targetInstanceTypeRightSizingMethod;

  LaunchConfiguration({
    this.copyPrivateIp,
    this.copyTags,
    this.ec2LaunchTemplateID,
    this.launchDisposition,
    this.launchIntoInstanceProperties,
    this.licensing,
    this.name,
    this.postLaunchEnabled,
    this.recoveryMode,
    this.sourceServerID,
    this.targetInstanceTypeRightSizingMethod,
  });

  factory LaunchConfiguration.fromJson(Map<String, dynamic> json) {
    return LaunchConfiguration(
      copyPrivateIp: json['copyPrivateIp'] as bool?,
      copyTags: json['copyTags'] as bool?,
      ec2LaunchTemplateID: json['ec2LaunchTemplateID'] as String?,
      launchDisposition: (json['launchDisposition'] as String?)
          ?.let(LaunchDisposition.fromString),
      launchIntoInstanceProperties: json['launchIntoInstanceProperties'] != null
          ? LaunchIntoInstanceProperties.fromJson(
              json['launchIntoInstanceProperties'] as Map<String, dynamic>)
          : null,
      licensing: json['licensing'] != null
          ? Licensing.fromJson(json['licensing'] as Map<String, dynamic>)
          : null,
      name: json['name'] as String?,
      postLaunchEnabled: json['postLaunchEnabled'] as bool?,
      recoveryMode:
          (json['recoveryMode'] as String?)?.let(RecoveryMode.fromString),
      sourceServerID: json['sourceServerID'] as String?,
      targetInstanceTypeRightSizingMethod:
          (json['targetInstanceTypeRightSizingMethod'] as String?)
              ?.let(TargetInstanceTypeRightSizingMethod.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final copyPrivateIp = this.copyPrivateIp;
    final copyTags = this.copyTags;
    final ec2LaunchTemplateID = this.ec2LaunchTemplateID;
    final launchDisposition = this.launchDisposition;
    final launchIntoInstanceProperties = this.launchIntoInstanceProperties;
    final licensing = this.licensing;
    final name = this.name;
    final postLaunchEnabled = this.postLaunchEnabled;
    final recoveryMode = this.recoveryMode;
    final sourceServerID = this.sourceServerID;
    final targetInstanceTypeRightSizingMethod =
        this.targetInstanceTypeRightSizingMethod;
    return {
      if (copyPrivateIp != null) 'copyPrivateIp': copyPrivateIp,
      if (copyTags != null) 'copyTags': copyTags,
      if (ec2LaunchTemplateID != null)
        'ec2LaunchTemplateID': ec2LaunchTemplateID,
      if (launchDisposition != null)
        'launchDisposition': launchDisposition.value,
      if (launchIntoInstanceProperties != null)
        'launchIntoInstanceProperties': launchIntoInstanceProperties,
      if (licensing != null) 'licensing': licensing,
      if (name != null) 'name': name,
      if (postLaunchEnabled != null) 'postLaunchEnabled': postLaunchEnabled,
      if (recoveryMode != null) 'recoveryMode': recoveryMode.value,
      if (sourceServerID != null) 'sourceServerID': sourceServerID,
      if (targetInstanceTypeRightSizingMethod != null)
        'targetInstanceTypeRightSizingMethod':
            targetInstanceTypeRightSizingMethod.value,
    };
  }
}

/// @nodoc
class ReplicationConfiguration {
  /// Whether to associate the default Elastic Disaster Recovery Security group
  /// with the Replication Configuration.
  final bool? associateDefaultSecurityGroup;

  /// Whether to allow the AWS replication agent to automatically replicate newly
  /// added disks.
  final bool? autoReplicateNewDisks;

  /// Configure bandwidth throttling for the outbound data transfer rate of the
  /// Source Server in Mbps.
  final int? bandwidthThrottling;

  /// Whether to create a Public IP for the Recovery Instance by default.
  final bool? createPublicIP;

  /// The data plane routing mechanism that will be used for replication.
  final ReplicationConfigurationDataPlaneRouting? dataPlaneRouting;

  /// The Staging Disk EBS volume type to be used during replication.
  final ReplicationConfigurationDefaultLargeStagingDiskType?
      defaultLargeStagingDiskType;

  /// The type of EBS encryption to be used during replication.
  final ReplicationConfigurationEbsEncryption? ebsEncryption;

  /// The ARN of the EBS encryption key to be used during replication.
  final String? ebsEncryptionKeyArn;

  /// Which version of the Internet Protocol to use for replication of data. (IPv4
  /// or IPv6)
  final InternetProtocol? internetProtocol;

  /// The name of the Replication Configuration.
  final String? name;

  /// The Point in time (PIT) policy to manage snapshots taken during replication.
  final List<PITPolicyRule>? pitPolicy;

  /// The configuration of the disks of the Source Server to be replicated.
  final List<ReplicationConfigurationReplicatedDisk>? replicatedDisks;

  /// The instance type to be used for the replication server.
  final String? replicationServerInstanceType;

  /// The security group IDs that will be used by the replication server.
  final List<String>? replicationServersSecurityGroupsIDs;

  /// The ID of the Source Server for this Replication Configuration.
  final String? sourceServerID;

  /// The subnet to be used by the replication staging area.
  final String? stagingAreaSubnetId;

  /// A set of tags to be associated with all resources created in the replication
  /// staging area: EC2 replication server, EBS volumes, EBS snapshots, etc.
  final Map<String, String>? stagingAreaTags;

  /// Whether to use a dedicated Replication Server in the replication staging
  /// area.
  final bool? useDedicatedReplicationServer;

  ReplicationConfiguration({
    this.associateDefaultSecurityGroup,
    this.autoReplicateNewDisks,
    this.bandwidthThrottling,
    this.createPublicIP,
    this.dataPlaneRouting,
    this.defaultLargeStagingDiskType,
    this.ebsEncryption,
    this.ebsEncryptionKeyArn,
    this.internetProtocol,
    this.name,
    this.pitPolicy,
    this.replicatedDisks,
    this.replicationServerInstanceType,
    this.replicationServersSecurityGroupsIDs,
    this.sourceServerID,
    this.stagingAreaSubnetId,
    this.stagingAreaTags,
    this.useDedicatedReplicationServer,
  });

  factory ReplicationConfiguration.fromJson(Map<String, dynamic> json) {
    return ReplicationConfiguration(
      associateDefaultSecurityGroup:
          json['associateDefaultSecurityGroup'] as bool?,
      autoReplicateNewDisks: json['autoReplicateNewDisks'] as bool?,
      bandwidthThrottling: json['bandwidthThrottling'] as int?,
      createPublicIP: json['createPublicIP'] as bool?,
      dataPlaneRouting: (json['dataPlaneRouting'] as String?)
          ?.let(ReplicationConfigurationDataPlaneRouting.fromString),
      defaultLargeStagingDiskType: (json['defaultLargeStagingDiskType']
              as String?)
          ?.let(ReplicationConfigurationDefaultLargeStagingDiskType.fromString),
      ebsEncryption: (json['ebsEncryption'] as String?)
          ?.let(ReplicationConfigurationEbsEncryption.fromString),
      ebsEncryptionKeyArn: json['ebsEncryptionKeyArn'] as String?,
      internetProtocol: (json['internetProtocol'] as String?)
          ?.let(InternetProtocol.fromString),
      name: json['name'] as String?,
      pitPolicy: (json['pitPolicy'] as List?)
          ?.nonNulls
          .map((e) => PITPolicyRule.fromJson(e as Map<String, dynamic>))
          .toList(),
      replicatedDisks: (json['replicatedDisks'] as List?)
          ?.nonNulls
          .map((e) => ReplicationConfigurationReplicatedDisk.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      replicationServerInstanceType:
          json['replicationServerInstanceType'] as String?,
      replicationServersSecurityGroupsIDs:
          (json['replicationServersSecurityGroupsIDs'] as List?)
              ?.nonNulls
              .map((e) => e as String)
              .toList(),
      sourceServerID: json['sourceServerID'] as String?,
      stagingAreaSubnetId: json['stagingAreaSubnetId'] as String?,
      stagingAreaTags: (json['stagingAreaTags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      useDedicatedReplicationServer:
          json['useDedicatedReplicationServer'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final associateDefaultSecurityGroup = this.associateDefaultSecurityGroup;
    final autoReplicateNewDisks = this.autoReplicateNewDisks;
    final bandwidthThrottling = this.bandwidthThrottling;
    final createPublicIP = this.createPublicIP;
    final dataPlaneRouting = this.dataPlaneRouting;
    final defaultLargeStagingDiskType = this.defaultLargeStagingDiskType;
    final ebsEncryption = this.ebsEncryption;
    final ebsEncryptionKeyArn = this.ebsEncryptionKeyArn;
    final internetProtocol = this.internetProtocol;
    final name = this.name;
    final pitPolicy = this.pitPolicy;
    final replicatedDisks = this.replicatedDisks;
    final replicationServerInstanceType = this.replicationServerInstanceType;
    final replicationServersSecurityGroupsIDs =
        this.replicationServersSecurityGroupsIDs;
    final sourceServerID = this.sourceServerID;
    final stagingAreaSubnetId = this.stagingAreaSubnetId;
    final stagingAreaTags = this.stagingAreaTags;
    final useDedicatedReplicationServer = this.useDedicatedReplicationServer;
    return {
      if (associateDefaultSecurityGroup != null)
        'associateDefaultSecurityGroup': associateDefaultSecurityGroup,
      if (autoReplicateNewDisks != null)
        'autoReplicateNewDisks': autoReplicateNewDisks,
      if (bandwidthThrottling != null)
        'bandwidthThrottling': bandwidthThrottling,
      if (createPublicIP != null) 'createPublicIP': createPublicIP,
      if (dataPlaneRouting != null) 'dataPlaneRouting': dataPlaneRouting.value,
      if (defaultLargeStagingDiskType != null)
        'defaultLargeStagingDiskType': defaultLargeStagingDiskType.value,
      if (ebsEncryption != null) 'ebsEncryption': ebsEncryption.value,
      if (ebsEncryptionKeyArn != null)
        'ebsEncryptionKeyArn': ebsEncryptionKeyArn,
      if (internetProtocol != null) 'internetProtocol': internetProtocol.value,
      if (name != null) 'name': name,
      if (pitPolicy != null) 'pitPolicy': pitPolicy,
      if (replicatedDisks != null) 'replicatedDisks': replicatedDisks,
      if (replicationServerInstanceType != null)
        'replicationServerInstanceType': replicationServerInstanceType,
      if (replicationServersSecurityGroupsIDs != null)
        'replicationServersSecurityGroupsIDs':
            replicationServersSecurityGroupsIDs,
      if (sourceServerID != null) 'sourceServerID': sourceServerID,
      if (stagingAreaSubnetId != null)
        'stagingAreaSubnetId': stagingAreaSubnetId,
      if (stagingAreaTags != null) 'stagingAreaTags': stagingAreaTags,
      if (useDedicatedReplicationServer != null)
        'useDedicatedReplicationServer': useDedicatedReplicationServer,
    };
  }
}

/// @nodoc
class StartReplicationResponse {
  /// The Source Server that this action was targeted on.
  final SourceServer? sourceServer;

  StartReplicationResponse({
    this.sourceServer,
  });

  factory StartReplicationResponse.fromJson(Map<String, dynamic> json) {
    return StartReplicationResponse(
      sourceServer: json['sourceServer'] != null
          ? SourceServer.fromJson(json['sourceServer'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final sourceServer = this.sourceServer;
    return {
      if (sourceServer != null) 'sourceServer': sourceServer,
    };
  }
}

/// @nodoc
class StopReplicationResponse {
  /// The Source Server that this action was targeted on.
  final SourceServer? sourceServer;

  StopReplicationResponse({
    this.sourceServer,
  });

  factory StopReplicationResponse.fromJson(Map<String, dynamic> json) {
    return StopReplicationResponse(
      sourceServer: json['sourceServer'] != null
          ? SourceServer.fromJson(json['sourceServer'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final sourceServer = this.sourceServer;
    return {
      if (sourceServer != null) 'sourceServer': sourceServer,
    };
  }
}

/// @nodoc
class StartRecoveryResponse {
  /// The Recovery Job.
  final Job? job;

  StartRecoveryResponse({
    this.job,
  });

  factory StartRecoveryResponse.fromJson(Map<String, dynamic> json) {
    return StartRecoveryResponse(
      job: json['job'] != null
          ? Job.fromJson(json['job'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final job = this.job;
    return {
      if (job != null) 'job': job,
    };
  }
}

/// A job is an asynchronous workflow.
///
/// @nodoc
class Job {
  /// The ID of the Job.
  final String jobID;

  /// The ARN of a Job.
  final String? arn;

  /// The date and time of when the Job was created.
  final String? creationDateTime;

  /// The date and time of when the Job ended.
  final String? endDateTime;

  /// A string representing who initiated the Job.
  final InitiatedBy? initiatedBy;

  /// A list of resources that the Job is acting upon.
  final List<ParticipatingResource>? participatingResources;

  /// A list of servers that the Job is acting upon.
  final List<ParticipatingServer>? participatingServers;

  /// The status of the Job.
  final JobStatus? status;

  /// A list of tags associated with the Job.
  final Map<String, String>? tags;

  /// The type of the Job.
  final JobType? type;

  Job({
    required this.jobID,
    this.arn,
    this.creationDateTime,
    this.endDateTime,
    this.initiatedBy,
    this.participatingResources,
    this.participatingServers,
    this.status,
    this.tags,
    this.type,
  });

  factory Job.fromJson(Map<String, dynamic> json) {
    return Job(
      jobID: (json['jobID'] as String?) ?? '',
      arn: json['arn'] as String?,
      creationDateTime: json['creationDateTime'] as String?,
      endDateTime: json['endDateTime'] as String?,
      initiatedBy:
          (json['initiatedBy'] as String?)?.let(InitiatedBy.fromString),
      participatingResources: (json['participatingResources'] as List?)
          ?.nonNulls
          .map((e) => ParticipatingResource.fromJson(e as Map<String, dynamic>))
          .toList(),
      participatingServers: (json['participatingServers'] as List?)
          ?.nonNulls
          .map((e) => ParticipatingServer.fromJson(e as Map<String, dynamic>))
          .toList(),
      status: (json['status'] as String?)?.let(JobStatus.fromString),
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      type: (json['type'] as String?)?.let(JobType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final jobID = this.jobID;
    final arn = this.arn;
    final creationDateTime = this.creationDateTime;
    final endDateTime = this.endDateTime;
    final initiatedBy = this.initiatedBy;
    final participatingResources = this.participatingResources;
    final participatingServers = this.participatingServers;
    final status = this.status;
    final tags = this.tags;
    final type = this.type;
    return {
      'jobID': jobID,
      if (arn != null) 'arn': arn,
      if (creationDateTime != null) 'creationDateTime': creationDateTime,
      if (endDateTime != null) 'endDateTime': endDateTime,
      if (initiatedBy != null) 'initiatedBy': initiatedBy.value,
      if (participatingResources != null)
        'participatingResources': participatingResources,
      if (participatingServers != null)
        'participatingServers': participatingServers,
      if (status != null) 'status': status.value,
      if (tags != null) 'tags': tags,
      if (type != null) 'type': type.value,
    };
  }
}

/// @nodoc
class JobType {
  static const launch = JobType._('LAUNCH');
  static const terminate = JobType._('TERMINATE');
  static const createConvertedSnapshot = JobType._('CREATE_CONVERTED_SNAPSHOT');

  final String value;

  const JobType._(this.value);

  static const values = [launch, terminate, createConvertedSnapshot];

  static JobType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => JobType._(value));

  @override
  bool operator ==(other) => other is JobType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class InitiatedBy {
  static const startRecovery = InitiatedBy._('START_RECOVERY');
  static const startDrill = InitiatedBy._('START_DRILL');
  static const failback = InitiatedBy._('FAILBACK');
  static const diagnostic = InitiatedBy._('DIAGNOSTIC');
  static const terminateRecoveryInstances =
      InitiatedBy._('TERMINATE_RECOVERY_INSTANCES');
  static const targetAccount = InitiatedBy._('TARGET_ACCOUNT');
  static const createNetworkRecovery = InitiatedBy._('CREATE_NETWORK_RECOVERY');
  static const updateNetworkRecovery = InitiatedBy._('UPDATE_NETWORK_RECOVERY');
  static const associateNetworkRecovery =
      InitiatedBy._('ASSOCIATE_NETWORK_RECOVERY');

  final String value;

  const InitiatedBy._(this.value);

  static const values = [
    startRecovery,
    startDrill,
    failback,
    diagnostic,
    terminateRecoveryInstances,
    targetAccount,
    createNetworkRecovery,
    updateNetworkRecovery,
    associateNetworkRecovery
  ];

  static InitiatedBy fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => InitiatedBy._(value));

  @override
  bool operator ==(other) => other is InitiatedBy && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class JobStatus {
  static const pending = JobStatus._('PENDING');
  static const started = JobStatus._('STARTED');
  static const completed = JobStatus._('COMPLETED');

  final String value;

  const JobStatus._(this.value);

  static const values = [pending, started, completed];

  static JobStatus fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => JobStatus._(value));

  @override
  bool operator ==(other) => other is JobStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Represents a resource participating in an asynchronous Job.
///
/// @nodoc
class ParticipatingResource {
  /// The launch status of a participating resource.
  final LaunchStatus? launchStatus;

  /// The ID of a participating resource.
  final ParticipatingResourceID? participatingResourceID;

  ParticipatingResource({
    this.launchStatus,
    this.participatingResourceID,
  });

  factory ParticipatingResource.fromJson(Map<String, dynamic> json) {
    return ParticipatingResource(
      launchStatus:
          (json['launchStatus'] as String?)?.let(LaunchStatus.fromString),
      participatingResourceID: json['participatingResourceID'] != null
          ? ParticipatingResourceID.fromJson(
              json['participatingResourceID'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final launchStatus = this.launchStatus;
    final participatingResourceID = this.participatingResourceID;
    return {
      if (launchStatus != null) 'launchStatus': launchStatus.value,
      if (participatingResourceID != null)
        'participatingResourceID': participatingResourceID,
    };
  }
}

/// ID of a resource participating in an asynchronous Job.
///
/// @nodoc
class ParticipatingResourceID {
  /// Source Network ID.
  final String? sourceNetworkID;

  ParticipatingResourceID({
    this.sourceNetworkID,
  });

  factory ParticipatingResourceID.fromJson(Map<String, dynamic> json) {
    return ParticipatingResourceID(
      sourceNetworkID: json['sourceNetworkID'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final sourceNetworkID = this.sourceNetworkID;
    return {
      if (sourceNetworkID != null) 'sourceNetworkID': sourceNetworkID,
    };
  }
}

/// @nodoc
class LaunchStatus {
  static const pending = LaunchStatus._('PENDING');
  static const inProgress = LaunchStatus._('IN_PROGRESS');
  static const launched = LaunchStatus._('LAUNCHED');
  static const failed = LaunchStatus._('FAILED');
  static const terminated = LaunchStatus._('TERMINATED');

  final String value;

  const LaunchStatus._(this.value);

  static const values = [pending, inProgress, launched, failed, terminated];

  static LaunchStatus fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => LaunchStatus._(value));

  @override
  bool operator ==(other) => other is LaunchStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Represents a server participating in an asynchronous Job.
///
/// @nodoc
class ParticipatingServer {
  /// The post-launch action runs of a participating server.
  final LaunchActionsStatus? launchActionsStatus;

  /// The launch status of a participating server.
  final LaunchStatus? launchStatus;

  /// The Recovery Instance ID of a participating server.
  final String? recoveryInstanceID;

  /// The Source Server ID of a participating server.
  final String? sourceServerID;

  ParticipatingServer({
    this.launchActionsStatus,
    this.launchStatus,
    this.recoveryInstanceID,
    this.sourceServerID,
  });

  factory ParticipatingServer.fromJson(Map<String, dynamic> json) {
    return ParticipatingServer(
      launchActionsStatus: json['launchActionsStatus'] != null
          ? LaunchActionsStatus.fromJson(
              json['launchActionsStatus'] as Map<String, dynamic>)
          : null,
      launchStatus:
          (json['launchStatus'] as String?)?.let(LaunchStatus.fromString),
      recoveryInstanceID: json['recoveryInstanceID'] as String?,
      sourceServerID: json['sourceServerID'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final launchActionsStatus = this.launchActionsStatus;
    final launchStatus = this.launchStatus;
    final recoveryInstanceID = this.recoveryInstanceID;
    final sourceServerID = this.sourceServerID;
    return {
      if (launchActionsStatus != null)
        'launchActionsStatus': launchActionsStatus,
      if (launchStatus != null) 'launchStatus': launchStatus.value,
      if (recoveryInstanceID != null) 'recoveryInstanceID': recoveryInstanceID,
      if (sourceServerID != null) 'sourceServerID': sourceServerID,
    };
  }
}

/// Launch actions status.
///
/// @nodoc
class LaunchActionsStatus {
  /// List of post launch action status.
  final List<LaunchActionRun>? runs;

  /// Time where the AWS Systems Manager was detected as running on the launched
  /// instance.
  final String? ssmAgentDiscoveryDatetime;

  LaunchActionsStatus({
    this.runs,
    this.ssmAgentDiscoveryDatetime,
  });

  factory LaunchActionsStatus.fromJson(Map<String, dynamic> json) {
    return LaunchActionsStatus(
      runs: (json['runs'] as List?)
          ?.nonNulls
          .map((e) => LaunchActionRun.fromJson(e as Map<String, dynamic>))
          .toList(),
      ssmAgentDiscoveryDatetime: json['ssmAgentDiscoveryDatetime'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final runs = this.runs;
    final ssmAgentDiscoveryDatetime = this.ssmAgentDiscoveryDatetime;
    return {
      if (runs != null) 'runs': runs,
      if (ssmAgentDiscoveryDatetime != null)
        'ssmAgentDiscoveryDatetime': ssmAgentDiscoveryDatetime,
    };
  }
}

/// Launch action run.
///
/// @nodoc
class LaunchActionRun {
  /// Action.
  final LaunchAction? action;

  /// Failure reason.
  final String? failureReason;

  /// Run Id.
  final String? runId;

  /// Run status.
  final LaunchActionRunStatus? status;

  LaunchActionRun({
    this.action,
    this.failureReason,
    this.runId,
    this.status,
  });

  factory LaunchActionRun.fromJson(Map<String, dynamic> json) {
    return LaunchActionRun(
      action: json['action'] != null
          ? LaunchAction.fromJson(json['action'] as Map<String, dynamic>)
          : null,
      failureReason: json['failureReason'] as String?,
      runId: json['runId'] as String?,
      status:
          (json['status'] as String?)?.let(LaunchActionRunStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final action = this.action;
    final failureReason = this.failureReason;
    final runId = this.runId;
    final status = this.status;
    return {
      if (action != null) 'action': action,
      if (failureReason != null) 'failureReason': failureReason,
      if (runId != null) 'runId': runId,
      if (status != null) 'status': status.value,
    };
  }
}

/// Launch action.
///
/// @nodoc
class LaunchAction {
  /// Launch action code.
  final String? actionCode;
  final String? actionId;
  final String? actionVersion;

  /// Whether the launch action is active.
  final bool? active;
  final LaunchActionCategory? category;
  final String? description;
  final String? name;

  /// Whether the launch will not be marked as failed if this action fails.
  final bool? optional;
  final int? order;
  final Map<String, LaunchActionParameter>? parameters;

  /// Launch action type.
  final LaunchActionType? type;

  LaunchAction({
    this.actionCode,
    this.actionId,
    this.actionVersion,
    this.active,
    this.category,
    this.description,
    this.name,
    this.optional,
    this.order,
    this.parameters,
    this.type,
  });

  factory LaunchAction.fromJson(Map<String, dynamic> json) {
    return LaunchAction(
      actionCode: json['actionCode'] as String?,
      actionId: json['actionId'] as String?,
      actionVersion: json['actionVersion'] as String?,
      active: json['active'] as bool?,
      category:
          (json['category'] as String?)?.let(LaunchActionCategory.fromString),
      description: json['description'] as String?,
      name: json['name'] as String?,
      optional: json['optional'] as bool?,
      order: json['order'] as int?,
      parameters: (json['parameters'] as Map<String, dynamic>?)?.map((k, e) =>
          MapEntry(
              k, LaunchActionParameter.fromJson(e as Map<String, dynamic>))),
      type: (json['type'] as String?)?.let(LaunchActionType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final actionCode = this.actionCode;
    final actionId = this.actionId;
    final actionVersion = this.actionVersion;
    final active = this.active;
    final category = this.category;
    final description = this.description;
    final name = this.name;
    final optional = this.optional;
    final order = this.order;
    final parameters = this.parameters;
    final type = this.type;
    return {
      if (actionCode != null) 'actionCode': actionCode,
      if (actionId != null) 'actionId': actionId,
      if (actionVersion != null) 'actionVersion': actionVersion,
      if (active != null) 'active': active,
      if (category != null) 'category': category.value,
      if (description != null) 'description': description,
      if (name != null) 'name': name,
      if (optional != null) 'optional': optional,
      if (order != null) 'order': order,
      if (parameters != null) 'parameters': parameters,
      if (type != null) 'type': type.value,
    };
  }
}

/// @nodoc
class LaunchActionRunStatus {
  static const inProgress = LaunchActionRunStatus._('IN_PROGRESS');
  static const succeeded = LaunchActionRunStatus._('SUCCEEDED');
  static const failed = LaunchActionRunStatus._('FAILED');

  final String value;

  const LaunchActionRunStatus._(this.value);

  static const values = [inProgress, succeeded, failed];

  static LaunchActionRunStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => LaunchActionRunStatus._(value));

  @override
  bool operator ==(other) =>
      other is LaunchActionRunStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class LaunchActionType {
  static const ssmAutomation = LaunchActionType._('SSM_AUTOMATION');
  static const ssmCommand = LaunchActionType._('SSM_COMMAND');

  final String value;

  const LaunchActionType._(this.value);

  static const values = [ssmAutomation, ssmCommand];

  static LaunchActionType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => LaunchActionType._(value));

  @override
  bool operator ==(other) => other is LaunchActionType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Launch action category.
///
/// @nodoc
class LaunchActionCategory {
  static const monitoring = LaunchActionCategory._('MONITORING');
  static const validation = LaunchActionCategory._('VALIDATION');
  static const configuration = LaunchActionCategory._('CONFIGURATION');
  static const security = LaunchActionCategory._('SECURITY');
  static const other = LaunchActionCategory._('OTHER');

  final String value;

  const LaunchActionCategory._(this.value);

  static const values = [
    monitoring,
    validation,
    configuration,
    security,
    other
  ];

  static LaunchActionCategory fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => LaunchActionCategory._(value));

  @override
  bool operator ==(other) =>
      other is LaunchActionCategory && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Launch action parameter.
///
/// @nodoc
class LaunchActionParameter {
  /// Type.
  final LaunchActionParameterType? type;

  /// Value.
  final String? value;

  LaunchActionParameter({
    this.type,
    this.value,
  });

  factory LaunchActionParameter.fromJson(Map<String, dynamic> json) {
    return LaunchActionParameter(
      type:
          (json['type'] as String?)?.let(LaunchActionParameterType.fromString),
      value: json['value'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final type = this.type;
    final value = this.value;
    return {
      if (type != null) 'type': type.value,
      if (value != null) 'value': value,
    };
  }
}

/// @nodoc
class LaunchActionParameterType {
  static const ssmStore = LaunchActionParameterType._('SSM_STORE');
  static const $dynamic = LaunchActionParameterType._('DYNAMIC');

  final String value;

  const LaunchActionParameterType._(this.value);

  static const values = [ssmStore, $dynamic];

  static LaunchActionParameterType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => LaunchActionParameterType._(value));

  @override
  bool operator ==(other) =>
      other is LaunchActionParameterType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// An object representing the Source Server to recover.
///
/// @nodoc
class StartRecoveryRequestSourceServer {
  /// The ID of the Source Server you want to recover.
  final String sourceServerID;

  /// The ID of a Recovery Snapshot we want to recover from. Omit this field to
  /// launch from the latest data by taking an on-demand snapshot.
  final String? recoverySnapshotID;

  StartRecoveryRequestSourceServer({
    required this.sourceServerID,
    this.recoverySnapshotID,
  });

  Map<String, dynamic> toJson() {
    final sourceServerID = this.sourceServerID;
    final recoverySnapshotID = this.recoverySnapshotID;
    return {
      'sourceServerID': sourceServerID,
      if (recoverySnapshotID != null) 'recoverySnapshotID': recoverySnapshotID,
    };
  }
}

/// @nodoc
class ReplicationConfigurationDefaultLargeStagingDiskType {
  static const gp2 =
      ReplicationConfigurationDefaultLargeStagingDiskType._('GP2');
  static const gp3 =
      ReplicationConfigurationDefaultLargeStagingDiskType._('GP3');
  static const st1 =
      ReplicationConfigurationDefaultLargeStagingDiskType._('ST1');
  static const auto =
      ReplicationConfigurationDefaultLargeStagingDiskType._('AUTO');

  final String value;

  const ReplicationConfigurationDefaultLargeStagingDiskType._(this.value);

  static const values = [gp2, gp3, st1, auto];

  static ReplicationConfigurationDefaultLargeStagingDiskType fromString(
          String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () =>
              ReplicationConfigurationDefaultLargeStagingDiskType._(value));

  @override
  bool operator ==(other) =>
      other is ReplicationConfigurationDefaultLargeStagingDiskType &&
      other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ReplicationConfigurationEbsEncryption {
  static const $default = ReplicationConfigurationEbsEncryption._('DEFAULT');
  static const custom = ReplicationConfigurationEbsEncryption._('CUSTOM');
  static const none = ReplicationConfigurationEbsEncryption._('NONE');

  final String value;

  const ReplicationConfigurationEbsEncryption._(this.value);

  static const values = [$default, custom, none];

  static ReplicationConfigurationEbsEncryption fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ReplicationConfigurationEbsEncryption._(value));

  @override
  bool operator ==(other) =>
      other is ReplicationConfigurationEbsEncryption && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ReplicationConfigurationDataPlaneRouting {
  static const privateIp =
      ReplicationConfigurationDataPlaneRouting._('PRIVATE_IP');
  static const publicIp =
      ReplicationConfigurationDataPlaneRouting._('PUBLIC_IP');

  final String value;

  const ReplicationConfigurationDataPlaneRouting._(this.value);

  static const values = [privateIp, publicIp];

  static ReplicationConfigurationDataPlaneRouting fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ReplicationConfigurationDataPlaneRouting._(value));

  @override
  bool operator ==(other) =>
      other is ReplicationConfigurationDataPlaneRouting && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class InternetProtocol {
  static const ipv4 = InternetProtocol._('IPV4');
  static const ipv6 = InternetProtocol._('IPV6');

  final String value;

  const InternetProtocol._(this.value);

  static const values = [ipv4, ipv6];

  static InternetProtocol fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => InternetProtocol._(value));

  @override
  bool operator ==(other) => other is InternetProtocol && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A rule in the Point in Time (PIT) policy representing when to take snapshots
/// and how long to retain them for.
///
/// @nodoc
class PITPolicyRule {
  /// How often, in the chosen units, a snapshot should be taken.
  final int interval;

  /// The duration to retain a snapshot for, in the chosen units.
  final int retentionDuration;

  /// The units used to measure the interval and retentionDuration.
  final PITPolicyRuleUnits units;

  /// Whether this rule is enabled or not.
  final bool? enabled;

  /// The ID of the rule.
  final int? ruleID;

  PITPolicyRule({
    required this.interval,
    required this.retentionDuration,
    required this.units,
    this.enabled,
    this.ruleID,
  });

  factory PITPolicyRule.fromJson(Map<String, dynamic> json) {
    return PITPolicyRule(
      interval: (json['interval'] as int?) ?? 0,
      retentionDuration: (json['retentionDuration'] as int?) ?? 0,
      units: PITPolicyRuleUnits.fromString((json['units'] as String?) ?? ''),
      enabled: json['enabled'] as bool?,
      ruleID: json['ruleID'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final interval = this.interval;
    final retentionDuration = this.retentionDuration;
    final units = this.units;
    final enabled = this.enabled;
    final ruleID = this.ruleID;
    return {
      'interval': interval,
      'retentionDuration': retentionDuration,
      'units': units.value,
      if (enabled != null) 'enabled': enabled,
      if (ruleID != null) 'ruleID': ruleID,
    };
  }
}

/// @nodoc
class PITPolicyRuleUnits {
  static const minute = PITPolicyRuleUnits._('MINUTE');
  static const hour = PITPolicyRuleUnits._('HOUR');
  static const day = PITPolicyRuleUnits._('DAY');

  final String value;

  const PITPolicyRuleUnits._(this.value);

  static const values = [minute, hour, day];

  static PITPolicyRuleUnits fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PITPolicyRuleUnits._(value));

  @override
  bool operator ==(other) =>
      other is PITPolicyRuleUnits && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The configuration of a disk of the Source Server to be replicated.
///
/// @nodoc
class ReplicationConfigurationReplicatedDisk {
  /// The name of the device.
  final String? deviceName;

  /// The requested number of I/O operations per second (IOPS).
  final int? iops;

  /// Whether to boot from this disk or not.
  final bool? isBootDisk;

  /// The Staging Disk EBS volume type to be used during replication when
  /// <code>stagingDiskType</code> is set to Auto. This is a read-only field.
  final ReplicationConfigurationReplicatedDiskStagingDiskType?
      optimizedStagingDiskType;

  /// The Staging Disk EBS volume type to be used during replication.
  final ReplicationConfigurationReplicatedDiskStagingDiskType? stagingDiskType;

  /// The throughput to use for the EBS volume in MiB/s. This parameter is valid
  /// only for gp3 volumes.
  final int? throughput;

  ReplicationConfigurationReplicatedDisk({
    this.deviceName,
    this.iops,
    this.isBootDisk,
    this.optimizedStagingDiskType,
    this.stagingDiskType,
    this.throughput,
  });

  factory ReplicationConfigurationReplicatedDisk.fromJson(
      Map<String, dynamic> json) {
    return ReplicationConfigurationReplicatedDisk(
      deviceName: json['deviceName'] as String?,
      iops: json['iops'] as int?,
      isBootDisk: json['isBootDisk'] as bool?,
      optimizedStagingDiskType: (json['optimizedStagingDiskType'] as String?)
          ?.let(
              ReplicationConfigurationReplicatedDiskStagingDiskType.fromString),
      stagingDiskType: (json['stagingDiskType'] as String?)?.let(
          ReplicationConfigurationReplicatedDiskStagingDiskType.fromString),
      throughput: json['throughput'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final deviceName = this.deviceName;
    final iops = this.iops;
    final isBootDisk = this.isBootDisk;
    final optimizedStagingDiskType = this.optimizedStagingDiskType;
    final stagingDiskType = this.stagingDiskType;
    final throughput = this.throughput;
    return {
      if (deviceName != null) 'deviceName': deviceName,
      if (iops != null) 'iops': iops,
      if (isBootDisk != null) 'isBootDisk': isBootDisk,
      if (optimizedStagingDiskType != null)
        'optimizedStagingDiskType': optimizedStagingDiskType.value,
      if (stagingDiskType != null) 'stagingDiskType': stagingDiskType.value,
      if (throughput != null) 'throughput': throughput,
    };
  }
}

/// @nodoc
class ReplicationConfigurationReplicatedDiskStagingDiskType {
  static const auto =
      ReplicationConfigurationReplicatedDiskStagingDiskType._('AUTO');
  static const gp2 =
      ReplicationConfigurationReplicatedDiskStagingDiskType._('GP2');
  static const gp3 =
      ReplicationConfigurationReplicatedDiskStagingDiskType._('GP3');
  static const io1 =
      ReplicationConfigurationReplicatedDiskStagingDiskType._('IO1');
  static const sc1 =
      ReplicationConfigurationReplicatedDiskStagingDiskType._('SC1');
  static const st1 =
      ReplicationConfigurationReplicatedDiskStagingDiskType._('ST1');
  static const standard =
      ReplicationConfigurationReplicatedDiskStagingDiskType._('STANDARD');

  final String value;

  const ReplicationConfigurationReplicatedDiskStagingDiskType._(this.value);

  static const values = [auto, gp2, gp3, io1, sc1, st1, standard];

  static ReplicationConfigurationReplicatedDiskStagingDiskType fromString(
          String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () =>
              ReplicationConfigurationReplicatedDiskStagingDiskType._(value));

  @override
  bool operator ==(other) =>
      other is ReplicationConfigurationReplicatedDiskStagingDiskType &&
      other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class LaunchDisposition {
  static const stopped = LaunchDisposition._('STOPPED');
  static const started = LaunchDisposition._('STARTED');

  final String value;

  const LaunchDisposition._(this.value);

  static const values = [stopped, started];

  static LaunchDisposition fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => LaunchDisposition._(value));

  @override
  bool operator ==(other) => other is LaunchDisposition && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class TargetInstanceTypeRightSizingMethod {
  static const none = TargetInstanceTypeRightSizingMethod._('NONE');
  static const basic = TargetInstanceTypeRightSizingMethod._('BASIC');
  static const inAws = TargetInstanceTypeRightSizingMethod._('IN_AWS');

  final String value;

  const TargetInstanceTypeRightSizingMethod._(this.value);

  static const values = [none, basic, inAws];

  static TargetInstanceTypeRightSizingMethod fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TargetInstanceTypeRightSizingMethod._(value));

  @override
  bool operator ==(other) =>
      other is TargetInstanceTypeRightSizingMethod && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Configuration of a machine's license.
///
/// @nodoc
class Licensing {
  /// Whether to enable "Bring your own license" or not.
  final bool? osByol;

  Licensing({
    this.osByol,
  });

  factory Licensing.fromJson(Map<String, dynamic> json) {
    return Licensing(
      osByol: json['osByol'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final osByol = this.osByol;
    return {
      if (osByol != null) 'osByol': osByol,
    };
  }
}

/// Launch into existing instance.
///
/// @nodoc
class LaunchIntoInstanceProperties {
  /// Optionally holds EC2 instance ID of an instance to launch into, instead of
  /// launching a new instance during drill, recovery or failback.
  final String? launchIntoEC2InstanceID;

  LaunchIntoInstanceProperties({
    this.launchIntoEC2InstanceID,
  });

  factory LaunchIntoInstanceProperties.fromJson(Map<String, dynamic> json) {
    return LaunchIntoInstanceProperties(
      launchIntoEC2InstanceID: json['launchIntoEC2InstanceID'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final launchIntoEC2InstanceID = this.launchIntoEC2InstanceID;
    return {
      if (launchIntoEC2InstanceID != null)
        'launchIntoEC2InstanceID': launchIntoEC2InstanceID,
    };
  }
}

/// Recovery mode to use during launch. <code>FAST</code> skips conversion to
/// reduce recovery time. <code>OPTIMAL</code> runs full conversion for maximum
/// compatibility.
///
/// @nodoc
class RecoveryMode {
  static const fast = RecoveryMode._('FAST');
  static const optimal = RecoveryMode._('OPTIMAL');

  final String value;

  const RecoveryMode._(this.value);

  static const values = [fast, optimal];

  static RecoveryMode fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => RecoveryMode._(value));

  @override
  bool operator ==(other) => other is RecoveryMode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class LastLaunchResult {
  static const notStarted = LastLaunchResult._('NOT_STARTED');
  static const pending = LastLaunchResult._('PENDING');
  static const succeeded = LastLaunchResult._('SUCCEEDED');
  static const failed = LastLaunchResult._('FAILED');

  final String value;

  const LastLaunchResult._(this.value);

  static const values = [notStarted, pending, succeeded, failed];

  static LastLaunchResult fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => LastLaunchResult._(value));

  @override
  bool operator ==(other) => other is LastLaunchResult && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information about Data Replication
///
/// @nodoc
class DataReplicationInfo {
  /// Error in data replication.
  final DataReplicationError? dataReplicationError;

  /// Information about whether the data replication has been initiated.
  final DataReplicationInitiation? dataReplicationInitiation;

  /// The state of the data replication.
  final DataReplicationState? dataReplicationState;

  /// An estimate of when the data replication will be completed.
  final String? etaDateTime;

  /// Data replication lag duration.
  final String? lagDuration;

  /// The disks that should be replicated.
  final List<DataReplicationInfoReplicatedDisk>? replicatedDisks;

  /// AWS Availability zone into which data is being replicated.
  final String? stagingAvailabilityZone;

  /// The ARN of the staging Outpost
  final String? stagingOutpostArn;

  DataReplicationInfo({
    this.dataReplicationError,
    this.dataReplicationInitiation,
    this.dataReplicationState,
    this.etaDateTime,
    this.lagDuration,
    this.replicatedDisks,
    this.stagingAvailabilityZone,
    this.stagingOutpostArn,
  });

  factory DataReplicationInfo.fromJson(Map<String, dynamic> json) {
    return DataReplicationInfo(
      dataReplicationError: json['dataReplicationError'] != null
          ? DataReplicationError.fromJson(
              json['dataReplicationError'] as Map<String, dynamic>)
          : null,
      dataReplicationInitiation: json['dataReplicationInitiation'] != null
          ? DataReplicationInitiation.fromJson(
              json['dataReplicationInitiation'] as Map<String, dynamic>)
          : null,
      dataReplicationState: (json['dataReplicationState'] as String?)
          ?.let(DataReplicationState.fromString),
      etaDateTime: json['etaDateTime'] as String?,
      lagDuration: json['lagDuration'] as String?,
      replicatedDisks: (json['replicatedDisks'] as List?)
          ?.nonNulls
          .map((e) => DataReplicationInfoReplicatedDisk.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      stagingAvailabilityZone: json['stagingAvailabilityZone'] as String?,
      stagingOutpostArn: json['stagingOutpostArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dataReplicationError = this.dataReplicationError;
    final dataReplicationInitiation = this.dataReplicationInitiation;
    final dataReplicationState = this.dataReplicationState;
    final etaDateTime = this.etaDateTime;
    final lagDuration = this.lagDuration;
    final replicatedDisks = this.replicatedDisks;
    final stagingAvailabilityZone = this.stagingAvailabilityZone;
    final stagingOutpostArn = this.stagingOutpostArn;
    return {
      if (dataReplicationError != null)
        'dataReplicationError': dataReplicationError,
      if (dataReplicationInitiation != null)
        'dataReplicationInitiation': dataReplicationInitiation,
      if (dataReplicationState != null)
        'dataReplicationState': dataReplicationState.value,
      if (etaDateTime != null) 'etaDateTime': etaDateTime,
      if (lagDuration != null) 'lagDuration': lagDuration,
      if (replicatedDisks != null) 'replicatedDisks': replicatedDisks,
      if (stagingAvailabilityZone != null)
        'stagingAvailabilityZone': stagingAvailabilityZone,
      if (stagingOutpostArn != null) 'stagingOutpostArn': stagingOutpostArn,
    };
  }
}

/// An object representing the Source Server Lifecycle.
///
/// @nodoc
class LifeCycle {
  /// The date and time of when the Source Server was added to the service.
  final String? addedToServiceDateTime;

  /// The amount of time that the Source Server has been replicating for.
  final String? elapsedReplicationDuration;

  /// The date and time of the first byte that was replicated from the Source
  /// Server.
  final String? firstByteDateTime;

  /// An object containing information regarding the last launch of the Source
  /// Server.
  final LifeCycleLastLaunch? lastLaunch;

  /// The date and time this Source Server was last seen by the service.
  final String? lastSeenByServiceDateTime;

  LifeCycle({
    this.addedToServiceDateTime,
    this.elapsedReplicationDuration,
    this.firstByteDateTime,
    this.lastLaunch,
    this.lastSeenByServiceDateTime,
  });

  factory LifeCycle.fromJson(Map<String, dynamic> json) {
    return LifeCycle(
      addedToServiceDateTime: json['addedToServiceDateTime'] as String?,
      elapsedReplicationDuration: json['elapsedReplicationDuration'] as String?,
      firstByteDateTime: json['firstByteDateTime'] as String?,
      lastLaunch: json['lastLaunch'] != null
          ? LifeCycleLastLaunch.fromJson(
              json['lastLaunch'] as Map<String, dynamic>)
          : null,
      lastSeenByServiceDateTime: json['lastSeenByServiceDateTime'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final addedToServiceDateTime = this.addedToServiceDateTime;
    final elapsedReplicationDuration = this.elapsedReplicationDuration;
    final firstByteDateTime = this.firstByteDateTime;
    final lastLaunch = this.lastLaunch;
    final lastSeenByServiceDateTime = this.lastSeenByServiceDateTime;
    return {
      if (addedToServiceDateTime != null)
        'addedToServiceDateTime': addedToServiceDateTime,
      if (elapsedReplicationDuration != null)
        'elapsedReplicationDuration': elapsedReplicationDuration,
      if (firstByteDateTime != null) 'firstByteDateTime': firstByteDateTime,
      if (lastLaunch != null) 'lastLaunch': lastLaunch,
      if (lastSeenByServiceDateTime != null)
        'lastSeenByServiceDateTime': lastSeenByServiceDateTime,
    };
  }
}

/// Properties of the Source Server machine.
///
/// @nodoc
class SourceProperties {
  /// An array of CPUs.
  final List<CPU>? cpus;

  /// An array of disks.
  final List<Disk>? disks;

  /// Hints used to uniquely identify a machine.
  final IdentificationHints? identificationHints;

  /// The date and time the Source Properties were last updated on.
  final String? lastUpdatedDateTime;

  /// An array of network interfaces.
  final List<NetworkInterface>? networkInterfaces;

  /// Operating system.
  final OS? os;

  /// The amount of RAM in bytes.
  final int? ramBytes;

  /// The recommended EC2 instance type that will be used when recovering the
  /// Source Server.
  final String? recommendedInstanceType;

  /// Are EC2 nitro instance types supported when recovering the Source Server.
  final bool? supportsNitroInstances;

  SourceProperties({
    this.cpus,
    this.disks,
    this.identificationHints,
    this.lastUpdatedDateTime,
    this.networkInterfaces,
    this.os,
    this.ramBytes,
    this.recommendedInstanceType,
    this.supportsNitroInstances,
  });

  factory SourceProperties.fromJson(Map<String, dynamic> json) {
    return SourceProperties(
      cpus: (json['cpus'] as List?)
          ?.nonNulls
          .map((e) => CPU.fromJson(e as Map<String, dynamic>))
          .toList(),
      disks: (json['disks'] as List?)
          ?.nonNulls
          .map((e) => Disk.fromJson(e as Map<String, dynamic>))
          .toList(),
      identificationHints: json['identificationHints'] != null
          ? IdentificationHints.fromJson(
              json['identificationHints'] as Map<String, dynamic>)
          : null,
      lastUpdatedDateTime: json['lastUpdatedDateTime'] as String?,
      networkInterfaces: (json['networkInterfaces'] as List?)
          ?.nonNulls
          .map((e) => NetworkInterface.fromJson(e as Map<String, dynamic>))
          .toList(),
      os: json['os'] != null
          ? OS.fromJson(json['os'] as Map<String, dynamic>)
          : null,
      ramBytes: json['ramBytes'] as int?,
      recommendedInstanceType: json['recommendedInstanceType'] as String?,
      supportsNitroInstances: json['supportsNitroInstances'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final cpus = this.cpus;
    final disks = this.disks;
    final identificationHints = this.identificationHints;
    final lastUpdatedDateTime = this.lastUpdatedDateTime;
    final networkInterfaces = this.networkInterfaces;
    final os = this.os;
    final ramBytes = this.ramBytes;
    final recommendedInstanceType = this.recommendedInstanceType;
    final supportsNitroInstances = this.supportsNitroInstances;
    return {
      if (cpus != null) 'cpus': cpus,
      if (disks != null) 'disks': disks,
      if (identificationHints != null)
        'identificationHints': identificationHints,
      if (lastUpdatedDateTime != null)
        'lastUpdatedDateTime': lastUpdatedDateTime,
      if (networkInterfaces != null) 'networkInterfaces': networkInterfaces,
      if (os != null) 'os': os,
      if (ramBytes != null) 'ramBytes': ramBytes,
      if (recommendedInstanceType != null)
        'recommendedInstanceType': recommendedInstanceType,
      if (supportsNitroInstances != null)
        'supportsNitroInstances': supportsNitroInstances,
    };
  }
}

/// Staging information related to source server.
///
/// @nodoc
class StagingArea {
  /// Shows an error message that occurred when DRS tried to access the staging
  /// source server. In this case StagingArea$status will have value
  /// EXTENSION_ERROR
  final String? errorMessage;

  /// Account ID of the account to which source server belongs. If this source
  /// server is extended - shows Account ID of staging source server.
  final String? stagingAccountID;

  /// Arn of the staging source server if this source server is extended
  final String? stagingSourceServerArn;

  /// Status of Source server extension. Possible values: (a) NOT_EXTENDED - This
  /// is a source server that is replicating in the current account. (b) EXTENDED
  /// - Source server is extended from a staging source server. In this case, the
  /// value of stagingSourceServerArn is pointing to the Arn of the source server
  /// in the staging account. (c) EXTENSION_ERROR - Some issue occurred when
  /// accessing staging source server. In this case, errorMessage field will
  /// contain an error message that explains what happened.
  final ExtensionStatus? status;

  StagingArea({
    this.errorMessage,
    this.stagingAccountID,
    this.stagingSourceServerArn,
    this.status,
  });

  factory StagingArea.fromJson(Map<String, dynamic> json) {
    return StagingArea(
      errorMessage: json['errorMessage'] as String?,
      stagingAccountID: json['stagingAccountID'] as String?,
      stagingSourceServerArn: json['stagingSourceServerArn'] as String?,
      status: (json['status'] as String?)?.let(ExtensionStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final errorMessage = this.errorMessage;
    final stagingAccountID = this.stagingAccountID;
    final stagingSourceServerArn = this.stagingSourceServerArn;
    final status = this.status;
    return {
      if (errorMessage != null) 'errorMessage': errorMessage,
      if (stagingAccountID != null) 'stagingAccountID': stagingAccountID,
      if (stagingSourceServerArn != null)
        'stagingSourceServerArn': stagingSourceServerArn,
      if (status != null) 'status': status.value,
    };
  }
}

/// Properties of the cloud environment where this Source Server originated
/// from.
///
/// @nodoc
class SourceCloudProperties {
  /// AWS Account ID for an EC2-originated Source Server.
  final String? originAccountID;

  /// AWS Availability Zone for an EC2-originated Source Server.
  final String? originAvailabilityZone;

  /// AWS Region for an EC2-originated Source Server.
  final String? originRegion;

  /// The ARN of the source Outpost
  final String? sourceOutpostArn;

  SourceCloudProperties({
    this.originAccountID,
    this.originAvailabilityZone,
    this.originRegion,
    this.sourceOutpostArn,
  });

  factory SourceCloudProperties.fromJson(Map<String, dynamic> json) {
    return SourceCloudProperties(
      originAccountID: json['originAccountID'] as String?,
      originAvailabilityZone: json['originAvailabilityZone'] as String?,
      originRegion: json['originRegion'] as String?,
      sourceOutpostArn: json['sourceOutpostArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final originAccountID = this.originAccountID;
    final originAvailabilityZone = this.originAvailabilityZone;
    final originRegion = this.originRegion;
    final sourceOutpostArn = this.sourceOutpostArn;
    return {
      if (originAccountID != null) 'originAccountID': originAccountID,
      if (originAvailabilityZone != null)
        'originAvailabilityZone': originAvailabilityZone,
      if (originRegion != null) 'originRegion': originRegion,
      if (sourceOutpostArn != null) 'sourceOutpostArn': sourceOutpostArn,
    };
  }
}

/// Replication direction designates if this is a failover replication, or a
/// failback replication. When a DRS agent is installed on an instance, the
/// replication direction is failover. In cases where a recovery launch was made
/// in the recovery location and a new recovery instance was created, and then a
/// failback replication was initiated from that recovery instance back to the
/// origin location, then the replication direction will be failback.
///
/// @nodoc
class ReplicationDirection {
  static const failover = ReplicationDirection._('FAILOVER');
  static const failback = ReplicationDirection._('FAILBACK');

  final String value;

  const ReplicationDirection._(this.value);

  static const values = [failover, failback];

  static ReplicationDirection fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ReplicationDirection._(value));

  @override
  bool operator ==(other) =>
      other is ReplicationDirection && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ExtensionStatus {
  static const extended = ExtensionStatus._('EXTENDED');
  static const extensionError = ExtensionStatus._('EXTENSION_ERROR');
  static const notExtended = ExtensionStatus._('NOT_EXTENDED');

  final String value;

  const ExtensionStatus._(this.value);

  static const values = [extended, extensionError, notExtended];

  static ExtensionStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ExtensionStatus._(value));

  @override
  bool operator ==(other) => other is ExtensionStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Hints used to uniquely identify a machine.
///
/// @nodoc
class IdentificationHints {
  /// AWS Instance ID identification hint.
  final String? awsInstanceID;

  /// Fully Qualified Domain Name identification hint.
  final String? fqdn;

  /// Hostname identification hint.
  final String? hostname;

  /// vCenter VM path identification hint.
  final String? vmWareUuid;

  IdentificationHints({
    this.awsInstanceID,
    this.fqdn,
    this.hostname,
    this.vmWareUuid,
  });

  factory IdentificationHints.fromJson(Map<String, dynamic> json) {
    return IdentificationHints(
      awsInstanceID: json['awsInstanceID'] as String?,
      fqdn: json['fqdn'] as String?,
      hostname: json['hostname'] as String?,
      vmWareUuid: json['vmWareUuid'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final awsInstanceID = this.awsInstanceID;
    final fqdn = this.fqdn;
    final hostname = this.hostname;
    final vmWareUuid = this.vmWareUuid;
    return {
      if (awsInstanceID != null) 'awsInstanceID': awsInstanceID,
      if (fqdn != null) 'fqdn': fqdn,
      if (hostname != null) 'hostname': hostname,
      if (vmWareUuid != null) 'vmWareUuid': vmWareUuid,
    };
  }
}

/// Operating System.
///
/// @nodoc
class OS {
  /// The long name of the Operating System.
  final String? fullString;

  OS({
    this.fullString,
  });

  factory OS.fromJson(Map<String, dynamic> json) {
    return OS(
      fullString: json['fullString'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final fullString = this.fullString;
    return {
      if (fullString != null) 'fullString': fullString,
    };
  }
}

/// Information about a server's CPU.
///
/// @nodoc
class CPU {
  /// The number of CPU cores.
  final int? cores;

  /// The model name of the CPU.
  final String? modelName;

  CPU({
    this.cores,
    this.modelName,
  });

  factory CPU.fromJson(Map<String, dynamic> json) {
    return CPU(
      cores: json['cores'] as int?,
      modelName: json['modelName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final cores = this.cores;
    final modelName = this.modelName;
    return {
      if (cores != null) 'cores': cores,
      if (modelName != null) 'modelName': modelName,
    };
  }
}

/// An object representing a data storage device on a server.
///
/// @nodoc
class Disk {
  /// The amount of storage on the disk in bytes.
  final int? bytes;

  /// The disk or device name.
  final String? deviceName;

  Disk({
    this.bytes,
    this.deviceName,
  });

  factory Disk.fromJson(Map<String, dynamic> json) {
    return Disk(
      bytes: json['bytes'] as int?,
      deviceName: json['deviceName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final bytes = this.bytes;
    final deviceName = this.deviceName;
    return {
      if (bytes != null) 'bytes': bytes,
      if (deviceName != null) 'deviceName': deviceName,
    };
  }
}

/// Network interface.
///
/// @nodoc
class NetworkInterface {
  /// Network interface IPs.
  final List<String>? ips;

  /// Whether this is the primary network interface.
  final bool? isPrimary;

  /// The MAC address of the network interface.
  final String? macAddress;

  NetworkInterface({
    this.ips,
    this.isPrimary,
    this.macAddress,
  });

  factory NetworkInterface.fromJson(Map<String, dynamic> json) {
    return NetworkInterface(
      ips: (json['ips'] as List?)?.nonNulls.map((e) => e as String).toList(),
      isPrimary: json['isPrimary'] as bool?,
      macAddress: json['macAddress'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final ips = this.ips;
    final isPrimary = this.isPrimary;
    final macAddress = this.macAddress;
    return {
      if (ips != null) 'ips': ips,
      if (isPrimary != null) 'isPrimary': isPrimary,
      if (macAddress != null) 'macAddress': macAddress,
    };
  }
}

/// An object containing information regarding the last launch of a Source
/// Server.
///
/// @nodoc
class LifeCycleLastLaunch {
  /// An object containing information regarding the initiation of the last launch
  /// of a Source Server.
  final LifeCycleLastLaunchInitiated? initiated;

  /// Status of Source Server's last launch.
  final LaunchStatus? status;

  LifeCycleLastLaunch({
    this.initiated,
    this.status,
  });

  factory LifeCycleLastLaunch.fromJson(Map<String, dynamic> json) {
    return LifeCycleLastLaunch(
      initiated: json['initiated'] != null
          ? LifeCycleLastLaunchInitiated.fromJson(
              json['initiated'] as Map<String, dynamic>)
          : null,
      status: (json['status'] as String?)?.let(LaunchStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final initiated = this.initiated;
    final status = this.status;
    return {
      if (initiated != null) 'initiated': initiated,
      if (status != null) 'status': status.value,
    };
  }
}

/// An object containing information regarding the initiation of the last launch
/// of a Source Server.
///
/// @nodoc
class LifeCycleLastLaunchInitiated {
  /// The date and time the last Source Server launch was initiated.
  final String? apiCallDateTime;

  /// The ID of the Job that was used to last launch the Source Server.
  final String? jobID;

  /// The Job type that was used to last launch the Source Server.
  final LastLaunchType? type;

  LifeCycleLastLaunchInitiated({
    this.apiCallDateTime,
    this.jobID,
    this.type,
  });

  factory LifeCycleLastLaunchInitiated.fromJson(Map<String, dynamic> json) {
    return LifeCycleLastLaunchInitiated(
      apiCallDateTime: json['apiCallDateTime'] as String?,
      jobID: json['jobID'] as String?,
      type: (json['type'] as String?)?.let(LastLaunchType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final apiCallDateTime = this.apiCallDateTime;
    final jobID = this.jobID;
    final type = this.type;
    return {
      if (apiCallDateTime != null) 'apiCallDateTime': apiCallDateTime,
      if (jobID != null) 'jobID': jobID,
      if (type != null) 'type': type.value,
    };
  }
}

/// @nodoc
class LastLaunchType {
  static const recovery = LastLaunchType._('RECOVERY');
  static const drill = LastLaunchType._('DRILL');

  final String value;

  const LastLaunchType._(this.value);

  static const values = [recovery, drill];

  static LastLaunchType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => LastLaunchType._(value));

  @override
  bool operator ==(other) => other is LastLaunchType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class DataReplicationState {
  static const stopped = DataReplicationState._('STOPPED');
  static const initiating = DataReplicationState._('INITIATING');
  static const initialSync = DataReplicationState._('INITIAL_SYNC');
  static const backlog = DataReplicationState._('BACKLOG');
  static const creatingSnapshot = DataReplicationState._('CREATING_SNAPSHOT');
  static const continuous = DataReplicationState._('CONTINUOUS');
  static const paused = DataReplicationState._('PAUSED');
  static const rescan = DataReplicationState._('RESCAN');
  static const stalled = DataReplicationState._('STALLED');
  static const disconnected = DataReplicationState._('DISCONNECTED');

  final String value;

  const DataReplicationState._(this.value);

  static const values = [
    stopped,
    initiating,
    initialSync,
    backlog,
    creatingSnapshot,
    continuous,
    paused,
    rescan,
    stalled,
    disconnected
  ];

  static DataReplicationState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DataReplicationState._(value));

  @override
  bool operator ==(other) =>
      other is DataReplicationState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Data replication initiation.
///
/// @nodoc
class DataReplicationInitiation {
  /// The date and time of the next attempt to initiate data replication.
  final String? nextAttemptDateTime;

  /// The date and time of the current attempt to initiate data replication.
  final String? startDateTime;

  /// The steps of the current attempt to initiate data replication.
  final List<DataReplicationInitiationStep>? steps;

  DataReplicationInitiation({
    this.nextAttemptDateTime,
    this.startDateTime,
    this.steps,
  });

  factory DataReplicationInitiation.fromJson(Map<String, dynamic> json) {
    return DataReplicationInitiation(
      nextAttemptDateTime: json['nextAttemptDateTime'] as String?,
      startDateTime: json['startDateTime'] as String?,
      steps: (json['steps'] as List?)
          ?.nonNulls
          .map((e) =>
              DataReplicationInitiationStep.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextAttemptDateTime = this.nextAttemptDateTime;
    final startDateTime = this.startDateTime;
    final steps = this.steps;
    return {
      if (nextAttemptDateTime != null)
        'nextAttemptDateTime': nextAttemptDateTime,
      if (startDateTime != null) 'startDateTime': startDateTime,
      if (steps != null) 'steps': steps,
    };
  }
}

/// Error in data replication.
///
/// @nodoc
class DataReplicationError {
  /// Error in data replication.
  final DataReplicationErrorString? error;

  /// Error in data replication.
  final String? rawError;

  DataReplicationError({
    this.error,
    this.rawError,
  });

  factory DataReplicationError.fromJson(Map<String, dynamic> json) {
    return DataReplicationError(
      error: (json['error'] as String?)
          ?.let(DataReplicationErrorString.fromString),
      rawError: json['rawError'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final error = this.error;
    final rawError = this.rawError;
    return {
      if (error != null) 'error': error.value,
      if (rawError != null) 'rawError': rawError,
    };
  }
}

/// @nodoc
class DataReplicationErrorString {
  static const agentNotSeen = DataReplicationErrorString._('AGENT_NOT_SEEN');
  static const snapshotsFailure =
      DataReplicationErrorString._('SNAPSHOTS_FAILURE');
  static const notConverging = DataReplicationErrorString._('NOT_CONVERGING');
  static const unstableNetwork =
      DataReplicationErrorString._('UNSTABLE_NETWORK');
  static const failedToCreateSecurityGroup =
      DataReplicationErrorString._('FAILED_TO_CREATE_SECURITY_GROUP');
  static const failedToLaunchReplicationServer =
      DataReplicationErrorString._('FAILED_TO_LAUNCH_REPLICATION_SERVER');
  static const failedToBootReplicationServer =
      DataReplicationErrorString._('FAILED_TO_BOOT_REPLICATION_SERVER');
  static const failedToAuthenticateWithService =
      DataReplicationErrorString._('FAILED_TO_AUTHENTICATE_WITH_SERVICE');
  static const failedToDownloadReplicationSoftware =
      DataReplicationErrorString._('FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE');
  static const failedToCreateStagingDisks =
      DataReplicationErrorString._('FAILED_TO_CREATE_STAGING_DISKS');
  static const failedToAttachStagingDisks =
      DataReplicationErrorString._('FAILED_TO_ATTACH_STAGING_DISKS');
  static const failedToPairReplicationServerWithAgent =
      DataReplicationErrorString._(
          'FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT');
  static const failedToConnectAgentToReplicationServer =
      DataReplicationErrorString._(
          'FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER');
  static const failedToStartDataTransfer =
      DataReplicationErrorString._('FAILED_TO_START_DATA_TRANSFER');

  final String value;

  const DataReplicationErrorString._(this.value);

  static const values = [
    agentNotSeen,
    snapshotsFailure,
    notConverging,
    unstableNetwork,
    failedToCreateSecurityGroup,
    failedToLaunchReplicationServer,
    failedToBootReplicationServer,
    failedToAuthenticateWithService,
    failedToDownloadReplicationSoftware,
    failedToCreateStagingDisks,
    failedToAttachStagingDisks,
    failedToPairReplicationServerWithAgent,
    failedToConnectAgentToReplicationServer,
    failedToStartDataTransfer
  ];

  static DataReplicationErrorString fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DataReplicationErrorString._(value));

  @override
  bool operator ==(other) =>
      other is DataReplicationErrorString && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Data replication initiation step.
///
/// @nodoc
class DataReplicationInitiationStep {
  /// The name of the step.
  final DataReplicationInitiationStepName? name;

  /// The status of the step.
  final DataReplicationInitiationStepStatus? status;

  DataReplicationInitiationStep({
    this.name,
    this.status,
  });

  factory DataReplicationInitiationStep.fromJson(Map<String, dynamic> json) {
    return DataReplicationInitiationStep(
      name: (json['name'] as String?)
          ?.let(DataReplicationInitiationStepName.fromString),
      status: (json['status'] as String?)
          ?.let(DataReplicationInitiationStepStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final status = this.status;
    return {
      if (name != null) 'name': name.value,
      if (status != null) 'status': status.value,
    };
  }
}

/// @nodoc
class DataReplicationInitiationStepName {
  static const wait = DataReplicationInitiationStepName._('WAIT');
  static const createSecurityGroup =
      DataReplicationInitiationStepName._('CREATE_SECURITY_GROUP');
  static const launchReplicationServer =
      DataReplicationInitiationStepName._('LAUNCH_REPLICATION_SERVER');
  static const bootReplicationServer =
      DataReplicationInitiationStepName._('BOOT_REPLICATION_SERVER');
  static const authenticateWithService =
      DataReplicationInitiationStepName._('AUTHENTICATE_WITH_SERVICE');
  static const downloadReplicationSoftware =
      DataReplicationInitiationStepName._('DOWNLOAD_REPLICATION_SOFTWARE');
  static const createStagingDisks =
      DataReplicationInitiationStepName._('CREATE_STAGING_DISKS');
  static const attachStagingDisks =
      DataReplicationInitiationStepName._('ATTACH_STAGING_DISKS');
  static const pairReplicationServerWithAgent =
      DataReplicationInitiationStepName._('PAIR_REPLICATION_SERVER_WITH_AGENT');
  static const connectAgentToReplicationServer =
      DataReplicationInitiationStepName._(
          'CONNECT_AGENT_TO_REPLICATION_SERVER');
  static const startDataTransfer =
      DataReplicationInitiationStepName._('START_DATA_TRANSFER');

  final String value;

  const DataReplicationInitiationStepName._(this.value);

  static const values = [
    wait,
    createSecurityGroup,
    launchReplicationServer,
    bootReplicationServer,
    authenticateWithService,
    downloadReplicationSoftware,
    createStagingDisks,
    attachStagingDisks,
    pairReplicationServerWithAgent,
    connectAgentToReplicationServer,
    startDataTransfer
  ];

  static DataReplicationInitiationStepName fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DataReplicationInitiationStepName._(value));

  @override
  bool operator ==(other) =>
      other is DataReplicationInitiationStepName && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class DataReplicationInitiationStepStatus {
  static const notStarted =
      DataReplicationInitiationStepStatus._('NOT_STARTED');
  static const inProgress =
      DataReplicationInitiationStepStatus._('IN_PROGRESS');
  static const succeeded = DataReplicationInitiationStepStatus._('SUCCEEDED');
  static const failed = DataReplicationInitiationStepStatus._('FAILED');
  static const skipped = DataReplicationInitiationStepStatus._('SKIPPED');

  final String value;

  const DataReplicationInitiationStepStatus._(this.value);

  static const values = [notStarted, inProgress, succeeded, failed, skipped];

  static DataReplicationInitiationStepStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DataReplicationInitiationStepStatus._(value));

  @override
  bool operator ==(other) =>
      other is DataReplicationInitiationStepStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A disk that should be replicated.
///
/// @nodoc
class DataReplicationInfoReplicatedDisk {
  /// The size of the replication backlog in bytes.
  final int? backloggedStorageBytes;

  /// The name of the device.
  final String? deviceName;

  /// The amount of data replicated so far in bytes.
  final int? replicatedStorageBytes;

  /// The amount of data to be rescanned in bytes.
  final int? rescannedStorageBytes;

  /// The total amount of data to be replicated in bytes.
  final int? totalStorageBytes;

  /// The status of the volume.
  final VolumeStatus? volumeStatus;

  DataReplicationInfoReplicatedDisk({
    this.backloggedStorageBytes,
    this.deviceName,
    this.replicatedStorageBytes,
    this.rescannedStorageBytes,
    this.totalStorageBytes,
    this.volumeStatus,
  });

  factory DataReplicationInfoReplicatedDisk.fromJson(
      Map<String, dynamic> json) {
    return DataReplicationInfoReplicatedDisk(
      backloggedStorageBytes: json['backloggedStorageBytes'] as int?,
      deviceName: json['deviceName'] as String?,
      replicatedStorageBytes: json['replicatedStorageBytes'] as int?,
      rescannedStorageBytes: json['rescannedStorageBytes'] as int?,
      totalStorageBytes: json['totalStorageBytes'] as int?,
      volumeStatus:
          (json['volumeStatus'] as String?)?.let(VolumeStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final backloggedStorageBytes = this.backloggedStorageBytes;
    final deviceName = this.deviceName;
    final replicatedStorageBytes = this.replicatedStorageBytes;
    final rescannedStorageBytes = this.rescannedStorageBytes;
    final totalStorageBytes = this.totalStorageBytes;
    final volumeStatus = this.volumeStatus;
    return {
      if (backloggedStorageBytes != null)
        'backloggedStorageBytes': backloggedStorageBytes,
      if (deviceName != null) 'deviceName': deviceName,
      if (replicatedStorageBytes != null)
        'replicatedStorageBytes': replicatedStorageBytes,
      if (rescannedStorageBytes != null)
        'rescannedStorageBytes': rescannedStorageBytes,
      if (totalStorageBytes != null) 'totalStorageBytes': totalStorageBytes,
      if (volumeStatus != null) 'volumeStatus': volumeStatus.value,
    };
  }
}

/// @nodoc
class VolumeStatus {
  static const regular = VolumeStatus._('REGULAR');
  static const containsMarketplaceProductCodes =
      VolumeStatus._('CONTAINS_MARKETPLACE_PRODUCT_CODES');
  static const missingVolumeAttributes =
      VolumeStatus._('MISSING_VOLUME_ATTRIBUTES');
  static const missingVolumeAttributesAndPrecheckUnavailable =
      VolumeStatus._('MISSING_VOLUME_ATTRIBUTES_AND_PRECHECK_UNAVAILABLE');
  static const pending = VolumeStatus._('PENDING');

  final String value;

  const VolumeStatus._(this.value);

  static const values = [
    regular,
    containsMarketplaceProductCodes,
    missingVolumeAttributes,
    missingVolumeAttributesAndPrecheckUnavailable,
    pending
  ];

  static VolumeStatus fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => VolumeStatus._(value));

  @override
  bool operator ==(other) => other is VolumeStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A snapshot of a Source Server used during recovery.
///
/// @nodoc
class RecoverySnapshot {
  /// The timestamp of when we expect the snapshot to be taken.
  final String expectedTimestamp;

  /// The ID of the Recovery Snapshot.
  final String snapshotID;

  /// The ID of the Source Server that the snapshot was taken for.
  final String sourceServerID;

  /// A list of EBS snapshots.
  final List<String>? ebsSnapshots;

  /// The actual timestamp that the snapshot was taken.
  final String? timestamp;

  RecoverySnapshot({
    required this.expectedTimestamp,
    required this.snapshotID,
    required this.sourceServerID,
    this.ebsSnapshots,
    this.timestamp,
  });

  factory RecoverySnapshot.fromJson(Map<String, dynamic> json) {
    return RecoverySnapshot(
      expectedTimestamp: (json['expectedTimestamp'] as String?) ?? '',
      snapshotID: (json['snapshotID'] as String?) ?? '',
      sourceServerID: (json['sourceServerID'] as String?) ?? '',
      ebsSnapshots: (json['ebsSnapshots'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      timestamp: json['timestamp'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final expectedTimestamp = this.expectedTimestamp;
    final snapshotID = this.snapshotID;
    final sourceServerID = this.sourceServerID;
    final ebsSnapshots = this.ebsSnapshots;
    final timestamp = this.timestamp;
    return {
      'expectedTimestamp': expectedTimestamp,
      'snapshotID': snapshotID,
      'sourceServerID': sourceServerID,
      if (ebsSnapshots != null) 'ebsSnapshots': ebsSnapshots,
      if (timestamp != null) 'timestamp': timestamp,
    };
  }
}

/// A set of filters by which to return Recovery Snapshots.
///
/// @nodoc
class DescribeRecoverySnapshotsRequestFilters {
  /// The start date in a date range query.
  final String? fromDateTime;

  /// The end date in a date range query.
  final String? toDateTime;

  DescribeRecoverySnapshotsRequestFilters({
    this.fromDateTime,
    this.toDateTime,
  });

  Map<String, dynamic> toJson() {
    final fromDateTime = this.fromDateTime;
    final toDateTime = this.toDateTime;
    return {
      if (fromDateTime != null) 'fromDateTime': fromDateTime,
      if (toDateTime != null) 'toDateTime': toDateTime,
    };
  }
}

/// @nodoc
class RecoverySnapshotsOrder {
  static const asc = RecoverySnapshotsOrder._('ASC');
  static const desc = RecoverySnapshotsOrder._('DESC');

  final String value;

  const RecoverySnapshotsOrder._(this.value);

  static const values = [asc, desc];

  static RecoverySnapshotsOrder fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => RecoverySnapshotsOrder._(value));

  @override
  bool operator ==(other) =>
      other is RecoverySnapshotsOrder && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A set of filters by which to return Source Servers.
///
/// @nodoc
class DescribeSourceServersRequestFilters {
  /// An ID that describes the hardware of the Source Server. This is either an
  /// EC2 instance id, a VMware uuid or a mac address.
  final String? hardwareId;

  /// An array of Source Servers IDs that should be returned. An empty array means
  /// all Source Servers.
  final List<String>? sourceServerIDs;

  /// An array of staging account IDs that extended source servers belong to. An
  /// empty array means all source servers will be shown.
  final List<String>? stagingAccountIDs;

  DescribeSourceServersRequestFilters({
    this.hardwareId,
    this.sourceServerIDs,
    this.stagingAccountIDs,
  });

  Map<String, dynamic> toJson() {
    final hardwareId = this.hardwareId;
    final sourceServerIDs = this.sourceServerIDs;
    final stagingAccountIDs = this.stagingAccountIDs;
    return {
      if (hardwareId != null) 'hardwareId': hardwareId,
      if (sourceServerIDs != null) 'sourceServerIDs': sourceServerIDs,
      if (stagingAccountIDs != null) 'stagingAccountIDs': stagingAccountIDs,
    };
  }
}

/// An object representing the Source Network to recover.
///
/// @nodoc
class StartSourceNetworkRecoveryRequestNetworkEntry {
  /// The ID of the Source Network you want to recover.
  final String sourceNetworkID;

  /// CloudFormation stack name to be used for recovering the network.
  final String? cfnStackName;

  StartSourceNetworkRecoveryRequestNetworkEntry({
    required this.sourceNetworkID,
    this.cfnStackName,
  });

  Map<String, dynamic> toJson() {
    final sourceNetworkID = this.sourceNetworkID;
    final cfnStackName = this.cfnStackName;
    return {
      'sourceNetworkID': sourceNetworkID,
      if (cfnStackName != null) 'cfnStackName': cfnStackName,
    };
  }
}

/// The ARN of the Source Network.
///
/// @nodoc
class SourceNetwork {
  /// The ARN of the Source Network.
  final String? arn;

  /// CloudFormation stack name that was deployed for recovering the Source
  /// Network.
  final String? cfnStackName;

  /// An object containing information regarding the last recovery of the Source
  /// Network.
  final RecoveryLifeCycle? lastRecovery;

  /// ID of the recovered VPC following Source Network recovery.
  final String? launchedVpcID;

  /// Status of Source Network Replication. Possible values: (a) STOPPED - Source
  /// Network is not replicating. (b) IN_PROGRESS - Source Network is being
  /// replicated. (c) PROTECTED - Source Network was replicated successfully and
  /// is being synchronized for changes. (d) ERROR - Source Network replication
  /// has failed
  final ReplicationStatus? replicationStatus;

  /// Error details in case Source Network replication status is ERROR.
  final String? replicationStatusDetails;

  /// Account ID containing the VPC protected by the Source Network.
  final String? sourceAccountID;

  /// Source Network ID.
  final String? sourceNetworkID;

  /// Region containing the VPC protected by the Source Network.
  final String? sourceRegion;

  /// VPC ID protected by the Source Network.
  final String? sourceVpcID;

  /// A list of tags associated with the Source Network.
  final Map<String, String>? tags;

  SourceNetwork({
    this.arn,
    this.cfnStackName,
    this.lastRecovery,
    this.launchedVpcID,
    this.replicationStatus,
    this.replicationStatusDetails,
    this.sourceAccountID,
    this.sourceNetworkID,
    this.sourceRegion,
    this.sourceVpcID,
    this.tags,
  });

  factory SourceNetwork.fromJson(Map<String, dynamic> json) {
    return SourceNetwork(
      arn: json['arn'] as String?,
      cfnStackName: json['cfnStackName'] as String?,
      lastRecovery: json['lastRecovery'] != null
          ? RecoveryLifeCycle.fromJson(
              json['lastRecovery'] as Map<String, dynamic>)
          : null,
      launchedVpcID: json['launchedVpcID'] as String?,
      replicationStatus: (json['replicationStatus'] as String?)
          ?.let(ReplicationStatus.fromString),
      replicationStatusDetails: json['replicationStatusDetails'] as String?,
      sourceAccountID: json['sourceAccountID'] as String?,
      sourceNetworkID: json['sourceNetworkID'] as String?,
      sourceRegion: json['sourceRegion'] as String?,
      sourceVpcID: json['sourceVpcID'] as String?,
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final cfnStackName = this.cfnStackName;
    final lastRecovery = this.lastRecovery;
    final launchedVpcID = this.launchedVpcID;
    final replicationStatus = this.replicationStatus;
    final replicationStatusDetails = this.replicationStatusDetails;
    final sourceAccountID = this.sourceAccountID;
    final sourceNetworkID = this.sourceNetworkID;
    final sourceRegion = this.sourceRegion;
    final sourceVpcID = this.sourceVpcID;
    final tags = this.tags;
    return {
      if (arn != null) 'arn': arn,
      if (cfnStackName != null) 'cfnStackName': cfnStackName,
      if (lastRecovery != null) 'lastRecovery': lastRecovery,
      if (launchedVpcID != null) 'launchedVpcID': launchedVpcID,
      if (replicationStatus != null)
        'replicationStatus': replicationStatus.value,
      if (replicationStatusDetails != null)
        'replicationStatusDetails': replicationStatusDetails,
      if (sourceAccountID != null) 'sourceAccountID': sourceAccountID,
      if (sourceNetworkID != null) 'sourceNetworkID': sourceNetworkID,
      if (sourceRegion != null) 'sourceRegion': sourceRegion,
      if (sourceVpcID != null) 'sourceVpcID': sourceVpcID,
      if (tags != null) 'tags': tags,
    };
  }
}

/// @nodoc
class ReplicationStatus {
  static const stopped = ReplicationStatus._('STOPPED');
  static const inProgress = ReplicationStatus._('IN_PROGRESS');
  static const protected = ReplicationStatus._('PROTECTED');
  static const error = ReplicationStatus._('ERROR');

  final String value;

  const ReplicationStatus._(this.value);

  static const values = [stopped, inProgress, protected, error];

  static ReplicationStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ReplicationStatus._(value));

  @override
  bool operator ==(other) => other is ReplicationStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// An object representing the Source Network recovery Lifecycle.
///
/// @nodoc
class RecoveryLifeCycle {
  /// The date and time the last Source Network recovery was initiated.
  final DateTime? apiCallDateTime;

  /// The ID of the Job that was used to last recover the Source Network.
  final String? jobID;

  /// The status of the last recovery status of this Source Network.
  final RecoveryResult? lastRecoveryResult;

  RecoveryLifeCycle({
    this.apiCallDateTime,
    this.jobID,
    this.lastRecoveryResult,
  });

  factory RecoveryLifeCycle.fromJson(Map<String, dynamic> json) {
    return RecoveryLifeCycle(
      apiCallDateTime: timeStampFromJson(json['apiCallDateTime']),
      jobID: json['jobID'] as String?,
      lastRecoveryResult: (json['lastRecoveryResult'] as String?)
          ?.let(RecoveryResult.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final apiCallDateTime = this.apiCallDateTime;
    final jobID = this.jobID;
    final lastRecoveryResult = this.lastRecoveryResult;
    return {
      if (apiCallDateTime != null)
        'apiCallDateTime': iso8601ToJson(apiCallDateTime),
      if (jobID != null) 'jobID': jobID,
      if (lastRecoveryResult != null)
        'lastRecoveryResult': lastRecoveryResult.value,
    };
  }
}

/// @nodoc
class RecoveryResult {
  static const notStarted = RecoveryResult._('NOT_STARTED');
  static const inProgress = RecoveryResult._('IN_PROGRESS');
  static const success = RecoveryResult._('SUCCESS');
  static const fail = RecoveryResult._('FAIL');
  static const partialSuccess = RecoveryResult._('PARTIAL_SUCCESS');
  static const associateSuccess = RecoveryResult._('ASSOCIATE_SUCCESS');
  static const associateFail = RecoveryResult._('ASSOCIATE_FAIL');

  final String value;

  const RecoveryResult._(this.value);

  static const values = [
    notStarted,
    inProgress,
    success,
    fail,
    partialSuccess,
    associateSuccess,
    associateFail
  ];

  static RecoveryResult fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => RecoveryResult._(value));

  @override
  bool operator ==(other) => other is RecoveryResult && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A set of filters by which to return Source Networks.
///
/// @nodoc
class DescribeSourceNetworksRequestFilters {
  /// Filter Source Networks by account ID containing the protected VPCs.
  final String? originAccountID;

  /// Filter Source Networks by the region containing the protected VPCs.
  final String? originRegion;

  /// An array of Source Network IDs that should be returned. An empty array means
  /// all Source Networks.
  final List<String>? sourceNetworkIDs;

  DescribeSourceNetworksRequestFilters({
    this.originAccountID,
    this.originRegion,
    this.sourceNetworkIDs,
  });

  Map<String, dynamic> toJson() {
    final originAccountID = this.originAccountID;
    final originRegion = this.originRegion;
    final sourceNetworkIDs = this.sourceNetworkIDs;
    return {
      if (originAccountID != null) 'originAccountID': originAccountID,
      if (originRegion != null) 'originRegion': originRegion,
      if (sourceNetworkIDs != null) 'sourceNetworkIDs': sourceNetworkIDs,
    };
  }
}

/// A Recovery Instance is a replica of a Source Server running on EC2.
///
/// @nodoc
class RecoveryInstance {
  /// The version of the DRS agent installed on the recovery instance
  final String? agentVersion;

  /// The ARN of the Recovery Instance.
  final String? arn;

  /// The Data Replication Info of the Recovery Instance.
  final RecoveryInstanceDataReplicationInfo? dataReplicationInfo;

  /// The EC2 instance ID of the Recovery Instance.
  final String? ec2InstanceID;

  /// The state of the EC2 instance for this Recovery Instance.
  final EC2InstanceState? ec2InstanceState;

  /// An object representing failback related information of the Recovery
  /// Instance.
  final RecoveryInstanceFailback? failback;

  /// Whether this Recovery Instance was created for a drill or for an actual
  /// Recovery event.
  final bool? isDrill;

  /// The ID of the Job that created the Recovery Instance.
  final String? jobID;

  /// AWS availability zone associated with the recovery instance.
  final String? originAvailabilityZone;

  /// Environment (On Premises / AWS) of the instance that the recovery instance
  /// originated from.
  final OriginEnvironment? originEnvironment;

  /// The date and time of the Point in Time (PIT) snapshot that this Recovery
  /// Instance was launched from.
  final String? pointInTimeSnapshotDateTime;

  /// The ID of the Recovery Instance.
  final String? recoveryInstanceID;

  /// Properties of the Recovery Instance machine.
  final RecoveryInstanceProperties? recoveryInstanceProperties;

  /// The ARN of the source Outpost
  final String? sourceOutpostArn;

  /// The Source Server ID that this Recovery Instance is associated with.
  final String? sourceServerID;

  /// An array of tags that are associated with the Recovery Instance.
  final Map<String, String>? tags;

  RecoveryInstance({
    this.agentVersion,
    this.arn,
    this.dataReplicationInfo,
    this.ec2InstanceID,
    this.ec2InstanceState,
    this.failback,
    this.isDrill,
    this.jobID,
    this.originAvailabilityZone,
    this.originEnvironment,
    this.pointInTimeSnapshotDateTime,
    this.recoveryInstanceID,
    this.recoveryInstanceProperties,
    this.sourceOutpostArn,
    this.sourceServerID,
    this.tags,
  });

  factory RecoveryInstance.fromJson(Map<String, dynamic> json) {
    return RecoveryInstance(
      agentVersion: json['agentVersion'] as String?,
      arn: json['arn'] as String?,
      dataReplicationInfo: json['dataReplicationInfo'] != null
          ? RecoveryInstanceDataReplicationInfo.fromJson(
              json['dataReplicationInfo'] as Map<String, dynamic>)
          : null,
      ec2InstanceID: json['ec2InstanceID'] as String?,
      ec2InstanceState: (json['ec2InstanceState'] as String?)
          ?.let(EC2InstanceState.fromString),
      failback: json['failback'] != null
          ? RecoveryInstanceFailback.fromJson(
              json['failback'] as Map<String, dynamic>)
          : null,
      isDrill: json['isDrill'] as bool?,
      jobID: json['jobID'] as String?,
      originAvailabilityZone: json['originAvailabilityZone'] as String?,
      originEnvironment: (json['originEnvironment'] as String?)
          ?.let(OriginEnvironment.fromString),
      pointInTimeSnapshotDateTime:
          json['pointInTimeSnapshotDateTime'] as String?,
      recoveryInstanceID: json['recoveryInstanceID'] as String?,
      recoveryInstanceProperties: json['recoveryInstanceProperties'] != null
          ? RecoveryInstanceProperties.fromJson(
              json['recoveryInstanceProperties'] as Map<String, dynamic>)
          : null,
      sourceOutpostArn: json['sourceOutpostArn'] as String?,
      sourceServerID: json['sourceServerID'] as String?,
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final agentVersion = this.agentVersion;
    final arn = this.arn;
    final dataReplicationInfo = this.dataReplicationInfo;
    final ec2InstanceID = this.ec2InstanceID;
    final ec2InstanceState = this.ec2InstanceState;
    final failback = this.failback;
    final isDrill = this.isDrill;
    final jobID = this.jobID;
    final originAvailabilityZone = this.originAvailabilityZone;
    final originEnvironment = this.originEnvironment;
    final pointInTimeSnapshotDateTime = this.pointInTimeSnapshotDateTime;
    final recoveryInstanceID = this.recoveryInstanceID;
    final recoveryInstanceProperties = this.recoveryInstanceProperties;
    final sourceOutpostArn = this.sourceOutpostArn;
    final sourceServerID = this.sourceServerID;
    final tags = this.tags;
    return {
      if (agentVersion != null) 'agentVersion': agentVersion,
      if (arn != null) 'arn': arn,
      if (dataReplicationInfo != null)
        'dataReplicationInfo': dataReplicationInfo,
      if (ec2InstanceID != null) 'ec2InstanceID': ec2InstanceID,
      if (ec2InstanceState != null) 'ec2InstanceState': ec2InstanceState.value,
      if (failback != null) 'failback': failback,
      if (isDrill != null) 'isDrill': isDrill,
      if (jobID != null) 'jobID': jobID,
      if (originAvailabilityZone != null)
        'originAvailabilityZone': originAvailabilityZone,
      if (originEnvironment != null)
        'originEnvironment': originEnvironment.value,
      if (pointInTimeSnapshotDateTime != null)
        'pointInTimeSnapshotDateTime': pointInTimeSnapshotDateTime,
      if (recoveryInstanceID != null) 'recoveryInstanceID': recoveryInstanceID,
      if (recoveryInstanceProperties != null)
        'recoveryInstanceProperties': recoveryInstanceProperties,
      if (sourceOutpostArn != null) 'sourceOutpostArn': sourceOutpostArn,
      if (sourceServerID != null) 'sourceServerID': sourceServerID,
      if (tags != null) 'tags': tags,
    };
  }
}

/// @nodoc
class EC2InstanceState {
  static const pending = EC2InstanceState._('PENDING');
  static const running = EC2InstanceState._('RUNNING');
  static const stopping = EC2InstanceState._('STOPPING');
  static const stopped = EC2InstanceState._('STOPPED');
  static const shuttingDown = EC2InstanceState._('SHUTTING-DOWN');
  static const terminated = EC2InstanceState._('TERMINATED');
  static const notFound = EC2InstanceState._('NOT_FOUND');

  final String value;

  const EC2InstanceState._(this.value);

  static const values = [
    pending,
    running,
    stopping,
    stopped,
    shuttingDown,
    terminated,
    notFound
  ];

  static EC2InstanceState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => EC2InstanceState._(value));

  @override
  bool operator ==(other) => other is EC2InstanceState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// An object representing failback related information of the Recovery
/// Instance.
///
/// @nodoc
class RecoveryInstanceFailback {
  /// The date and time the agent on the Recovery Instance was last seen by the
  /// service.
  final String? agentLastSeenByServiceDateTime;

  /// The amount of time that the Recovery Instance has been replicating for.
  final String? elapsedReplicationDuration;

  /// The ID of the failback client that this Recovery Instance is associated
  /// with.
  final String? failbackClientID;

  /// The date and time that the failback client was last seen by the service.
  final String? failbackClientLastSeenByServiceDateTime;

  /// The date and time that the failback initiation started.
  final String? failbackInitiationTime;

  /// The Job ID of the last failback log for this Recovery Instance.
  final String? failbackJobID;

  /// The launch type (Recovery / Drill) of the last launch for the failback
  /// replication of this recovery instance.
  final FailbackLaunchType? failbackLaunchType;

  /// Whether we are failing back to the original Source Server for this Recovery
  /// Instance.
  final bool? failbackToOriginalServer;

  /// The date and time of the first byte that was replicated from the Recovery
  /// Instance.
  final String? firstByteDateTime;

  /// The state of the failback process that this Recovery Instance is in.
  final FailbackState? state;

  RecoveryInstanceFailback({
    this.agentLastSeenByServiceDateTime,
    this.elapsedReplicationDuration,
    this.failbackClientID,
    this.failbackClientLastSeenByServiceDateTime,
    this.failbackInitiationTime,
    this.failbackJobID,
    this.failbackLaunchType,
    this.failbackToOriginalServer,
    this.firstByteDateTime,
    this.state,
  });

  factory RecoveryInstanceFailback.fromJson(Map<String, dynamic> json) {
    return RecoveryInstanceFailback(
      agentLastSeenByServiceDateTime:
          json['agentLastSeenByServiceDateTime'] as String?,
      elapsedReplicationDuration: json['elapsedReplicationDuration'] as String?,
      failbackClientID: json['failbackClientID'] as String?,
      failbackClientLastSeenByServiceDateTime:
          json['failbackClientLastSeenByServiceDateTime'] as String?,
      failbackInitiationTime: json['failbackInitiationTime'] as String?,
      failbackJobID: json['failbackJobID'] as String?,
      failbackLaunchType: (json['failbackLaunchType'] as String?)
          ?.let(FailbackLaunchType.fromString),
      failbackToOriginalServer: json['failbackToOriginalServer'] as bool?,
      firstByteDateTime: json['firstByteDateTime'] as String?,
      state: (json['state'] as String?)?.let(FailbackState.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final agentLastSeenByServiceDateTime = this.agentLastSeenByServiceDateTime;
    final elapsedReplicationDuration = this.elapsedReplicationDuration;
    final failbackClientID = this.failbackClientID;
    final failbackClientLastSeenByServiceDateTime =
        this.failbackClientLastSeenByServiceDateTime;
    final failbackInitiationTime = this.failbackInitiationTime;
    final failbackJobID = this.failbackJobID;
    final failbackLaunchType = this.failbackLaunchType;
    final failbackToOriginalServer = this.failbackToOriginalServer;
    final firstByteDateTime = this.firstByteDateTime;
    final state = this.state;
    return {
      if (agentLastSeenByServiceDateTime != null)
        'agentLastSeenByServiceDateTime': agentLastSeenByServiceDateTime,
      if (elapsedReplicationDuration != null)
        'elapsedReplicationDuration': elapsedReplicationDuration,
      if (failbackClientID != null) 'failbackClientID': failbackClientID,
      if (failbackClientLastSeenByServiceDateTime != null)
        'failbackClientLastSeenByServiceDateTime':
            failbackClientLastSeenByServiceDateTime,
      if (failbackInitiationTime != null)
        'failbackInitiationTime': failbackInitiationTime,
      if (failbackJobID != null) 'failbackJobID': failbackJobID,
      if (failbackLaunchType != null)
        'failbackLaunchType': failbackLaunchType.value,
      if (failbackToOriginalServer != null)
        'failbackToOriginalServer': failbackToOriginalServer,
      if (firstByteDateTime != null) 'firstByteDateTime': firstByteDateTime,
      if (state != null) 'state': state.value,
    };
  }
}

/// Information about Data Replication
///
/// @nodoc
class RecoveryInstanceDataReplicationInfo {
  /// Information about Data Replication
  final RecoveryInstanceDataReplicationError? dataReplicationError;

  /// Information about whether the data replication has been initiated.
  final RecoveryInstanceDataReplicationInitiation? dataReplicationInitiation;

  /// The state of the data replication.
  final RecoveryInstanceDataReplicationState? dataReplicationState;

  /// An estimate of when the data replication will be completed.
  final String? etaDateTime;

  /// Data replication lag duration.
  final String? lagDuration;

  /// The disks that should be replicated.
  final List<RecoveryInstanceDataReplicationInfoReplicatedDisk>?
      replicatedDisks;

  /// AWS Availability zone into which data is being replicated.
  final String? stagingAvailabilityZone;

  /// The ARN of the staging Outpost
  final String? stagingOutpostArn;

  RecoveryInstanceDataReplicationInfo({
    this.dataReplicationError,
    this.dataReplicationInitiation,
    this.dataReplicationState,
    this.etaDateTime,
    this.lagDuration,
    this.replicatedDisks,
    this.stagingAvailabilityZone,
    this.stagingOutpostArn,
  });

  factory RecoveryInstanceDataReplicationInfo.fromJson(
      Map<String, dynamic> json) {
    return RecoveryInstanceDataReplicationInfo(
      dataReplicationError: json['dataReplicationError'] != null
          ? RecoveryInstanceDataReplicationError.fromJson(
              json['dataReplicationError'] as Map<String, dynamic>)
          : null,
      dataReplicationInitiation: json['dataReplicationInitiation'] != null
          ? RecoveryInstanceDataReplicationInitiation.fromJson(
              json['dataReplicationInitiation'] as Map<String, dynamic>)
          : null,
      dataReplicationState: (json['dataReplicationState'] as String?)
          ?.let(RecoveryInstanceDataReplicationState.fromString),
      etaDateTime: json['etaDateTime'] as String?,
      lagDuration: json['lagDuration'] as String?,
      replicatedDisks: (json['replicatedDisks'] as List?)
          ?.nonNulls
          .map((e) =>
              RecoveryInstanceDataReplicationInfoReplicatedDisk.fromJson(
                  e as Map<String, dynamic>))
          .toList(),
      stagingAvailabilityZone: json['stagingAvailabilityZone'] as String?,
      stagingOutpostArn: json['stagingOutpostArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dataReplicationError = this.dataReplicationError;
    final dataReplicationInitiation = this.dataReplicationInitiation;
    final dataReplicationState = this.dataReplicationState;
    final etaDateTime = this.etaDateTime;
    final lagDuration = this.lagDuration;
    final replicatedDisks = this.replicatedDisks;
    final stagingAvailabilityZone = this.stagingAvailabilityZone;
    final stagingOutpostArn = this.stagingOutpostArn;
    return {
      if (dataReplicationError != null)
        'dataReplicationError': dataReplicationError,
      if (dataReplicationInitiation != null)
        'dataReplicationInitiation': dataReplicationInitiation,
      if (dataReplicationState != null)
        'dataReplicationState': dataReplicationState.value,
      if (etaDateTime != null) 'etaDateTime': etaDateTime,
      if (lagDuration != null) 'lagDuration': lagDuration,
      if (replicatedDisks != null) 'replicatedDisks': replicatedDisks,
      if (stagingAvailabilityZone != null)
        'stagingAvailabilityZone': stagingAvailabilityZone,
      if (stagingOutpostArn != null) 'stagingOutpostArn': stagingOutpostArn,
    };
  }
}

/// Properties of the Recovery Instance machine.
///
/// @nodoc
class RecoveryInstanceProperties {
  /// An array of CPUs.
  final List<CPU>? cpus;

  /// An array of disks.
  final List<RecoveryInstanceDisk>? disks;

  /// Hints used to uniquely identify a machine.
  final IdentificationHints? identificationHints;

  /// The date and time the Recovery Instance properties were last updated on.
  final String? lastUpdatedDateTime;

  /// An array of network interfaces.
  final List<NetworkInterface>? networkInterfaces;

  /// Operating system.
  final OS? os;

  /// The amount of RAM in bytes.
  final int? ramBytes;

  RecoveryInstanceProperties({
    this.cpus,
    this.disks,
    this.identificationHints,
    this.lastUpdatedDateTime,
    this.networkInterfaces,
    this.os,
    this.ramBytes,
  });

  factory RecoveryInstanceProperties.fromJson(Map<String, dynamic> json) {
    return RecoveryInstanceProperties(
      cpus: (json['cpus'] as List?)
          ?.nonNulls
          .map((e) => CPU.fromJson(e as Map<String, dynamic>))
          .toList(),
      disks: (json['disks'] as List?)
          ?.nonNulls
          .map((e) => RecoveryInstanceDisk.fromJson(e as Map<String, dynamic>))
          .toList(),
      identificationHints: json['identificationHints'] != null
          ? IdentificationHints.fromJson(
              json['identificationHints'] as Map<String, dynamic>)
          : null,
      lastUpdatedDateTime: json['lastUpdatedDateTime'] as String?,
      networkInterfaces: (json['networkInterfaces'] as List?)
          ?.nonNulls
          .map((e) => NetworkInterface.fromJson(e as Map<String, dynamic>))
          .toList(),
      os: json['os'] != null
          ? OS.fromJson(json['os'] as Map<String, dynamic>)
          : null,
      ramBytes: json['ramBytes'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final cpus = this.cpus;
    final disks = this.disks;
    final identificationHints = this.identificationHints;
    final lastUpdatedDateTime = this.lastUpdatedDateTime;
    final networkInterfaces = this.networkInterfaces;
    final os = this.os;
    final ramBytes = this.ramBytes;
    return {
      if (cpus != null) 'cpus': cpus,
      if (disks != null) 'disks': disks,
      if (identificationHints != null)
        'identificationHints': identificationHints,
      if (lastUpdatedDateTime != null)
        'lastUpdatedDateTime': lastUpdatedDateTime,
      if (networkInterfaces != null) 'networkInterfaces': networkInterfaces,
      if (os != null) 'os': os,
      if (ramBytes != null) 'ramBytes': ramBytes,
    };
  }
}

/// @nodoc
class OriginEnvironment {
  static const onPremises = OriginEnvironment._('ON_PREMISES');
  static const aws = OriginEnvironment._('AWS');

  final String value;

  const OriginEnvironment._(this.value);

  static const values = [onPremises, aws];

  static OriginEnvironment fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => OriginEnvironment._(value));

  @override
  bool operator ==(other) => other is OriginEnvironment && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// An object representing a block storage device on the Recovery Instance.
///
/// @nodoc
class RecoveryInstanceDisk {
  /// The amount of storage on the disk in bytes.
  final int? bytes;

  /// The EBS Volume ID of this disk.
  final String? ebsVolumeID;

  /// The internal device name of this disk. This is the name that is visible on
  /// the machine itself and not from the EC2 console.
  final String? internalDeviceName;

  RecoveryInstanceDisk({
    this.bytes,
    this.ebsVolumeID,
    this.internalDeviceName,
  });

  factory RecoveryInstanceDisk.fromJson(Map<String, dynamic> json) {
    return RecoveryInstanceDisk(
      bytes: json['bytes'] as int?,
      ebsVolumeID: json['ebsVolumeID'] as String?,
      internalDeviceName: json['internalDeviceName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final bytes = this.bytes;
    final ebsVolumeID = this.ebsVolumeID;
    final internalDeviceName = this.internalDeviceName;
    return {
      if (bytes != null) 'bytes': bytes,
      if (ebsVolumeID != null) 'ebsVolumeID': ebsVolumeID,
      if (internalDeviceName != null) 'internalDeviceName': internalDeviceName,
    };
  }
}

/// @nodoc
class RecoveryInstanceDataReplicationState {
  static const stopped = RecoveryInstanceDataReplicationState._('STOPPED');
  static const initiating =
      RecoveryInstanceDataReplicationState._('INITIATING');
  static const initialSync =
      RecoveryInstanceDataReplicationState._('INITIAL_SYNC');
  static const backlog = RecoveryInstanceDataReplicationState._('BACKLOG');
  static const creatingSnapshot =
      RecoveryInstanceDataReplicationState._('CREATING_SNAPSHOT');
  static const continuous =
      RecoveryInstanceDataReplicationState._('CONTINUOUS');
  static const paused = RecoveryInstanceDataReplicationState._('PAUSED');
  static const rescan = RecoveryInstanceDataReplicationState._('RESCAN');
  static const stalled = RecoveryInstanceDataReplicationState._('STALLED');
  static const disconnected =
      RecoveryInstanceDataReplicationState._('DISCONNECTED');
  static const replicationStateNotAvailable =
      RecoveryInstanceDataReplicationState._('REPLICATION_STATE_NOT_AVAILABLE');
  static const notStarted =
      RecoveryInstanceDataReplicationState._('NOT_STARTED');

  final String value;

  const RecoveryInstanceDataReplicationState._(this.value);

  static const values = [
    stopped,
    initiating,
    initialSync,
    backlog,
    creatingSnapshot,
    continuous,
    paused,
    rescan,
    stalled,
    disconnected,
    replicationStateNotAvailable,
    notStarted
  ];

  static RecoveryInstanceDataReplicationState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => RecoveryInstanceDataReplicationState._(value));

  @override
  bool operator ==(other) =>
      other is RecoveryInstanceDataReplicationState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Data replication initiation.
///
/// @nodoc
class RecoveryInstanceDataReplicationInitiation {
  /// The date and time of the current attempt to initiate data replication.
  final String? startDateTime;

  /// The steps of the current attempt to initiate data replication.
  final List<RecoveryInstanceDataReplicationInitiationStep>? steps;

  RecoveryInstanceDataReplicationInitiation({
    this.startDateTime,
    this.steps,
  });

  factory RecoveryInstanceDataReplicationInitiation.fromJson(
      Map<String, dynamic> json) {
    return RecoveryInstanceDataReplicationInitiation(
      startDateTime: json['startDateTime'] as String?,
      steps: (json['steps'] as List?)
          ?.nonNulls
          .map((e) => RecoveryInstanceDataReplicationInitiationStep.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final startDateTime = this.startDateTime;
    final steps = this.steps;
    return {
      if (startDateTime != null) 'startDateTime': startDateTime,
      if (steps != null) 'steps': steps,
    };
  }
}

/// Error in data replication.
///
/// @nodoc
class RecoveryInstanceDataReplicationError {
  /// Error in data replication.
  final FailbackReplicationError? error;

  /// Error in data replication.
  final String? rawError;

  RecoveryInstanceDataReplicationError({
    this.error,
    this.rawError,
  });

  factory RecoveryInstanceDataReplicationError.fromJson(
      Map<String, dynamic> json) {
    return RecoveryInstanceDataReplicationError(
      error:
          (json['error'] as String?)?.let(FailbackReplicationError.fromString),
      rawError: json['rawError'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final error = this.error;
    final rawError = this.rawError;
    return {
      if (error != null) 'error': error.value,
      if (rawError != null) 'rawError': rawError,
    };
  }
}

/// @nodoc
class FailbackReplicationError {
  static const agentNotSeen = FailbackReplicationError._('AGENT_NOT_SEEN');
  static const failbackClientNotSeen =
      FailbackReplicationError._('FAILBACK_CLIENT_NOT_SEEN');
  static const notConverging = FailbackReplicationError._('NOT_CONVERGING');
  static const unstableNetwork = FailbackReplicationError._('UNSTABLE_NETWORK');
  static const failedToEstablishRecoveryInstanceCommunication =
      FailbackReplicationError._(
          'FAILED_TO_ESTABLISH_RECOVERY_INSTANCE_COMMUNICATION');
  static const failedToDownloadReplicationSoftwareToFailbackClient =
      FailbackReplicationError._(
          'FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE_TO_FAILBACK_CLIENT');
  static const failedToConfigureReplicationSoftware =
      FailbackReplicationError._('FAILED_TO_CONFIGURE_REPLICATION_SOFTWARE');
  static const failedToPairAgentWithReplicationSoftware =
      FailbackReplicationError._(
          'FAILED_TO_PAIR_AGENT_WITH_REPLICATION_SOFTWARE');
  static const failedToEstablishAgentReplicatorSoftwareCommunication =
      FailbackReplicationError._(
          'FAILED_TO_ESTABLISH_AGENT_REPLICATOR_SOFTWARE_COMMUNICATION');
  static const failedGettingReplicationState =
      FailbackReplicationError._('FAILED_GETTING_REPLICATION_STATE');
  static const snapshotsFailure =
      FailbackReplicationError._('SNAPSHOTS_FAILURE');
  static const failedToCreateSecurityGroup =
      FailbackReplicationError._('FAILED_TO_CREATE_SECURITY_GROUP');
  static const failedToLaunchReplicationServer =
      FailbackReplicationError._('FAILED_TO_LAUNCH_REPLICATION_SERVER');
  static const failedToBootReplicationServer =
      FailbackReplicationError._('FAILED_TO_BOOT_REPLICATION_SERVER');
  static const failedToAuthenticateWithService =
      FailbackReplicationError._('FAILED_TO_AUTHENTICATE_WITH_SERVICE');
  static const failedToDownloadReplicationSoftware =
      FailbackReplicationError._('FAILED_TO_DOWNLOAD_REPLICATION_SOFTWARE');
  static const failedToCreateStagingDisks =
      FailbackReplicationError._('FAILED_TO_CREATE_STAGING_DISKS');
  static const failedToAttachStagingDisks =
      FailbackReplicationError._('FAILED_TO_ATTACH_STAGING_DISKS');
  static const failedToPairReplicationServerWithAgent =
      FailbackReplicationError._(
          'FAILED_TO_PAIR_REPLICATION_SERVER_WITH_AGENT');
  static const failedToConnectAgentToReplicationServer =
      FailbackReplicationError._(
          'FAILED_TO_CONNECT_AGENT_TO_REPLICATION_SERVER');
  static const failedToStartDataTransfer =
      FailbackReplicationError._('FAILED_TO_START_DATA_TRANSFER');

  final String value;

  const FailbackReplicationError._(this.value);

  static const values = [
    agentNotSeen,
    failbackClientNotSeen,
    notConverging,
    unstableNetwork,
    failedToEstablishRecoveryInstanceCommunication,
    failedToDownloadReplicationSoftwareToFailbackClient,
    failedToConfigureReplicationSoftware,
    failedToPairAgentWithReplicationSoftware,
    failedToEstablishAgentReplicatorSoftwareCommunication,
    failedGettingReplicationState,
    snapshotsFailure,
    failedToCreateSecurityGroup,
    failedToLaunchReplicationServer,
    failedToBootReplicationServer,
    failedToAuthenticateWithService,
    failedToDownloadReplicationSoftware,
    failedToCreateStagingDisks,
    failedToAttachStagingDisks,
    failedToPairReplicationServerWithAgent,
    failedToConnectAgentToReplicationServer,
    failedToStartDataTransfer
  ];

  static FailbackReplicationError fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => FailbackReplicationError._(value));

  @override
  bool operator ==(other) =>
      other is FailbackReplicationError && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Data replication initiation step.
///
/// @nodoc
class RecoveryInstanceDataReplicationInitiationStep {
  /// The name of the step.
  final RecoveryInstanceDataReplicationInitiationStepName? name;

  /// The status of the step.
  final RecoveryInstanceDataReplicationInitiationStepStatus? status;

  RecoveryInstanceDataReplicationInitiationStep({
    this.name,
    this.status,
  });

  factory RecoveryInstanceDataReplicationInitiationStep.fromJson(
      Map<String, dynamic> json) {
    return RecoveryInstanceDataReplicationInitiationStep(
      name: (json['name'] as String?)
          ?.let(RecoveryInstanceDataReplicationInitiationStepName.fromString),
      status: (json['status'] as String?)
          ?.let(RecoveryInstanceDataReplicationInitiationStepStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final status = this.status;
    return {
      if (name != null) 'name': name.value,
      if (status != null) 'status': status.value,
    };
  }
}

/// @nodoc
class RecoveryInstanceDataReplicationInitiationStepName {
  static const linkFailbackClientWithRecoveryInstance =
      RecoveryInstanceDataReplicationInitiationStepName._(
          'LINK_FAILBACK_CLIENT_WITH_RECOVERY_INSTANCE');
  static const completeVolumeMapping =
      RecoveryInstanceDataReplicationInitiationStepName._(
          'COMPLETE_VOLUME_MAPPING');
  static const establishRecoveryInstanceCommunication =
      RecoveryInstanceDataReplicationInitiationStepName._(
          'ESTABLISH_RECOVERY_INSTANCE_COMMUNICATION');
  static const downloadReplicationSoftwareToFailbackClient =
      RecoveryInstanceDataReplicationInitiationStepName._(
          'DOWNLOAD_REPLICATION_SOFTWARE_TO_FAILBACK_CLIENT');
  static const configureReplicationSoftware =
      RecoveryInstanceDataReplicationInitiationStepName._(
          'CONFIGURE_REPLICATION_SOFTWARE');
  static const pairAgentWithReplicationSoftware =
      RecoveryInstanceDataReplicationInitiationStepName._(
          'PAIR_AGENT_WITH_REPLICATION_SOFTWARE');
  static const establishAgentReplicatorSoftwareCommunication =
      RecoveryInstanceDataReplicationInitiationStepName._(
          'ESTABLISH_AGENT_REPLICATOR_SOFTWARE_COMMUNICATION');
  static const wait =
      RecoveryInstanceDataReplicationInitiationStepName._('WAIT');
  static const createSecurityGroup =
      RecoveryInstanceDataReplicationInitiationStepName._(
          'CREATE_SECURITY_GROUP');
  static const launchReplicationServer =
      RecoveryInstanceDataReplicationInitiationStepName._(
          'LAUNCH_REPLICATION_SERVER');
  static const bootReplicationServer =
      RecoveryInstanceDataReplicationInitiationStepName._(
          'BOOT_REPLICATION_SERVER');
  static const authenticateWithService =
      RecoveryInstanceDataReplicationInitiationStepName._(
          'AUTHENTICATE_WITH_SERVICE');
  static const downloadReplicationSoftware =
      RecoveryInstanceDataReplicationInitiationStepName._(
          'DOWNLOAD_REPLICATION_SOFTWARE');
  static const createStagingDisks =
      RecoveryInstanceDataReplicationInitiationStepName._(
          'CREATE_STAGING_DISKS');
  static const attachStagingDisks =
      RecoveryInstanceDataReplicationInitiationStepName._(
          'ATTACH_STAGING_DISKS');
  static const pairReplicationServerWithAgent =
      RecoveryInstanceDataReplicationInitiationStepName._(
          'PAIR_REPLICATION_SERVER_WITH_AGENT');
  static const connectAgentToReplicationServer =
      RecoveryInstanceDataReplicationInitiationStepName._(
          'CONNECT_AGENT_TO_REPLICATION_SERVER');
  static const startDataTransfer =
      RecoveryInstanceDataReplicationInitiationStepName._(
          'START_DATA_TRANSFER');

  final String value;

  const RecoveryInstanceDataReplicationInitiationStepName._(this.value);

  static const values = [
    linkFailbackClientWithRecoveryInstance,
    completeVolumeMapping,
    establishRecoveryInstanceCommunication,
    downloadReplicationSoftwareToFailbackClient,
    configureReplicationSoftware,
    pairAgentWithReplicationSoftware,
    establishAgentReplicatorSoftwareCommunication,
    wait,
    createSecurityGroup,
    launchReplicationServer,
    bootReplicationServer,
    authenticateWithService,
    downloadReplicationSoftware,
    createStagingDisks,
    attachStagingDisks,
    pairReplicationServerWithAgent,
    connectAgentToReplicationServer,
    startDataTransfer
  ];

  static RecoveryInstanceDataReplicationInitiationStepName fromString(
          String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () =>
              RecoveryInstanceDataReplicationInitiationStepName._(value));

  @override
  bool operator ==(other) =>
      other is RecoveryInstanceDataReplicationInitiationStepName &&
      other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class RecoveryInstanceDataReplicationInitiationStepStatus {
  static const notStarted =
      RecoveryInstanceDataReplicationInitiationStepStatus._('NOT_STARTED');
  static const inProgress =
      RecoveryInstanceDataReplicationInitiationStepStatus._('IN_PROGRESS');
  static const succeeded =
      RecoveryInstanceDataReplicationInitiationStepStatus._('SUCCEEDED');
  static const failed =
      RecoveryInstanceDataReplicationInitiationStepStatus._('FAILED');
  static const skipped =
      RecoveryInstanceDataReplicationInitiationStepStatus._('SKIPPED');

  final String value;

  const RecoveryInstanceDataReplicationInitiationStepStatus._(this.value);

  static const values = [notStarted, inProgress, succeeded, failed, skipped];

  static RecoveryInstanceDataReplicationInitiationStepStatus fromString(
          String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () =>
              RecoveryInstanceDataReplicationInitiationStepStatus._(value));

  @override
  bool operator ==(other) =>
      other is RecoveryInstanceDataReplicationInitiationStepStatus &&
      other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A disk that should be replicated.
///
/// @nodoc
class RecoveryInstanceDataReplicationInfoReplicatedDisk {
  /// The size of the replication backlog in bytes.
  final int? backloggedStorageBytes;

  /// The name of the device.
  final String? deviceName;

  /// The amount of data replicated so far in bytes.
  final int? replicatedStorageBytes;

  /// The amount of data to be rescanned in bytes.
  final int? rescannedStorageBytes;

  /// The total amount of data to be replicated in bytes.
  final int? totalStorageBytes;

  RecoveryInstanceDataReplicationInfoReplicatedDisk({
    this.backloggedStorageBytes,
    this.deviceName,
    this.replicatedStorageBytes,
    this.rescannedStorageBytes,
    this.totalStorageBytes,
  });

  factory RecoveryInstanceDataReplicationInfoReplicatedDisk.fromJson(
      Map<String, dynamic> json) {
    return RecoveryInstanceDataReplicationInfoReplicatedDisk(
      backloggedStorageBytes: json['backloggedStorageBytes'] as int?,
      deviceName: json['deviceName'] as String?,
      replicatedStorageBytes: json['replicatedStorageBytes'] as int?,
      rescannedStorageBytes: json['rescannedStorageBytes'] as int?,
      totalStorageBytes: json['totalStorageBytes'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final backloggedStorageBytes = this.backloggedStorageBytes;
    final deviceName = this.deviceName;
    final replicatedStorageBytes = this.replicatedStorageBytes;
    final rescannedStorageBytes = this.rescannedStorageBytes;
    final totalStorageBytes = this.totalStorageBytes;
    return {
      if (backloggedStorageBytes != null)
        'backloggedStorageBytes': backloggedStorageBytes,
      if (deviceName != null) 'deviceName': deviceName,
      if (replicatedStorageBytes != null)
        'replicatedStorageBytes': replicatedStorageBytes,
      if (rescannedStorageBytes != null)
        'rescannedStorageBytes': rescannedStorageBytes,
      if (totalStorageBytes != null) 'totalStorageBytes': totalStorageBytes,
    };
  }
}

/// @nodoc
class FailbackState {
  static const failbackNotStarted = FailbackState._('FAILBACK_NOT_STARTED');
  static const failbackInProgress = FailbackState._('FAILBACK_IN_PROGRESS');
  static const failbackReadyForLaunch =
      FailbackState._('FAILBACK_READY_FOR_LAUNCH');
  static const failbackCompleted = FailbackState._('FAILBACK_COMPLETED');
  static const failbackError = FailbackState._('FAILBACK_ERROR');
  static const failbackNotReadyForLaunch =
      FailbackState._('FAILBACK_NOT_READY_FOR_LAUNCH');
  static const failbackLaunchStateNotAvailable =
      FailbackState._('FAILBACK_LAUNCH_STATE_NOT_AVAILABLE');

  final String value;

  const FailbackState._(this.value);

  static const values = [
    failbackNotStarted,
    failbackInProgress,
    failbackReadyForLaunch,
    failbackCompleted,
    failbackError,
    failbackNotReadyForLaunch,
    failbackLaunchStateNotAvailable
  ];

  static FailbackState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => FailbackState._(value));

  @override
  bool operator ==(other) => other is FailbackState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class FailbackLaunchType {
  static const recovery = FailbackLaunchType._('RECOVERY');
  static const drill = FailbackLaunchType._('DRILL');

  final String value;

  const FailbackLaunchType._(this.value);

  static const values = [recovery, drill];

  static FailbackLaunchType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => FailbackLaunchType._(value));

  @override
  bool operator ==(other) =>
      other is FailbackLaunchType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A set of filters by which to return Recovery Instances.
///
/// @nodoc
class DescribeRecoveryInstancesRequestFilters {
  /// An array of Recovery Instance IDs that should be returned. An empty array
  /// means all Recovery Instances.
  final List<String>? recoveryInstanceIDs;

  /// An array of Source Server IDs for which associated Recovery Instances should
  /// be returned.
  final List<String>? sourceServerIDs;

  DescribeRecoveryInstancesRequestFilters({
    this.recoveryInstanceIDs,
    this.sourceServerIDs,
  });

  Map<String, dynamic> toJson() {
    final recoveryInstanceIDs = this.recoveryInstanceIDs;
    final sourceServerIDs = this.sourceServerIDs;
    return {
      if (recoveryInstanceIDs != null)
        'recoveryInstanceIDs': recoveryInstanceIDs,
      if (sourceServerIDs != null) 'sourceServerIDs': sourceServerIDs,
    };
  }
}

/// Account level Launch Configuration Template.
///
/// @nodoc
class LaunchConfigurationTemplate {
  /// ARN of the Launch Configuration Template.
  final String? arn;

  /// Copy private IP.
  final bool? copyPrivateIp;

  /// Copy tags.
  final bool? copyTags;

  /// S3 bucket ARN to export Source Network templates.
  final String? exportBucketArn;

  /// ID of the Launch Configuration Template.
  final String? launchConfigurationTemplateID;

  /// Launch disposition.
  final LaunchDisposition? launchDisposition;

  /// DRS will set the 'launch into instance ID' of any source server when
  /// performing a drill, recovery or failback to the previous region or
  /// availability zone, using the instance ID of the source instance.
  final bool? launchIntoSourceInstance;

  /// Licensing.
  final Licensing? licensing;

  /// Post-launch actions activated.
  final bool? postLaunchEnabled;

  /// Recovery mode.
  final RecoveryMode? recoveryMode;

  /// Tags of the Launch Configuration Template.
  final Map<String, String>? tags;

  /// Target instance type right-sizing method.
  final TargetInstanceTypeRightSizingMethod?
      targetInstanceTypeRightSizingMethod;

  LaunchConfigurationTemplate({
    this.arn,
    this.copyPrivateIp,
    this.copyTags,
    this.exportBucketArn,
    this.launchConfigurationTemplateID,
    this.launchDisposition,
    this.launchIntoSourceInstance,
    this.licensing,
    this.postLaunchEnabled,
    this.recoveryMode,
    this.tags,
    this.targetInstanceTypeRightSizingMethod,
  });

  factory LaunchConfigurationTemplate.fromJson(Map<String, dynamic> json) {
    return LaunchConfigurationTemplate(
      arn: json['arn'] as String?,
      copyPrivateIp: json['copyPrivateIp'] as bool?,
      copyTags: json['copyTags'] as bool?,
      exportBucketArn: json['exportBucketArn'] as String?,
      launchConfigurationTemplateID:
          json['launchConfigurationTemplateID'] as String?,
      launchDisposition: (json['launchDisposition'] as String?)
          ?.let(LaunchDisposition.fromString),
      launchIntoSourceInstance: json['launchIntoSourceInstance'] as bool?,
      licensing: json['licensing'] != null
          ? Licensing.fromJson(json['licensing'] as Map<String, dynamic>)
          : null,
      postLaunchEnabled: json['postLaunchEnabled'] as bool?,
      recoveryMode:
          (json['recoveryMode'] as String?)?.let(RecoveryMode.fromString),
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      targetInstanceTypeRightSizingMethod:
          (json['targetInstanceTypeRightSizingMethod'] as String?)
              ?.let(TargetInstanceTypeRightSizingMethod.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final copyPrivateIp = this.copyPrivateIp;
    final copyTags = this.copyTags;
    final exportBucketArn = this.exportBucketArn;
    final launchConfigurationTemplateID = this.launchConfigurationTemplateID;
    final launchDisposition = this.launchDisposition;
    final launchIntoSourceInstance = this.launchIntoSourceInstance;
    final licensing = this.licensing;
    final postLaunchEnabled = this.postLaunchEnabled;
    final recoveryMode = this.recoveryMode;
    final tags = this.tags;
    final targetInstanceTypeRightSizingMethod =
        this.targetInstanceTypeRightSizingMethod;
    return {
      if (arn != null) 'arn': arn,
      if (copyPrivateIp != null) 'copyPrivateIp': copyPrivateIp,
      if (copyTags != null) 'copyTags': copyTags,
      if (exportBucketArn != null) 'exportBucketArn': exportBucketArn,
      if (launchConfigurationTemplateID != null)
        'launchConfigurationTemplateID': launchConfigurationTemplateID,
      if (launchDisposition != null)
        'launchDisposition': launchDisposition.value,
      if (launchIntoSourceInstance != null)
        'launchIntoSourceInstance': launchIntoSourceInstance,
      if (licensing != null) 'licensing': licensing,
      if (postLaunchEnabled != null) 'postLaunchEnabled': postLaunchEnabled,
      if (recoveryMode != null) 'recoveryMode': recoveryMode.value,
      if (tags != null) 'tags': tags,
      if (targetInstanceTypeRightSizingMethod != null)
        'targetInstanceTypeRightSizingMethod':
            targetInstanceTypeRightSizingMethod.value,
    };
  }
}

/// A log outputted by a Job.
///
/// @nodoc
class JobLog {
  /// The event represents the type of a log.
  final JobLogEvent? event;

  /// Metadata associated with a Job log.
  final JobLogEventData? eventData;

  /// The date and time the log was taken.
  final String? logDateTime;

  JobLog({
    this.event,
    this.eventData,
    this.logDateTime,
  });

  factory JobLog.fromJson(Map<String, dynamic> json) {
    return JobLog(
      event: (json['event'] as String?)?.let(JobLogEvent.fromString),
      eventData: json['eventData'] != null
          ? JobLogEventData.fromJson(json['eventData'] as Map<String, dynamic>)
          : null,
      logDateTime: json['logDateTime'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final event = this.event;
    final eventData = this.eventData;
    final logDateTime = this.logDateTime;
    return {
      if (event != null) 'event': event.value,
      if (eventData != null) 'eventData': eventData,
      if (logDateTime != null) 'logDateTime': logDateTime,
    };
  }
}

/// @nodoc
class JobLogEvent {
  static const jobStart = JobLogEvent._('JOB_START');
  static const serverSkipped = JobLogEvent._('SERVER_SKIPPED');
  static const cleanupStart = JobLogEvent._('CLEANUP_START');
  static const cleanupEnd = JobLogEvent._('CLEANUP_END');
  static const cleanupFail = JobLogEvent._('CLEANUP_FAIL');
  static const snapshotStart = JobLogEvent._('SNAPSHOT_START');
  static const snapshotEnd = JobLogEvent._('SNAPSHOT_END');
  static const snapshotFail = JobLogEvent._('SNAPSHOT_FAIL');
  static const usingPreviousSnapshot = JobLogEvent._('USING_PREVIOUS_SNAPSHOT');
  static const usingPreviousSnapshotFailed =
      JobLogEvent._('USING_PREVIOUS_SNAPSHOT_FAILED');
  static const conversionStart = JobLogEvent._('CONVERSION_START');
  static const conversionEnd = JobLogEvent._('CONVERSION_END');
  static const conversionFail = JobLogEvent._('CONVERSION_FAIL');
  static const launchStart = JobLogEvent._('LAUNCH_START');
  static const launchFailed = JobLogEvent._('LAUNCH_FAILED');
  static const jobCancel = JobLogEvent._('JOB_CANCEL');
  static const jobEnd = JobLogEvent._('JOB_END');
  static const deployNetworkConfigurationStart =
      JobLogEvent._('DEPLOY_NETWORK_CONFIGURATION_START');
  static const deployNetworkConfigurationEnd =
      JobLogEvent._('DEPLOY_NETWORK_CONFIGURATION_END');
  static const deployNetworkConfigurationFailed =
      JobLogEvent._('DEPLOY_NETWORK_CONFIGURATION_FAILED');
  static const updateNetworkConfigurationStart =
      JobLogEvent._('UPDATE_NETWORK_CONFIGURATION_START');
  static const updateNetworkConfigurationEnd =
      JobLogEvent._('UPDATE_NETWORK_CONFIGURATION_END');
  static const updateNetworkConfigurationFailed =
      JobLogEvent._('UPDATE_NETWORK_CONFIGURATION_FAILED');
  static const updateLaunchTemplateStart =
      JobLogEvent._('UPDATE_LAUNCH_TEMPLATE_START');
  static const updateLaunchTemplateEnd =
      JobLogEvent._('UPDATE_LAUNCH_TEMPLATE_END');
  static const updateLaunchTemplateFailed =
      JobLogEvent._('UPDATE_LAUNCH_TEMPLATE_FAILED');
  static const networkRecoveryFail = JobLogEvent._('NETWORK_RECOVERY_FAIL');

  final String value;

  const JobLogEvent._(this.value);

  static const values = [
    jobStart,
    serverSkipped,
    cleanupStart,
    cleanupEnd,
    cleanupFail,
    snapshotStart,
    snapshotEnd,
    snapshotFail,
    usingPreviousSnapshot,
    usingPreviousSnapshotFailed,
    conversionStart,
    conversionEnd,
    conversionFail,
    launchStart,
    launchFailed,
    jobCancel,
    jobEnd,
    deployNetworkConfigurationStart,
    deployNetworkConfigurationEnd,
    deployNetworkConfigurationFailed,
    updateNetworkConfigurationStart,
    updateNetworkConfigurationEnd,
    updateNetworkConfigurationFailed,
    updateLaunchTemplateStart,
    updateLaunchTemplateEnd,
    updateLaunchTemplateFailed,
    networkRecoveryFail
  ];

  static JobLogEvent fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => JobLogEvent._(value));

  @override
  bool operator ==(other) => other is JobLogEvent && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Metadata associated with a Job log.
///
/// @nodoc
class JobLogEventData {
  /// Retries for this operation.
  final int? attemptCount;

  /// Properties of a conversion job
  final ConversionProperties? conversionProperties;

  /// The ID of a conversion server.
  final String? conversionServerID;

  /// Properties of resource related to a job event.
  final EventResourceData? eventResourceData;

  /// The maximum number of retries that will be attempted if this operation
  /// failed.
  final int? maxAttemptsCount;

  /// A string representing a job error.
  final String? rawError;

  /// The ID of a Source Server.
  final String? sourceServerID;

  /// The ID of a Recovery Instance.
  final String? targetInstanceID;

  JobLogEventData({
    this.attemptCount,
    this.conversionProperties,
    this.conversionServerID,
    this.eventResourceData,
    this.maxAttemptsCount,
    this.rawError,
    this.sourceServerID,
    this.targetInstanceID,
  });

  factory JobLogEventData.fromJson(Map<String, dynamic> json) {
    return JobLogEventData(
      attemptCount: json['attemptCount'] as int?,
      conversionProperties: json['conversionProperties'] != null
          ? ConversionProperties.fromJson(
              json['conversionProperties'] as Map<String, dynamic>)
          : null,
      conversionServerID: json['conversionServerID'] as String?,
      eventResourceData: json['eventResourceData'] != null
          ? EventResourceData.fromJson(
              json['eventResourceData'] as Map<String, dynamic>)
          : null,
      maxAttemptsCount: json['maxAttemptsCount'] as int?,
      rawError: json['rawError'] as String?,
      sourceServerID: json['sourceServerID'] as String?,
      targetInstanceID: json['targetInstanceID'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final attemptCount = this.attemptCount;
    final conversionProperties = this.conversionProperties;
    final conversionServerID = this.conversionServerID;
    final eventResourceData = this.eventResourceData;
    final maxAttemptsCount = this.maxAttemptsCount;
    final rawError = this.rawError;
    final sourceServerID = this.sourceServerID;
    final targetInstanceID = this.targetInstanceID;
    return {
      if (attemptCount != null) 'attemptCount': attemptCount,
      if (conversionProperties != null)
        'conversionProperties': conversionProperties,
      if (conversionServerID != null) 'conversionServerID': conversionServerID,
      if (eventResourceData != null) 'eventResourceData': eventResourceData,
      if (maxAttemptsCount != null) 'maxAttemptsCount': maxAttemptsCount,
      if (rawError != null) 'rawError': rawError,
      if (sourceServerID != null) 'sourceServerID': sourceServerID,
      if (targetInstanceID != null) 'targetInstanceID': targetInstanceID,
    };
  }
}

/// Properties of a conversion job
///
/// @nodoc
class ConversionProperties {
  /// The timestamp of when the snapshot being converted was taken
  final String? dataTimestamp;

  /// Whether the volume being converted uses UEFI or not
  final bool? forceUefi;

  /// The root volume name of a conversion job
  final String? rootVolumeName;

  /// A mapping between the volumes being converted and the converted snapshot ids
  final Map<String, Map<String, String>>? volumeToConversionMap;

  /// A mapping between the volumes being converted and the product codes
  /// associated with them
  final Map<String, List<ProductCode>>? volumeToProductCodes;

  /// A mapping between the volumes and their sizes
  final Map<String, int>? volumeToVolumeSize;

  ConversionProperties({
    this.dataTimestamp,
    this.forceUefi,
    this.rootVolumeName,
    this.volumeToConversionMap,
    this.volumeToProductCodes,
    this.volumeToVolumeSize,
  });

  factory ConversionProperties.fromJson(Map<String, dynamic> json) {
    return ConversionProperties(
      dataTimestamp: json['dataTimestamp'] as String?,
      forceUefi: json['forceUefi'] as bool?,
      rootVolumeName: json['rootVolumeName'] as String?,
      volumeToConversionMap:
          (json['volumeToConversionMap'] as Map<String, dynamic>?)?.map(
              (k, e) => MapEntry(
                  k,
                  (e as Map<String, dynamic>)
                      .map((k, e) => MapEntry(k, e as String)))),
      volumeToProductCodes: (json['volumeToProductCodes']
              as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(
              k,
              (e as List)
                  .nonNulls
                  .map((e) => ProductCode.fromJson(e as Map<String, dynamic>))
                  .toList())),
      volumeToVolumeSize: (json['volumeToVolumeSize'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as int)),
    );
  }

  Map<String, dynamic> toJson() {
    final dataTimestamp = this.dataTimestamp;
    final forceUefi = this.forceUefi;
    final rootVolumeName = this.rootVolumeName;
    final volumeToConversionMap = this.volumeToConversionMap;
    final volumeToProductCodes = this.volumeToProductCodes;
    final volumeToVolumeSize = this.volumeToVolumeSize;
    return {
      if (dataTimestamp != null) 'dataTimestamp': dataTimestamp,
      if (forceUefi != null) 'forceUefi': forceUefi,
      if (rootVolumeName != null) 'rootVolumeName': rootVolumeName,
      if (volumeToConversionMap != null)
        'volumeToConversionMap': volumeToConversionMap,
      if (volumeToProductCodes != null)
        'volumeToProductCodes': volumeToProductCodes,
      if (volumeToVolumeSize != null) 'volumeToVolumeSize': volumeToVolumeSize,
    };
  }
}

/// Properties of resource related to a job event.
///
/// @nodoc
class EventResourceData {
  /// Source Network properties.
  final SourceNetworkData? sourceNetworkData;

  EventResourceData({
    this.sourceNetworkData,
  });

  factory EventResourceData.fromJson(Map<String, dynamic> json) {
    return EventResourceData(
      sourceNetworkData: json['sourceNetworkData'] != null
          ? SourceNetworkData.fromJson(
              json['sourceNetworkData'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final sourceNetworkData = this.sourceNetworkData;
    return {
      if (sourceNetworkData != null) 'sourceNetworkData': sourceNetworkData,
    };
  }
}

/// Properties of Source Network related to a job event.
///
/// @nodoc
class SourceNetworkData {
  /// Source Network ID.
  final String? sourceNetworkID;

  /// VPC ID protected by the Source Network.
  final String? sourceVpc;

  /// CloudFormation stack name that was deployed for recovering the Source
  /// Network.
  final String? stackName;

  /// ID of the recovered VPC following Source Network recovery.
  final String? targetVpc;

  SourceNetworkData({
    this.sourceNetworkID,
    this.sourceVpc,
    this.stackName,
    this.targetVpc,
  });

  factory SourceNetworkData.fromJson(Map<String, dynamic> json) {
    return SourceNetworkData(
      sourceNetworkID: json['sourceNetworkID'] as String?,
      sourceVpc: json['sourceVpc'] as String?,
      stackName: json['stackName'] as String?,
      targetVpc: json['targetVpc'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final sourceNetworkID = this.sourceNetworkID;
    final sourceVpc = this.sourceVpc;
    final stackName = this.stackName;
    final targetVpc = this.targetVpc;
    return {
      if (sourceNetworkID != null) 'sourceNetworkID': sourceNetworkID,
      if (sourceVpc != null) 'sourceVpc': sourceVpc,
      if (stackName != null) 'stackName': stackName,
      if (targetVpc != null) 'targetVpc': targetVpc,
    };
  }
}

/// Properties of a product code associated with a volume.
///
/// @nodoc
class ProductCode {
  /// Id of a product code associated with a volume.
  final String? productCodeId;

  /// Mode of a product code associated with a volume.
  final ProductCodeMode? productCodeMode;

  ProductCode({
    this.productCodeId,
    this.productCodeMode,
  });

  factory ProductCode.fromJson(Map<String, dynamic> json) {
    return ProductCode(
      productCodeId: json['productCodeId'] as String?,
      productCodeMode:
          (json['productCodeMode'] as String?)?.let(ProductCodeMode.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final productCodeId = this.productCodeId;
    final productCodeMode = this.productCodeMode;
    return {
      if (productCodeId != null) 'productCodeId': productCodeId,
      if (productCodeMode != null) 'productCodeMode': productCodeMode.value,
    };
  }
}

/// @nodoc
class ProductCodeMode {
  static const enabled = ProductCodeMode._('ENABLED');
  static const disabled = ProductCodeMode._('DISABLED');

  final String value;

  const ProductCodeMode._(this.value);

  static const values = [enabled, disabled];

  static ProductCodeMode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ProductCodeMode._(value));

  @override
  bool operator ==(other) => other is ProductCodeMode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A set of filters by which to return Jobs.
///
/// @nodoc
class DescribeJobsRequestFilters {
  /// The start date in a date range query.
  final String? fromDate;

  /// An array of Job IDs that should be returned. An empty array means all jobs.
  final List<String>? jobIDs;

  /// The end date in a date range query.
  final String? toDate;

  DescribeJobsRequestFilters({
    this.fromDate,
    this.jobIDs,
    this.toDate,
  });

  Map<String, dynamic> toJson() {
    final fromDate = this.fromDate;
    final jobIDs = this.jobIDs;
    final toDate = this.toDate;
    return {
      if (fromDate != null) 'fromDate': fromDate,
      if (jobIDs != null) 'jobIDs': jobIDs,
      if (toDate != null) 'toDate': toDate,
    };
  }
}

/// AWS account.
///
/// @nodoc
class Account {
  /// Account ID of AWS account.
  final String? accountID;

  Account({
    this.accountID,
  });

  factory Account.fromJson(Map<String, dynamic> json) {
    return Account(
      accountID: json['accountID'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accountID = this.accountID;
    return {
      if (accountID != null) 'accountID': accountID,
    };
  }
}

/// Resource launch actions filter.
///
/// @nodoc
class LaunchActionsRequestFilters {
  /// Launch actions Ids.
  final List<String>? actionIds;

  LaunchActionsRequestFilters({
    this.actionIds,
  });

  Map<String, dynamic> toJson() {
    final actionIds = this.actionIds;
    return {
      if (actionIds != null) 'actionIds': actionIds,
    };
  }
}

/// Source server in staging account that extended source server connected to.
///
/// @nodoc
class StagingSourceServer {
  /// The ARN of the source server.
  final String? arn;

  /// Hostname of staging source server.
  final String? hostname;

  /// A list of tags associated with the staging source server.
  final Map<String, String>? tags;

  StagingSourceServer({
    this.arn,
    this.hostname,
    this.tags,
  });

  factory StagingSourceServer.fromJson(Map<String, dynamic> json) {
    return StagingSourceServer(
      arn: json['arn'] as String?,
      hostname: json['hostname'] as String?,
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final hostname = this.hostname;
    final tags = this.tags;
    return {
      if (arn != null) 'arn': arn,
      if (hostname != null) 'hostname': hostname,
      if (tags != null) 'tags': tags,
    };
  }
}

/// @nodoc
class AccessDeniedException extends _s.GenericAwsException {
  AccessDeniedException({String? type, String? message})
      : super(type: type, code: 'AccessDeniedException', message: message);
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
class ServiceQuotaExceededException extends _s.GenericAwsException {
  ServiceQuotaExceededException({String? type, String? message})
      : super(
            type: type,
            code: 'ServiceQuotaExceededException',
            message: message);
}

/// @nodoc
class ThrottlingException extends _s.GenericAwsException {
  ThrottlingException({String? type, String? message})
      : super(type: type, code: 'ThrottlingException', message: message);
}

/// @nodoc
class UninitializedAccountException extends _s.GenericAwsException {
  UninitializedAccountException({String? type, String? message})
      : super(
            type: type,
            code: 'UninitializedAccountException',
            message: message);
}

/// @nodoc
class ValidationException extends _s.GenericAwsException {
  ValidationException({String? type, String? message})
      : super(type: type, code: 'ValidationException', message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'AccessDeniedException': (type, message) =>
      AccessDeniedException(type: type, message: message),
  'ConflictException': (type, message) =>
      ConflictException(type: type, message: message),
  'InternalServerException': (type, message) =>
      InternalServerException(type: type, message: message),
  'ResourceNotFoundException': (type, message) =>
      ResourceNotFoundException(type: type, message: message),
  'ServiceQuotaExceededException': (type, message) =>
      ServiceQuotaExceededException(type: type, message: message),
  'ThrottlingException': (type, message) =>
      ThrottlingException(type: type, message: message),
  'UninitializedAccountException': (type, message) =>
      UninitializedAccountException(type: type, message: message),
  'ValidationException': (type, message) =>
      ValidationException(type: type, message: message),
};
