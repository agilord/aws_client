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

import 'v2015_04_08.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// Amazon WorkSpaces enables you to provision virtual, cloud-based Microsoft
/// Windows or Amazon Linux desktops for your users, known as <i>WorkSpaces</i>.
/// WorkSpaces eliminates the need to procure and deploy hardware or install
/// complex software. You can quickly add or remove users as your needs change.
/// Users can access their virtual desktops from multiple devices or web
/// browsers.
class WorkSpaces {
  final _s.JsonProtocol _protocol;
  factory WorkSpaces({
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
      endpointPrefix: 'workspaces',
    );
    return WorkSpaces._(
      protocol: _s.JsonProtocol(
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
  WorkSpaces._({
    required _s.JsonProtocol protocol,
  }) : _protocol = protocol;

  /// Closes the internal HTTP client if none was provided at creation.
  /// If a client was passed as a constructor argument, this becomes a noop.
  ///
  /// It's important to close all clients when it's done being used; failing to
  /// do so can cause the Dart process to hang.
  void close() {
    _protocol.close();
  }

  /// Accepts the account link invitation.
  /// <important>
  /// There's currently no unlinking capability after you accept the account
  /// linking invitation.
  /// </important>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [linkId] :
  /// The identifier of the account link.
  ///
  /// Parameter [clientToken] :
  /// A string of up to 64 ASCII characters that Amazon WorkSpaces uses to
  /// ensure idempotent creation.
  Future<AcceptAccountLinkInvitationResult> acceptAccountLinkInvitation({
    required String linkId,
    String? clientToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.AcceptAccountLinkInvitation'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'LinkId': linkId,
        if (clientToken != null) 'ClientToken': clientToken,
      },
    );

    return AcceptAccountLinkInvitationResult.fromJson(jsonResponse.body);
  }

  /// Associates the specified connection alias with the specified directory to
  /// enable cross-Region redirection. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html">
  /// Cross-Region Redirection for Amazon WorkSpaces</a>.
  /// <note>
  /// Before performing this operation, call <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/api/API_DescribeConnectionAliases.html">
  /// DescribeConnectionAliases</a> to make sure that the current state of the
  /// connection alias is <code>CREATED</code>.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [InvalidResourceStateException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceAssociatedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [aliasId] :
  /// The identifier of the connection alias.
  ///
  /// Parameter [resourceId] :
  /// The identifier of the directory to associate the connection alias with.
  Future<AssociateConnectionAliasResult> associateConnectionAlias({
    required String aliasId,
    required String resourceId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.AssociateConnectionAlias'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AliasId': aliasId,
        'ResourceId': resourceId,
      },
    );

    return AssociateConnectionAliasResult.fromJson(jsonResponse.body);
  }

  /// Associates the specified IP access control group with the specified
  /// directory.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [InvalidResourceStateException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceLimitExceededException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [directoryId] :
  /// The identifier of the directory.
  ///
  /// Parameter [groupIds] :
  /// The identifiers of one or more IP access control groups.
  Future<void> associateIpGroups({
    required String directoryId,
    required List<String> groupIds,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.AssociateIpGroups'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'DirectoryId': directoryId,
        'GroupIds': groupIds,
      },
    );
  }

  /// Associates the specified application to the specified WorkSpace.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ApplicationNotSupportedException].
  /// May throw [ComputeNotCompatibleException].
  /// May throw [IncompatibleApplicationsException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperatingSystemNotCompatibleException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceInUseException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The identifier of the application.
  ///
  /// Parameter [workspaceId] :
  /// The identifier of the WorkSpace.
  Future<AssociateWorkspaceApplicationResult> associateWorkspaceApplication({
    required String applicationId,
    required String workspaceId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.AssociateWorkspaceApplication'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ApplicationId': applicationId,
        'WorkspaceId': workspaceId,
      },
    );

    return AssociateWorkspaceApplicationResult.fromJson(jsonResponse.body);
  }

  /// Adds one or more rules to the specified IP access control group.
  ///
  /// This action gives users permission to access their WorkSpaces from the
  /// CIDR address ranges specified in the rules.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [InvalidResourceStateException].
  /// May throw [ResourceLimitExceededException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [groupId] :
  /// The identifier of the group.
  ///
  /// Parameter [userRules] :
  /// The rules to add to the group.
  Future<void> authorizeIpRules({
    required String groupId,
    required List<IpRuleItem> userRules,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.AuthorizeIpRules'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'GroupId': groupId,
        'UserRules': userRules,
      },
    );
  }

  /// Copies the specified image from the specified Region to the current
  /// Region. For more information about copying images, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/copy-custom-image.html">
  /// Copy a Custom WorkSpaces Image</a>.
  ///
  /// In the China (Ningxia) Region, you can copy images only within the same
  /// Region.
  ///
  /// In Amazon Web Services GovCloud (US), to copy images to and from other
  /// Regions, contact Amazon Web Services Support.
  /// <important>
  /// Before copying a shared image, be sure to verify that it has been shared
  /// from the correct Amazon Web Services account. To determine if an image has
  /// been shared and to see the ID of the Amazon Web Services account that owns
  /// an image, use the <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/api/API_DescribeWorkspaceImages.html">DescribeWorkSpaceImages</a>
  /// and <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/api/API_DescribeWorkspaceImagePermissions.html">DescribeWorkspaceImagePermissions</a>
  /// API operations.
  /// </important>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceLimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ResourceUnavailableException].
  ///
  /// Parameter [name] :
  /// The name of the image.
  ///
  /// Parameter [sourceImageId] :
  /// The identifier of the source image.
  ///
  /// Parameter [sourceRegion] :
  /// The identifier of the source Region.
  ///
  /// Parameter [description] :
  /// A description of the image.
  ///
  /// Parameter [tags] :
  /// The tags for the image.
  Future<CopyWorkspaceImageResult> copyWorkspaceImage({
    required String name,
    required String sourceImageId,
    required String sourceRegion,
    String? description,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.CopyWorkspaceImage'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
        'SourceImageId': sourceImageId,
        'SourceRegion': sourceRegion,
        if (description != null) 'Description': description,
        if (tags != null) 'Tags': tags,
      },
    );

    return CopyWorkspaceImageResult.fromJson(jsonResponse.body);
  }

  /// Creates the account link invitation.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ValidationException].
  ///
  /// Parameter [targetAccountId] :
  /// The identifier of the target account.
  ///
  /// Parameter [clientToken] :
  /// A string of up to 64 ASCII characters that Amazon WorkSpaces uses to
  /// ensure idempotent creation.
  Future<CreateAccountLinkInvitationResult> createAccountLinkInvitation({
    required String targetAccountId,
    String? clientToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.CreateAccountLinkInvitation'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'TargetAccountId': targetAccountId,
        if (clientToken != null) 'ClientToken': clientToken,
      },
    );

    return CreateAccountLinkInvitationResult.fromJson(jsonResponse.body);
  }

  /// Creates a client-add-in for Connect Customer within a directory. You can
  /// create only one Connect Customer client add-in within a directory.
  ///
  /// This client add-in allows WorkSpaces users to seamlessly connect to
  /// Connect Customer.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceCreationFailedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the client add-in.
  ///
  /// Parameter [resourceId] :
  /// The directory identifier for which to configure the client add-in.
  ///
  /// Parameter [url] :
  /// The endpoint URL of the Connect Customer client add-in.
  Future<CreateConnectClientAddInResult> createConnectClientAddIn({
    required String name,
    required String resourceId,
    required String url,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.CreateConnectClientAddIn'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
        'ResourceId': resourceId,
        'URL': url,
      },
    );

    return CreateConnectClientAddInResult.fromJson(jsonResponse.body);
  }

  /// Creates the specified connection alias for use with cross-Region
  /// redirection. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html">
  /// Cross-Region Redirection for Amazon WorkSpaces</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [InvalidResourceStateException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceLimitExceededException].
  ///
  /// Parameter [connectionString] :
  /// A connection string in the form of a fully qualified domain name (FQDN),
  /// such as <code>www.example.com</code>.
  /// <important>
  /// After you create a connection string, it is always associated to your
  /// Amazon Web Services account. You cannot recreate the same connection
  /// string with a different account, even if you delete all instances of it
  /// from the original account. The connection string is globally reserved for
  /// your account.
  /// </important>
  ///
  /// Parameter [tags] :
  /// The tags to associate with the connection alias.
  Future<CreateConnectionAliasResult> createConnectionAlias({
    required String connectionString,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.CreateConnectionAlias'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ConnectionString': connectionString,
        if (tags != null) 'Tags': tags,
      },
    );

    return CreateConnectionAliasResult.fromJson(jsonResponse.body);
  }

  /// Creates an IP access control group.
  ///
  /// An IP access control group provides you with the ability to control the IP
  /// addresses from which users are allowed to access their WorkSpaces. To
  /// specify the CIDR address ranges, add rules to your IP access control group
  /// and then associate the group with your directory. You can add rules when
  /// you create the group or at any time using <a>AuthorizeIpRules</a>.
  ///
  /// There is a default IP access control group associated with your directory.
  /// If you don't associate an IP access control group with your directory, the
  /// default group is used. The default group includes a default rule that
  /// allows users to access their WorkSpaces from anywhere. You cannot modify
  /// the default IP access control group for your directory.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceCreationFailedException].
  /// May throw [ResourceLimitExceededException].
  ///
  /// Parameter [groupName] :
  /// The name of the group.
  ///
  /// Parameter [groupDesc] :
  /// The description of the group.
  ///
  /// Parameter [tags] :
  /// The tags. Each WorkSpaces resource can have a maximum of 50 tags.
  ///
  /// Parameter [userRules] :
  /// The rules to add to the group.
  Future<CreateIpGroupResult> createIpGroup({
    required String groupName,
    String? groupDesc,
    List<Tag>? tags,
    List<IpRuleItem>? userRules,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.CreateIpGroup'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'GroupName': groupName,
        if (groupDesc != null) 'GroupDesc': groupDesc,
        if (tags != null) 'Tags': tags,
        if (userRules != null) 'UserRules': userRules,
      },
    );

    return CreateIpGroupResult.fromJson(jsonResponse.body);
  }

  /// Creates a standby WorkSpace in a secondary Region.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceLimitExceededException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [primaryRegion] :
  /// The Region of the primary WorkSpace.
  ///
  /// Parameter [standbyWorkspaces] :
  /// Information about the standby WorkSpace to be created.
  Future<CreateStandbyWorkspacesResult> createStandbyWorkspaces({
    required String primaryRegion,
    required List<StandbyWorkspace> standbyWorkspaces,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.CreateStandbyWorkspaces'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'PrimaryRegion': primaryRegion,
        'StandbyWorkspaces': standbyWorkspaces,
      },
    );

    return CreateStandbyWorkspacesResult.fromJson(jsonResponse.body);
  }

  /// Creates the specified tags for the specified WorkSpaces resource.
  ///
  /// May throw [InvalidParameterValuesException].
  /// May throw [ResourceLimitExceededException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceId] :
  /// The identifier of the WorkSpaces resource. The supported resource types
  /// are WorkSpaces, registered directories, images, custom bundles, IP access
  /// control groups, and connection aliases.
  ///
  /// Parameter [tags] :
  /// The tags. Each WorkSpaces resource can have a maximum of 50 tags.
  Future<void> createTags({
    required String resourceId,
    required List<Tag> tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.CreateTags'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceId': resourceId,
        'Tags': tags,
      },
    );
  }

  /// Creates a new updated WorkSpace image based on the specified source image.
  /// The new updated WorkSpace image has the latest drivers and other updates
  /// required by the Amazon WorkSpaces components.
  ///
  /// To determine which WorkSpace images need to be updated with the latest
  /// Amazon WorkSpaces requirements, use <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/api/API_DescribeWorkspaceImages.html">
  /// DescribeWorkspaceImages</a>.
  /// <note>
  /// <ul>
  /// <li>
  /// Only Windows 10, Windows Server 2016, and Windows Server 2019 WorkSpace
  /// images can be programmatically updated at this time.
  /// </li>
  /// <li>
  /// Microsoft Windows updates and other application updates are not included
  /// in the update process.
  /// </li>
  /// <li>
  /// The source WorkSpace image is not deleted. You can delete the source image
  /// after you've verified your new updated image and created a new bundle.
  /// </li>
  /// </ul> </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [InvalidResourceStateException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceLimitExceededException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [description] :
  /// A description of whether updates for the WorkSpace image are available.
  ///
  /// Parameter [name] :
  /// The name of the new updated WorkSpace image.
  ///
  /// Parameter [sourceImageId] :
  /// The identifier of the source WorkSpace image.
  ///
  /// Parameter [tags] :
  /// The tags that you want to add to the new updated WorkSpace image.
  /// <note>
  /// To add tags at the same time when you're creating the updated image, you
  /// must create an IAM policy that grants your IAM user permissions to use
  /// <code>workspaces:CreateTags</code>.
  /// </note>
  Future<CreateUpdatedWorkspaceImageResult> createUpdatedWorkspaceImage({
    required String description,
    required String name,
    required String sourceImageId,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.CreateUpdatedWorkspaceImage'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Description': description,
        'Name': name,
        'SourceImageId': sourceImageId,
        if (tags != null) 'Tags': tags,
      },
    );

    return CreateUpdatedWorkspaceImageResult.fromJson(jsonResponse.body);
  }

  /// Creates the specified WorkSpace bundle. For more information about
  /// creating WorkSpace bundles, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/create-custom-bundle.html">
  /// Create a Custom WorkSpaces Image and Bundle</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceLimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ResourceUnavailableException].
  ///
  /// Parameter [bundleDescription] :
  /// The description of the bundle.
  ///
  /// Parameter [bundleName] :
  /// The name of the bundle.
  ///
  /// Parameter [imageId] :
  /// The identifier of the image that is used to create the bundle.
  ///
  /// Parameter [tags] :
  /// The tags associated with the bundle.
  /// <note>
  /// To add tags at the same time when you're creating the bundle, you must
  /// create an IAM policy that grants your IAM user permissions to use
  /// <code>workspaces:CreateTags</code>.
  /// </note>
  Future<CreateWorkspaceBundleResult> createWorkspaceBundle({
    required String bundleDescription,
    required String bundleName,
    required ComputeType computeType,
    required String imageId,
    required UserStorage userStorage,
    RootStorage? rootStorage,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.CreateWorkspaceBundle'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'BundleDescription': bundleDescription,
        'BundleName': bundleName,
        'ComputeType': computeType,
        'ImageId': imageId,
        'UserStorage': userStorage,
        if (rootStorage != null) 'RootStorage': rootStorage,
        if (tags != null) 'Tags': tags,
      },
    );

    return CreateWorkspaceBundleResult.fromJson(jsonResponse.body);
  }

  /// Creates a new WorkSpace image from an existing WorkSpace.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [InvalidResourceStateException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceLimitExceededException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [description] :
  /// The description of the new WorkSpace image.
  ///
  /// Parameter [name] :
  /// The name of the new WorkSpace image.
  ///
  /// Parameter [workspaceId] :
  /// The identifier of the source WorkSpace
  ///
  /// Parameter [tags] :
  /// The tags that you want to add to the new WorkSpace image. To add tags when
  /// you're creating the image, you must create an IAM policy that grants your
  /// IAM user permission to use <code>workspaces:CreateTags</code>.
  Future<CreateWorkspaceImageResult> createWorkspaceImage({
    required String description,
    required String name,
    required String workspaceId,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.CreateWorkspaceImage'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Description': description,
        'Name': name,
        'WorkspaceId': workspaceId,
        if (tags != null) 'Tags': tags,
      },
    );

    return CreateWorkspaceImageResult.fromJson(jsonResponse.body);
  }

  /// Creates one or more WorkSpaces.
  ///
  /// This operation is asynchronous and returns before the WorkSpaces are
  /// created.
  /// <note>
  /// <ul>
  /// <li>
  /// The <code>MANUAL</code> running mode value is only supported by Amazon
  /// WorkSpaces Core. Contact your account team to be allow-listed to use this
  /// value. For more information, see <a
  /// href="http://aws.amazon.com/workspaces/core/">Amazon WorkSpaces Core</a>.
  /// </li>
  /// <li>
  /// You don't need to specify the <code>PCOIP</code> protocol for Linux
  /// bundles because <code>DCV</code> (formerly WSP) is the default protocol
  /// for those bundles.
  /// </li>
  /// <li>
  /// User-decoupled WorkSpaces are only supported by Amazon WorkSpaces Core.
  /// </li>
  /// <li>
  /// Review your running mode to ensure you are using one that is optimal for
  /// your needs and budget. For more information on switching running modes,
  /// see <a
  /// href="http://aws.amazon.com/workspaces-family/workspaces/faqs/#:~:text=Can%20I%20switch%20between%20hourly%20and%20monthly%20billing%20on%20WorkSpaces%20Personal%3F">
  /// Can I switch between hourly and monthly billing?</a>
  /// </li>
  /// </ul> </note>
  ///
  /// May throw [InvalidParameterValuesException].
  /// May throw [ResourceLimitExceededException].
  ///
  /// Parameter [workspaces] :
  /// The WorkSpaces to create. You can specify up to 25 WorkSpaces.
  Future<CreateWorkspacesResult> createWorkspaces({
    required List<WorkspaceRequest> workspaces,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.CreateWorkspaces'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Workspaces': workspaces,
      },
    );

    return CreateWorkspacesResult.fromJson(jsonResponse.body);
  }

  /// <note>
  /// End of support notice: On December 31, 2027, Amazon Web Services will end
  /// support for Amazon WorkSpaces Pools. After December 31, 2027, you will no
  /// longer be able to access the Amazon WorkSpaces Pools console or Amazon
  /// WorkSpaces Pools resources. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/wsp-pools-end-of-support.html">Amazon
  /// WorkSpaces Pools end of support</a>.
  /// </note>
  /// Creates a pool of WorkSpaces.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceLimitExceededException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [bundleId] :
  /// The identifier of the bundle for the pool.
  ///
  /// Parameter [capacity] :
  /// The user capacity of the pool.
  ///
  /// Parameter [description] :
  /// The pool description.
  ///
  /// Parameter [directoryId] :
  /// The identifier of the directory for the pool.
  ///
  /// Parameter [poolName] :
  /// The name of the pool.
  ///
  /// Parameter [applicationSettings] :
  /// Indicates the application settings of the pool.
  ///
  /// Parameter [runningMode] :
  /// The running mode for the pool.
  ///
  /// Parameter [tags] :
  /// The tags for the pool.
  ///
  /// Parameter [timeoutSettings] :
  /// Indicates the timeout settings of the pool.
  Future<CreateWorkspacesPoolResult> createWorkspacesPool({
    required String bundleId,
    required Capacity capacity,
    required String description,
    required String directoryId,
    required String poolName,
    ApplicationSettingsRequest? applicationSettings,
    PoolsRunningMode? runningMode,
    List<Tag>? tags,
    TimeoutSettings? timeoutSettings,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.CreateWorkspacesPool'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'BundleId': bundleId,
        'Capacity': capacity,
        'Description': description,
        'DirectoryId': directoryId,
        'PoolName': poolName,
        if (applicationSettings != null)
          'ApplicationSettings': applicationSettings,
        if (runningMode != null) 'RunningMode': runningMode.value,
        if (tags != null) 'Tags': tags,
        if (timeoutSettings != null) 'TimeoutSettings': timeoutSettings,
      },
    );

    return CreateWorkspacesPoolResult.fromJson(jsonResponse.body);
  }

  /// Deletes the account link invitation.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [linkId] :
  /// The identifier of the account link.
  ///
  /// Parameter [clientToken] :
  /// A string of up to 64 ASCII characters that Amazon WorkSpaces uses to
  /// ensure idempotent creation.
  Future<DeleteAccountLinkInvitationResult> deleteAccountLinkInvitation({
    required String linkId,
    String? clientToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DeleteAccountLinkInvitation'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'LinkId': linkId,
        if (clientToken != null) 'ClientToken': clientToken,
      },
    );

    return DeleteAccountLinkInvitationResult.fromJson(jsonResponse.body);
  }

  /// Deletes customized client branding. Client branding allows you to
  /// customize your WorkSpace's client login portal. You can tailor your login
  /// portal company logo, the support email address, support link, link to
  /// reset password, and a custom message for users trying to sign in.
  ///
  /// After you delete your customized client branding, your login portal
  /// reverts to the default client branding.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [platforms] :
  /// The device type for which you want to delete client branding.
  ///
  /// Parameter [resourceId] :
  /// The directory identifier of the WorkSpace for which you want to delete
  /// client branding.
  Future<void> deleteClientBranding({
    required List<ClientDeviceType> platforms,
    required String resourceId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DeleteClientBranding'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Platforms': platforms.map((e) => e.value).toList(),
        'ResourceId': resourceId,
      },
    );
  }

  /// Deletes a client-add-in for Connect Customer that is configured within a
  /// directory.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [addInId] :
  /// The identifier of the client add-in to delete.
  ///
  /// Parameter [resourceId] :
  /// The directory identifier for which the client add-in is configured.
  Future<void> deleteConnectClientAddIn({
    required String addInId,
    required String resourceId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DeleteConnectClientAddIn'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AddInId': addInId,
        'ResourceId': resourceId,
      },
    );
  }

  /// Deletes the specified connection alias. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html">
  /// Cross-Region Redirection for Amazon WorkSpaces</a>.
  /// <important>
  /// <b>If you will no longer be using a fully qualified domain name (FQDN) as
  /// the registration code for your WorkSpaces users, you must take certain
  /// precautions to prevent potential security issues.</b> For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html#cross-region-redirection-security-considerations">
  /// Security Considerations if You Stop Using Cross-Region Redirection</a>.
  /// </important> <note>
  /// To delete a connection alias that has been shared, the shared account must
  /// first disassociate the connection alias from any directories it has been
  /// associated with. Then you must unshare the connection alias from the
  /// account it has been shared with. You can delete a connection alias only
  /// after it is no longer shared with any accounts or associated with any
  /// directories.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [InvalidResourceStateException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceAssociatedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [aliasId] :
  /// The identifier of the connection alias to delete.
  Future<void> deleteConnectionAlias({
    required String aliasId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DeleteConnectionAlias'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AliasId': aliasId,
      },
    );
  }

  /// Deletes the specified IP access control group.
  ///
  /// You cannot delete an IP access control group that is associated with a
  /// directory.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [ResourceAssociatedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [groupId] :
  /// The identifier of the IP access control group.
  Future<void> deleteIpGroup({
    required String groupId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DeleteIpGroup'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'GroupId': groupId,
      },
    );
  }

  /// Deletes the specified tags from the specified WorkSpaces resource.
  ///
  /// May throw [InvalidParameterValuesException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceId] :
  /// The identifier of the WorkSpaces resource. The supported resource types
  /// are WorkSpaces, registered directories, images, custom bundles, IP access
  /// control groups, and connection aliases.
  ///
  /// Parameter [tagKeys] :
  /// The tag keys.
  Future<void> deleteTags({
    required String resourceId,
    required List<String> tagKeys,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DeleteTags'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceId': resourceId,
        'TagKeys': tagKeys,
      },
    );
  }

  /// Deletes the specified WorkSpace bundle. For more information about
  /// deleting WorkSpace bundles, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/delete_bundle.html">
  /// Delete a Custom WorkSpaces Bundle or Image</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [ResourceAssociatedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [bundleId] :
  /// The identifier of the bundle.
  Future<void> deleteWorkspaceBundle({
    String? bundleId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DeleteWorkspaceBundle'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (bundleId != null) 'BundleId': bundleId,
      },
    );
  }

  /// Deletes the specified image from your account. To delete an image, you
  /// must first delete any bundles that are associated with the image and
  /// unshare the image if it is shared with other accounts.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidResourceStateException].
  /// May throw [ResourceAssociatedException].
  ///
  /// Parameter [imageId] :
  /// The identifier of the image.
  Future<void> deleteWorkspaceImage({
    required String imageId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DeleteWorkspaceImage'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ImageId': imageId,
      },
    );
  }

  /// Deploys associated applications to the specified WorkSpace
  ///
  /// May throw [AccessDeniedException].
  /// May throw [IncompatibleApplicationsException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceInUseException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [workspaceId] :
  /// The identifier of the WorkSpace.
  ///
  /// Parameter [force] :
  /// Indicates whether the force flag is applied for the specified WorkSpace.
  /// When the force flag is enabled, it allows previously failed deployments to
  /// be retried.
  Future<DeployWorkspaceApplicationsResult> deployWorkspaceApplications({
    required String workspaceId,
    bool? force,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DeployWorkspaceApplications'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'WorkspaceId': workspaceId,
        if (force != null) 'Force': force,
      },
    );

    return DeployWorkspaceApplicationsResult.fromJson(jsonResponse.body);
  }

  /// Deregisters the specified directory. This operation is asynchronous and
  /// returns before the WorkSpace directory is deregistered. If any WorkSpaces
  /// are registered to this directory, you must remove them before you can
  /// deregister the directory.
  /// <note>
  /// Simple AD and AD Connector are made available to you free of charge to use
  /// with WorkSpaces. If there are no WorkSpaces being used with your Simple AD
  /// or AD Connector directory for 30 consecutive days, this directory will be
  /// automatically deregistered for use with Amazon WorkSpaces, and you will be
  /// charged for this directory as per the <a
  /// href="http://aws.amazon.com/directoryservice/pricing/">Directory Service
  /// pricing terms</a>.
  ///
  /// To delete empty directories, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/delete-workspaces-directory.html">
  /// Delete the Directory for Your WorkSpaces</a>. If you delete your Simple AD
  /// or AD Connector directory, you can always create a new one when you want
  /// to start using WorkSpaces again.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [InvalidResourceStateException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [directoryId] :
  /// The identifier of the directory. If any WorkSpaces are registered to this
  /// directory, you must remove them before you deregister the directory, or
  /// you will receive an OperationNotSupportedException error.
  Future<void> deregisterWorkspaceDirectory({
    required String directoryId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DeregisterWorkspaceDirectory'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'DirectoryId': directoryId,
      },
    );
  }

  /// Retrieves a list that describes the configuration of Bring Your Own
  /// License (BYOL) for the specified account.
  ///
  /// May throw [AccessDeniedException].
  Future<DescribeAccountResult> describeAccount() async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeAccount'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
    );

    return DescribeAccountResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list that describes modifications to the configuration of
  /// Bring Your Own License (BYOL) for the specified account.
  ///
  /// May throw [AccessDeniedException].
  ///
  /// Parameter [nextToken] :
  /// If you received a <code>NextToken</code> from a previous call that was
  /// paginated, provide this token to receive the next set of results.
  Future<DescribeAccountModificationsResult> describeAccountModifications({
    String? nextToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeAccountModifications'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeAccountModificationsResult.fromJson(jsonResponse.body);
  }

  /// Describes the associations between the application and the specified
  /// associated resources.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The identifier of the specified application.
  ///
  /// Parameter [associatedResourceTypes] :
  /// The resource type of the associated resources.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of associations to return.
  ///
  /// Parameter [nextToken] :
  /// If you received a <code>NextToken</code> from a previous call that was
  /// paginated, provide this token to receive the next set of results.
  Future<DescribeApplicationAssociationsResult>
      describeApplicationAssociations({
    required String applicationId,
    required List<ApplicationAssociatedResourceType> associatedResourceTypes,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      25,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeApplicationAssociations'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ApplicationId': applicationId,
        'AssociatedResourceTypes':
            associatedResourceTypes.map((e) => e.value).toList(),
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeApplicationAssociationsResult.fromJson(jsonResponse.body);
  }

  /// Describes the specified applications by filtering based on their compute
  /// types, license availability, operating systems, and owners.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationIds] :
  /// The identifiers of one or more applications.
  ///
  /// Parameter [computeTypeNames] :
  /// The compute types supported by the applications.
  ///
  /// Parameter [licenseType] :
  /// The license availability for the applications.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of applications to return.
  ///
  /// Parameter [nextToken] :
  /// If you received a <code>NextToken</code> from a previous call that was
  /// paginated, provide this token to receive the next set of results.
  ///
  /// Parameter [operatingSystemNames] :
  /// The operating systems supported by the applications.
  ///
  /// Parameter [owner] :
  /// The owner of the applications.
  Future<DescribeApplicationsResult> describeApplications({
    List<String>? applicationIds,
    List<Compute>? computeTypeNames,
    WorkSpaceApplicationLicenseType? licenseType,
    int? maxResults,
    String? nextToken,
    List<OperatingSystemName>? operatingSystemNames,
    String? owner,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      25,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeApplications'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (applicationIds != null) 'ApplicationIds': applicationIds,
        if (computeTypeNames != null)
          'ComputeTypeNames': computeTypeNames.map((e) => e.value).toList(),
        if (licenseType != null) 'LicenseType': licenseType.value,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
        if (operatingSystemNames != null)
          'OperatingSystemNames':
              operatingSystemNames.map((e) => e.value).toList(),
        if (owner != null) 'Owner': owner,
      },
    );

    return DescribeApplicationsResult.fromJson(jsonResponse.body);
  }

  /// Describes the associations between the applications and the specified
  /// bundle.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [associatedResourceTypes] :
  /// The resource types of the associated resource.
  ///
  /// Parameter [bundleId] :
  /// The identifier of the bundle.
  Future<DescribeBundleAssociationsResult> describeBundleAssociations({
    required List<BundleAssociatedResourceType> associatedResourceTypes,
    required String bundleId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeBundleAssociations'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AssociatedResourceTypes':
            associatedResourceTypes.map((e) => e.value).toList(),
        'BundleId': bundleId,
      },
    );

    return DescribeBundleAssociationsResult.fromJson(jsonResponse.body);
  }

  /// Describes the specified client branding. Client branding allows you to
  /// customize the log in page of various device types for your users. You can
  /// add your company logo, the support email address, support link, link to
  /// reset password, and a custom message for users trying to sign in.
  /// <note>
  /// Only device types that have branding information configured will be shown
  /// in the response.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceId] :
  /// The directory identifier of the WorkSpace for which you want to view
  /// client branding information.
  Future<DescribeClientBrandingResult> describeClientBranding({
    required String resourceId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeClientBranding'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceId': resourceId,
      },
    );

    return DescribeClientBrandingResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list that describes one or more specified Amazon WorkSpaces
  /// clients.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceIds] :
  /// The resource identifier, in the form of directory IDs.
  Future<DescribeClientPropertiesResult> describeClientProperties({
    required List<String> resourceIds,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeClientProperties'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceIds': resourceIds,
      },
    );

    return DescribeClientPropertiesResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list of Connect Customer client add-ins that have been
  /// created.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceId] :
  /// The directory identifier for which the client add-in is configured.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return.
  ///
  /// Parameter [nextToken] :
  /// If you received a <code>NextToken</code> from a previous call that was
  /// paginated, provide this token to receive the next set of results.
  Future<DescribeConnectClientAddInsResult> describeConnectClientAddIns({
    required String resourceId,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      25,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeConnectClientAddIns'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceId': resourceId,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeConnectClientAddInsResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list that describes the connection aliases used for
  /// cross-Region redirection. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html">
  /// Cross-Region Redirection for Amazon WorkSpaces</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  ///
  /// Parameter [aliasIds] :
  /// The identifiers of the connection aliases to describe.
  ///
  /// Parameter [limit] :
  /// The maximum number of connection aliases to return.
  ///
  /// Parameter [nextToken] :
  /// If you received a <code>NextToken</code> from a previous call that was
  /// paginated, provide this token to receive the next set of results.
  ///
  /// Parameter [resourceId] :
  /// The identifier of the directory associated with the connection alias.
  Future<DescribeConnectionAliasesResult> describeConnectionAliases({
    List<String>? aliasIds,
    int? limit,
    String? nextToken,
    String? resourceId,
  }) async {
    _s.validateNumRange(
      'limit',
      limit,
      1,
      25,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeConnectionAliases'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (aliasIds != null) 'AliasIds': aliasIds,
        if (limit != null) 'Limit': limit,
        if (nextToken != null) 'NextToken': nextToken,
        if (resourceId != null) 'ResourceId': resourceId,
      },
    );

    return DescribeConnectionAliasesResult.fromJson(jsonResponse.body);
  }

  /// Describes the permissions that the owner of a connection alias has granted
  /// to another Amazon Web Services account for the specified connection alias.
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html">
  /// Cross-Region Redirection for Amazon WorkSpaces</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [aliasId] :
  /// The identifier of the connection alias.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return.
  ///
  /// Parameter [nextToken] :
  /// If you received a <code>NextToken</code> from a previous call that was
  /// paginated, provide this token to receive the next set of results.
  Future<DescribeConnectionAliasPermissionsResult>
      describeConnectionAliasPermissions({
    required String aliasId,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      25,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeConnectionAliasPermissions'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AliasId': aliasId,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeConnectionAliasPermissionsResult.fromJson(jsonResponse.body);
  }

  /// Retrieves information about a WorkSpace BYOL image being imported via
  /// ImportCustomWorkspaceImage.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [imageId] :
  /// The identifier of the WorkSpace image.
  Future<DescribeCustomWorkspaceImageImportResult>
      describeCustomWorkspaceImageImport({
    required String imageId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeCustomWorkspaceImageImport'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ImageId': imageId,
      },
    );

    return DescribeCustomWorkspaceImageImportResult.fromJson(jsonResponse.body);
  }

  /// Describes the associations between the applications and the specified
  /// image.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [associatedResourceTypes] :
  /// The resource types of the associated resource.
  ///
  /// Parameter [imageId] :
  /// The identifier of the image.
  Future<DescribeImageAssociationsResult> describeImageAssociations({
    required List<ImageAssociatedResourceType> associatedResourceTypes,
    required String imageId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeImageAssociations'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AssociatedResourceTypes':
            associatedResourceTypes.map((e) => e.value).toList(),
        'ImageId': imageId,
      },
    );

    return DescribeImageAssociationsResult.fromJson(jsonResponse.body);
  }

  /// Describes one or more of your IP access control groups.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  ///
  /// Parameter [groupIds] :
  /// The identifiers of one or more IP access control groups.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return.
  ///
  /// Parameter [nextToken] :
  /// If you received a <code>NextToken</code> from a previous call that was
  /// paginated, provide this token to receive the next set of results.
  Future<DescribeIpGroupsResult> describeIpGroups({
    List<String>? groupIds,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      25,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeIpGroups'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (groupIds != null) 'GroupIds': groupIds,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeIpGroupsResult.fromJson(jsonResponse.body);
  }

  /// Describes the specified tags for the specified WorkSpaces resource.
  ///
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceId] :
  /// The identifier of the WorkSpaces resource. The supported resource types
  /// are WorkSpaces, registered directories, images, custom bundles, IP access
  /// control groups, and connection aliases.
  Future<DescribeTagsResult> describeTags({
    required String resourceId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeTags'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceId': resourceId,
      },
    );

    return DescribeTagsResult.fromJson(jsonResponse.body);
  }

  /// Describes the associations betweens applications and the specified
  /// WorkSpace.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [associatedResourceTypes] :
  /// The resource types of the associated resources.
  ///
  /// Parameter [workspaceId] :
  /// The identifier of the WorkSpace.
  Future<DescribeWorkspaceAssociationsResult> describeWorkspaceAssociations({
    required List<WorkSpaceAssociatedResourceType> associatedResourceTypes,
    required String workspaceId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeWorkspaceAssociations'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AssociatedResourceTypes':
            associatedResourceTypes.map((e) => e.value).toList(),
        'WorkspaceId': workspaceId,
      },
    );

    return DescribeWorkspaceAssociationsResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list that describes the available WorkSpace bundles.
  ///
  /// You can filter the results using either bundle ID or owner, but not both.
  ///
  /// May throw [InvalidParameterValuesException].
  ///
  /// Parameter [bundleIds] :
  /// The identifiers of the bundles. You cannot combine this parameter with any
  /// other filter.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of results. (You received this token from a
  /// previous call.)
  ///
  /// Parameter [owner] :
  /// The owner of the bundles. You cannot combine this parameter with any other
  /// filter.
  ///
  /// To describe the bundles provided by Amazon Web Services, specify
  /// <code>AMAZON</code>. To describe the bundles that belong to your account,
  /// don't specify a value.
  Future<DescribeWorkspaceBundlesResult> describeWorkspaceBundles({
    List<String>? bundleIds,
    String? nextToken,
    String? owner,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeWorkspaceBundles'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (bundleIds != null) 'BundleIds': bundleIds,
        if (nextToken != null) 'NextToken': nextToken,
        if (owner != null) 'Owner': owner,
      },
    );

    return DescribeWorkspaceBundlesResult.fromJson(jsonResponse.body);
  }

  /// Describes the available directories that are registered with Amazon
  /// WorkSpaces.
  ///
  /// May throw [InvalidParameterValuesException].
  ///
  /// Parameter [directoryIds] :
  /// The identifiers of the directories. If the value is null, all directories
  /// are retrieved.
  ///
  /// Parameter [filters] :
  /// The filter condition for the WorkSpaces.
  ///
  /// Parameter [limit] :
  /// The maximum number of directories to return.
  ///
  /// Parameter [nextToken] :
  /// If you received a <code>NextToken</code> from a previous call that was
  /// paginated, provide this token to receive the next set of results.
  ///
  /// Parameter [workspaceDirectoryNames] :
  /// The names of the WorkSpace directories.
  Future<DescribeWorkspaceDirectoriesResult> describeWorkspaceDirectories({
    List<String>? directoryIds,
    List<DescribeWorkspaceDirectoriesFilter>? filters,
    int? limit,
    String? nextToken,
    List<String>? workspaceDirectoryNames,
  }) async {
    _s.validateNumRange(
      'limit',
      limit,
      1,
      25,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeWorkspaceDirectories'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (directoryIds != null) 'DirectoryIds': directoryIds,
        if (filters != null) 'Filters': filters,
        if (limit != null) 'Limit': limit,
        if (nextToken != null) 'NextToken': nextToken,
        if (workspaceDirectoryNames != null)
          'WorkspaceDirectoryNames': workspaceDirectoryNames,
      },
    );

    return DescribeWorkspaceDirectoriesResult.fromJson(jsonResponse.body);
  }

  /// Describes the permissions that the owner of an image has granted to other
  /// Amazon Web Services accounts for an image.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [imageId] :
  /// The identifier of the image.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return.
  ///
  /// Parameter [nextToken] :
  /// If you received a <code>NextToken</code> from a previous call that was
  /// paginated, provide this token to receive the next set of results.
  Future<DescribeWorkspaceImagePermissionsResult>
      describeWorkspaceImagePermissions({
    required String imageId,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      25,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeWorkspaceImagePermissions'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ImageId': imageId,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeWorkspaceImagePermissionsResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list that describes one or more specified images, if the image
  /// identifiers are provided. Otherwise, all images in the account are
  /// described.
  ///
  /// May throw [AccessDeniedException].
  ///
  /// Parameter [imageIds] :
  /// The identifier of the image.
  ///
  /// Parameter [imageType] :
  /// The type (owned or shared) of the image.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return.
  ///
  /// Parameter [nextToken] :
  /// If you received a <code>NextToken</code> from a previous call that was
  /// paginated, provide this token to receive the next set of results.
  Future<DescribeWorkspaceImagesResult> describeWorkspaceImages({
    List<String>? imageIds,
    ImageType? imageType,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      25,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeWorkspaceImages'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (imageIds != null) 'ImageIds': imageIds,
        if (imageType != null) 'ImageType': imageType.value,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeWorkspaceImagesResult.fromJson(jsonResponse.body);
  }

  /// Describes the specified WorkSpaces.
  ///
  /// You can filter the results by using the bundle identifier, directory
  /// identifier, or owner, but you can specify only one filter at a time.
  ///
  /// May throw [InvalidParameterValuesException].
  /// May throw [ResourceUnavailableException].
  ///
  /// Parameter [bundleId] :
  /// The identifier of the bundle. All WorkSpaces that are created from this
  /// bundle are retrieved. You cannot combine this parameter with any other
  /// filter.
  ///
  /// Parameter [directoryId] :
  /// The identifier of the directory. In addition, you can optionally specify a
  /// specific directory user (see <code>UserName</code>). You cannot combine
  /// this parameter with any other filter.
  ///
  /// Parameter [limit] :
  /// The maximum number of items to return.
  ///
  /// Parameter [nextToken] :
  /// If you received a <code>NextToken</code> from a previous call that was
  /// paginated, provide this token to receive the next set of results.
  ///
  /// Parameter [userName] :
  /// The name of the directory user. You must specify this parameter with
  /// <code>DirectoryId</code>.
  ///
  /// Parameter [workspaceIds] :
  /// The identifiers of the WorkSpaces. You cannot combine this parameter with
  /// any other filter.
  ///
  /// Because the <a>CreateWorkspaces</a> operation is asynchronous, the
  /// identifier it returns is not immediately available. If you immediately
  /// call <a>DescribeWorkspaces</a> with this identifier, no information is
  /// returned.
  ///
  /// Parameter [workspaceName] :
  /// The name of the user-decoupled WorkSpace.
  Future<DescribeWorkspacesResult> describeWorkspaces({
    String? bundleId,
    String? directoryId,
    int? limit,
    String? nextToken,
    String? userName,
    List<String>? workspaceIds,
    String? workspaceName,
  }) async {
    _s.validateNumRange(
      'limit',
      limit,
      1,
      25,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeWorkspaces'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (bundleId != null) 'BundleId': bundleId,
        if (directoryId != null) 'DirectoryId': directoryId,
        if (limit != null) 'Limit': limit,
        if (nextToken != null) 'NextToken': nextToken,
        if (userName != null) 'UserName': userName,
        if (workspaceIds != null) 'WorkspaceIds': workspaceIds,
        if (workspaceName != null) 'WorkspaceName': workspaceName,
      },
    );

    return DescribeWorkspacesResult.fromJson(jsonResponse.body);
  }

  /// Describes the connection status of the specified WorkSpaces.
  ///
  /// May throw [InvalidParameterValuesException].
  ///
  /// Parameter [nextToken] :
  /// If you received a <code>NextToken</code> from a previous call that was
  /// paginated, provide this token to receive the next set of results.
  ///
  /// Parameter [workspaceIds] :
  /// The identifiers of the WorkSpaces. You can specify up to 25 WorkSpaces.
  Future<DescribeWorkspacesConnectionStatusResult>
      describeWorkspacesConnectionStatus({
    String? nextToken,
    List<String>? workspaceIds,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeWorkspacesConnectionStatus'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (nextToken != null) 'NextToken': nextToken,
        if (workspaceIds != null) 'WorkspaceIds': workspaceIds,
      },
    );

    return DescribeWorkspacesConnectionStatusResult.fromJson(jsonResponse.body);
  }

  /// Describes the snapshots for the specified WorkSpace.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [workspaceId] :
  /// The identifier of the WorkSpace.
  Future<DescribeWorkspaceSnapshotsResult> describeWorkspaceSnapshots({
    required String workspaceId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeWorkspaceSnapshots'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'WorkspaceId': workspaceId,
      },
    );

    return DescribeWorkspaceSnapshotsResult.fromJson(jsonResponse.body);
  }

  /// <note>
  /// End of support notice: On December 31, 2027, Amazon Web Services will end
  /// support for Amazon WorkSpaces Pools. After December 31, 2027, you will no
  /// longer be able to access the Amazon WorkSpaces Pools console or Amazon
  /// WorkSpaces Pools resources. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/wsp-pools-end-of-support.html">Amazon
  /// WorkSpaces Pools end of support</a>.
  /// </note>
  /// Describes the specified WorkSpaces Pools.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [filters] :
  /// The filter conditions for the WorkSpaces Pool to return.
  ///
  /// Parameter [limit] :
  /// The maximum number of items to return.
  ///
  /// Parameter [nextToken] :
  /// If you received a <code>NextToken</code> from a previous call that was
  /// paginated, provide this token to receive the next set of results.
  ///
  /// Parameter [poolIds] :
  /// The identifier of the WorkSpaces Pools.
  Future<DescribeWorkspacesPoolsResult> describeWorkspacesPools({
    List<DescribeWorkspacesPoolsFilter>? filters,
    int? limit,
    String? nextToken,
    List<String>? poolIds,
  }) async {
    _s.validateNumRange(
      'limit',
      limit,
      1,
      25,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeWorkspacesPools'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (filters != null) 'Filters': filters,
        if (limit != null) 'Limit': limit,
        if (nextToken != null) 'NextToken': nextToken,
        if (poolIds != null) 'PoolIds': poolIds,
      },
    );

    return DescribeWorkspacesPoolsResult.fromJson(jsonResponse.body);
  }

  /// <note>
  /// End of support notice: On December 31, 2027, Amazon Web Services will end
  /// support for Amazon WorkSpaces Pools. After December 31, 2027, you will no
  /// longer be able to access the Amazon WorkSpaces Pools console or Amazon
  /// WorkSpaces Pools resources. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/wsp-pools-end-of-support.html">Amazon
  /// WorkSpaces Pools end of support</a>.
  /// </note>
  /// Retrieves a list that describes the streaming sessions for a specified
  /// pool.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [poolId] :
  /// The identifier of the pool.
  ///
  /// Parameter [limit] :
  /// The maximum size of each page of results. The default value is 20 and the
  /// maximum value is 50.
  ///
  /// Parameter [nextToken] :
  /// If you received a <code>NextToken</code> from a previous call that was
  /// paginated, provide this token to receive the next set of results.
  ///
  /// Parameter [userId] :
  /// The identifier of the user.
  Future<DescribeWorkspacesPoolSessionsResult> describeWorkspacesPoolSessions({
    required String poolId,
    int? limit,
    String? nextToken,
    String? userId,
  }) async {
    _s.validateNumRange(
      'limit',
      limit,
      1,
      50,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DescribeWorkspacesPoolSessions'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'PoolId': poolId,
        if (limit != null) 'Limit': limit,
        if (nextToken != null) 'NextToken': nextToken,
        if (userId != null) 'UserId': userId,
      },
    );

    return DescribeWorkspacesPoolSessionsResult.fromJson(jsonResponse.body);
  }

  /// Disassociates a connection alias from a directory. Disassociating a
  /// connection alias disables cross-Region redirection between two directories
  /// in different Regions. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html">
  /// Cross-Region Redirection for Amazon WorkSpaces</a>.
  /// <note>
  /// Before performing this operation, call <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/api/API_DescribeConnectionAliases.html">
  /// DescribeConnectionAliases</a> to make sure that the current state of the
  /// connection alias is <code>CREATED</code>.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [InvalidResourceStateException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [aliasId] :
  /// The identifier of the connection alias to disassociate.
  Future<void> disassociateConnectionAlias({
    required String aliasId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DisassociateConnectionAlias'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AliasId': aliasId,
      },
    );
  }

  /// Disassociates the specified IP access control group from the specified
  /// directory.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [InvalidResourceStateException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [directoryId] :
  /// The identifier of the directory.
  ///
  /// Parameter [groupIds] :
  /// The identifiers of one or more IP access control groups.
  Future<void> disassociateIpGroups({
    required String directoryId,
    required List<String> groupIds,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DisassociateIpGroups'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'DirectoryId': directoryId,
        'GroupIds': groupIds,
      },
    );
  }

  /// Disassociates the specified application from a WorkSpace.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceInUseException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The identifier of the application.
  ///
  /// Parameter [workspaceId] :
  /// The identifier of the WorkSpace.
  Future<DisassociateWorkspaceApplicationResult>
      disassociateWorkspaceApplication({
    required String applicationId,
    required String workspaceId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.DisassociateWorkspaceApplication'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ApplicationId': applicationId,
        'WorkspaceId': workspaceId,
      },
    );

    return DisassociateWorkspaceApplicationResult.fromJson(jsonResponse.body);
  }

  /// Retrieves account link information.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [linkId] :
  /// The identifier of the account to link.
  ///
  /// Parameter [linkedAccountId] :
  /// The identifier of the account link
  Future<GetAccountLinkResult> getAccountLink({
    String? linkId,
    String? linkedAccountId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.GetAccountLink'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (linkId != null) 'LinkId': linkId,
        if (linkedAccountId != null) 'LinkedAccountId': linkedAccountId,
      },
    );

    return GetAccountLinkResult.fromJson(jsonResponse.body);
  }

  /// Imports client branding. Client branding allows you to customize your
  /// WorkSpace's client login portal. You can tailor your login portal company
  /// logo, the support email address, support link, link to reset password, and
  /// a custom message for users trying to sign in.
  ///
  /// After you import client branding, the default branding experience for the
  /// specified platform type is replaced with the imported experience
  /// <note>
  /// <ul>
  /// <li>
  /// You must specify at least one platform type when importing client
  /// branding.
  /// </li>
  /// <li>
  /// You can import up to 6 MB of data with each request. If your request
  /// exceeds this limit, you can import client branding for different platform
  /// types using separate requests.
  /// </li>
  /// <li>
  /// In each platform type, the <code>SupportEmail</code> and
  /// <code>SupportLink</code> parameters are mutually exclusive. You can
  /// specify only one parameter for each platform type, but not both.
  /// </li>
  /// <li>
  /// Imported data can take up to a minute to appear in the WorkSpaces client.
  /// </li>
  /// </ul> </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [ResourceLimitExceededException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceId] :
  /// The directory identifier of the WorkSpace for which you want to import
  /// client branding.
  ///
  /// Parameter [deviceTypeAndroid] :
  /// The branding information to import for Android devices.
  ///
  /// Parameter [deviceTypeIos] :
  /// The branding information to import for iOS devices.
  ///
  /// Parameter [deviceTypeLinux] :
  /// The branding information to import for Linux devices.
  ///
  /// Parameter [deviceTypeOsx] :
  /// The branding information to import for macOS devices.
  ///
  /// Parameter [deviceTypeWeb] :
  /// The branding information to import for web access.
  ///
  /// Parameter [deviceTypeWindows] :
  /// The branding information to import for Windows devices.
  Future<ImportClientBrandingResult> importClientBranding({
    required String resourceId,
    DefaultImportClientBrandingAttributes? deviceTypeAndroid,
    IosImportClientBrandingAttributes? deviceTypeIos,
    DefaultImportClientBrandingAttributes? deviceTypeLinux,
    DefaultImportClientBrandingAttributes? deviceTypeOsx,
    DefaultImportClientBrandingAttributes? deviceTypeWeb,
    DefaultImportClientBrandingAttributes? deviceTypeWindows,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.ImportClientBranding'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceId': resourceId,
        if (deviceTypeAndroid != null) 'DeviceTypeAndroid': deviceTypeAndroid,
        if (deviceTypeIos != null) 'DeviceTypeIos': deviceTypeIos,
        if (deviceTypeLinux != null) 'DeviceTypeLinux': deviceTypeLinux,
        if (deviceTypeOsx != null) 'DeviceTypeOsx': deviceTypeOsx,
        if (deviceTypeWeb != null) 'DeviceTypeWeb': deviceTypeWeb,
        if (deviceTypeWindows != null) 'DeviceTypeWindows': deviceTypeWindows,
      },
    );

    return ImportClientBrandingResult.fromJson(jsonResponse.body);
  }

  /// Imports the specified Windows 10 or 11 Bring Your Own License (BYOL) image
  /// into Amazon WorkSpaces using EC2 Image Builder. The image must be an
  /// already licensed image that is in your Amazon Web Services account, and
  /// you must own the image. For more information about creating BYOL images,
  /// see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/byol-windows-images.html">
  /// Bring Your Own Windows Desktop Licenses</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceLimitExceededException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [computeType] :
  /// The supported compute type for the WorkSpace image.
  ///
  /// Parameter [imageDescription] :
  /// The description of the WorkSpace image.
  ///
  /// Parameter [imageName] :
  /// The name of the WorkSpace image.
  ///
  /// Parameter [imageSource] :
  /// The options for image import source.
  ///
  /// Parameter [infrastructureConfigurationArn] :
  /// The infrastructure configuration ARN that specifies how the WorkSpace
  /// image is built.
  ///
  /// Parameter [osVersion] :
  /// The OS version for the WorkSpace image source.
  ///
  /// Parameter [platform] :
  /// The platform for the WorkSpace image source.
  ///
  /// Parameter [protocol] :
  /// The supported protocol for the WorkSpace image. Windows 11 does not
  /// support PCOIP protocol.
  ///
  /// Parameter [tags] :
  /// The resource tags. Each WorkSpaces resource can have a maximum of 50 tags.
  Future<ImportCustomWorkspaceImageResult> importCustomWorkspaceImage({
    required ImageComputeType computeType,
    required String imageDescription,
    required String imageName,
    required ImageSourceIdentifier imageSource,
    required String infrastructureConfigurationArn,
    required OSVersion osVersion,
    required Platform platform,
    required CustomImageProtocol protocol,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.ImportCustomWorkspaceImage'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ComputeType': computeType.value,
        'ImageDescription': imageDescription,
        'ImageName': imageName,
        'ImageSource': imageSource,
        'InfrastructureConfigurationArn': infrastructureConfigurationArn,
        'OsVersion': osVersion.value,
        'Platform': platform.value,
        'Protocol': protocol.value,
        if (tags != null) 'Tags': tags,
      },
    );

    return ImportCustomWorkspaceImageResult.fromJson(jsonResponse.body);
  }

  /// Imports the specified Windows 10 or 11 Bring Your Own License (BYOL) image
  /// into Amazon WorkSpaces. The image must be an already licensed Amazon EC2
  /// image that is in your Amazon Web Services account, and you must own the
  /// image. For more information about creating BYOL images, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/byol-windows-images.html">
  /// Bring Your Own Windows Desktop Licenses</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceLimitExceededException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [ec2ImageId] :
  /// The identifier of the EC2 image.
  ///
  /// Parameter [imageDescription] :
  /// The description of the WorkSpace image.
  ///
  /// Parameter [imageName] :
  /// The name of the WorkSpace image.
  ///
  /// Parameter [ingestionProcess] :
  /// The ingestion process to be used when importing the image, depending on
  /// which protocol you want to use for your BYOL Workspace image, either
  /// PCoIP, WSP, or bring your own protocol (BYOP). To use DCV, specify a value
  /// that ends in <code>_WSP</code>. To use PCoIP, specify a value that does
  /// not end in <code>_WSP</code>. To use BYOP, specify a value that ends in
  /// <code>_BYOP</code>.
  ///
  /// For non-GPU-enabled bundles (bundles other than Graphics or GraphicsPro),
  /// specify <code>BYOL_REGULAR</code>, <code>BYOL_REGULAR_WSP</code>, or
  /// <code>BYOL_REGULAR_BYOP</code>, depending on the protocol.
  /// <note>
  /// The <code>BYOL_REGULAR_BYOP</code> and
  /// <code>BYOL_GRAPHICS_G4DN_BYOP</code> values are only supported by Amazon
  /// WorkSpaces Core. Contact your account team to be allow-listed to use these
  /// values. For more information, see <a
  /// href="http://aws.amazon.com/workspaces/core/">Amazon WorkSpaces Core</a>.
  /// </note>
  ///
  /// Parameter [applications] :
  /// If specified, the version of Microsoft Office to subscribe to. Valid only
  /// for Windows 10 and 11 BYOL images. For more information about subscribing
  /// to Office for BYOL images, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/byol-windows-images.html">
  /// Bring Your Own Windows Desktop Licenses</a>.
  /// <note>
  /// <ul>
  /// <li>
  /// Although this parameter is an array, only one item is allowed at this
  /// time.
  /// </li>
  /// <li>
  /// During the image import process, non-GPU DCV (formerly WSP) WorkSpaces
  /// with Windows 11 support only <code>Microsoft_Office_2019</code>. GPU DCV
  /// (formerly WSP) WorkSpaces with Windows 11 do not support Office
  /// installation.
  /// </li>
  /// </ul> </note>
  ///
  /// Parameter [tags] :
  /// The tags. Each WorkSpaces resource can have a maximum of 50 tags.
  Future<ImportWorkspaceImageResult> importWorkspaceImage({
    required String ec2ImageId,
    required String imageDescription,
    required String imageName,
    required WorkspaceImageIngestionProcess ingestionProcess,
    List<Application>? applications,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.ImportWorkspaceImage'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Ec2ImageId': ec2ImageId,
        'ImageDescription': imageDescription,
        'ImageName': imageName,
        'IngestionProcess': ingestionProcess.value,
        if (applications != null)
          'Applications': applications.map((e) => e.value).toList(),
        if (tags != null) 'Tags': tags,
      },
    );

    return ImportWorkspaceImageResult.fromJson(jsonResponse.body);
  }

  /// Lists all account links.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ValidationException].
  ///
  /// Parameter [linkStatusFilter] :
  /// Filters the account based on their link status.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of accounts to return.
  ///
  /// Parameter [nextToken] :
  /// The token to use to retrieve the next page of results. This value is null
  /// when there are no more results to return.
  Future<ListAccountLinksResult> listAccountLinks({
    List<AccountLinkStatusEnum>? linkStatusFilter,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      25,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.ListAccountLinks'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (linkStatusFilter != null)
          'LinkStatusFilter': linkStatusFilter.map((e) => e.value).toList(),
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListAccountLinksResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list of IP address ranges, specified as IPv4 CIDR blocks, that
  /// you can use for the network management interface when you enable Bring
  /// Your Own License (BYOL).
  ///
  /// This operation can be run only by Amazon Web Services accounts that are
  /// enabled for BYOL. If your account isn't enabled for BYOL, you'll receive
  /// an <code>AccessDeniedException</code> error.
  ///
  /// The management network interface is connected to a secure Amazon
  /// WorkSpaces management network. It is used for interactive streaming of the
  /// WorkSpace desktop to Amazon WorkSpaces clients, and to allow Amazon
  /// WorkSpaces to manage the WorkSpace.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  ///
  /// Parameter [managementCidrRangeConstraint] :
  /// The IP address range to search. Specify an IP address range that is
  /// compatible with your network and in CIDR notation (that is, specify the
  /// range as an IPv4 CIDR block).
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return.
  ///
  /// Parameter [nextToken] :
  /// If you received a <code>NextToken</code> from a previous call that was
  /// paginated, provide this token to receive the next set of results.
  Future<ListAvailableManagementCidrRangesResult>
      listAvailableManagementCidrRanges({
    required String managementCidrRangeConstraint,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      5,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.ListAvailableManagementCidrRanges'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ManagementCidrRangeConstraint': managementCidrRangeConstraint,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListAvailableManagementCidrRangesResult.fromJson(jsonResponse.body);
  }

  /// Migrates a WorkSpace from one operating system or bundle type to another,
  /// while retaining the data on the user volume.
  ///
  /// The migration process recreates the WorkSpace by using a new root volume
  /// from the target bundle image and the user volume from the last available
  /// snapshot of the original WorkSpace. During migration, the original
  /// <code>D:\Users\%USERNAME%</code> user profile folder is renamed to
  /// <code>D:\Users\%USERNAME%MMddyyTHHmmss%.NotMigrated</code>. A new
  /// <code>D:\Users\%USERNAME%\</code> folder is generated by the new OS.
  /// Certain files in the old user profile are moved to the new user profile.
  ///
  /// For available migration scenarios, details about what happens during
  /// migration, and best practices, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/migrate-workspaces.html">Migrate
  /// a WorkSpace</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationInProgressException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ResourceUnavailableException].
  ///
  /// Parameter [bundleId] :
  /// The identifier of the target bundle type to migrate the WorkSpace to.
  ///
  /// Parameter [sourceWorkspaceId] :
  /// The identifier of the WorkSpace to migrate from.
  Future<MigrateWorkspaceResult> migrateWorkspace({
    required String bundleId,
    required String sourceWorkspaceId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.MigrateWorkspace'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'BundleId': bundleId,
        'SourceWorkspaceId': sourceWorkspaceId,
      },
    );

    return MigrateWorkspaceResult.fromJson(jsonResponse.body);
  }

  /// Modifies the configuration of Bring Your Own License (BYOL) for the
  /// specified account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [InvalidResourceStateException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ResourceUnavailableException].
  ///
  /// Parameter [dedicatedTenancyManagementCidrRange] :
  /// The IP address range, specified as an IPv4 CIDR block, for the management
  /// network interface. Specify an IP address range that is compatible with
  /// your network and in CIDR notation (that is, specify the range as an IPv4
  /// CIDR block). The CIDR block size must be /16 (for example,
  /// 203.0.113.25/16). It must also be specified as available by the
  /// <code>ListAvailableManagementCidrRanges</code> operation.
  ///
  /// Parameter [dedicatedTenancySupport] :
  /// The status of BYOL.
  Future<ModifyAccountResult> modifyAccount({
    String? dedicatedTenancyManagementCidrRange,
    DedicatedTenancySupportEnum? dedicatedTenancySupport,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.ModifyAccount'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (dedicatedTenancyManagementCidrRange != null)
          'DedicatedTenancyManagementCidrRange':
              dedicatedTenancyManagementCidrRange,
        if (dedicatedTenancySupport != null)
          'DedicatedTenancySupport': dedicatedTenancySupport.value,
      },
    );

    return ModifyAccountResult.fromJson(jsonResponse.body);
  }

  /// Modifies the properties of the certificate-based authentication you want
  /// to use with your WorkSpaces.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceId] :
  /// The resource identifiers, in the form of directory IDs.
  ///
  /// Parameter [certificateBasedAuthProperties] :
  /// The properties of the certificate-based authentication.
  ///
  /// Parameter [propertiesToDelete] :
  /// The properties of the certificate-based authentication you want to delete.
  Future<void> modifyCertificateBasedAuthProperties({
    required String resourceId,
    CertificateBasedAuthProperties? certificateBasedAuthProperties,
    List<DeletableCertificateBasedAuthProperty>? propertiesToDelete,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.ModifyCertificateBasedAuthProperties'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceId': resourceId,
        if (certificateBasedAuthProperties != null)
          'CertificateBasedAuthProperties': certificateBasedAuthProperties,
        if (propertiesToDelete != null)
          'PropertiesToDelete': propertiesToDelete.map((e) => e.value).toList(),
      },
    );
  }

  /// Modifies the properties of the specified Amazon WorkSpaces clients.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [clientProperties] :
  /// Information about the Amazon WorkSpaces client.
  ///
  /// Parameter [resourceId] :
  /// The resource identifiers, in the form of directory IDs.
  Future<void> modifyClientProperties({
    required ClientProperties clientProperties,
    required String resourceId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.ModifyClientProperties'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ClientProperties': clientProperties,
        'ResourceId': resourceId,
      },
    );
  }

  /// Modifies the endpoint encryption mode that allows you to configure the
  /// specified directory between Standard TLS and FIPS 140-2 validated mode.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [directoryId] :
  /// The identifier of the directory.
  ///
  /// Parameter [endpointEncryptionMode] :
  /// The encryption mode used for endpoint connections when streaming to
  /// WorkSpaces Personal or WorkSpace Pools.
  Future<void> modifyEndpointEncryptionMode({
    required String directoryId,
    required EndpointEncryptionMode endpointEncryptionMode,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.ModifyEndpointEncryptionMode'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'DirectoryId': directoryId,
        'EndpointEncryptionMode': endpointEncryptionMode.value,
      },
    );
  }

  /// Modifies multiple properties related to SAML 2.0 authentication, including
  /// the enablement status, user access URL, and relay state parameter name
  /// that are used for configuring federation with an SAML 2.0 identity
  /// provider.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceId] :
  /// The directory identifier for which you want to configure SAML properties.
  ///
  /// Parameter [propertiesToDelete] :
  /// The SAML properties to delete as part of your request.
  ///
  /// Specify one of the following options:
  ///
  /// <ul>
  /// <li>
  /// <code>SAML_PROPERTIES_USER_ACCESS_URL</code> to delete the user access
  /// URL.
  /// </li>
  /// <li>
  /// <code>SAML_PROPERTIES_RELAY_STATE_PARAMETER_NAME</code> to delete the
  /// relay state parameter name.
  /// </li>
  /// </ul>
  ///
  /// Parameter [samlProperties] :
  /// The properties for configuring SAML 2.0 authentication.
  Future<void> modifySamlProperties({
    required String resourceId,
    List<DeletableSamlProperty>? propertiesToDelete,
    SamlProperties? samlProperties,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.ModifySamlProperties'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceId': resourceId,
        if (propertiesToDelete != null)
          'PropertiesToDelete': propertiesToDelete.map((e) => e.value).toList(),
        if (samlProperties != null) 'SamlProperties': samlProperties,
      },
    );
  }

  /// Modifies the self-service WorkSpace management capabilities for your
  /// users. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/enable-user-self-service-workspace-management.html">Enable
  /// Self-Service WorkSpace Management Capabilities for Your Users</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceId] :
  /// The identifier of the directory.
  ///
  /// Parameter [selfservicePermissions] :
  /// The permissions to enable or disable self-service capabilities.
  Future<void> modifySelfservicePermissions({
    required String resourceId,
    required SelfservicePermissions selfservicePermissions,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.ModifySelfservicePermissions'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceId': resourceId,
        'SelfservicePermissions': selfservicePermissions,
      },
    );
  }

  /// Modifies the specified streaming properties.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceId] :
  /// The identifier of the resource.
  ///
  /// Parameter [streamingProperties] :
  /// The streaming properties to configure.
  Future<void> modifyStreamingProperties({
    required String resourceId,
    StreamingProperties? streamingProperties,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.ModifyStreamingProperties'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceId': resourceId,
        if (streamingProperties != null)
          'StreamingProperties': streamingProperties,
      },
    );
  }

  /// Specifies which devices and operating systems users can use to access
  /// their WorkSpaces. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/update-directory-details.html#control-device-access">
  /// Control Device Access</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceId] :
  /// The identifier of the directory.
  ///
  /// Parameter [workspaceAccessProperties] :
  /// The device types and operating systems to enable or disable for access.
  Future<void> modifyWorkspaceAccessProperties({
    required String resourceId,
    required WorkspaceAccessProperties workspaceAccessProperties,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.ModifyWorkspaceAccessProperties'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceId': resourceId,
        'WorkspaceAccessProperties': workspaceAccessProperties,
      },
    );
  }

  /// Modify the default properties used to create WorkSpaces.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceId] :
  /// The identifier of the directory.
  ///
  /// Parameter [workspaceCreationProperties] :
  /// The default properties for creating WorkSpaces.
  Future<void> modifyWorkspaceCreationProperties({
    required String resourceId,
    required WorkspaceCreationProperties workspaceCreationProperties,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.ModifyWorkspaceCreationProperties'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceId': resourceId,
        'WorkspaceCreationProperties': workspaceCreationProperties,
      },
    );
  }

  /// Modifies the specified WorkSpace properties. For important information
  /// about how to modify the size of the root and user volumes, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/modify-workspaces.html">
  /// Modify a WorkSpace</a>.
  /// <note>
  /// The <code>MANUAL</code> running mode value is only supported by Amazon
  /// WorkSpaces Core. Contact your account team to be allow-listed to use this
  /// value. For more information, see <a
  /// href="http://aws.amazon.com/workspaces/core/">Amazon WorkSpaces Core</a>.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [InvalidResourceStateException].
  /// May throw [OperationInProgressException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ResourceUnavailableException].
  /// May throw [UnsupportedWorkspaceConfigurationException].
  ///
  /// Parameter [workspaceId] :
  /// The identifier of the WorkSpace.
  ///
  /// Parameter [dataReplication] :
  /// Indicates the data replication status.
  ///
  /// Parameter [workspaceProperties] :
  /// The properties of the WorkSpace.
  Future<void> modifyWorkspaceProperties({
    required String workspaceId,
    DataReplication? dataReplication,
    WorkspaceProperties? workspaceProperties,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.ModifyWorkspaceProperties'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'WorkspaceId': workspaceId,
        if (dataReplication != null) 'DataReplication': dataReplication.value,
        if (workspaceProperties != null)
          'WorkspaceProperties': workspaceProperties,
      },
    );
  }

  /// Sets the state of the specified WorkSpace.
  ///
  /// To maintain a WorkSpace without being interrupted, set the WorkSpace state
  /// to <code>ADMIN_MAINTENANCE</code>. WorkSpaces in this state do not respond
  /// to requests to reboot, stop, start, rebuild, or restore. An AutoStop
  /// WorkSpace in this state is not stopped. Users cannot log into a WorkSpace
  /// in the <code>ADMIN_MAINTENANCE</code> state.
  ///
  /// May throw [InvalidParameterValuesException].
  /// May throw [InvalidResourceStateException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [workspaceId] :
  /// The identifier of the WorkSpace.
  ///
  /// Parameter [workspaceState] :
  /// The WorkSpace state.
  Future<void> modifyWorkspaceState({
    required String workspaceId,
    required TargetWorkspaceState workspaceState,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.ModifyWorkspaceState'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'WorkspaceId': workspaceId,
        'WorkspaceState': workspaceState.value,
      },
    );
  }

  /// Reboots the specified WorkSpaces.
  ///
  /// You cannot reboot a WorkSpace unless its state is <code>AVAILABLE</code>,
  /// <code>UNHEALTHY</code>, or <code>REBOOTING</code>. Reboot a WorkSpace in
  /// the <code>REBOOTING</code> state only if your WorkSpace has been stuck in
  /// the <code>REBOOTING</code> state for over 20 minutes.
  ///
  /// This operation is asynchronous and returns before the WorkSpaces have
  /// rebooted.
  ///
  /// May throw [OperationNotSupportedException].
  ///
  /// Parameter [rebootWorkspaceRequests] :
  /// The WorkSpaces to reboot. You can specify up to 25 WorkSpaces.
  Future<RebootWorkspacesResult> rebootWorkspaces({
    required List<RebootRequest> rebootWorkspaceRequests,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.RebootWorkspaces'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'RebootWorkspaceRequests': rebootWorkspaceRequests,
      },
    );

    return RebootWorkspacesResult.fromJson(jsonResponse.body);
  }

  /// Rebuilds the specified WorkSpace.
  ///
  /// You cannot rebuild a WorkSpace unless its state is <code>AVAILABLE</code>,
  /// <code>ERROR</code>, <code>UNHEALTHY</code>, <code>STOPPED</code>, or
  /// <code>REBOOTING</code>.
  ///
  /// Rebuilding a WorkSpace is a potentially destructive action that can result
  /// in the loss of data. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/reset-workspace.html">Rebuild
  /// a WorkSpace</a>.
  ///
  /// This operation is asynchronous and returns before the WorkSpaces have been
  /// completely rebuilt.
  ///
  /// May throw [OperationNotSupportedException].
  ///
  /// Parameter [rebuildWorkspaceRequests] :
  /// The WorkSpace to rebuild. You can specify a single WorkSpace.
  Future<RebuildWorkspacesResult> rebuildWorkspaces({
    required List<RebuildRequest> rebuildWorkspaceRequests,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.RebuildWorkspaces'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'RebuildWorkspaceRequests': rebuildWorkspaceRequests,
      },
    );

    return RebuildWorkspacesResult.fromJson(jsonResponse.body);
  }

  /// Registers the specified directory. This operation is asynchronous and
  /// returns before the WorkSpace directory is registered. If this is the first
  /// time you are registering a directory, you will need to create the
  /// workspaces_DefaultRole role before you can register a directory. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/workspaces-access-control.html#create-default-role">
  /// Creating the workspaces_DefaultRole Role</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [InvalidResourceStateException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceLimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [UnsupportedNetworkConfigurationException].
  /// May throw [WorkspacesDefaultRoleNotFoundException].
  ///
  /// Parameter [activeDirectoryConfig] :
  /// The active directory config of the directory.
  ///
  /// Parameter [directoryId] :
  /// The identifier of the directory. You cannot register a directory if it
  /// does not have a status of Active. If the directory does not have a status
  /// of Active, you will receive an InvalidResourceStateException error. If you
  /// have already registered the maximum number of directories that you can
  /// register with Amazon WorkSpaces, you will receive a
  /// ResourceLimitExceededException error. Deregister directories that you are
  /// not using for WorkSpaces, and try again.
  ///
  /// Parameter [enableSelfService] :
  /// Indicates whether self-service capabilities are enabled or disabled.
  ///
  /// Parameter [idcInstanceArn] :
  /// The Amazon Resource Name (ARN) of the identity center instance.
  ///
  /// Parameter [microsoftEntraConfig] :
  /// The details about Microsoft Entra config.
  ///
  /// Parameter [subnetIds] :
  /// The identifiers of the subnets for your virtual private cloud (VPC). Make
  /// sure that the subnets are in supported Availability Zones. The subnets
  /// must also be in separate Availability Zones. If these conditions are not
  /// met, you will receive an OperationNotSupportedException error.
  ///
  /// Parameter [tags] :
  /// The tags associated with the directory.
  ///
  /// Parameter [tenancy] :
  /// Indicates whether your WorkSpace directory is dedicated or shared. To use
  /// Bring Your Own License (BYOL) images, this value must be set to
  /// <code>DEDICATED</code> and your Amazon Web Services account must be
  /// enabled for BYOL. If your account has not been enabled for BYOL, you will
  /// receive an InvalidParameterValuesException error. For more information
  /// about BYOL images, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/byol-windows-images.html">Bring
  /// Your Own Windows Desktop Images</a>.
  ///
  /// Parameter [userIdentityType] :
  /// The type of identity management the user is using.
  ///
  /// Parameter [workspaceDirectoryDescription] :
  /// Description of the directory to register.
  ///
  /// Parameter [workspaceDirectoryName] :
  /// The name of the directory to register.
  ///
  /// Parameter [workspaceType] :
  /// Indicates whether the directory's WorkSpace type is personal or pools.
  Future<RegisterWorkspaceDirectoryResult> registerWorkspaceDirectory({
    ActiveDirectoryConfig? activeDirectoryConfig,
    String? directoryId,
    bool? enableSelfService,
    String? idcInstanceArn,
    MicrosoftEntraConfig? microsoftEntraConfig,
    List<String>? subnetIds,
    List<Tag>? tags,
    Tenancy? tenancy,
    UserIdentityType? userIdentityType,
    String? workspaceDirectoryDescription,
    String? workspaceDirectoryName,
    WorkspaceType? workspaceType,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.RegisterWorkspaceDirectory'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (activeDirectoryConfig != null)
          'ActiveDirectoryConfig': activeDirectoryConfig,
        if (directoryId != null) 'DirectoryId': directoryId,
        if (enableSelfService != null) 'EnableSelfService': enableSelfService,
        if (idcInstanceArn != null) 'IdcInstanceArn': idcInstanceArn,
        if (microsoftEntraConfig != null)
          'MicrosoftEntraConfig': microsoftEntraConfig,
        if (subnetIds != null) 'SubnetIds': subnetIds,
        if (tags != null) 'Tags': tags,
        if (tenancy != null) 'Tenancy': tenancy.value,
        if (userIdentityType != null)
          'UserIdentityType': userIdentityType.value,
        if (workspaceDirectoryDescription != null)
          'WorkspaceDirectoryDescription': workspaceDirectoryDescription,
        if (workspaceDirectoryName != null)
          'WorkspaceDirectoryName': workspaceDirectoryName,
        if (workspaceType != null) 'WorkspaceType': workspaceType.value,
      },
    );

    return RegisterWorkspaceDirectoryResult.fromJson(jsonResponse.body);
  }

  /// Rejects the account link invitation.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [linkId] :
  /// The identifier of the account link
  ///
  /// Parameter [clientToken] :
  /// The client token of the account link invitation to reject.
  Future<RejectAccountLinkInvitationResult> rejectAccountLinkInvitation({
    required String linkId,
    String? clientToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.RejectAccountLinkInvitation'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'LinkId': linkId,
        if (clientToken != null) 'ClientToken': clientToken,
      },
    );

    return RejectAccountLinkInvitationResult.fromJson(jsonResponse.body);
  }

  /// Restores the specified WorkSpace to its last known healthy state.
  ///
  /// You cannot restore a WorkSpace unless its state is <code>
  /// AVAILABLE</code>, <code>ERROR</code>, <code>UNHEALTHY</code>, or
  /// <code>STOPPED</code>.
  ///
  /// Restoring a WorkSpace is a potentially destructive action that can result
  /// in the loss of data. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/restore-workspace.html">Restore
  /// a WorkSpace</a>.
  ///
  /// This operation is asynchronous and returns before the WorkSpace is
  /// completely restored.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [workspaceId] :
  /// The identifier of the WorkSpace.
  Future<void> restoreWorkspace({
    required String workspaceId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.RestoreWorkspace'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'WorkspaceId': workspaceId,
      },
    );
  }

  /// Removes one or more rules from the specified IP access control group.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [InvalidResourceStateException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [groupId] :
  /// The identifier of the group.
  ///
  /// Parameter [userRules] :
  /// The rules to remove from the group.
  Future<void> revokeIpRules({
    required String groupId,
    required List<String> userRules,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.RevokeIpRules'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'GroupId': groupId,
        'UserRules': userRules,
      },
    );
  }

  /// Starts the specified WorkSpaces.
  ///
  /// You cannot start a WorkSpace unless it has a running mode of
  /// <code>AutoStop</code> or <code>Manual</code> and a state of
  /// <code>STOPPED</code>.
  ///
  /// Parameter [startWorkspaceRequests] :
  /// The WorkSpaces to start. You can specify up to 25 WorkSpaces.
  Future<StartWorkspacesResult> startWorkspaces({
    required List<StartRequest> startWorkspaceRequests,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.StartWorkspaces'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'StartWorkspaceRequests': startWorkspaceRequests,
      },
    );

    return StartWorkspacesResult.fromJson(jsonResponse.body);
  }

  /// <note>
  /// End of support notice: On December 31, 2027, Amazon Web Services will end
  /// support for Amazon WorkSpaces Pools. After December 31, 2027, you will no
  /// longer be able to access the Amazon WorkSpaces Pools console or Amazon
  /// WorkSpaces Pools resources. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/wsp-pools-end-of-support.html">Amazon
  /// WorkSpaces Pools end of support</a>.
  /// </note>
  /// Starts the specified pool.
  ///
  /// You cannot start a pool unless it has a running mode of
  /// <code>AutoStop</code> and a state of <code>STOPPED</code>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [InvalidResourceStateException].
  /// May throw [OperationInProgressException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceLimitExceededException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [poolId] :
  /// The identifier of the pool.
  Future<void> startWorkspacesPool({
    required String poolId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.StartWorkspacesPool'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'PoolId': poolId,
      },
    );
  }

  /// Stops the specified WorkSpaces.
  ///
  /// You cannot stop a WorkSpace unless it has a running mode of
  /// <code>AutoStop</code> or <code>Manual</code> and a state of
  /// <code>AVAILABLE</code>, <code>IMPAIRED</code>, <code>UNHEALTHY</code>, or
  /// <code>ERROR</code>.
  ///
  /// Parameter [stopWorkspaceRequests] :
  /// The WorkSpaces to stop. You can specify up to 25 WorkSpaces.
  Future<StopWorkspacesResult> stopWorkspaces({
    required List<StopRequest> stopWorkspaceRequests,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.StopWorkspaces'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'StopWorkspaceRequests': stopWorkspaceRequests,
      },
    );

    return StopWorkspacesResult.fromJson(jsonResponse.body);
  }

  /// <note>
  /// End of support notice: On December 31, 2027, Amazon Web Services will end
  /// support for Amazon WorkSpaces Pools. After December 31, 2027, you will no
  /// longer be able to access the Amazon WorkSpaces Pools console or Amazon
  /// WorkSpaces Pools resources. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/wsp-pools-end-of-support.html">Amazon
  /// WorkSpaces Pools end of support</a>.
  /// </note>
  /// Stops the specified pool.
  ///
  /// You cannot stop a WorkSpace pool unless it has a running mode of
  /// <code>AutoStop</code> and a state of <code>AVAILABLE</code>,
  /// <code>IMPAIRED</code>, <code>UNHEALTHY</code>, or <code>ERROR</code>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [InvalidResourceStateException].
  /// May throw [OperationInProgressException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [poolId] :
  /// The identifier of the pool.
  Future<void> stopWorkspacesPool({
    required String poolId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.StopWorkspacesPool'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'PoolId': poolId,
      },
    );
  }

  /// Terminates the specified WorkSpaces.
  /// <important>
  /// Terminating a WorkSpace is a permanent action and cannot be undone. The
  /// user's data is destroyed. If you need to archive any user data, contact
  /// Amazon Web Services Support before terminating the WorkSpace.
  /// </important>
  /// You can terminate a WorkSpace that is in any state except
  /// <code>SUSPENDED</code>.
  ///
  /// This operation is asynchronous and returns before the WorkSpaces have been
  /// completely terminated. After a WorkSpace is terminated, the
  /// <code>TERMINATED</code> state is returned only briefly before the
  /// WorkSpace directory metadata is cleaned up, so this state is rarely
  /// returned. To confirm that a WorkSpace is terminated, check for the
  /// WorkSpace ID by using <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/api/API_DescribeWorkspaces.html">
  /// DescribeWorkSpaces</a>. If the WorkSpace ID isn't returned, then the
  /// WorkSpace has been successfully terminated.
  /// <note>
  /// Simple AD and AD Connector are made available to you free of charge to use
  /// with WorkSpaces. If there are no WorkSpaces being used with your Simple AD
  /// or AD Connector directory for 30 consecutive days, this directory will be
  /// automatically deregistered for use with Amazon WorkSpaces, and you will be
  /// charged for this directory as per the <a
  /// href="http://aws.amazon.com/directoryservice/pricing/">Directory Service
  /// pricing terms</a>.
  ///
  /// To delete empty directories, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/delete-workspaces-directory.html">
  /// Delete the Directory for Your WorkSpaces</a>. If you delete your Simple AD
  /// or AD Connector directory, you can always create a new one when you want
  /// to start using WorkSpaces again.
  /// </note>
  ///
  /// Parameter [terminateWorkspaceRequests] :
  /// The WorkSpaces to terminate. You can specify up to 25 WorkSpaces.
  Future<TerminateWorkspacesResult> terminateWorkspaces({
    required List<TerminateRequest> terminateWorkspaceRequests,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.TerminateWorkspaces'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'TerminateWorkspaceRequests': terminateWorkspaceRequests,
      },
    );

    return TerminateWorkspacesResult.fromJson(jsonResponse.body);
  }

  /// <note>
  /// End of support notice: On December 31, 2027, Amazon Web Services will end
  /// support for Amazon WorkSpaces Pools. After December 31, 2027, you will no
  /// longer be able to access the Amazon WorkSpaces Pools console or Amazon
  /// WorkSpaces Pools resources. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/wsp-pools-end-of-support.html">Amazon
  /// WorkSpaces Pools end of support</a>.
  /// </note>
  /// Terminates the specified pool.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [InvalidResourceStateException].
  /// May throw [OperationInProgressException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [poolId] :
  /// The identifier of the pool.
  Future<void> terminateWorkspacesPool({
    required String poolId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.TerminateWorkspacesPool'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'PoolId': poolId,
      },
    );
  }

  /// <note>
  /// End of support notice: On December 31, 2027, Amazon Web Services will end
  /// support for Amazon WorkSpaces Pools. After December 31, 2027, you will no
  /// longer be able to access the Amazon WorkSpaces Pools console or Amazon
  /// WorkSpaces Pools resources. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/wsp-pools-end-of-support.html">Amazon
  /// WorkSpaces Pools end of support</a>.
  /// </note>
  /// Terminates the pool session.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationInProgressException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [sessionId] :
  /// The identifier of the pool session.
  Future<void> terminateWorkspacesPoolSession({
    required String sessionId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.TerminateWorkspacesPoolSession'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'SessionId': sessionId,
      },
    );
  }

  /// Updates a Connect Customer client add-in. Use this action to update the
  /// name and endpoint URL of a Connect Customer client add-in.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [addInId] :
  /// The identifier of the client add-in to update.
  ///
  /// Parameter [resourceId] :
  /// The directory identifier for which the client add-in is configured.
  ///
  /// Parameter [name] :
  /// The name of the client add-in.
  ///
  /// Parameter [url] :
  /// The endpoint URL of the Connect Customer client add-in.
  Future<void> updateConnectClientAddIn({
    required String addInId,
    required String resourceId,
    String? name,
    String? url,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.UpdateConnectClientAddIn'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AddInId': addInId,
        'ResourceId': resourceId,
        if (name != null) 'Name': name,
        if (url != null) 'URL': url,
      },
    );
  }

  /// Shares or unshares a connection alias with one account by specifying
  /// whether that account has permission to associate the connection alias with
  /// a directory. If the association permission is granted, the connection
  /// alias is shared with that account. If the association permission is
  /// revoked, the connection alias is unshared with the account. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html">
  /// Cross-Region Redirection for Amazon WorkSpaces</a>.
  /// <note>
  /// <ul>
  /// <li>
  /// Before performing this operation, call <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/api/API_DescribeConnectionAliases.html">
  /// DescribeConnectionAliases</a> to make sure that the current state of the
  /// connection alias is <code>CREATED</code>.
  /// </li>
  /// <li>
  /// To delete a connection alias that has been shared, the shared account must
  /// first disassociate the connection alias from any directories it has been
  /// associated with. Then you must unshare the connection alias from the
  /// account it has been shared with. You can delete a connection alias only
  /// after it is no longer shared with any accounts or associated with any
  /// directories.
  /// </li>
  /// </ul> </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [InvalidResourceStateException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceAssociatedException].
  /// May throw [ResourceLimitExceededException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [aliasId] :
  /// The identifier of the connection alias that you want to update permissions
  /// for.
  ///
  /// Parameter [connectionAliasPermission] :
  /// Indicates whether to share or unshare the connection alias with the
  /// specified Amazon Web Services account.
  Future<void> updateConnectionAliasPermission({
    required String aliasId,
    required ConnectionAliasPermission connectionAliasPermission,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.UpdateConnectionAliasPermission'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AliasId': aliasId,
        'ConnectionAliasPermission': connectionAliasPermission,
      },
    );
  }

  /// Replaces the current rules of the specified IP access control group with
  /// the specified rules.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [InvalidResourceStateException].
  /// May throw [ResourceLimitExceededException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [groupId] :
  /// The identifier of the group.
  ///
  /// Parameter [userRules] :
  /// One or more rules.
  Future<void> updateRulesOfIpGroup({
    required String groupId,
    required List<IpRuleItem> userRules,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.UpdateRulesOfIpGroup'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'GroupId': groupId,
        'UserRules': userRules,
      },
    );
  }

  /// Updates a WorkSpace bundle with a new image. For more information about
  /// updating WorkSpace bundles, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/update-custom-bundle.html">
  /// Update a Custom WorkSpaces Bundle</a>.
  /// <important>
  /// Existing WorkSpaces aren't automatically updated when you update the
  /// bundle that they're based on. To update existing WorkSpaces that are based
  /// on a bundle that you've updated, you must either rebuild the WorkSpaces or
  /// delete and recreate them.
  /// </important>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ResourceUnavailableException].
  ///
  /// Parameter [bundleId] :
  /// The identifier of the bundle.
  ///
  /// Parameter [imageId] :
  /// The identifier of the image.
  Future<void> updateWorkspaceBundle({
    String? bundleId,
    String? imageId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.UpdateWorkspaceBundle'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (bundleId != null) 'BundleId': bundleId,
        if (imageId != null) 'ImageId': imageId,
      },
    );
  }

  /// Shares or unshares an image with one account in the same Amazon Web
  /// Services Region by specifying whether that account has permission to copy
  /// the image. If the copy image permission is granted, the image is shared
  /// with that account. If the copy image permission is revoked, the image is
  /// unshared with the account.
  ///
  /// After an image has been shared, the recipient account can copy the image
  /// to other Regions as needed.
  ///
  /// In the China (Ningxia) Region, you can copy images only within the same
  /// Region.
  ///
  /// In Amazon Web Services GovCloud (US), to copy images to and from other
  /// Regions, contact Amazon Web Services Support.
  ///
  /// For more information about sharing images, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/share-custom-image.html">
  /// Share or Unshare a Custom WorkSpaces Image</a>.
  /// <note>
  /// <ul>
  /// <li>
  /// To delete an image that has been shared, you must unshare the image before
  /// you delete it.
  /// </li>
  /// <li>
  /// Sharing Bring Your Own License (BYOL) images across Amazon Web Services
  /// accounts isn't supported at this time in Amazon Web Services GovCloud
  /// (US). To share BYOL images across accounts in Amazon Web Services GovCloud
  /// (US), contact Amazon Web Services Support.
  /// </li>
  /// </ul> </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ResourceUnavailableException].
  ///
  /// Parameter [allowCopyImage] :
  /// The permission to copy the image. This permission can be revoked only
  /// after an image has been shared.
  ///
  /// Parameter [imageId] :
  /// The identifier of the image.
  ///
  /// Parameter [sharedAccountId] :
  /// The identifier of the Amazon Web Services account to share or unshare the
  /// image with.
  /// <important>
  /// Before sharing the image, confirm that you are sharing to the correct
  /// Amazon Web Services account ID.
  /// </important>
  Future<void> updateWorkspaceImagePermission({
    required bool allowCopyImage,
    required String imageId,
    required String sharedAccountId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.UpdateWorkspaceImagePermission'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AllowCopyImage': allowCopyImage,
        'ImageId': imageId,
        'SharedAccountId': sharedAccountId,
      },
    );
  }

  /// <note>
  /// End of support notice: On December 31, 2027, Amazon Web Services will end
  /// support for Amazon WorkSpaces Pools. After December 31, 2027, you will no
  /// longer be able to access the Amazon WorkSpaces Pools console or Amazon
  /// WorkSpaces Pools resources. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/wsp-pools-end-of-support.html">Amazon
  /// WorkSpaces Pools end of support</a>.
  /// </note>
  /// Updates the specified pool.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InvalidParameterValuesException].
  /// May throw [InvalidResourceStateException].
  /// May throw [OperationInProgressException].
  /// May throw [OperationNotSupportedException].
  /// May throw [ResourceLimitExceededException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [poolId] :
  /// The identifier of the specified pool to update.
  ///
  /// Parameter [applicationSettings] :
  /// The persistent application settings for users in the pool.
  ///
  /// Parameter [bundleId] :
  /// The identifier of the bundle.
  ///
  /// Parameter [capacity] :
  /// The desired capacity for the pool.
  ///
  /// Parameter [description] :
  /// Describes the specified pool to update.
  ///
  /// Parameter [directoryId] :
  /// The identifier of the directory.
  ///
  /// Parameter [runningMode] :
  /// The desired running mode for the pool. The running mode can only be
  /// updated when the pool is in a stopped state.
  ///
  /// Parameter [timeoutSettings] :
  /// Indicates the timeout settings of the specified pool.
  Future<UpdateWorkspacesPoolResult> updateWorkspacesPool({
    required String poolId,
    ApplicationSettingsRequest? applicationSettings,
    String? bundleId,
    Capacity? capacity,
    String? description,
    String? directoryId,
    PoolsRunningMode? runningMode,
    TimeoutSettings? timeoutSettings,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'WorkspacesService.UpdateWorkspacesPool'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'PoolId': poolId,
        if (applicationSettings != null)
          'ApplicationSettings': applicationSettings,
        if (bundleId != null) 'BundleId': bundleId,
        if (capacity != null) 'Capacity': capacity,
        if (description != null) 'Description': description,
        if (directoryId != null) 'DirectoryId': directoryId,
        if (runningMode != null) 'RunningMode': runningMode.value,
        if (timeoutSettings != null) 'TimeoutSettings': timeoutSettings,
      },
    );

    return UpdateWorkspacesPoolResult.fromJson(jsonResponse.body);
  }
}

/// @nodoc
class AcceptAccountLinkInvitationResult {
  /// Information about the account link.
  final AccountLink? accountLink;

  AcceptAccountLinkInvitationResult({
    this.accountLink,
  });

  factory AcceptAccountLinkInvitationResult.fromJson(
      Map<String, dynamic> json) {
    return AcceptAccountLinkInvitationResult(
      accountLink: json['AccountLink'] != null
          ? AccountLink.fromJson(json['AccountLink'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final accountLink = this.accountLink;
    return {
      if (accountLink != null) 'AccountLink': accountLink,
    };
  }
}

/// @nodoc
class AssociateConnectionAliasResult {
  /// The identifier of the connection alias association. You use the connection
  /// identifier in the DNS TXT record when you're configuring your DNS routing
  /// policies.
  final String? connectionIdentifier;

  AssociateConnectionAliasResult({
    this.connectionIdentifier,
  });

  factory AssociateConnectionAliasResult.fromJson(Map<String, dynamic> json) {
    return AssociateConnectionAliasResult(
      connectionIdentifier: json['ConnectionIdentifier'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final connectionIdentifier = this.connectionIdentifier;
    return {
      if (connectionIdentifier != null)
        'ConnectionIdentifier': connectionIdentifier,
    };
  }
}

/// @nodoc
class AssociateIpGroupsResult {
  AssociateIpGroupsResult();

  factory AssociateIpGroupsResult.fromJson(Map<String, dynamic> _) {
    return AssociateIpGroupsResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class AssociateWorkspaceApplicationResult {
  /// Information about the association between the specified WorkSpace and the
  /// specified application.
  final WorkspaceResourceAssociation? association;

  AssociateWorkspaceApplicationResult({
    this.association,
  });

  factory AssociateWorkspaceApplicationResult.fromJson(
      Map<String, dynamic> json) {
    return AssociateWorkspaceApplicationResult(
      association: json['Association'] != null
          ? WorkspaceResourceAssociation.fromJson(
              json['Association'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final association = this.association;
    return {
      if (association != null) 'Association': association,
    };
  }
}

/// @nodoc
class AuthorizeIpRulesResult {
  AuthorizeIpRulesResult();

  factory AuthorizeIpRulesResult.fromJson(Map<String, dynamic> _) {
    return AuthorizeIpRulesResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class CopyWorkspaceImageResult {
  /// The identifier of the image.
  final String? imageId;

  CopyWorkspaceImageResult({
    this.imageId,
  });

  factory CopyWorkspaceImageResult.fromJson(Map<String, dynamic> json) {
    return CopyWorkspaceImageResult(
      imageId: json['ImageId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final imageId = this.imageId;
    return {
      if (imageId != null) 'ImageId': imageId,
    };
  }
}

/// @nodoc
class CreateAccountLinkInvitationResult {
  /// Information about the account link.
  final AccountLink? accountLink;

  CreateAccountLinkInvitationResult({
    this.accountLink,
  });

  factory CreateAccountLinkInvitationResult.fromJson(
      Map<String, dynamic> json) {
    return CreateAccountLinkInvitationResult(
      accountLink: json['AccountLink'] != null
          ? AccountLink.fromJson(json['AccountLink'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final accountLink = this.accountLink;
    return {
      if (accountLink != null) 'AccountLink': accountLink,
    };
  }
}

/// @nodoc
class CreateConnectClientAddInResult {
  /// The client add-in identifier.
  final String? addInId;

  CreateConnectClientAddInResult({
    this.addInId,
  });

  factory CreateConnectClientAddInResult.fromJson(Map<String, dynamic> json) {
    return CreateConnectClientAddInResult(
      addInId: json['AddInId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final addInId = this.addInId;
    return {
      if (addInId != null) 'AddInId': addInId,
    };
  }
}

/// @nodoc
class CreateConnectionAliasResult {
  /// The identifier of the connection alias.
  final String? aliasId;

  CreateConnectionAliasResult({
    this.aliasId,
  });

  factory CreateConnectionAliasResult.fromJson(Map<String, dynamic> json) {
    return CreateConnectionAliasResult(
      aliasId: json['AliasId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final aliasId = this.aliasId;
    return {
      if (aliasId != null) 'AliasId': aliasId,
    };
  }
}

/// @nodoc
class CreateIpGroupResult {
  /// The identifier of the group.
  final String? groupId;

  CreateIpGroupResult({
    this.groupId,
  });

  factory CreateIpGroupResult.fromJson(Map<String, dynamic> json) {
    return CreateIpGroupResult(
      groupId: json['GroupId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final groupId = this.groupId;
    return {
      if (groupId != null) 'GroupId': groupId,
    };
  }
}

/// @nodoc
class CreateStandbyWorkspacesResult {
  /// Information about the standby WorkSpace that could not be created.
  final List<FailedCreateStandbyWorkspacesRequest>? failedStandbyRequests;

  /// Information about the standby WorkSpace that was created.
  final List<PendingCreateStandbyWorkspacesRequest>? pendingStandbyRequests;

  CreateStandbyWorkspacesResult({
    this.failedStandbyRequests,
    this.pendingStandbyRequests,
  });

  factory CreateStandbyWorkspacesResult.fromJson(Map<String, dynamic> json) {
    return CreateStandbyWorkspacesResult(
      failedStandbyRequests: (json['FailedStandbyRequests'] as List?)
          ?.nonNulls
          .map((e) => FailedCreateStandbyWorkspacesRequest.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      pendingStandbyRequests: (json['PendingStandbyRequests'] as List?)
          ?.nonNulls
          .map((e) => PendingCreateStandbyWorkspacesRequest.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final failedStandbyRequests = this.failedStandbyRequests;
    final pendingStandbyRequests = this.pendingStandbyRequests;
    return {
      if (failedStandbyRequests != null)
        'FailedStandbyRequests': failedStandbyRequests,
      if (pendingStandbyRequests != null)
        'PendingStandbyRequests': pendingStandbyRequests,
    };
  }
}

/// @nodoc
class CreateTagsResult {
  CreateTagsResult();

  factory CreateTagsResult.fromJson(Map<String, dynamic> _) {
    return CreateTagsResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class CreateUpdatedWorkspaceImageResult {
  /// The identifier of the new updated WorkSpace image.
  final String? imageId;

  CreateUpdatedWorkspaceImageResult({
    this.imageId,
  });

  factory CreateUpdatedWorkspaceImageResult.fromJson(
      Map<String, dynamic> json) {
    return CreateUpdatedWorkspaceImageResult(
      imageId: json['ImageId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final imageId = this.imageId;
    return {
      if (imageId != null) 'ImageId': imageId,
    };
  }
}

/// @nodoc
class CreateWorkspaceBundleResult {
  final WorkspaceBundle? workspaceBundle;

  CreateWorkspaceBundleResult({
    this.workspaceBundle,
  });

  factory CreateWorkspaceBundleResult.fromJson(Map<String, dynamic> json) {
    return CreateWorkspaceBundleResult(
      workspaceBundle: json['WorkspaceBundle'] != null
          ? WorkspaceBundle.fromJson(
              json['WorkspaceBundle'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final workspaceBundle = this.workspaceBundle;
    return {
      if (workspaceBundle != null) 'WorkspaceBundle': workspaceBundle,
    };
  }
}

/// @nodoc
class CreateWorkspaceImageResult {
  /// The date when the image was created.
  final DateTime? created;

  /// The description of the image.
  final String? description;

  /// The identifier of the new WorkSpace image.
  final String? imageId;

  /// The name of the image.
  final String? name;

  /// The operating system that the image is running.
  final OperatingSystem? operatingSystem;

  /// The identifier of the Amazon Web Services account that owns the image.
  final String? ownerAccountId;

  /// Specifies whether the image is running on dedicated hardware. When Bring
  /// Your Own License (BYOL) is enabled, this value is set to DEDICATED. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/byol-windows-images.htm">
  /// Bring Your Own Windows Desktop Images.</a>.
  final WorkspaceImageRequiredTenancy? requiredTenancy;

  /// The availability status of the image.
  final WorkspaceImageState? state;

  CreateWorkspaceImageResult({
    this.created,
    this.description,
    this.imageId,
    this.name,
    this.operatingSystem,
    this.ownerAccountId,
    this.requiredTenancy,
    this.state,
  });

  factory CreateWorkspaceImageResult.fromJson(Map<String, dynamic> json) {
    return CreateWorkspaceImageResult(
      created: timeStampFromJson(json['Created']),
      description: json['Description'] as String?,
      imageId: json['ImageId'] as String?,
      name: json['Name'] as String?,
      operatingSystem: json['OperatingSystem'] != null
          ? OperatingSystem.fromJson(
              json['OperatingSystem'] as Map<String, dynamic>)
          : null,
      ownerAccountId: json['OwnerAccountId'] as String?,
      requiredTenancy: (json['RequiredTenancy'] as String?)
          ?.let(WorkspaceImageRequiredTenancy.fromString),
      state: (json['State'] as String?)?.let(WorkspaceImageState.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final created = this.created;
    final description = this.description;
    final imageId = this.imageId;
    final name = this.name;
    final operatingSystem = this.operatingSystem;
    final ownerAccountId = this.ownerAccountId;
    final requiredTenancy = this.requiredTenancy;
    final state = this.state;
    return {
      if (created != null) 'Created': unixTimestampToJson(created),
      if (description != null) 'Description': description,
      if (imageId != null) 'ImageId': imageId,
      if (name != null) 'Name': name,
      if (operatingSystem != null) 'OperatingSystem': operatingSystem,
      if (ownerAccountId != null) 'OwnerAccountId': ownerAccountId,
      if (requiredTenancy != null) 'RequiredTenancy': requiredTenancy.value,
      if (state != null) 'State': state.value,
    };
  }
}

/// @nodoc
class CreateWorkspacesResult {
  /// Information about the WorkSpaces that could not be created.
  final List<FailedCreateWorkspaceRequest>? failedRequests;

  /// Information about the WorkSpaces that were created.
  ///
  /// Because this operation is asynchronous, the identifier returned is not
  /// immediately available for use with other operations. For example, if you
  /// call <a>DescribeWorkspaces</a> before the WorkSpace is created, the
  /// information returned can be incomplete.
  final List<Workspace>? pendingRequests;

  CreateWorkspacesResult({
    this.failedRequests,
    this.pendingRequests,
  });

  factory CreateWorkspacesResult.fromJson(Map<String, dynamic> json) {
    return CreateWorkspacesResult(
      failedRequests: (json['FailedRequests'] as List?)
          ?.nonNulls
          .map((e) =>
              FailedCreateWorkspaceRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      pendingRequests: (json['PendingRequests'] as List?)
          ?.nonNulls
          .map((e) => Workspace.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final failedRequests = this.failedRequests;
    final pendingRequests = this.pendingRequests;
    return {
      if (failedRequests != null) 'FailedRequests': failedRequests,
      if (pendingRequests != null) 'PendingRequests': pendingRequests,
    };
  }
}

/// @nodoc
class CreateWorkspacesPoolResult {
  /// Indicates the pool to create.
  final WorkspacesPool? workspacesPool;

  CreateWorkspacesPoolResult({
    this.workspacesPool,
  });

  factory CreateWorkspacesPoolResult.fromJson(Map<String, dynamic> json) {
    return CreateWorkspacesPoolResult(
      workspacesPool: json['WorkspacesPool'] != null
          ? WorkspacesPool.fromJson(
              json['WorkspacesPool'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final workspacesPool = this.workspacesPool;
    return {
      if (workspacesPool != null) 'WorkspacesPool': workspacesPool,
    };
  }
}

/// @nodoc
class DeleteAccountLinkInvitationResult {
  /// Information about the account link.
  final AccountLink? accountLink;

  DeleteAccountLinkInvitationResult({
    this.accountLink,
  });

  factory DeleteAccountLinkInvitationResult.fromJson(
      Map<String, dynamic> json) {
    return DeleteAccountLinkInvitationResult(
      accountLink: json['AccountLink'] != null
          ? AccountLink.fromJson(json['AccountLink'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final accountLink = this.accountLink;
    return {
      if (accountLink != null) 'AccountLink': accountLink,
    };
  }
}

/// @nodoc
class DeleteClientBrandingResult {
  DeleteClientBrandingResult();

  factory DeleteClientBrandingResult.fromJson(Map<String, dynamic> _) {
    return DeleteClientBrandingResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteConnectClientAddInResult {
  DeleteConnectClientAddInResult();

  factory DeleteConnectClientAddInResult.fromJson(Map<String, dynamic> _) {
    return DeleteConnectClientAddInResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteConnectionAliasResult {
  DeleteConnectionAliasResult();

  factory DeleteConnectionAliasResult.fromJson(Map<String, dynamic> _) {
    return DeleteConnectionAliasResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteIpGroupResult {
  DeleteIpGroupResult();

  factory DeleteIpGroupResult.fromJson(Map<String, dynamic> _) {
    return DeleteIpGroupResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteTagsResult {
  DeleteTagsResult();

  factory DeleteTagsResult.fromJson(Map<String, dynamic> _) {
    return DeleteTagsResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteWorkspaceBundleResult {
  DeleteWorkspaceBundleResult();

  factory DeleteWorkspaceBundleResult.fromJson(Map<String, dynamic> _) {
    return DeleteWorkspaceBundleResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteWorkspaceImageResult {
  DeleteWorkspaceImageResult();

  factory DeleteWorkspaceImageResult.fromJson(Map<String, dynamic> _) {
    return DeleteWorkspaceImageResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeployWorkspaceApplicationsResult {
  /// The list of deployed associations and information about them.
  final WorkSpaceApplicationDeployment? deployment;

  DeployWorkspaceApplicationsResult({
    this.deployment,
  });

  factory DeployWorkspaceApplicationsResult.fromJson(
      Map<String, dynamic> json) {
    return DeployWorkspaceApplicationsResult(
      deployment: json['Deployment'] != null
          ? WorkSpaceApplicationDeployment.fromJson(
              json['Deployment'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final deployment = this.deployment;
    return {
      if (deployment != null) 'Deployment': deployment,
    };
  }
}

/// @nodoc
class DeregisterWorkspaceDirectoryResult {
  DeregisterWorkspaceDirectoryResult();

  factory DeregisterWorkspaceDirectoryResult.fromJson(Map<String, dynamic> _) {
    return DeregisterWorkspaceDirectoryResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DescribeAccountResult {
  /// The type of linked account.
  final DedicatedTenancyAccountType? dedicatedTenancyAccountType;

  /// The IP address range, specified as an IPv4 CIDR block, used for the
  /// management network interface.
  ///
  /// The management network interface is connected to a secure Amazon WorkSpaces
  /// management network. It is used for interactive streaming of the WorkSpace
  /// desktop to Amazon WorkSpaces clients, and to allow Amazon WorkSpaces to
  /// manage the WorkSpace.
  final String? dedicatedTenancyManagementCidrRange;

  /// The status of BYOL (whether BYOL is enabled or disabled).
  final DedicatedTenancySupportResultEnum? dedicatedTenancySupport;

  /// The text message to describe the status of BYOL.
  final String? message;

  DescribeAccountResult({
    this.dedicatedTenancyAccountType,
    this.dedicatedTenancyManagementCidrRange,
    this.dedicatedTenancySupport,
    this.message,
  });

  factory DescribeAccountResult.fromJson(Map<String, dynamic> json) {
    return DescribeAccountResult(
      dedicatedTenancyAccountType:
          (json['DedicatedTenancyAccountType'] as String?)
              ?.let(DedicatedTenancyAccountType.fromString),
      dedicatedTenancyManagementCidrRange:
          json['DedicatedTenancyManagementCidrRange'] as String?,
      dedicatedTenancySupport: (json['DedicatedTenancySupport'] as String?)
          ?.let(DedicatedTenancySupportResultEnum.fromString),
      message: json['Message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dedicatedTenancyAccountType = this.dedicatedTenancyAccountType;
    final dedicatedTenancyManagementCidrRange =
        this.dedicatedTenancyManagementCidrRange;
    final dedicatedTenancySupport = this.dedicatedTenancySupport;
    final message = this.message;
    return {
      if (dedicatedTenancyAccountType != null)
        'DedicatedTenancyAccountType': dedicatedTenancyAccountType.value,
      if (dedicatedTenancyManagementCidrRange != null)
        'DedicatedTenancyManagementCidrRange':
            dedicatedTenancyManagementCidrRange,
      if (dedicatedTenancySupport != null)
        'DedicatedTenancySupport': dedicatedTenancySupport.value,
      if (message != null) 'Message': message,
    };
  }
}

/// @nodoc
class DescribeAccountModificationsResult {
  /// The list of modifications to the configuration of BYOL.
  final List<AccountModification>? accountModifications;

  /// The token to use to retrieve the next page of results. This value is null
  /// when there are no more results to return.
  final String? nextToken;

  DescribeAccountModificationsResult({
    this.accountModifications,
    this.nextToken,
  });

  factory DescribeAccountModificationsResult.fromJson(
      Map<String, dynamic> json) {
    return DescribeAccountModificationsResult(
      accountModifications: (json['AccountModifications'] as List?)
          ?.nonNulls
          .map((e) => AccountModification.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accountModifications = this.accountModifications;
    final nextToken = this.nextToken;
    return {
      if (accountModifications != null)
        'AccountModifications': accountModifications,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeApplicationAssociationsResult {
  /// List of associations and information about them.
  final List<ApplicationResourceAssociation>? associations;

  /// If you received a <code>NextToken</code> from a previous call that was
  /// paginated, provide this token to receive the next set of results.
  final String? nextToken;

  DescribeApplicationAssociationsResult({
    this.associations,
    this.nextToken,
  });

  factory DescribeApplicationAssociationsResult.fromJson(
      Map<String, dynamic> json) {
    return DescribeApplicationAssociationsResult(
      associations: (json['Associations'] as List?)
          ?.nonNulls
          .map((e) => ApplicationResourceAssociation.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final associations = this.associations;
    final nextToken = this.nextToken;
    return {
      if (associations != null) 'Associations': associations,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeApplicationsResult {
  /// List of information about the specified applications.
  final List<WorkSpaceApplication>? applications;

  /// If you received a <code>NextToken</code> from a previous call that was
  /// paginated, provide this token to receive the next set of results.
  final String? nextToken;

  DescribeApplicationsResult({
    this.applications,
    this.nextToken,
  });

  factory DescribeApplicationsResult.fromJson(Map<String, dynamic> json) {
    return DescribeApplicationsResult(
      applications: (json['Applications'] as List?)
          ?.nonNulls
          .map((e) => WorkSpaceApplication.fromJson(e as Map<String, dynamic>))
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
class DescribeBundleAssociationsResult {
  /// List of information about the specified associations.
  final List<BundleResourceAssociation>? associations;

  DescribeBundleAssociationsResult({
    this.associations,
  });

  factory DescribeBundleAssociationsResult.fromJson(Map<String, dynamic> json) {
    return DescribeBundleAssociationsResult(
      associations: (json['Associations'] as List?)
          ?.nonNulls
          .map((e) =>
              BundleResourceAssociation.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final associations = this.associations;
    return {
      if (associations != null) 'Associations': associations,
    };
  }
}

/// @nodoc
class DescribeClientBrandingResult {
  /// The branding information for Android devices.
  final DefaultClientBrandingAttributes? deviceTypeAndroid;

  /// The branding information for iOS devices.
  final IosClientBrandingAttributes? deviceTypeIos;

  /// The branding information for Linux devices.
  final DefaultClientBrandingAttributes? deviceTypeLinux;

  /// The branding information for macOS devices.
  final DefaultClientBrandingAttributes? deviceTypeOsx;

  /// The branding information for Web access.
  final DefaultClientBrandingAttributes? deviceTypeWeb;

  /// The branding information for Windows devices.
  final DefaultClientBrandingAttributes? deviceTypeWindows;

  DescribeClientBrandingResult({
    this.deviceTypeAndroid,
    this.deviceTypeIos,
    this.deviceTypeLinux,
    this.deviceTypeOsx,
    this.deviceTypeWeb,
    this.deviceTypeWindows,
  });

  factory DescribeClientBrandingResult.fromJson(Map<String, dynamic> json) {
    return DescribeClientBrandingResult(
      deviceTypeAndroid: json['DeviceTypeAndroid'] != null
          ? DefaultClientBrandingAttributes.fromJson(
              json['DeviceTypeAndroid'] as Map<String, dynamic>)
          : null,
      deviceTypeIos: json['DeviceTypeIos'] != null
          ? IosClientBrandingAttributes.fromJson(
              json['DeviceTypeIos'] as Map<String, dynamic>)
          : null,
      deviceTypeLinux: json['DeviceTypeLinux'] != null
          ? DefaultClientBrandingAttributes.fromJson(
              json['DeviceTypeLinux'] as Map<String, dynamic>)
          : null,
      deviceTypeOsx: json['DeviceTypeOsx'] != null
          ? DefaultClientBrandingAttributes.fromJson(
              json['DeviceTypeOsx'] as Map<String, dynamic>)
          : null,
      deviceTypeWeb: json['DeviceTypeWeb'] != null
          ? DefaultClientBrandingAttributes.fromJson(
              json['DeviceTypeWeb'] as Map<String, dynamic>)
          : null,
      deviceTypeWindows: json['DeviceTypeWindows'] != null
          ? DefaultClientBrandingAttributes.fromJson(
              json['DeviceTypeWindows'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final deviceTypeAndroid = this.deviceTypeAndroid;
    final deviceTypeIos = this.deviceTypeIos;
    final deviceTypeLinux = this.deviceTypeLinux;
    final deviceTypeOsx = this.deviceTypeOsx;
    final deviceTypeWeb = this.deviceTypeWeb;
    final deviceTypeWindows = this.deviceTypeWindows;
    return {
      if (deviceTypeAndroid != null) 'DeviceTypeAndroid': deviceTypeAndroid,
      if (deviceTypeIos != null) 'DeviceTypeIos': deviceTypeIos,
      if (deviceTypeLinux != null) 'DeviceTypeLinux': deviceTypeLinux,
      if (deviceTypeOsx != null) 'DeviceTypeOsx': deviceTypeOsx,
      if (deviceTypeWeb != null) 'DeviceTypeWeb': deviceTypeWeb,
      if (deviceTypeWindows != null) 'DeviceTypeWindows': deviceTypeWindows,
    };
  }
}

/// @nodoc
class DescribeClientPropertiesResult {
  /// Information about the specified Amazon WorkSpaces clients.
  final List<ClientPropertiesResult>? clientPropertiesList;

  DescribeClientPropertiesResult({
    this.clientPropertiesList,
  });

  factory DescribeClientPropertiesResult.fromJson(Map<String, dynamic> json) {
    return DescribeClientPropertiesResult(
      clientPropertiesList: (json['ClientPropertiesList'] as List?)
          ?.nonNulls
          .map(
              (e) => ClientPropertiesResult.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final clientPropertiesList = this.clientPropertiesList;
    return {
      if (clientPropertiesList != null)
        'ClientPropertiesList': clientPropertiesList,
    };
  }
}

/// @nodoc
class DescribeConnectClientAddInsResult {
  /// Information about client add-ins.
  final List<ConnectClientAddIn>? addIns;

  /// The token to use to retrieve the next page of results. This value is null
  /// when there are no more results to return.
  final String? nextToken;

  DescribeConnectClientAddInsResult({
    this.addIns,
    this.nextToken,
  });

  factory DescribeConnectClientAddInsResult.fromJson(
      Map<String, dynamic> json) {
    return DescribeConnectClientAddInsResult(
      addIns: (json['AddIns'] as List?)
          ?.nonNulls
          .map((e) => ConnectClientAddIn.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final addIns = this.addIns;
    final nextToken = this.nextToken;
    return {
      if (addIns != null) 'AddIns': addIns,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeConnectionAliasesResult {
  /// Information about the specified connection aliases.
  final List<ConnectionAlias>? connectionAliases;

  /// The token to use to retrieve the next page of results. This value is null
  /// when there are no more results to return.
  final String? nextToken;

  DescribeConnectionAliasesResult({
    this.connectionAliases,
    this.nextToken,
  });

  factory DescribeConnectionAliasesResult.fromJson(Map<String, dynamic> json) {
    return DescribeConnectionAliasesResult(
      connectionAliases: (json['ConnectionAliases'] as List?)
          ?.nonNulls
          .map((e) => ConnectionAlias.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final connectionAliases = this.connectionAliases;
    final nextToken = this.nextToken;
    return {
      if (connectionAliases != null) 'ConnectionAliases': connectionAliases,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeConnectionAliasPermissionsResult {
  /// The identifier of the connection alias.
  final String? aliasId;

  /// The permissions associated with a connection alias.
  final List<ConnectionAliasPermission>? connectionAliasPermissions;

  /// The token to use to retrieve the next page of results. This value is null
  /// when there are no more results to return.
  final String? nextToken;

  DescribeConnectionAliasPermissionsResult({
    this.aliasId,
    this.connectionAliasPermissions,
    this.nextToken,
  });

  factory DescribeConnectionAliasPermissionsResult.fromJson(
      Map<String, dynamic> json) {
    return DescribeConnectionAliasPermissionsResult(
      aliasId: json['AliasId'] as String?,
      connectionAliasPermissions: (json['ConnectionAliasPermissions'] as List?)
          ?.nonNulls
          .map((e) =>
              ConnectionAliasPermission.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final aliasId = this.aliasId;
    final connectionAliasPermissions = this.connectionAliasPermissions;
    final nextToken = this.nextToken;
    return {
      if (aliasId != null) 'AliasId': aliasId,
      if (connectionAliasPermissions != null)
        'ConnectionAliasPermissions': connectionAliasPermissions,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeCustomWorkspaceImageImportResult {
  /// The timestamp when the WorkSpace image import was created.
  final DateTime? created;

  /// Describes in-depth details about the error. These details include the
  /// possible causes of the error and troubleshooting information.
  final List<CustomWorkspaceImageImportErrorDetails>? errorDetails;

  /// The image builder instance ID of the WorkSpace image.
  final String? imageBuilderInstanceId;

  /// The identifier of the WorkSpace image.
  final String? imageId;

  /// Describes the image import source.
  final ImageSourceIdentifier? imageSource;

  /// The infrastructure configuration ARN that specifies how the WorkSpace image
  /// is built.
  final String? infrastructureConfigurationArn;

  /// The timestamp when the WorkSpace image import was last updated.
  final DateTime? lastUpdatedTime;

  /// The estimated progress percentage of the WorkSpace image import workflow.
  final int? progressPercentage;

  /// The state of the WorkSpace image.
  final CustomWorkspaceImageImportState? state;

  /// The state message of the WorkSpace image import workflow.
  final String? stateMessage;

  DescribeCustomWorkspaceImageImportResult({
    this.created,
    this.errorDetails,
    this.imageBuilderInstanceId,
    this.imageId,
    this.imageSource,
    this.infrastructureConfigurationArn,
    this.lastUpdatedTime,
    this.progressPercentage,
    this.state,
    this.stateMessage,
  });

  factory DescribeCustomWorkspaceImageImportResult.fromJson(
      Map<String, dynamic> json) {
    return DescribeCustomWorkspaceImageImportResult(
      created: timeStampFromJson(json['Created']),
      errorDetails: (json['ErrorDetails'] as List?)
          ?.nonNulls
          .map((e) => CustomWorkspaceImageImportErrorDetails.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      imageBuilderInstanceId: json['ImageBuilderInstanceId'] as String?,
      imageId: json['ImageId'] as String?,
      imageSource: json['ImageSource'] != null
          ? ImageSourceIdentifier.fromJson(
              json['ImageSource'] as Map<String, dynamic>)
          : null,
      infrastructureConfigurationArn:
          json['InfrastructureConfigurationArn'] as String?,
      lastUpdatedTime: timeStampFromJson(json['LastUpdatedTime']),
      progressPercentage: json['ProgressPercentage'] as int?,
      state: (json['State'] as String?)
          ?.let(CustomWorkspaceImageImportState.fromString),
      stateMessage: json['StateMessage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final created = this.created;
    final errorDetails = this.errorDetails;
    final imageBuilderInstanceId = this.imageBuilderInstanceId;
    final imageId = this.imageId;
    final imageSource = this.imageSource;
    final infrastructureConfigurationArn = this.infrastructureConfigurationArn;
    final lastUpdatedTime = this.lastUpdatedTime;
    final progressPercentage = this.progressPercentage;
    final state = this.state;
    final stateMessage = this.stateMessage;
    return {
      if (created != null) 'Created': unixTimestampToJson(created),
      if (errorDetails != null) 'ErrorDetails': errorDetails,
      if (imageBuilderInstanceId != null)
        'ImageBuilderInstanceId': imageBuilderInstanceId,
      if (imageId != null) 'ImageId': imageId,
      if (imageSource != null) 'ImageSource': imageSource,
      if (infrastructureConfigurationArn != null)
        'InfrastructureConfigurationArn': infrastructureConfigurationArn,
      if (lastUpdatedTime != null)
        'LastUpdatedTime': unixTimestampToJson(lastUpdatedTime),
      if (progressPercentage != null) 'ProgressPercentage': progressPercentage,
      if (state != null) 'State': state.value,
      if (stateMessage != null) 'StateMessage': stateMessage,
    };
  }
}

/// @nodoc
class DescribeImageAssociationsResult {
  /// List of information about the specified associations.
  final List<ImageResourceAssociation>? associations;

  DescribeImageAssociationsResult({
    this.associations,
  });

  factory DescribeImageAssociationsResult.fromJson(Map<String, dynamic> json) {
    return DescribeImageAssociationsResult(
      associations: (json['Associations'] as List?)
          ?.nonNulls
          .map((e) =>
              ImageResourceAssociation.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final associations = this.associations;
    return {
      if (associations != null) 'Associations': associations,
    };
  }
}

/// @nodoc
class DescribeIpGroupsResult {
  /// The token to use to retrieve the next page of results. This value is null
  /// when there are no more results to return.
  final String? nextToken;

  /// Information about the IP access control groups.
  final List<WorkspacesIpGroup>? result;

  DescribeIpGroupsResult({
    this.nextToken,
    this.result,
  });

  factory DescribeIpGroupsResult.fromJson(Map<String, dynamic> json) {
    return DescribeIpGroupsResult(
      nextToken: json['NextToken'] as String?,
      result: (json['Result'] as List?)
          ?.nonNulls
          .map((e) => WorkspacesIpGroup.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final result = this.result;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (result != null) 'Result': result,
    };
  }
}

/// @nodoc
class DescribeTagsResult {
  /// The tags.
  final List<Tag>? tagList;

  DescribeTagsResult({
    this.tagList,
  });

  factory DescribeTagsResult.fromJson(Map<String, dynamic> json) {
    return DescribeTagsResult(
      tagList: (json['TagList'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final tagList = this.tagList;
    return {
      if (tagList != null) 'TagList': tagList,
    };
  }
}

/// @nodoc
class DescribeWorkspaceAssociationsResult {
  /// List of information about the specified associations.
  final List<WorkspaceResourceAssociation>? associations;

  DescribeWorkspaceAssociationsResult({
    this.associations,
  });

  factory DescribeWorkspaceAssociationsResult.fromJson(
      Map<String, dynamic> json) {
    return DescribeWorkspaceAssociationsResult(
      associations: (json['Associations'] as List?)
          ?.nonNulls
          .map((e) =>
              WorkspaceResourceAssociation.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final associations = this.associations;
    return {
      if (associations != null) 'Associations': associations,
    };
  }
}

/// @nodoc
class DescribeWorkspaceBundlesResult {
  /// Information about the bundles.
  final List<WorkspaceBundle>? bundles;

  /// The token to use to retrieve the next page of results. This value is null
  /// when there are no more results to return. This token is valid for one day
  /// and must be used within that time frame.
  final String? nextToken;

  DescribeWorkspaceBundlesResult({
    this.bundles,
    this.nextToken,
  });

  factory DescribeWorkspaceBundlesResult.fromJson(Map<String, dynamic> json) {
    return DescribeWorkspaceBundlesResult(
      bundles: (json['Bundles'] as List?)
          ?.nonNulls
          .map((e) => WorkspaceBundle.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final bundles = this.bundles;
    final nextToken = this.nextToken;
    return {
      if (bundles != null) 'Bundles': bundles,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeWorkspaceDirectoriesResult {
  /// Information about the directories.
  final List<WorkspaceDirectory>? directories;

  /// The token to use to retrieve the next page of results. This value is null
  /// when there are no more results to return.
  final String? nextToken;

  DescribeWorkspaceDirectoriesResult({
    this.directories,
    this.nextToken,
  });

  factory DescribeWorkspaceDirectoriesResult.fromJson(
      Map<String, dynamic> json) {
    return DescribeWorkspaceDirectoriesResult(
      directories: (json['Directories'] as List?)
          ?.nonNulls
          .map((e) => WorkspaceDirectory.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final directories = this.directories;
    final nextToken = this.nextToken;
    return {
      if (directories != null) 'Directories': directories,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeWorkspaceImagePermissionsResult {
  /// The identifier of the image.
  final String? imageId;

  /// The identifiers of the Amazon Web Services accounts that the image has been
  /// shared with.
  final List<ImagePermission>? imagePermissions;

  /// The token to use to retrieve the next page of results. This value is null
  /// when there are no more results to return.
  final String? nextToken;

  DescribeWorkspaceImagePermissionsResult({
    this.imageId,
    this.imagePermissions,
    this.nextToken,
  });

  factory DescribeWorkspaceImagePermissionsResult.fromJson(
      Map<String, dynamic> json) {
    return DescribeWorkspaceImagePermissionsResult(
      imageId: json['ImageId'] as String?,
      imagePermissions: (json['ImagePermissions'] as List?)
          ?.nonNulls
          .map((e) => ImagePermission.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final imageId = this.imageId;
    final imagePermissions = this.imagePermissions;
    final nextToken = this.nextToken;
    return {
      if (imageId != null) 'ImageId': imageId,
      if (imagePermissions != null) 'ImagePermissions': imagePermissions,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeWorkspaceImagesResult {
  /// Information about the images.
  final List<WorkspaceImage>? images;

  /// The token to use to retrieve the next page of results. This value is null
  /// when there are no more results to return.
  final String? nextToken;

  DescribeWorkspaceImagesResult({
    this.images,
    this.nextToken,
  });

  factory DescribeWorkspaceImagesResult.fromJson(Map<String, dynamic> json) {
    return DescribeWorkspaceImagesResult(
      images: (json['Images'] as List?)
          ?.nonNulls
          .map((e) => WorkspaceImage.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final images = this.images;
    final nextToken = this.nextToken;
    return {
      if (images != null) 'Images': images,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeWorkspacesResult {
  /// The token to use to retrieve the next page of results. This value is null
  /// when there are no more results to return.
  final String? nextToken;

  /// Information about the WorkSpaces.
  ///
  /// Because <a>CreateWorkspaces</a> is an asynchronous operation, some of the
  /// returned information could be incomplete.
  final List<Workspace>? workspaces;

  DescribeWorkspacesResult({
    this.nextToken,
    this.workspaces,
  });

  factory DescribeWorkspacesResult.fromJson(Map<String, dynamic> json) {
    return DescribeWorkspacesResult(
      nextToken: json['NextToken'] as String?,
      workspaces: (json['Workspaces'] as List?)
          ?.nonNulls
          .map((e) => Workspace.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final workspaces = this.workspaces;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (workspaces != null) 'Workspaces': workspaces,
    };
  }
}

/// @nodoc
class DescribeWorkspacesConnectionStatusResult {
  /// The token to use to retrieve the next page of results. This value is null
  /// when there are no more results to return.
  final String? nextToken;

  /// Information about the connection status of the WorkSpace.
  final List<WorkspaceConnectionStatus>? workspacesConnectionStatus;

  DescribeWorkspacesConnectionStatusResult({
    this.nextToken,
    this.workspacesConnectionStatus,
  });

  factory DescribeWorkspacesConnectionStatusResult.fromJson(
      Map<String, dynamic> json) {
    return DescribeWorkspacesConnectionStatusResult(
      nextToken: json['NextToken'] as String?,
      workspacesConnectionStatus: (json['WorkspacesConnectionStatus'] as List?)
          ?.nonNulls
          .map((e) =>
              WorkspaceConnectionStatus.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final workspacesConnectionStatus = this.workspacesConnectionStatus;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (workspacesConnectionStatus != null)
        'WorkspacesConnectionStatus': workspacesConnectionStatus,
    };
  }
}

/// @nodoc
class DescribeWorkspaceSnapshotsResult {
  /// Information about the snapshots that can be used to rebuild a WorkSpace.
  /// These snapshots include the user volume.
  final List<Snapshot>? rebuildSnapshots;

  /// Information about the snapshots that can be used to restore a WorkSpace.
  /// These snapshots include both the root volume and the user volume.
  final List<Snapshot>? restoreSnapshots;

  DescribeWorkspaceSnapshotsResult({
    this.rebuildSnapshots,
    this.restoreSnapshots,
  });

  factory DescribeWorkspaceSnapshotsResult.fromJson(Map<String, dynamic> json) {
    return DescribeWorkspaceSnapshotsResult(
      rebuildSnapshots: (json['RebuildSnapshots'] as List?)
          ?.nonNulls
          .map((e) => Snapshot.fromJson(e as Map<String, dynamic>))
          .toList(),
      restoreSnapshots: (json['RestoreSnapshots'] as List?)
          ?.nonNulls
          .map((e) => Snapshot.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final rebuildSnapshots = this.rebuildSnapshots;
    final restoreSnapshots = this.restoreSnapshots;
    return {
      if (rebuildSnapshots != null) 'RebuildSnapshots': rebuildSnapshots,
      if (restoreSnapshots != null) 'RestoreSnapshots': restoreSnapshots,
    };
  }
}

/// @nodoc
class DescribeWorkspacesPoolsResult {
  /// If you received a <code>NextToken</code> from a previous call that was
  /// paginated, provide this token to receive the next set of results.
  final String? nextToken;

  /// Information about the WorkSpaces Pools.
  final List<WorkspacesPool>? workspacesPools;

  DescribeWorkspacesPoolsResult({
    this.nextToken,
    this.workspacesPools,
  });

  factory DescribeWorkspacesPoolsResult.fromJson(Map<String, dynamic> json) {
    return DescribeWorkspacesPoolsResult(
      nextToken: json['NextToken'] as String?,
      workspacesPools: (json['WorkspacesPools'] as List?)
          ?.nonNulls
          .map((e) => WorkspacesPool.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final workspacesPools = this.workspacesPools;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (workspacesPools != null) 'WorkspacesPools': workspacesPools,
    };
  }
}

/// @nodoc
class DescribeWorkspacesPoolSessionsResult {
  /// If you received a <code>NextToken</code> from a previous call that was
  /// paginated, provide this token to receive the next set of results.
  final String? nextToken;

  /// Describes the pool sessions.
  final List<WorkspacesPoolSession>? sessions;

  DescribeWorkspacesPoolSessionsResult({
    this.nextToken,
    this.sessions,
  });

  factory DescribeWorkspacesPoolSessionsResult.fromJson(
      Map<String, dynamic> json) {
    return DescribeWorkspacesPoolSessionsResult(
      nextToken: json['NextToken'] as String?,
      sessions: (json['Sessions'] as List?)
          ?.nonNulls
          .map((e) => WorkspacesPoolSession.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final sessions = this.sessions;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (sessions != null) 'Sessions': sessions,
    };
  }
}

/// @nodoc
class DisassociateConnectionAliasResult {
  DisassociateConnectionAliasResult();

  factory DisassociateConnectionAliasResult.fromJson(Map<String, dynamic> _) {
    return DisassociateConnectionAliasResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DisassociateIpGroupsResult {
  DisassociateIpGroupsResult();

  factory DisassociateIpGroupsResult.fromJson(Map<String, dynamic> _) {
    return DisassociateIpGroupsResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DisassociateWorkspaceApplicationResult {
  /// Information about the targeted association.
  final WorkspaceResourceAssociation? association;

  DisassociateWorkspaceApplicationResult({
    this.association,
  });

  factory DisassociateWorkspaceApplicationResult.fromJson(
      Map<String, dynamic> json) {
    return DisassociateWorkspaceApplicationResult(
      association: json['Association'] != null
          ? WorkspaceResourceAssociation.fromJson(
              json['Association'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final association = this.association;
    return {
      if (association != null) 'Association': association,
    };
  }
}

/// @nodoc
class GetAccountLinkResult {
  /// The account link of the account link to retrieve.
  final AccountLink? accountLink;

  GetAccountLinkResult({
    this.accountLink,
  });

  factory GetAccountLinkResult.fromJson(Map<String, dynamic> json) {
    return GetAccountLinkResult(
      accountLink: json['AccountLink'] != null
          ? AccountLink.fromJson(json['AccountLink'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final accountLink = this.accountLink;
    return {
      if (accountLink != null) 'AccountLink': accountLink,
    };
  }
}

/// @nodoc
class ImportClientBrandingResult {
  /// The branding information configured for Android devices.
  final DefaultClientBrandingAttributes? deviceTypeAndroid;

  /// The branding information configured for iOS devices.
  final IosClientBrandingAttributes? deviceTypeIos;

  /// The branding information configured for Linux devices.
  final DefaultClientBrandingAttributes? deviceTypeLinux;

  /// The branding information configured for macOS devices.
  final DefaultClientBrandingAttributes? deviceTypeOsx;

  /// The branding information configured for web access.
  final DefaultClientBrandingAttributes? deviceTypeWeb;

  /// The branding information configured for Windows devices.
  final DefaultClientBrandingAttributes? deviceTypeWindows;

  ImportClientBrandingResult({
    this.deviceTypeAndroid,
    this.deviceTypeIos,
    this.deviceTypeLinux,
    this.deviceTypeOsx,
    this.deviceTypeWeb,
    this.deviceTypeWindows,
  });

  factory ImportClientBrandingResult.fromJson(Map<String, dynamic> json) {
    return ImportClientBrandingResult(
      deviceTypeAndroid: json['DeviceTypeAndroid'] != null
          ? DefaultClientBrandingAttributes.fromJson(
              json['DeviceTypeAndroid'] as Map<String, dynamic>)
          : null,
      deviceTypeIos: json['DeviceTypeIos'] != null
          ? IosClientBrandingAttributes.fromJson(
              json['DeviceTypeIos'] as Map<String, dynamic>)
          : null,
      deviceTypeLinux: json['DeviceTypeLinux'] != null
          ? DefaultClientBrandingAttributes.fromJson(
              json['DeviceTypeLinux'] as Map<String, dynamic>)
          : null,
      deviceTypeOsx: json['DeviceTypeOsx'] != null
          ? DefaultClientBrandingAttributes.fromJson(
              json['DeviceTypeOsx'] as Map<String, dynamic>)
          : null,
      deviceTypeWeb: json['DeviceTypeWeb'] != null
          ? DefaultClientBrandingAttributes.fromJson(
              json['DeviceTypeWeb'] as Map<String, dynamic>)
          : null,
      deviceTypeWindows: json['DeviceTypeWindows'] != null
          ? DefaultClientBrandingAttributes.fromJson(
              json['DeviceTypeWindows'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final deviceTypeAndroid = this.deviceTypeAndroid;
    final deviceTypeIos = this.deviceTypeIos;
    final deviceTypeLinux = this.deviceTypeLinux;
    final deviceTypeOsx = this.deviceTypeOsx;
    final deviceTypeWeb = this.deviceTypeWeb;
    final deviceTypeWindows = this.deviceTypeWindows;
    return {
      if (deviceTypeAndroid != null) 'DeviceTypeAndroid': deviceTypeAndroid,
      if (deviceTypeIos != null) 'DeviceTypeIos': deviceTypeIos,
      if (deviceTypeLinux != null) 'DeviceTypeLinux': deviceTypeLinux,
      if (deviceTypeOsx != null) 'DeviceTypeOsx': deviceTypeOsx,
      if (deviceTypeWeb != null) 'DeviceTypeWeb': deviceTypeWeb,
      if (deviceTypeWindows != null) 'DeviceTypeWindows': deviceTypeWindows,
    };
  }
}

/// @nodoc
class ImportCustomWorkspaceImageResult {
  /// The identifier of the WorkSpace image.
  final String? imageId;

  /// The state of the WorkSpace image.
  final CustomWorkspaceImageImportState? state;

  ImportCustomWorkspaceImageResult({
    this.imageId,
    this.state,
  });

  factory ImportCustomWorkspaceImageResult.fromJson(Map<String, dynamic> json) {
    return ImportCustomWorkspaceImageResult(
      imageId: json['ImageId'] as String?,
      state: (json['State'] as String?)
          ?.let(CustomWorkspaceImageImportState.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final imageId = this.imageId;
    final state = this.state;
    return {
      if (imageId != null) 'ImageId': imageId,
      if (state != null) 'State': state.value,
    };
  }
}

/// @nodoc
class ImportWorkspaceImageResult {
  /// The identifier of the WorkSpace image.
  final String? imageId;

  ImportWorkspaceImageResult({
    this.imageId,
  });

  factory ImportWorkspaceImageResult.fromJson(Map<String, dynamic> json) {
    return ImportWorkspaceImageResult(
      imageId: json['ImageId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final imageId = this.imageId;
    return {
      if (imageId != null) 'ImageId': imageId,
    };
  }
}

/// @nodoc
class ListAccountLinksResult {
  /// Information about the account links.
  final List<AccountLink>? accountLinks;

  /// The token to use to retrieve the next page of results. This value is null
  /// when there are no more results to return.
  final String? nextToken;

  ListAccountLinksResult({
    this.accountLinks,
    this.nextToken,
  });

  factory ListAccountLinksResult.fromJson(Map<String, dynamic> json) {
    return ListAccountLinksResult(
      accountLinks: (json['AccountLinks'] as List?)
          ?.nonNulls
          .map((e) => AccountLink.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accountLinks = this.accountLinks;
    final nextToken = this.nextToken;
    return {
      if (accountLinks != null) 'AccountLinks': accountLinks,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAvailableManagementCidrRangesResult {
  /// The list of available IP address ranges, specified as IPv4 CIDR blocks.
  final List<String>? managementCidrRanges;

  /// The token to use to retrieve the next page of results. This value is null
  /// when there are no more results to return.
  final String? nextToken;

  ListAvailableManagementCidrRangesResult({
    this.managementCidrRanges,
    this.nextToken,
  });

  factory ListAvailableManagementCidrRangesResult.fromJson(
      Map<String, dynamic> json) {
    return ListAvailableManagementCidrRangesResult(
      managementCidrRanges: (json['ManagementCidrRanges'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final managementCidrRanges = this.managementCidrRanges;
    final nextToken = this.nextToken;
    return {
      if (managementCidrRanges != null)
        'ManagementCidrRanges': managementCidrRanges,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class MigrateWorkspaceResult {
  /// The original identifier of the WorkSpace that is being migrated.
  final String? sourceWorkspaceId;

  /// The new identifier of the WorkSpace that is being migrated. If the migration
  /// does not succeed, the target WorkSpace ID will not be used, and the
  /// WorkSpace will still have the original WorkSpace ID.
  final String? targetWorkspaceId;

  MigrateWorkspaceResult({
    this.sourceWorkspaceId,
    this.targetWorkspaceId,
  });

  factory MigrateWorkspaceResult.fromJson(Map<String, dynamic> json) {
    return MigrateWorkspaceResult(
      sourceWorkspaceId: json['SourceWorkspaceId'] as String?,
      targetWorkspaceId: json['TargetWorkspaceId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final sourceWorkspaceId = this.sourceWorkspaceId;
    final targetWorkspaceId = this.targetWorkspaceId;
    return {
      if (sourceWorkspaceId != null) 'SourceWorkspaceId': sourceWorkspaceId,
      if (targetWorkspaceId != null) 'TargetWorkspaceId': targetWorkspaceId,
    };
  }
}

/// @nodoc
class ModifyAccountResult {
  /// The text message to describe the status of BYOL modification.
  final String? message;

  ModifyAccountResult({
    this.message,
  });

  factory ModifyAccountResult.fromJson(Map<String, dynamic> json) {
    return ModifyAccountResult(
      message: json['Message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final message = this.message;
    return {
      if (message != null) 'Message': message,
    };
  }
}

/// @nodoc
class ModifyCertificateBasedAuthPropertiesResult {
  ModifyCertificateBasedAuthPropertiesResult();

  factory ModifyCertificateBasedAuthPropertiesResult.fromJson(
      Map<String, dynamic> _) {
    return ModifyCertificateBasedAuthPropertiesResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class ModifyClientPropertiesResult {
  ModifyClientPropertiesResult();

  factory ModifyClientPropertiesResult.fromJson(Map<String, dynamic> _) {
    return ModifyClientPropertiesResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class ModifyEndpointEncryptionModeResponse {
  ModifyEndpointEncryptionModeResponse();

  factory ModifyEndpointEncryptionModeResponse.fromJson(
      Map<String, dynamic> _) {
    return ModifyEndpointEncryptionModeResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class ModifySamlPropertiesResult {
  ModifySamlPropertiesResult();

  factory ModifySamlPropertiesResult.fromJson(Map<String, dynamic> _) {
    return ModifySamlPropertiesResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class ModifySelfservicePermissionsResult {
  ModifySelfservicePermissionsResult();

  factory ModifySelfservicePermissionsResult.fromJson(Map<String, dynamic> _) {
    return ModifySelfservicePermissionsResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class ModifyStreamingPropertiesResult {
  ModifyStreamingPropertiesResult();

  factory ModifyStreamingPropertiesResult.fromJson(Map<String, dynamic> _) {
    return ModifyStreamingPropertiesResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class ModifyWorkspaceAccessPropertiesResult {
  ModifyWorkspaceAccessPropertiesResult();

  factory ModifyWorkspaceAccessPropertiesResult.fromJson(
      Map<String, dynamic> _) {
    return ModifyWorkspaceAccessPropertiesResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class ModifyWorkspaceCreationPropertiesResult {
  ModifyWorkspaceCreationPropertiesResult();

  factory ModifyWorkspaceCreationPropertiesResult.fromJson(
      Map<String, dynamic> _) {
    return ModifyWorkspaceCreationPropertiesResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class ModifyWorkspacePropertiesResult {
  ModifyWorkspacePropertiesResult();

  factory ModifyWorkspacePropertiesResult.fromJson(Map<String, dynamic> _) {
    return ModifyWorkspacePropertiesResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class ModifyWorkspaceStateResult {
  ModifyWorkspaceStateResult();

  factory ModifyWorkspaceStateResult.fromJson(Map<String, dynamic> _) {
    return ModifyWorkspaceStateResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class RebootWorkspacesResult {
  /// Information about the WorkSpaces that could not be rebooted.
  final List<FailedWorkspaceChangeRequest>? failedRequests;

  RebootWorkspacesResult({
    this.failedRequests,
  });

  factory RebootWorkspacesResult.fromJson(Map<String, dynamic> json) {
    return RebootWorkspacesResult(
      failedRequests: (json['FailedRequests'] as List?)
          ?.nonNulls
          .map((e) =>
              FailedWorkspaceChangeRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final failedRequests = this.failedRequests;
    return {
      if (failedRequests != null) 'FailedRequests': failedRequests,
    };
  }
}

/// @nodoc
class RebuildWorkspacesResult {
  /// Information about the WorkSpace that could not be rebuilt.
  final List<FailedWorkspaceChangeRequest>? failedRequests;

  RebuildWorkspacesResult({
    this.failedRequests,
  });

  factory RebuildWorkspacesResult.fromJson(Map<String, dynamic> json) {
    return RebuildWorkspacesResult(
      failedRequests: (json['FailedRequests'] as List?)
          ?.nonNulls
          .map((e) =>
              FailedWorkspaceChangeRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final failedRequests = this.failedRequests;
    return {
      if (failedRequests != null) 'FailedRequests': failedRequests,
    };
  }
}

/// @nodoc
class RegisterWorkspaceDirectoryResult {
  /// The identifier of the directory.
  final String? directoryId;

  /// The registration status of the WorkSpace directory.
  final WorkspaceDirectoryState? state;

  RegisterWorkspaceDirectoryResult({
    this.directoryId,
    this.state,
  });

  factory RegisterWorkspaceDirectoryResult.fromJson(Map<String, dynamic> json) {
    return RegisterWorkspaceDirectoryResult(
      directoryId: json['DirectoryId'] as String?,
      state:
          (json['State'] as String?)?.let(WorkspaceDirectoryState.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final directoryId = this.directoryId;
    final state = this.state;
    return {
      if (directoryId != null) 'DirectoryId': directoryId,
      if (state != null) 'State': state.value,
    };
  }
}

/// @nodoc
class RejectAccountLinkInvitationResult {
  /// Information about the account link.
  final AccountLink? accountLink;

  RejectAccountLinkInvitationResult({
    this.accountLink,
  });

  factory RejectAccountLinkInvitationResult.fromJson(
      Map<String, dynamic> json) {
    return RejectAccountLinkInvitationResult(
      accountLink: json['AccountLink'] != null
          ? AccountLink.fromJson(json['AccountLink'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final accountLink = this.accountLink;
    return {
      if (accountLink != null) 'AccountLink': accountLink,
    };
  }
}

/// @nodoc
class RestoreWorkspaceResult {
  RestoreWorkspaceResult();

  factory RestoreWorkspaceResult.fromJson(Map<String, dynamic> _) {
    return RestoreWorkspaceResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class RevokeIpRulesResult {
  RevokeIpRulesResult();

  factory RevokeIpRulesResult.fromJson(Map<String, dynamic> _) {
    return RevokeIpRulesResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class StartWorkspacesResult {
  /// Information about the WorkSpaces that could not be started.
  final List<FailedWorkspaceChangeRequest>? failedRequests;

  StartWorkspacesResult({
    this.failedRequests,
  });

  factory StartWorkspacesResult.fromJson(Map<String, dynamic> json) {
    return StartWorkspacesResult(
      failedRequests: (json['FailedRequests'] as List?)
          ?.nonNulls
          .map((e) =>
              FailedWorkspaceChangeRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final failedRequests = this.failedRequests;
    return {
      if (failedRequests != null) 'FailedRequests': failedRequests,
    };
  }
}

/// @nodoc
class StartWorkspacesPoolResult {
  StartWorkspacesPoolResult();

  factory StartWorkspacesPoolResult.fromJson(Map<String, dynamic> _) {
    return StartWorkspacesPoolResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class StopWorkspacesResult {
  /// Information about the WorkSpaces that could not be stopped.
  final List<FailedWorkspaceChangeRequest>? failedRequests;

  StopWorkspacesResult({
    this.failedRequests,
  });

  factory StopWorkspacesResult.fromJson(Map<String, dynamic> json) {
    return StopWorkspacesResult(
      failedRequests: (json['FailedRequests'] as List?)
          ?.nonNulls
          .map((e) =>
              FailedWorkspaceChangeRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final failedRequests = this.failedRequests;
    return {
      if (failedRequests != null) 'FailedRequests': failedRequests,
    };
  }
}

/// @nodoc
class StopWorkspacesPoolResult {
  StopWorkspacesPoolResult();

  factory StopWorkspacesPoolResult.fromJson(Map<String, dynamic> _) {
    return StopWorkspacesPoolResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class TerminateWorkspacesResult {
  /// Information about the WorkSpaces that could not be terminated.
  final List<FailedWorkspaceChangeRequest>? failedRequests;

  TerminateWorkspacesResult({
    this.failedRequests,
  });

  factory TerminateWorkspacesResult.fromJson(Map<String, dynamic> json) {
    return TerminateWorkspacesResult(
      failedRequests: (json['FailedRequests'] as List?)
          ?.nonNulls
          .map((e) =>
              FailedWorkspaceChangeRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final failedRequests = this.failedRequests;
    return {
      if (failedRequests != null) 'FailedRequests': failedRequests,
    };
  }
}

/// @nodoc
class TerminateWorkspacesPoolResult {
  TerminateWorkspacesPoolResult();

  factory TerminateWorkspacesPoolResult.fromJson(Map<String, dynamic> _) {
    return TerminateWorkspacesPoolResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class TerminateWorkspacesPoolSessionResult {
  TerminateWorkspacesPoolSessionResult();

  factory TerminateWorkspacesPoolSessionResult.fromJson(
      Map<String, dynamic> _) {
    return TerminateWorkspacesPoolSessionResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdateConnectClientAddInResult {
  UpdateConnectClientAddInResult();

  factory UpdateConnectClientAddInResult.fromJson(Map<String, dynamic> _) {
    return UpdateConnectClientAddInResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdateConnectionAliasPermissionResult {
  UpdateConnectionAliasPermissionResult();

  factory UpdateConnectionAliasPermissionResult.fromJson(
      Map<String, dynamic> _) {
    return UpdateConnectionAliasPermissionResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdateRulesOfIpGroupResult {
  UpdateRulesOfIpGroupResult();

  factory UpdateRulesOfIpGroupResult.fromJson(Map<String, dynamic> _) {
    return UpdateRulesOfIpGroupResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdateWorkspaceBundleResult {
  UpdateWorkspaceBundleResult();

  factory UpdateWorkspaceBundleResult.fromJson(Map<String, dynamic> _) {
    return UpdateWorkspaceBundleResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdateWorkspaceImagePermissionResult {
  UpdateWorkspaceImagePermissionResult();

  factory UpdateWorkspaceImagePermissionResult.fromJson(
      Map<String, dynamic> _) {
    return UpdateWorkspaceImagePermissionResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdateWorkspacesPoolResult {
  /// Describes the specified pool.
  final WorkspacesPool? workspacesPool;

  UpdateWorkspacesPoolResult({
    this.workspacesPool,
  });

  factory UpdateWorkspacesPoolResult.fromJson(Map<String, dynamic> json) {
    return UpdateWorkspacesPoolResult(
      workspacesPool: json['WorkspacesPool'] != null
          ? WorkspacesPool.fromJson(
              json['WorkspacesPool'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final workspacesPool = this.workspacesPool;
    return {
      if (workspacesPool != null) 'WorkspacesPool': workspacesPool,
    };
  }
}

/// Describes a pool of WorkSpaces.
///
/// @nodoc
class WorkspacesPool {
  /// The identifier of the bundle used by the pool.
  final String bundleId;

  /// The capacity status for the pool
  final CapacityStatus capacityStatus;

  /// The time the pool was created.
  final DateTime createdAt;

  /// The identifier of the directory used by the pool.
  final String directoryId;

  /// The Amazon Resource Name (ARN) for the pool.
  final String poolArn;

  /// The identifier of a pool.
  final String poolId;

  /// The name of the pool.
  final String poolName;

  /// The running mode of the pool.
  final PoolsRunningMode runningMode;

  /// The current state of the pool.
  final WorkspacesPoolState state;

  /// The persistent application settings for users of the pool.
  final ApplicationSettingsResponse? applicationSettings;

  /// The description of the pool.
  final String? description;

  /// The pool errors.
  final List<WorkspacesPoolError>? errors;

  /// The amount of time that a pool session remains active after users
  /// disconnect. If they try to reconnect to the pool session after a
  /// disconnection or network interruption within this time interval, they are
  /// connected to their previous session. Otherwise, they are connected to a new
  /// session with a new pool instance.
  final TimeoutSettings? timeoutSettings;

  WorkspacesPool({
    required this.bundleId,
    required this.capacityStatus,
    required this.createdAt,
    required this.directoryId,
    required this.poolArn,
    required this.poolId,
    required this.poolName,
    required this.runningMode,
    required this.state,
    this.applicationSettings,
    this.description,
    this.errors,
    this.timeoutSettings,
  });

  factory WorkspacesPool.fromJson(Map<String, dynamic> json) {
    return WorkspacesPool(
      bundleId: (json['BundleId'] as String?) ?? '',
      capacityStatus: CapacityStatus.fromJson(
          (json['CapacityStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      createdAt: nonNullableTimeStampFromJson(json['CreatedAt'] ?? 0),
      directoryId: (json['DirectoryId'] as String?) ?? '',
      poolArn: (json['PoolArn'] as String?) ?? '',
      poolId: (json['PoolId'] as String?) ?? '',
      poolName: (json['PoolName'] as String?) ?? '',
      runningMode:
          PoolsRunningMode.fromString((json['RunningMode'] as String?) ?? ''),
      state: WorkspacesPoolState.fromString((json['State'] as String?) ?? ''),
      applicationSettings: json['ApplicationSettings'] != null
          ? ApplicationSettingsResponse.fromJson(
              json['ApplicationSettings'] as Map<String, dynamic>)
          : null,
      description: json['Description'] as String?,
      errors: (json['Errors'] as List?)
          ?.nonNulls
          .map((e) => WorkspacesPoolError.fromJson(e as Map<String, dynamic>))
          .toList(),
      timeoutSettings: json['TimeoutSettings'] != null
          ? TimeoutSettings.fromJson(
              json['TimeoutSettings'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final bundleId = this.bundleId;
    final capacityStatus = this.capacityStatus;
    final createdAt = this.createdAt;
    final directoryId = this.directoryId;
    final poolArn = this.poolArn;
    final poolId = this.poolId;
    final poolName = this.poolName;
    final runningMode = this.runningMode;
    final state = this.state;
    final applicationSettings = this.applicationSettings;
    final description = this.description;
    final errors = this.errors;
    final timeoutSettings = this.timeoutSettings;
    return {
      'BundleId': bundleId,
      'CapacityStatus': capacityStatus,
      'CreatedAt': unixTimestampToJson(createdAt),
      'DirectoryId': directoryId,
      'PoolArn': poolArn,
      'PoolId': poolId,
      'PoolName': poolName,
      'RunningMode': runningMode.value,
      'State': state.value,
      if (applicationSettings != null)
        'ApplicationSettings': applicationSettings,
      if (description != null) 'Description': description,
      if (errors != null) 'Errors': errors,
      if (timeoutSettings != null) 'TimeoutSettings': timeoutSettings,
    };
  }
}

/// Describes the capacity status for a pool of WorkSpaces.
///
/// @nodoc
class CapacityStatus {
  /// The number of user sessions currently being used for your pool.
  final int activeUserSessions;

  /// The total number of user sessions that are available for streaming or are
  /// currently streaming in your pool.
  ///
  /// ActualUserSessions = AvailableUserSessions + ActiveUserSessions
  final int actualUserSessions;

  /// The number of user sessions currently available for streaming from your
  /// pool.
  ///
  /// AvailableUserSessions = ActualUserSessions - ActiveUserSessions
  final int availableUserSessions;

  /// The total number of sessions slots that are either running or pending. This
  /// represents the total number of concurrent streaming sessions your pool can
  /// support in a steady state.
  final int desiredUserSessions;

  CapacityStatus({
    required this.activeUserSessions,
    required this.actualUserSessions,
    required this.availableUserSessions,
    required this.desiredUserSessions,
  });

  factory CapacityStatus.fromJson(Map<String, dynamic> json) {
    return CapacityStatus(
      activeUserSessions: (json['ActiveUserSessions'] as int?) ?? 0,
      actualUserSessions: (json['ActualUserSessions'] as int?) ?? 0,
      availableUserSessions: (json['AvailableUserSessions'] as int?) ?? 0,
      desiredUserSessions: (json['DesiredUserSessions'] as int?) ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    final activeUserSessions = this.activeUserSessions;
    final actualUserSessions = this.actualUserSessions;
    final availableUserSessions = this.availableUserSessions;
    final desiredUserSessions = this.desiredUserSessions;
    return {
      'ActiveUserSessions': activeUserSessions,
      'ActualUserSessions': actualUserSessions,
      'AvailableUserSessions': availableUserSessions,
      'DesiredUserSessions': desiredUserSessions,
    };
  }
}

/// @nodoc
class WorkspacesPoolState {
  static const creating = WorkspacesPoolState._('CREATING');
  static const deleting = WorkspacesPoolState._('DELETING');
  static const running = WorkspacesPoolState._('RUNNING');
  static const starting = WorkspacesPoolState._('STARTING');
  static const stopped = WorkspacesPoolState._('STOPPED');
  static const stopping = WorkspacesPoolState._('STOPPING');
  static const updating = WorkspacesPoolState._('UPDATING');

  final String value;

  const WorkspacesPoolState._(this.value);

  static const values = [
    creating,
    deleting,
    running,
    starting,
    stopped,
    stopping,
    updating
  ];

  static WorkspacesPoolState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => WorkspacesPoolState._(value));

  @override
  bool operator ==(other) =>
      other is WorkspacesPoolState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the persistent application settings for WorkSpaces Pools users.
///
/// @nodoc
class ApplicationSettingsResponse {
  /// Specifies whether persistent application settings are enabled for users
  /// during their pool sessions.
  final ApplicationSettingsStatusEnum status;

  /// The S3 bucket where users’ persistent application settings are stored. When
  /// persistent application settings are enabled for the first time for an
  /// account in an Amazon Web Services Region, an S3 bucket is created. The
  /// bucket is unique to the Amazon Web Services account and the Region.
  final String? s3BucketName;

  /// The path prefix for the S3 bucket where users’ persistent application
  /// settings are stored.
  final String? settingsGroup;

  ApplicationSettingsResponse({
    required this.status,
    this.s3BucketName,
    this.settingsGroup,
  });

  factory ApplicationSettingsResponse.fromJson(Map<String, dynamic> json) {
    return ApplicationSettingsResponse(
      status: ApplicationSettingsStatusEnum.fromString(
          (json['Status'] as String?) ?? ''),
      s3BucketName: json['S3BucketName'] as String?,
      settingsGroup: json['SettingsGroup'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    final s3BucketName = this.s3BucketName;
    final settingsGroup = this.settingsGroup;
    return {
      'Status': status.value,
      if (s3BucketName != null) 'S3BucketName': s3BucketName,
      if (settingsGroup != null) 'SettingsGroup': settingsGroup,
    };
  }
}

/// Describes the timeout settings for a pool of WorkSpaces.
///
/// @nodoc
class TimeoutSettings {
  /// Specifies the amount of time, in seconds, that a streaming session remains
  /// active after users disconnect. If users try to reconnect to the streaming
  /// session after a disconnection or network interruption within the time set,
  /// they are connected to their previous session. Otherwise, they are connected
  /// to a new session with a new streaming instance.
  final int? disconnectTimeoutInSeconds;

  /// The amount of time in seconds a connection will stay active while idle.
  final int? idleDisconnectTimeoutInSeconds;

  /// Specifies the maximum amount of time, in seconds, that a streaming session
  /// can remain active. If users are still connected to a streaming instance five
  /// minutes before this limit is reached, they are prompted to save any open
  /// documents before being disconnected. After this time elapses, the instance
  /// is terminated and replaced by a new instance.
  final int? maxUserDurationInSeconds;

  TimeoutSettings({
    this.disconnectTimeoutInSeconds,
    this.idleDisconnectTimeoutInSeconds,
    this.maxUserDurationInSeconds,
  });

  factory TimeoutSettings.fromJson(Map<String, dynamic> json) {
    return TimeoutSettings(
      disconnectTimeoutInSeconds: json['DisconnectTimeoutInSeconds'] as int?,
      idleDisconnectTimeoutInSeconds:
          json['IdleDisconnectTimeoutInSeconds'] as int?,
      maxUserDurationInSeconds: json['MaxUserDurationInSeconds'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final disconnectTimeoutInSeconds = this.disconnectTimeoutInSeconds;
    final idleDisconnectTimeoutInSeconds = this.idleDisconnectTimeoutInSeconds;
    final maxUserDurationInSeconds = this.maxUserDurationInSeconds;
    return {
      if (disconnectTimeoutInSeconds != null)
        'DisconnectTimeoutInSeconds': disconnectTimeoutInSeconds,
      if (idleDisconnectTimeoutInSeconds != null)
        'IdleDisconnectTimeoutInSeconds': idleDisconnectTimeoutInSeconds,
      if (maxUserDurationInSeconds != null)
        'MaxUserDurationInSeconds': maxUserDurationInSeconds,
    };
  }
}

/// @nodoc
class PoolsRunningMode {
  static const autoStop = PoolsRunningMode._('AUTO_STOP');
  static const alwaysOn = PoolsRunningMode._('ALWAYS_ON');

  final String value;

  const PoolsRunningMode._(this.value);

  static const values = [autoStop, alwaysOn];

  static PoolsRunningMode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PoolsRunningMode._(value));

  @override
  bool operator ==(other) => other is PoolsRunningMode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ApplicationSettingsStatusEnum {
  static const disabled = ApplicationSettingsStatusEnum._('DISABLED');
  static const enabled = ApplicationSettingsStatusEnum._('ENABLED');

  final String value;

  const ApplicationSettingsStatusEnum._(this.value);

  static const values = [disabled, enabled];

  static ApplicationSettingsStatusEnum fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ApplicationSettingsStatusEnum._(value));

  @override
  bool operator ==(other) =>
      other is ApplicationSettingsStatusEnum && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes a pool error.
///
/// @nodoc
class WorkspacesPoolError {
  /// The error code.
  final WorkspacesPoolErrorCode? errorCode;

  /// The error message.
  final String? errorMessage;

  WorkspacesPoolError({
    this.errorCode,
    this.errorMessage,
  });

  factory WorkspacesPoolError.fromJson(Map<String, dynamic> json) {
    return WorkspacesPoolError(
      errorCode: (json['ErrorCode'] as String?)
          ?.let(WorkspacesPoolErrorCode.fromString),
      errorMessage: json['ErrorMessage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    return {
      if (errorCode != null) 'ErrorCode': errorCode.value,
      if (errorMessage != null) 'ErrorMessage': errorMessage,
    };
  }
}

/// @nodoc
class WorkspacesPoolErrorCode {
  static const iamServiceRoleIsMissing =
      WorkspacesPoolErrorCode._('IAM_SERVICE_ROLE_IS_MISSING');
  static const iamServiceRoleMissingEniDescribeAction =
      WorkspacesPoolErrorCode._('IAM_SERVICE_ROLE_MISSING_ENI_DESCRIBE_ACTION');
  static const iamServiceRoleMissingEniCreateAction =
      WorkspacesPoolErrorCode._('IAM_SERVICE_ROLE_MISSING_ENI_CREATE_ACTION');
  static const iamServiceRoleMissingEniDeleteAction =
      WorkspacesPoolErrorCode._('IAM_SERVICE_ROLE_MISSING_ENI_DELETE_ACTION');
  static const networkInterfaceLimitExceeded =
      WorkspacesPoolErrorCode._('NETWORK_INTERFACE_LIMIT_EXCEEDED');
  static const internalServiceError =
      WorkspacesPoolErrorCode._('INTERNAL_SERVICE_ERROR');
  static const machineRoleIsMissing =
      WorkspacesPoolErrorCode._('MACHINE_ROLE_IS_MISSING');
  static const stsDisabledInRegion =
      WorkspacesPoolErrorCode._('STS_DISABLED_IN_REGION');
  static const subnetHasInsufficientIpAddresses =
      WorkspacesPoolErrorCode._('SUBNET_HAS_INSUFFICIENT_IP_ADDRESSES');
  static const iamServiceRoleMissingDescribeSubnetAction =
      WorkspacesPoolErrorCode._(
          'IAM_SERVICE_ROLE_MISSING_DESCRIBE_SUBNET_ACTION');
  static const subnetNotFound = WorkspacesPoolErrorCode._('SUBNET_NOT_FOUND');
  static const imageNotFound = WorkspacesPoolErrorCode._('IMAGE_NOT_FOUND');
  static const invalidSubnetConfiguration =
      WorkspacesPoolErrorCode._('INVALID_SUBNET_CONFIGURATION');
  static const securityGroupsNotFound =
      WorkspacesPoolErrorCode._('SECURITY_GROUPS_NOT_FOUND');
  static const igwNotAttached = WorkspacesPoolErrorCode._('IGW_NOT_ATTACHED');
  static const iamServiceRoleMissingDescribeSecurityGroupsAction =
      WorkspacesPoolErrorCode._(
          'IAM_SERVICE_ROLE_MISSING_DESCRIBE_SECURITY_GROUPS_ACTION');
  static const workspacesPoolStopped =
      WorkspacesPoolErrorCode._('WORKSPACES_POOL_STOPPED');
  static const workspacesPoolInstanceProvisioningFailure =
      WorkspacesPoolErrorCode._(
          'WORKSPACES_POOL_INSTANCE_PROVISIONING_FAILURE');
  static const domainJoinErrorFileNotFound =
      WorkspacesPoolErrorCode._('DOMAIN_JOIN_ERROR_FILE_NOT_FOUND');
  static const domainJoinErrorAccessDenied =
      WorkspacesPoolErrorCode._('DOMAIN_JOIN_ERROR_ACCESS_DENIED');
  static const domainJoinErrorLogonFailure =
      WorkspacesPoolErrorCode._('DOMAIN_JOIN_ERROR_LOGON_FAILURE');
  static const domainJoinErrorInvalidParameter =
      WorkspacesPoolErrorCode._('DOMAIN_JOIN_ERROR_INVALID_PARAMETER');
  static const domainJoinErrorMoreData =
      WorkspacesPoolErrorCode._('DOMAIN_JOIN_ERROR_MORE_DATA');
  static const domainJoinErrorNoSuchDomain =
      WorkspacesPoolErrorCode._('DOMAIN_JOIN_ERROR_NO_SUCH_DOMAIN');
  static const domainJoinErrorNotSupported =
      WorkspacesPoolErrorCode._('DOMAIN_JOIN_ERROR_NOT_SUPPORTED');
  static const domainJoinNerrInvalidWorkgroupName =
      WorkspacesPoolErrorCode._('DOMAIN_JOIN_NERR_INVALID_WORKGROUP_NAME');
  static const domainJoinNerrWorkstationNotStarted =
      WorkspacesPoolErrorCode._('DOMAIN_JOIN_NERR_WORKSTATION_NOT_STARTED');
  static const domainJoinErrorDsMachineAccountQuotaExceeded =
      WorkspacesPoolErrorCode._(
          'DOMAIN_JOIN_ERROR_DS_MACHINE_ACCOUNT_QUOTA_EXCEEDED');
  static const domainJoinNerrPasswordExpired =
      WorkspacesPoolErrorCode._('DOMAIN_JOIN_NERR_PASSWORD_EXPIRED');
  static const domainJoinInternalServiceError =
      WorkspacesPoolErrorCode._('DOMAIN_JOIN_INTERNAL_SERVICE_ERROR');
  static const domainJoinErrorSecretActionPermissionIsMissing =
      WorkspacesPoolErrorCode._(
          'DOMAIN_JOIN_ERROR_SECRET_ACTION_PERMISSION_IS_MISSING');
  static const domainJoinErrorSecretDecryptionFailure =
      WorkspacesPoolErrorCode._('DOMAIN_JOIN_ERROR_SECRET_DECRYPTION_FAILURE');
  static const domainJoinErrorSecretStateInvalid =
      WorkspacesPoolErrorCode._('DOMAIN_JOIN_ERROR_SECRET_STATE_INVALID');
  static const domainJoinErrorSecretNotFound =
      WorkspacesPoolErrorCode._('DOMAIN_JOIN_ERROR_SECRET_NOT_FOUND');
  static const domainJoinErrorSecretValueKeyNotFound =
      WorkspacesPoolErrorCode._('DOMAIN_JOIN_ERROR_SECRET_VALUE_KEY_NOT_FOUND');
  static const domainJoinErrorSecretInvalid =
      WorkspacesPoolErrorCode._('DOMAIN_JOIN_ERROR_SECRET_INVALID');
  static const bundleNotFound = WorkspacesPoolErrorCode._('BUNDLE_NOT_FOUND');
  static const directoryNotFound =
      WorkspacesPoolErrorCode._('DIRECTORY_NOT_FOUND');
  static const insufficientPermissionsError =
      WorkspacesPoolErrorCode._('INSUFFICIENT_PERMISSIONS_ERROR');
  static const defaultOuIsMissing =
      WorkspacesPoolErrorCode._('DEFAULT_OU_IS_MISSING');

  final String value;

  const WorkspacesPoolErrorCode._(this.value);

  static const values = [
    iamServiceRoleIsMissing,
    iamServiceRoleMissingEniDescribeAction,
    iamServiceRoleMissingEniCreateAction,
    iamServiceRoleMissingEniDeleteAction,
    networkInterfaceLimitExceeded,
    internalServiceError,
    machineRoleIsMissing,
    stsDisabledInRegion,
    subnetHasInsufficientIpAddresses,
    iamServiceRoleMissingDescribeSubnetAction,
    subnetNotFound,
    imageNotFound,
    invalidSubnetConfiguration,
    securityGroupsNotFound,
    igwNotAttached,
    iamServiceRoleMissingDescribeSecurityGroupsAction,
    workspacesPoolStopped,
    workspacesPoolInstanceProvisioningFailure,
    domainJoinErrorFileNotFound,
    domainJoinErrorAccessDenied,
    domainJoinErrorLogonFailure,
    domainJoinErrorInvalidParameter,
    domainJoinErrorMoreData,
    domainJoinErrorNoSuchDomain,
    domainJoinErrorNotSupported,
    domainJoinNerrInvalidWorkgroupName,
    domainJoinNerrWorkstationNotStarted,
    domainJoinErrorDsMachineAccountQuotaExceeded,
    domainJoinNerrPasswordExpired,
    domainJoinInternalServiceError,
    domainJoinErrorSecretActionPermissionIsMissing,
    domainJoinErrorSecretDecryptionFailure,
    domainJoinErrorSecretStateInvalid,
    domainJoinErrorSecretNotFound,
    domainJoinErrorSecretValueKeyNotFound,
    domainJoinErrorSecretInvalid,
    bundleNotFound,
    directoryNotFound,
    insufficientPermissionsError,
    defaultOuIsMissing
  ];

  static WorkspacesPoolErrorCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => WorkspacesPoolErrorCode._(value));

  @override
  bool operator ==(other) =>
      other is WorkspacesPoolErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the user capacity for a pool of WorkSpaces.
///
/// @nodoc
class Capacity {
  /// The desired number of user sessions for the WorkSpaces in the pool.
  final int desiredUserSessions;

  Capacity({
    required this.desiredUserSessions,
  });

  Map<String, dynamic> toJson() {
    final desiredUserSessions = this.desiredUserSessions;
    return {
      'DesiredUserSessions': desiredUserSessions,
    };
  }
}

/// The persistent application settings for WorkSpaces Pools users.
///
/// @nodoc
class ApplicationSettingsRequest {
  /// Enables or disables persistent application settings for users during their
  /// pool sessions.
  final ApplicationSettingsStatusEnum status;

  /// The path prefix for the S3 bucket where users’ persistent application
  /// settings are stored. You can allow the same persistent application settings
  /// to be used across multiple pools by specifying the same settings group for
  /// each pool.
  final String? settingsGroup;

  ApplicationSettingsRequest({
    required this.status,
    this.settingsGroup,
  });

  Map<String, dynamic> toJson() {
    final status = this.status;
    final settingsGroup = this.settingsGroup;
    return {
      'Status': status.value,
      if (settingsGroup != null) 'SettingsGroup': settingsGroup,
    };
  }
}

/// Describes a rule for an IP access control group.
///
/// @nodoc
class IpRuleItem {
  /// The IP address range, in CIDR notation.
  final String? ipRule;

  /// The description.
  final String? ruleDesc;

  IpRuleItem({
    this.ipRule,
    this.ruleDesc,
  });

  factory IpRuleItem.fromJson(Map<String, dynamic> json) {
    return IpRuleItem(
      ipRule: json['ipRule'] as String?,
      ruleDesc: json['ruleDesc'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final ipRule = this.ipRule;
    final ruleDesc = this.ruleDesc;
    return {
      if (ipRule != null) 'ipRule': ipRule,
      if (ruleDesc != null) 'ruleDesc': ruleDesc,
    };
  }
}

/// Describes the permissions for a connection alias. Connection aliases are
/// used for cross-Region redirection. For more information, see <a
/// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html">
/// Cross-Region Redirection for Amazon WorkSpaces</a>.
///
/// @nodoc
class ConnectionAliasPermission {
  /// Indicates whether the specified Amazon Web Services account is allowed to
  /// associate the connection alias with a directory.
  final bool allowAssociation;

  /// The identifier of the Amazon Web Services account that the connection alias
  /// is shared with.
  final String sharedAccountId;

  ConnectionAliasPermission({
    required this.allowAssociation,
    required this.sharedAccountId,
  });

  factory ConnectionAliasPermission.fromJson(Map<String, dynamic> json) {
    return ConnectionAliasPermission(
      allowAssociation: (json['AllowAssociation'] as bool?) ?? false,
      sharedAccountId: (json['SharedAccountId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final allowAssociation = this.allowAssociation;
    final sharedAccountId = this.sharedAccountId;
    return {
      'AllowAssociation': allowAssociation,
      'SharedAccountId': sharedAccountId,
    };
  }
}

/// Describes a WorkSpace that could not be rebooted. (<a>RebootWorkspaces</a>),
/// rebuilt (<a>RebuildWorkspaces</a>), restored (<a>RestoreWorkspace</a>),
/// terminated (<a>TerminateWorkspaces</a>), started (<a>StartWorkspaces</a>),
/// or stopped (<a>StopWorkspaces</a>).
///
/// @nodoc
class FailedWorkspaceChangeRequest {
  /// The error code that is returned if the WorkSpace cannot be rebooted.
  final String? errorCode;

  /// The text of the error message that is returned if the WorkSpace cannot be
  /// rebooted.
  final String? errorMessage;

  /// The identifier of the WorkSpace.
  final String? workspaceId;

  FailedWorkspaceChangeRequest({
    this.errorCode,
    this.errorMessage,
    this.workspaceId,
  });

  factory FailedWorkspaceChangeRequest.fromJson(Map<String, dynamic> json) {
    return FailedWorkspaceChangeRequest(
      errorCode: json['ErrorCode'] as String?,
      errorMessage: json['ErrorMessage'] as String?,
      workspaceId: json['WorkspaceId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    final workspaceId = this.workspaceId;
    return {
      if (errorCode != null) 'ErrorCode': errorCode,
      if (errorMessage != null) 'ErrorMessage': errorMessage,
      if (workspaceId != null) 'WorkspaceId': workspaceId,
    };
  }
}

/// Describes the information used to terminate a WorkSpace.
///
/// @nodoc
class TerminateRequest {
  /// The identifier of the WorkSpace.
  final String workspaceId;

  TerminateRequest({
    required this.workspaceId,
  });

  Map<String, dynamic> toJson() {
    final workspaceId = this.workspaceId;
    return {
      'WorkspaceId': workspaceId,
    };
  }
}

/// Describes the information used to stop a WorkSpace.
///
/// @nodoc
class StopRequest {
  /// The identifier of the WorkSpace.
  final String? workspaceId;

  StopRequest({
    this.workspaceId,
  });

  Map<String, dynamic> toJson() {
    final workspaceId = this.workspaceId;
    return {
      if (workspaceId != null) 'WorkspaceId': workspaceId,
    };
  }
}

/// Information used to start a WorkSpace.
///
/// @nodoc
class StartRequest {
  /// The identifier of the WorkSpace.
  final String? workspaceId;

  StartRequest({
    this.workspaceId,
  });

  Map<String, dynamic> toJson() {
    final workspaceId = this.workspaceId;
    return {
      if (workspaceId != null) 'WorkspaceId': workspaceId,
    };
  }
}

/// Information about about the account link.
///
/// @nodoc
class AccountLink {
  /// The identifier of the account link.
  final String? accountLinkId;

  /// The status of the account link.
  final AccountLinkStatusEnum? accountLinkStatus;

  /// The identifier of the source account.
  final String? sourceAccountId;

  /// The identifier of the target account.
  final String? targetAccountId;

  AccountLink({
    this.accountLinkId,
    this.accountLinkStatus,
    this.sourceAccountId,
    this.targetAccountId,
  });

  factory AccountLink.fromJson(Map<String, dynamic> json) {
    return AccountLink(
      accountLinkId: json['AccountLinkId'] as String?,
      accountLinkStatus: (json['AccountLinkStatus'] as String?)
          ?.let(AccountLinkStatusEnum.fromString),
      sourceAccountId: json['SourceAccountId'] as String?,
      targetAccountId: json['TargetAccountId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accountLinkId = this.accountLinkId;
    final accountLinkStatus = this.accountLinkStatus;
    final sourceAccountId = this.sourceAccountId;
    final targetAccountId = this.targetAccountId;
    return {
      if (accountLinkId != null) 'AccountLinkId': accountLinkId,
      if (accountLinkStatus != null)
        'AccountLinkStatus': accountLinkStatus.value,
      if (sourceAccountId != null) 'SourceAccountId': sourceAccountId,
      if (targetAccountId != null) 'TargetAccountId': targetAccountId,
    };
  }
}

/// @nodoc
class AccountLinkStatusEnum {
  static const linked = AccountLinkStatusEnum._('LINKED');
  static const linkingFailed = AccountLinkStatusEnum._('LINKING_FAILED');
  static const linkNotFound = AccountLinkStatusEnum._('LINK_NOT_FOUND');
  static const pendingAcceptanceByTargetAccount =
      AccountLinkStatusEnum._('PENDING_ACCEPTANCE_BY_TARGET_ACCOUNT');
  static const rejected = AccountLinkStatusEnum._('REJECTED');

  final String value;

  const AccountLinkStatusEnum._(this.value);

  static const values = [
    linked,
    linkingFailed,
    linkNotFound,
    pendingAcceptanceByTargetAccount,
    rejected
  ];

  static AccountLinkStatusEnum fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AccountLinkStatusEnum._(value));

  @override
  bool operator ==(other) =>
      other is AccountLinkStatusEnum && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class WorkspaceDirectoryState {
  static const registering = WorkspaceDirectoryState._('REGISTERING');
  static const registered = WorkspaceDirectoryState._('REGISTERED');
  static const deregistering = WorkspaceDirectoryState._('DEREGISTERING');
  static const deregistered = WorkspaceDirectoryState._('DEREGISTERED');
  static const error = WorkspaceDirectoryState._('ERROR');

  final String value;

  const WorkspaceDirectoryState._(this.value);

  static const values = [
    registering,
    registered,
    deregistering,
    deregistered,
    error
  ];

  static WorkspaceDirectoryState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => WorkspaceDirectoryState._(value));

  @override
  bool operator ==(other) =>
      other is WorkspaceDirectoryState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class Tenancy {
  static const dedicated = Tenancy._('DEDICATED');
  static const shared = Tenancy._('SHARED');

  final String value;

  const Tenancy._(this.value);

  static const values = [dedicated, shared];

  static Tenancy fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => Tenancy._(value));

  @override
  bool operator ==(other) => other is Tenancy && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class UserIdentityType {
  static const customerManaged = UserIdentityType._('CUSTOMER_MANAGED');
  static const awsDirectoryService =
      UserIdentityType._('AWS_DIRECTORY_SERVICE');
  static const awsIamIdentityCenter =
      UserIdentityType._('AWS_IAM_IDENTITY_CENTER');

  final String value;

  const UserIdentityType._(this.value);

  static const values = [
    customerManaged,
    awsDirectoryService,
    awsIamIdentityCenter
  ];

  static UserIdentityType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => UserIdentityType._(value));

  @override
  bool operator ==(other) => other is UserIdentityType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Specifies the configurations of the Microsoft Entra.
///
/// @nodoc
class MicrosoftEntraConfig {
  /// The Amazon Resource Name (ARN) of the application config.
  final String? applicationConfigSecretArn;

  /// The identifier of the tenant.
  final String? tenantId;

  MicrosoftEntraConfig({
    this.applicationConfigSecretArn,
    this.tenantId,
  });

  factory MicrosoftEntraConfig.fromJson(Map<String, dynamic> json) {
    return MicrosoftEntraConfig(
      applicationConfigSecretArn: json['ApplicationConfigSecretArn'] as String?,
      tenantId: json['TenantId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final applicationConfigSecretArn = this.applicationConfigSecretArn;
    final tenantId = this.tenantId;
    return {
      if (applicationConfigSecretArn != null)
        'ApplicationConfigSecretArn': applicationConfigSecretArn,
      if (tenantId != null) 'TenantId': tenantId,
    };
  }
}

/// @nodoc
class WorkspaceType {
  static const personal = WorkspaceType._('PERSONAL');
  static const pools = WorkspaceType._('POOLS');

  final String value;

  const WorkspaceType._(this.value);

  static const values = [personal, pools];

  static WorkspaceType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => WorkspaceType._(value));

  @override
  bool operator ==(other) => other is WorkspaceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information about the Active Directory config.
///
/// @nodoc
class ActiveDirectoryConfig {
  /// The name of the domain.
  final String domainName;

  /// Indicates the secret ARN on the service account.
  final String serviceAccountSecretArn;

  ActiveDirectoryConfig({
    required this.domainName,
    required this.serviceAccountSecretArn,
  });

  factory ActiveDirectoryConfig.fromJson(Map<String, dynamic> json) {
    return ActiveDirectoryConfig(
      domainName: (json['DomainName'] as String?) ?? '',
      serviceAccountSecretArn:
          (json['ServiceAccountSecretArn'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final domainName = this.domainName;
    final serviceAccountSecretArn = this.serviceAccountSecretArn;
    return {
      'DomainName': domainName,
      'ServiceAccountSecretArn': serviceAccountSecretArn,
    };
  }
}

/// Describes a tag.
///
/// @nodoc
class Tag {
  /// The key of the tag.
  final String key;

  /// The value of the tag.
  final String? value;

  Tag({
    required this.key,
    this.value,
  });

  factory Tag.fromJson(Map<String, dynamic> json) {
    return Tag(
      key: (json['Key'] as String?) ?? '',
      value: json['Value'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final key = this.key;
    final value = this.value;
    return {
      'Key': key,
      if (value != null) 'Value': value,
    };
  }
}

/// Describes the information used to rebuild a WorkSpace.
///
/// @nodoc
class RebuildRequest {
  /// The identifier of the WorkSpace.
  final String workspaceId;

  RebuildRequest({
    required this.workspaceId,
  });

  Map<String, dynamic> toJson() {
    final workspaceId = this.workspaceId;
    return {
      'WorkspaceId': workspaceId,
    };
  }
}

/// Describes the information used to reboot a WorkSpace.
///
/// @nodoc
class RebootRequest {
  /// The identifier of the WorkSpace.
  final String workspaceId;

  RebootRequest({
    required this.workspaceId,
  });

  Map<String, dynamic> toJson() {
    final workspaceId = this.workspaceId;
    return {
      'WorkspaceId': workspaceId,
    };
  }
}

/// @nodoc
class TargetWorkspaceState {
  static const available = TargetWorkspaceState._('AVAILABLE');
  static const adminMaintenance = TargetWorkspaceState._('ADMIN_MAINTENANCE');

  final String value;

  const TargetWorkspaceState._(this.value);

  static const values = [available, adminMaintenance];

  static TargetWorkspaceState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TargetWorkspaceState._(value));

  @override
  bool operator ==(other) =>
      other is TargetWorkspaceState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes a WorkSpace.
///
/// @nodoc
class WorkspaceProperties {
  /// The compute type. For more information, see <a
  /// href="http://aws.amazon.com/workspaces/details/#Amazon_WorkSpaces_Bundles">Amazon
  /// WorkSpaces Bundles</a>.
  final Compute? computeTypeName;

  /// Indicates the Global Accelerator properties.
  final GlobalAcceleratorForWorkSpace? globalAccelerator;

  /// The name of the operating system.
  final OperatingSystemName? operatingSystemName;

  /// The protocol. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/amazon-workspaces-protocols.html">
  /// Protocols for Amazon WorkSpaces</a>.
  /// <note>
  /// <ul>
  /// <li>
  /// Only available for WorkSpaces created with PCoIP bundles.
  /// </li>
  /// <li>
  /// The <code>Protocols</code> property is case sensitive. Ensure you use
  /// <code>PCOIP</code> or <code>DCV</code> (formerly WSP).
  /// </li>
  /// <li>
  /// Unavailable for Windows 7 WorkSpaces and WorkSpaces using GPU-based bundles
  /// (Graphics, GraphicsPro, Graphics.g4dn, GraphicsPro.g4dn, and Graphics.g6).
  /// </li>
  /// </ul> </note>
  final List<Protocol>? protocols;

  /// The size of the root volume. For important information about how to modify
  /// the size of the root and user volumes, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/modify-workspaces.html">Modify
  /// a WorkSpace</a>.
  final int? rootVolumeSizeGib;

  /// The running mode. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/running-mode.html">Manage
  /// the WorkSpace Running Mode</a>.
  /// <note>
  /// The <code>MANUAL</code> value is only supported by Amazon WorkSpaces Core.
  /// Contact your account team to be allow-listed to use this value. For more
  /// information, see <a href="http://aws.amazon.com/workspaces/core/">Amazon
  /// WorkSpaces Core</a>.
  /// </note>
  /// Review your running mode to ensure you are using one that is optimal for
  /// your needs and budget. For more information on switching running modes, see
  /// <a
  /// href="http://aws.amazon.com/workspaces-family/workspaces/faqs/#:~:text=Can%20I%20switch%20between%20hourly%20and%20monthly%20billing%20on%20WorkSpaces%20Personal%3F">
  /// Can I switch between hourly and monthly billing?</a>
  final RunningMode? runningMode;

  /// The time after a user logs off when WorkSpaces are automatically stopped.
  /// Configured in 60-minute intervals.
  final int? runningModeAutoStopTimeoutInMinutes;

  /// The size of the user storage. For important information about how to modify
  /// the size of the root and user volumes, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/modify-workspaces.html">Modify
  /// a WorkSpace</a>.
  final int? userVolumeSizeGib;

  WorkspaceProperties({
    this.computeTypeName,
    this.globalAccelerator,
    this.operatingSystemName,
    this.protocols,
    this.rootVolumeSizeGib,
    this.runningMode,
    this.runningModeAutoStopTimeoutInMinutes,
    this.userVolumeSizeGib,
  });

  factory WorkspaceProperties.fromJson(Map<String, dynamic> json) {
    return WorkspaceProperties(
      computeTypeName:
          (json['ComputeTypeName'] as String?)?.let(Compute.fromString),
      globalAccelerator: json['GlobalAccelerator'] != null
          ? GlobalAcceleratorForWorkSpace.fromJson(
              json['GlobalAccelerator'] as Map<String, dynamic>)
          : null,
      operatingSystemName: (json['OperatingSystemName'] as String?)
          ?.let(OperatingSystemName.fromString),
      protocols: (json['Protocols'] as List?)
          ?.nonNulls
          .map((e) => Protocol.fromString((e as String)))
          .toList(),
      rootVolumeSizeGib: json['RootVolumeSizeGib'] as int?,
      runningMode:
          (json['RunningMode'] as String?)?.let(RunningMode.fromString),
      runningModeAutoStopTimeoutInMinutes:
          json['RunningModeAutoStopTimeoutInMinutes'] as int?,
      userVolumeSizeGib: json['UserVolumeSizeGib'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final computeTypeName = this.computeTypeName;
    final globalAccelerator = this.globalAccelerator;
    final operatingSystemName = this.operatingSystemName;
    final protocols = this.protocols;
    final rootVolumeSizeGib = this.rootVolumeSizeGib;
    final runningMode = this.runningMode;
    final runningModeAutoStopTimeoutInMinutes =
        this.runningModeAutoStopTimeoutInMinutes;
    final userVolumeSizeGib = this.userVolumeSizeGib;
    return {
      if (computeTypeName != null) 'ComputeTypeName': computeTypeName.value,
      if (globalAccelerator != null) 'GlobalAccelerator': globalAccelerator,
      if (operatingSystemName != null)
        'OperatingSystemName': operatingSystemName.value,
      if (protocols != null)
        'Protocols': protocols.map((e) => e.value).toList(),
      if (rootVolumeSizeGib != null) 'RootVolumeSizeGib': rootVolumeSizeGib,
      if (runningMode != null) 'RunningMode': runningMode.value,
      if (runningModeAutoStopTimeoutInMinutes != null)
        'RunningModeAutoStopTimeoutInMinutes':
            runningModeAutoStopTimeoutInMinutes,
      if (userVolumeSizeGib != null) 'UserVolumeSizeGib': userVolumeSizeGib,
    };
  }
}

/// @nodoc
class DataReplication {
  static const noReplication = DataReplication._('NO_REPLICATION');
  static const primaryAsSource = DataReplication._('PRIMARY_AS_SOURCE');

  final String value;

  const DataReplication._(this.value);

  static const values = [noReplication, primaryAsSource];

  static DataReplication fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DataReplication._(value));

  @override
  bool operator ==(other) => other is DataReplication && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class RunningMode {
  static const autoStop = RunningMode._('AUTO_STOP');
  static const alwaysOn = RunningMode._('ALWAYS_ON');
  static const manual = RunningMode._('MANUAL');

  final String value;

  const RunningMode._(this.value);

  static const values = [autoStop, alwaysOn, manual];

  static RunningMode fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => RunningMode._(value));

  @override
  bool operator ==(other) => other is RunningMode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class Compute {
  static const $value = Compute._('VALUE');
  static const standard = Compute._('STANDARD');
  static const performance = Compute._('PERFORMANCE');
  static const power = Compute._('POWER');
  static const graphics = Compute._('GRAPHICS');
  static const powerpro = Compute._('POWERPRO');
  static const generalpurpose_4xlarge = Compute._('GENERALPURPOSE_4XLARGE');
  static const generalpurpose_8xlarge = Compute._('GENERALPURPOSE_8XLARGE');
  static const graphicspro = Compute._('GRAPHICSPRO');
  static const graphicsG4dn = Compute._('GRAPHICS_G4DN');
  static const graphicsproG4dn = Compute._('GRAPHICSPRO_G4DN');
  static const graphicsG6Xlarge = Compute._('GRAPHICS_G6_XLARGE');
  static const graphicsG6_2xlarge = Compute._('GRAPHICS_G6_2XLARGE');
  static const graphicsG6_4xlarge = Compute._('GRAPHICS_G6_4XLARGE');
  static const graphicsG6_8xlarge = Compute._('GRAPHICS_G6_8XLARGE');
  static const graphicsG6_16xlarge = Compute._('GRAPHICS_G6_16XLARGE');
  static const graphicsGr6_4xlarge = Compute._('GRAPHICS_GR6_4XLARGE');
  static const graphicsGr6_8xlarge = Compute._('GRAPHICS_GR6_8XLARGE');
  static const graphicsG6fLarge = Compute._('GRAPHICS_G6F_LARGE');
  static const graphicsG6fXlarge = Compute._('GRAPHICS_G6F_XLARGE');
  static const graphicsG6f_2xlarge = Compute._('GRAPHICS_G6F_2XLARGE');
  static const graphicsG6f_4xlarge = Compute._('GRAPHICS_G6F_4XLARGE');
  static const graphicsGr6f_4xlarge = Compute._('GRAPHICS_GR6F_4XLARGE');

  final String value;

  const Compute._(this.value);

  static const values = [
    $value,
    standard,
    performance,
    power,
    graphics,
    powerpro,
    generalpurpose_4xlarge,
    generalpurpose_8xlarge,
    graphicspro,
    graphicsG4dn,
    graphicsproG4dn,
    graphicsG6Xlarge,
    graphicsG6_2xlarge,
    graphicsG6_4xlarge,
    graphicsG6_8xlarge,
    graphicsG6_16xlarge,
    graphicsGr6_4xlarge,
    graphicsGr6_8xlarge,
    graphicsG6fLarge,
    graphicsG6fXlarge,
    graphicsG6f_2xlarge,
    graphicsG6f_4xlarge,
    graphicsGr6f_4xlarge
  ];

  static Compute fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => Compute._(value));

  @override
  bool operator ==(other) => other is Compute && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class OperatingSystemName {
  static const amazonLinux_2 = OperatingSystemName._('AMAZON_LINUX_2');
  static const ubuntu_18_04 = OperatingSystemName._('UBUNTU_18_04');
  static const ubuntu_20_04 = OperatingSystemName._('UBUNTU_20_04');
  static const ubuntu_22_04 = OperatingSystemName._('UBUNTU_22_04');
  static const unknown = OperatingSystemName._('UNKNOWN');
  static const windows_10 = OperatingSystemName._('WINDOWS_10');
  static const windows_11 = OperatingSystemName._('WINDOWS_11');
  static const windows_7 = OperatingSystemName._('WINDOWS_7');
  static const windowsServer_2016 =
      OperatingSystemName._('WINDOWS_SERVER_2016');
  static const windowsServer_2019 =
      OperatingSystemName._('WINDOWS_SERVER_2019');
  static const windowsServer_2022 =
      OperatingSystemName._('WINDOWS_SERVER_2022');
  static const windowsServer_2025 =
      OperatingSystemName._('WINDOWS_SERVER_2025');
  static const rhel_8 = OperatingSystemName._('RHEL_8');
  static const rocky_8 = OperatingSystemName._('ROCKY_8');

  final String value;

  const OperatingSystemName._(this.value);

  static const values = [
    amazonLinux_2,
    ubuntu_18_04,
    ubuntu_20_04,
    ubuntu_22_04,
    unknown,
    windows_10,
    windows_11,
    windows_7,
    windowsServer_2016,
    windowsServer_2019,
    windowsServer_2022,
    windowsServer_2025,
    rhel_8,
    rocky_8
  ];

  static OperatingSystemName fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => OperatingSystemName._(value));

  @override
  bool operator ==(other) =>
      other is OperatingSystemName && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the Global Accelerator for WorkSpaces.
///
/// @nodoc
class GlobalAcceleratorForWorkSpace {
  /// Indicates if Global Accelerator for WorkSpaces is enabled, disabled, or the
  /// same mode as the associated directory.
  final AGAModeForWorkSpaceEnum mode;

  /// Indicates the preferred protocol for Global Accelerator.
  final AGAPreferredProtocolForWorkSpace? preferredProtocol;

  GlobalAcceleratorForWorkSpace({
    required this.mode,
    this.preferredProtocol,
  });

  factory GlobalAcceleratorForWorkSpace.fromJson(Map<String, dynamic> json) {
    return GlobalAcceleratorForWorkSpace(
      mode: AGAModeForWorkSpaceEnum.fromString((json['Mode'] as String?) ?? ''),
      preferredProtocol: (json['PreferredProtocol'] as String?)
          ?.let(AGAPreferredProtocolForWorkSpace.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final mode = this.mode;
    final preferredProtocol = this.preferredProtocol;
    return {
      'Mode': mode.value,
      if (preferredProtocol != null)
        'PreferredProtocol': preferredProtocol.value,
    };
  }
}

/// @nodoc
class AGAModeForWorkSpaceEnum {
  static const enabledAuto = AGAModeForWorkSpaceEnum._('ENABLED_AUTO');
  static const disabled = AGAModeForWorkSpaceEnum._('DISABLED');
  static const inherited = AGAModeForWorkSpaceEnum._('INHERITED');

  final String value;

  const AGAModeForWorkSpaceEnum._(this.value);

  static const values = [enabledAuto, disabled, inherited];

  static AGAModeForWorkSpaceEnum fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AGAModeForWorkSpaceEnum._(value));

  @override
  bool operator ==(other) =>
      other is AGAModeForWorkSpaceEnum && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AGAPreferredProtocolForWorkSpace {
  static const tcp = AGAPreferredProtocolForWorkSpace._('TCP');
  static const none = AGAPreferredProtocolForWorkSpace._('NONE');
  static const inherited = AGAPreferredProtocolForWorkSpace._('INHERITED');

  final String value;

  const AGAPreferredProtocolForWorkSpace._(this.value);

  static const values = [tcp, none, inherited];

  static AGAPreferredProtocolForWorkSpace fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AGAPreferredProtocolForWorkSpace._(value));

  @override
  bool operator ==(other) =>
      other is AGAPreferredProtocolForWorkSpace && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class Protocol {
  static const pcoip = Protocol._('PCOIP');
  static const wsp = Protocol._('WSP');

  final String value;

  const Protocol._(this.value);

  static const values = [pcoip, wsp];

  static Protocol fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => Protocol._(value));

  @override
  bool operator ==(other) => other is Protocol && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the default properties that are used for creating WorkSpaces. For
/// more information, see <a
/// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/update-directory-details.html">Update
/// Directory Details for Your WorkSpaces</a>.
///
/// @nodoc
class WorkspaceCreationProperties {
  /// The identifier of your custom security group.
  final String? customSecurityGroupId;

  /// The default organizational unit (OU) for your WorkSpaces directories. This
  /// string must be the full Lightweight Directory Access Protocol (LDAP)
  /// distinguished name for the target domain and OU. It must be in the form
  /// <code>"OU=<i>value</i>,DC=<i>value</i>,DC=<i>value</i>"</code>, where
  /// <i>value</i> is any string of characters, and the number of domain
  /// components (DCs) is two or more. For example,
  /// <code>OU=WorkSpaces_machines,DC=machines,DC=example,DC=com</code>.
  /// <important>
  /// <ul>
  /// <li>
  /// To avoid errors, certain characters in the distinguished name must be
  /// escaped. For more information, see <a
  /// href="https://docs.microsoft.com/previous-versions/windows/desktop/ldap/distinguished-names">
  /// Distinguished Names</a> in the Microsoft documentation.
  /// </li>
  /// <li>
  /// The API doesn't validate whether the OU exists.
  /// </li>
  /// </ul> </important>
  final String? defaultOu;

  /// Indicates whether internet access is enabled for your WorkSpaces.
  final bool? enableInternetAccess;

  /// Indicates whether maintenance mode is enabled for your WorkSpaces. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/workspace-maintenance.html">WorkSpace
  /// Maintenance</a>.
  final bool? enableMaintenanceMode;

  /// Indicates the IAM role ARN of the instance.
  final String? instanceIamRoleArn;

  /// Indicates whether users are local administrators of their WorkSpaces.
  final bool? userEnabledAsLocalAdministrator;

  WorkspaceCreationProperties({
    this.customSecurityGroupId,
    this.defaultOu,
    this.enableInternetAccess,
    this.enableMaintenanceMode,
    this.instanceIamRoleArn,
    this.userEnabledAsLocalAdministrator,
  });

  Map<String, dynamic> toJson() {
    final customSecurityGroupId = this.customSecurityGroupId;
    final defaultOu = this.defaultOu;
    final enableInternetAccess = this.enableInternetAccess;
    final enableMaintenanceMode = this.enableMaintenanceMode;
    final instanceIamRoleArn = this.instanceIamRoleArn;
    final userEnabledAsLocalAdministrator =
        this.userEnabledAsLocalAdministrator;
    return {
      if (customSecurityGroupId != null)
        'CustomSecurityGroupId': customSecurityGroupId,
      if (defaultOu != null) 'DefaultOu': defaultOu,
      if (enableInternetAccess != null)
        'EnableInternetAccess': enableInternetAccess,
      if (enableMaintenanceMode != null)
        'EnableMaintenanceMode': enableMaintenanceMode,
      if (instanceIamRoleArn != null) 'InstanceIamRoleArn': instanceIamRoleArn,
      if (userEnabledAsLocalAdministrator != null)
        'UserEnabledAsLocalAdministrator': userEnabledAsLocalAdministrator,
    };
  }
}

/// The device types and operating systems that can be used to access a
/// WorkSpace. For more information, see <a
/// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/workspaces-network-requirements.html">Amazon
/// WorkSpaces Client Network Requirements</a>.
///
/// @nodoc
class WorkspaceAccessProperties {
  /// Specifies the configuration for accessing the WorkSpace.
  final AccessEndpointConfig? accessEndpointConfig;

  /// Indicates whether users can use Android and Android-compatible Chrome OS
  /// devices to access their WorkSpaces.
  final AccessPropertyValue? deviceTypeAndroid;

  /// Indicates whether users can use Chromebooks to access their WorkSpaces.
  final AccessPropertyValue? deviceTypeChromeOs;

  /// Indicates whether users can use iOS devices to access their WorkSpaces.
  final AccessPropertyValue? deviceTypeIos;

  /// Indicates whether users can use Linux clients to access their WorkSpaces.
  final AccessPropertyValue? deviceTypeLinux;

  /// Indicates whether users can use macOS clients to access their WorkSpaces.
  final AccessPropertyValue? deviceTypeOsx;

  /// Indicates whether users can access their WorkSpaces through a web browser.
  final AccessPropertyValue? deviceTypeWeb;

  /// Indicates whether users can use Windows clients to access their WorkSpaces.
  final AccessPropertyValue? deviceTypeWindows;

  /// Indicates whether users can access their WorkSpaces through a WorkSpaces
  /// Thin Client.
  final AccessPropertyValue? deviceTypeWorkSpacesThinClient;

  /// Indicates whether users can use zero client devices to access their
  /// WorkSpaces.
  final AccessPropertyValue? deviceTypeZeroClient;

  WorkspaceAccessProperties({
    this.accessEndpointConfig,
    this.deviceTypeAndroid,
    this.deviceTypeChromeOs,
    this.deviceTypeIos,
    this.deviceTypeLinux,
    this.deviceTypeOsx,
    this.deviceTypeWeb,
    this.deviceTypeWindows,
    this.deviceTypeWorkSpacesThinClient,
    this.deviceTypeZeroClient,
  });

  factory WorkspaceAccessProperties.fromJson(Map<String, dynamic> json) {
    return WorkspaceAccessProperties(
      accessEndpointConfig: json['AccessEndpointConfig'] != null
          ? AccessEndpointConfig.fromJson(
              json['AccessEndpointConfig'] as Map<String, dynamic>)
          : null,
      deviceTypeAndroid: (json['DeviceTypeAndroid'] as String?)
          ?.let(AccessPropertyValue.fromString),
      deviceTypeChromeOs: (json['DeviceTypeChromeOs'] as String?)
          ?.let(AccessPropertyValue.fromString),
      deviceTypeIos: (json['DeviceTypeIos'] as String?)
          ?.let(AccessPropertyValue.fromString),
      deviceTypeLinux: (json['DeviceTypeLinux'] as String?)
          ?.let(AccessPropertyValue.fromString),
      deviceTypeOsx: (json['DeviceTypeOsx'] as String?)
          ?.let(AccessPropertyValue.fromString),
      deviceTypeWeb: (json['DeviceTypeWeb'] as String?)
          ?.let(AccessPropertyValue.fromString),
      deviceTypeWindows: (json['DeviceTypeWindows'] as String?)
          ?.let(AccessPropertyValue.fromString),
      deviceTypeWorkSpacesThinClient:
          (json['DeviceTypeWorkSpacesThinClient'] as String?)
              ?.let(AccessPropertyValue.fromString),
      deviceTypeZeroClient: (json['DeviceTypeZeroClient'] as String?)
          ?.let(AccessPropertyValue.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final accessEndpointConfig = this.accessEndpointConfig;
    final deviceTypeAndroid = this.deviceTypeAndroid;
    final deviceTypeChromeOs = this.deviceTypeChromeOs;
    final deviceTypeIos = this.deviceTypeIos;
    final deviceTypeLinux = this.deviceTypeLinux;
    final deviceTypeOsx = this.deviceTypeOsx;
    final deviceTypeWeb = this.deviceTypeWeb;
    final deviceTypeWindows = this.deviceTypeWindows;
    final deviceTypeWorkSpacesThinClient = this.deviceTypeWorkSpacesThinClient;
    final deviceTypeZeroClient = this.deviceTypeZeroClient;
    return {
      if (accessEndpointConfig != null)
        'AccessEndpointConfig': accessEndpointConfig,
      if (deviceTypeAndroid != null)
        'DeviceTypeAndroid': deviceTypeAndroid.value,
      if (deviceTypeChromeOs != null)
        'DeviceTypeChromeOs': deviceTypeChromeOs.value,
      if (deviceTypeIos != null) 'DeviceTypeIos': deviceTypeIos.value,
      if (deviceTypeLinux != null) 'DeviceTypeLinux': deviceTypeLinux.value,
      if (deviceTypeOsx != null) 'DeviceTypeOsx': deviceTypeOsx.value,
      if (deviceTypeWeb != null) 'DeviceTypeWeb': deviceTypeWeb.value,
      if (deviceTypeWindows != null)
        'DeviceTypeWindows': deviceTypeWindows.value,
      if (deviceTypeWorkSpacesThinClient != null)
        'DeviceTypeWorkSpacesThinClient': deviceTypeWorkSpacesThinClient.value,
      if (deviceTypeZeroClient != null)
        'DeviceTypeZeroClient': deviceTypeZeroClient.value,
    };
  }
}

/// @nodoc
class AccessPropertyValue {
  static const allow = AccessPropertyValue._('ALLOW');
  static const deny = AccessPropertyValue._('DENY');

  final String value;

  const AccessPropertyValue._(this.value);

  static const values = [allow, deny];

  static AccessPropertyValue fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AccessPropertyValue._(value));

  @override
  bool operator ==(other) =>
      other is AccessPropertyValue && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the access endpoint configuration for a WorkSpace.
///
/// @nodoc
class AccessEndpointConfig {
  /// Indicates a list of access endpoints associated with this directory.
  final List<AccessEndpoint> accessEndpoints;

  /// Indicates a list of protocols that fallback to using the public Internet
  /// when streaming over a VPC endpoint is not available.
  final List<InternetFallbackProtocol>? internetFallbackProtocols;

  AccessEndpointConfig({
    required this.accessEndpoints,
    this.internetFallbackProtocols,
  });

  factory AccessEndpointConfig.fromJson(Map<String, dynamic> json) {
    return AccessEndpointConfig(
      accessEndpoints: ((json['AccessEndpoints'] as List?) ?? const [])
          .nonNulls
          .map((e) => AccessEndpoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      internetFallbackProtocols: (json['InternetFallbackProtocols'] as List?)
          ?.nonNulls
          .map((e) => InternetFallbackProtocol.fromString((e as String)))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final accessEndpoints = this.accessEndpoints;
    final internetFallbackProtocols = this.internetFallbackProtocols;
    return {
      'AccessEndpoints': accessEndpoints,
      if (internetFallbackProtocols != null)
        'InternetFallbackProtocols':
            internetFallbackProtocols.map((e) => e.value).toList(),
    };
  }
}

/// @nodoc
class InternetFallbackProtocol {
  static const pcoip = InternetFallbackProtocol._('PCOIP');

  final String value;

  const InternetFallbackProtocol._(this.value);

  static const values = [pcoip];

  static InternetFallbackProtocol fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => InternetFallbackProtocol._(value));

  @override
  bool operator ==(other) =>
      other is InternetFallbackProtocol && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the access type and endpoint for a WorkSpace.
///
/// @nodoc
class AccessEndpoint {
  /// Indicates the type of access endpoint.
  final AccessEndpointType? accessEndpointType;

  /// Indicates the VPC endpoint to use for access.
  final String? vpcEndpointId;

  AccessEndpoint({
    this.accessEndpointType,
    this.vpcEndpointId,
  });

  factory AccessEndpoint.fromJson(Map<String, dynamic> json) {
    return AccessEndpoint(
      accessEndpointType: (json['AccessEndpointType'] as String?)
          ?.let(AccessEndpointType.fromString),
      vpcEndpointId: json['VpcEndpointId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accessEndpointType = this.accessEndpointType;
    final vpcEndpointId = this.vpcEndpointId;
    return {
      if (accessEndpointType != null)
        'AccessEndpointType': accessEndpointType.value,
      if (vpcEndpointId != null) 'VpcEndpointId': vpcEndpointId,
    };
  }
}

/// @nodoc
class AccessEndpointType {
  static const streamingWsp = AccessEndpointType._('STREAMING_WSP');

  final String value;

  const AccessEndpointType._(this.value);

  static const values = [streamingWsp];

  static AccessEndpointType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AccessEndpointType._(value));

  @override
  bool operator ==(other) =>
      other is AccessEndpointType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the streaming properties.
///
/// @nodoc
class StreamingProperties {
  /// Indicates the Global Accelerator properties.
  final GlobalAcceleratorForDirectory? globalAccelerator;

  /// Indicates the storage connector used
  final List<StorageConnector>? storageConnectors;

  /// Indicates the type of preferred protocol for the streaming experience.
  final StreamingExperiencePreferredProtocolEnum?
      streamingExperiencePreferredProtocol;

  /// Indicates the permission settings asscoiated with the user.
  final List<UserSetting>? userSettings;

  StreamingProperties({
    this.globalAccelerator,
    this.storageConnectors,
    this.streamingExperiencePreferredProtocol,
    this.userSettings,
  });

  factory StreamingProperties.fromJson(Map<String, dynamic> json) {
    return StreamingProperties(
      globalAccelerator: json['GlobalAccelerator'] != null
          ? GlobalAcceleratorForDirectory.fromJson(
              json['GlobalAccelerator'] as Map<String, dynamic>)
          : null,
      storageConnectors: (json['StorageConnectors'] as List?)
          ?.nonNulls
          .map((e) => StorageConnector.fromJson(e as Map<String, dynamic>))
          .toList(),
      streamingExperiencePreferredProtocol:
          (json['StreamingExperiencePreferredProtocol'] as String?)
              ?.let(StreamingExperiencePreferredProtocolEnum.fromString),
      userSettings: (json['UserSettings'] as List?)
          ?.nonNulls
          .map((e) => UserSetting.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final globalAccelerator = this.globalAccelerator;
    final storageConnectors = this.storageConnectors;
    final streamingExperiencePreferredProtocol =
        this.streamingExperiencePreferredProtocol;
    final userSettings = this.userSettings;
    return {
      if (globalAccelerator != null) 'GlobalAccelerator': globalAccelerator,
      if (storageConnectors != null) 'StorageConnectors': storageConnectors,
      if (streamingExperiencePreferredProtocol != null)
        'StreamingExperiencePreferredProtocol':
            streamingExperiencePreferredProtocol.value,
      if (userSettings != null) 'UserSettings': userSettings,
    };
  }
}

/// @nodoc
class StreamingExperiencePreferredProtocolEnum {
  static const tcp = StreamingExperiencePreferredProtocolEnum._('TCP');
  static const udp = StreamingExperiencePreferredProtocolEnum._('UDP');

  final String value;

  const StreamingExperiencePreferredProtocolEnum._(this.value);

  static const values = [tcp, udp];

  static StreamingExperiencePreferredProtocolEnum fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StreamingExperiencePreferredProtocolEnum._(value));

  @override
  bool operator ==(other) =>
      other is StreamingExperiencePreferredProtocolEnum && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the Global Accelerator for directory
///
/// @nodoc
class GlobalAcceleratorForDirectory {
  /// Indicates if Global Accelerator for directory is enabled or disabled.
  final AGAModeForDirectoryEnum mode;

  /// Indicates the preferred protocol for Global Accelerator.
  final AGAPreferredProtocolForDirectory? preferredProtocol;

  GlobalAcceleratorForDirectory({
    required this.mode,
    this.preferredProtocol,
  });

  factory GlobalAcceleratorForDirectory.fromJson(Map<String, dynamic> json) {
    return GlobalAcceleratorForDirectory(
      mode: AGAModeForDirectoryEnum.fromString((json['Mode'] as String?) ?? ''),
      preferredProtocol: (json['PreferredProtocol'] as String?)
          ?.let(AGAPreferredProtocolForDirectory.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final mode = this.mode;
    final preferredProtocol = this.preferredProtocol;
    return {
      'Mode': mode.value,
      if (preferredProtocol != null)
        'PreferredProtocol': preferredProtocol.value,
    };
  }
}

/// @nodoc
class AGAModeForDirectoryEnum {
  static const enabledAuto = AGAModeForDirectoryEnum._('ENABLED_AUTO');
  static const disabled = AGAModeForDirectoryEnum._('DISABLED');

  final String value;

  const AGAModeForDirectoryEnum._(this.value);

  static const values = [enabledAuto, disabled];

  static AGAModeForDirectoryEnum fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AGAModeForDirectoryEnum._(value));

  @override
  bool operator ==(other) =>
      other is AGAModeForDirectoryEnum && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AGAPreferredProtocolForDirectory {
  static const tcp = AGAPreferredProtocolForDirectory._('TCP');
  static const none = AGAPreferredProtocolForDirectory._('NONE');

  final String value;

  const AGAPreferredProtocolForDirectory._(this.value);

  static const values = [tcp, none];

  static AGAPreferredProtocolForDirectory fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AGAPreferredProtocolForDirectory._(value));

  @override
  bool operator ==(other) =>
      other is AGAPreferredProtocolForDirectory && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the storage connector.
///
/// @nodoc
class StorageConnector {
  /// The type of connector used to save user files.
  final StorageConnectorTypeEnum connectorType;

  /// Indicates if the storage connetor is enabled or disabled.
  final StorageConnectorStatusEnum status;

  StorageConnector({
    required this.connectorType,
    required this.status,
  });

  factory StorageConnector.fromJson(Map<String, dynamic> json) {
    return StorageConnector(
      connectorType: StorageConnectorTypeEnum.fromString(
          (json['ConnectorType'] as String?) ?? ''),
      status: StorageConnectorStatusEnum.fromString(
          (json['Status'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final connectorType = this.connectorType;
    final status = this.status;
    return {
      'ConnectorType': connectorType.value,
      'Status': status.value,
    };
  }
}

/// @nodoc
class StorageConnectorTypeEnum {
  static const homeFolder = StorageConnectorTypeEnum._('HOME_FOLDER');

  final String value;

  const StorageConnectorTypeEnum._(this.value);

  static const values = [homeFolder];

  static StorageConnectorTypeEnum fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StorageConnectorTypeEnum._(value));

  @override
  bool operator ==(other) =>
      other is StorageConnectorTypeEnum && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class StorageConnectorStatusEnum {
  static const enabled = StorageConnectorStatusEnum._('ENABLED');
  static const disabled = StorageConnectorStatusEnum._('DISABLED');

  final String value;

  const StorageConnectorStatusEnum._(this.value);

  static const values = [enabled, disabled];

  static StorageConnectorStatusEnum fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StorageConnectorStatusEnum._(value));

  @override
  bool operator ==(other) =>
      other is StorageConnectorStatusEnum && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information about the user's permission settings.
///
/// @nodoc
class UserSetting {
  /// Indicates the type of action.
  final UserSettingActionEnum action;

  /// Indicates if the setting is enabled or disabled.
  final UserSettingPermissionEnum permission;

  /// Indicates the maximum character length for the specified user setting.
  final int? maximumLength;

  UserSetting({
    required this.action,
    required this.permission,
    this.maximumLength,
  });

  factory UserSetting.fromJson(Map<String, dynamic> json) {
    return UserSetting(
      action:
          UserSettingActionEnum.fromString((json['Action'] as String?) ?? ''),
      permission: UserSettingPermissionEnum.fromString(
          (json['Permission'] as String?) ?? ''),
      maximumLength: json['MaximumLength'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final action = this.action;
    final permission = this.permission;
    final maximumLength = this.maximumLength;
    return {
      'Action': action.value,
      'Permission': permission.value,
      if (maximumLength != null) 'MaximumLength': maximumLength,
    };
  }
}

/// @nodoc
class UserSettingActionEnum {
  static const clipboardCopyFromLocalDevice =
      UserSettingActionEnum._('CLIPBOARD_COPY_FROM_LOCAL_DEVICE');
  static const clipboardCopyToLocalDevice =
      UserSettingActionEnum._('CLIPBOARD_COPY_TO_LOCAL_DEVICE');
  static const printingToLocalDevice =
      UserSettingActionEnum._('PRINTING_TO_LOCAL_DEVICE');
  static const smartCard = UserSettingActionEnum._('SMART_CARD');

  final String value;

  const UserSettingActionEnum._(this.value);

  static const values = [
    clipboardCopyFromLocalDevice,
    clipboardCopyToLocalDevice,
    printingToLocalDevice,
    smartCard
  ];

  static UserSettingActionEnum fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => UserSettingActionEnum._(value));

  @override
  bool operator ==(other) =>
      other is UserSettingActionEnum && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class UserSettingPermissionEnum {
  static const enabled = UserSettingPermissionEnum._('ENABLED');
  static const disabled = UserSettingPermissionEnum._('DISABLED');

  final String value;

  const UserSettingPermissionEnum._(this.value);

  static const values = [enabled, disabled];

  static UserSettingPermissionEnum fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => UserSettingPermissionEnum._(value));

  @override
  bool operator ==(other) =>
      other is UserSettingPermissionEnum && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the self-service permissions for a directory. For more
/// information, see <a
/// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/enable-user-self-service-workspace-management.html">Enable
/// Self-Service WorkSpace Management Capabilities for Your Users</a>.
///
/// @nodoc
class SelfservicePermissions {
  /// Specifies whether users can change the compute type (bundle) for their
  /// WorkSpace.
  final ReconnectEnum? changeComputeType;

  /// Specifies whether users can increase the volume size of the drives on their
  /// WorkSpace.
  final ReconnectEnum? increaseVolumeSize;

  /// Specifies whether users can rebuild the operating system of a WorkSpace to
  /// its original state.
  final ReconnectEnum? rebuildWorkspace;

  /// Specifies whether users can restart their WorkSpace.
  final ReconnectEnum? restartWorkspace;

  /// Specifies whether users can switch the running mode of their WorkSpace.
  final ReconnectEnum? switchRunningMode;

  SelfservicePermissions({
    this.changeComputeType,
    this.increaseVolumeSize,
    this.rebuildWorkspace,
    this.restartWorkspace,
    this.switchRunningMode,
  });

  factory SelfservicePermissions.fromJson(Map<String, dynamic> json) {
    return SelfservicePermissions(
      changeComputeType:
          (json['ChangeComputeType'] as String?)?.let(ReconnectEnum.fromString),
      increaseVolumeSize: (json['IncreaseVolumeSize'] as String?)
          ?.let(ReconnectEnum.fromString),
      rebuildWorkspace:
          (json['RebuildWorkspace'] as String?)?.let(ReconnectEnum.fromString),
      restartWorkspace:
          (json['RestartWorkspace'] as String?)?.let(ReconnectEnum.fromString),
      switchRunningMode:
          (json['SwitchRunningMode'] as String?)?.let(ReconnectEnum.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final changeComputeType = this.changeComputeType;
    final increaseVolumeSize = this.increaseVolumeSize;
    final rebuildWorkspace = this.rebuildWorkspace;
    final restartWorkspace = this.restartWorkspace;
    final switchRunningMode = this.switchRunningMode;
    return {
      if (changeComputeType != null)
        'ChangeComputeType': changeComputeType.value,
      if (increaseVolumeSize != null)
        'IncreaseVolumeSize': increaseVolumeSize.value,
      if (rebuildWorkspace != null) 'RebuildWorkspace': rebuildWorkspace.value,
      if (restartWorkspace != null) 'RestartWorkspace': restartWorkspace.value,
      if (switchRunningMode != null)
        'SwitchRunningMode': switchRunningMode.value,
    };
  }
}

/// @nodoc
class ReconnectEnum {
  static const enabled = ReconnectEnum._('ENABLED');
  static const disabled = ReconnectEnum._('DISABLED');

  final String value;

  const ReconnectEnum._(this.value);

  static const values = [enabled, disabled];

  static ReconnectEnum fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ReconnectEnum._(value));

  @override
  bool operator ==(other) => other is ReconnectEnum && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the enablement status, user access URL, and relay state parameter
/// name that are used for configuring federation with an SAML 2.0 identity
/// provider.
///
/// @nodoc
class SamlProperties {
  /// The relay state parameter name supported by the SAML 2.0 identity provider
  /// (IdP). When the end user is redirected to the user access URL from the
  /// WorkSpaces client application, this relay state parameter name is appended
  /// as a query parameter to the URL along with the relay state endpoint to
  /// return the user to the client application session.
  ///
  /// To use SAML 2.0 authentication with WorkSpaces, the IdP must support
  /// IdP-initiated deep linking for the relay state URL. Consult your IdP
  /// documentation for more information.
  final String? relayStateParameterName;

  /// Indicates the status of SAML 2.0 authentication. These statuses include the
  /// following.
  ///
  /// <ul>
  /// <li>
  /// If the setting is <code>DISABLED</code>, end users will be directed to login
  /// with their directory credentials.
  /// </li>
  /// <li>
  /// If the setting is <code>ENABLED</code>, end users will be directed to login
  /// via the user access URL. Users attempting to connect to WorkSpaces from a
  /// client application that does not support SAML 2.0 authentication will not be
  /// able to connect.
  /// </li>
  /// <li>
  /// If the setting is <code>ENABLED_WITH_DIRECTORY_LOGIN_FALLBACK</code>, end
  /// users will be directed to login via the user access URL on supported client
  /// applications, but will not prevent clients that do not support SAML 2.0
  /// authentication from connecting as if SAML 2.0 authentication was disabled.
  /// </li>
  /// </ul>
  final SamlStatusEnum? status;

  /// The SAML 2.0 identity provider (IdP) user access URL is the URL a user would
  /// navigate to in their web browser in order to federate from the IdP and
  /// directly access the application, without any SAML 2.0 service provider (SP)
  /// bindings.
  final String? userAccessUrl;

  SamlProperties({
    this.relayStateParameterName,
    this.status,
    this.userAccessUrl,
  });

  factory SamlProperties.fromJson(Map<String, dynamic> json) {
    return SamlProperties(
      relayStateParameterName: json['RelayStateParameterName'] as String?,
      status: (json['Status'] as String?)?.let(SamlStatusEnum.fromString),
      userAccessUrl: json['UserAccessUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final relayStateParameterName = this.relayStateParameterName;
    final status = this.status;
    final userAccessUrl = this.userAccessUrl;
    return {
      if (relayStateParameterName != null)
        'RelayStateParameterName': relayStateParameterName,
      if (status != null) 'Status': status.value,
      if (userAccessUrl != null) 'UserAccessUrl': userAccessUrl,
    };
  }
}

/// @nodoc
class DeletableSamlProperty {
  static const samlPropertiesUserAccessUrl =
      DeletableSamlProperty._('SAML_PROPERTIES_USER_ACCESS_URL');
  static const samlPropertiesRelayStateParameterName =
      DeletableSamlProperty._('SAML_PROPERTIES_RELAY_STATE_PARAMETER_NAME');

  final String value;

  const DeletableSamlProperty._(this.value);

  static const values = [
    samlPropertiesUserAccessUrl,
    samlPropertiesRelayStateParameterName
  ];

  static DeletableSamlProperty fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DeletableSamlProperty._(value));

  @override
  bool operator ==(other) =>
      other is DeletableSamlProperty && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class SamlStatusEnum {
  static const disabled = SamlStatusEnum._('DISABLED');
  static const enabled = SamlStatusEnum._('ENABLED');
  static const enabledWithDirectoryLoginFallback =
      SamlStatusEnum._('ENABLED_WITH_DIRECTORY_LOGIN_FALLBACK');

  final String value;

  const SamlStatusEnum._(this.value);

  static const values = [disabled, enabled, enabledWithDirectoryLoginFallback];

  static SamlStatusEnum fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => SamlStatusEnum._(value));

  @override
  bool operator ==(other) => other is SamlStatusEnum && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class EndpointEncryptionMode {
  static const standardTls = EndpointEncryptionMode._('STANDARD_TLS');
  static const fipsValidated = EndpointEncryptionMode._('FIPS_VALIDATED');

  final String value;

  const EndpointEncryptionMode._(this.value);

  static const values = [standardTls, fipsValidated];

  static EndpointEncryptionMode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => EndpointEncryptionMode._(value));

  @override
  bool operator ==(other) =>
      other is EndpointEncryptionMode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes an Amazon WorkSpaces client.
///
/// @nodoc
class ClientProperties {
  /// The client experience policy that determines which client experience the
  /// user sees. Administrators can set this policy to control the client
  /// experience for users in a directory. Valid values include
  /// <code>FORCE_CLASSIC</code>, <code>FORCE_UI_2026</code>, and
  /// <code>USER_CHOICE</code>.
  final String? clientExperiencePolicy;

  /// Specifies whether users can upload diagnostic log files of Amazon WorkSpaces
  /// client directly to WorkSpaces to troubleshoot issues when using the
  /// WorkSpaces client. When enabled, the log files will be sent to WorkSpaces
  /// automatically and will be applied to all users in the specified directory.
  final LogUploadEnum? logUploadEnabled;

  /// Specifies whether users can cache their credentials on the Amazon WorkSpaces
  /// client. When enabled, users can choose to reconnect to their WorkSpaces
  /// without re-entering their credentials.
  final ReconnectEnum? reconnectEnabled;

  ClientProperties({
    this.clientExperiencePolicy,
    this.logUploadEnabled,
    this.reconnectEnabled,
  });

  factory ClientProperties.fromJson(Map<String, dynamic> json) {
    return ClientProperties(
      clientExperiencePolicy: json['ClientExperiencePolicy'] as String?,
      logUploadEnabled:
          (json['LogUploadEnabled'] as String?)?.let(LogUploadEnum.fromString),
      reconnectEnabled:
          (json['ReconnectEnabled'] as String?)?.let(ReconnectEnum.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final clientExperiencePolicy = this.clientExperiencePolicy;
    final logUploadEnabled = this.logUploadEnabled;
    final reconnectEnabled = this.reconnectEnabled;
    return {
      if (clientExperiencePolicy != null)
        'ClientExperiencePolicy': clientExperiencePolicy,
      if (logUploadEnabled != null) 'LogUploadEnabled': logUploadEnabled.value,
      if (reconnectEnabled != null) 'ReconnectEnabled': reconnectEnabled.value,
    };
  }
}

/// @nodoc
class LogUploadEnum {
  static const enabled = LogUploadEnum._('ENABLED');
  static const disabled = LogUploadEnum._('DISABLED');

  final String value;

  const LogUploadEnum._(this.value);

  static const values = [enabled, disabled];

  static LogUploadEnum fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => LogUploadEnum._(value));

  @override
  bool operator ==(other) => other is LogUploadEnum && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the properties of the certificate-based authentication you want to
/// use with your WorkSpaces.
///
/// @nodoc
class CertificateBasedAuthProperties {
  /// The Amazon Resource Name (ARN) of the Amazon Web Services Certificate
  /// Manager Private CA resource.
  final String? certificateAuthorityArn;

  /// The status of the certificate-based authentication properties.
  final CertificateBasedAuthStatusEnum? status;

  CertificateBasedAuthProperties({
    this.certificateAuthorityArn,
    this.status,
  });

  factory CertificateBasedAuthProperties.fromJson(Map<String, dynamic> json) {
    return CertificateBasedAuthProperties(
      certificateAuthorityArn: json['CertificateAuthorityArn'] as String?,
      status: (json['Status'] as String?)
          ?.let(CertificateBasedAuthStatusEnum.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final certificateAuthorityArn = this.certificateAuthorityArn;
    final status = this.status;
    return {
      if (certificateAuthorityArn != null)
        'CertificateAuthorityArn': certificateAuthorityArn,
      if (status != null) 'Status': status.value,
    };
  }
}

/// @nodoc
class DeletableCertificateBasedAuthProperty {
  static const certificateBasedAuthPropertiesCertificateAuthorityArn =
      DeletableCertificateBasedAuthProperty._(
          'CERTIFICATE_BASED_AUTH_PROPERTIES_CERTIFICATE_AUTHORITY_ARN');

  final String value;

  const DeletableCertificateBasedAuthProperty._(this.value);

  static const values = [certificateBasedAuthPropertiesCertificateAuthorityArn];

  static DeletableCertificateBasedAuthProperty fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DeletableCertificateBasedAuthProperty._(value));

  @override
  bool operator ==(other) =>
      other is DeletableCertificateBasedAuthProperty && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class CertificateBasedAuthStatusEnum {
  static const disabled = CertificateBasedAuthStatusEnum._('DISABLED');
  static const enabled = CertificateBasedAuthStatusEnum._('ENABLED');

  final String value;

  const CertificateBasedAuthStatusEnum._(this.value);

  static const values = [disabled, enabled];

  static CertificateBasedAuthStatusEnum fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => CertificateBasedAuthStatusEnum._(value));

  @override
  bool operator ==(other) =>
      other is CertificateBasedAuthStatusEnum && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class DedicatedTenancySupportEnum {
  static const enabled = DedicatedTenancySupportEnum._('ENABLED');

  final String value;

  const DedicatedTenancySupportEnum._(this.value);

  static const values = [enabled];

  static DedicatedTenancySupportEnum fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DedicatedTenancySupportEnum._(value));

  @override
  bool operator ==(other) =>
      other is DedicatedTenancySupportEnum && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class WorkspaceImageIngestionProcess {
  static const byolRegular = WorkspaceImageIngestionProcess._('BYOL_REGULAR');
  static const byolGraphics = WorkspaceImageIngestionProcess._('BYOL_GRAPHICS');
  static const byolGraphicspro =
      WorkspaceImageIngestionProcess._('BYOL_GRAPHICSPRO');
  static const byolGraphicsG4dn =
      WorkspaceImageIngestionProcess._('BYOL_GRAPHICS_G4DN');
  static const byolRegularWsp =
      WorkspaceImageIngestionProcess._('BYOL_REGULAR_WSP');
  static const byolGraphicsG4dnWsp =
      WorkspaceImageIngestionProcess._('BYOL_GRAPHICS_G4DN_WSP');
  static const byolRegularByop =
      WorkspaceImageIngestionProcess._('BYOL_REGULAR_BYOP');
  static const byolGraphicsG4dnByop =
      WorkspaceImageIngestionProcess._('BYOL_GRAPHICS_G4DN_BYOP');

  final String value;

  const WorkspaceImageIngestionProcess._(this.value);

  static const values = [
    byolRegular,
    byolGraphics,
    byolGraphicspro,
    byolGraphicsG4dn,
    byolRegularWsp,
    byolGraphicsG4dnWsp,
    byolRegularByop,
    byolGraphicsG4dnByop
  ];

  static WorkspaceImageIngestionProcess fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => WorkspaceImageIngestionProcess._(value));

  @override
  bool operator ==(other) =>
      other is WorkspaceImageIngestionProcess && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class Application {
  static const microsoftOffice_2016 = Application._('Microsoft_Office_2016');
  static const microsoftOffice_2019 = Application._('Microsoft_Office_2019');

  final String value;

  const Application._(this.value);

  static const values = [microsoftOffice_2016, microsoftOffice_2019];

  static Application fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => Application._(value));

  @override
  bool operator ==(other) => other is Application && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class CustomWorkspaceImageImportState {
  static const pending = CustomWorkspaceImageImportState._('PENDING');
  static const inProgress = CustomWorkspaceImageImportState._('IN_PROGRESS');
  static const processingSourceImage =
      CustomWorkspaceImageImportState._('PROCESSING_SOURCE_IMAGE');
  static const imageTestingStart =
      CustomWorkspaceImageImportState._('IMAGE_TESTING_START');
  static const updatingOperatingSystem =
      CustomWorkspaceImageImportState._('UPDATING_OPERATING_SYSTEM');
  static const imageCompatibilityChecking =
      CustomWorkspaceImageImportState._('IMAGE_COMPATIBILITY_CHECKING');
  static const imageTestingGeneralization =
      CustomWorkspaceImageImportState._('IMAGE_TESTING_GENERALIZATION');
  static const creatingTestInstance =
      CustomWorkspaceImageImportState._('CREATING_TEST_INSTANCE');
  static const installingComponents =
      CustomWorkspaceImageImportState._('INSTALLING_COMPONENTS');
  static const generalizing = CustomWorkspaceImageImportState._('GENERALIZING');
  static const validating = CustomWorkspaceImageImportState._('VALIDATING');
  static const publishing = CustomWorkspaceImageImportState._('PUBLISHING');
  static const completed = CustomWorkspaceImageImportState._('COMPLETED');
  static const error = CustomWorkspaceImageImportState._('ERROR');

  final String value;

  const CustomWorkspaceImageImportState._(this.value);

  static const values = [
    pending,
    inProgress,
    processingSourceImage,
    imageTestingStart,
    updatingOperatingSystem,
    imageCompatibilityChecking,
    imageTestingGeneralization,
    creatingTestInstance,
    installingComponents,
    generalizing,
    validating,
    publishing,
    completed,
    error
  ];

  static CustomWorkspaceImageImportState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => CustomWorkspaceImageImportState._(value));

  @override
  bool operator ==(other) =>
      other is CustomWorkspaceImageImportState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ImageComputeType {
  static const base = ImageComputeType._('BASE');
  static const graphicsG4dn = ImageComputeType._('GRAPHICS_G4DN');
  static const graphicsG6 = ImageComputeType._('GRAPHICS_G6');

  final String value;

  const ImageComputeType._(this.value);

  static const values = [base, graphicsG4dn, graphicsG6];

  static ImageComputeType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ImageComputeType._(value));

  @override
  bool operator ==(other) => other is ImageComputeType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class CustomImageProtocol {
  static const pcoip = CustomImageProtocol._('PCOIP');
  static const dcv = CustomImageProtocol._('DCV');
  static const byop = CustomImageProtocol._('BYOP');

  final String value;

  const CustomImageProtocol._(this.value);

  static const values = [pcoip, dcv, byop];

  static CustomImageProtocol fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => CustomImageProtocol._(value));

  @override
  bool operator ==(other) =>
      other is CustomImageProtocol && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the image import source.
///
/// @nodoc
class ImageSourceIdentifier {
  /// The identifier of the EC2 image.
  final String? ec2ImageId;

  /// The EC2 import task ID to import the image from the Amazon EC2 VM import
  /// process.
  final String? ec2ImportTaskId;

  /// The ARN of the EC2 Image Builder image.
  final String? imageBuildVersionArn;

  ImageSourceIdentifier({
    this.ec2ImageId,
    this.ec2ImportTaskId,
    this.imageBuildVersionArn,
  });

  factory ImageSourceIdentifier.fromJson(Map<String, dynamic> json) {
    return ImageSourceIdentifier(
      ec2ImageId: json['Ec2ImageId'] as String?,
      ec2ImportTaskId: json['Ec2ImportTaskId'] as String?,
      imageBuildVersionArn: json['ImageBuildVersionArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final ec2ImageId = this.ec2ImageId;
    final ec2ImportTaskId = this.ec2ImportTaskId;
    final imageBuildVersionArn = this.imageBuildVersionArn;
    return {
      if (ec2ImageId != null) 'Ec2ImageId': ec2ImageId,
      if (ec2ImportTaskId != null) 'Ec2ImportTaskId': ec2ImportTaskId,
      if (imageBuildVersionArn != null)
        'ImageBuildVersionArn': imageBuildVersionArn,
    };
  }
}

/// @nodoc
class Platform {
  static const windows = Platform._('WINDOWS');

  final String value;

  const Platform._(this.value);

  static const values = [windows];

  static Platform fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => Platform._(value));

  @override
  bool operator ==(other) => other is Platform && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class OSVersion {
  static const windows_10 = OSVersion._('Windows_10');
  static const windows_11 = OSVersion._('Windows_11');

  final String value;

  const OSVersion._(this.value);

  static const values = [windows_10, windows_11];

  static OSVersion fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => OSVersion._(value));

  @override
  bool operator ==(other) => other is OSVersion && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Returns default client branding attributes that were imported. These
/// attributes display on the client login screen.
/// <important>
/// Client branding attributes are public facing. Ensure that you don't include
/// sensitive information.
/// </important>
///
/// @nodoc
class DefaultClientBrandingAttributes {
  /// The forgotten password link. This is the web address that users can go to if
  /// they forget the password for their WorkSpace.
  final String? forgotPasswordLink;

  /// The login message. Specified as a key value pair, in which the key is a
  /// locale and the value is the localized message for that locale. The only key
  /// supported is <code>en_US</code>. The HTML tags supported include the
  /// following: <code>a, b, blockquote, br, cite, code, dd, dl, dt, div, em, i,
  /// li, ol, p, pre, q, small, span, strike, strong, sub, sup, u, ul</code>.
  final Map<String, String>? loginMessage;

  /// The logo. The only image format accepted is a binary data object that is
  /// converted from a <code>.png</code> file.
  final String? logoUrl;

  /// The support email. The company's customer support email address.
  /// <note>
  /// <ul>
  /// <li>
  /// In each platform type, the <code>SupportEmail</code> and
  /// <code>SupportLink</code> parameters are mutually exclusive. You can specify
  /// one parameter for each platform type, but not both.
  /// </li>
  /// <li>
  /// The default email is <code>workspaces-feedback@amazon.com</code>.
  /// </li>
  /// </ul> </note>
  final String? supportEmail;

  /// The support link. The link for the company's customer support page for their
  /// WorkSpace.
  /// <note>
  /// <ul>
  /// <li>
  /// In each platform type, the <code>SupportEmail</code> and
  /// <code>SupportLink</code> parameters are mutually exclusive.You can specify
  /// one parameter for each platform type, but not both.
  /// </li>
  /// <li>
  /// The default support link is <code>workspaces-feedback@amazon.com</code>.
  /// </li>
  /// </ul> </note>
  final String? supportLink;

  DefaultClientBrandingAttributes({
    this.forgotPasswordLink,
    this.loginMessage,
    this.logoUrl,
    this.supportEmail,
    this.supportLink,
  });

  factory DefaultClientBrandingAttributes.fromJson(Map<String, dynamic> json) {
    return DefaultClientBrandingAttributes(
      forgotPasswordLink: json['ForgotPasswordLink'] as String?,
      loginMessage: (json['LoginMessage'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      logoUrl: json['LogoUrl'] as String?,
      supportEmail: json['SupportEmail'] as String?,
      supportLink: json['SupportLink'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final forgotPasswordLink = this.forgotPasswordLink;
    final loginMessage = this.loginMessage;
    final logoUrl = this.logoUrl;
    final supportEmail = this.supportEmail;
    final supportLink = this.supportLink;
    return {
      if (forgotPasswordLink != null) 'ForgotPasswordLink': forgotPasswordLink,
      if (loginMessage != null) 'LoginMessage': loginMessage,
      if (logoUrl != null) 'LogoUrl': logoUrl,
      if (supportEmail != null) 'SupportEmail': supportEmail,
      if (supportLink != null) 'SupportLink': supportLink,
    };
  }
}

/// The client branding attributes for iOS device types. These attributes are
/// displayed on the iOS client login screen only.
/// <important>
/// Client branding attributes are public facing. Ensure you do not include
/// sensitive information.
/// </important>
///
/// @nodoc
class IosClientBrandingAttributes {
  /// The forgotten password link. This is the web address that users can go to if
  /// they forget the password for their WorkSpace.
  final String? forgotPasswordLink;

  /// The login message. Specified as a key value pair, in which the key is a
  /// locale and the value is the localized message for that locale. The only key
  /// supported is <code>en_US</code>. The HTML tags supported include the
  /// following: <code>a, b, blockquote, br, cite, code, dd, dl, dt, div, em, i,
  /// li, ol, p, pre, q, small, span, strike, strong, sub, sup, u, ul</code>.
  final Map<String, String>? loginMessage;

  /// The @2x version of the logo. This is the higher resolution display that
  /// offers a scale factor of 2.0 (or @2x). The only image format accepted is a
  /// binary data object that is converted from a <code>.png</code> file.
  /// <note>
  /// For more information about iOS image size and resolution, see <a
  /// href="https://developer.apple.com/design/human-interface-guidelines/ios/icons-and-images/image-size-and-resolution/">Image
  /// Size and Resolution </a> in the <i>Apple Human Interface Guidelines</i>.
  /// </note>
  final String? logo2xUrl;

  /// The @3x version of the logo. This is the higher resolution display that
  /// offers a scale factor of 3.0 (or @3x).The only image format accepted is a
  /// binary data object that is converted from a <code>.png</code> file.
  /// <note>
  /// For more information about iOS image size and resolution, see <a
  /// href="https://developer.apple.com/design/human-interface-guidelines/ios/icons-and-images/image-size-and-resolution/">Image
  /// Size and Resolution </a> in the <i>Apple Human Interface Guidelines</i>.
  /// </note>
  final String? logo3xUrl;

  /// The logo. This is the standard-resolution display that has a 1:1 pixel
  /// density (or @1x), where one pixel is equal to one point. The only image
  /// format accepted is a binary data object that is converted from a
  /// <code>.png</code> file.
  final String? logoUrl;

  /// The support email. The company's customer support email address.
  /// <note>
  /// <ul>
  /// <li>
  /// In each platform type, the <code>SupportEmail</code> and
  /// <code>SupportLink</code> parameters are mutually exclusive. You can specify
  /// one parameter for each platform type, but not both.
  /// </li>
  /// <li>
  /// The default email is <code>workspaces-feedback@amazon.com</code>.
  /// </li>
  /// </ul> </note>
  final String? supportEmail;

  /// The support link. The link for the company's customer support page for their
  /// WorkSpace.
  /// <note>
  /// <ul>
  /// <li>
  /// In each platform type, the <code>SupportEmail</code> and
  /// <code>SupportLink</code> parameters are mutually exclusive. You can specify
  /// one parameter for each platform type, but not both.
  /// </li>
  /// <li>
  /// The default support link is <code>workspaces-feedback@amazon.com</code>.
  /// </li>
  /// </ul> </note>
  final String? supportLink;

  IosClientBrandingAttributes({
    this.forgotPasswordLink,
    this.loginMessage,
    this.logo2xUrl,
    this.logo3xUrl,
    this.logoUrl,
    this.supportEmail,
    this.supportLink,
  });

  factory IosClientBrandingAttributes.fromJson(Map<String, dynamic> json) {
    return IosClientBrandingAttributes(
      forgotPasswordLink: json['ForgotPasswordLink'] as String?,
      loginMessage: (json['LoginMessage'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      logo2xUrl: json['Logo2xUrl'] as String?,
      logo3xUrl: json['Logo3xUrl'] as String?,
      logoUrl: json['LogoUrl'] as String?,
      supportEmail: json['SupportEmail'] as String?,
      supportLink: json['SupportLink'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final forgotPasswordLink = this.forgotPasswordLink;
    final loginMessage = this.loginMessage;
    final logo2xUrl = this.logo2xUrl;
    final logo3xUrl = this.logo3xUrl;
    final logoUrl = this.logoUrl;
    final supportEmail = this.supportEmail;
    final supportLink = this.supportLink;
    return {
      if (forgotPasswordLink != null) 'ForgotPasswordLink': forgotPasswordLink,
      if (loginMessage != null) 'LoginMessage': loginMessage,
      if (logo2xUrl != null) 'Logo2xUrl': logo2xUrl,
      if (logo3xUrl != null) 'Logo3xUrl': logo3xUrl,
      if (logoUrl != null) 'LogoUrl': logoUrl,
      if (supportEmail != null) 'SupportEmail': supportEmail,
      if (supportLink != null) 'SupportLink': supportLink,
    };
  }
}

/// The default client branding attributes to be imported. These attributes
/// display on the client login screen.
/// <important>
/// Client branding attributes are public facing. Ensure that you do not include
/// sensitive information.
/// </important>
///
/// @nodoc
class DefaultImportClientBrandingAttributes {
  /// The forgotten password link. This is the web address that users can go to if
  /// they forget the password for their WorkSpace.
  final String? forgotPasswordLink;

  /// The login message. Specified as a key value pair, in which the key is a
  /// locale and the value is the localized message for that locale. The only key
  /// supported is <code>en_US</code>. The HTML tags supported include the
  /// following: <code>a, b, blockquote, br, cite, code, dd, dl, dt, div, em, i,
  /// li, ol, p, pre, q, small, span, strike, strong, sub, sup, u, ul</code>.
  final Map<String, String>? loginMessage;

  /// The logo. The only image format accepted is a binary data object that is
  /// converted from a <code>.png</code> file.
  final Uint8List? logo;

  /// The support email. The company's customer support email address.
  /// <note>
  /// <ul>
  /// <li>
  /// In each platform type, the <code>SupportEmail</code> and
  /// <code>SupportLink</code> parameters are mutually exclusive. You can specify
  /// one parameter for each platform type, but not both.
  /// </li>
  /// <li>
  /// The default email is <code>workspaces-feedback@amazon.com</code>.
  /// </li>
  /// </ul> </note>
  final String? supportEmail;

  /// The support link. The link for the company's customer support page for their
  /// WorkSpace.
  /// <note>
  /// <ul>
  /// <li>
  /// In each platform type, the <code>SupportEmail</code> and
  /// <code>SupportLink</code> parameters are mutually exclusive. You can specify
  /// one parameter for each platform type, but not both.
  /// </li>
  /// <li>
  /// The default support link is <code>workspaces-feedback@amazon.com</code>.
  /// </li>
  /// </ul> </note>
  final String? supportLink;

  DefaultImportClientBrandingAttributes({
    this.forgotPasswordLink,
    this.loginMessage,
    this.logo,
    this.supportEmail,
    this.supportLink,
  });

  Map<String, dynamic> toJson() {
    final forgotPasswordLink = this.forgotPasswordLink;
    final loginMessage = this.loginMessage;
    final logo = this.logo;
    final supportEmail = this.supportEmail;
    final supportLink = this.supportLink;
    return {
      if (forgotPasswordLink != null) 'ForgotPasswordLink': forgotPasswordLink,
      if (loginMessage != null) 'LoginMessage': loginMessage,
      if (logo != null) 'Logo': base64Encode(logo),
      if (supportEmail != null) 'SupportEmail': supportEmail,
      if (supportLink != null) 'SupportLink': supportLink,
    };
  }
}

/// The client branding attributes to import for iOS device types. These
/// attributes are displayed on the iOS client login screen.
/// <important>
/// Client branding attributes are public facing. Ensure you do not include
/// sensitive information.
/// </important>
///
/// @nodoc
class IosImportClientBrandingAttributes {
  /// The forgotten password link. This is the web address that users can go to if
  /// they forget the password for their WorkSpace.
  final String? forgotPasswordLink;

  /// The login message. Specified as a key value pair, in which the key is a
  /// locale and the value is the localized message for that locale. The only key
  /// supported is <code>en_US</code>. The HTML tags supported include the
  /// following: <code>a, b, blockquote, br, cite, code, dd, dl, dt, div, em, i,
  /// li, ol, p, pre, q, small, span, strike, strong, sub, sup, u, ul</code>.
  final Map<String, String>? loginMessage;

  /// The logo. This is the standard-resolution display that has a 1:1 pixel
  /// density (or @1x), where one pixel is equal to one point. The only image
  /// format accepted is a binary data object that is converted from a
  /// <code>.png</code> file.
  final Uint8List? logo;

  /// The @2x version of the logo. This is the higher resolution display that
  /// offers a scale factor of 2.0 (or @2x). The only image format accepted is a
  /// binary data object that is converted from a <code>.png</code> file.
  /// <note>
  /// For more information about iOS image size and resolution, see <a
  /// href="https://developer.apple.com/design/human-interface-guidelines/ios/icons-and-images/image-size-and-resolution/">Image
  /// Size and Resolution </a> in the <i>Apple Human Interface Guidelines</i>.
  /// </note>
  final Uint8List? logo2x;

  /// The @3x version of the logo. This is the higher resolution display that
  /// offers a scale factor of 3.0 (or @3x). The only image format accepted is a
  /// binary data object that is converted from a <code>.png</code> file.
  /// <note>
  /// For more information about iOS image size and resolution, see <a
  /// href="https://developer.apple.com/design/human-interface-guidelines/ios/icons-and-images/image-size-and-resolution/">Image
  /// Size and Resolution </a> in the <i>Apple Human Interface Guidelines</i>.
  /// </note>
  final Uint8List? logo3x;

  /// The support email. The company's customer support email address.
  /// <note>
  /// <ul>
  /// <li>
  /// In each platform type, the <code>SupportEmail</code> and
  /// <code>SupportLink</code> parameters are mutually exclusive. You can specify
  /// one parameter for each platform type, but not both.
  /// </li>
  /// <li>
  /// The default email is <code>workspaces-feedback@amazon.com</code>.
  /// </li>
  /// </ul> </note>
  final String? supportEmail;

  /// The support link. The link for the company's customer support page for their
  /// WorkSpace.
  /// <note>
  /// <ul>
  /// <li>
  /// In each platform type, the <code>SupportEmail</code> and
  /// <code>SupportLink</code> parameters are mutually exclusive. You can specify
  /// one parameter for each platform type, but not both.
  /// </li>
  /// <li>
  /// The default support link is <code>workspaces-feedback@amazon.com</code>.
  /// </li>
  /// </ul> </note>
  final String? supportLink;

  IosImportClientBrandingAttributes({
    this.forgotPasswordLink,
    this.loginMessage,
    this.logo,
    this.logo2x,
    this.logo3x,
    this.supportEmail,
    this.supportLink,
  });

  Map<String, dynamic> toJson() {
    final forgotPasswordLink = this.forgotPasswordLink;
    final loginMessage = this.loginMessage;
    final logo = this.logo;
    final logo2x = this.logo2x;
    final logo3x = this.logo3x;
    final supportEmail = this.supportEmail;
    final supportLink = this.supportLink;
    return {
      if (forgotPasswordLink != null) 'ForgotPasswordLink': forgotPasswordLink,
      if (loginMessage != null) 'LoginMessage': loginMessage,
      if (logo != null) 'Logo': base64Encode(logo),
      if (logo2x != null) 'Logo2x': base64Encode(logo2x),
      if (logo3x != null) 'Logo3x': base64Encode(logo3x),
      if (supportEmail != null) 'SupportEmail': supportEmail,
      if (supportLink != null) 'SupportLink': supportLink,
    };
  }
}

/// Describes the association between an application and a WorkSpace resource.
///
/// @nodoc
class WorkspaceResourceAssociation {
  /// The identifier of the associated resource.
  final String? associatedResourceId;

  /// The resource types of the associated resource.
  final WorkSpaceAssociatedResourceType? associatedResourceType;

  /// The time the association is created.
  final DateTime? created;

  /// The time the association status was last updated.
  final DateTime? lastUpdatedTime;

  /// The status of the WorkSpace resource association.
  final AssociationState? state;

  /// The reason the association deployment failed.
  final AssociationStateReason? stateReason;

  /// The identifier of the WorkSpace.
  final String? workspaceId;

  WorkspaceResourceAssociation({
    this.associatedResourceId,
    this.associatedResourceType,
    this.created,
    this.lastUpdatedTime,
    this.state,
    this.stateReason,
    this.workspaceId,
  });

  factory WorkspaceResourceAssociation.fromJson(Map<String, dynamic> json) {
    return WorkspaceResourceAssociation(
      associatedResourceId: json['AssociatedResourceId'] as String?,
      associatedResourceType: (json['AssociatedResourceType'] as String?)
          ?.let(WorkSpaceAssociatedResourceType.fromString),
      created: timeStampFromJson(json['Created']),
      lastUpdatedTime: timeStampFromJson(json['LastUpdatedTime']),
      state: (json['State'] as String?)?.let(AssociationState.fromString),
      stateReason: json['StateReason'] != null
          ? AssociationStateReason.fromJson(
              json['StateReason'] as Map<String, dynamic>)
          : null,
      workspaceId: json['WorkspaceId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final associatedResourceId = this.associatedResourceId;
    final associatedResourceType = this.associatedResourceType;
    final created = this.created;
    final lastUpdatedTime = this.lastUpdatedTime;
    final state = this.state;
    final stateReason = this.stateReason;
    final workspaceId = this.workspaceId;
    return {
      if (associatedResourceId != null)
        'AssociatedResourceId': associatedResourceId,
      if (associatedResourceType != null)
        'AssociatedResourceType': associatedResourceType.value,
      if (created != null) 'Created': unixTimestampToJson(created),
      if (lastUpdatedTime != null)
        'LastUpdatedTime': unixTimestampToJson(lastUpdatedTime),
      if (state != null) 'State': state.value,
      if (stateReason != null) 'StateReason': stateReason,
      if (workspaceId != null) 'WorkspaceId': workspaceId,
    };
  }
}

/// @nodoc
class WorkSpaceAssociatedResourceType {
  static const application = WorkSpaceAssociatedResourceType._('APPLICATION');

  final String value;

  const WorkSpaceAssociatedResourceType._(this.value);

  static const values = [application];

  static WorkSpaceAssociatedResourceType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => WorkSpaceAssociatedResourceType._(value));

  @override
  bool operator ==(other) =>
      other is WorkSpaceAssociatedResourceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AssociationState {
  static const pendingInstall = AssociationState._('PENDING_INSTALL');
  static const pendingInstallDeployment =
      AssociationState._('PENDING_INSTALL_DEPLOYMENT');
  static const pendingUninstall = AssociationState._('PENDING_UNINSTALL');
  static const pendingUninstallDeployment =
      AssociationState._('PENDING_UNINSTALL_DEPLOYMENT');
  static const installing = AssociationState._('INSTALLING');
  static const uninstalling = AssociationState._('UNINSTALLING');
  static const error = AssociationState._('ERROR');
  static const completed = AssociationState._('COMPLETED');
  static const removed = AssociationState._('REMOVED');

  final String value;

  const AssociationState._(this.value);

  static const values = [
    pendingInstall,
    pendingInstallDeployment,
    pendingUninstall,
    pendingUninstallDeployment,
    installing,
    uninstalling,
    error,
    completed,
    removed
  ];

  static AssociationState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AssociationState._(value));

  @override
  bool operator ==(other) => other is AssociationState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Indicates the reason that the association deployment failed, including the
/// error code and error message.
///
/// @nodoc
class AssociationStateReason {
  /// The error code of the association deployment failure.
  final AssociationErrorCode? errorCode;

  /// The error message of the association deployment failure.
  final String? errorMessage;

  AssociationStateReason({
    this.errorCode,
    this.errorMessage,
  });

  factory AssociationStateReason.fromJson(Map<String, dynamic> json) {
    return AssociationStateReason(
      errorCode:
          (json['ErrorCode'] as String?)?.let(AssociationErrorCode.fromString),
      errorMessage: json['ErrorMessage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    return {
      if (errorCode != null) 'ErrorCode': errorCode.value,
      if (errorMessage != null) 'ErrorMessage': errorMessage,
    };
  }
}

/// @nodoc
class AssociationErrorCode {
  static const validationErrorInsufficientDiskSpace =
      AssociationErrorCode._('ValidationError.InsufficientDiskSpace');
  static const validationErrorInsufficientMemory =
      AssociationErrorCode._('ValidationError.InsufficientMemory');
  static const validationErrorUnsupportedOperatingSystem =
      AssociationErrorCode._('ValidationError.UnsupportedOperatingSystem');
  static const deploymentErrorInternalServerError =
      AssociationErrorCode._('DeploymentError.InternalServerError');
  static const deploymentErrorWorkspaceUnreachable =
      AssociationErrorCode._('DeploymentError.WorkspaceUnreachable');
  static const validationErrorApplicationOldVersionExists =
      AssociationErrorCode._('ValidationError.ApplicationOldVersionExists');

  final String value;

  const AssociationErrorCode._(this.value);

  static const values = [
    validationErrorInsufficientDiskSpace,
    validationErrorInsufficientMemory,
    validationErrorUnsupportedOperatingSystem,
    deploymentErrorInternalServerError,
    deploymentErrorWorkspaceUnreachable,
    validationErrorApplicationOldVersionExists
  ];

  static AssociationErrorCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AssociationErrorCode._(value));

  @override
  bool operator ==(other) =>
      other is AssociationErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes a pool session.
///
/// @nodoc
class WorkspacesPoolSession {
  /// The identifier of the pool.
  final String poolId;

  /// The identifier of the session.
  final String sessionId;

  /// The identifier of the user.
  final String userId;

  /// The authentication method. The user is authenticated using a WorkSpaces
  /// Pools URL (API) or SAML 2.0 federation (SAML).
  final AuthenticationType? authenticationType;

  /// Specifies whether a user is connected to the pool session.
  final SessionConnectionState? connectionState;

  /// The time that the pool session ended.
  final DateTime? expirationTime;

  /// The identifier for the instance hosting the session.
  final String? instanceId;

  /// Describes the network details of the pool.
  final NetworkAccessConfiguration? networkAccessConfiguration;

  /// The time that the pool sission started.
  final DateTime? startTime;

  WorkspacesPoolSession({
    required this.poolId,
    required this.sessionId,
    required this.userId,
    this.authenticationType,
    this.connectionState,
    this.expirationTime,
    this.instanceId,
    this.networkAccessConfiguration,
    this.startTime,
  });

  factory WorkspacesPoolSession.fromJson(Map<String, dynamic> json) {
    return WorkspacesPoolSession(
      poolId: (json['PoolId'] as String?) ?? '',
      sessionId: (json['SessionId'] as String?) ?? '',
      userId: (json['UserId'] as String?) ?? '',
      authenticationType: (json['AuthenticationType'] as String?)
          ?.let(AuthenticationType.fromString),
      connectionState: (json['ConnectionState'] as String?)
          ?.let(SessionConnectionState.fromString),
      expirationTime: timeStampFromJson(json['ExpirationTime']),
      instanceId: json['InstanceId'] as String?,
      networkAccessConfiguration: json['NetworkAccessConfiguration'] != null
          ? NetworkAccessConfiguration.fromJson(
              json['NetworkAccessConfiguration'] as Map<String, dynamic>)
          : null,
      startTime: timeStampFromJson(json['StartTime']),
    );
  }

  Map<String, dynamic> toJson() {
    final poolId = this.poolId;
    final sessionId = this.sessionId;
    final userId = this.userId;
    final authenticationType = this.authenticationType;
    final connectionState = this.connectionState;
    final expirationTime = this.expirationTime;
    final instanceId = this.instanceId;
    final networkAccessConfiguration = this.networkAccessConfiguration;
    final startTime = this.startTime;
    return {
      'PoolId': poolId,
      'SessionId': sessionId,
      'UserId': userId,
      if (authenticationType != null)
        'AuthenticationType': authenticationType.value,
      if (connectionState != null) 'ConnectionState': connectionState.value,
      if (expirationTime != null)
        'ExpirationTime': unixTimestampToJson(expirationTime),
      if (instanceId != null) 'InstanceId': instanceId,
      if (networkAccessConfiguration != null)
        'NetworkAccessConfiguration': networkAccessConfiguration,
      if (startTime != null) 'StartTime': unixTimestampToJson(startTime),
    };
  }
}

/// @nodoc
class AuthenticationType {
  static const saml = AuthenticationType._('SAML');

  final String value;

  const AuthenticationType._(this.value);

  static const values = [saml];

  static AuthenticationType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AuthenticationType._(value));

  @override
  bool operator ==(other) =>
      other is AuthenticationType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class SessionConnectionState {
  static const connected = SessionConnectionState._('CONNECTED');
  static const notConnected = SessionConnectionState._('NOT_CONNECTED');

  final String value;

  const SessionConnectionState._(this.value);

  static const values = [connected, notConnected];

  static SessionConnectionState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => SessionConnectionState._(value));

  @override
  bool operator ==(other) =>
      other is SessionConnectionState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the network details of a WorkSpaces Pool.
///
/// @nodoc
class NetworkAccessConfiguration {
  /// The resource identifier of the elastic network interface that is attached to
  /// instances in your VPC. All network interfaces have the eni-xxxxxxxx resource
  /// identifier.
  final String? eniId;

  /// The private IP address of the elastic network interface that is attached to
  /// instances in your VPC.
  final String? eniPrivateIpAddress;

  NetworkAccessConfiguration({
    this.eniId,
    this.eniPrivateIpAddress,
  });

  factory NetworkAccessConfiguration.fromJson(Map<String, dynamic> json) {
    return NetworkAccessConfiguration(
      eniId: json['EniId'] as String?,
      eniPrivateIpAddress: json['EniPrivateIpAddress'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final eniId = this.eniId;
    final eniPrivateIpAddress = this.eniPrivateIpAddress;
    return {
      if (eniId != null) 'EniId': eniId,
      if (eniPrivateIpAddress != null)
        'EniPrivateIpAddress': eniPrivateIpAddress,
    };
  }
}

/// Describes the filter conditions for WorkSpaces Pools to return.
///
/// @nodoc
class DescribeWorkspacesPoolsFilter {
  /// The name of the pool to filter.
  final DescribeWorkspacesPoolsFilterName name;

  /// The operator values for filtering WorkSpaces Pools.
  final DescribeWorkspacesPoolsFilterOperator operator;

  /// The values for filtering WorkSpaces Pools.
  final List<String> values;

  DescribeWorkspacesPoolsFilter({
    required this.name,
    required this.operator,
    required this.values,
  });

  Map<String, dynamic> toJson() {
    final name = this.name;
    final operator = this.operator;
    final values = this.values;
    return {
      'Name': name.value,
      'Operator': operator.value,
      'Values': values,
    };
  }
}

/// @nodoc
class DescribeWorkspacesPoolsFilterName {
  static const poolName = DescribeWorkspacesPoolsFilterName._('PoolName');

  final String value;

  const DescribeWorkspacesPoolsFilterName._(this.value);

  static const values = [poolName];

  static DescribeWorkspacesPoolsFilterName fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DescribeWorkspacesPoolsFilterName._(value));

  @override
  bool operator ==(other) =>
      other is DescribeWorkspacesPoolsFilterName && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class DescribeWorkspacesPoolsFilterOperator {
  static const equals = DescribeWorkspacesPoolsFilterOperator._('EQUALS');
  static const notequals = DescribeWorkspacesPoolsFilterOperator._('NOTEQUALS');
  static const contains = DescribeWorkspacesPoolsFilterOperator._('CONTAINS');
  static const notcontains =
      DescribeWorkspacesPoolsFilterOperator._('NOTCONTAINS');

  final String value;

  const DescribeWorkspacesPoolsFilterOperator._(this.value);

  static const values = [equals, notequals, contains, notcontains];

  static DescribeWorkspacesPoolsFilterOperator fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DescribeWorkspacesPoolsFilterOperator._(value));

  @override
  bool operator ==(other) =>
      other is DescribeWorkspacesPoolsFilterOperator && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes a snapshot.
///
/// @nodoc
class Snapshot {
  /// The time when the snapshot was created.
  final DateTime? snapshotTime;

  Snapshot({
    this.snapshotTime,
  });

  factory Snapshot.fromJson(Map<String, dynamic> json) {
    return Snapshot(
      snapshotTime: timeStampFromJson(json['SnapshotTime']),
    );
  }

  Map<String, dynamic> toJson() {
    final snapshotTime = this.snapshotTime;
    return {
      if (snapshotTime != null)
        'SnapshotTime': unixTimestampToJson(snapshotTime),
    };
  }
}

/// Describes the connection status of a WorkSpace.
///
/// @nodoc
class WorkspaceConnectionStatus {
  /// The connection state of the WorkSpace. The connection state is unknown if
  /// the WorkSpace is stopped.
  final ConnectionState? connectionState;

  /// The timestamp of the connection status check.
  final DateTime? connectionStateCheckTimestamp;

  /// The timestamp of the last known user connection.
  final DateTime? lastKnownUserConnectionTimestamp;

  /// The identifier of the WorkSpace.
  final String? workspaceId;

  WorkspaceConnectionStatus({
    this.connectionState,
    this.connectionStateCheckTimestamp,
    this.lastKnownUserConnectionTimestamp,
    this.workspaceId,
  });

  factory WorkspaceConnectionStatus.fromJson(Map<String, dynamic> json) {
    return WorkspaceConnectionStatus(
      connectionState:
          (json['ConnectionState'] as String?)?.let(ConnectionState.fromString),
      connectionStateCheckTimestamp:
          timeStampFromJson(json['ConnectionStateCheckTimestamp']),
      lastKnownUserConnectionTimestamp:
          timeStampFromJson(json['LastKnownUserConnectionTimestamp']),
      workspaceId: json['WorkspaceId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final connectionState = this.connectionState;
    final connectionStateCheckTimestamp = this.connectionStateCheckTimestamp;
    final lastKnownUserConnectionTimestamp =
        this.lastKnownUserConnectionTimestamp;
    final workspaceId = this.workspaceId;
    return {
      if (connectionState != null) 'ConnectionState': connectionState.value,
      if (connectionStateCheckTimestamp != null)
        'ConnectionStateCheckTimestamp':
            unixTimestampToJson(connectionStateCheckTimestamp),
      if (lastKnownUserConnectionTimestamp != null)
        'LastKnownUserConnectionTimestamp':
            unixTimestampToJson(lastKnownUserConnectionTimestamp),
      if (workspaceId != null) 'WorkspaceId': workspaceId,
    };
  }
}

/// @nodoc
class ConnectionState {
  static const connected = ConnectionState._('CONNECTED');
  static const disconnected = ConnectionState._('DISCONNECTED');
  static const unknown = ConnectionState._('UNKNOWN');

  final String value;

  const ConnectionState._(this.value);

  static const values = [connected, disconnected, unknown];

  static ConnectionState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ConnectionState._(value));

  @override
  bool operator ==(other) => other is ConnectionState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes a WorkSpace.
///
/// @nodoc
class Workspace {
  /// The identifier of the bundle used to create the WorkSpace.
  final String? bundleId;

  /// The name of the WorkSpace, as seen by the operating system. The format of
  /// this name varies. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/launch-workspaces-tutorials.html">
  /// Launch a WorkSpace</a>.
  final String? computerName;

  /// Indicates the settings of the data replication.
  final DataReplicationSettings? dataReplicationSettings;

  /// The identifier of the Directory Service directory for the WorkSpace.
  final String? directoryId;

  /// The error code that is returned if the WorkSpace cannot be created.
  final String? errorCode;

  /// The text of the error message that is returned if the WorkSpace cannot be
  /// created.
  final String? errorMessage;

  /// The IP address of the WorkSpace.
  final String? ipAddress;

  /// The IPv6 address of the WorkSpace.
  final String? ipv6Address;

  /// The modification states of the WorkSpace.
  final List<ModificationState>? modificationStates;

  /// The standby WorkSpace or primary WorkSpace related to the specified
  /// WorkSpace.
  final List<RelatedWorkspaceProperties>? relatedWorkspaces;

  /// Indicates whether the data stored on the root volume is encrypted.
  final bool? rootVolumeEncryptionEnabled;

  /// The properties of the standby WorkSpace
  final List<StandbyWorkspacesProperties>? standbyWorkspacesProperties;

  /// The operational state of the WorkSpace.
  ///
  /// <ul>
  /// <li>
  /// <code>PENDING</code> – The WorkSpace is in a waiting state (for example, the
  /// WorkSpace is being created).
  /// </li>
  /// <li>
  /// <code>AVAILABLE</code> – The WorkSpace is running and has passed the health
  /// checks.
  /// </li>
  /// <li>
  /// <code>IMPAIRED</code> – Refer to <code>UNHEALTHY</code> state.
  /// </li>
  /// <li>
  /// <code>UNHEALTHY</code> – The WorkSpace is not responding to health checks.
  /// </li>
  /// <li>
  /// <code>REBOOTING</code> – The WorkSpace is being rebooted (restarted).
  /// </li>
  /// <li>
  /// <code>STARTING</code> – The WorkSpace is starting up and health checks are
  /// being run.
  /// </li>
  /// <li>
  /// <code>REBUILDING</code> – The WorkSpace is being rebuilt.
  /// </li>
  /// <li>
  /// <code>RESTORING</code> – The WorkSpace is being restored.
  /// </li>
  /// <li>
  /// <code>MAINTENANCE</code> – The WorkSpace is undergoing scheduled maintenance
  /// by Amazon Web Services.
  /// </li>
  /// <li>
  /// <code>ADMIN_MAINTENANCE</code> – The WorkSpace is undergoing maintenance by
  /// the WorkSpaces administrator.
  /// </li>
  /// <li>
  /// <code>TERMINATING</code> – The WorkSpace is being deleted.
  /// </li>
  /// <li>
  /// <code>TERMINATED</code> – The WorkSpace has been deleted.
  /// </li>
  /// <li>
  /// <code>SUSPENDED</code> – The WorkSpace has been suspended for image
  /// creation.
  /// </li>
  /// <li>
  /// <code>UPDATING</code> – The WorkSpace is undergoing an update.
  /// </li>
  /// <li>
  /// <code>STOPPING</code> – The WorkSpace is being stopped.
  /// </li>
  /// <li>
  /// <code>STOPPED</code> – The WorkSpace has been stopped.
  /// </li>
  /// <li>
  /// <code>ERROR </code> – The WorkSpace is an error state (for example, an error
  /// occurred during startup).
  /// </li>
  /// </ul> <note>
  /// After a WorkSpace is terminated, the <code>TERMINATED</code> state is
  /// returned only briefly before the WorkSpace directory metadata is cleaned up,
  /// so this state is rarely returned. To confirm that a WorkSpace is terminated,
  /// check for the WorkSpace ID by using <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/api/API_DescribeWorkspaces.html">
  /// DescribeWorkSpaces</a>. If the WorkSpace ID isn't returned, then the
  /// WorkSpace has been successfully terminated.
  /// </note>
  final WorkspaceState? state;

  /// The identifier of the subnet for the WorkSpace.
  final String? subnetId;

  /// The user for the WorkSpace.
  final String? userName;

  /// Indicates whether the data stored on the user volume is encrypted.
  final bool? userVolumeEncryptionEnabled;

  /// The ARN of the symmetric KMS key used to encrypt data stored on your
  /// WorkSpace. Amazon WorkSpaces does not support asymmetric KMS keys.
  final String? volumeEncryptionKey;

  /// The identifier of the WorkSpace.
  final String? workspaceId;

  /// The name of the user-decoupled WorkSpace.
  final String? workspaceName;

  /// The properties of the WorkSpace.
  final WorkspaceProperties? workspaceProperties;

  Workspace({
    this.bundleId,
    this.computerName,
    this.dataReplicationSettings,
    this.directoryId,
    this.errorCode,
    this.errorMessage,
    this.ipAddress,
    this.ipv6Address,
    this.modificationStates,
    this.relatedWorkspaces,
    this.rootVolumeEncryptionEnabled,
    this.standbyWorkspacesProperties,
    this.state,
    this.subnetId,
    this.userName,
    this.userVolumeEncryptionEnabled,
    this.volumeEncryptionKey,
    this.workspaceId,
    this.workspaceName,
    this.workspaceProperties,
  });

  factory Workspace.fromJson(Map<String, dynamic> json) {
    return Workspace(
      bundleId: json['BundleId'] as String?,
      computerName: json['ComputerName'] as String?,
      dataReplicationSettings: json['DataReplicationSettings'] != null
          ? DataReplicationSettings.fromJson(
              json['DataReplicationSettings'] as Map<String, dynamic>)
          : null,
      directoryId: json['DirectoryId'] as String?,
      errorCode: json['ErrorCode'] as String?,
      errorMessage: json['ErrorMessage'] as String?,
      ipAddress: json['IpAddress'] as String?,
      ipv6Address: json['Ipv6Address'] as String?,
      modificationStates: (json['ModificationStates'] as List?)
          ?.nonNulls
          .map((e) => ModificationState.fromJson(e as Map<String, dynamic>))
          .toList(),
      relatedWorkspaces: (json['RelatedWorkspaces'] as List?)
          ?.nonNulls
          .map((e) =>
              RelatedWorkspaceProperties.fromJson(e as Map<String, dynamic>))
          .toList(),
      rootVolumeEncryptionEnabled: json['RootVolumeEncryptionEnabled'] as bool?,
      standbyWorkspacesProperties: (json['StandbyWorkspacesProperties']
              as List?)
          ?.nonNulls
          .map((e) =>
              StandbyWorkspacesProperties.fromJson(e as Map<String, dynamic>))
          .toList(),
      state: (json['State'] as String?)?.let(WorkspaceState.fromString),
      subnetId: json['SubnetId'] as String?,
      userName: json['UserName'] as String?,
      userVolumeEncryptionEnabled: json['UserVolumeEncryptionEnabled'] as bool?,
      volumeEncryptionKey: json['VolumeEncryptionKey'] as String?,
      workspaceId: json['WorkspaceId'] as String?,
      workspaceName: json['WorkspaceName'] as String?,
      workspaceProperties: json['WorkspaceProperties'] != null
          ? WorkspaceProperties.fromJson(
              json['WorkspaceProperties'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final bundleId = this.bundleId;
    final computerName = this.computerName;
    final dataReplicationSettings = this.dataReplicationSettings;
    final directoryId = this.directoryId;
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    final ipAddress = this.ipAddress;
    final ipv6Address = this.ipv6Address;
    final modificationStates = this.modificationStates;
    final relatedWorkspaces = this.relatedWorkspaces;
    final rootVolumeEncryptionEnabled = this.rootVolumeEncryptionEnabled;
    final standbyWorkspacesProperties = this.standbyWorkspacesProperties;
    final state = this.state;
    final subnetId = this.subnetId;
    final userName = this.userName;
    final userVolumeEncryptionEnabled = this.userVolumeEncryptionEnabled;
    final volumeEncryptionKey = this.volumeEncryptionKey;
    final workspaceId = this.workspaceId;
    final workspaceName = this.workspaceName;
    final workspaceProperties = this.workspaceProperties;
    return {
      if (bundleId != null) 'BundleId': bundleId,
      if (computerName != null) 'ComputerName': computerName,
      if (dataReplicationSettings != null)
        'DataReplicationSettings': dataReplicationSettings,
      if (directoryId != null) 'DirectoryId': directoryId,
      if (errorCode != null) 'ErrorCode': errorCode,
      if (errorMessage != null) 'ErrorMessage': errorMessage,
      if (ipAddress != null) 'IpAddress': ipAddress,
      if (ipv6Address != null) 'Ipv6Address': ipv6Address,
      if (modificationStates != null) 'ModificationStates': modificationStates,
      if (relatedWorkspaces != null) 'RelatedWorkspaces': relatedWorkspaces,
      if (rootVolumeEncryptionEnabled != null)
        'RootVolumeEncryptionEnabled': rootVolumeEncryptionEnabled,
      if (standbyWorkspacesProperties != null)
        'StandbyWorkspacesProperties': standbyWorkspacesProperties,
      if (state != null) 'State': state.value,
      if (subnetId != null) 'SubnetId': subnetId,
      if (userName != null) 'UserName': userName,
      if (userVolumeEncryptionEnabled != null)
        'UserVolumeEncryptionEnabled': userVolumeEncryptionEnabled,
      if (volumeEncryptionKey != null)
        'VolumeEncryptionKey': volumeEncryptionKey,
      if (workspaceId != null) 'WorkspaceId': workspaceId,
      if (workspaceName != null) 'WorkspaceName': workspaceName,
      if (workspaceProperties != null)
        'WorkspaceProperties': workspaceProperties,
    };
  }
}

/// @nodoc
class WorkspaceState {
  static const pending = WorkspaceState._('PENDING');
  static const available = WorkspaceState._('AVAILABLE');
  static const impaired = WorkspaceState._('IMPAIRED');
  static const unhealthy = WorkspaceState._('UNHEALTHY');
  static const rebooting = WorkspaceState._('REBOOTING');
  static const starting = WorkspaceState._('STARTING');
  static const rebuilding = WorkspaceState._('REBUILDING');
  static const restoring = WorkspaceState._('RESTORING');
  static const maintenance = WorkspaceState._('MAINTENANCE');
  static const adminMaintenance = WorkspaceState._('ADMIN_MAINTENANCE');
  static const terminating = WorkspaceState._('TERMINATING');
  static const terminated = WorkspaceState._('TERMINATED');
  static const suspended = WorkspaceState._('SUSPENDED');
  static const updating = WorkspaceState._('UPDATING');
  static const stopping = WorkspaceState._('STOPPING');
  static const stopped = WorkspaceState._('STOPPED');
  static const error = WorkspaceState._('ERROR');

  final String value;

  const WorkspaceState._(this.value);

  static const values = [
    pending,
    available,
    impaired,
    unhealthy,
    rebooting,
    starting,
    rebuilding,
    restoring,
    maintenance,
    adminMaintenance,
    terminating,
    terminated,
    suspended,
    updating,
    stopping,
    stopped,
    error
  ];

  static WorkspaceState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => WorkspaceState._(value));

  @override
  bool operator ==(other) => other is WorkspaceState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the data replication settings.
///
/// @nodoc
class DataReplicationSettings {
  /// Indicates whether data replication is enabled, and if enabled, the type of
  /// data replication.
  final DataReplication? dataReplication;

  /// The date and time at which the last successful snapshot was taken of the
  /// primary WorkSpace used for replicating data.
  final DateTime? recoverySnapshotTime;

  DataReplicationSettings({
    this.dataReplication,
    this.recoverySnapshotTime,
  });

  factory DataReplicationSettings.fromJson(Map<String, dynamic> json) {
    return DataReplicationSettings(
      dataReplication:
          (json['DataReplication'] as String?)?.let(DataReplication.fromString),
      recoverySnapshotTime: timeStampFromJson(json['RecoverySnapshotTime']),
    );
  }

  Map<String, dynamic> toJson() {
    final dataReplication = this.dataReplication;
    final recoverySnapshotTime = this.recoverySnapshotTime;
    return {
      if (dataReplication != null) 'DataReplication': dataReplication.value,
      if (recoverySnapshotTime != null)
        'RecoverySnapshotTime': unixTimestampToJson(recoverySnapshotTime),
    };
  }
}

/// Describes the properties of the related standby WorkSpaces.
///
/// @nodoc
class StandbyWorkspacesProperties {
  /// Indicates whether data replication is enabled, and if enabled, the type of
  /// data replication.
  final DataReplication? dataReplication;

  /// The date and time at which the last successful snapshot was taken of the
  /// primary WorkSpace used for replicating data.
  final DateTime? recoverySnapshotTime;

  /// The identifier of the standby WorkSpace
  final String? standbyWorkspaceId;

  StandbyWorkspacesProperties({
    this.dataReplication,
    this.recoverySnapshotTime,
    this.standbyWorkspaceId,
  });

  factory StandbyWorkspacesProperties.fromJson(Map<String, dynamic> json) {
    return StandbyWorkspacesProperties(
      dataReplication:
          (json['DataReplication'] as String?)?.let(DataReplication.fromString),
      recoverySnapshotTime: timeStampFromJson(json['RecoverySnapshotTime']),
      standbyWorkspaceId: json['StandbyWorkspaceId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dataReplication = this.dataReplication;
    final recoverySnapshotTime = this.recoverySnapshotTime;
    final standbyWorkspaceId = this.standbyWorkspaceId;
    return {
      if (dataReplication != null) 'DataReplication': dataReplication.value,
      if (recoverySnapshotTime != null)
        'RecoverySnapshotTime': unixTimestampToJson(recoverySnapshotTime),
      if (standbyWorkspaceId != null) 'StandbyWorkspaceId': standbyWorkspaceId,
    };
  }
}

/// Describes the related WorkSpace. The related WorkSpace could be a standby
/// WorkSpace or primary WorkSpace related to the specified WorkSpace.
///
/// @nodoc
class RelatedWorkspaceProperties {
  /// The Region of the related WorkSpace.
  final String? region;

  /// Indicates the state of the WorkSpace.
  final WorkspaceState? state;

  /// Indicates the type of WorkSpace.
  final StandbyWorkspaceRelationshipType? type;

  /// The identifier of the related WorkSpace.
  final String? workspaceId;

  RelatedWorkspaceProperties({
    this.region,
    this.state,
    this.type,
    this.workspaceId,
  });

  factory RelatedWorkspaceProperties.fromJson(Map<String, dynamic> json) {
    return RelatedWorkspaceProperties(
      region: json['Region'] as String?,
      state: (json['State'] as String?)?.let(WorkspaceState.fromString),
      type: (json['Type'] as String?)
          ?.let(StandbyWorkspaceRelationshipType.fromString),
      workspaceId: json['WorkspaceId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final region = this.region;
    final state = this.state;
    final type = this.type;
    final workspaceId = this.workspaceId;
    return {
      if (region != null) 'Region': region,
      if (state != null) 'State': state.value,
      if (type != null) 'Type': type.value,
      if (workspaceId != null) 'WorkspaceId': workspaceId,
    };
  }
}

/// @nodoc
class StandbyWorkspaceRelationshipType {
  static const primary = StandbyWorkspaceRelationshipType._('PRIMARY');
  static const standby = StandbyWorkspaceRelationshipType._('STANDBY');

  final String value;

  const StandbyWorkspaceRelationshipType._(this.value);

  static const values = [primary, standby];

  static StandbyWorkspaceRelationshipType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StandbyWorkspaceRelationshipType._(value));

  @override
  bool operator ==(other) =>
      other is StandbyWorkspaceRelationshipType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes a WorkSpace modification.
///
/// @nodoc
class ModificationState {
  /// The resource.
  final ModificationResourceEnum? resource;

  /// The modification state.
  final ModificationStateEnum? state;

  ModificationState({
    this.resource,
    this.state,
  });

  factory ModificationState.fromJson(Map<String, dynamic> json) {
    return ModificationState(
      resource: (json['Resource'] as String?)
          ?.let(ModificationResourceEnum.fromString),
      state: (json['State'] as String?)?.let(ModificationStateEnum.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final resource = this.resource;
    final state = this.state;
    return {
      if (resource != null) 'Resource': resource.value,
      if (state != null) 'State': state.value,
    };
  }
}

/// @nodoc
class ModificationResourceEnum {
  static const rootVolume = ModificationResourceEnum._('ROOT_VOLUME');
  static const userVolume = ModificationResourceEnum._('USER_VOLUME');
  static const computeType = ModificationResourceEnum._('COMPUTE_TYPE');
  static const protocol = ModificationResourceEnum._('PROTOCOL');

  final String value;

  const ModificationResourceEnum._(this.value);

  static const values = [rootVolume, userVolume, computeType, protocol];

  static ModificationResourceEnum fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ModificationResourceEnum._(value));

  @override
  bool operator ==(other) =>
      other is ModificationResourceEnum && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ModificationStateEnum {
  static const updateInitiated = ModificationStateEnum._('UPDATE_INITIATED');
  static const updateInProgress = ModificationStateEnum._('UPDATE_IN_PROGRESS');
  static const updateFailed = ModificationStateEnum._('UPDATE_FAILED');

  final String value;

  const ModificationStateEnum._(this.value);

  static const values = [updateInitiated, updateInProgress, updateFailed];

  static ModificationStateEnum fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ModificationStateEnum._(value));

  @override
  bool operator ==(other) =>
      other is ModificationStateEnum && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes a WorkSpace image.
///
/// @nodoc
class WorkspaceImage {
  /// The date when the image was created. If the image has been shared, the
  /// Amazon Web Services account that the image has been shared with sees the
  /// original creation date of the image.
  final DateTime? created;

  /// The description of the image.
  final String? description;

  /// The error code that is returned for the image.
  final String? errorCode;

  /// Additional details of the error returned for the image, including the
  /// possible causes of the errors and troubleshooting information.
  final List<ErrorDetails>? errorDetails;

  /// The text of the error message that is returned for the image.
  final String? errorMessage;

  /// The identifier of the image.
  final String? imageId;

  /// The name of the image.
  final String? name;

  /// The operating system that the image is running.
  final OperatingSystem? operatingSystem;

  /// The identifier of the Amazon Web Services account that owns the image.
  final String? ownerAccountId;

  /// Specifies whether the image is running on dedicated hardware. When Bring
  /// Your Own License (BYOL) is enabled, this value is set to
  /// <code>DEDICATED</code>. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/byol-windows-images.html">Bring
  /// Your Own Windows Desktop Images</a>.
  final WorkspaceImageRequiredTenancy? requiredTenancy;

  /// The status of the image.
  final WorkspaceImageState? state;

  /// The updates (if any) that are available for the specified image.
  final UpdateResult? updates;

  WorkspaceImage({
    this.created,
    this.description,
    this.errorCode,
    this.errorDetails,
    this.errorMessage,
    this.imageId,
    this.name,
    this.operatingSystem,
    this.ownerAccountId,
    this.requiredTenancy,
    this.state,
    this.updates,
  });

  factory WorkspaceImage.fromJson(Map<String, dynamic> json) {
    return WorkspaceImage(
      created: timeStampFromJson(json['Created']),
      description: json['Description'] as String?,
      errorCode: json['ErrorCode'] as String?,
      errorDetails: (json['ErrorDetails'] as List?)
          ?.nonNulls
          .map((e) => ErrorDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorMessage: json['ErrorMessage'] as String?,
      imageId: json['ImageId'] as String?,
      name: json['Name'] as String?,
      operatingSystem: json['OperatingSystem'] != null
          ? OperatingSystem.fromJson(
              json['OperatingSystem'] as Map<String, dynamic>)
          : null,
      ownerAccountId: json['OwnerAccountId'] as String?,
      requiredTenancy: (json['RequiredTenancy'] as String?)
          ?.let(WorkspaceImageRequiredTenancy.fromString),
      state: (json['State'] as String?)?.let(WorkspaceImageState.fromString),
      updates: json['Updates'] != null
          ? UpdateResult.fromJson(json['Updates'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final created = this.created;
    final description = this.description;
    final errorCode = this.errorCode;
    final errorDetails = this.errorDetails;
    final errorMessage = this.errorMessage;
    final imageId = this.imageId;
    final name = this.name;
    final operatingSystem = this.operatingSystem;
    final ownerAccountId = this.ownerAccountId;
    final requiredTenancy = this.requiredTenancy;
    final state = this.state;
    final updates = this.updates;
    return {
      if (created != null) 'Created': unixTimestampToJson(created),
      if (description != null) 'Description': description,
      if (errorCode != null) 'ErrorCode': errorCode,
      if (errorDetails != null) 'ErrorDetails': errorDetails,
      if (errorMessage != null) 'ErrorMessage': errorMessage,
      if (imageId != null) 'ImageId': imageId,
      if (name != null) 'Name': name,
      if (operatingSystem != null) 'OperatingSystem': operatingSystem,
      if (ownerAccountId != null) 'OwnerAccountId': ownerAccountId,
      if (requiredTenancy != null) 'RequiredTenancy': requiredTenancy.value,
      if (state != null) 'State': state.value,
      if (updates != null) 'Updates': updates,
    };
  }
}

/// The operating system that the image is running.
///
/// @nodoc
class OperatingSystem {
  /// The operating system.
  final OperatingSystemType? type;

  OperatingSystem({
    this.type,
  });

  factory OperatingSystem.fromJson(Map<String, dynamic> json) {
    return OperatingSystem(
      type: (json['Type'] as String?)?.let(OperatingSystemType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final type = this.type;
    return {
      if (type != null) 'Type': type.value,
    };
  }
}

/// @nodoc
class WorkspaceImageState {
  static const available = WorkspaceImageState._('AVAILABLE');
  static const pending = WorkspaceImageState._('PENDING');
  static const error = WorkspaceImageState._('ERROR');

  final String value;

  const WorkspaceImageState._(this.value);

  static const values = [available, pending, error];

  static WorkspaceImageState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => WorkspaceImageState._(value));

  @override
  bool operator ==(other) =>
      other is WorkspaceImageState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class WorkspaceImageRequiredTenancy {
  static const $default = WorkspaceImageRequiredTenancy._('DEFAULT');
  static const dedicated = WorkspaceImageRequiredTenancy._('DEDICATED');

  final String value;

  const WorkspaceImageRequiredTenancy._(this.value);

  static const values = [$default, dedicated];

  static WorkspaceImageRequiredTenancy fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => WorkspaceImageRequiredTenancy._(value));

  @override
  bool operator ==(other) =>
      other is WorkspaceImageRequiredTenancy && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes whether a WorkSpace image needs to be updated with the latest
/// drivers and other components required by Amazon WorkSpaces.
/// <note>
/// Only Windows 10 WorkSpace images can be programmatically updated at this
/// time.
/// </note>
///
/// @nodoc
class UpdateResult {
  /// A description of whether updates for the WorkSpace image are pending or
  /// available.
  final String? description;

  /// Indicates whether updated drivers or other components are available for the
  /// specified WorkSpace image.
  final bool? updateAvailable;

  UpdateResult({
    this.description,
    this.updateAvailable,
  });

  factory UpdateResult.fromJson(Map<String, dynamic> json) {
    return UpdateResult(
      description: json['Description'] as String?,
      updateAvailable: json['UpdateAvailable'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final description = this.description;
    final updateAvailable = this.updateAvailable;
    return {
      if (description != null) 'Description': description,
      if (updateAvailable != null) 'UpdateAvailable': updateAvailable,
    };
  }
}

/// Describes in-depth details about the error. These details include the
/// possible causes of the error and troubleshooting information.
///
/// @nodoc
class ErrorDetails {
  /// Indicates the error code returned.
  final WorkspaceImageErrorDetailCode? errorCode;

  /// The text of the error message related the error code.
  final String? errorMessage;

  ErrorDetails({
    this.errorCode,
    this.errorMessage,
  });

  factory ErrorDetails.fromJson(Map<String, dynamic> json) {
    return ErrorDetails(
      errorCode: (json['ErrorCode'] as String?)
          ?.let(WorkspaceImageErrorDetailCode.fromString),
      errorMessage: json['ErrorMessage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    return {
      if (errorCode != null) 'ErrorCode': errorCode.value,
      if (errorMessage != null) 'ErrorMessage': errorMessage,
    };
  }
}

/// @nodoc
class WorkspaceImageErrorDetailCode {
  static const outdatedPowershellVersion =
      WorkspaceImageErrorDetailCode._('OutdatedPowershellVersion');
  static const officeInstalled =
      WorkspaceImageErrorDetailCode._('OfficeInstalled');
  static const pCoIPAgentInstalled =
      WorkspaceImageErrorDetailCode._('PCoIPAgentInstalled');
  static const windowsUpdatesEnabled =
      WorkspaceImageErrorDetailCode._('WindowsUpdatesEnabled');
  static const autoMountDisabled =
      WorkspaceImageErrorDetailCode._('AutoMountDisabled');
  static const workspacesBYOLAccountNotFound =
      WorkspaceImageErrorDetailCode._('WorkspacesBYOLAccountNotFound');
  static const workspacesBYOLAccountDisabled =
      WorkspaceImageErrorDetailCode._('WorkspacesBYOLAccountDisabled');
  static const dHCPDisabled = WorkspaceImageErrorDetailCode._('DHCPDisabled');
  static const diskFreeSpace = WorkspaceImageErrorDetailCode._('DiskFreeSpace');
  static const additionalDrivesAttached =
      WorkspaceImageErrorDetailCode._('AdditionalDrivesAttached');
  static const oSNotSupported =
      WorkspaceImageErrorDetailCode._('OSNotSupported');
  static const domainJoined = WorkspaceImageErrorDetailCode._('DomainJoined');
  static const azureDomainJoined =
      WorkspaceImageErrorDetailCode._('AzureDomainJoined');
  static const firewallEnabled =
      WorkspaceImageErrorDetailCode._('FirewallEnabled');
  static const vMWareToolsInstalled =
      WorkspaceImageErrorDetailCode._('VMWareToolsInstalled');
  static const diskSizeExceeded =
      WorkspaceImageErrorDetailCode._('DiskSizeExceeded');
  static const incompatiblePartitioning =
      WorkspaceImageErrorDetailCode._('IncompatiblePartitioning');
  static const pendingReboot = WorkspaceImageErrorDetailCode._('PendingReboot');
  static const autoLogonEnabled =
      WorkspaceImageErrorDetailCode._('AutoLogonEnabled');
  static const realTimeUniversalDisabled =
      WorkspaceImageErrorDetailCode._('RealTimeUniversalDisabled');
  static const multipleBootPartition =
      WorkspaceImageErrorDetailCode._('MultipleBootPartition');
  static const requires64BitOS =
      WorkspaceImageErrorDetailCode._('Requires64BitOS');
  static const zeroRearmCount =
      WorkspaceImageErrorDetailCode._('ZeroRearmCount');
  static const inPlaceUpgrade =
      WorkspaceImageErrorDetailCode._('InPlaceUpgrade');
  static const antiVirusInstalled =
      WorkspaceImageErrorDetailCode._('AntiVirusInstalled');
  static const uEFINotSupported =
      WorkspaceImageErrorDetailCode._('UEFINotSupported');
  static const unknownError = WorkspaceImageErrorDetailCode._('UnknownError');
  static const appXPackagesInstalled =
      WorkspaceImageErrorDetailCode._('AppXPackagesInstalled');
  static const reservedStorageInUse =
      WorkspaceImageErrorDetailCode._('ReservedStorageInUse');
  static const additionalDrivesPresent =
      WorkspaceImageErrorDetailCode._('AdditionalDrivesPresent');
  static const windowsUpdatesRequired =
      WorkspaceImageErrorDetailCode._('WindowsUpdatesRequired');
  static const sysPrepFileMissing =
      WorkspaceImageErrorDetailCode._('SysPrepFileMissing');
  static const userProfileMissing =
      WorkspaceImageErrorDetailCode._('UserProfileMissing');
  static const insufficientDiskSpace =
      WorkspaceImageErrorDetailCode._('InsufficientDiskSpace');
  static const environmentVariablesPathMissingEntries =
      WorkspaceImageErrorDetailCode._('EnvironmentVariablesPathMissingEntries');
  static const domainAccountServicesFound =
      WorkspaceImageErrorDetailCode._('DomainAccountServicesFound');
  static const invalidIp = WorkspaceImageErrorDetailCode._('InvalidIp');
  static const remoteDesktopServicesDisabled =
      WorkspaceImageErrorDetailCode._('RemoteDesktopServicesDisabled');
  static const windowsModulesInstallerDisabled =
      WorkspaceImageErrorDetailCode._('WindowsModulesInstallerDisabled');
  static const amazonSsmAgentEnabled =
      WorkspaceImageErrorDetailCode._('AmazonSsmAgentEnabled');
  static const unsupportedSecurityProtocol =
      WorkspaceImageErrorDetailCode._('UnsupportedSecurityProtocol');
  static const multipleUserProfiles =
      WorkspaceImageErrorDetailCode._('MultipleUserProfiles');
  static const stagedAppxPackage =
      WorkspaceImageErrorDetailCode._('StagedAppxPackage');
  static const unsupportedOsUpgrade =
      WorkspaceImageErrorDetailCode._('UnsupportedOsUpgrade');
  static const insufficientRearmCount =
      WorkspaceImageErrorDetailCode._('InsufficientRearmCount');
  static const protocolOSIncompatibility =
      WorkspaceImageErrorDetailCode._('ProtocolOSIncompatibility');
  static const memoryIntegrityIncompatibility =
      WorkspaceImageErrorDetailCode._('MemoryIntegrityIncompatibility');
  static const restrictedDriveLetterInUse =
      WorkspaceImageErrorDetailCode._('RestrictedDriveLetterInUse');

  final String value;

  const WorkspaceImageErrorDetailCode._(this.value);

  static const values = [
    outdatedPowershellVersion,
    officeInstalled,
    pCoIPAgentInstalled,
    windowsUpdatesEnabled,
    autoMountDisabled,
    workspacesBYOLAccountNotFound,
    workspacesBYOLAccountDisabled,
    dHCPDisabled,
    diskFreeSpace,
    additionalDrivesAttached,
    oSNotSupported,
    domainJoined,
    azureDomainJoined,
    firewallEnabled,
    vMWareToolsInstalled,
    diskSizeExceeded,
    incompatiblePartitioning,
    pendingReboot,
    autoLogonEnabled,
    realTimeUniversalDisabled,
    multipleBootPartition,
    requires64BitOS,
    zeroRearmCount,
    inPlaceUpgrade,
    antiVirusInstalled,
    uEFINotSupported,
    unknownError,
    appXPackagesInstalled,
    reservedStorageInUse,
    additionalDrivesPresent,
    windowsUpdatesRequired,
    sysPrepFileMissing,
    userProfileMissing,
    insufficientDiskSpace,
    environmentVariablesPathMissingEntries,
    domainAccountServicesFound,
    invalidIp,
    remoteDesktopServicesDisabled,
    windowsModulesInstallerDisabled,
    amazonSsmAgentEnabled,
    unsupportedSecurityProtocol,
    multipleUserProfiles,
    stagedAppxPackage,
    unsupportedOsUpgrade,
    insufficientRearmCount,
    protocolOSIncompatibility,
    memoryIntegrityIncompatibility,
    restrictedDriveLetterInUse
  ];

  static WorkspaceImageErrorDetailCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => WorkspaceImageErrorDetailCode._(value));

  @override
  bool operator ==(other) =>
      other is WorkspaceImageErrorDetailCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class OperatingSystemType {
  static const windows = OperatingSystemType._('WINDOWS');
  static const linux = OperatingSystemType._('LINUX');

  final String value;

  const OperatingSystemType._(this.value);

  static const values = [windows, linux];

  static OperatingSystemType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => OperatingSystemType._(value));

  @override
  bool operator ==(other) =>
      other is OperatingSystemType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ImageType {
  static const owned = ImageType._('OWNED');
  static const shared = ImageType._('SHARED');

  final String value;

  const ImageType._(this.value);

  static const values = [owned, shared];

  static ImageType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ImageType._(value));

  @override
  bool operator ==(other) => other is ImageType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the Amazon Web Services accounts that have been granted permission
/// to use a shared image. For more information about sharing images, see <a
/// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/share-custom-image.html">
/// Share or Unshare a Custom WorkSpaces Image</a>.
///
/// @nodoc
class ImagePermission {
  /// The identifier of the Amazon Web Services account that an image has been
  /// shared with.
  final String? sharedAccountId;

  ImagePermission({
    this.sharedAccountId,
  });

  factory ImagePermission.fromJson(Map<String, dynamic> json) {
    return ImagePermission(
      sharedAccountId: json['SharedAccountId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final sharedAccountId = this.sharedAccountId;
    return {
      if (sharedAccountId != null) 'SharedAccountId': sharedAccountId,
    };
  }
}

/// Describes a directory that is used with Amazon WorkSpaces.
///
/// @nodoc
class WorkspaceDirectory {
  /// Information about the Active Directory config.
  final ActiveDirectoryConfig? activeDirectoryConfig;

  /// The directory alias.
  final String? alias;

  /// The certificate-based authentication properties used to authenticate SAML
  /// 2.0 Identity Provider (IdP) user identities to Active Directory for
  /// WorkSpaces login.
  final CertificateBasedAuthProperties? certificateBasedAuthProperties;

  /// The user name for the service account.
  final String? customerUserName;

  /// The directory identifier.
  final String? directoryId;

  /// The name of the directory.
  final String? directoryName;

  /// The directory type.
  final WorkspaceDirectoryType? directoryType;

  /// The IP addresses of the DNS servers for the directory.
  final List<String>? dnsIpAddresses;

  /// The IPv6 addresses of the DNS servers for the directory.
  final List<String>? dnsIpv6Addresses;

  /// Endpoint encryption mode that allows you to configure the specified
  /// directory between Standard TLS and FIPS 140-2 validated mode.
  final EndpointEncryptionMode? endpointEncryptionMode;

  /// The error message returned.
  final String? errorMessage;

  /// Specifies details about identity center configurations.
  final IDCConfig? iDCConfig;

  /// The identifier of the IAM role. This is the role that allows Amazon
  /// WorkSpaces to make calls to other services, such as Amazon EC2, on your
  /// behalf.
  final String? iamRoleId;

  /// Specifies details about Microsoft Entra configurations.
  final MicrosoftEntraConfig? microsoftEntraConfig;

  /// The registration code for the directory. This is the code that users enter
  /// in their Amazon WorkSpaces client application to connect to the directory.
  final String? registrationCode;

  /// Describes the enablement status, user access URL, and relay state parameter
  /// name that are used for configuring federation with an SAML 2.0 identity
  /// provider.
  final SamlProperties? samlProperties;

  /// The default self-service permissions for WorkSpaces in the directory.
  final SelfservicePermissions? selfservicePermissions;

  /// The state of the directory's registration with Amazon WorkSpaces. After a
  /// directory is deregistered, the <code>DEREGISTERED</code> state is returned
  /// very briefly before the directory metadata is cleaned up, so this state is
  /// rarely returned. To confirm that a directory is deregistered, check for the
  /// directory ID by using <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/api/API_DescribeWorkspaceDirectories.html">
  /// DescribeWorkspaceDirectories</a>. If the directory ID isn't returned, then
  /// the directory has been successfully deregistered.
  final WorkspaceDirectoryState? state;

  /// The streaming properties to configure.
  final StreamingProperties? streamingProperties;

  /// The identifiers of the subnets used with the directory.
  final List<String>? subnetIds;

  /// Specifies whether the directory is dedicated or shared. To use Bring Your
  /// Own License (BYOL), this value must be set to <code>DEDICATED</code>. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/byol-windows-images.html">Bring
  /// Your Own Windows Desktop Images</a>.
  final Tenancy? tenancy;

  /// Indicates the identity type of the specifired user.
  final UserIdentityType? userIdentityType;

  /// The devices and operating systems that users can use to access WorkSpaces.
  final WorkspaceAccessProperties? workspaceAccessProperties;

  /// The default creation properties for all WorkSpaces in the directory.
  final DefaultWorkspaceCreationProperties? workspaceCreationProperties;

  /// The description of the WorkSpace directory
  final String? workspaceDirectoryDescription;

  /// The name fo the WorkSpace directory.
  final String? workspaceDirectoryName;

  /// The identifier of the security group that is assigned to new WorkSpaces.
  final String? workspaceSecurityGroupId;

  /// Indicates whether the directory's WorkSpace type is personal or pools.
  final WorkspaceType? workspaceType;

  /// The identifiers of the IP access control groups associated with the
  /// directory.
  final List<String>? ipGroupIds;

  WorkspaceDirectory({
    this.activeDirectoryConfig,
    this.alias,
    this.certificateBasedAuthProperties,
    this.customerUserName,
    this.directoryId,
    this.directoryName,
    this.directoryType,
    this.dnsIpAddresses,
    this.dnsIpv6Addresses,
    this.endpointEncryptionMode,
    this.errorMessage,
    this.iDCConfig,
    this.iamRoleId,
    this.microsoftEntraConfig,
    this.registrationCode,
    this.samlProperties,
    this.selfservicePermissions,
    this.state,
    this.streamingProperties,
    this.subnetIds,
    this.tenancy,
    this.userIdentityType,
    this.workspaceAccessProperties,
    this.workspaceCreationProperties,
    this.workspaceDirectoryDescription,
    this.workspaceDirectoryName,
    this.workspaceSecurityGroupId,
    this.workspaceType,
    this.ipGroupIds,
  });

  factory WorkspaceDirectory.fromJson(Map<String, dynamic> json) {
    return WorkspaceDirectory(
      activeDirectoryConfig: json['ActiveDirectoryConfig'] != null
          ? ActiveDirectoryConfig.fromJson(
              json['ActiveDirectoryConfig'] as Map<String, dynamic>)
          : null,
      alias: json['Alias'] as String?,
      certificateBasedAuthProperties: json['CertificateBasedAuthProperties'] !=
              null
          ? CertificateBasedAuthProperties.fromJson(
              json['CertificateBasedAuthProperties'] as Map<String, dynamic>)
          : null,
      customerUserName: json['CustomerUserName'] as String?,
      directoryId: json['DirectoryId'] as String?,
      directoryName: json['DirectoryName'] as String?,
      directoryType: (json['DirectoryType'] as String?)
          ?.let(WorkspaceDirectoryType.fromString),
      dnsIpAddresses: (json['DnsIpAddresses'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      dnsIpv6Addresses: (json['DnsIpv6Addresses'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      endpointEncryptionMode: (json['EndpointEncryptionMode'] as String?)
          ?.let(EndpointEncryptionMode.fromString),
      errorMessage: json['ErrorMessage'] as String?,
      iDCConfig: json['IDCConfig'] != null
          ? IDCConfig.fromJson(json['IDCConfig'] as Map<String, dynamic>)
          : null,
      iamRoleId: json['IamRoleId'] as String?,
      microsoftEntraConfig: json['MicrosoftEntraConfig'] != null
          ? MicrosoftEntraConfig.fromJson(
              json['MicrosoftEntraConfig'] as Map<String, dynamic>)
          : null,
      registrationCode: json['RegistrationCode'] as String?,
      samlProperties: json['SamlProperties'] != null
          ? SamlProperties.fromJson(
              json['SamlProperties'] as Map<String, dynamic>)
          : null,
      selfservicePermissions: json['SelfservicePermissions'] != null
          ? SelfservicePermissions.fromJson(
              json['SelfservicePermissions'] as Map<String, dynamic>)
          : null,
      state:
          (json['State'] as String?)?.let(WorkspaceDirectoryState.fromString),
      streamingProperties: json['StreamingProperties'] != null
          ? StreamingProperties.fromJson(
              json['StreamingProperties'] as Map<String, dynamic>)
          : null,
      subnetIds: (json['SubnetIds'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      tenancy: (json['Tenancy'] as String?)?.let(Tenancy.fromString),
      userIdentityType: (json['UserIdentityType'] as String?)
          ?.let(UserIdentityType.fromString),
      workspaceAccessProperties: json['WorkspaceAccessProperties'] != null
          ? WorkspaceAccessProperties.fromJson(
              json['WorkspaceAccessProperties'] as Map<String, dynamic>)
          : null,
      workspaceCreationProperties: json['WorkspaceCreationProperties'] != null
          ? DefaultWorkspaceCreationProperties.fromJson(
              json['WorkspaceCreationProperties'] as Map<String, dynamic>)
          : null,
      workspaceDirectoryDescription:
          json['WorkspaceDirectoryDescription'] as String?,
      workspaceDirectoryName: json['WorkspaceDirectoryName'] as String?,
      workspaceSecurityGroupId: json['WorkspaceSecurityGroupId'] as String?,
      workspaceType:
          (json['WorkspaceType'] as String?)?.let(WorkspaceType.fromString),
      ipGroupIds: (json['ipGroupIds'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final activeDirectoryConfig = this.activeDirectoryConfig;
    final alias = this.alias;
    final certificateBasedAuthProperties = this.certificateBasedAuthProperties;
    final customerUserName = this.customerUserName;
    final directoryId = this.directoryId;
    final directoryName = this.directoryName;
    final directoryType = this.directoryType;
    final dnsIpAddresses = this.dnsIpAddresses;
    final dnsIpv6Addresses = this.dnsIpv6Addresses;
    final endpointEncryptionMode = this.endpointEncryptionMode;
    final errorMessage = this.errorMessage;
    final iDCConfig = this.iDCConfig;
    final iamRoleId = this.iamRoleId;
    final microsoftEntraConfig = this.microsoftEntraConfig;
    final registrationCode = this.registrationCode;
    final samlProperties = this.samlProperties;
    final selfservicePermissions = this.selfservicePermissions;
    final state = this.state;
    final streamingProperties = this.streamingProperties;
    final subnetIds = this.subnetIds;
    final tenancy = this.tenancy;
    final userIdentityType = this.userIdentityType;
    final workspaceAccessProperties = this.workspaceAccessProperties;
    final workspaceCreationProperties = this.workspaceCreationProperties;
    final workspaceDirectoryDescription = this.workspaceDirectoryDescription;
    final workspaceDirectoryName = this.workspaceDirectoryName;
    final workspaceSecurityGroupId = this.workspaceSecurityGroupId;
    final workspaceType = this.workspaceType;
    final ipGroupIds = this.ipGroupIds;
    return {
      if (activeDirectoryConfig != null)
        'ActiveDirectoryConfig': activeDirectoryConfig,
      if (alias != null) 'Alias': alias,
      if (certificateBasedAuthProperties != null)
        'CertificateBasedAuthProperties': certificateBasedAuthProperties,
      if (customerUserName != null) 'CustomerUserName': customerUserName,
      if (directoryId != null) 'DirectoryId': directoryId,
      if (directoryName != null) 'DirectoryName': directoryName,
      if (directoryType != null) 'DirectoryType': directoryType.value,
      if (dnsIpAddresses != null) 'DnsIpAddresses': dnsIpAddresses,
      if (dnsIpv6Addresses != null) 'DnsIpv6Addresses': dnsIpv6Addresses,
      if (endpointEncryptionMode != null)
        'EndpointEncryptionMode': endpointEncryptionMode.value,
      if (errorMessage != null) 'ErrorMessage': errorMessage,
      if (iDCConfig != null) 'IDCConfig': iDCConfig,
      if (iamRoleId != null) 'IamRoleId': iamRoleId,
      if (microsoftEntraConfig != null)
        'MicrosoftEntraConfig': microsoftEntraConfig,
      if (registrationCode != null) 'RegistrationCode': registrationCode,
      if (samlProperties != null) 'SamlProperties': samlProperties,
      if (selfservicePermissions != null)
        'SelfservicePermissions': selfservicePermissions,
      if (state != null) 'State': state.value,
      if (streamingProperties != null)
        'StreamingProperties': streamingProperties,
      if (subnetIds != null) 'SubnetIds': subnetIds,
      if (tenancy != null) 'Tenancy': tenancy.value,
      if (userIdentityType != null) 'UserIdentityType': userIdentityType.value,
      if (workspaceAccessProperties != null)
        'WorkspaceAccessProperties': workspaceAccessProperties,
      if (workspaceCreationProperties != null)
        'WorkspaceCreationProperties': workspaceCreationProperties,
      if (workspaceDirectoryDescription != null)
        'WorkspaceDirectoryDescription': workspaceDirectoryDescription,
      if (workspaceDirectoryName != null)
        'WorkspaceDirectoryName': workspaceDirectoryName,
      if (workspaceSecurityGroupId != null)
        'WorkspaceSecurityGroupId': workspaceSecurityGroupId,
      if (workspaceType != null) 'WorkspaceType': workspaceType.value,
      if (ipGroupIds != null) 'ipGroupIds': ipGroupIds,
    };
  }
}

/// @nodoc
class WorkspaceDirectoryType {
  static const simpleAd = WorkspaceDirectoryType._('SIMPLE_AD');
  static const adConnector = WorkspaceDirectoryType._('AD_CONNECTOR');
  static const customerManaged = WorkspaceDirectoryType._('CUSTOMER_MANAGED');
  static const awsIamIdentityCenter =
      WorkspaceDirectoryType._('AWS_IAM_IDENTITY_CENTER');

  final String value;

  const WorkspaceDirectoryType._(this.value);

  static const values = [
    simpleAd,
    adConnector,
    customerManaged,
    awsIamIdentityCenter
  ];

  static WorkspaceDirectoryType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => WorkspaceDirectoryType._(value));

  @override
  bool operator ==(other) =>
      other is WorkspaceDirectoryType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the default values that are used to create WorkSpaces. For more
/// information, see <a
/// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/update-directory-details.html">Update
/// Directory Details for Your WorkSpaces</a>.
///
/// @nodoc
class DefaultWorkspaceCreationProperties {
  /// The identifier of the default security group to apply to WorkSpaces when
  /// they are created. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/amazon-workspaces-security-groups.html">
  /// Security Groups for Your WorkSpaces</a>.
  final String? customSecurityGroupId;

  /// The organizational unit (OU) in the directory for the WorkSpace machine
  /// accounts.
  final String? defaultOu;

  /// Specifies whether to automatically assign an Elastic public IP address to
  /// WorkSpaces in this directory by default. If enabled, the Elastic public IP
  /// address allows outbound internet access from your WorkSpaces when you’re
  /// using an internet gateway in the Amazon VPC in which your WorkSpaces are
  /// located. If you're using a Network Address Translation (NAT) gateway for
  /// outbound internet access from your VPC, or if your WorkSpaces are in public
  /// subnets and you manually assign them Elastic IP addresses, you should
  /// disable this setting. This setting applies to new WorkSpaces that you launch
  /// or to existing WorkSpaces that you rebuild. For more information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/amazon-workspaces-vpc.html">
  /// Configure a VPC for Amazon WorkSpaces</a>.
  final bool? enableInternetAccess;

  /// Specifies whether maintenance mode is enabled for WorkSpaces. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/workspace-maintenance.html">WorkSpace
  /// Maintenance</a>.
  final bool? enableMaintenanceMode;

  /// Indicates the IAM role ARN of the instance.
  final String? instanceIamRoleArn;

  /// Specifies whether WorkSpace users are local administrators on their
  /// WorkSpaces.
  final bool? userEnabledAsLocalAdministrator;

  DefaultWorkspaceCreationProperties({
    this.customSecurityGroupId,
    this.defaultOu,
    this.enableInternetAccess,
    this.enableMaintenanceMode,
    this.instanceIamRoleArn,
    this.userEnabledAsLocalAdministrator,
  });

  factory DefaultWorkspaceCreationProperties.fromJson(
      Map<String, dynamic> json) {
    return DefaultWorkspaceCreationProperties(
      customSecurityGroupId: json['CustomSecurityGroupId'] as String?,
      defaultOu: json['DefaultOu'] as String?,
      enableInternetAccess: json['EnableInternetAccess'] as bool?,
      enableMaintenanceMode: json['EnableMaintenanceMode'] as bool?,
      instanceIamRoleArn: json['InstanceIamRoleArn'] as String?,
      userEnabledAsLocalAdministrator:
          json['UserEnabledAsLocalAdministrator'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final customSecurityGroupId = this.customSecurityGroupId;
    final defaultOu = this.defaultOu;
    final enableInternetAccess = this.enableInternetAccess;
    final enableMaintenanceMode = this.enableMaintenanceMode;
    final instanceIamRoleArn = this.instanceIamRoleArn;
    final userEnabledAsLocalAdministrator =
        this.userEnabledAsLocalAdministrator;
    return {
      if (customSecurityGroupId != null)
        'CustomSecurityGroupId': customSecurityGroupId,
      if (defaultOu != null) 'DefaultOu': defaultOu,
      if (enableInternetAccess != null)
        'EnableInternetAccess': enableInternetAccess,
      if (enableMaintenanceMode != null)
        'EnableMaintenanceMode': enableMaintenanceMode,
      if (instanceIamRoleArn != null) 'InstanceIamRoleArn': instanceIamRoleArn,
      if (userEnabledAsLocalAdministrator != null)
        'UserEnabledAsLocalAdministrator': userEnabledAsLocalAdministrator,
    };
  }
}

/// Specifies the configurations of the identity center.
///
/// @nodoc
class IDCConfig {
  /// The Amazon Resource Name (ARN) of the application.
  final String? applicationArn;

  /// The Amazon Resource Name (ARN) of the identity center instance.
  final String? instanceArn;

  IDCConfig({
    this.applicationArn,
    this.instanceArn,
  });

  factory IDCConfig.fromJson(Map<String, dynamic> json) {
    return IDCConfig(
      applicationArn: json['ApplicationArn'] as String?,
      instanceArn: json['InstanceArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final applicationArn = this.applicationArn;
    final instanceArn = this.instanceArn;
    return {
      if (applicationArn != null) 'ApplicationArn': applicationArn,
      if (instanceArn != null) 'InstanceArn': instanceArn,
    };
  }
}

/// Describes the filter conditions for the WorkSpaces to return.
///
/// @nodoc
class DescribeWorkspaceDirectoriesFilter {
  /// The name of the WorkSpaces to filter.
  final DescribeWorkspaceDirectoriesFilterName name;

  /// The values for filtering WorkSpaces
  final List<String> values;

  DescribeWorkspaceDirectoriesFilter({
    required this.name,
    required this.values,
  });

  Map<String, dynamic> toJson() {
    final name = this.name;
    final values = this.values;
    return {
      'Name': name.value,
      'Values': values,
    };
  }
}

/// @nodoc
class DescribeWorkspaceDirectoriesFilterName {
  static const userIdentityType =
      DescribeWorkspaceDirectoriesFilterName._('USER_IDENTITY_TYPE');
  static const workspaceType =
      DescribeWorkspaceDirectoriesFilterName._('WORKSPACE_TYPE');

  final String value;

  const DescribeWorkspaceDirectoriesFilterName._(this.value);

  static const values = [userIdentityType, workspaceType];

  static DescribeWorkspaceDirectoriesFilterName fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DescribeWorkspaceDirectoriesFilterName._(value));

  @override
  bool operator ==(other) =>
      other is DescribeWorkspaceDirectoriesFilterName && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes a WorkSpace bundle.
///
/// @nodoc
class WorkspaceBundle {
  /// The identifier of the bundle.
  final String? bundleId;

  /// The type of WorkSpace bundle.
  final BundleType? bundleType;

  /// The compute type of the bundle. For more information, see <a
  /// href="http://aws.amazon.com/workspaces/details/#Amazon_WorkSpaces_Bundles">Amazon
  /// WorkSpaces Bundles</a>.
  final ComputeType? computeType;

  /// The time when the bundle was created.
  final DateTime? creationTime;

  /// The description of the bundle.
  final String? description;

  /// The identifier of the image that was used to create the bundle.
  final String? imageId;

  /// The last time that the bundle was updated.
  final DateTime? lastUpdatedTime;

  /// The name of the bundle.
  final String? name;

  /// The owner of the bundle. This is the account identifier of the owner, or
  /// <code>AMAZON</code> if the bundle is provided by Amazon Web Services.
  final String? owner;

  /// The size of the root volume.
  final RootStorage? rootStorage;

  /// The state of the WorkSpace bundle.
  final WorkspaceBundleState? state;

  /// The size of the user volume.
  final UserStorage? userStorage;

  WorkspaceBundle({
    this.bundleId,
    this.bundleType,
    this.computeType,
    this.creationTime,
    this.description,
    this.imageId,
    this.lastUpdatedTime,
    this.name,
    this.owner,
    this.rootStorage,
    this.state,
    this.userStorage,
  });

  factory WorkspaceBundle.fromJson(Map<String, dynamic> json) {
    return WorkspaceBundle(
      bundleId: json['BundleId'] as String?,
      bundleType: (json['BundleType'] as String?)?.let(BundleType.fromString),
      computeType: json['ComputeType'] != null
          ? ComputeType.fromJson(json['ComputeType'] as Map<String, dynamic>)
          : null,
      creationTime: timeStampFromJson(json['CreationTime']),
      description: json['Description'] as String?,
      imageId: json['ImageId'] as String?,
      lastUpdatedTime: timeStampFromJson(json['LastUpdatedTime']),
      name: json['Name'] as String?,
      owner: json['Owner'] as String?,
      rootStorage: json['RootStorage'] != null
          ? RootStorage.fromJson(json['RootStorage'] as Map<String, dynamic>)
          : null,
      state: (json['State'] as String?)?.let(WorkspaceBundleState.fromString),
      userStorage: json['UserStorage'] != null
          ? UserStorage.fromJson(json['UserStorage'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final bundleId = this.bundleId;
    final bundleType = this.bundleType;
    final computeType = this.computeType;
    final creationTime = this.creationTime;
    final description = this.description;
    final imageId = this.imageId;
    final lastUpdatedTime = this.lastUpdatedTime;
    final name = this.name;
    final owner = this.owner;
    final rootStorage = this.rootStorage;
    final state = this.state;
    final userStorage = this.userStorage;
    return {
      if (bundleId != null) 'BundleId': bundleId,
      if (bundleType != null) 'BundleType': bundleType.value,
      if (computeType != null) 'ComputeType': computeType,
      if (creationTime != null)
        'CreationTime': unixTimestampToJson(creationTime),
      if (description != null) 'Description': description,
      if (imageId != null) 'ImageId': imageId,
      if (lastUpdatedTime != null)
        'LastUpdatedTime': unixTimestampToJson(lastUpdatedTime),
      if (name != null) 'Name': name,
      if (owner != null) 'Owner': owner,
      if (rootStorage != null) 'RootStorage': rootStorage,
      if (state != null) 'State': state.value,
      if (userStorage != null) 'UserStorage': userStorage,
    };
  }
}

/// Describes the root volume for a WorkSpace bundle.
///
/// @nodoc
class RootStorage {
  /// The size of the root volume.
  final String capacity;

  RootStorage({
    required this.capacity,
  });

  factory RootStorage.fromJson(Map<String, dynamic> json) {
    return RootStorage(
      capacity: (json['Capacity'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final capacity = this.capacity;
    return {
      'Capacity': capacity,
    };
  }
}

/// Describes the user volume for a WorkSpace bundle.
///
/// @nodoc
class UserStorage {
  /// The size of the user volume.
  final String capacity;

  UserStorage({
    required this.capacity,
  });

  factory UserStorage.fromJson(Map<String, dynamic> json) {
    return UserStorage(
      capacity: (json['Capacity'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final capacity = this.capacity;
    return {
      'Capacity': capacity,
    };
  }
}

/// Describes the compute type of the bundle.
///
/// @nodoc
class ComputeType {
  /// The compute type.
  final Compute? name;

  ComputeType({
    this.name,
  });

  factory ComputeType.fromJson(Map<String, dynamic> json) {
    return ComputeType(
      name: (json['Name'] as String?)?.let(Compute.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    return {
      if (name != null) 'Name': name.value,
    };
  }
}

/// @nodoc
class WorkspaceBundleState {
  static const available = WorkspaceBundleState._('AVAILABLE');
  static const pending = WorkspaceBundleState._('PENDING');
  static const error = WorkspaceBundleState._('ERROR');

  final String value;

  const WorkspaceBundleState._(this.value);

  static const values = [available, pending, error];

  static WorkspaceBundleState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => WorkspaceBundleState._(value));

  @override
  bool operator ==(other) =>
      other is WorkspaceBundleState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class BundleType {
  static const regular = BundleType._('REGULAR');
  static const standby = BundleType._('STANDBY');

  final String value;

  const BundleType._(this.value);

  static const values = [regular, standby];

  static BundleType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => BundleType._(value));

  @override
  bool operator ==(other) => other is BundleType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes an IP access control group.
///
/// @nodoc
class WorkspacesIpGroup {
  /// The description of the group.
  final String? groupDesc;

  /// The identifier of the group.
  final String? groupId;

  /// The name of the group.
  final String? groupName;

  /// The rules.
  final List<IpRuleItem>? userRules;

  WorkspacesIpGroup({
    this.groupDesc,
    this.groupId,
    this.groupName,
    this.userRules,
  });

  factory WorkspacesIpGroup.fromJson(Map<String, dynamic> json) {
    return WorkspacesIpGroup(
      groupDesc: json['groupDesc'] as String?,
      groupId: json['groupId'] as String?,
      groupName: json['groupName'] as String?,
      userRules: (json['userRules'] as List?)
          ?.nonNulls
          .map((e) => IpRuleItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final groupDesc = this.groupDesc;
    final groupId = this.groupId;
    final groupName = this.groupName;
    final userRules = this.userRules;
    return {
      if (groupDesc != null) 'groupDesc': groupDesc,
      if (groupId != null) 'groupId': groupId,
      if (groupName != null) 'groupName': groupName,
      if (userRules != null) 'userRules': userRules,
    };
  }
}

/// Describes the association between an application and an image resource.
///
/// @nodoc
class ImageResourceAssociation {
  /// The identifier of the associated resource.
  final String? associatedResourceId;

  /// The resource type of the associated resources.
  final ImageAssociatedResourceType? associatedResourceType;

  /// The time the association is created.
  final DateTime? created;

  /// The identifier of the image.
  final String? imageId;

  /// The time the association status was last updated.
  final DateTime? lastUpdatedTime;

  /// The status of the image resource association.
  final AssociationState? state;

  /// The reason the association deployment failed.
  final AssociationStateReason? stateReason;

  ImageResourceAssociation({
    this.associatedResourceId,
    this.associatedResourceType,
    this.created,
    this.imageId,
    this.lastUpdatedTime,
    this.state,
    this.stateReason,
  });

  factory ImageResourceAssociation.fromJson(Map<String, dynamic> json) {
    return ImageResourceAssociation(
      associatedResourceId: json['AssociatedResourceId'] as String?,
      associatedResourceType: (json['AssociatedResourceType'] as String?)
          ?.let(ImageAssociatedResourceType.fromString),
      created: timeStampFromJson(json['Created']),
      imageId: json['ImageId'] as String?,
      lastUpdatedTime: timeStampFromJson(json['LastUpdatedTime']),
      state: (json['State'] as String?)?.let(AssociationState.fromString),
      stateReason: json['StateReason'] != null
          ? AssociationStateReason.fromJson(
              json['StateReason'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final associatedResourceId = this.associatedResourceId;
    final associatedResourceType = this.associatedResourceType;
    final created = this.created;
    final imageId = this.imageId;
    final lastUpdatedTime = this.lastUpdatedTime;
    final state = this.state;
    final stateReason = this.stateReason;
    return {
      if (associatedResourceId != null)
        'AssociatedResourceId': associatedResourceId,
      if (associatedResourceType != null)
        'AssociatedResourceType': associatedResourceType.value,
      if (created != null) 'Created': unixTimestampToJson(created),
      if (imageId != null) 'ImageId': imageId,
      if (lastUpdatedTime != null)
        'LastUpdatedTime': unixTimestampToJson(lastUpdatedTime),
      if (state != null) 'State': state.value,
      if (stateReason != null) 'StateReason': stateReason,
    };
  }
}

/// @nodoc
class ImageAssociatedResourceType {
  static const application = ImageAssociatedResourceType._('APPLICATION');

  final String value;

  const ImageAssociatedResourceType._(this.value);

  static const values = [application];

  static ImageAssociatedResourceType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ImageAssociatedResourceType._(value));

  @override
  bool operator ==(other) =>
      other is ImageAssociatedResourceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes in-depth details about the error. These details include the
/// possible causes of the error and troubleshooting information.
///
/// @nodoc
class CustomWorkspaceImageImportErrorDetails {
  /// The error code that is returned for the image import.
  final String? errorCode;

  /// The text of the error message that is returned for the image import.
  final String? errorMessage;

  CustomWorkspaceImageImportErrorDetails({
    this.errorCode,
    this.errorMessage,
  });

  factory CustomWorkspaceImageImportErrorDetails.fromJson(
      Map<String, dynamic> json) {
    return CustomWorkspaceImageImportErrorDetails(
      errorCode: json['ErrorCode'] as String?,
      errorMessage: json['ErrorMessage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    return {
      if (errorCode != null) 'ErrorCode': errorCode,
      if (errorMessage != null) 'ErrorMessage': errorMessage,
    };
  }
}

/// Describes a connection alias. Connection aliases are used for cross-Region
/// redirection. For more information, see <a
/// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html">
/// Cross-Region Redirection for Amazon WorkSpaces</a>.
///
/// @nodoc
class ConnectionAlias {
  /// The identifier of the connection alias.
  final String? aliasId;

  /// The association status of the connection alias.
  final List<ConnectionAliasAssociation>? associations;

  /// The connection string specified for the connection alias. The connection
  /// string must be in the form of a fully qualified domain name (FQDN), such as
  /// <code>www.example.com</code>.
  final String? connectionString;

  /// The identifier of the Amazon Web Services account that owns the connection
  /// alias.
  final String? ownerAccountId;

  /// The current state of the connection alias.
  final ConnectionAliasState? state;

  ConnectionAlias({
    this.aliasId,
    this.associations,
    this.connectionString,
    this.ownerAccountId,
    this.state,
  });

  factory ConnectionAlias.fromJson(Map<String, dynamic> json) {
    return ConnectionAlias(
      aliasId: json['AliasId'] as String?,
      associations: (json['Associations'] as List?)
          ?.nonNulls
          .map((e) =>
              ConnectionAliasAssociation.fromJson(e as Map<String, dynamic>))
          .toList(),
      connectionString: json['ConnectionString'] as String?,
      ownerAccountId: json['OwnerAccountId'] as String?,
      state: (json['State'] as String?)?.let(ConnectionAliasState.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final aliasId = this.aliasId;
    final associations = this.associations;
    final connectionString = this.connectionString;
    final ownerAccountId = this.ownerAccountId;
    final state = this.state;
    return {
      if (aliasId != null) 'AliasId': aliasId,
      if (associations != null) 'Associations': associations,
      if (connectionString != null) 'ConnectionString': connectionString,
      if (ownerAccountId != null) 'OwnerAccountId': ownerAccountId,
      if (state != null) 'State': state.value,
    };
  }
}

/// @nodoc
class ConnectionAliasState {
  static const creating = ConnectionAliasState._('CREATING');
  static const created = ConnectionAliasState._('CREATED');
  static const deleting = ConnectionAliasState._('DELETING');

  final String value;

  const ConnectionAliasState._(this.value);

  static const values = [creating, created, deleting];

  static ConnectionAliasState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ConnectionAliasState._(value));

  @override
  bool operator ==(other) =>
      other is ConnectionAliasState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes a connection alias association that is used for cross-Region
/// redirection. For more information, see <a
/// href="https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html">
/// Cross-Region Redirection for Amazon WorkSpaces</a>.
///
/// @nodoc
class ConnectionAliasAssociation {
  /// The identifier of the Amazon Web Services account that associated the
  /// connection alias with a directory.
  final String? associatedAccountId;

  /// The association status of the connection alias.
  final AssociationStatus? associationStatus;

  /// The identifier of the connection alias association. You use the connection
  /// identifier in the DNS TXT record when you're configuring your DNS routing
  /// policies.
  final String? connectionIdentifier;

  /// The identifier of the directory associated with a connection alias.
  final String? resourceId;

  ConnectionAliasAssociation({
    this.associatedAccountId,
    this.associationStatus,
    this.connectionIdentifier,
    this.resourceId,
  });

  factory ConnectionAliasAssociation.fromJson(Map<String, dynamic> json) {
    return ConnectionAliasAssociation(
      associatedAccountId: json['AssociatedAccountId'] as String?,
      associationStatus: (json['AssociationStatus'] as String?)
          ?.let(AssociationStatus.fromString),
      connectionIdentifier: json['ConnectionIdentifier'] as String?,
      resourceId: json['ResourceId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final associatedAccountId = this.associatedAccountId;
    final associationStatus = this.associationStatus;
    final connectionIdentifier = this.connectionIdentifier;
    final resourceId = this.resourceId;
    return {
      if (associatedAccountId != null)
        'AssociatedAccountId': associatedAccountId,
      if (associationStatus != null)
        'AssociationStatus': associationStatus.value,
      if (connectionIdentifier != null)
        'ConnectionIdentifier': connectionIdentifier,
      if (resourceId != null) 'ResourceId': resourceId,
    };
  }
}

/// @nodoc
class AssociationStatus {
  static const notAssociated = AssociationStatus._('NOT_ASSOCIATED');
  static const associatedWithOwnerAccount =
      AssociationStatus._('ASSOCIATED_WITH_OWNER_ACCOUNT');
  static const associatedWithSharedAccount =
      AssociationStatus._('ASSOCIATED_WITH_SHARED_ACCOUNT');
  static const pendingAssociation = AssociationStatus._('PENDING_ASSOCIATION');
  static const pendingDisassociation =
      AssociationStatus._('PENDING_DISASSOCIATION');

  final String value;

  const AssociationStatus._(this.value);

  static const values = [
    notAssociated,
    associatedWithOwnerAccount,
    associatedWithSharedAccount,
    pendingAssociation,
    pendingDisassociation
  ];

  static AssociationStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AssociationStatus._(value));

  @override
  bool operator ==(other) => other is AssociationStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes an Connect Customer client add-in.
///
/// @nodoc
class ConnectClientAddIn {
  /// The client add-in identifier.
  final String? addInId;

  /// The name of the client add in.
  final String? name;

  /// The directory identifier for which the client add-in is configured.
  final String? resourceId;

  /// The endpoint URL of the client add-in.
  final String? url;

  ConnectClientAddIn({
    this.addInId,
    this.name,
    this.resourceId,
    this.url,
  });

  factory ConnectClientAddIn.fromJson(Map<String, dynamic> json) {
    return ConnectClientAddIn(
      addInId: json['AddInId'] as String?,
      name: json['Name'] as String?,
      resourceId: json['ResourceId'] as String?,
      url: json['URL'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final addInId = this.addInId;
    final name = this.name;
    final resourceId = this.resourceId;
    final url = this.url;
    return {
      if (addInId != null) 'AddInId': addInId,
      if (name != null) 'Name': name,
      if (resourceId != null) 'ResourceId': resourceId,
      if (url != null) 'URL': url,
    };
  }
}

/// Information about the Amazon WorkSpaces client.
///
/// @nodoc
class ClientPropertiesResult {
  /// Information about the Amazon WorkSpaces client.
  final ClientProperties? clientProperties;

  /// The resource identifier, in the form of a directory ID.
  final String? resourceId;

  ClientPropertiesResult({
    this.clientProperties,
    this.resourceId,
  });

  factory ClientPropertiesResult.fromJson(Map<String, dynamic> json) {
    return ClientPropertiesResult(
      clientProperties: json['ClientProperties'] != null
          ? ClientProperties.fromJson(
              json['ClientProperties'] as Map<String, dynamic>)
          : null,
      resourceId: json['ResourceId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final clientProperties = this.clientProperties;
    final resourceId = this.resourceId;
    return {
      if (clientProperties != null) 'ClientProperties': clientProperties,
      if (resourceId != null) 'ResourceId': resourceId,
    };
  }
}

/// Describes the association between an application and a bundle resource.
///
/// @nodoc
class BundleResourceAssociation {
  /// The identifier of the associated resource.
  final String? associatedResourceId;

  /// The resource type of the associated resources.
  final BundleAssociatedResourceType? associatedResourceType;

  /// The identifier of the bundle.
  final String? bundleId;

  /// The time the association is created.
  final DateTime? created;

  /// The time the association status was last updated.
  final DateTime? lastUpdatedTime;

  /// The status of the bundle resource association.
  final AssociationState? state;

  /// The reason the association deployment failed.
  final AssociationStateReason? stateReason;

  BundleResourceAssociation({
    this.associatedResourceId,
    this.associatedResourceType,
    this.bundleId,
    this.created,
    this.lastUpdatedTime,
    this.state,
    this.stateReason,
  });

  factory BundleResourceAssociation.fromJson(Map<String, dynamic> json) {
    return BundleResourceAssociation(
      associatedResourceId: json['AssociatedResourceId'] as String?,
      associatedResourceType: (json['AssociatedResourceType'] as String?)
          ?.let(BundleAssociatedResourceType.fromString),
      bundleId: json['BundleId'] as String?,
      created: timeStampFromJson(json['Created']),
      lastUpdatedTime: timeStampFromJson(json['LastUpdatedTime']),
      state: (json['State'] as String?)?.let(AssociationState.fromString),
      stateReason: json['StateReason'] != null
          ? AssociationStateReason.fromJson(
              json['StateReason'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final associatedResourceId = this.associatedResourceId;
    final associatedResourceType = this.associatedResourceType;
    final bundleId = this.bundleId;
    final created = this.created;
    final lastUpdatedTime = this.lastUpdatedTime;
    final state = this.state;
    final stateReason = this.stateReason;
    return {
      if (associatedResourceId != null)
        'AssociatedResourceId': associatedResourceId,
      if (associatedResourceType != null)
        'AssociatedResourceType': associatedResourceType.value,
      if (bundleId != null) 'BundleId': bundleId,
      if (created != null) 'Created': unixTimestampToJson(created),
      if (lastUpdatedTime != null)
        'LastUpdatedTime': unixTimestampToJson(lastUpdatedTime),
      if (state != null) 'State': state.value,
      if (stateReason != null) 'StateReason': stateReason,
    };
  }
}

/// @nodoc
class BundleAssociatedResourceType {
  static const application = BundleAssociatedResourceType._('APPLICATION');

  final String value;

  const BundleAssociatedResourceType._(this.value);

  static const values = [application];

  static BundleAssociatedResourceType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => BundleAssociatedResourceType._(value));

  @override
  bool operator ==(other) =>
      other is BundleAssociatedResourceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the WorkSpace application.
///
/// @nodoc
class WorkSpaceApplication {
  /// The identifier of the application.
  final String? applicationId;

  /// The time the application is created.
  final DateTime? created;

  /// The description of the WorkSpace application.
  final String? description;

  /// The license availability for the applications.
  final WorkSpaceApplicationLicenseType? licenseType;

  /// The name of the WorkSpace application.
  final String? name;

  /// The owner of the WorkSpace application.
  final String? owner;

  /// The status of WorkSpace application.
  final WorkSpaceApplicationState? state;

  /// The supported compute types of the WorkSpace application.
  final List<Compute>? supportedComputeTypeNames;

  /// The supported operating systems of the WorkSpace application.
  final List<OperatingSystemName>? supportedOperatingSystemNames;

  WorkSpaceApplication({
    this.applicationId,
    this.created,
    this.description,
    this.licenseType,
    this.name,
    this.owner,
    this.state,
    this.supportedComputeTypeNames,
    this.supportedOperatingSystemNames,
  });

  factory WorkSpaceApplication.fromJson(Map<String, dynamic> json) {
    return WorkSpaceApplication(
      applicationId: json['ApplicationId'] as String?,
      created: timeStampFromJson(json['Created']),
      description: json['Description'] as String?,
      licenseType: (json['LicenseType'] as String?)
          ?.let(WorkSpaceApplicationLicenseType.fromString),
      name: json['Name'] as String?,
      owner: json['Owner'] as String?,
      state:
          (json['State'] as String?)?.let(WorkSpaceApplicationState.fromString),
      supportedComputeTypeNames: (json['SupportedComputeTypeNames'] as List?)
          ?.nonNulls
          .map((e) => Compute.fromString((e as String)))
          .toList(),
      supportedOperatingSystemNames:
          (json['SupportedOperatingSystemNames'] as List?)
              ?.nonNulls
              .map((e) => OperatingSystemName.fromString((e as String)))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final applicationId = this.applicationId;
    final created = this.created;
    final description = this.description;
    final licenseType = this.licenseType;
    final name = this.name;
    final owner = this.owner;
    final state = this.state;
    final supportedComputeTypeNames = this.supportedComputeTypeNames;
    final supportedOperatingSystemNames = this.supportedOperatingSystemNames;
    return {
      if (applicationId != null) 'ApplicationId': applicationId,
      if (created != null) 'Created': unixTimestampToJson(created),
      if (description != null) 'Description': description,
      if (licenseType != null) 'LicenseType': licenseType.value,
      if (name != null) 'Name': name,
      if (owner != null) 'Owner': owner,
      if (state != null) 'State': state.value,
      if (supportedComputeTypeNames != null)
        'SupportedComputeTypeNames':
            supportedComputeTypeNames.map((e) => e.value).toList(),
      if (supportedOperatingSystemNames != null)
        'SupportedOperatingSystemNames':
            supportedOperatingSystemNames.map((e) => e.value).toList(),
    };
  }
}

/// @nodoc
class WorkSpaceApplicationLicenseType {
  static const licensed = WorkSpaceApplicationLicenseType._('LICENSED');
  static const unlicensed = WorkSpaceApplicationLicenseType._('UNLICENSED');

  final String value;

  const WorkSpaceApplicationLicenseType._(this.value);

  static const values = [licensed, unlicensed];

  static WorkSpaceApplicationLicenseType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => WorkSpaceApplicationLicenseType._(value));

  @override
  bool operator ==(other) =>
      other is WorkSpaceApplicationLicenseType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class WorkSpaceApplicationState {
  static const pending = WorkSpaceApplicationState._('PENDING');
  static const error = WorkSpaceApplicationState._('ERROR');
  static const available = WorkSpaceApplicationState._('AVAILABLE');
  static const uninstallOnly = WorkSpaceApplicationState._('UNINSTALL_ONLY');

  final String value;

  const WorkSpaceApplicationState._(this.value);

  static const values = [pending, error, available, uninstallOnly];

  static WorkSpaceApplicationState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => WorkSpaceApplicationState._(value));

  @override
  bool operator ==(other) =>
      other is WorkSpaceApplicationState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the association between an application and an application
/// resource.
///
/// @nodoc
class ApplicationResourceAssociation {
  /// The identifier of the application.
  final String? applicationId;

  /// The identifier of the associated resource.
  final String? associatedResourceId;

  /// The resource type of the associated resource.
  final ApplicationAssociatedResourceType? associatedResourceType;

  /// The time the association was created.
  final DateTime? created;

  /// The time the association status was last updated.
  final DateTime? lastUpdatedTime;

  /// The status of the application resource association.
  final AssociationState? state;

  /// The reason the association deployment failed.
  final AssociationStateReason? stateReason;

  ApplicationResourceAssociation({
    this.applicationId,
    this.associatedResourceId,
    this.associatedResourceType,
    this.created,
    this.lastUpdatedTime,
    this.state,
    this.stateReason,
  });

  factory ApplicationResourceAssociation.fromJson(Map<String, dynamic> json) {
    return ApplicationResourceAssociation(
      applicationId: json['ApplicationId'] as String?,
      associatedResourceId: json['AssociatedResourceId'] as String?,
      associatedResourceType: (json['AssociatedResourceType'] as String?)
          ?.let(ApplicationAssociatedResourceType.fromString),
      created: timeStampFromJson(json['Created']),
      lastUpdatedTime: timeStampFromJson(json['LastUpdatedTime']),
      state: (json['State'] as String?)?.let(AssociationState.fromString),
      stateReason: json['StateReason'] != null
          ? AssociationStateReason.fromJson(
              json['StateReason'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final applicationId = this.applicationId;
    final associatedResourceId = this.associatedResourceId;
    final associatedResourceType = this.associatedResourceType;
    final created = this.created;
    final lastUpdatedTime = this.lastUpdatedTime;
    final state = this.state;
    final stateReason = this.stateReason;
    return {
      if (applicationId != null) 'ApplicationId': applicationId,
      if (associatedResourceId != null)
        'AssociatedResourceId': associatedResourceId,
      if (associatedResourceType != null)
        'AssociatedResourceType': associatedResourceType.value,
      if (created != null) 'Created': unixTimestampToJson(created),
      if (lastUpdatedTime != null)
        'LastUpdatedTime': unixTimestampToJson(lastUpdatedTime),
      if (state != null) 'State': state.value,
      if (stateReason != null) 'StateReason': stateReason,
    };
  }
}

/// @nodoc
class ApplicationAssociatedResourceType {
  static const workspace = ApplicationAssociatedResourceType._('WORKSPACE');
  static const bundle = ApplicationAssociatedResourceType._('BUNDLE');
  static const image = ApplicationAssociatedResourceType._('IMAGE');

  final String value;

  const ApplicationAssociatedResourceType._(this.value);

  static const values = [workspace, bundle, image];

  static ApplicationAssociatedResourceType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ApplicationAssociatedResourceType._(value));

  @override
  bool operator ==(other) =>
      other is ApplicationAssociatedResourceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes a modification to the configuration of Bring Your Own License
/// (BYOL) for the specified account.
///
/// @nodoc
class AccountModification {
  /// The IP address range, specified as an IPv4 CIDR block, for the management
  /// network interface used for the account.
  final String? dedicatedTenancyManagementCidrRange;

  /// The status of BYOL (whether BYOL is being enabled or disabled).
  final DedicatedTenancySupportResultEnum? dedicatedTenancySupport;

  /// The error code that is returned if the configuration of BYOL cannot be
  /// modified.
  final String? errorCode;

  /// The text of the error message that is returned if the configuration of BYOL
  /// cannot be modified.
  final String? errorMessage;

  /// The state of the modification to the configuration of BYOL.
  final DedicatedTenancyModificationStateEnum? modificationState;

  /// The timestamp when the modification of the BYOL configuration was started.
  final DateTime? startTime;

  AccountModification({
    this.dedicatedTenancyManagementCidrRange,
    this.dedicatedTenancySupport,
    this.errorCode,
    this.errorMessage,
    this.modificationState,
    this.startTime,
  });

  factory AccountModification.fromJson(Map<String, dynamic> json) {
    return AccountModification(
      dedicatedTenancyManagementCidrRange:
          json['DedicatedTenancyManagementCidrRange'] as String?,
      dedicatedTenancySupport: (json['DedicatedTenancySupport'] as String?)
          ?.let(DedicatedTenancySupportResultEnum.fromString),
      errorCode: json['ErrorCode'] as String?,
      errorMessage: json['ErrorMessage'] as String?,
      modificationState: (json['ModificationState'] as String?)
          ?.let(DedicatedTenancyModificationStateEnum.fromString),
      startTime: timeStampFromJson(json['StartTime']),
    );
  }

  Map<String, dynamic> toJson() {
    final dedicatedTenancyManagementCidrRange =
        this.dedicatedTenancyManagementCidrRange;
    final dedicatedTenancySupport = this.dedicatedTenancySupport;
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    final modificationState = this.modificationState;
    final startTime = this.startTime;
    return {
      if (dedicatedTenancyManagementCidrRange != null)
        'DedicatedTenancyManagementCidrRange':
            dedicatedTenancyManagementCidrRange,
      if (dedicatedTenancySupport != null)
        'DedicatedTenancySupport': dedicatedTenancySupport.value,
      if (errorCode != null) 'ErrorCode': errorCode,
      if (errorMessage != null) 'ErrorMessage': errorMessage,
      if (modificationState != null)
        'ModificationState': modificationState.value,
      if (startTime != null) 'StartTime': unixTimestampToJson(startTime),
    };
  }
}

/// @nodoc
class DedicatedTenancyModificationStateEnum {
  static const pending = DedicatedTenancyModificationStateEnum._('PENDING');
  static const completed = DedicatedTenancyModificationStateEnum._('COMPLETED');
  static const failed = DedicatedTenancyModificationStateEnum._('FAILED');

  final String value;

  const DedicatedTenancyModificationStateEnum._(this.value);

  static const values = [pending, completed, failed];

  static DedicatedTenancyModificationStateEnum fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DedicatedTenancyModificationStateEnum._(value));

  @override
  bool operator ==(other) =>
      other is DedicatedTenancyModificationStateEnum && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class DedicatedTenancySupportResultEnum {
  static const enabled = DedicatedTenancySupportResultEnum._('ENABLED');
  static const disabled = DedicatedTenancySupportResultEnum._('DISABLED');

  final String value;

  const DedicatedTenancySupportResultEnum._(this.value);

  static const values = [enabled, disabled];

  static DedicatedTenancySupportResultEnum fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DedicatedTenancySupportResultEnum._(value));

  @override
  bool operator ==(other) =>
      other is DedicatedTenancySupportResultEnum && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class DedicatedTenancyAccountType {
  static const sourceAccount = DedicatedTenancyAccountType._('SOURCE_ACCOUNT');
  static const targetAccount = DedicatedTenancyAccountType._('TARGET_ACCOUNT');

  final String value;

  const DedicatedTenancyAccountType._(this.value);

  static const values = [sourceAccount, targetAccount];

  static DedicatedTenancyAccountType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DedicatedTenancyAccountType._(value));

  @override
  bool operator ==(other) =>
      other is DedicatedTenancyAccountType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the WorkSpace application deployment.
///
/// @nodoc
class WorkSpaceApplicationDeployment {
  /// The associations between the applications and the associated resources.
  final List<WorkspaceResourceAssociation>? associations;

  WorkSpaceApplicationDeployment({
    this.associations,
  });

  factory WorkSpaceApplicationDeployment.fromJson(Map<String, dynamic> json) {
    return WorkSpaceApplicationDeployment(
      associations: (json['Associations'] as List?)
          ?.nonNulls
          .map((e) =>
              WorkspaceResourceAssociation.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final associations = this.associations;
    return {
      if (associations != null) 'Associations': associations,
    };
  }
}

/// @nodoc
class ClientDeviceType {
  static const deviceTypeWindows = ClientDeviceType._('DeviceTypeWindows');
  static const deviceTypeOsx = ClientDeviceType._('DeviceTypeOsx');
  static const deviceTypeAndroid = ClientDeviceType._('DeviceTypeAndroid');
  static const deviceTypeIos = ClientDeviceType._('DeviceTypeIos');
  static const deviceTypeLinux = ClientDeviceType._('DeviceTypeLinux');
  static const deviceTypeWeb = ClientDeviceType._('DeviceTypeWeb');

  final String value;

  const ClientDeviceType._(this.value);

  static const values = [
    deviceTypeWindows,
    deviceTypeOsx,
    deviceTypeAndroid,
    deviceTypeIos,
    deviceTypeLinux,
    deviceTypeWeb
  ];

  static ClientDeviceType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ClientDeviceType._(value));

  @override
  bool operator ==(other) => other is ClientDeviceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes a WorkSpace that cannot be created.
///
/// @nodoc
class FailedCreateWorkspaceRequest {
  /// The error code that is returned if the WorkSpace cannot be created.
  final String? errorCode;

  /// The text of the error message that is returned if the WorkSpace cannot be
  /// created.
  final String? errorMessage;

  /// Information about the WorkSpace.
  final WorkspaceRequest? workspaceRequest;

  FailedCreateWorkspaceRequest({
    this.errorCode,
    this.errorMessage,
    this.workspaceRequest,
  });

  factory FailedCreateWorkspaceRequest.fromJson(Map<String, dynamic> json) {
    return FailedCreateWorkspaceRequest(
      errorCode: json['ErrorCode'] as String?,
      errorMessage: json['ErrorMessage'] as String?,
      workspaceRequest: json['WorkspaceRequest'] != null
          ? WorkspaceRequest.fromJson(
              json['WorkspaceRequest'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    final workspaceRequest = this.workspaceRequest;
    return {
      if (errorCode != null) 'ErrorCode': errorCode,
      if (errorMessage != null) 'ErrorMessage': errorMessage,
      if (workspaceRequest != null) 'WorkspaceRequest': workspaceRequest,
    };
  }
}

/// Describes the information used to create a WorkSpace.
///
/// @nodoc
class WorkspaceRequest {
  /// The identifier of the bundle for the WorkSpace. You can use
  /// <a>DescribeWorkspaceBundles</a> to list the available bundles.
  final String bundleId;

  /// The identifier of the Directory Service directory for the WorkSpace. You can
  /// use <a>DescribeWorkspaceDirectories</a> to list the available directories.
  final String directoryId;

  /// The user name of the user for the WorkSpace. This user name must exist in
  /// the Directory Service directory for the WorkSpace.
  ///
  /// The username is not case-sensitive, but we recommend matching the case in
  /// the Directory Service directory to avoid potential incompatibilities.
  ///
  /// The reserved keyword, <code>\[UNDEFINED\]</code>, is used when creating
  /// user-decoupled WorkSpaces.
  final String userName;

  /// The IPv6 address for the WorkSpace.
  final String? ipv6Address;

  /// Indicates whether the data stored on the root volume is encrypted.
  final bool? rootVolumeEncryptionEnabled;

  /// The tags for the WorkSpace.
  final List<Tag>? tags;

  /// Indicates whether the data stored on the user volume is encrypted.
  final bool? userVolumeEncryptionEnabled;

  /// The ARN of the symmetric KMS key used to encrypt data stored on your
  /// WorkSpace. Amazon WorkSpaces does not support asymmetric KMS keys.
  final String? volumeEncryptionKey;

  /// The name of the user-decoupled WorkSpace.
  /// <note>
  /// <code>WorkspaceName</code> is required if <code>UserName</code> is
  /// <code>\[UNDEFINED\]</code> for user-decoupled WorkSpaces.
  /// <code>WorkspaceName</code> is not applicable if <code>UserName</code> is
  /// specified for user-assigned WorkSpaces.
  /// </note>
  final String? workspaceName;

  /// The WorkSpace properties.
  final WorkspaceProperties? workspaceProperties;

  WorkspaceRequest({
    required this.bundleId,
    required this.directoryId,
    required this.userName,
    this.ipv6Address,
    this.rootVolumeEncryptionEnabled,
    this.tags,
    this.userVolumeEncryptionEnabled,
    this.volumeEncryptionKey,
    this.workspaceName,
    this.workspaceProperties,
  });

  factory WorkspaceRequest.fromJson(Map<String, dynamic> json) {
    return WorkspaceRequest(
      bundleId: (json['BundleId'] as String?) ?? '',
      directoryId: (json['DirectoryId'] as String?) ?? '',
      userName: (json['UserName'] as String?) ?? '',
      ipv6Address: json['Ipv6Address'] as String?,
      rootVolumeEncryptionEnabled: json['RootVolumeEncryptionEnabled'] as bool?,
      tags: (json['Tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
      userVolumeEncryptionEnabled: json['UserVolumeEncryptionEnabled'] as bool?,
      volumeEncryptionKey: json['VolumeEncryptionKey'] as String?,
      workspaceName: json['WorkspaceName'] as String?,
      workspaceProperties: json['WorkspaceProperties'] != null
          ? WorkspaceProperties.fromJson(
              json['WorkspaceProperties'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final bundleId = this.bundleId;
    final directoryId = this.directoryId;
    final userName = this.userName;
    final ipv6Address = this.ipv6Address;
    final rootVolumeEncryptionEnabled = this.rootVolumeEncryptionEnabled;
    final tags = this.tags;
    final userVolumeEncryptionEnabled = this.userVolumeEncryptionEnabled;
    final volumeEncryptionKey = this.volumeEncryptionKey;
    final workspaceName = this.workspaceName;
    final workspaceProperties = this.workspaceProperties;
    return {
      'BundleId': bundleId,
      'DirectoryId': directoryId,
      'UserName': userName,
      if (ipv6Address != null) 'Ipv6Address': ipv6Address,
      if (rootVolumeEncryptionEnabled != null)
        'RootVolumeEncryptionEnabled': rootVolumeEncryptionEnabled,
      if (tags != null) 'Tags': tags,
      if (userVolumeEncryptionEnabled != null)
        'UserVolumeEncryptionEnabled': userVolumeEncryptionEnabled,
      if (volumeEncryptionKey != null)
        'VolumeEncryptionKey': volumeEncryptionKey,
      if (workspaceName != null) 'WorkspaceName': workspaceName,
      if (workspaceProperties != null)
        'WorkspaceProperties': workspaceProperties,
    };
  }
}

/// Information about the standby WorkSpace.
///
/// @nodoc
class PendingCreateStandbyWorkspacesRequest {
  /// The identifier of the directory for the standby WorkSpace.
  final String? directoryId;

  /// The operational state of the standby WorkSpace.
  final WorkspaceState? state;

  /// Describes the standby WorkSpace that was created.
  ///
  /// Because this operation is asynchronous, the identifier returned is not
  /// immediately available for use with other operations. For example, if you
  /// call <a
  /// href="https://docs.aws.amazon.com/workspaces/latest/api/API_DescribeWorkspaces.html">
  /// DescribeWorkspaces</a> before the WorkSpace is created, the information
  /// returned can be incomplete.
  final String? userName;

  /// The identifier of the standby WorkSpace.
  final String? workspaceId;

  PendingCreateStandbyWorkspacesRequest({
    this.directoryId,
    this.state,
    this.userName,
    this.workspaceId,
  });

  factory PendingCreateStandbyWorkspacesRequest.fromJson(
      Map<String, dynamic> json) {
    return PendingCreateStandbyWorkspacesRequest(
      directoryId: json['DirectoryId'] as String?,
      state: (json['State'] as String?)?.let(WorkspaceState.fromString),
      userName: json['UserName'] as String?,
      workspaceId: json['WorkspaceId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final directoryId = this.directoryId;
    final state = this.state;
    final userName = this.userName;
    final workspaceId = this.workspaceId;
    return {
      if (directoryId != null) 'DirectoryId': directoryId,
      if (state != null) 'State': state.value,
      if (userName != null) 'UserName': userName,
      if (workspaceId != null) 'WorkspaceId': workspaceId,
    };
  }
}

/// Describes the standby WorkSpace that could not be created.
///
/// @nodoc
class FailedCreateStandbyWorkspacesRequest {
  /// The error code that is returned if the standby WorkSpace could not be
  /// created.
  final String? errorCode;

  /// The text of the error message that is returned if the standby WorkSpace
  /// could not be created.
  final String? errorMessage;

  /// Information about the standby WorkSpace that could not be created.
  final StandbyWorkspace? standbyWorkspaceRequest;

  FailedCreateStandbyWorkspacesRequest({
    this.errorCode,
    this.errorMessage,
    this.standbyWorkspaceRequest,
  });

  factory FailedCreateStandbyWorkspacesRequest.fromJson(
      Map<String, dynamic> json) {
    return FailedCreateStandbyWorkspacesRequest(
      errorCode: json['ErrorCode'] as String?,
      errorMessage: json['ErrorMessage'] as String?,
      standbyWorkspaceRequest: json['StandbyWorkspaceRequest'] != null
          ? StandbyWorkspace.fromJson(
              json['StandbyWorkspaceRequest'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    final standbyWorkspaceRequest = this.standbyWorkspaceRequest;
    return {
      if (errorCode != null) 'ErrorCode': errorCode,
      if (errorMessage != null) 'ErrorMessage': errorMessage,
      if (standbyWorkspaceRequest != null)
        'StandbyWorkspaceRequest': standbyWorkspaceRequest,
    };
  }
}

/// Describes a standby WorkSpace.
///
/// @nodoc
class StandbyWorkspace {
  /// The identifier of the directory for the standby WorkSpace.
  final String directoryId;

  /// The identifier of the standby WorkSpace.
  final String primaryWorkspaceId;

  /// Indicates whether data replication is enabled, and if enabled, the type of
  /// data replication.
  final DataReplication? dataReplication;

  /// The tags associated with the standby WorkSpace.
  final List<Tag>? tags;

  /// The volume encryption key of the standby WorkSpace.
  final String? volumeEncryptionKey;

  StandbyWorkspace({
    required this.directoryId,
    required this.primaryWorkspaceId,
    this.dataReplication,
    this.tags,
    this.volumeEncryptionKey,
  });

  factory StandbyWorkspace.fromJson(Map<String, dynamic> json) {
    return StandbyWorkspace(
      directoryId: (json['DirectoryId'] as String?) ?? '',
      primaryWorkspaceId: (json['PrimaryWorkspaceId'] as String?) ?? '',
      dataReplication:
          (json['DataReplication'] as String?)?.let(DataReplication.fromString),
      tags: (json['Tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
      volumeEncryptionKey: json['VolumeEncryptionKey'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final directoryId = this.directoryId;
    final primaryWorkspaceId = this.primaryWorkspaceId;
    final dataReplication = this.dataReplication;
    final tags = this.tags;
    final volumeEncryptionKey = this.volumeEncryptionKey;
    return {
      'DirectoryId': directoryId,
      'PrimaryWorkspaceId': primaryWorkspaceId,
      if (dataReplication != null) 'DataReplication': dataReplication.value,
      if (tags != null) 'Tags': tags,
      if (volumeEncryptionKey != null)
        'VolumeEncryptionKey': volumeEncryptionKey,
    };
  }
}

/// @nodoc
class AccessDeniedException extends _s.GenericAwsException {
  AccessDeniedException({String? type, String? message})
      : super(type: type, code: 'AccessDeniedException', message: message);
}

/// @nodoc
class ApplicationNotSupportedException extends _s.GenericAwsException {
  ApplicationNotSupportedException({String? type, String? message})
      : super(
            type: type,
            code: 'ApplicationNotSupportedException',
            message: message);
}

/// @nodoc
class ComputeNotCompatibleException extends _s.GenericAwsException {
  ComputeNotCompatibleException({String? type, String? message})
      : super(
            type: type,
            code: 'ComputeNotCompatibleException',
            message: message);
}

/// @nodoc
class ConflictException extends _s.GenericAwsException {
  ConflictException({String? type, String? message})
      : super(type: type, code: 'ConflictException', message: message);
}

/// @nodoc
class IncompatibleApplicationsException extends _s.GenericAwsException {
  IncompatibleApplicationsException({String? type, String? message})
      : super(
            type: type,
            code: 'IncompatibleApplicationsException',
            message: message);
}

/// @nodoc
class InternalServerException extends _s.GenericAwsException {
  InternalServerException({String? type, String? message})
      : super(type: type, code: 'InternalServerException', message: message);
}

/// @nodoc
class InvalidParameterCombinationException extends _s.GenericAwsException {
  InvalidParameterCombinationException({String? type, String? message})
      : super(
            type: type,
            code: 'InvalidParameterCombinationException',
            message: message);
}

/// @nodoc
class InvalidParameterValuesException extends _s.GenericAwsException {
  InvalidParameterValuesException({String? type, String? message})
      : super(
            type: type,
            code: 'InvalidParameterValuesException',
            message: message);
}

/// @nodoc
class InvalidResourceStateException extends _s.GenericAwsException {
  InvalidResourceStateException({String? type, String? message})
      : super(
            type: type,
            code: 'InvalidResourceStateException',
            message: message);
}

/// @nodoc
class OperatingSystemNotCompatibleException extends _s.GenericAwsException {
  OperatingSystemNotCompatibleException({String? type, String? message})
      : super(
            type: type,
            code: 'OperatingSystemNotCompatibleException',
            message: message);
}

/// @nodoc
class OperationInProgressException extends _s.GenericAwsException {
  OperationInProgressException({String? type, String? message})
      : super(
            type: type, code: 'OperationInProgressException', message: message);
}

/// @nodoc
class OperationNotSupportedException extends _s.GenericAwsException {
  OperationNotSupportedException({String? type, String? message})
      : super(
            type: type,
            code: 'OperationNotSupportedException',
            message: message);
}

/// @nodoc
class ResourceAlreadyExistsException extends _s.GenericAwsException {
  ResourceAlreadyExistsException({String? type, String? message})
      : super(
            type: type,
            code: 'ResourceAlreadyExistsException',
            message: message);
}

/// @nodoc
class ResourceAssociatedException extends _s.GenericAwsException {
  ResourceAssociatedException({String? type, String? message})
      : super(
            type: type, code: 'ResourceAssociatedException', message: message);
}

/// @nodoc
class ResourceCreationFailedException extends _s.GenericAwsException {
  ResourceCreationFailedException({String? type, String? message})
      : super(
            type: type,
            code: 'ResourceCreationFailedException',
            message: message);
}

/// @nodoc
class ResourceInUseException extends _s.GenericAwsException {
  ResourceInUseException({String? type, String? message})
      : super(type: type, code: 'ResourceInUseException', message: message);
}

/// @nodoc
class ResourceLimitExceededException extends _s.GenericAwsException {
  ResourceLimitExceededException({String? type, String? message})
      : super(
            type: type,
            code: 'ResourceLimitExceededException',
            message: message);
}

/// @nodoc
class ResourceNotFoundException extends _s.GenericAwsException {
  ResourceNotFoundException({String? type, String? message})
      : super(type: type, code: 'ResourceNotFoundException', message: message);
}

/// @nodoc
class ResourceUnavailableException extends _s.GenericAwsException {
  ResourceUnavailableException({String? type, String? message})
      : super(
            type: type, code: 'ResourceUnavailableException', message: message);
}

/// @nodoc
class UnsupportedNetworkConfigurationException extends _s.GenericAwsException {
  UnsupportedNetworkConfigurationException({String? type, String? message})
      : super(
            type: type,
            code: 'UnsupportedNetworkConfigurationException',
            message: message);
}

/// @nodoc
class UnsupportedWorkspaceConfigurationException
    extends _s.GenericAwsException {
  UnsupportedWorkspaceConfigurationException({String? type, String? message})
      : super(
            type: type,
            code: 'UnsupportedWorkspaceConfigurationException',
            message: message);
}

/// @nodoc
class ValidationException extends _s.GenericAwsException {
  ValidationException({String? type, String? message})
      : super(type: type, code: 'ValidationException', message: message);
}

/// @nodoc
class WorkspacesDefaultRoleNotFoundException extends _s.GenericAwsException {
  WorkspacesDefaultRoleNotFoundException({String? type, String? message})
      : super(
            type: type,
            code: 'WorkspacesDefaultRoleNotFoundException',
            message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'AccessDeniedException': (type, message) =>
      AccessDeniedException(type: type, message: message),
  'ApplicationNotSupportedException': (type, message) =>
      ApplicationNotSupportedException(type: type, message: message),
  'ComputeNotCompatibleException': (type, message) =>
      ComputeNotCompatibleException(type: type, message: message),
  'ConflictException': (type, message) =>
      ConflictException(type: type, message: message),
  'IncompatibleApplicationsException': (type, message) =>
      IncompatibleApplicationsException(type: type, message: message),
  'InternalServerException': (type, message) =>
      InternalServerException(type: type, message: message),
  'InvalidParameterCombinationException': (type, message) =>
      InvalidParameterCombinationException(type: type, message: message),
  'InvalidParameterValuesException': (type, message) =>
      InvalidParameterValuesException(type: type, message: message),
  'InvalidResourceStateException': (type, message) =>
      InvalidResourceStateException(type: type, message: message),
  'OperatingSystemNotCompatibleException': (type, message) =>
      OperatingSystemNotCompatibleException(type: type, message: message),
  'OperationInProgressException': (type, message) =>
      OperationInProgressException(type: type, message: message),
  'OperationNotSupportedException': (type, message) =>
      OperationNotSupportedException(type: type, message: message),
  'ResourceAlreadyExistsException': (type, message) =>
      ResourceAlreadyExistsException(type: type, message: message),
  'ResourceAssociatedException': (type, message) =>
      ResourceAssociatedException(type: type, message: message),
  'ResourceCreationFailedException': (type, message) =>
      ResourceCreationFailedException(type: type, message: message),
  'ResourceInUseException': (type, message) =>
      ResourceInUseException(type: type, message: message),
  'ResourceLimitExceededException': (type, message) =>
      ResourceLimitExceededException(type: type, message: message),
  'ResourceNotFoundException': (type, message) =>
      ResourceNotFoundException(type: type, message: message),
  'ResourceUnavailableException': (type, message) =>
      ResourceUnavailableException(type: type, message: message),
  'UnsupportedNetworkConfigurationException': (type, message) =>
      UnsupportedNetworkConfigurationException(type: type, message: message),
  'UnsupportedWorkspaceConfigurationException': (type, message) =>
      UnsupportedWorkspaceConfigurationException(type: type, message: message),
  'ValidationException': (type, message) =>
      ValidationException(type: type, message: message),
  'WorkspacesDefaultRoleNotFoundException': (type, message) =>
      WorkspacesDefaultRoleNotFoundException(type: type, message: message),
};
