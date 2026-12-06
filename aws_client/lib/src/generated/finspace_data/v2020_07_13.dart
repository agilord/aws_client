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

import 'v2020_07_13.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// The FinSpace APIs let you take actions inside the FinSpace.
class FinspaceData {
  final _s.RestJsonProtocol _protocol;
  factory FinspaceData({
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
      endpointPrefix: 'finspace-api',
    );
    return FinspaceData._(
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
  FinspaceData._({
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

  /// Adds a user to a permission group to grant permissions for actions a user
  /// can perform in FinSpace.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [permissionGroupId] :
  /// The unique identifier for the permission group.
  ///
  /// Parameter [userId] :
  /// The unique identifier for the user.
  ///
  /// Parameter [clientToken] :
  /// A token that ensures idempotency. This token expires in 10 minutes.
  Future<AssociateUserToPermissionGroupResponse>
      associateUserToPermissionGroup({
    required String permissionGroupId,
    required String userId,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/permission-group/${Uri.encodeComponent(permissionGroupId)}/users/${Uri.encodeComponent(userId)}',
      exceptionFnMap: _exceptionFns,
    );
    return AssociateUserToPermissionGroupResponse.fromJson(response);
  }

  /// Creates a new Changeset in a FinSpace Dataset.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [changeType] :
  /// The option to indicate how a Changeset will be applied to a Dataset.
  ///
  /// <ul>
  /// <li>
  /// <code>REPLACE</code> – Changeset will be considered as a replacement to
  /// all prior loaded Changesets.
  /// </li>
  /// <li>
  /// <code>APPEND</code> – Changeset will be considered as an addition to the
  /// end of all prior loaded Changesets.
  /// </li>
  /// <li>
  /// <code>MODIFY</code> – Changeset is considered as a replacement to a
  /// specific prior ingested Changeset.
  /// </li>
  /// </ul>
  ///
  /// Parameter [datasetId] :
  /// The unique identifier for the FinSpace Dataset where the Changeset will be
  /// created.
  ///
  /// Parameter [formatParams] :
  /// Options that define the structure of the source file(s) including the
  /// format type (<code>formatType</code>), header row
  /// (<code>withHeader</code>), data separation character
  /// (<code>separator</code>) and the type of compression
  /// (<code>compression</code>).
  ///
  /// <code>formatType</code> is a required attribute and can have the following
  /// values:
  ///
  /// <ul>
  /// <li>
  /// <code>PARQUET</code> – Parquet source file format.
  /// </li>
  /// <li>
  /// <code>CSV</code> – CSV source file format.
  /// </li>
  /// <li>
  /// <code>JSON</code> – JSON source file format.
  /// </li>
  /// <li>
  /// <code>XML</code> – XML source file format.
  /// </li>
  /// </ul>
  /// Here is an example of how you could specify the <code>formatParams</code>:
  ///
  /// <code> "formatParams": { "formatType": "CSV", "withHeader": "true",
  /// "separator": ",", "compression":"None" } </code>
  ///
  /// Note that if you only provide <code>formatType</code> as <code>CSV</code>,
  /// the rest of the attributes will automatically default to CSV values as
  /// following:
  ///
  /// <code> { "withHeader": "true", "separator": "," } </code>
  ///
  /// For more information about supported file formats, see <a
  /// href="https://docs.aws.amazon.com/finspace/latest/userguide/supported-data-types.html">Supported
  /// Data Types and File Formats</a> in the FinSpace User Guide.
  ///
  /// Parameter [sourceParams] :
  /// Options that define the location of the data being ingested
  /// (<code>s3SourcePath</code>) and the source of the changeset
  /// (<code>sourceType</code>).
  ///
  /// Both <code>s3SourcePath</code> and <code>sourceType</code> are required
  /// attributes.
  ///
  /// Here is an example of how you could specify the <code>sourceParams</code>:
  ///
  /// <code> "sourceParams": { "s3SourcePath":
  /// "s3://finspace-landing-us-east-2-bk7gcfvitndqa6ebnvys4d/scratch/wr5hh8pwkpqqkxa4sxrmcw/ingestion/equity.csv",
  /// "sourceType": "S3" } </code>
  ///
  /// The S3 path that you specify must allow the FinSpace role access. To do
  /// that, you first need to configure the IAM policy on S3 bucket. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/finspace/latest/data-api/fs-using-the-finspace-api.html#access-s3-buckets">Loading
  /// data from an Amazon S3 Bucket using the FinSpace API</a> section.
  ///
  /// Parameter [clientToken] :
  /// A token that ensures idempotency. This token expires in 10 minutes.
  Future<CreateChangesetResponse> createChangeset({
    required ChangeType changeType,
    required String datasetId,
    required Map<String, String> formatParams,
    required Map<String, String> sourceParams,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'changeType': changeType.value,
      'formatParams': formatParams,
      'sourceParams': sourceParams,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/datasets/${Uri.encodeComponent(datasetId)}/changesetsv2',
      exceptionFnMap: _exceptionFns,
    );
    return CreateChangesetResponse.fromJson(response);
  }

  /// Creates a new FinSpace Dataset.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [datasetTitle] :
  /// Display title for a FinSpace Dataset.
  ///
  /// Parameter [kind] :
  /// The format in which Dataset data is structured.
  ///
  /// <ul>
  /// <li>
  /// <code>TABULAR</code> – Data is structured in a tabular format.
  /// </li>
  /// <li>
  /// <code>NON_TABULAR</code> – Data is structured in a non-tabular format.
  /// </li>
  /// </ul>
  ///
  /// Parameter [permissionGroupParams] :
  /// Permission group parameters for Dataset permissions.
  ///
  /// Parameter [alias] :
  /// The unique resource identifier for a Dataset.
  ///
  /// Parameter [clientToken] :
  /// A token that ensures idempotency. This token expires in 10 minutes.
  ///
  /// Parameter [datasetDescription] :
  /// Description of a Dataset.
  ///
  /// Parameter [ownerInfo] :
  /// Contact information for a Dataset owner.
  ///
  /// Parameter [schemaDefinition] :
  /// Definition for a schema on a tabular Dataset.
  Future<CreateDatasetResponse> createDataset({
    required String datasetTitle,
    required DatasetKind kind,
    required PermissionGroupParams permissionGroupParams,
    String? alias,
    String? clientToken,
    String? datasetDescription,
    DatasetOwnerInfo? ownerInfo,
    SchemaUnion? schemaDefinition,
  }) async {
    final $payload = <String, dynamic>{
      'datasetTitle': datasetTitle,
      'kind': kind.value,
      'permissionGroupParams': permissionGroupParams,
      if (alias != null) 'alias': alias,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (datasetDescription != null) 'datasetDescription': datasetDescription,
      if (ownerInfo != null) 'ownerInfo': ownerInfo,
      if (schemaDefinition != null) 'schemaDefinition': schemaDefinition,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/datasetsv2',
      exceptionFnMap: _exceptionFns,
    );
    return CreateDatasetResponse.fromJson(response);
  }

  /// Creates a Dataview for a Dataset.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [datasetId] :
  /// The unique Dataset identifier that is used to create a Dataview.
  ///
  /// Parameter [destinationTypeParams] :
  /// Options that define the destination type for the Dataview.
  ///
  /// Parameter [asOfTimestamp] :
  /// Beginning time to use for the Dataview. The value is determined as epoch
  /// time in milliseconds. For example, the value for Monday, November 1, 2021
  /// 12:00:00 PM UTC is specified as 1635768000000.
  ///
  /// Parameter [autoUpdate] :
  /// Flag to indicate Dataview should be updated automatically.
  ///
  /// Parameter [clientToken] :
  /// A token that ensures idempotency. This token expires in 10 minutes.
  ///
  /// Parameter [partitionColumns] :
  /// Ordered set of column names used to partition data.
  ///
  /// Parameter [sortColumns] :
  /// Columns to be used for sorting the data.
  Future<CreateDataViewResponse> createDataView({
    required String datasetId,
    required DataViewDestinationTypeParams destinationTypeParams,
    int? asOfTimestamp,
    bool? autoUpdate,
    String? clientToken,
    List<String>? partitionColumns,
    List<String>? sortColumns,
  }) async {
    final $payload = <String, dynamic>{
      'destinationTypeParams': destinationTypeParams,
      if (asOfTimestamp != null) 'asOfTimestamp': asOfTimestamp,
      if (autoUpdate != null) 'autoUpdate': autoUpdate,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (partitionColumns != null) 'partitionColumns': partitionColumns,
      if (sortColumns != null) 'sortColumns': sortColumns,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/datasets/${Uri.encodeComponent(datasetId)}/dataviewsv2',
      exceptionFnMap: _exceptionFns,
    );
    return CreateDataViewResponse.fromJson(response);
  }

  /// Creates a group of permissions for various actions that a user can perform
  /// in FinSpace.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [LimitExceededException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [applicationPermissions] :
  /// The option to indicate FinSpace application permissions that are granted
  /// to a specific group.
  /// <important>
  /// When assigning application permissions, be aware that the permission
  /// <code>ManageUsersAndGroups</code> allows users to grant themselves or
  /// others access to any functionality in their FinSpace environment's
  /// application. It should only be granted to trusted users.
  /// </important>
  /// <ul>
  /// <li>
  /// <code>CreateDataset</code> – Group members can create new datasets.
  /// </li>
  /// <li>
  /// <code>ManageClusters</code> – Group members can manage Apache Spark
  /// clusters from FinSpace notebooks.
  /// </li>
  /// <li>
  /// <code>ManageUsersAndGroups</code> – Group members can manage users and
  /// permission groups. This is a privileged permission that allows users to
  /// grant themselves or others access to any functionality in the application.
  /// It should only be granted to trusted users.
  /// </li>
  /// <li>
  /// <code>ManageAttributeSets</code> – Group members can manage attribute
  /// sets.
  /// </li>
  /// <li>
  /// <code>ViewAuditData</code> – Group members can view audit data.
  /// </li>
  /// <li>
  /// <code>AccessNotebooks</code> – Group members will have access to FinSpace
  /// notebooks.
  /// </li>
  /// <li>
  /// <code>GetTemporaryCredentials</code> – Group members can get temporary API
  /// credentials.
  /// </li>
  /// </ul>
  ///
  /// Parameter [name] :
  /// The name of the permission group.
  ///
  /// Parameter [clientToken] :
  /// A token that ensures idempotency. This token expires in 10 minutes.
  ///
  /// Parameter [description] :
  /// A brief description for the permission group.
  Future<CreatePermissionGroupResponse> createPermissionGroup({
    required List<ApplicationPermission> applicationPermissions,
    required String name,
    String? clientToken,
    String? description,
  }) async {
    final $payload = <String, dynamic>{
      'applicationPermissions':
          applicationPermissions.map((e) => e.value).toList(),
      'name': name,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (description != null) 'description': description,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/permission-group',
      exceptionFnMap: _exceptionFns,
    );
    return CreatePermissionGroupResponse.fromJson(response);
  }

  /// Creates a new user in FinSpace.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [LimitExceededException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [emailAddress] :
  /// The email address of the user that you want to register. The email address
  /// serves as a uniquer identifier for each user and cannot be changed after
  /// it's created.
  ///
  /// Parameter [type] :
  /// The option to indicate the type of user. Use one of the following options
  /// to specify this parameter:
  ///
  /// <ul>
  /// <li>
  /// <code>SUPER_USER</code> – A user with permission to all the functionality
  /// and data in FinSpace.
  /// </li>
  /// <li>
  /// <code>APP_USER</code> – A user with specific permissions in FinSpace. The
  /// users are assigned permissions by adding them to a permission group.
  /// </li>
  /// </ul>
  ///
  /// Parameter [apiAccess] :
  /// The option to indicate whether the user can use the
  /// <code>GetProgrammaticAccessCredentials</code> API to obtain credentials
  /// that can then be used to access other FinSpace Data API operations.
  ///
  /// <ul>
  /// <li>
  /// <code>ENABLED</code> – The user has permissions to use the APIs.
  /// </li>
  /// <li>
  /// <code>DISABLED</code> – The user does not have permissions to use any
  /// APIs.
  /// </li>
  /// </ul>
  ///
  /// Parameter [apiAccessPrincipalArn] :
  /// The ARN identifier of an AWS user or role that is allowed to call the
  /// <code>GetProgrammaticAccessCredentials</code> API to obtain a credentials
  /// token for a specific FinSpace user. This must be an IAM role within your
  /// FinSpace account.
  ///
  /// Parameter [clientToken] :
  /// A token that ensures idempotency. This token expires in 10 minutes.
  ///
  /// Parameter [firstName] :
  /// The first name of the user that you want to register.
  ///
  /// Parameter [lastName] :
  /// The last name of the user that you want to register.
  Future<CreateUserResponse> createUser({
    required String emailAddress,
    required UserType type,
    ApiAccess? apiAccess,
    String? apiAccessPrincipalArn,
    String? clientToken,
    String? firstName,
    String? lastName,
  }) async {
    final $payload = <String, dynamic>{
      'emailAddress': emailAddress,
      'type': type.value,
      if (apiAccess != null) 'apiAccess': apiAccess.value,
      if (apiAccessPrincipalArn != null)
        'apiAccessPrincipalArn': apiAccessPrincipalArn,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (firstName != null) 'firstName': firstName,
      if (lastName != null) 'lastName': lastName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/user',
      exceptionFnMap: _exceptionFns,
    );
    return CreateUserResponse.fromJson(response);
  }

  /// Deletes a FinSpace Dataset.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [datasetId] :
  /// The unique identifier of the Dataset to be deleted.
  ///
  /// Parameter [clientToken] :
  /// A token that ensures idempotency. This token expires in 10 minutes.
  Future<DeleteDatasetResponse> deleteDataset({
    required String datasetId,
    String? clientToken,
  }) async {
    final $query = <String, List<String>>{
      if (clientToken != null) 'clientToken': [clientToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/datasetsv2/${Uri.encodeComponent(datasetId)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return DeleteDatasetResponse.fromJson(response);
  }

  /// Deletes a permission group. This action is irreversible.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [permissionGroupId] :
  /// The unique identifier for the permission group that you want to delete.
  ///
  /// Parameter [clientToken] :
  /// A token that ensures idempotency. This token expires in 10 minutes.
  Future<DeletePermissionGroupResponse> deletePermissionGroup({
    required String permissionGroupId,
    String? clientToken,
  }) async {
    final $query = <String, List<String>>{
      if (clientToken != null) 'clientToken': [clientToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/permission-group/${Uri.encodeComponent(permissionGroupId)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return DeletePermissionGroupResponse.fromJson(response);
  }

  /// Denies access to the FinSpace web application and API for the specified
  /// user.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [userId] :
  /// The unique identifier for the user that you want to deactivate.
  ///
  /// Parameter [clientToken] :
  /// A token that ensures idempotency. This token expires in 10 minutes.
  Future<DisableUserResponse> disableUser({
    required String userId,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/user/${Uri.encodeComponent(userId)}/disable',
      exceptionFnMap: _exceptionFns,
    );
    return DisableUserResponse.fromJson(response);
  }

  /// Removes a user from a permission group.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [permissionGroupId] :
  /// The unique identifier for the permission group.
  ///
  /// Parameter [userId] :
  /// The unique identifier for the user.
  ///
  /// Parameter [clientToken] :
  /// A token that ensures idempotency. This token expires in 10 minutes.
  Future<DisassociateUserFromPermissionGroupResponse>
      disassociateUserFromPermissionGroup({
    required String permissionGroupId,
    required String userId,
    String? clientToken,
  }) async {
    final $query = <String, List<String>>{
      if (clientToken != null) 'clientToken': [clientToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/permission-group/${Uri.encodeComponent(permissionGroupId)}/users/${Uri.encodeComponent(userId)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return DisassociateUserFromPermissionGroupResponse.fromJson(response);
  }

  /// Allows the specified user to access the FinSpace web application and API.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [userId] :
  /// The unique identifier for the user that you want to activate.
  ///
  /// Parameter [clientToken] :
  /// A token that ensures idempotency. This token expires in 10 minutes.
  Future<EnableUserResponse> enableUser({
    required String userId,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/user/${Uri.encodeComponent(userId)}/enable',
      exceptionFnMap: _exceptionFns,
    );
    return EnableUserResponse.fromJson(response);
  }

  /// Get information about a Changeset.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [changesetId] :
  /// The unique identifier of the Changeset for which to get data.
  ///
  /// Parameter [datasetId] :
  /// The unique identifier for the FinSpace Dataset where the Changeset is
  /// created.
  Future<GetChangesetResponse> getChangeset({
    required String changesetId,
    required String datasetId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/datasets/${Uri.encodeComponent(datasetId)}/changesetsv2/${Uri.encodeComponent(changesetId)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetChangesetResponse.fromJson(response);
  }

  /// Returns information about a Dataset.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [datasetId] :
  /// The unique identifier for a Dataset.
  Future<GetDatasetResponse> getDataset({
    required String datasetId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/datasetsv2/${Uri.encodeComponent(datasetId)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetDatasetResponse.fromJson(response);
  }

  /// Gets information about a Dataview.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [dataViewId] :
  /// The unique identifier for the Dataview.
  ///
  /// Parameter [datasetId] :
  /// The unique identifier for the Dataset used in the Dataview.
  Future<GetDataViewResponse> getDataView({
    required String dataViewId,
    required String datasetId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/datasets/${Uri.encodeComponent(datasetId)}/dataviewsv2/${Uri.encodeComponent(dataViewId)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetDataViewResponse.fromJson(response);
  }

  /// Returns the credentials to access the external Dataview from an S3
  /// location. To call this API:
  ///
  /// <ul>
  /// <li>
  /// You must retrieve the programmatic credentials.
  /// </li>
  /// <li>
  /// You must be a member of a FinSpace user group, where the dataset that you
  /// want to access has <code>Read Dataset Data</code> permissions.
  /// </li>
  /// </ul>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [dataViewId] :
  /// The unique identifier for the Dataview that you want to access.
  ///
  /// Parameter [datasetId] :
  /// The unique identifier for the Dataset.
  Future<GetExternalDataViewAccessDetailsResponse>
      getExternalDataViewAccessDetails({
    required String dataViewId,
    required String datasetId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'POST',
      requestUri:
          '/datasets/${Uri.encodeComponent(datasetId)}/dataviewsv2/${Uri.encodeComponent(dataViewId)}/external-access-details',
      exceptionFnMap: _exceptionFns,
    );
    return GetExternalDataViewAccessDetailsResponse.fromJson(response);
  }

  /// Retrieves the details of a specific permission group.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [permissionGroupId] :
  /// The unique identifier for the permission group.
  Future<GetPermissionGroupResponse> getPermissionGroup({
    required String permissionGroupId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/permission-group/${Uri.encodeComponent(permissionGroupId)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetPermissionGroupResponse.fromJson(response);
  }

  /// Request programmatic credentials to use with FinSpace SDK. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/finspace/latest/data-api/fs-using-the-finspace-api.html#accessing-credentials">Step
  /// 2. Access credentials programmatically using IAM access key id and secret
  /// access key</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [environmentId] :
  /// The FinSpace environment identifier.
  ///
  /// Parameter [durationInMinutes] :
  /// The time duration in which the credentials remain valid.
  Future<GetProgrammaticAccessCredentialsResponse>
      getProgrammaticAccessCredentials({
    required String environmentId,
    int? durationInMinutes,
  }) async {
    _s.validateNumRange(
      'durationInMinutes',
      durationInMinutes,
      1,
      60,
    );
    final $query = <String, List<String>>{
      'environmentId': [environmentId],
      if (durationInMinutes != null)
        'durationInMinutes': [durationInMinutes.toString()],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/credentials/programmatic',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return GetProgrammaticAccessCredentialsResponse.fromJson(response);
  }

  /// Retrieves details for a specific user.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [userId] :
  /// The unique identifier of the user to get data for.
  Future<GetUserResponse> getUser({
    required String userId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/user/${Uri.encodeComponent(userId)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetUserResponse.fromJson(response);
  }

  /// A temporary Amazon S3 location, where you can copy your files from a
  /// source location to stage or use as a scratch space in FinSpace notebook.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [locationType] :
  /// Specify the type of the working location.
  ///
  /// <ul>
  /// <li>
  /// <code>SAGEMAKER</code> – Use the Amazon S3 location as a temporary
  /// location to store data content when working with FinSpace Notebooks that
  /// run on SageMaker studio.
  /// </li>
  /// <li>
  /// <code>INGESTION</code> – Use the Amazon S3 location as a staging location
  /// to copy your data content and then use the location with the Changeset
  /// creation operation.
  /// </li>
  /// </ul>
  Future<GetWorkingLocationResponse> getWorkingLocation({
    LocationType? locationType,
  }) async {
    final $payload = <String, dynamic>{
      if (locationType != null) 'locationType': locationType.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/workingLocationV1',
      exceptionFnMap: _exceptionFns,
    );
    return GetWorkingLocationResponse.fromJson(response);
  }

  /// Lists the FinSpace Changesets for a Dataset.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [datasetId] :
  /// The unique identifier for the FinSpace Dataset to which the Changeset
  /// belongs.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results per page.
  ///
  /// Parameter [nextToken] :
  /// A token that indicates where a results page should begin.
  Future<ListChangesetsResponse> listChangesets({
    required String datasetId,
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
      requestUri: '/datasets/${Uri.encodeComponent(datasetId)}/changesetsv2',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListChangesetsResponse.fromJson(response);
  }

  /// Lists all of the active Datasets that a user has access to.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results per page.
  ///
  /// Parameter [nextToken] :
  /// A token that indicates where a results page should begin.
  Future<ListDatasetsResponse> listDatasets({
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
      requestUri: '/datasetsv2',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListDatasetsResponse.fromJson(response);
  }

  /// Lists all available Dataviews for a Dataset.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [datasetId] :
  /// The unique identifier of the Dataset for which to retrieve Dataviews.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results per page.
  ///
  /// Parameter [nextToken] :
  /// A token that indicates where a results page should begin.
  Future<ListDataViewsResponse> listDataViews({
    required String datasetId,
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
      requestUri: '/datasets/${Uri.encodeComponent(datasetId)}/dataviewsv2',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListDataViewsResponse.fromJson(response);
  }

  /// Lists all available permission groups in FinSpace.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results per page.
  ///
  /// Parameter [nextToken] :
  /// A token that indicates where a results page should begin.
  Future<ListPermissionGroupsResponse> listPermissionGroups({
    required int maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
      isRequired: true,
    );
    final $query = <String, List<String>>{
      'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/permission-group',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListPermissionGroupsResponse.fromJson(response);
  }

  /// Lists all the permission groups that are associated with a specific user.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results per page.
  ///
  /// Parameter [userId] :
  /// The unique identifier for the user.
  ///
  /// Parameter [nextToken] :
  /// A token that indicates where a results page should begin.
  Future<ListPermissionGroupsByUserResponse> listPermissionGroupsByUser({
    required int maxResults,
    required String userId,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
      isRequired: true,
    );
    final $query = <String, List<String>>{
      'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/user/${Uri.encodeComponent(userId)}/permission-groups',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListPermissionGroupsByUserResponse.fromJson(response);
  }

  /// Lists all available users in FinSpace.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results per page.
  ///
  /// Parameter [nextToken] :
  /// A token that indicates where a results page should begin.
  Future<ListUsersResponse> listUsers({
    required int maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
      isRequired: true,
    );
    final $query = <String, List<String>>{
      'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/user',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListUsersResponse.fromJson(response);
  }

  /// Lists details of all the users in a specific permission group.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results per page.
  ///
  /// Parameter [permissionGroupId] :
  /// The unique identifier for the permission group.
  ///
  /// Parameter [nextToken] :
  /// A token that indicates where a results page should begin.
  Future<ListUsersByPermissionGroupResponse> listUsersByPermissionGroup({
    required int maxResults,
    required String permissionGroupId,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
      isRequired: true,
    );
    final $query = <String, List<String>>{
      'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/permission-group/${Uri.encodeComponent(permissionGroupId)}/users',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListUsersByPermissionGroupResponse.fromJson(response);
  }

  /// Resets the password for a specified user ID and generates a temporary one.
  /// Only a superuser can reset password for other users. Resetting the
  /// password immediately invalidates the previous password associated with the
  /// user.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [userId] :
  /// The unique identifier of the user that a temporary password is requested
  /// for.
  ///
  /// Parameter [clientToken] :
  /// A token that ensures idempotency. This token expires in 10 minutes.
  Future<ResetUserPasswordResponse> resetUserPassword({
    required String userId,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/user/${Uri.encodeComponent(userId)}/password',
      exceptionFnMap: _exceptionFns,
    );
    return ResetUserPasswordResponse.fromJson(response);
  }

  /// Updates a FinSpace Changeset.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [changesetId] :
  /// The unique identifier for the Changeset to update.
  ///
  /// Parameter [datasetId] :
  /// The unique identifier for the FinSpace Dataset in which the Changeset is
  /// created.
  ///
  /// Parameter [formatParams] :
  /// Options that define the structure of the source file(s) including the
  /// format type (<code>formatType</code>), header row
  /// (<code>withHeader</code>), data separation character
  /// (<code>separator</code>) and the type of compression
  /// (<code>compression</code>).
  ///
  /// <code>formatType</code> is a required attribute and can have the following
  /// values:
  ///
  /// <ul>
  /// <li>
  /// <code>PARQUET</code> – Parquet source file format.
  /// </li>
  /// <li>
  /// <code>CSV</code> – CSV source file format.
  /// </li>
  /// <li>
  /// <code>JSON</code> – JSON source file format.
  /// </li>
  /// <li>
  /// <code>XML</code> – XML source file format.
  /// </li>
  /// </ul>
  /// Here is an example of how you could specify the <code>formatParams</code>:
  ///
  /// <code> "formatParams": { "formatType": "CSV", "withHeader": "true",
  /// "separator": ",", "compression":"None" } </code>
  ///
  /// Note that if you only provide <code>formatType</code> as <code>CSV</code>,
  /// the rest of the attributes will automatically default to CSV values as
  /// following:
  ///
  /// <code> { "withHeader": "true", "separator": "," } </code>
  ///
  /// For more information about supported file formats, see <a
  /// href="https://docs.aws.amazon.com/finspace/latest/userguide/supported-data-types.html">Supported
  /// Data Types and File Formats</a> in the FinSpace User Guide.
  ///
  /// Parameter [sourceParams] :
  /// Options that define the location of the data being ingested
  /// (<code>s3SourcePath</code>) and the source of the changeset
  /// (<code>sourceType</code>).
  ///
  /// Both <code>s3SourcePath</code> and <code>sourceType</code> are required
  /// attributes.
  ///
  /// Here is an example of how you could specify the <code>sourceParams</code>:
  ///
  /// <code> "sourceParams": { "s3SourcePath":
  /// "s3://finspace-landing-us-east-2-bk7gcfvitndqa6ebnvys4d/scratch/wr5hh8pwkpqqkxa4sxrmcw/ingestion/equity.csv",
  /// "sourceType": "S3" } </code>
  ///
  /// The S3 path that you specify must allow the FinSpace role access. To do
  /// that, you first need to configure the IAM policy on S3 bucket. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/finspace/latest/data-api/fs-using-the-finspace-api.html#access-s3-buckets">Loading
  /// data from an Amazon S3 Bucket using the FinSpace API</a>section.
  ///
  /// Parameter [clientToken] :
  /// A token that ensures idempotency. This token expires in 10 minutes.
  Future<UpdateChangesetResponse> updateChangeset({
    required String changesetId,
    required String datasetId,
    required Map<String, String> formatParams,
    required Map<String, String> sourceParams,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'formatParams': formatParams,
      'sourceParams': sourceParams,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri:
          '/datasets/${Uri.encodeComponent(datasetId)}/changesetsv2/${Uri.encodeComponent(changesetId)}',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateChangesetResponse.fromJson(response);
  }

  /// Updates a FinSpace Dataset.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [datasetId] :
  /// The unique identifier for the Dataset to update.
  ///
  /// Parameter [datasetTitle] :
  /// A display title for the Dataset.
  ///
  /// Parameter [kind] :
  /// The format in which the Dataset data is structured.
  ///
  /// <ul>
  /// <li>
  /// <code>TABULAR</code> – Data is structured in a tabular format.
  /// </li>
  /// <li>
  /// <code>NON_TABULAR</code> – Data is structured in a non-tabular format.
  /// </li>
  /// </ul>
  ///
  /// Parameter [alias] :
  /// The unique resource identifier for a Dataset.
  ///
  /// Parameter [clientToken] :
  /// A token that ensures idempotency. This token expires in 10 minutes.
  ///
  /// Parameter [datasetDescription] :
  /// A description for the Dataset.
  ///
  /// Parameter [schemaDefinition] :
  /// Definition for a schema on a tabular Dataset.
  Future<UpdateDatasetResponse> updateDataset({
    required String datasetId,
    required String datasetTitle,
    required DatasetKind kind,
    String? alias,
    String? clientToken,
    String? datasetDescription,
    SchemaUnion? schemaDefinition,
  }) async {
    final $payload = <String, dynamic>{
      'datasetTitle': datasetTitle,
      'kind': kind.value,
      if (alias != null) 'alias': alias,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (datasetDescription != null) 'datasetDescription': datasetDescription,
      if (schemaDefinition != null) 'schemaDefinition': schemaDefinition,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/datasetsv2/${Uri.encodeComponent(datasetId)}',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateDatasetResponse.fromJson(response);
  }

  /// Modifies the details of a permission group. You cannot modify a
  /// <code>permissionGroupID</code>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [permissionGroupId] :
  /// The unique identifier for the permission group to update.
  ///
  /// Parameter [applicationPermissions] :
  /// The permissions that are granted to a specific group for accessing the
  /// FinSpace application.
  /// <important>
  /// When assigning application permissions, be aware that the permission
  /// <code>ManageUsersAndGroups</code> allows users to grant themselves or
  /// others access to any functionality in their FinSpace environment's
  /// application. It should only be granted to trusted users.
  /// </important>
  /// <ul>
  /// <li>
  /// <code>CreateDataset</code> – Group members can create new datasets.
  /// </li>
  /// <li>
  /// <code>ManageClusters</code> – Group members can manage Apache Spark
  /// clusters from FinSpace notebooks.
  /// </li>
  /// <li>
  /// <code>ManageUsersAndGroups</code> – Group members can manage users and
  /// permission groups. This is a privileged permission that allows users to
  /// grant themselves or others access to any functionality in the application.
  /// It should only be granted to trusted users.
  /// </li>
  /// <li>
  /// <code>ManageAttributeSets</code> – Group members can manage attribute
  /// sets.
  /// </li>
  /// <li>
  /// <code>ViewAuditData</code> – Group members can view audit data.
  /// </li>
  /// <li>
  /// <code>AccessNotebooks</code> – Group members will have access to FinSpace
  /// notebooks.
  /// </li>
  /// <li>
  /// <code>GetTemporaryCredentials</code> – Group members can get temporary API
  /// credentials.
  /// </li>
  /// </ul>
  ///
  /// Parameter [clientToken] :
  /// A token that ensures idempotency. This token expires in 10 minutes.
  ///
  /// Parameter [description] :
  /// A brief description for the permission group.
  ///
  /// Parameter [name] :
  /// The name of the permission group.
  Future<UpdatePermissionGroupResponse> updatePermissionGroup({
    required String permissionGroupId,
    List<ApplicationPermission>? applicationPermissions,
    String? clientToken,
    String? description,
    String? name,
  }) async {
    final $payload = <String, dynamic>{
      if (applicationPermissions != null)
        'applicationPermissions':
            applicationPermissions.map((e) => e.value).toList(),
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (description != null) 'description': description,
      if (name != null) 'name': name,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/permission-group/${Uri.encodeComponent(permissionGroupId)}',
      exceptionFnMap: _exceptionFns,
    );
    return UpdatePermissionGroupResponse.fromJson(response);
  }

  /// Modifies the details of the specified user. You cannot update the
  /// <code>userId</code> for a user.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [userId] :
  /// The unique identifier for the user that you want to update.
  ///
  /// Parameter [apiAccess] :
  /// The option to indicate whether the user can use the
  /// <code>GetProgrammaticAccessCredentials</code> API to obtain credentials
  /// that can then be used to access other FinSpace Data API operations.
  ///
  /// <ul>
  /// <li>
  /// <code>ENABLED</code> – The user has permissions to use the APIs.
  /// </li>
  /// <li>
  /// <code>DISABLED</code> – The user does not have permissions to use any
  /// APIs.
  /// </li>
  /// </ul>
  ///
  /// Parameter [apiAccessPrincipalArn] :
  /// The ARN identifier of an AWS user or role that is allowed to call the
  /// <code>GetProgrammaticAccessCredentials</code> API to obtain a credentials
  /// token for a specific FinSpace user. This must be an IAM role within your
  /// FinSpace account.
  ///
  /// Parameter [clientToken] :
  /// A token that ensures idempotency. This token expires in 10 minutes.
  ///
  /// Parameter [firstName] :
  /// The first name of the user.
  ///
  /// Parameter [lastName] :
  /// The last name of the user.
  ///
  /// Parameter [type] :
  /// The option to indicate the type of user.
  ///
  /// <ul>
  /// <li>
  /// <code>SUPER_USER</code>– A user with permission to all the functionality
  /// and data in FinSpace.
  /// </li>
  /// <li>
  /// <code>APP_USER</code> – A user with specific permissions in FinSpace. The
  /// users are assigned permissions by adding them to a permission group.
  /// </li>
  /// </ul>
  Future<UpdateUserResponse> updateUser({
    required String userId,
    ApiAccess? apiAccess,
    String? apiAccessPrincipalArn,
    String? clientToken,
    String? firstName,
    String? lastName,
    UserType? type,
  }) async {
    final $payload = <String, dynamic>{
      if (apiAccess != null) 'apiAccess': apiAccess.value,
      if (apiAccessPrincipalArn != null)
        'apiAccessPrincipalArn': apiAccessPrincipalArn,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (firstName != null) 'firstName': firstName,
      if (lastName != null) 'lastName': lastName,
      if (type != null) 'type': type.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/user/${Uri.encodeComponent(userId)}',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateUserResponse.fromJson(response);
  }
}

/// @nodoc
class AssociateUserToPermissionGroupResponse {
  /// The returned status code of the response.
  final int? statusCode;

  AssociateUserToPermissionGroupResponse({
    this.statusCode,
  });

  factory AssociateUserToPermissionGroupResponse.fromJson(
      Map<String, dynamic> json) {
    return AssociateUserToPermissionGroupResponse(
      statusCode: json['statusCode'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final statusCode = this.statusCode;
    return {};
  }
}

/// The response from a CreateChangeset operation.
///
/// @nodoc
class CreateChangesetResponse {
  /// The unique identifier of the Changeset that is created.
  final String? changesetId;

  /// The unique identifier for the FinSpace Dataset where the Changeset is
  /// created.
  final String? datasetId;

  CreateChangesetResponse({
    this.changesetId,
    this.datasetId,
  });

  factory CreateChangesetResponse.fromJson(Map<String, dynamic> json) {
    return CreateChangesetResponse(
      changesetId: json['changesetId'] as String?,
      datasetId: json['datasetId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final changesetId = this.changesetId;
    final datasetId = this.datasetId;
    return {
      if (changesetId != null) 'changesetId': changesetId,
      if (datasetId != null) 'datasetId': datasetId,
    };
  }
}

/// The response from a CreateDataset operation
///
/// @nodoc
class CreateDatasetResponse {
  /// The unique identifier for the created Dataset.
  final String? datasetId;

  CreateDatasetResponse({
    this.datasetId,
  });

  factory CreateDatasetResponse.fromJson(Map<String, dynamic> json) {
    return CreateDatasetResponse(
      datasetId: json['datasetId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final datasetId = this.datasetId;
    return {
      if (datasetId != null) 'datasetId': datasetId,
    };
  }
}

/// Response for creating a data view.
///
/// @nodoc
class CreateDataViewResponse {
  /// The unique identifier for the created Dataview.
  final String? dataViewId;

  /// The unique identifier of the Dataset used for the Dataview.
  final String? datasetId;

  CreateDataViewResponse({
    this.dataViewId,
    this.datasetId,
  });

  factory CreateDataViewResponse.fromJson(Map<String, dynamic> json) {
    return CreateDataViewResponse(
      dataViewId: json['dataViewId'] as String?,
      datasetId: json['datasetId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dataViewId = this.dataViewId;
    final datasetId = this.datasetId;
    return {
      if (dataViewId != null) 'dataViewId': dataViewId,
      if (datasetId != null) 'datasetId': datasetId,
    };
  }
}

/// @nodoc
class CreatePermissionGroupResponse {
  /// The unique identifier for the permission group.
  final String? permissionGroupId;

  CreatePermissionGroupResponse({
    this.permissionGroupId,
  });

  factory CreatePermissionGroupResponse.fromJson(Map<String, dynamic> json) {
    return CreatePermissionGroupResponse(
      permissionGroupId: json['permissionGroupId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final permissionGroupId = this.permissionGroupId;
    return {
      if (permissionGroupId != null) 'permissionGroupId': permissionGroupId,
    };
  }
}

/// @nodoc
class CreateUserResponse {
  /// The unique identifier for the user.
  final String? userId;

  CreateUserResponse({
    this.userId,
  });

  factory CreateUserResponse.fromJson(Map<String, dynamic> json) {
    return CreateUserResponse(
      userId: json['userId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final userId = this.userId;
    return {
      if (userId != null) 'userId': userId,
    };
  }
}

/// The response from an DeleteDataset operation
///
/// @nodoc
class DeleteDatasetResponse {
  /// The unique identifier for the deleted Dataset.
  final String? datasetId;

  DeleteDatasetResponse({
    this.datasetId,
  });

  factory DeleteDatasetResponse.fromJson(Map<String, dynamic> json) {
    return DeleteDatasetResponse(
      datasetId: json['datasetId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final datasetId = this.datasetId;
    return {
      if (datasetId != null) 'datasetId': datasetId,
    };
  }
}

/// @nodoc
class DeletePermissionGroupResponse {
  /// The unique identifier for the deleted permission group.
  final String? permissionGroupId;

  DeletePermissionGroupResponse({
    this.permissionGroupId,
  });

  factory DeletePermissionGroupResponse.fromJson(Map<String, dynamic> json) {
    return DeletePermissionGroupResponse(
      permissionGroupId: json['permissionGroupId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final permissionGroupId = this.permissionGroupId;
    return {
      if (permissionGroupId != null) 'permissionGroupId': permissionGroupId,
    };
  }
}

/// @nodoc
class DisableUserResponse {
  /// The unique identifier for the deactivated user.
  final String? userId;

  DisableUserResponse({
    this.userId,
  });

  factory DisableUserResponse.fromJson(Map<String, dynamic> json) {
    return DisableUserResponse(
      userId: json['userId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final userId = this.userId;
    return {
      if (userId != null) 'userId': userId,
    };
  }
}

/// @nodoc
class DisassociateUserFromPermissionGroupResponse {
  /// The returned status code of the response.
  final int? statusCode;

  DisassociateUserFromPermissionGroupResponse({
    this.statusCode,
  });

  factory DisassociateUserFromPermissionGroupResponse.fromJson(
      Map<String, dynamic> json) {
    return DisassociateUserFromPermissionGroupResponse(
      statusCode: json['statusCode'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final statusCode = this.statusCode;
    return {};
  }
}

/// @nodoc
class EnableUserResponse {
  /// The unique identifier for the active user.
  final String? userId;

  EnableUserResponse({
    this.userId,
  });

  factory EnableUserResponse.fromJson(Map<String, dynamic> json) {
    return EnableUserResponse(
      userId: json['userId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final userId = this.userId;
    return {
      if (userId != null) 'userId': userId,
    };
  }
}

/// The response from a describe changeset operation
///
/// @nodoc
class GetChangesetResponse {
  /// Beginning time from which the Changeset is active. The value is determined
  /// as epoch time in milliseconds. For example, the value for Monday, November
  /// 1, 2021 12:00:00 PM UTC is specified as 1635768000000.
  final int? activeFromTimestamp;

  /// Time until which the Changeset is active. The value is determined as epoch
  /// time in milliseconds. For example, the value for Monday, November 1, 2021
  /// 12:00:00 PM UTC is specified as 1635768000000.
  final int? activeUntilTimestamp;

  /// Type that indicates how a Changeset is applied to a Dataset.
  ///
  /// <ul>
  /// <li>
  /// <code>REPLACE</code> – Changeset is considered as a replacement to all prior
  /// loaded Changesets.
  /// </li>
  /// <li>
  /// <code>APPEND</code> – Changeset is considered as an addition to the end of
  /// all prior loaded Changesets.
  /// </li>
  /// <li>
  /// <code>MODIFY</code> – Changeset is considered as a replacement to a specific
  /// prior ingested Changeset.
  /// </li>
  /// </ul>
  final ChangeType? changeType;

  /// The ARN identifier of the Changeset.
  final String? changesetArn;

  /// The unique identifier for a Changeset.
  final String? changesetId;

  /// The timestamp at which the Changeset was created in FinSpace. The value is
  /// determined as epoch time in milliseconds. For example, the value for Monday,
  /// November 1, 2021 12:00:00 PM UTC is specified as 1635768000000.
  final int? createTime;

  /// The unique identifier for the FinSpace Dataset where the Changeset is
  /// created.
  final String? datasetId;

  /// The structure with error messages.
  final ChangesetErrorInfo? errorInfo;

  /// Structure of the source file(s).
  final Map<String, String>? formatParams;

  /// Options that define the location of the data being ingested.
  final Map<String, String>? sourceParams;

  /// The status of Changeset creation operation.
  final IngestionStatus? status;

  /// The unique identifier of the updated Changeset.
  final String? updatedByChangesetId;

  /// The unique identifier of the Changeset that is being updated.
  final String? updatesChangesetId;

  GetChangesetResponse({
    this.activeFromTimestamp,
    this.activeUntilTimestamp,
    this.changeType,
    this.changesetArn,
    this.changesetId,
    this.createTime,
    this.datasetId,
    this.errorInfo,
    this.formatParams,
    this.sourceParams,
    this.status,
    this.updatedByChangesetId,
    this.updatesChangesetId,
  });

  factory GetChangesetResponse.fromJson(Map<String, dynamic> json) {
    return GetChangesetResponse(
      activeFromTimestamp: json['activeFromTimestamp'] as int?,
      activeUntilTimestamp: json['activeUntilTimestamp'] as int?,
      changeType: (json['changeType'] as String?)?.let(ChangeType.fromString),
      changesetArn: json['changesetArn'] as String?,
      changesetId: json['changesetId'] as String?,
      createTime: json['createTime'] as int?,
      datasetId: json['datasetId'] as String?,
      errorInfo: json['errorInfo'] != null
          ? ChangesetErrorInfo.fromJson(
              json['errorInfo'] as Map<String, dynamic>)
          : null,
      formatParams: (json['formatParams'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      sourceParams: (json['sourceParams'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      status: (json['status'] as String?)?.let(IngestionStatus.fromString),
      updatedByChangesetId: json['updatedByChangesetId'] as String?,
      updatesChangesetId: json['updatesChangesetId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final activeFromTimestamp = this.activeFromTimestamp;
    final activeUntilTimestamp = this.activeUntilTimestamp;
    final changeType = this.changeType;
    final changesetArn = this.changesetArn;
    final changesetId = this.changesetId;
    final createTime = this.createTime;
    final datasetId = this.datasetId;
    final errorInfo = this.errorInfo;
    final formatParams = this.formatParams;
    final sourceParams = this.sourceParams;
    final status = this.status;
    final updatedByChangesetId = this.updatedByChangesetId;
    final updatesChangesetId = this.updatesChangesetId;
    return {
      if (activeFromTimestamp != null)
        'activeFromTimestamp': activeFromTimestamp,
      if (activeUntilTimestamp != null)
        'activeUntilTimestamp': activeUntilTimestamp,
      if (changeType != null) 'changeType': changeType.value,
      if (changesetArn != null) 'changesetArn': changesetArn,
      if (changesetId != null) 'changesetId': changesetId,
      if (createTime != null) 'createTime': createTime,
      if (datasetId != null) 'datasetId': datasetId,
      if (errorInfo != null) 'errorInfo': errorInfo,
      if (formatParams != null) 'formatParams': formatParams,
      if (sourceParams != null) 'sourceParams': sourceParams,
      if (status != null) 'status': status.value,
      if (updatedByChangesetId != null)
        'updatedByChangesetId': updatedByChangesetId,
      if (updatesChangesetId != null) 'updatesChangesetId': updatesChangesetId,
    };
  }
}

/// Response for the GetDataset operation
///
/// @nodoc
class GetDatasetResponse {
  /// The unique resource identifier for a Dataset.
  final String? alias;

  /// The timestamp at which the Dataset was created in FinSpace. The value is
  /// determined as epoch time in milliseconds. For example, the value for Monday,
  /// November 1, 2021 12:00:00 PM UTC is specified as 1635768000000.
  final int? createTime;

  /// The ARN identifier of the Dataset.
  final String? datasetArn;

  /// A description of the Dataset.
  final String? datasetDescription;

  /// The unique identifier for a Dataset.
  final String? datasetId;

  /// Display title for a Dataset.
  final String? datasetTitle;

  /// The format in which Dataset data is structured.
  ///
  /// <ul>
  /// <li>
  /// <code>TABULAR</code> – Data is structured in a tabular format.
  /// </li>
  /// <li>
  /// <code>NON_TABULAR</code> – Data is structured in a non-tabular format.
  /// </li>
  /// </ul>
  final DatasetKind? kind;

  /// The last time that the Dataset was modified. The value is determined as
  /// epoch time in milliseconds. For example, the value for Monday, November 1,
  /// 2021 12:00:00 PM UTC is specified as 1635768000000.
  final int? lastModifiedTime;

  /// Definition for a schema on a tabular Dataset.
  final SchemaUnion? schemaDefinition;

  /// Status of the Dataset creation.
  ///
  /// <ul>
  /// <li>
  /// <code>PENDING</code> – Dataset is pending creation.
  /// </li>
  /// <li>
  /// <code>FAILED</code> – Dataset creation has failed.
  /// </li>
  /// <li>
  /// <code>SUCCESS</code> – Dataset creation has succeeded.
  /// </li>
  /// <li>
  /// <code>RUNNING</code> – Dataset creation is running.
  /// </li>
  /// </ul>
  final DatasetStatus? status;

  GetDatasetResponse({
    this.alias,
    this.createTime,
    this.datasetArn,
    this.datasetDescription,
    this.datasetId,
    this.datasetTitle,
    this.kind,
    this.lastModifiedTime,
    this.schemaDefinition,
    this.status,
  });

  factory GetDatasetResponse.fromJson(Map<String, dynamic> json) {
    return GetDatasetResponse(
      alias: json['alias'] as String?,
      createTime: json['createTime'] as int?,
      datasetArn: json['datasetArn'] as String?,
      datasetDescription: json['datasetDescription'] as String?,
      datasetId: json['datasetId'] as String?,
      datasetTitle: json['datasetTitle'] as String?,
      kind: (json['kind'] as String?)?.let(DatasetKind.fromString),
      lastModifiedTime: json['lastModifiedTime'] as int?,
      schemaDefinition: json['schemaDefinition'] != null
          ? SchemaUnion.fromJson(
              json['schemaDefinition'] as Map<String, dynamic>)
          : null,
      status: (json['status'] as String?)?.let(DatasetStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final alias = this.alias;
    final createTime = this.createTime;
    final datasetArn = this.datasetArn;
    final datasetDescription = this.datasetDescription;
    final datasetId = this.datasetId;
    final datasetTitle = this.datasetTitle;
    final kind = this.kind;
    final lastModifiedTime = this.lastModifiedTime;
    final schemaDefinition = this.schemaDefinition;
    final status = this.status;
    return {
      if (alias != null) 'alias': alias,
      if (createTime != null) 'createTime': createTime,
      if (datasetArn != null) 'datasetArn': datasetArn,
      if (datasetDescription != null) 'datasetDescription': datasetDescription,
      if (datasetId != null) 'datasetId': datasetId,
      if (datasetTitle != null) 'datasetTitle': datasetTitle,
      if (kind != null) 'kind': kind.value,
      if (lastModifiedTime != null) 'lastModifiedTime': lastModifiedTime,
      if (schemaDefinition != null) 'schemaDefinition': schemaDefinition,
      if (status != null) 'status': status.value,
    };
  }
}

/// Response from retrieving a dataview, which includes details on the target
/// database and table name
///
/// @nodoc
class GetDataViewResponse {
  /// Time range to use for the Dataview. The value is determined as epoch time in
  /// milliseconds. For example, the value for Monday, November 1, 2021 12:00:00
  /// PM UTC is specified as 1635768000000.
  final int? asOfTimestamp;

  /// Flag to indicate Dataview should be updated automatically.
  final bool? autoUpdate;

  /// The timestamp at which the Dataview was created in FinSpace. The value is
  /// determined as epoch time in milliseconds. For example, the value for Monday,
  /// November 1, 2021 12:00:00 PM UTC is specified as 1635768000000.
  final int? createTime;

  /// The ARN identifier of the Dataview.
  final String? dataViewArn;

  /// The unique identifier for the Dataview.
  final String? dataViewId;

  /// The unique identifier for the Dataset used in the Dataview.
  final String? datasetId;

  /// Options that define the destination type for the Dataview.
  final DataViewDestinationTypeParams? destinationTypeParams;

  /// Information about an error that occurred for the Dataview.
  final DataViewErrorInfo? errorInfo;

  /// The last time that a Dataview was modified. The value is determined as epoch
  /// time in milliseconds. For example, the value for Monday, November 1, 2021
  /// 12:00:00 PM UTC is specified as 1635768000000.
  final int? lastModifiedTime;

  /// Ordered set of column names used to partition data.
  final List<String>? partitionColumns;

  /// Columns to be used for sorting the data.
  final List<String>? sortColumns;

  /// The status of a Dataview creation.
  ///
  /// <ul>
  /// <li>
  /// <code>RUNNING</code> – Dataview creation is running.
  /// </li>
  /// <li>
  /// <code>STARTING</code> – Dataview creation is starting.
  /// </li>
  /// <li>
  /// <code>FAILED</code> – Dataview creation has failed.
  /// </li>
  /// <li>
  /// <code>CANCELLED</code> – Dataview creation has been cancelled.
  /// </li>
  /// <li>
  /// <code>TIMEOUT</code> – Dataview creation has timed out.
  /// </li>
  /// <li>
  /// <code>SUCCESS</code> – Dataview creation has succeeded.
  /// </li>
  /// <li>
  /// <code>PENDING</code> – Dataview creation is pending.
  /// </li>
  /// <li>
  /// <code>FAILED_CLEANUP_FAILED</code> – Dataview creation failed and resource
  /// cleanup failed.
  /// </li>
  /// </ul>
  final DataViewStatus? status;

  GetDataViewResponse({
    this.asOfTimestamp,
    this.autoUpdate,
    this.createTime,
    this.dataViewArn,
    this.dataViewId,
    this.datasetId,
    this.destinationTypeParams,
    this.errorInfo,
    this.lastModifiedTime,
    this.partitionColumns,
    this.sortColumns,
    this.status,
  });

  factory GetDataViewResponse.fromJson(Map<String, dynamic> json) {
    return GetDataViewResponse(
      asOfTimestamp: json['asOfTimestamp'] as int?,
      autoUpdate: json['autoUpdate'] as bool?,
      createTime: json['createTime'] as int?,
      dataViewArn: json['dataViewArn'] as String?,
      dataViewId: json['dataViewId'] as String?,
      datasetId: json['datasetId'] as String?,
      destinationTypeParams: json['destinationTypeParams'] != null
          ? DataViewDestinationTypeParams.fromJson(
              json['destinationTypeParams'] as Map<String, dynamic>)
          : null,
      errorInfo: json['errorInfo'] != null
          ? DataViewErrorInfo.fromJson(
              json['errorInfo'] as Map<String, dynamic>)
          : null,
      lastModifiedTime: json['lastModifiedTime'] as int?,
      partitionColumns: (json['partitionColumns'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      sortColumns: (json['sortColumns'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      status: (json['status'] as String?)?.let(DataViewStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final asOfTimestamp = this.asOfTimestamp;
    final autoUpdate = this.autoUpdate;
    final createTime = this.createTime;
    final dataViewArn = this.dataViewArn;
    final dataViewId = this.dataViewId;
    final datasetId = this.datasetId;
    final destinationTypeParams = this.destinationTypeParams;
    final errorInfo = this.errorInfo;
    final lastModifiedTime = this.lastModifiedTime;
    final partitionColumns = this.partitionColumns;
    final sortColumns = this.sortColumns;
    final status = this.status;
    return {
      if (asOfTimestamp != null) 'asOfTimestamp': asOfTimestamp,
      if (autoUpdate != null) 'autoUpdate': autoUpdate,
      if (createTime != null) 'createTime': createTime,
      if (dataViewArn != null) 'dataViewArn': dataViewArn,
      if (dataViewId != null) 'dataViewId': dataViewId,
      if (datasetId != null) 'datasetId': datasetId,
      if (destinationTypeParams != null)
        'destinationTypeParams': destinationTypeParams,
      if (errorInfo != null) 'errorInfo': errorInfo,
      if (lastModifiedTime != null) 'lastModifiedTime': lastModifiedTime,
      if (partitionColumns != null) 'partitionColumns': partitionColumns,
      if (sortColumns != null) 'sortColumns': sortColumns,
      if (status != null) 'status': status.value,
    };
  }
}

/// @nodoc
class GetExternalDataViewAccessDetailsResponse {
  /// The credentials required to access the external Dataview from the S3
  /// location.
  final AwsCredentials? credentials;

  /// The location where the external Dataview is stored.
  final S3Location? s3Location;

  GetExternalDataViewAccessDetailsResponse({
    this.credentials,
    this.s3Location,
  });

  factory GetExternalDataViewAccessDetailsResponse.fromJson(
      Map<String, dynamic> json) {
    return GetExternalDataViewAccessDetailsResponse(
      credentials: json['credentials'] != null
          ? AwsCredentials.fromJson(json['credentials'] as Map<String, dynamic>)
          : null,
      s3Location: json['s3Location'] != null
          ? S3Location.fromJson(json['s3Location'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final credentials = this.credentials;
    final s3Location = this.s3Location;
    return {
      if (credentials != null) 'credentials': credentials,
      if (s3Location != null) 's3Location': s3Location,
    };
  }
}

/// @nodoc
class GetPermissionGroupResponse {
  final PermissionGroup? permissionGroup;

  GetPermissionGroupResponse({
    this.permissionGroup,
  });

  factory GetPermissionGroupResponse.fromJson(Map<String, dynamic> json) {
    return GetPermissionGroupResponse(
      permissionGroup: json['permissionGroup'] != null
          ? PermissionGroup.fromJson(
              json['permissionGroup'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final permissionGroup = this.permissionGroup;
    return {
      if (permissionGroup != null) 'permissionGroup': permissionGroup,
    };
  }
}

/// Response for GetProgrammaticAccessCredentials operation
///
/// @nodoc
class GetProgrammaticAccessCredentialsResponse {
  /// Returns the programmatic credentials.
  final Credentials? credentials;

  /// Returns the duration in which the credentials will remain valid.
  final int? durationInMinutes;

  GetProgrammaticAccessCredentialsResponse({
    this.credentials,
    this.durationInMinutes,
  });

  factory GetProgrammaticAccessCredentialsResponse.fromJson(
      Map<String, dynamic> json) {
    return GetProgrammaticAccessCredentialsResponse(
      credentials: json['credentials'] != null
          ? Credentials.fromJson(json['credentials'] as Map<String, dynamic>)
          : null,
      durationInMinutes: json['durationInMinutes'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final credentials = this.credentials;
    final durationInMinutes = this.durationInMinutes;
    return {
      if (credentials != null) 'credentials': credentials,
      if (durationInMinutes != null) 'durationInMinutes': durationInMinutes,
    };
  }
}

/// @nodoc
class GetUserResponse {
  /// Indicates whether the user can use the
  /// <code>GetProgrammaticAccessCredentials</code> API to obtain credentials that
  /// can then be used to access other FinSpace Data API operations.
  ///
  /// <ul>
  /// <li>
  /// <code>ENABLED</code> – The user has permissions to use the APIs.
  /// </li>
  /// <li>
  /// <code>DISABLED</code> – The user does not have permissions to use any APIs.
  /// </li>
  /// </ul>
  final ApiAccess? apiAccess;

  /// The ARN identifier of an AWS user or role that is allowed to call the
  /// <code>GetProgrammaticAccessCredentials</code> API to obtain a credentials
  /// token for a specific FinSpace user. This must be an IAM role within your
  /// FinSpace account.
  final String? apiAccessPrincipalArn;

  /// The timestamp at which the user was created in FinSpace. The value is
  /// determined as epoch time in milliseconds.
  final int? createTime;

  /// The email address that is associated with the user.
  final String? emailAddress;

  /// The first name of the user.
  final String? firstName;

  /// Describes the last time the user was deactivated. The value is determined as
  /// epoch time in milliseconds.
  final int? lastDisabledTime;

  /// Describes the last time the user was activated. The value is determined as
  /// epoch time in milliseconds.
  final int? lastEnabledTime;

  /// Describes the last time that the user logged into their account. The value
  /// is determined as epoch time in milliseconds.
  final int? lastLoginTime;

  /// Describes the last time the user details were updated. The value is
  /// determined as epoch time in milliseconds.
  final int? lastModifiedTime;

  /// The last name of the user.
  final String? lastName;

  /// The current status of the user.
  ///
  /// <ul>
  /// <li>
  /// <code>CREATING</code> – The creation is in progress.
  /// </li>
  /// <li>
  /// <code>ENABLED</code> – The user is created and is currently active.
  /// </li>
  /// <li>
  /// <code>DISABLED</code> – The user is currently inactive.
  /// </li>
  /// </ul>
  final UserStatus? status;

  /// Indicates the type of user.
  ///
  /// <ul>
  /// <li>
  /// <code>SUPER_USER</code> – A user with permission to all the functionality
  /// and data in FinSpace.
  /// </li>
  /// </ul>
  /// <ul>
  /// <li>
  /// <code>APP_USER</code> – A user with specific permissions in FinSpace. The
  /// users are assigned permissions by adding them to a permission group.
  /// </li>
  /// </ul>
  final UserType? type;

  /// The unique identifier for the user that is retrieved.
  final String? userId;

  GetUserResponse({
    this.apiAccess,
    this.apiAccessPrincipalArn,
    this.createTime,
    this.emailAddress,
    this.firstName,
    this.lastDisabledTime,
    this.lastEnabledTime,
    this.lastLoginTime,
    this.lastModifiedTime,
    this.lastName,
    this.status,
    this.type,
    this.userId,
  });

  factory GetUserResponse.fromJson(Map<String, dynamic> json) {
    return GetUserResponse(
      apiAccess: (json['apiAccess'] as String?)?.let(ApiAccess.fromString),
      apiAccessPrincipalArn: json['apiAccessPrincipalArn'] as String?,
      createTime: json['createTime'] as int?,
      emailAddress: json['emailAddress'] as String?,
      firstName: json['firstName'] as String?,
      lastDisabledTime: json['lastDisabledTime'] as int?,
      lastEnabledTime: json['lastEnabledTime'] as int?,
      lastLoginTime: json['lastLoginTime'] as int?,
      lastModifiedTime: json['lastModifiedTime'] as int?,
      lastName: json['lastName'] as String?,
      status: (json['status'] as String?)?.let(UserStatus.fromString),
      type: (json['type'] as String?)?.let(UserType.fromString),
      userId: json['userId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final apiAccess = this.apiAccess;
    final apiAccessPrincipalArn = this.apiAccessPrincipalArn;
    final createTime = this.createTime;
    final emailAddress = this.emailAddress;
    final firstName = this.firstName;
    final lastDisabledTime = this.lastDisabledTime;
    final lastEnabledTime = this.lastEnabledTime;
    final lastLoginTime = this.lastLoginTime;
    final lastModifiedTime = this.lastModifiedTime;
    final lastName = this.lastName;
    final status = this.status;
    final type = this.type;
    final userId = this.userId;
    return {
      if (apiAccess != null) 'apiAccess': apiAccess.value,
      if (apiAccessPrincipalArn != null)
        'apiAccessPrincipalArn': apiAccessPrincipalArn,
      if (createTime != null) 'createTime': createTime,
      if (emailAddress != null) 'emailAddress': emailAddress,
      if (firstName != null) 'firstName': firstName,
      if (lastDisabledTime != null) 'lastDisabledTime': lastDisabledTime,
      if (lastEnabledTime != null) 'lastEnabledTime': lastEnabledTime,
      if (lastLoginTime != null) 'lastLoginTime': lastLoginTime,
      if (lastModifiedTime != null) 'lastModifiedTime': lastModifiedTime,
      if (lastName != null) 'lastName': lastName,
      if (status != null) 'status': status.value,
      if (type != null) 'type': type.value,
      if (userId != null) 'userId': userId,
    };
  }
}

/// @nodoc
class GetWorkingLocationResponse {
  /// Returns the Amazon S3 bucket name for the working location.
  final String? s3Bucket;

  /// Returns the Amazon S3 Path for the working location.
  final String? s3Path;

  /// Returns the Amazon S3 URI for the working location.
  final String? s3Uri;

  GetWorkingLocationResponse({
    this.s3Bucket,
    this.s3Path,
    this.s3Uri,
  });

  factory GetWorkingLocationResponse.fromJson(Map<String, dynamic> json) {
    return GetWorkingLocationResponse(
      s3Bucket: json['s3Bucket'] as String?,
      s3Path: json['s3Path'] as String?,
      s3Uri: json['s3Uri'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final s3Bucket = this.s3Bucket;
    final s3Path = this.s3Path;
    final s3Uri = this.s3Uri;
    return {
      if (s3Bucket != null) 's3Bucket': s3Bucket,
      if (s3Path != null) 's3Path': s3Path,
      if (s3Uri != null) 's3Uri': s3Uri,
    };
  }
}

/// Response to ListChangesetsResponse. This returns a list of dataset
/// changesets that match the query criteria.
///
/// @nodoc
class ListChangesetsResponse {
  /// List of Changesets found.
  final List<ChangesetSummary>? changesets;

  /// A token that indicates where a results page should begin.
  final String? nextToken;

  ListChangesetsResponse({
    this.changesets,
    this.nextToken,
  });

  factory ListChangesetsResponse.fromJson(Map<String, dynamic> json) {
    return ListChangesetsResponse(
      changesets: (json['changesets'] as List?)
          ?.nonNulls
          .map((e) => ChangesetSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final changesets = this.changesets;
    final nextToken = this.nextToken;
    return {
      if (changesets != null) 'changesets': changesets,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// Response for the ListDatasets operation
///
/// @nodoc
class ListDatasetsResponse {
  /// List of Datasets.
  final List<Dataset>? datasets;

  /// A token that indicates where a results page should begin.
  final String? nextToken;

  ListDatasetsResponse({
    this.datasets,
    this.nextToken,
  });

  factory ListDatasetsResponse.fromJson(Map<String, dynamic> json) {
    return ListDatasetsResponse(
      datasets: (json['datasets'] as List?)
          ?.nonNulls
          .map((e) => Dataset.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final datasets = this.datasets;
    final nextToken = this.nextToken;
    return {
      if (datasets != null) 'datasets': datasets,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListDataViewsResponse {
  /// A list of Dataviews.
  final List<DataViewSummary>? dataViews;

  /// A token that indicates where a results page should begin.
  final String? nextToken;

  ListDataViewsResponse({
    this.dataViews,
    this.nextToken,
  });

  factory ListDataViewsResponse.fromJson(Map<String, dynamic> json) {
    return ListDataViewsResponse(
      dataViews: (json['dataViews'] as List?)
          ?.nonNulls
          .map((e) => DataViewSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dataViews = this.dataViews;
    final nextToken = this.nextToken;
    return {
      if (dataViews != null) 'dataViews': dataViews,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListPermissionGroupsResponse {
  /// A token that indicates where a results page should begin.
  final String? nextToken;

  /// A list of all the permission groups.
  final List<PermissionGroup>? permissionGroups;

  ListPermissionGroupsResponse({
    this.nextToken,
    this.permissionGroups,
  });

  factory ListPermissionGroupsResponse.fromJson(Map<String, dynamic> json) {
    return ListPermissionGroupsResponse(
      nextToken: json['nextToken'] as String?,
      permissionGroups: (json['permissionGroups'] as List?)
          ?.nonNulls
          .map((e) => PermissionGroup.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final permissionGroups = this.permissionGroups;
    return {
      if (nextToken != null) 'nextToken': nextToken,
      if (permissionGroups != null) 'permissionGroups': permissionGroups,
    };
  }
}

/// @nodoc
class ListPermissionGroupsByUserResponse {
  /// A token that indicates where a results page should begin.
  final String? nextToken;

  /// A list of returned permission groups.
  final List<PermissionGroupByUser>? permissionGroups;

  ListPermissionGroupsByUserResponse({
    this.nextToken,
    this.permissionGroups,
  });

  factory ListPermissionGroupsByUserResponse.fromJson(
      Map<String, dynamic> json) {
    return ListPermissionGroupsByUserResponse(
      nextToken: json['nextToken'] as String?,
      permissionGroups: (json['permissionGroups'] as List?)
          ?.nonNulls
          .map((e) => PermissionGroupByUser.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final permissionGroups = this.permissionGroups;
    return {
      if (nextToken != null) 'nextToken': nextToken,
      if (permissionGroups != null) 'permissionGroups': permissionGroups,
    };
  }
}

/// @nodoc
class ListUsersResponse {
  /// A token that indicates where a results page should begin.
  final String? nextToken;

  /// A list of all the users.
  final List<User>? users;

  ListUsersResponse({
    this.nextToken,
    this.users,
  });

  factory ListUsersResponse.fromJson(Map<String, dynamic> json) {
    return ListUsersResponse(
      nextToken: json['nextToken'] as String?,
      users: (json['users'] as List?)
          ?.nonNulls
          .map((e) => User.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final users = this.users;
    return {
      if (nextToken != null) 'nextToken': nextToken,
      if (users != null) 'users': users,
    };
  }
}

/// @nodoc
class ListUsersByPermissionGroupResponse {
  /// A token that indicates where a results page should begin.
  final String? nextToken;

  /// Lists details of all users in a specific permission group.
  final List<UserByPermissionGroup>? users;

  ListUsersByPermissionGroupResponse({
    this.nextToken,
    this.users,
  });

  factory ListUsersByPermissionGroupResponse.fromJson(
      Map<String, dynamic> json) {
    return ListUsersByPermissionGroupResponse(
      nextToken: json['nextToken'] as String?,
      users: (json['users'] as List?)
          ?.nonNulls
          .map((e) => UserByPermissionGroup.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final users = this.users;
    return {
      if (nextToken != null) 'nextToken': nextToken,
      if (users != null) 'users': users,
    };
  }
}

/// @nodoc
class ResetUserPasswordResponse {
  /// A randomly generated temporary password for the requested user. This
  /// password expires in 7 days.
  final String? temporaryPassword;

  /// The unique identifier of the user that a new password is generated for.
  final String? userId;

  ResetUserPasswordResponse({
    this.temporaryPassword,
    this.userId,
  });

  factory ResetUserPasswordResponse.fromJson(Map<String, dynamic> json) {
    return ResetUserPasswordResponse(
      temporaryPassword: json['temporaryPassword'] as String?,
      userId: json['userId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final temporaryPassword = this.temporaryPassword;
    final userId = this.userId;
    return {
      if (temporaryPassword != null) 'temporaryPassword': temporaryPassword,
      if (userId != null) 'userId': userId,
    };
  }
}

/// The response from a update changeset operation.
///
/// @nodoc
class UpdateChangesetResponse {
  /// The unique identifier for the Changeset to update.
  final String? changesetId;

  /// The unique identifier for the FinSpace Dataset in which the Changeset is
  /// created.
  final String? datasetId;

  UpdateChangesetResponse({
    this.changesetId,
    this.datasetId,
  });

  factory UpdateChangesetResponse.fromJson(Map<String, dynamic> json) {
    return UpdateChangesetResponse(
      changesetId: json['changesetId'] as String?,
      datasetId: json['datasetId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final changesetId = this.changesetId;
    final datasetId = this.datasetId;
    return {
      if (changesetId != null) 'changesetId': changesetId,
      if (datasetId != null) 'datasetId': datasetId,
    };
  }
}

/// The response from an UpdateDataset operation
///
/// @nodoc
class UpdateDatasetResponse {
  /// The unique identifier for updated Dataset.
  final String? datasetId;

  UpdateDatasetResponse({
    this.datasetId,
  });

  factory UpdateDatasetResponse.fromJson(Map<String, dynamic> json) {
    return UpdateDatasetResponse(
      datasetId: json['datasetId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final datasetId = this.datasetId;
    return {
      if (datasetId != null) 'datasetId': datasetId,
    };
  }
}

/// @nodoc
class UpdatePermissionGroupResponse {
  /// The unique identifier for the updated permission group.
  final String? permissionGroupId;

  UpdatePermissionGroupResponse({
    this.permissionGroupId,
  });

  factory UpdatePermissionGroupResponse.fromJson(Map<String, dynamic> json) {
    return UpdatePermissionGroupResponse(
      permissionGroupId: json['permissionGroupId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final permissionGroupId = this.permissionGroupId;
    return {
      if (permissionGroupId != null) 'permissionGroupId': permissionGroupId,
    };
  }
}

/// @nodoc
class UpdateUserResponse {
  /// The unique identifier of the updated user.
  final String? userId;

  UpdateUserResponse({
    this.userId,
  });

  factory UpdateUserResponse.fromJson(Map<String, dynamic> json) {
    return UpdateUserResponse(
      userId: json['userId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final userId = this.userId;
    return {
      if (userId != null) 'userId': userId,
    };
  }
}

/// @nodoc
class UserType {
  static const superUser = UserType._('SUPER_USER');
  static const appUser = UserType._('APP_USER');

  final String value;

  const UserType._(this.value);

  static const values = [superUser, appUser];

  static UserType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => UserType._(value));

  @override
  bool operator ==(other) => other is UserType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ApiAccess {
  static const enabled = ApiAccess._('ENABLED');
  static const disabled = ApiAccess._('DISABLED');

  final String value;

  const ApiAccess._(this.value);

  static const values = [enabled, disabled];

  static ApiAccess fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ApiAccess._(value));

  @override
  bool operator ==(other) => other is ApiAccess && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ApplicationPermission {
  static const createDataset = ApplicationPermission._('CreateDataset');
  static const manageClusters = ApplicationPermission._('ManageClusters');
  static const manageUsersAndGroups =
      ApplicationPermission._('ManageUsersAndGroups');
  static const manageAttributeSets =
      ApplicationPermission._('ManageAttributeSets');
  static const viewAuditData = ApplicationPermission._('ViewAuditData');
  static const accessNotebooks = ApplicationPermission._('AccessNotebooks');
  static const getTemporaryCredentials =
      ApplicationPermission._('GetTemporaryCredentials');

  final String value;

  const ApplicationPermission._(this.value);

  static const values = [
    createDataset,
    manageClusters,
    manageUsersAndGroups,
    manageAttributeSets,
    viewAuditData,
    accessNotebooks,
    getTemporaryCredentials
  ];

  static ApplicationPermission fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ApplicationPermission._(value));

  @override
  bool operator ==(other) =>
      other is ApplicationPermission && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Dataset Kind
///
/// @nodoc
class DatasetKind {
  static const tabular = DatasetKind._('TABULAR');
  static const nonTabular = DatasetKind._('NON_TABULAR');

  final String value;

  const DatasetKind._(this.value);

  static const values = [tabular, nonTabular];

  static DatasetKind fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => DatasetKind._(value));

  @override
  bool operator ==(other) => other is DatasetKind && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A union of schema types.
///
/// @nodoc
class SchemaUnion {
  /// The configuration for a schema on a tabular Dataset.
  final SchemaDefinition? tabularSchemaConfig;

  SchemaUnion({
    this.tabularSchemaConfig,
  });

  factory SchemaUnion.fromJson(Map<String, dynamic> json) {
    return SchemaUnion(
      tabularSchemaConfig: json['tabularSchemaConfig'] != null
          ? SchemaDefinition.fromJson(
              json['tabularSchemaConfig'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final tabularSchemaConfig = this.tabularSchemaConfig;
    return {
      if (tabularSchemaConfig != null)
        'tabularSchemaConfig': tabularSchemaConfig,
    };
  }
}

/// Definition for a schema on a tabular Dataset.
///
/// @nodoc
class SchemaDefinition {
  /// List of column definitions.
  final List<ColumnDefinition>? columns;

  /// List of column names used for primary key.
  final List<String>? primaryKeyColumns;

  SchemaDefinition({
    this.columns,
    this.primaryKeyColumns,
  });

  factory SchemaDefinition.fromJson(Map<String, dynamic> json) {
    return SchemaDefinition(
      columns: (json['columns'] as List?)
          ?.nonNulls
          .map((e) => ColumnDefinition.fromJson(e as Map<String, dynamic>))
          .toList(),
      primaryKeyColumns: (json['primaryKeyColumns'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final columns = this.columns;
    final primaryKeyColumns = this.primaryKeyColumns;
    return {
      if (columns != null) 'columns': columns,
      if (primaryKeyColumns != null) 'primaryKeyColumns': primaryKeyColumns,
    };
  }
}

/// The definition of a column in a tabular Dataset.
///
/// @nodoc
class ColumnDefinition {
  /// Description for a column.
  final String? columnDescription;

  /// The name of a column.
  final String? columnName;

  /// Data type of a column.
  ///
  /// <ul>
  /// <li>
  /// <code>STRING</code> – A String data type.
  ///
  /// <code>CHAR</code> – A char data type.
  ///
  /// <code>INTEGER</code> – An integer data type.
  ///
  /// <code>TINYINT</code> – A tinyint data type.
  ///
  /// <code>SMALLINT</code> – A smallint data type.
  ///
  /// <code>BIGINT</code> – A bigint data type.
  ///
  /// <code>FLOAT</code> – A float data type.
  ///
  /// <code>DOUBLE</code> – A double data type.
  ///
  /// <code>DATE</code> – A date data type.
  ///
  /// <code>DATETIME</code> – A datetime data type.
  ///
  /// <code>BOOLEAN</code> – A boolean data type.
  ///
  /// <code>BINARY</code> – A binary data type.
  /// </li>
  /// </ul>
  final ColumnDataType? dataType;

  ColumnDefinition({
    this.columnDescription,
    this.columnName,
    this.dataType,
  });

  factory ColumnDefinition.fromJson(Map<String, dynamic> json) {
    return ColumnDefinition(
      columnDescription: json['columnDescription'] as String?,
      columnName: json['columnName'] as String?,
      dataType: (json['dataType'] as String?)?.let(ColumnDataType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final columnDescription = this.columnDescription;
    final columnName = this.columnName;
    final dataType = this.dataType;
    return {
      if (columnDescription != null) 'columnDescription': columnDescription,
      if (columnName != null) 'columnName': columnName,
      if (dataType != null) 'dataType': dataType.value,
    };
  }
}

/// Data type of a column.
///
/// @nodoc
class ColumnDataType {
  static const string = ColumnDataType._('STRING');
  static const char = ColumnDataType._('CHAR');
  static const integer = ColumnDataType._('INTEGER');
  static const tinyint = ColumnDataType._('TINYINT');
  static const smallint = ColumnDataType._('SMALLINT');
  static const bigint = ColumnDataType._('BIGINT');
  static const float = ColumnDataType._('FLOAT');
  static const $double = ColumnDataType._('DOUBLE');
  static const date = ColumnDataType._('DATE');
  static const datetime = ColumnDataType._('DATETIME');
  static const boolean = ColumnDataType._('BOOLEAN');
  static const binary = ColumnDataType._('BINARY');

  final String value;

  const ColumnDataType._(this.value);

  static const values = [
    string,
    char,
    integer,
    tinyint,
    smallint,
    bigint,
    float,
    $double,
    date,
    datetime,
    boolean,
    binary
  ];

  static ColumnDataType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ColumnDataType._(value));

  @override
  bool operator ==(other) => other is ColumnDataType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The structure of a user associated with a permission group.
///
/// @nodoc
class UserByPermissionGroup {
  /// Indicates whether the user can access FinSpace API operations.
  ///
  /// <ul>
  /// <li>
  /// <code>ENABLED</code> – The user has permissions to use the API operations.
  /// </li>
  /// <li>
  /// <code>DISABLED</code> – The user does not have permissions to use any API
  /// operations.
  /// </li>
  /// </ul>
  final ApiAccess? apiAccess;

  /// The IAM ARN identifier that is attached to FinSpace API calls.
  final String? apiAccessPrincipalArn;

  /// The email address of the user. The email address serves as a unique
  /// identifier for each user and cannot be changed after it's created.
  final String? emailAddress;

  /// The first name of the user.
  final String? firstName;

  /// The last name of the user.
  final String? lastName;

  /// Indicates the status of the user within a permission group.
  ///
  /// <ul>
  /// <li>
  /// <code>ADDITION_IN_PROGRESS</code> – The user is currently being added to the
  /// permission group.
  /// </li>
  /// <li>
  /// <code>ADDITION_SUCCESS</code> – The user is successfully added to the
  /// permission group.
  /// </li>
  /// <li>
  /// <code>REMOVAL_IN_PROGRESS</code> – The user is currently being removed from
  /// the permission group.
  /// </li>
  /// </ul>
  final PermissionGroupMembershipStatus? membershipStatus;

  /// The current status of the user.
  ///
  /// <ul>
  /// <li>
  /// <code>CREATING</code> – The user creation is in progress.
  /// </li>
  /// <li>
  /// <code>ENABLED</code> – The user is created and is currently active.
  /// </li>
  /// <li>
  /// <code>DISABLED</code> – The user is currently inactive.
  /// </li>
  /// </ul>
  final UserStatus? status;

  /// Indicates the type of user.
  ///
  /// <ul>
  /// <li>
  /// <code>SUPER_USER</code> – A user with permission to all the functionality
  /// and data in FinSpace.
  /// </li>
  /// <li>
  /// <code>APP_USER</code> – A user with specific permissions in FinSpace. The
  /// users are assigned permissions by adding them to a permission group.
  /// </li>
  /// </ul>
  final UserType? type;

  /// The unique identifier for the user.
  final String? userId;

  UserByPermissionGroup({
    this.apiAccess,
    this.apiAccessPrincipalArn,
    this.emailAddress,
    this.firstName,
    this.lastName,
    this.membershipStatus,
    this.status,
    this.type,
    this.userId,
  });

  factory UserByPermissionGroup.fromJson(Map<String, dynamic> json) {
    return UserByPermissionGroup(
      apiAccess: (json['apiAccess'] as String?)?.let(ApiAccess.fromString),
      apiAccessPrincipalArn: json['apiAccessPrincipalArn'] as String?,
      emailAddress: json['emailAddress'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      membershipStatus: (json['membershipStatus'] as String?)
          ?.let(PermissionGroupMembershipStatus.fromString),
      status: (json['status'] as String?)?.let(UserStatus.fromString),
      type: (json['type'] as String?)?.let(UserType.fromString),
      userId: json['userId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final apiAccess = this.apiAccess;
    final apiAccessPrincipalArn = this.apiAccessPrincipalArn;
    final emailAddress = this.emailAddress;
    final firstName = this.firstName;
    final lastName = this.lastName;
    final membershipStatus = this.membershipStatus;
    final status = this.status;
    final type = this.type;
    final userId = this.userId;
    return {
      if (apiAccess != null) 'apiAccess': apiAccess.value,
      if (apiAccessPrincipalArn != null)
        'apiAccessPrincipalArn': apiAccessPrincipalArn,
      if (emailAddress != null) 'emailAddress': emailAddress,
      if (firstName != null) 'firstName': firstName,
      if (lastName != null) 'lastName': lastName,
      if (membershipStatus != null) 'membershipStatus': membershipStatus.value,
      if (status != null) 'status': status.value,
      if (type != null) 'type': type.value,
      if (userId != null) 'userId': userId,
    };
  }
}

/// @nodoc
class UserStatus {
  static const creating = UserStatus._('CREATING');
  static const enabled = UserStatus._('ENABLED');
  static const disabled = UserStatus._('DISABLED');

  final String value;

  const UserStatus._(this.value);

  static const values = [creating, enabled, disabled];

  static UserStatus fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => UserStatus._(value));

  @override
  bool operator ==(other) => other is UserStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class PermissionGroupMembershipStatus {
  static const additionInProgress =
      PermissionGroupMembershipStatus._('ADDITION_IN_PROGRESS');
  static const additionSuccess =
      PermissionGroupMembershipStatus._('ADDITION_SUCCESS');
  static const removalInProgress =
      PermissionGroupMembershipStatus._('REMOVAL_IN_PROGRESS');

  final String value;

  const PermissionGroupMembershipStatus._(this.value);

  static const values = [
    additionInProgress,
    additionSuccess,
    removalInProgress
  ];

  static PermissionGroupMembershipStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PermissionGroupMembershipStatus._(value));

  @override
  bool operator ==(other) =>
      other is PermissionGroupMembershipStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The details of the user.
///
/// @nodoc
class User {
  /// Indicates whether the user can use the
  /// <code>GetProgrammaticAccessCredentials</code> API to obtain credentials that
  /// can then be used to access other FinSpace Data API operations.
  ///
  /// <ul>
  /// <li>
  /// <code>ENABLED</code> – The user has permissions to use the APIs.
  /// </li>
  /// <li>
  /// <code>DISABLED</code> – The user does not have permissions to use any APIs.
  /// </li>
  /// </ul>
  final ApiAccess? apiAccess;

  /// The ARN identifier of an AWS user or role that is allowed to call the
  /// <code>GetProgrammaticAccessCredentials</code> API to obtain a credentials
  /// token for a specific FinSpace user. This must be an IAM role within your
  /// FinSpace account.
  final String? apiAccessPrincipalArn;

  /// The timestamp at which the user was created in FinSpace. The value is
  /// determined as epoch time in milliseconds.
  final int? createTime;

  /// The email address of the user. The email address serves as a uniquer
  /// identifier for each user and cannot be changed after it's created.
  final String? emailAddress;

  /// The first name of the user.
  final String? firstName;

  /// Describes the last time the user was deactivated. The value is determined as
  /// epoch time in milliseconds.
  final int? lastDisabledTime;

  /// Describes the last time the user was activated. The value is determined as
  /// epoch time in milliseconds.
  final int? lastEnabledTime;

  /// Describes the last time that the user logged into their account. The value
  /// is determined as epoch time in milliseconds.
  final int? lastLoginTime;

  /// Describes the last time the user was updated. The value is determined as
  /// epoch time in milliseconds.
  final int? lastModifiedTime;

  /// The last name of the user.
  final String? lastName;

  /// The current status of the user.
  ///
  /// <ul>
  /// <li>
  /// <code>CREATING</code> – The user creation is in progress.
  /// </li>
  /// <li>
  /// <code>ENABLED</code> – The user is created and is currently active.
  /// </li>
  /// <li>
  /// <code>DISABLED</code> – The user is currently inactive.
  /// </li>
  /// </ul>
  final UserStatus? status;

  /// Indicates the type of user.
  ///
  /// <ul>
  /// <li>
  /// <code>SUPER_USER</code> – A user with permission to all the functionality
  /// and data in FinSpace.
  /// </li>
  /// <li>
  /// <code>APP_USER</code> – A user with specific permissions in FinSpace. The
  /// users are assigned permissions by adding them to a permission group.
  /// </li>
  /// </ul>
  final UserType? type;

  /// The unique identifier for the user.
  final String? userId;

  User({
    this.apiAccess,
    this.apiAccessPrincipalArn,
    this.createTime,
    this.emailAddress,
    this.firstName,
    this.lastDisabledTime,
    this.lastEnabledTime,
    this.lastLoginTime,
    this.lastModifiedTime,
    this.lastName,
    this.status,
    this.type,
    this.userId,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      apiAccess: (json['apiAccess'] as String?)?.let(ApiAccess.fromString),
      apiAccessPrincipalArn: json['apiAccessPrincipalArn'] as String?,
      createTime: json['createTime'] as int?,
      emailAddress: json['emailAddress'] as String?,
      firstName: json['firstName'] as String?,
      lastDisabledTime: json['lastDisabledTime'] as int?,
      lastEnabledTime: json['lastEnabledTime'] as int?,
      lastLoginTime: json['lastLoginTime'] as int?,
      lastModifiedTime: json['lastModifiedTime'] as int?,
      lastName: json['lastName'] as String?,
      status: (json['status'] as String?)?.let(UserStatus.fromString),
      type: (json['type'] as String?)?.let(UserType.fromString),
      userId: json['userId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final apiAccess = this.apiAccess;
    final apiAccessPrincipalArn = this.apiAccessPrincipalArn;
    final createTime = this.createTime;
    final emailAddress = this.emailAddress;
    final firstName = this.firstName;
    final lastDisabledTime = this.lastDisabledTime;
    final lastEnabledTime = this.lastEnabledTime;
    final lastLoginTime = this.lastLoginTime;
    final lastModifiedTime = this.lastModifiedTime;
    final lastName = this.lastName;
    final status = this.status;
    final type = this.type;
    final userId = this.userId;
    return {
      if (apiAccess != null) 'apiAccess': apiAccess.value,
      if (apiAccessPrincipalArn != null)
        'apiAccessPrincipalArn': apiAccessPrincipalArn,
      if (createTime != null) 'createTime': createTime,
      if (emailAddress != null) 'emailAddress': emailAddress,
      if (firstName != null) 'firstName': firstName,
      if (lastDisabledTime != null) 'lastDisabledTime': lastDisabledTime,
      if (lastEnabledTime != null) 'lastEnabledTime': lastEnabledTime,
      if (lastLoginTime != null) 'lastLoginTime': lastLoginTime,
      if (lastModifiedTime != null) 'lastModifiedTime': lastModifiedTime,
      if (lastName != null) 'lastName': lastName,
      if (status != null) 'status': status.value,
      if (type != null) 'type': type.value,
      if (userId != null) 'userId': userId,
    };
  }
}

/// The structure of a permission group associated with a user.
///
/// @nodoc
class PermissionGroupByUser {
  /// Indicates the status of the user within a permission group.
  ///
  /// <ul>
  /// <li>
  /// <code>ADDITION_IN_PROGRESS</code> – The user is currently being added to the
  /// permission group.
  /// </li>
  /// <li>
  /// <code>ADDITION_SUCCESS</code> – The user is successfully added to the
  /// permission group.
  /// </li>
  /// <li>
  /// <code>REMOVAL_IN_PROGRESS</code> – The user is currently being removed from
  /// the permission group.
  /// </li>
  /// </ul>
  final PermissionGroupMembershipStatus? membershipStatus;

  /// The name of the permission group.
  final String? name;

  /// The unique identifier for the permission group.
  final String? permissionGroupId;

  PermissionGroupByUser({
    this.membershipStatus,
    this.name,
    this.permissionGroupId,
  });

  factory PermissionGroupByUser.fromJson(Map<String, dynamic> json) {
    return PermissionGroupByUser(
      membershipStatus: (json['membershipStatus'] as String?)
          ?.let(PermissionGroupMembershipStatus.fromString),
      name: json['name'] as String?,
      permissionGroupId: json['permissionGroupId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final membershipStatus = this.membershipStatus;
    final name = this.name;
    final permissionGroupId = this.permissionGroupId;
    return {
      if (membershipStatus != null) 'membershipStatus': membershipStatus.value,
      if (name != null) 'name': name,
      if (permissionGroupId != null) 'permissionGroupId': permissionGroupId,
    };
  }
}

/// The structure for a permission group.
///
/// @nodoc
class PermissionGroup {
  /// Indicates the permissions that are granted to a specific group for accessing
  /// the FinSpace application.
  /// <important>
  /// When assigning application permissions, be aware that the permission
  /// <code>ManageUsersAndGroups</code> allows users to grant themselves or others
  /// access to any functionality in their FinSpace environment's application. It
  /// should only be granted to trusted users.
  /// </important>
  /// <ul>
  /// <li>
  /// <code>CreateDataset</code> – Group members can create new datasets.
  /// </li>
  /// <li>
  /// <code>ManageClusters</code> – Group members can manage Apache Spark clusters
  /// from FinSpace notebooks.
  /// </li>
  /// <li>
  /// <code>ManageUsersAndGroups</code> – Group members can manage users and
  /// permission groups. This is a privileged permission that allows users to
  /// grant themselves or others access to any functionality in the application.
  /// It should only be granted to trusted users.
  /// </li>
  /// <li>
  /// <code>ManageAttributeSets</code> – Group members can manage attribute sets.
  /// </li>
  /// <li>
  /// <code>ViewAuditData</code> – Group members can view audit data.
  /// </li>
  /// <li>
  /// <code>AccessNotebooks</code> – Group members will have access to FinSpace
  /// notebooks.
  /// </li>
  /// <li>
  /// <code>GetTemporaryCredentials</code> – Group members can get temporary API
  /// credentials.
  /// </li>
  /// </ul>
  final List<ApplicationPermission>? applicationPermissions;

  /// The timestamp at which the group was created in FinSpace. The value is
  /// determined as epoch time in milliseconds.
  final int? createTime;

  /// A brief description for the permission group.
  final String? description;

  /// Describes the last time the permission group was updated. The value is
  /// determined as epoch time in milliseconds.
  final int? lastModifiedTime;

  /// Indicates the status of the user within a permission group.
  ///
  /// <ul>
  /// <li>
  /// <code>ADDITION_IN_PROGRESS</code> – The user is currently being added to the
  /// permission group.
  /// </li>
  /// <li>
  /// <code>ADDITION_SUCCESS</code> – The user is successfully added to the
  /// permission group.
  /// </li>
  /// <li>
  /// <code>REMOVAL_IN_PROGRESS</code> – The user is currently being removed from
  /// the permission group.
  /// </li>
  /// </ul>
  final PermissionGroupMembershipStatus? membershipStatus;

  /// The name of the permission group.
  final String? name;

  /// The unique identifier for the permission group.
  final String? permissionGroupId;

  PermissionGroup({
    this.applicationPermissions,
    this.createTime,
    this.description,
    this.lastModifiedTime,
    this.membershipStatus,
    this.name,
    this.permissionGroupId,
  });

  factory PermissionGroup.fromJson(Map<String, dynamic> json) {
    return PermissionGroup(
      applicationPermissions: (json['applicationPermissions'] as List?)
          ?.nonNulls
          .map((e) => ApplicationPermission.fromString((e as String)))
          .toList(),
      createTime: json['createTime'] as int?,
      description: json['description'] as String?,
      lastModifiedTime: json['lastModifiedTime'] as int?,
      membershipStatus: (json['membershipStatus'] as String?)
          ?.let(PermissionGroupMembershipStatus.fromString),
      name: json['name'] as String?,
      permissionGroupId: json['permissionGroupId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final applicationPermissions = this.applicationPermissions;
    final createTime = this.createTime;
    final description = this.description;
    final lastModifiedTime = this.lastModifiedTime;
    final membershipStatus = this.membershipStatus;
    final name = this.name;
    final permissionGroupId = this.permissionGroupId;
    return {
      if (applicationPermissions != null)
        'applicationPermissions':
            applicationPermissions.map((e) => e.value).toList(),
      if (createTime != null) 'createTime': createTime,
      if (description != null) 'description': description,
      if (lastModifiedTime != null) 'lastModifiedTime': lastModifiedTime,
      if (membershipStatus != null) 'membershipStatus': membershipStatus.value,
      if (name != null) 'name': name,
      if (permissionGroupId != null) 'permissionGroupId': permissionGroupId,
    };
  }
}

/// Structure for the summary of a Dataview.
///
/// @nodoc
class DataViewSummary {
  /// Time range to use for the Dataview. The value is determined as epoch time in
  /// milliseconds. For example, the value for Monday, November 1, 2021 12:00:00
  /// PM UTC is specified as 1635768000000.
  final int? asOfTimestamp;

  /// The flag to indicate Dataview should be updated automatically.
  final bool? autoUpdate;

  /// The timestamp at which the Dataview was created in FinSpace. The value is
  /// determined as epoch time in milliseconds. For example, the value for Monday,
  /// November 1, 2021 12:00:00 PM UTC is specified as 1635768000000.
  final int? createTime;

  /// The ARN identifier of the Dataview.
  final String? dataViewArn;

  /// The unique identifier for the Dataview.
  final String? dataViewId;

  /// Th unique identifier for the Dataview Dataset.
  final String? datasetId;

  /// Information about the Dataview destination.
  final DataViewDestinationTypeParams? destinationTypeProperties;

  /// The structure with error messages.
  final DataViewErrorInfo? errorInfo;

  /// The last time that a Dataview was modified. The value is determined as epoch
  /// time in milliseconds. For example, the value for Monday, November 1, 2021
  /// 12:00:00 PM UTC is specified as 1635768000000.
  final int? lastModifiedTime;

  /// Ordered set of column names used to partition data.
  final List<String>? partitionColumns;

  /// Columns to be used for sorting the data.
  final List<String>? sortColumns;

  /// The status of a Dataview creation.
  ///
  /// <ul>
  /// <li>
  /// <code>RUNNING</code> – Dataview creation is running.
  /// </li>
  /// <li>
  /// <code>STARTING</code> – Dataview creation is starting.
  /// </li>
  /// <li>
  /// <code>FAILED</code> – Dataview creation has failed.
  /// </li>
  /// <li>
  /// <code>CANCELLED</code> – Dataview creation has been cancelled.
  /// </li>
  /// <li>
  /// <code>TIMEOUT</code> – Dataview creation has timed out.
  /// </li>
  /// <li>
  /// <code>SUCCESS</code> – Dataview creation has succeeded.
  /// </li>
  /// <li>
  /// <code>PENDING</code> – Dataview creation is pending.
  /// </li>
  /// <li>
  /// <code>FAILED_CLEANUP_FAILED</code> – Dataview creation failed and resource
  /// cleanup failed.
  /// </li>
  /// </ul>
  final DataViewStatus? status;

  DataViewSummary({
    this.asOfTimestamp,
    this.autoUpdate,
    this.createTime,
    this.dataViewArn,
    this.dataViewId,
    this.datasetId,
    this.destinationTypeProperties,
    this.errorInfo,
    this.lastModifiedTime,
    this.partitionColumns,
    this.sortColumns,
    this.status,
  });

  factory DataViewSummary.fromJson(Map<String, dynamic> json) {
    return DataViewSummary(
      asOfTimestamp: json['asOfTimestamp'] as int?,
      autoUpdate: json['autoUpdate'] as bool?,
      createTime: json['createTime'] as int?,
      dataViewArn: json['dataViewArn'] as String?,
      dataViewId: json['dataViewId'] as String?,
      datasetId: json['datasetId'] as String?,
      destinationTypeProperties: json['destinationTypeProperties'] != null
          ? DataViewDestinationTypeParams.fromJson(
              json['destinationTypeProperties'] as Map<String, dynamic>)
          : null,
      errorInfo: json['errorInfo'] != null
          ? DataViewErrorInfo.fromJson(
              json['errorInfo'] as Map<String, dynamic>)
          : null,
      lastModifiedTime: json['lastModifiedTime'] as int?,
      partitionColumns: (json['partitionColumns'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      sortColumns: (json['sortColumns'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      status: (json['status'] as String?)?.let(DataViewStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final asOfTimestamp = this.asOfTimestamp;
    final autoUpdate = this.autoUpdate;
    final createTime = this.createTime;
    final dataViewArn = this.dataViewArn;
    final dataViewId = this.dataViewId;
    final datasetId = this.datasetId;
    final destinationTypeProperties = this.destinationTypeProperties;
    final errorInfo = this.errorInfo;
    final lastModifiedTime = this.lastModifiedTime;
    final partitionColumns = this.partitionColumns;
    final sortColumns = this.sortColumns;
    final status = this.status;
    return {
      if (asOfTimestamp != null) 'asOfTimestamp': asOfTimestamp,
      if (autoUpdate != null) 'autoUpdate': autoUpdate,
      if (createTime != null) 'createTime': createTime,
      if (dataViewArn != null) 'dataViewArn': dataViewArn,
      if (dataViewId != null) 'dataViewId': dataViewId,
      if (datasetId != null) 'datasetId': datasetId,
      if (destinationTypeProperties != null)
        'destinationTypeProperties': destinationTypeProperties,
      if (errorInfo != null) 'errorInfo': errorInfo,
      if (lastModifiedTime != null) 'lastModifiedTime': lastModifiedTime,
      if (partitionColumns != null) 'partitionColumns': partitionColumns,
      if (sortColumns != null) 'sortColumns': sortColumns,
      if (status != null) 'status': status.value,
    };
  }
}

/// Status of a DataView
///
/// @nodoc
class DataViewStatus {
  static const running = DataViewStatus._('RUNNING');
  static const starting = DataViewStatus._('STARTING');
  static const failed = DataViewStatus._('FAILED');
  static const cancelled = DataViewStatus._('CANCELLED');
  static const timeout = DataViewStatus._('TIMEOUT');
  static const success = DataViewStatus._('SUCCESS');
  static const pending = DataViewStatus._('PENDING');
  static const failedCleanupFailed = DataViewStatus._('FAILED_CLEANUP_FAILED');

  final String value;

  const DataViewStatus._(this.value);

  static const values = [
    running,
    starting,
    failed,
    cancelled,
    timeout,
    success,
    pending,
    failedCleanupFailed
  ];

  static DataViewStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DataViewStatus._(value));

  @override
  bool operator ==(other) => other is DataViewStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The structure with error messages.
///
/// @nodoc
class DataViewErrorInfo {
  /// The category of the error.
  ///
  /// <ul>
  /// <li>
  /// <code>VALIDATION</code> – The inputs to this request are invalid.
  /// </li>
  /// <li>
  /// <code>SERVICE_QUOTA_EXCEEDED</code> – Service quotas have been exceeded.
  /// Please contact AWS support to increase quotas.
  /// </li>
  /// <li>
  /// <code>ACCESS_DENIED</code> – Missing required permission to perform this
  /// request.
  /// </li>
  /// <li>
  /// <code>RESOURCE_NOT_FOUND</code> – One or more inputs to this request were
  /// not found.
  /// </li>
  /// <li>
  /// <code>THROTTLING</code> – The system temporarily lacks sufficient resources
  /// to process the request.
  /// </li>
  /// <li>
  /// <code>INTERNAL_SERVICE_EXCEPTION</code> – An internal service error has
  /// occurred.
  /// </li>
  /// <li>
  /// <code>CANCELLED</code> – Cancelled.
  /// </li>
  /// <li>
  /// <code>USER_RECOVERABLE</code> – A user recoverable error has occurred.
  /// </li>
  /// </ul>
  final ErrorCategory? errorCategory;

  /// The text of the error message.
  final String? errorMessage;

  DataViewErrorInfo({
    this.errorCategory,
    this.errorMessage,
  });

  factory DataViewErrorInfo.fromJson(Map<String, dynamic> json) {
    return DataViewErrorInfo(
      errorCategory:
          (json['errorCategory'] as String?)?.let(ErrorCategory.fromString),
      errorMessage: json['errorMessage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final errorCategory = this.errorCategory;
    final errorMessage = this.errorMessage;
    return {
      if (errorCategory != null) 'errorCategory': errorCategory.value,
      if (errorMessage != null) 'errorMessage': errorMessage,
    };
  }
}

/// Structure for the Dataview destination type parameters.
///
/// @nodoc
class DataViewDestinationTypeParams {
  /// Destination type for a Dataview.
  ///
  /// <ul>
  /// <li>
  /// <code>GLUE_TABLE</code> – Glue table destination type.
  /// </li>
  /// <li>
  /// <code>S3</code> – S3 destination type.
  /// </li>
  /// </ul>
  final String destinationType;

  /// Dataview export file format.
  ///
  /// <ul>
  /// <li>
  /// <code>PARQUET</code> – Parquet export file format.
  /// </li>
  /// <li>
  /// <code>DELIMITED_TEXT</code> – Delimited text export file format.
  /// </li>
  /// </ul>
  final ExportFileFormat? s3DestinationExportFileFormat;

  /// Format Options for S3 Destination type.
  ///
  /// Here is an example of how you could specify the
  /// <code>s3DestinationExportFileFormatOptions</code>
  ///
  /// <code> { "header": "true", "delimiter": ",", "compression": "gzip" }</code>
  final Map<String, String>? s3DestinationExportFileFormatOptions;

  DataViewDestinationTypeParams({
    required this.destinationType,
    this.s3DestinationExportFileFormat,
    this.s3DestinationExportFileFormatOptions,
  });

  factory DataViewDestinationTypeParams.fromJson(Map<String, dynamic> json) {
    return DataViewDestinationTypeParams(
      destinationType: (json['destinationType'] as String?) ?? '',
      s3DestinationExportFileFormat:
          (json['s3DestinationExportFileFormat'] as String?)
              ?.let(ExportFileFormat.fromString),
      s3DestinationExportFileFormatOptions:
          (json['s3DestinationExportFileFormatOptions']
                  as Map<String, dynamic>?)
              ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final destinationType = this.destinationType;
    final s3DestinationExportFileFormat = this.s3DestinationExportFileFormat;
    final s3DestinationExportFileFormatOptions =
        this.s3DestinationExportFileFormatOptions;
    return {
      'destinationType': destinationType,
      if (s3DestinationExportFileFormat != null)
        's3DestinationExportFileFormat': s3DestinationExportFileFormat.value,
      if (s3DestinationExportFileFormatOptions != null)
        's3DestinationExportFileFormatOptions':
            s3DestinationExportFileFormatOptions,
    };
  }
}

/// Data View Export File Format
///
/// @nodoc
class ExportFileFormat {
  static const parquet = ExportFileFormat._('PARQUET');
  static const delimitedText = ExportFileFormat._('DELIMITED_TEXT');

  final String value;

  const ExportFileFormat._(this.value);

  static const values = [parquet, delimitedText];

  static ExportFileFormat fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ExportFileFormat._(value));

  @override
  bool operator ==(other) => other is ExportFileFormat && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Changeset Error Category
///
/// @nodoc
class ErrorCategory {
  static const validation = ErrorCategory._('VALIDATION');
  static const serviceQuotaExceeded = ErrorCategory._('SERVICE_QUOTA_EXCEEDED');
  static const accessDenied = ErrorCategory._('ACCESS_DENIED');
  static const resourceNotFound = ErrorCategory._('RESOURCE_NOT_FOUND');
  static const throttling = ErrorCategory._('THROTTLING');
  static const internalServiceException =
      ErrorCategory._('INTERNAL_SERVICE_EXCEPTION');
  static const cancelled = ErrorCategory._('CANCELLED');
  static const userRecoverable = ErrorCategory._('USER_RECOVERABLE');

  final String value;

  const ErrorCategory._(this.value);

  static const values = [
    validation,
    serviceQuotaExceeded,
    accessDenied,
    resourceNotFound,
    throttling,
    internalServiceException,
    cancelled,
    userRecoverable
  ];

  static ErrorCategory fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ErrorCategory._(value));

  @override
  bool operator ==(other) => other is ErrorCategory && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The structure for a Dataset.
///
/// @nodoc
class Dataset {
  /// The unique resource identifier for a Dataset.
  final String? alias;

  /// The timestamp at which the Dataset was created in FinSpace. The value is
  /// determined as epoch time in milliseconds. For example, the value for Monday,
  /// November 1, 2021 12:00:00 PM UTC is specified as 1635768000000.
  final int? createTime;

  /// The ARN identifier of the Dataset.
  final String? datasetArn;

  /// Description for a Dataset.
  final String? datasetDescription;

  /// An identifier for a Dataset.
  final String? datasetId;

  /// Display title for a Dataset.
  final String? datasetTitle;

  /// The format in which Dataset data is structured.
  ///
  /// <ul>
  /// <li>
  /// <code>TABULAR</code> – Data is structured in a tabular format.
  /// </li>
  /// <li>
  /// <code>NON_TABULAR</code> – Data is structured in a non-tabular format.
  /// </li>
  /// </ul>
  final DatasetKind? kind;

  /// The last time that the Dataset was modified. The value is determined as
  /// epoch time in milliseconds. For example, the value for Monday, November 1,
  /// 2021 12:00:00 PM UTC is specified as 1635768000000.
  final int? lastModifiedTime;

  /// Contact information for a Dataset owner.
  final DatasetOwnerInfo? ownerInfo;

  /// Definition for a schema on a tabular Dataset.
  final SchemaUnion? schemaDefinition;

  Dataset({
    this.alias,
    this.createTime,
    this.datasetArn,
    this.datasetDescription,
    this.datasetId,
    this.datasetTitle,
    this.kind,
    this.lastModifiedTime,
    this.ownerInfo,
    this.schemaDefinition,
  });

  factory Dataset.fromJson(Map<String, dynamic> json) {
    return Dataset(
      alias: json['alias'] as String?,
      createTime: json['createTime'] as int?,
      datasetArn: json['datasetArn'] as String?,
      datasetDescription: json['datasetDescription'] as String?,
      datasetId: json['datasetId'] as String?,
      datasetTitle: json['datasetTitle'] as String?,
      kind: (json['kind'] as String?)?.let(DatasetKind.fromString),
      lastModifiedTime: json['lastModifiedTime'] as int?,
      ownerInfo: json['ownerInfo'] != null
          ? DatasetOwnerInfo.fromJson(json['ownerInfo'] as Map<String, dynamic>)
          : null,
      schemaDefinition: json['schemaDefinition'] != null
          ? SchemaUnion.fromJson(
              json['schemaDefinition'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final alias = this.alias;
    final createTime = this.createTime;
    final datasetArn = this.datasetArn;
    final datasetDescription = this.datasetDescription;
    final datasetId = this.datasetId;
    final datasetTitle = this.datasetTitle;
    final kind = this.kind;
    final lastModifiedTime = this.lastModifiedTime;
    final ownerInfo = this.ownerInfo;
    final schemaDefinition = this.schemaDefinition;
    return {
      if (alias != null) 'alias': alias,
      if (createTime != null) 'createTime': createTime,
      if (datasetArn != null) 'datasetArn': datasetArn,
      if (datasetDescription != null) 'datasetDescription': datasetDescription,
      if (datasetId != null) 'datasetId': datasetId,
      if (datasetTitle != null) 'datasetTitle': datasetTitle,
      if (kind != null) 'kind': kind.value,
      if (lastModifiedTime != null) 'lastModifiedTime': lastModifiedTime,
      if (ownerInfo != null) 'ownerInfo': ownerInfo,
      if (schemaDefinition != null) 'schemaDefinition': schemaDefinition,
    };
  }
}

/// A structure for Dataset owner info.
///
/// @nodoc
class DatasetOwnerInfo {
  /// Email address for the Dataset owner.
  final String? email;

  /// The name of the Dataset owner.
  final String? name;

  /// Phone number for the Dataset owner.
  final String? phoneNumber;

  DatasetOwnerInfo({
    this.email,
    this.name,
    this.phoneNumber,
  });

  factory DatasetOwnerInfo.fromJson(Map<String, dynamic> json) {
    return DatasetOwnerInfo(
      email: json['email'] as String?,
      name: json['name'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final email = this.email;
    final name = this.name;
    final phoneNumber = this.phoneNumber;
    return {
      if (email != null) 'email': email,
      if (name != null) 'name': name,
      if (phoneNumber != null) 'phoneNumber': phoneNumber,
    };
  }
}

/// A Changeset is unit of data in a Dataset.
///
/// @nodoc
class ChangesetSummary {
  /// Beginning time from which the Changeset is active. The value is determined
  /// as epoch time in milliseconds. For example, the value for Monday, November
  /// 1, 2021 12:00:00 PM UTC is specified as 1635768000000.
  final int? activeFromTimestamp;

  /// Time until which the Changeset is active. The value is determined as epoch
  /// time in milliseconds. For example, the value for Monday, November 1, 2021
  /// 12:00:00 PM UTC is specified as 1635768000000.
  final int? activeUntilTimestamp;

  /// Type that indicates how a Changeset is applied to a Dataset.
  ///
  /// <ul>
  /// <li>
  /// <code>REPLACE</code> – Changeset is considered as a replacement to all prior
  /// loaded Changesets.
  /// </li>
  /// <li>
  /// <code>APPEND</code> – Changeset is considered as an addition to the end of
  /// all prior loaded Changesets.
  /// </li>
  /// <li>
  /// <code>MODIFY</code> – Changeset is considered as a replacement to a specific
  /// prior ingested Changeset.
  /// </li>
  /// </ul>
  final ChangeType? changeType;

  /// The ARN identifier of the Changeset.
  final String? changesetArn;

  /// The unique identifier for a Changeset.
  final String? changesetId;

  /// The timestamp at which the Changeset was created in FinSpace. The value is
  /// determined as epoch time in milliseconds. For example, the value for Monday,
  /// November 1, 2021 12:00:00 PM UTC is specified as 1635768000000.
  final int? createTime;

  /// The unique identifier for the FinSpace Dataset in which the Changeset is
  /// created.
  final String? datasetId;

  /// The structure with error messages.
  final ChangesetErrorInfo? errorInfo;

  /// Options that define the structure of the source file(s).
  final Map<String, String>? formatParams;

  /// Options that define the location of the data being ingested.
  final Map<String, String>? sourceParams;

  /// Status of the Changeset ingestion.
  ///
  /// <ul>
  /// <li>
  /// <code>PENDING</code> – Changeset is pending creation.
  /// </li>
  /// <li>
  /// <code>FAILED</code> – Changeset creation has failed.
  /// </li>
  /// <li>
  /// <code>SUCCESS</code> – Changeset creation has succeeded.
  /// </li>
  /// <li>
  /// <code>RUNNING</code> – Changeset creation is running.
  /// </li>
  /// <li>
  /// <code>STOP_REQUESTED</code> – User requested Changeset creation to stop.
  /// </li>
  /// </ul>
  final IngestionStatus? status;

  /// The unique identifier of the updated Changeset.
  final String? updatedByChangesetId;

  /// The unique identifier of the Changeset that is updated.
  final String? updatesChangesetId;

  ChangesetSummary({
    this.activeFromTimestamp,
    this.activeUntilTimestamp,
    this.changeType,
    this.changesetArn,
    this.changesetId,
    this.createTime,
    this.datasetId,
    this.errorInfo,
    this.formatParams,
    this.sourceParams,
    this.status,
    this.updatedByChangesetId,
    this.updatesChangesetId,
  });

  factory ChangesetSummary.fromJson(Map<String, dynamic> json) {
    return ChangesetSummary(
      activeFromTimestamp: json['activeFromTimestamp'] as int?,
      activeUntilTimestamp: json['activeUntilTimestamp'] as int?,
      changeType: (json['changeType'] as String?)?.let(ChangeType.fromString),
      changesetArn: json['changesetArn'] as String?,
      changesetId: json['changesetId'] as String?,
      createTime: json['createTime'] as int?,
      datasetId: json['datasetId'] as String?,
      errorInfo: json['errorInfo'] != null
          ? ChangesetErrorInfo.fromJson(
              json['errorInfo'] as Map<String, dynamic>)
          : null,
      formatParams: (json['formatParams'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      sourceParams: (json['sourceParams'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      status: (json['status'] as String?)?.let(IngestionStatus.fromString),
      updatedByChangesetId: json['updatedByChangesetId'] as String?,
      updatesChangesetId: json['updatesChangesetId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final activeFromTimestamp = this.activeFromTimestamp;
    final activeUntilTimestamp = this.activeUntilTimestamp;
    final changeType = this.changeType;
    final changesetArn = this.changesetArn;
    final changesetId = this.changesetId;
    final createTime = this.createTime;
    final datasetId = this.datasetId;
    final errorInfo = this.errorInfo;
    final formatParams = this.formatParams;
    final sourceParams = this.sourceParams;
    final status = this.status;
    final updatedByChangesetId = this.updatedByChangesetId;
    final updatesChangesetId = this.updatesChangesetId;
    return {
      if (activeFromTimestamp != null)
        'activeFromTimestamp': activeFromTimestamp,
      if (activeUntilTimestamp != null)
        'activeUntilTimestamp': activeUntilTimestamp,
      if (changeType != null) 'changeType': changeType.value,
      if (changesetArn != null) 'changesetArn': changesetArn,
      if (changesetId != null) 'changesetId': changesetId,
      if (createTime != null) 'createTime': createTime,
      if (datasetId != null) 'datasetId': datasetId,
      if (errorInfo != null) 'errorInfo': errorInfo,
      if (formatParams != null) 'formatParams': formatParams,
      if (sourceParams != null) 'sourceParams': sourceParams,
      if (status != null) 'status': status.value,
      if (updatedByChangesetId != null)
        'updatedByChangesetId': updatedByChangesetId,
      if (updatesChangesetId != null) 'updatesChangesetId': updatesChangesetId,
    };
  }
}

/// Indicates how the given change will be applied to the dataset.
///
/// @nodoc
class ChangeType {
  static const replace = ChangeType._('REPLACE');
  static const append = ChangeType._('APPEND');
  static const modify = ChangeType._('MODIFY');

  final String value;

  const ChangeType._(this.value);

  static const values = [replace, append, modify];

  static ChangeType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ChangeType._(value));

  @override
  bool operator ==(other) => other is ChangeType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Status of the ingestion process returned from scheduler service.
///
/// @nodoc
class IngestionStatus {
  static const pending = IngestionStatus._('PENDING');
  static const failed = IngestionStatus._('FAILED');
  static const success = IngestionStatus._('SUCCESS');
  static const running = IngestionStatus._('RUNNING');
  static const stopRequested = IngestionStatus._('STOP_REQUESTED');

  final String value;

  const IngestionStatus._(this.value);

  static const values = [pending, failed, success, running, stopRequested];

  static IngestionStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => IngestionStatus._(value));

  @override
  bool operator ==(other) => other is IngestionStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The structure with error messages.
///
/// @nodoc
class ChangesetErrorInfo {
  /// The category of the error.
  ///
  /// <ul>
  /// <li>
  /// <code>VALIDATION</code> – The inputs to this request are invalid.
  /// </li>
  /// <li>
  /// <code>SERVICE_QUOTA_EXCEEDED</code> – Service quotas have been exceeded.
  /// Please contact AWS support to increase quotas.
  /// </li>
  /// <li>
  /// <code>ACCESS_DENIED</code> – Missing required permission to perform this
  /// request.
  /// </li>
  /// <li>
  /// <code>RESOURCE_NOT_FOUND</code> – One or more inputs to this request were
  /// not found.
  /// </li>
  /// <li>
  /// <code>THROTTLING</code> – The system temporarily lacks sufficient resources
  /// to process the request.
  /// </li>
  /// <li>
  /// <code>INTERNAL_SERVICE_EXCEPTION</code> – An internal service error has
  /// occurred.
  /// </li>
  /// <li>
  /// <code>CANCELLED</code> – Cancelled.
  /// </li>
  /// <li>
  /// <code>USER_RECOVERABLE</code> – A user recoverable error has occurred.
  /// </li>
  /// </ul>
  final ErrorCategory? errorCategory;

  /// The text of the error message.
  final String? errorMessage;

  ChangesetErrorInfo({
    this.errorCategory,
    this.errorMessage,
  });

  factory ChangesetErrorInfo.fromJson(Map<String, dynamic> json) {
    return ChangesetErrorInfo(
      errorCategory:
          (json['errorCategory'] as String?)?.let(ErrorCategory.fromString),
      errorMessage: json['errorMessage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final errorCategory = this.errorCategory;
    final errorMessage = this.errorMessage;
    return {
      if (errorCategory != null) 'errorCategory': errorCategory.value,
      if (errorMessage != null) 'errorMessage': errorMessage,
    };
  }
}

/// @nodoc
class LocationType {
  static const ingestion = LocationType._('INGESTION');
  static const sagemaker = LocationType._('SAGEMAKER');

  final String value;

  const LocationType._(this.value);

  static const values = [ingestion, sagemaker];

  static LocationType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => LocationType._(value));

  @override
  bool operator ==(other) => other is LocationType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Short term API credentials.
///
/// @nodoc
class Credentials {
  /// The access key identifier.
  final String? accessKeyId;

  /// The access key.
  final String? secretAccessKey;

  /// The session token.
  final String? sessionToken;

  Credentials({
    this.accessKeyId,
    this.secretAccessKey,
    this.sessionToken,
  });

  factory Credentials.fromJson(Map<String, dynamic> json) {
    return Credentials(
      accessKeyId: json['accessKeyId'] as String?,
      secretAccessKey: json['secretAccessKey'] as String?,
      sessionToken: json['sessionToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accessKeyId = this.accessKeyId;
    final secretAccessKey = this.secretAccessKey;
    final sessionToken = this.sessionToken;
    return {
      if (accessKeyId != null) 'accessKeyId': accessKeyId,
      if (secretAccessKey != null) 'secretAccessKey': secretAccessKey,
      if (sessionToken != null) 'sessionToken': sessionToken,
    };
  }
}

/// The credentials required to access the external Dataview from the S3
/// location.
///
/// @nodoc
class AwsCredentials {
  /// The unique identifier for the security credentials.
  final String? accessKeyId;

  /// The Epoch time when the current credentials expire.
  final int? expiration;

  /// The secret access key that can be used to sign requests.
  final String? secretAccessKey;

  /// The token that users must pass to use the credentials.
  final String? sessionToken;

  AwsCredentials({
    this.accessKeyId,
    this.expiration,
    this.secretAccessKey,
    this.sessionToken,
  });

  factory AwsCredentials.fromJson(Map<String, dynamic> json) {
    return AwsCredentials(
      accessKeyId: json['accessKeyId'] as String?,
      expiration: json['expiration'] as int?,
      secretAccessKey: json['secretAccessKey'] as String?,
      sessionToken: json['sessionToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accessKeyId = this.accessKeyId;
    final expiration = this.expiration;
    final secretAccessKey = this.secretAccessKey;
    final sessionToken = this.sessionToken;
    return {
      if (accessKeyId != null) 'accessKeyId': accessKeyId,
      if (expiration != null) 'expiration': expiration,
      if (secretAccessKey != null) 'secretAccessKey': secretAccessKey,
      if (sessionToken != null) 'sessionToken': sessionToken,
    };
  }
}

/// The location of an external Dataview in an S3 bucket.
///
/// @nodoc
class S3Location {
  /// The name of the S3 bucket.
  final String bucket;

  /// The path of the folder, within the S3 bucket that contains the Dataset.
  final String key;

  S3Location({
    required this.bucket,
    required this.key,
  });

  factory S3Location.fromJson(Map<String, dynamic> json) {
    return S3Location(
      bucket: (json['bucket'] as String?) ?? '',
      key: (json['key'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final bucket = this.bucket;
    final key = this.key;
    return {
      'bucket': bucket,
      'key': key,
    };
  }
}

/// Status of the dataset process returned from scheduler service.
///
/// @nodoc
class DatasetStatus {
  static const pending = DatasetStatus._('PENDING');
  static const failed = DatasetStatus._('FAILED');
  static const success = DatasetStatus._('SUCCESS');
  static const running = DatasetStatus._('RUNNING');

  final String value;

  const DatasetStatus._(this.value);

  static const values = [pending, failed, success, running];

  static DatasetStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DatasetStatus._(value));

  @override
  bool operator ==(other) => other is DatasetStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Permission group parameters for Dataset permissions.
///
/// Here is an example of how you could specify the
/// <code>PermissionGroupParams</code>:
///
/// <code> { "permissionGroupId": "0r6fCRtSTUk4XPfXQe3M0g",
/// "datasetPermissions": \[ {"permission": "ViewDatasetDetails"},
/// {"permission": "AddDatasetData"}, {"permission": "EditDatasetMetadata"},
/// {"permission": "DeleteDataset"} \] } </code>
///
/// @nodoc
class PermissionGroupParams {
  /// List of resource permissions.
  final List<ResourcePermission>? datasetPermissions;

  /// The unique identifier for the <code>PermissionGroup</code>.
  final String? permissionGroupId;

  PermissionGroupParams({
    this.datasetPermissions,
    this.permissionGroupId,
  });

  Map<String, dynamic> toJson() {
    final datasetPermissions = this.datasetPermissions;
    final permissionGroupId = this.permissionGroupId;
    return {
      if (datasetPermissions != null) 'datasetPermissions': datasetPermissions,
      if (permissionGroupId != null) 'permissionGroupId': permissionGroupId,
    };
  }
}

/// Resource permission for a dataset. When you create a dataset, all the other
/// members of the same user group inherit access to the dataset. You can only
/// create a dataset if your user group has application permission for Create
/// Datasets.
///
/// The following is a list of valid dataset permissions that you can apply:
///
/// <ul>
/// <li>
/// <code>ViewDatasetDetails</code>
/// </li>
/// <li>
/// <code>ReadDatasetDetails</code>
/// </li>
/// <li>
/// <code>AddDatasetData</code>
/// </li>
/// <li>
/// <code>CreateDataView</code>
/// </li>
/// <li>
/// <code>EditDatasetMetadata</code>
/// </li>
/// <li>
/// <code>DeleteDataset</code>
/// </li>
/// </ul>
/// For more information on the dataset permissions, see <a
/// href="https://docs.aws.amazon.com/finspace/latest/userguide/managing-user-permissions.html#supported-dataset-permissions">Supported
/// Dataset Permissions</a> in the FinSpace User Guide.
///
/// @nodoc
class ResourcePermission {
  /// Permission for a resource.
  final String? permission;

  ResourcePermission({
    this.permission,
  });

  Map<String, dynamic> toJson() {
    final permission = this.permission;
    return {
      if (permission != null) 'permission': permission,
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
class LimitExceededException extends _s.GenericAwsException {
  LimitExceededException({String? type, String? message})
      : super(type: type, code: 'LimitExceededException', message: message);
}

/// @nodoc
class ResourceNotFoundException extends _s.GenericAwsException {
  ResourceNotFoundException({String? type, String? message})
      : super(type: type, code: 'ResourceNotFoundException', message: message);
}

/// @nodoc
class ThrottlingException extends _s.GenericAwsException {
  ThrottlingException({String? type, String? message})
      : super(type: type, code: 'ThrottlingException', message: message);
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
  'LimitExceededException': (type, message) =>
      LimitExceededException(type: type, message: message),
  'ResourceNotFoundException': (type, message) =>
      ResourceNotFoundException(type: type, message: message),
  'ThrottlingException': (type, message) =>
      ThrottlingException(type: type, message: message),
  'ValidationException': (type, message) =>
      ValidationException(type: type, message: message),
};
