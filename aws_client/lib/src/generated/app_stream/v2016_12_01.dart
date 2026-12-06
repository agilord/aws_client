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

import 'v2016_12_01.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// This is the <i>Amazon WorkSpaces Applications API Reference</i>. This
/// documentation provides descriptions and syntax for each of the actions and
/// data types in WorkSpaces Applications. WorkSpaces Applications is a fully
/// managed, secure application streaming service that lets you stream desktop
/// applications to users without rewriting applications. WorkSpaces
/// Applications manages the AWS resources that are required to host and run
/// your applications, scales automatically, and provides access to your users
/// on demand.
/// <note>
/// You can call the WorkSpaces Applications API operations by using an
/// interface VPC endpoint (interface endpoint). For more information, see <a
/// href="https://docs.aws.amazon.com/appstream2/latest/developerguide/access-api-cli-through-interface-vpc-endpoint.html">Access
/// WorkSpaces Applications API Operations and CLI Commands Through an Interface
/// VPC Endpoint</a> in the <i>Amazon WorkSpaces Applications Administration
/// Guide</i>.
/// </note>
/// To learn more about WorkSpaces Applications, see the following resources:
class AppStream {
  final _s.JsonProtocol _protocol;
  factory AppStream({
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
      endpointPrefix: 'appstream2',
      signingName: 'appstream',
    );
    return AppStream._(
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
  AppStream._({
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

  /// Associates the specified app block builder with the specified app block.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [appBlockArn] :
  /// The ARN of the app block.
  ///
  /// Parameter [appBlockBuilderName] :
  /// The name of the app block builder.
  Future<AssociateAppBlockBuilderAppBlockResult>
      associateAppBlockBuilderAppBlock({
    required String appBlockArn,
    required String appBlockBuilderName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.AssociateAppBlockBuilderAppBlock'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AppBlockArn': appBlockArn,
        'AppBlockBuilderName': appBlockBuilderName,
      },
    );

    return AssociateAppBlockBuilderAppBlockResult.fromJson(jsonResponse.body);
  }

  /// Associates the specified application with the specified fleet. This is
  /// only supported for Elastic fleets.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationArn] :
  /// The ARN of the application.
  ///
  /// Parameter [fleetName] :
  /// The name of the fleet.
  Future<AssociateApplicationFleetResult> associateApplicationFleet({
    required String applicationArn,
    required String fleetName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.AssociateApplicationFleet'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ApplicationArn': applicationArn,
        'FleetName': fleetName,
      },
    );

    return AssociateApplicationFleetResult.fromJson(jsonResponse.body);
  }

  /// Associates an application to entitle.
  ///
  /// May throw [EntitlementNotFoundException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationIdentifier] :
  /// The identifier of the application.
  ///
  /// Parameter [entitlementName] :
  /// The name of the entitlement.
  ///
  /// Parameter [stackName] :
  /// The name of the stack.
  Future<void> associateApplicationToEntitlement({
    required String applicationIdentifier,
    required String entitlementName,
    required String stackName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target':
          'PhotonAdminProxyService.AssociateApplicationToEntitlement'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ApplicationIdentifier': applicationIdentifier,
        'EntitlementName': entitlementName,
        'StackName': stackName,
      },
    );
  }

  /// Associates the specified fleet with the specified stack.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [IncompatibleImageException].
  /// May throw [InvalidAccountStatusException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [fleetName] :
  /// The name of the fleet.
  ///
  /// Parameter [stackName] :
  /// The name of the stack.
  Future<void> associateFleet({
    required String fleetName,
    required String stackName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.AssociateFleet'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'FleetName': fleetName,
        'StackName': stackName,
      },
    );
  }

  /// Associates license included application(s) with an existing image builder
  /// instance.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [IncompatibleImageException].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [imageBuilderName] :
  /// The name of the target image builder instance.
  ///
  /// Parameter [softwareNames] :
  /// The list of license included applications to associate with the image
  /// builder.
  ///
  /// Possible values include the following:
  ///
  /// <ul>
  /// <li>
  /// Microsoft_Office_2021_LTSC_Professional_Plus_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2021_LTSC_Professional_Plus_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2024_LTSC_Professional_Plus_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2024_LTSC_Professional_Plus_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2021_LTSC_Professional_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2021_LTSC_Professional_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2024_LTSC_Professional_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2024_LTSC_Professional_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2021_Professional_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2021_Professional_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2024_Professional_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2024_Professional_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2021_LTSC_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2021_LTSC_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2024_LTSC_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2024_LTSC_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2021_LTSC_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2021_LTSC_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2024_LTSC_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2024_LTSC_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2021_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2021_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2024_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2024_Standard_64Bit
  /// </li>
  /// </ul>
  Future<void> associateSoftwareToImageBuilder({
    required String imageBuilderName,
    required List<String> softwareNames,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.AssociateSoftwareToImageBuilder'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ImageBuilderName': imageBuilderName,
        'SoftwareNames': softwareNames,
      },
    );
  }

  /// Associates the specified users with the specified stacks. Users in a user
  /// pool cannot be assigned to stacks with fleets that are joined to an Active
  /// Directory domain.
  ///
  /// May throw [InvalidParameterCombinationException].
  /// May throw [OperationNotPermittedException].
  ///
  /// Parameter [userStackAssociations] :
  /// The list of UserStackAssociation objects.
  Future<BatchAssociateUserStackResult> batchAssociateUserStack({
    required List<UserStackAssociation> userStackAssociations,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.BatchAssociateUserStack'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'UserStackAssociations': userStackAssociations,
      },
    );

    return BatchAssociateUserStackResult.fromJson(jsonResponse.body);
  }

  /// Disassociates the specified users from the specified stacks.
  ///
  /// May throw [InvalidParameterCombinationException].
  /// May throw [OperationNotPermittedException].
  ///
  /// Parameter [userStackAssociations] :
  /// The list of UserStackAssociation objects.
  Future<BatchDisassociateUserStackResult> batchDisassociateUserStack({
    required List<UserStackAssociation> userStackAssociations,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.BatchDisassociateUserStack'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'UserStackAssociations': userStackAssociations,
      },
    );

    return BatchDisassociateUserStackResult.fromJson(jsonResponse.body);
  }

  /// Copies the image within the same region or to a new region within the same
  /// AWS account. Note that any tags you added to the image will not be copied.
  ///
  /// May throw [IncompatibleImageException].
  /// May throw [InvalidAccountStatusException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotAvailableException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [destinationImageName] :
  /// The name that the image will have when it is copied to the destination.
  ///
  /// Parameter [destinationRegion] :
  /// The destination region to which the image will be copied. This parameter
  /// is required, even if you are copying an image within the same region.
  ///
  /// Parameter [sourceImageName] :
  /// The name of the image to copy.
  ///
  /// Parameter [destinationImageDescription] :
  /// The description that the image will have when it is copied to the
  /// destination.
  Future<CopyImageResponse> copyImage({
    required String destinationImageName,
    required String destinationRegion,
    required String sourceImageName,
    String? destinationImageDescription,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.CopyImage'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'DestinationImageName': destinationImageName,
        'DestinationRegion': destinationRegion,
        'SourceImageName': sourceImageName,
        if (destinationImageDescription != null)
          'DestinationImageDescription': destinationImageDescription,
      },
    );

    return CopyImageResponse.fromJson(jsonResponse.body);
  }

  /// Creates an app block.
  ///
  /// App blocks are a WorkSpaces Applications resource that stores the details
  /// about the virtual hard disk in an S3 bucket. It also stores the setup
  /// script with details about how to mount the virtual hard disk. The virtual
  /// hard disk includes the application binaries and other files necessary to
  /// launch your applications. Multiple applications can be assigned to a
  /// single app block.
  ///
  /// This is only supported for Elastic fleets.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceAlreadyExistsException].
  ///
  /// Parameter [name] :
  /// The name of the app block.
  ///
  /// Parameter [sourceS3Location] :
  /// The source S3 location of the app block.
  ///
  /// Parameter [description] :
  /// The description of the app block.
  ///
  /// Parameter [displayName] :
  /// The display name of the app block. This is not displayed to the user.
  ///
  /// Parameter [packagingType] :
  /// The packaging type of the app block.
  ///
  /// Parameter [postSetupScriptDetails] :
  /// The post setup script details of the app block. This can only be provided
  /// for the <code>APPSTREAM2</code> PackagingType.
  ///
  /// Parameter [setupScriptDetails] :
  /// The setup script details of the app block. This must be provided for the
  /// <code>CUSTOM</code> PackagingType.
  ///
  /// Parameter [tags] :
  /// The tags assigned to the app block.
  Future<CreateAppBlockResult> createAppBlock({
    required String name,
    required S3Location sourceS3Location,
    String? description,
    String? displayName,
    PackagingType? packagingType,
    ScriptDetails? postSetupScriptDetails,
    ScriptDetails? setupScriptDetails,
    Map<String, String>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.CreateAppBlock'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
        'SourceS3Location': sourceS3Location,
        if (description != null) 'Description': description,
        if (displayName != null) 'DisplayName': displayName,
        if (packagingType != null) 'PackagingType': packagingType.value,
        if (postSetupScriptDetails != null)
          'PostSetupScriptDetails': postSetupScriptDetails,
        if (setupScriptDetails != null)
          'SetupScriptDetails': setupScriptDetails,
        if (tags != null) 'Tags': tags,
      },
    );

    return CreateAppBlockResult.fromJson(jsonResponse.body);
  }

  /// Creates an app block builder.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [InvalidAccountStatusException].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [InvalidRoleException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [RequestLimitExceededException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotAvailableException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [instanceType] :
  /// The instance type to use when launching the app block builder. The
  /// following instance types are available:
  ///
  /// <ul>
  /// <li>
  /// stream.standard.small
  /// </li>
  /// <li>
  /// stream.standard.medium
  /// </li>
  /// <li>
  /// stream.standard.large
  /// </li>
  /// <li>
  /// stream.standard.xlarge
  /// </li>
  /// <li>
  /// stream.standard.2xlarge
  /// </li>
  /// </ul>
  ///
  /// Parameter [name] :
  /// The unique name for the app block builder.
  ///
  /// Parameter [platform] :
  /// The platform of the app block builder.
  ///
  /// <code>WINDOWS_SERVER_2019</code> is the only valid value.
  ///
  /// Parameter [vpcConfig] :
  /// The VPC configuration for the app block builder.
  ///
  /// App block builders require that you specify at least two subnets in
  /// different availability zones.
  ///
  /// Parameter [accessEndpoints] :
  /// The list of interface VPC endpoint (interface endpoint) objects.
  /// Administrators can connect to the app block builder only through the
  /// specified endpoints.
  ///
  /// Parameter [description] :
  /// The description of the app block builder.
  ///
  /// Parameter [disableIMDSV1] :
  /// Set to true to disable Instance Metadata Service Version 1 (IMDSv1) and
  /// enforce IMDSv2. Set to false to enable both IMDSv1 and IMDSv2.
  ///
  /// Parameter [displayName] :
  /// The display name of the app block builder.
  ///
  /// Parameter [enableDefaultInternetAccess] :
  /// Enables or disables default internet access for the app block builder.
  ///
  /// Parameter [iamRoleArn] :
  /// The Amazon Resource Name (ARN) of the IAM role to apply to the app block
  /// builder. To assume a role, the app block builder calls the AWS Security
  /// Token Service (STS) <code>AssumeRole</code> API operation and passes the
  /// ARN of the role to use. The operation creates a new session with temporary
  /// credentials. WorkSpaces Applications retrieves the temporary credentials
  /// and creates the <b>appstream_machine_role</b> credential profile on the
  /// instance.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/appstream2/latest/developerguide/using-iam-roles-to-grant-permissions-to-applications-scripts-streaming-instances.html">Using
  /// an IAM Role to Grant Permissions to Applications and Scripts Running on
  /// WorkSpaces Applications Streaming Instances</a> in the <i>Amazon
  /// WorkSpaces Applications Administration Guide</i>.
  ///
  /// Parameter [tags] :
  /// The tags to associate with the app block builder. A tag is a key-value
  /// pair, and the value is optional. For example, Environment=Test. If you do
  /// not specify a value, Environment=.
  ///
  /// If you do not specify a value, the value is set to an empty string.
  ///
  /// Generally allowed characters are: letters, numbers, and spaces
  /// representable in UTF-8, and the following special characters:
  ///
  /// _ . : / = + \ - @
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/appstream2/latest/developerguide/tagging-basic.html">Tagging
  /// Your Resources</a> in the <i>Amazon WorkSpaces Applications Administration
  /// Guide</i>.
  Future<CreateAppBlockBuilderResult> createAppBlockBuilder({
    required String instanceType,
    required String name,
    required AppBlockBuilderPlatformType platform,
    required VpcConfig vpcConfig,
    List<AccessEndpoint>? accessEndpoints,
    String? description,
    bool? disableIMDSV1,
    String? displayName,
    bool? enableDefaultInternetAccess,
    String? iamRoleArn,
    Map<String, String>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.CreateAppBlockBuilder'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'InstanceType': instanceType,
        'Name': name,
        'Platform': platform.value,
        'VpcConfig': vpcConfig,
        if (accessEndpoints != null) 'AccessEndpoints': accessEndpoints,
        if (description != null) 'Description': description,
        if (disableIMDSV1 != null) 'DisableIMDSV1': disableIMDSV1,
        if (displayName != null) 'DisplayName': displayName,
        if (enableDefaultInternetAccess != null)
          'EnableDefaultInternetAccess': enableDefaultInternetAccess,
        if (iamRoleArn != null) 'IamRoleArn': iamRoleArn,
        if (tags != null) 'Tags': tags,
      },
    );

    return CreateAppBlockBuilderResult.fromJson(jsonResponse.body);
  }

  /// Creates a URL to start a create app block builder streaming session.
  ///
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [appBlockBuilderName] :
  /// The name of the app block builder.
  ///
  /// Parameter [validity] :
  /// The time that the streaming URL will be valid, in seconds. Specify a value
  /// between 1 and 604800 seconds. The default is 3600 seconds.
  Future<CreateAppBlockBuilderStreamingURLResult>
      createAppBlockBuilderStreamingURL({
    required String appBlockBuilderName,
    int? validity,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target':
          'PhotonAdminProxyService.CreateAppBlockBuilderStreamingURL'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AppBlockBuilderName': appBlockBuilderName,
        if (validity != null) 'Validity': validity,
      },
    );

    return CreateAppBlockBuilderStreamingURLResult.fromJson(jsonResponse.body);
  }

  /// Creates an application.
  ///
  /// Applications are a WorkSpaces Applications resource that stores the
  /// details about how to launch applications on Elastic fleet streaming
  /// instances. An application consists of the launch details, icon, and
  /// display name. Applications are associated with an app block that contains
  /// the application binaries and other files. The applications assigned to an
  /// Elastic fleet are the applications users can launch.
  ///
  /// This is only supported for Elastic fleets.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [appBlockArn] :
  /// The app block ARN to which the application should be associated
  ///
  /// Parameter [iconS3Location] :
  /// The location in S3 of the application icon.
  ///
  /// Parameter [instanceFamilies] :
  /// The instance families the application supports. Valid values are
  /// GENERAL_PURPOSE and GRAPHICS_G4.
  ///
  /// Parameter [launchPath] :
  /// The launch path of the application.
  ///
  /// Parameter [name] :
  /// The name of the application. This name is visible to users when display
  /// name is not specified.
  ///
  /// Parameter [platforms] :
  /// The platforms the application supports. WINDOWS_SERVER_2019, AMAZON_LINUX2
  /// and UBUNTU_PRO_2404 are supported for Elastic fleets.
  ///
  /// Parameter [description] :
  /// The description of the application.
  ///
  /// Parameter [displayName] :
  /// The display name of the application. This name is visible to users in the
  /// application catalog.
  ///
  /// Parameter [launchParameters] :
  /// The launch parameters of the application.
  ///
  /// Parameter [tags] :
  /// The tags assigned to the application.
  ///
  /// Parameter [workingDirectory] :
  /// The working directory of the application.
  Future<CreateApplicationResult> createApplication({
    required String appBlockArn,
    required S3Location iconS3Location,
    required List<String> instanceFamilies,
    required String launchPath,
    required String name,
    required List<PlatformType> platforms,
    String? description,
    String? displayName,
    String? launchParameters,
    Map<String, String>? tags,
    String? workingDirectory,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.CreateApplication'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AppBlockArn': appBlockArn,
        'IconS3Location': iconS3Location,
        'InstanceFamilies': instanceFamilies,
        'LaunchPath': launchPath,
        'Name': name,
        'Platforms': platforms.map((e) => e.value).toList(),
        if (description != null) 'Description': description,
        if (displayName != null) 'DisplayName': displayName,
        if (launchParameters != null) 'LaunchParameters': launchParameters,
        if (tags != null) 'Tags': tags,
        if (workingDirectory != null) 'WorkingDirectory': workingDirectory,
      },
    );

    return CreateApplicationResult.fromJson(jsonResponse.body);
  }

  /// Creates a Directory Config object in WorkSpaces Applications. This object
  /// includes the configuration information required to join fleets and image
  /// builders to Microsoft Active Directory domains.
  ///
  /// May throw [InvalidAccountStatusException].
  /// May throw [InvalidRoleException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [directoryName] :
  /// The fully qualified name of the directory (for example, corp.example.com).
  ///
  /// Parameter [organizationalUnitDistinguishedNames] :
  /// The distinguished names of the organizational units for computer accounts.
  ///
  /// Parameter [certificateBasedAuthProperties] :
  /// The certificate-based authentication properties used to authenticate SAML
  /// 2.0 Identity Provider (IdP) user identities to Active Directory
  /// domain-joined streaming instances. Fallback is turned on by default when
  /// certificate-based authentication is <b>Enabled</b> . Fallback allows users
  /// to log in using their AD domain password if certificate-based
  /// authentication is unsuccessful, or to unlock a desktop lock screen.
  /// <b>Enabled_no_directory_login_fallback</b> enables certificate-based
  /// authentication, but does not allow users to log in using their AD domain
  /// password. Users will be disconnected to re-authenticate using
  /// certificates.
  ///
  /// Parameter [serviceAccountCredentials] :
  /// The credentials for the service account used by the fleet or image builder
  /// to connect to the directory.
  Future<CreateDirectoryConfigResult> createDirectoryConfig({
    required String directoryName,
    required List<String> organizationalUnitDistinguishedNames,
    CertificateBasedAuthProperties? certificateBasedAuthProperties,
    ServiceAccountCredentials? serviceAccountCredentials,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.CreateDirectoryConfig'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'DirectoryName': directoryName,
        'OrganizationalUnitDistinguishedNames':
            organizationalUnitDistinguishedNames,
        if (certificateBasedAuthProperties != null)
          'CertificateBasedAuthProperties': certificateBasedAuthProperties,
        if (serviceAccountCredentials != null)
          'ServiceAccountCredentials': serviceAccountCredentials,
      },
    );

    return CreateDirectoryConfigResult.fromJson(jsonResponse.body);
  }

  /// Creates a new entitlement. Entitlements control access to specific
  /// applications within a stack, based on user attributes. Entitlements apply
  /// to SAML 2.0 federated user identities. WorkSpaces Applications user pool
  /// and streaming URL users are entitled to all applications in a stack.
  /// Entitlements don't apply to the desktop stream view application, or to
  /// applications managed by a dynamic app provider using the Dynamic
  /// Application Framework.
  ///
  /// May throw [EntitlementAlreadyExistsException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [appVisibility] :
  /// Specifies whether all or selected apps are entitled.
  ///
  /// Parameter [attributes] :
  /// The attributes of the entitlement.
  ///
  /// Parameter [name] :
  /// The name of the entitlement.
  ///
  /// Parameter [stackName] :
  /// The name of the stack with which the entitlement is associated.
  ///
  /// Parameter [description] :
  /// The description of the entitlement.
  Future<CreateEntitlementResult> createEntitlement({
    required AppVisibility appVisibility,
    required List<EntitlementAttribute> attributes,
    required String name,
    required String stackName,
    String? description,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.CreateEntitlement'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AppVisibility': appVisibility.value,
        'Attributes': attributes,
        'Name': name,
        'StackName': stackName,
        if (description != null) 'Description': description,
      },
    );

    return CreateEntitlementResult.fromJson(jsonResponse.body);
  }

  /// Creates a task to export a WorkSpaces Applications image to an EC2 AMI.
  /// This allows you to use your customized WorkSpaces Applications images with
  /// other AWS services or for backup purposes.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [InvalidAccountStatusException].
  /// May throw [InvalidRoleException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotAvailableException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [amiName] :
  /// The name for the exported EC2 AMI. This is a required field that must be
  /// unique within your account and region.
  ///
  /// Parameter [iamRoleArn] :
  /// The ARN of the IAM role that allows WorkSpaces Applications to create the
  /// AMI. The role must have permissions to copy images, describe images, and
  /// create tags, with a trust relationship allowing appstream.amazonaws.com to
  /// assume the role.
  ///
  /// Parameter [imageName] :
  /// The name of the WorkSpaces Applications image to export. The image must be
  /// in an available state and owned by your account.
  ///
  /// Parameter [amiDescription] :
  /// An optional description for the exported AMI. This description will be
  /// applied to the resulting EC2 AMI.
  ///
  /// Parameter [tagSpecifications] :
  /// The tags to apply to the exported AMI. These tags help you organize and
  /// manage your EC2 AMIs.
  Future<CreateExportImageTaskResult> createExportImageTask({
    required String amiName,
    required String iamRoleArn,
    required String imageName,
    String? amiDescription,
    Map<String, String>? tagSpecifications,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.CreateExportImageTask'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AmiName': amiName,
        'IamRoleArn': iamRoleArn,
        'ImageName': imageName,
        if (amiDescription != null) 'AmiDescription': amiDescription,
        if (tagSpecifications != null) 'TagSpecifications': tagSpecifications,
      },
    );

    return CreateExportImageTaskResult.fromJson(jsonResponse.body);
  }

  /// Creates a fleet. A fleet consists of streaming instances that your users
  /// access for their applications and desktops.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [IncompatibleImageException].
  /// May throw [InvalidAccountStatusException].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [InvalidRoleException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [RequestLimitExceededException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotAvailableException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [instanceType] :
  /// The instance type to use when launching fleet instances. The following
  /// instance types are available:
  ///
  /// <ul>
  /// <li>
  /// stream.standard.small
  /// </li>
  /// <li>
  /// stream.standard.medium
  /// </li>
  /// <li>
  /// stream.standard.large
  /// </li>
  /// <li>
  /// stream.standard.xlarge
  /// </li>
  /// <li>
  /// stream.standard.2xlarge
  /// </li>
  /// <li>
  /// stream.compute.large
  /// </li>
  /// <li>
  /// stream.compute.xlarge
  /// </li>
  /// <li>
  /// stream.compute.2xlarge
  /// </li>
  /// <li>
  /// stream.compute.4xlarge
  /// </li>
  /// <li>
  /// stream.compute.8xlarge
  /// </li>
  /// <li>
  /// stream.memory.large
  /// </li>
  /// <li>
  /// stream.memory.xlarge
  /// </li>
  /// <li>
  /// stream.memory.2xlarge
  /// </li>
  /// <li>
  /// stream.memory.4xlarge
  /// </li>
  /// <li>
  /// stream.memory.8xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.large
  /// </li>
  /// <li>
  /// stream.memory.z1d.xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.2xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.3xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.6xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.12xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.2xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.8xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.12xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.16xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.2xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.8xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.12xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.16xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.24xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.2xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.8xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.16xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.12xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.24xlarge
  /// </li>
  /// <li>
  /// stream.graphics.gr6.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.gr6.8xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6f.large
  /// </li>
  /// <li>
  /// stream.graphics.g6f.xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6f.2xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6f.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.gr6f.4xlarge
  /// </li>
  /// </ul>
  /// The following instance types are available for Elastic fleets:
  ///
  /// <ul>
  /// <li>
  /// stream.standard.small
  /// </li>
  /// <li>
  /// stream.standard.medium
  /// </li>
  /// <li>
  /// stream.standard.large
  /// </li>
  /// <li>
  /// stream.standard.xlarge
  /// </li>
  /// <li>
  /// stream.standard.2xlarge
  /// </li>
  /// </ul>
  ///
  /// Parameter [name] :
  /// A unique name for the fleet.
  ///
  /// Parameter [computeCapacity] :
  /// The desired capacity for the fleet. This is not allowed for Elastic
  /// fleets. For Elastic fleets, specify MaxConcurrentSessions instead.
  ///
  /// Parameter [description] :
  /// The description to display.
  ///
  /// Parameter [disableIMDSV1] :
  /// Set to true to disable Instance Metadata Service Version 1 (IMDSv1) and
  /// enforce IMDSv2. Set to false to enable both IMDSv1 and IMDSv2.
  /// <note>
  /// Before disabling IMDSv1, ensure your WorkSpaces Applications images are
  /// running the agent version or managed image update released on or after
  /// January 16, 2024 to support IMDSv2 enforcement.
  /// </note>
  ///
  /// Parameter [disconnectTimeoutInSeconds] :
  /// The amount of time that a streaming session remains active after users
  /// disconnect. If users try to reconnect to the streaming session after a
  /// disconnection or network interruption within this time interval, they are
  /// connected to their previous session. Otherwise, they are connected to a
  /// new session with a new streaming instance.
  ///
  /// Specify a value between 60 and 36000.
  ///
  /// Parameter [displayName] :
  /// The fleet name to display.
  ///
  /// Parameter [domainJoinInfo] :
  /// The name of the directory and organizational unit (OU) to use to join the
  /// fleet to a Microsoft Active Directory domain. This is not allowed for
  /// Elastic fleets.
  ///
  /// Parameter [enableDefaultInternetAccess] :
  /// Enables or disables default internet access for the fleet.
  ///
  /// Parameter [fleetType] :
  /// The fleet type.
  /// <dl> <dt>ALWAYS_ON</dt> <dd>
  /// Provides users with instant-on access to their apps. You are charged for
  /// all running instances in your fleet, even if no users are streaming apps.
  /// </dd> <dt>ON_DEMAND</dt> <dd>
  /// Provide users with access to applications after they connect, which takes
  /// one to two minutes. You are charged for instance streaming when users are
  /// connected and a small hourly fee for instances that are not streaming
  /// apps.
  /// </dd> </dl>
  ///
  /// Parameter [iamRoleArn] :
  /// The Amazon Resource Name (ARN) of the IAM role to apply to the fleet. To
  /// assume a role, a fleet instance calls the AWS Security Token Service (STS)
  /// <code>AssumeRole</code> API operation and passes the ARN of the role to
  /// use. The operation creates a new session with temporary credentials.
  /// WorkSpaces Applications retrieves the temporary credentials and creates
  /// the <b>appstream_machine_role</b> credential profile on the instance.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/appstream2/latest/developerguide/using-iam-roles-to-grant-permissions-to-applications-scripts-streaming-instances.html">Using
  /// an IAM Role to Grant Permissions to Applications and Scripts Running on
  /// WorkSpaces Applications Streaming Instances</a> in the <i>Amazon
  /// WorkSpaces Applications Administration Guide</i>.
  ///
  /// Parameter [idleDisconnectTimeoutInSeconds] :
  /// The amount of time that users can be idle (inactive) before they are
  /// disconnected from their streaming session and the
  /// <code>DisconnectTimeoutInSeconds</code> time interval begins. Users are
  /// notified before they are disconnected due to inactivity. If they try to
  /// reconnect to the streaming session before the time interval specified in
  /// <code>DisconnectTimeoutInSeconds</code> elapses, they are connected to
  /// their previous session. Users are considered idle when they stop providing
  /// keyboard or mouse input during their streaming session. File uploads and
  /// downloads, audio in, audio out, and pixels changing do not qualify as user
  /// activity. If users continue to be idle after the time interval in
  /// <code>IdleDisconnectTimeoutInSeconds</code> elapses, they are
  /// disconnected.
  ///
  /// To prevent users from being disconnected due to inactivity, specify a
  /// value of 0. Otherwise, specify a value between 60 and 36000. The default
  /// value is 0.
  /// <note>
  /// If you enable this feature, we recommend that you specify a value that
  /// corresponds exactly to a whole number of minutes (for example, 60, 120,
  /// and 180). If you don't do this, the value is rounded to the nearest
  /// minute. For example, if you specify a value of 70, users are disconnected
  /// after 1 minute of inactivity. If you specify a value that is at the
  /// midpoint between two different minutes, the value is rounded up. For
  /// example, if you specify a value of 90, users are disconnected after 2
  /// minutes of inactivity.
  /// </note>
  ///
  /// Parameter [imageArn] :
  /// The ARN of the public, private, or shared image to use.
  ///
  /// Parameter [imageName] :
  /// The name of the image used to create the fleet.
  ///
  /// Parameter [maxConcurrentSessions] :
  /// The maximum concurrent sessions of the Elastic fleet. This is required for
  /// Elastic fleets, and not allowed for other fleet types.
  ///
  /// Parameter [maxSessionsPerInstance] :
  /// The maximum number of user sessions on an instance. This only applies to
  /// multi-session fleets.
  ///
  /// Parameter [maxUserDurationInSeconds] :
  /// The maximum amount of time that a streaming session can remain active, in
  /// seconds. If users are still connected to a streaming instance five minutes
  /// before this limit is reached, they are prompted to save any open documents
  /// before being disconnected. After this time elapses, the instance is
  /// terminated and replaced by a new instance.
  ///
  /// Specify a value between 600 and 432000.
  ///
  /// Parameter [platform] :
  /// The fleet platform. WINDOWS_SERVER_2019, AMAZON_LINUX2 and UBUNTU_PRO_2404
  /// are supported for Elastic fleets.
  ///
  /// Parameter [rootVolumeConfig] :
  /// The configuration for the root volume of fleet instances. Use this to
  /// customize storage capacity from 200 GB up to 500 GB based on your
  /// application requirements.
  ///
  /// Parameter [sessionScriptS3Location] :
  /// The S3 location of the session scripts configuration zip file. This only
  /// applies to Elastic fleets.
  ///
  /// Parameter [streamView] :
  /// The WorkSpaces Applications view that is displayed to your users when they
  /// stream from the fleet. When <code>APP</code> is specified, only the
  /// windows of applications opened by users display. When <code>DESKTOP</code>
  /// is specified, the standard desktop that is provided by the operating
  /// system displays.
  ///
  /// The default value is <code>APP</code>.
  ///
  /// Parameter [tags] :
  /// The tags to associate with the fleet. A tag is a key-value pair, and the
  /// value is optional. For example, Environment=Test. If you do not specify a
  /// value, Environment=.
  ///
  /// If you do not specify a value, the value is set to an empty string.
  ///
  /// Generally allowed characters are: letters, numbers, and spaces
  /// representable in UTF-8, and the following special characters:
  ///
  /// _ . : / = + \ - @
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/appstream2/latest/developerguide/tagging-basic.html">Tagging
  /// Your Resources</a> in the <i>Amazon WorkSpaces Applications Administration
  /// Guide</i>.
  ///
  /// Parameter [usbDeviceFilterStrings] :
  /// The USB device filter strings that specify which USB devices a user can
  /// redirect to the fleet streaming session, when using the Windows native
  /// client. This is allowed but not required for Elastic fleets.
  ///
  /// Parameter [vpcConfig] :
  /// The VPC configuration for the fleet. This is required for Elastic fleets,
  /// but not required for other fleet types. Elastic fleets require that you
  /// specify at least two subnets in different availability zones.
  Future<CreateFleetResult> createFleet({
    required String instanceType,
    required String name,
    ComputeCapacity? computeCapacity,
    String? description,
    bool? disableIMDSV1,
    int? disconnectTimeoutInSeconds,
    String? displayName,
    DomainJoinInfo? domainJoinInfo,
    bool? enableDefaultInternetAccess,
    FleetType? fleetType,
    String? iamRoleArn,
    int? idleDisconnectTimeoutInSeconds,
    String? imageArn,
    String? imageName,
    int? maxConcurrentSessions,
    int? maxSessionsPerInstance,
    int? maxUserDurationInSeconds,
    PlatformType? platform,
    VolumeConfig? rootVolumeConfig,
    S3Location? sessionScriptS3Location,
    StreamView? streamView,
    Map<String, String>? tags,
    List<String>? usbDeviceFilterStrings,
    VpcConfig? vpcConfig,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.CreateFleet'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'InstanceType': instanceType,
        'Name': name,
        if (computeCapacity != null) 'ComputeCapacity': computeCapacity,
        if (description != null) 'Description': description,
        if (disableIMDSV1 != null) 'DisableIMDSV1': disableIMDSV1,
        if (disconnectTimeoutInSeconds != null)
          'DisconnectTimeoutInSeconds': disconnectTimeoutInSeconds,
        if (displayName != null) 'DisplayName': displayName,
        if (domainJoinInfo != null) 'DomainJoinInfo': domainJoinInfo,
        if (enableDefaultInternetAccess != null)
          'EnableDefaultInternetAccess': enableDefaultInternetAccess,
        if (fleetType != null) 'FleetType': fleetType.value,
        if (iamRoleArn != null) 'IamRoleArn': iamRoleArn,
        if (idleDisconnectTimeoutInSeconds != null)
          'IdleDisconnectTimeoutInSeconds': idleDisconnectTimeoutInSeconds,
        if (imageArn != null) 'ImageArn': imageArn,
        if (imageName != null) 'ImageName': imageName,
        if (maxConcurrentSessions != null)
          'MaxConcurrentSessions': maxConcurrentSessions,
        if (maxSessionsPerInstance != null)
          'MaxSessionsPerInstance': maxSessionsPerInstance,
        if (maxUserDurationInSeconds != null)
          'MaxUserDurationInSeconds': maxUserDurationInSeconds,
        if (platform != null) 'Platform': platform.value,
        if (rootVolumeConfig != null) 'RootVolumeConfig': rootVolumeConfig,
        if (sessionScriptS3Location != null)
          'SessionScriptS3Location': sessionScriptS3Location,
        if (streamView != null) 'StreamView': streamView.value,
        if (tags != null) 'Tags': tags,
        if (usbDeviceFilterStrings != null)
          'UsbDeviceFilterStrings': usbDeviceFilterStrings,
        if (vpcConfig != null) 'VpcConfig': vpcConfig,
      },
    );

    return CreateFleetResult.fromJson(jsonResponse.body);
  }

  /// Creates an image builder. An image builder is a virtual machine that is
  /// used to create an image.
  ///
  /// The initial state of the builder is <code>PENDING</code>. When it is
  /// ready, the state is <code>RUNNING</code>.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [IncompatibleImageException].
  /// May throw [InvalidAccountStatusException].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [InvalidRoleException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [RequestLimitExceededException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotAvailableException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [instanceType] :
  /// The instance type to use when launching the image builder. The following
  /// instance types are available:
  ///
  /// <ul>
  /// <li>
  /// stream.standard.small
  /// </li>
  /// <li>
  /// stream.standard.medium
  /// </li>
  /// <li>
  /// stream.standard.large
  /// </li>
  /// <li>
  /// stream.compute.large
  /// </li>
  /// <li>
  /// stream.compute.xlarge
  /// </li>
  /// <li>
  /// stream.compute.2xlarge
  /// </li>
  /// <li>
  /// stream.compute.4xlarge
  /// </li>
  /// <li>
  /// stream.compute.8xlarge
  /// </li>
  /// <li>
  /// stream.memory.large
  /// </li>
  /// <li>
  /// stream.memory.xlarge
  /// </li>
  /// <li>
  /// stream.memory.2xlarge
  /// </li>
  /// <li>
  /// stream.memory.4xlarge
  /// </li>
  /// <li>
  /// stream.memory.8xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.large
  /// </li>
  /// <li>
  /// stream.memory.z1d.xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.2xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.3xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.6xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.12xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.2xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.8xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.12xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.16xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.2xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.8xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.16xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.12xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.24xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.2xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.8xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.16xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.12xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.24xlarge
  /// </li>
  /// <li>
  /// stream.graphics.gr6.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.gr6.8xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6f.large
  /// </li>
  /// <li>
  /// stream.graphics.g6f.xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6f.2xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6f.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.gr6f.4xlarge
  /// </li>
  /// </ul>
  ///
  /// Parameter [name] :
  /// A unique name for the image builder.
  ///
  /// Parameter [accessEndpoints] :
  /// The list of interface VPC endpoint (interface endpoint) objects.
  /// Administrators can connect to the image builder only through the specified
  /// endpoints.
  ///
  /// Parameter [appstreamAgentVersion] :
  /// The version of the WorkSpaces Applications agent to use for this image
  /// builder. To use the latest version of the WorkSpaces Applications agent,
  /// specify \[LATEST\].
  ///
  /// Parameter [description] :
  /// The description to display.
  ///
  /// Parameter [disableIMDSV1] :
  /// Set to true to disable Instance Metadata Service Version 1 (IMDSv1) and
  /// enforce IMDSv2. Set to false to enable both IMDSv1 and IMDSv2.
  /// <note>
  /// Before disabling IMDSv1, ensure your WorkSpaces Applications images are
  /// running the agent version or managed image update released on or after
  /// January 16, 2024 to support IMDSv2 enforcement.
  /// </note>
  ///
  /// Parameter [displayName] :
  /// The image builder name to display.
  ///
  /// Parameter [domainJoinInfo] :
  /// The name of the directory and organizational unit (OU) to use to join the
  /// image builder to a Microsoft Active Directory domain.
  ///
  /// Parameter [enableDefaultInternetAccess] :
  /// Enables or disables default internet access for the image builder.
  ///
  /// Parameter [iamRoleArn] :
  /// The Amazon Resource Name (ARN) of the IAM role to apply to the image
  /// builder. To assume a role, the image builder calls the AWS Security Token
  /// Service (STS) <code>AssumeRole</code> API operation and passes the ARN of
  /// the role to use. The operation creates a new session with temporary
  /// credentials. WorkSpaces Applications retrieves the temporary credentials
  /// and creates the <b>appstream_machine_role</b> credential profile on the
  /// instance.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/appstream2/latest/developerguide/using-iam-roles-to-grant-permissions-to-applications-scripts-streaming-instances.html">Using
  /// an IAM Role to Grant Permissions to Applications and Scripts Running on
  /// WorkSpaces Applications Streaming Instances</a> in the <i>Amazon
  /// WorkSpaces Applications Administration Guide</i>.
  ///
  /// Parameter [imageArn] :
  /// The ARN of the public, private, or shared image to use.
  ///
  /// Parameter [imageName] :
  /// The name of the image used to create the image builder.
  ///
  /// Parameter [rootVolumeConfig] :
  /// The configuration for the root volume of the image builder. Use this to
  /// customize storage capacity from 200 GB up to 500 GB based on your
  /// application installation requirements.
  ///
  /// Parameter [softwaresToInstall] :
  /// The list of license included applications to install on the image builder
  /// during creation.
  ///
  /// Possible values include the following:
  ///
  /// <ul>
  /// <li>
  /// Microsoft_Office_2021_LTSC_Professional_Plus_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2021_LTSC_Professional_Plus_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2024_LTSC_Professional_Plus_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2024_LTSC_Professional_Plus_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2021_LTSC_Professional_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2021_LTSC_Professional_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2024_LTSC_Professional_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2024_LTSC_Professional_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2021_Professional_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2021_Professional_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2024_Professional_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2024_Professional_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2021_LTSC_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2021_LTSC_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2024_LTSC_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2024_LTSC_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2021_LTSC_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2021_LTSC_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2024_LTSC_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2024_LTSC_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2021_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2021_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2024_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2024_Standard_64Bit
  /// </li>
  /// </ul>
  ///
  /// Parameter [softwaresToUninstall] :
  /// The list of license included applications to uninstall from the image
  /// builder during creation.
  ///
  /// Possible values include the following:
  ///
  /// <ul>
  /// <li>
  /// Microsoft_Office_2021_LTSC_Professional_Plus_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2021_LTSC_Professional_Plus_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2024_LTSC_Professional_Plus_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2024_LTSC_Professional_Plus_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2021_LTSC_Professional_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2021_LTSC_Professional_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2024_LTSC_Professional_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2024_LTSC_Professional_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2021_Professional_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2021_Professional_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2024_Professional_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2024_Professional_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2021_LTSC_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2021_LTSC_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2024_LTSC_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2024_LTSC_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2021_LTSC_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2021_LTSC_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2024_LTSC_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2024_LTSC_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2021_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2021_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2024_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2024_Standard_64Bit
  /// </li>
  /// </ul>
  ///
  /// Parameter [tags] :
  /// The tags to associate with the image builder. A tag is a key-value pair,
  /// and the value is optional. For example, Environment=Test. If you do not
  /// specify a value, Environment=.
  ///
  /// Generally allowed characters are: letters, numbers, and spaces
  /// representable in UTF-8, and the following special characters:
  ///
  /// _ . : / = + \ - @
  ///
  /// If you do not specify a value, the value is set to an empty string.
  ///
  /// For more information about tags, see <a
  /// href="https://docs.aws.amazon.com/appstream2/latest/developerguide/tagging-basic.html">Tagging
  /// Your Resources</a> in the <i>Amazon WorkSpaces Applications Administration
  /// Guide</i>.
  ///
  /// Parameter [vpcConfig] :
  /// The VPC configuration for the image builder. You can specify only one
  /// subnet.
  Future<CreateImageBuilderResult> createImageBuilder({
    required String instanceType,
    required String name,
    List<AccessEndpoint>? accessEndpoints,
    String? appstreamAgentVersion,
    String? description,
    bool? disableIMDSV1,
    String? displayName,
    DomainJoinInfo? domainJoinInfo,
    bool? enableDefaultInternetAccess,
    String? iamRoleArn,
    String? imageArn,
    String? imageName,
    VolumeConfig? rootVolumeConfig,
    List<String>? softwaresToInstall,
    List<String>? softwaresToUninstall,
    Map<String, String>? tags,
    VpcConfig? vpcConfig,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.CreateImageBuilder'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'InstanceType': instanceType,
        'Name': name,
        if (accessEndpoints != null) 'AccessEndpoints': accessEndpoints,
        if (appstreamAgentVersion != null)
          'AppstreamAgentVersion': appstreamAgentVersion,
        if (description != null) 'Description': description,
        if (disableIMDSV1 != null) 'DisableIMDSV1': disableIMDSV1,
        if (displayName != null) 'DisplayName': displayName,
        if (domainJoinInfo != null) 'DomainJoinInfo': domainJoinInfo,
        if (enableDefaultInternetAccess != null)
          'EnableDefaultInternetAccess': enableDefaultInternetAccess,
        if (iamRoleArn != null) 'IamRoleArn': iamRoleArn,
        if (imageArn != null) 'ImageArn': imageArn,
        if (imageName != null) 'ImageName': imageName,
        if (rootVolumeConfig != null) 'RootVolumeConfig': rootVolumeConfig,
        if (softwaresToInstall != null)
          'SoftwaresToInstall': softwaresToInstall,
        if (softwaresToUninstall != null)
          'SoftwaresToUninstall': softwaresToUninstall,
        if (tags != null) 'Tags': tags,
        if (vpcConfig != null) 'VpcConfig': vpcConfig,
      },
    );

    return CreateImageBuilderResult.fromJson(jsonResponse.body);
  }

  /// Creates a URL to start an image builder streaming session.
  ///
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the image builder.
  ///
  /// Parameter [validity] :
  /// The time that the streaming URL will be valid, in seconds. Specify a value
  /// between 1 and 604800 seconds. The default is 3600 seconds.
  Future<CreateImageBuilderStreamingURLResult> createImageBuilderStreamingURL({
    required String name,
    int? validity,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.CreateImageBuilderStreamingURL'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
        if (validity != null) 'Validity': validity,
      },
    );

    return CreateImageBuilderStreamingURLResult.fromJson(jsonResponse.body);
  }

  /// Creates a custom WorkSpaces Applications image by importing an EC2 AMI.
  /// This allows you to use your own customized AMI to create WorkSpaces
  /// Applications images that support additional instance types beyond the
  /// standard stream.* instances.
  ///
  /// May throw [DryRunOperationException].
  /// May throw [IncompatibleImageException].
  /// May throw [InvalidAccountStatusException].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [InvalidRoleException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// A unique name for the imported image. The name must be between 1 and 100
  /// characters and can contain letters, numbers, underscores, periods, and
  /// hyphens.
  ///
  /// Parameter [agentSoftwareVersion] :
  /// The version of the WorkSpaces Applications agent to use for the imported
  /// image. Choose CURRENT_LATEST to use the agent version available at the
  /// time of import, or ALWAYS_LATEST to automatically update to the latest
  /// agent version when new versions are released.
  ///
  /// Parameter [appCatalogConfig] :
  /// Configuration for the application catalog of the imported image. This
  /// allows you to specify applications available for streaming, including
  /// their paths, icons, and launch parameters. This field contains sensitive
  /// data.
  ///
  /// Parameter [description] :
  /// An optional description for the imported image. The description must match
  /// approved regex patterns and can be up to 256 characters.
  ///
  /// Parameter [displayName] :
  /// An optional display name for the imported image. The display name must
  /// match approved regex patterns and can be up to 100 characters.
  ///
  /// Parameter [dryRun] :
  /// When set to true, performs validation checks without actually creating the
  /// imported image. Use this to verify your configuration before executing the
  /// actual import operation.
  ///
  /// Parameter [iamRoleArn] :
  /// The ARN of the IAM role that allows WorkSpaces Applications to access your
  /// AMI. The role must have permissions to modify image attributes and
  /// describe images, with a trust relationship allowing
  /// appstream.amazonaws.com to assume the role.
  ///
  /// Parameter [runtimeValidationConfig] :
  /// Configuration for runtime validation of the imported image. When
  /// specified, WorkSpaces Applications provisions an instance to test
  /// streaming functionality, which helps ensure the image is suitable for use.
  ///
  /// Parameter [sourceAmiId] :
  /// The ID of the EC2 AMI to import.
  ///
  /// Parameter [tags] :
  /// The tags to apply to the imported image. Tags help you organize and manage
  /// your WorkSpaces Applications resources.
  ///
  /// Parameter [workspaceImageId] :
  /// The ID of the Workspaces Image to import.
  Future<CreateImportedImageResult> createImportedImage({
    required String name,
    AgentSoftwareVersion? agentSoftwareVersion,
    List<ApplicationConfig>? appCatalogConfig,
    String? description,
    String? displayName,
    bool? dryRun,
    String? iamRoleArn,
    RuntimeValidationConfig? runtimeValidationConfig,
    String? sourceAmiId,
    Map<String, String>? tags,
    String? workspaceImageId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.CreateImportedImage'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
        if (agentSoftwareVersion != null)
          'AgentSoftwareVersion': agentSoftwareVersion.value,
        if (appCatalogConfig != null) 'AppCatalogConfig': appCatalogConfig,
        if (description != null) 'Description': description,
        if (displayName != null) 'DisplayName': displayName,
        if (dryRun != null) 'DryRun': dryRun,
        if (iamRoleArn != null) 'IamRoleArn': iamRoleArn,
        if (runtimeValidationConfig != null)
          'RuntimeValidationConfig': runtimeValidationConfig,
        if (sourceAmiId != null) 'SourceAmiId': sourceAmiId,
        if (tags != null) 'Tags': tags,
        if (workspaceImageId != null) 'WorkspaceImageId': workspaceImageId,
      },
    );

    return CreateImportedImageResult.fromJson(jsonResponse.body);
  }

  /// Creates a stack to start streaming applications to users. A stack consists
  /// of an associated fleet, user access policies, and storage configurations.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [InvalidAccountStatusException].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [InvalidRoleException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the stack.
  ///
  /// Parameter [accessEndpoints] :
  /// The list of interface VPC endpoint (interface endpoint) objects. Users of
  /// the stack can connect to WorkSpaces Applications only through the
  /// specified endpoints.
  ///
  /// Parameter [agentAccessConfig] :
  /// The configuration for agent access on the stack. If specified, agent
  /// access is enabled for the stack.
  ///
  /// Parameter [applicationSettings] :
  /// The persistent application settings for users of a stack. When these
  /// settings are enabled, changes that users make to applications and Windows
  /// settings are automatically saved after each session and applied to the
  /// next session.
  ///
  /// Parameter [description] :
  /// The description to display.
  ///
  /// Parameter [displayName] :
  /// The stack name to display.
  ///
  /// Parameter [embedHostDomains] :
  /// The domains where WorkSpaces Applications streaming sessions can be
  /// embedded in an iframe. You must approve the domains that you want to host
  /// embedded WorkSpaces Applications streaming sessions.
  ///
  /// Parameter [feedbackURL] :
  /// The URL that users are redirected to after they click the Send Feedback
  /// link. If no URL is specified, no Send Feedback link is displayed.
  ///
  /// Parameter [redirectURL] :
  /// The URL that users are redirected to after their streaming session ends.
  ///
  /// Parameter [storageConnectors] :
  /// The storage connectors to enable.
  ///
  /// Parameter [streamingExperienceSettings] :
  /// The streaming protocol you want your stack to prefer. This can be UDP or
  /// TCP. Currently, UDP is only supported in the Windows native client.
  ///
  /// Parameter [tags] :
  /// The tags to associate with the stack. A tag is a key-value pair, and the
  /// value is optional. For example, Environment=Test. If you do not specify a
  /// value, Environment=.
  ///
  /// If you do not specify a value, the value is set to an empty string.
  ///
  /// Generally allowed characters are: letters, numbers, and spaces
  /// representable in UTF-8, and the following special characters:
  ///
  /// _ . : / = + \ - @
  ///
  /// For more information about tags, see <a
  /// href="https://docs.aws.amazon.com/appstream2/latest/developerguide/tagging-basic.html">Tagging
  /// Your Resources</a> in the <i>Amazon WorkSpaces Applications Administration
  /// Guide</i>.
  ///
  /// Parameter [userSettings] :
  /// The actions that are enabled or disabled for users during their streaming
  /// sessions. By default, these actions are enabled.
  Future<CreateStackResult> createStack({
    required String name,
    List<AccessEndpoint>? accessEndpoints,
    AgentAccessConfig? agentAccessConfig,
    ApplicationSettings? applicationSettings,
    ContentRedirection? contentRedirection,
    String? description,
    String? displayName,
    List<String>? embedHostDomains,
    String? feedbackURL,
    String? redirectURL,
    List<StorageConnector>? storageConnectors,
    StreamingExperienceSettings? streamingExperienceSettings,
    Map<String, String>? tags,
    List<UserSetting>? userSettings,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.CreateStack'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
        if (accessEndpoints != null) 'AccessEndpoints': accessEndpoints,
        if (agentAccessConfig != null) 'AgentAccessConfig': agentAccessConfig,
        if (applicationSettings != null)
          'ApplicationSettings': applicationSettings,
        if (contentRedirection != null)
          'ContentRedirection': contentRedirection,
        if (description != null) 'Description': description,
        if (displayName != null) 'DisplayName': displayName,
        if (embedHostDomains != null) 'EmbedHostDomains': embedHostDomains,
        if (feedbackURL != null) 'FeedbackURL': feedbackURL,
        if (redirectURL != null) 'RedirectURL': redirectURL,
        if (storageConnectors != null) 'StorageConnectors': storageConnectors,
        if (streamingExperienceSettings != null)
          'StreamingExperienceSettings': streamingExperienceSettings,
        if (tags != null) 'Tags': tags,
        if (userSettings != null) 'UserSettings': userSettings,
      },
    );

    return CreateStackResult.fromJson(jsonResponse.body);
  }

  /// Creates a temporary URL to start an WorkSpaces Applications streaming
  /// session for the specified user. A streaming URL enables application
  /// streaming to be tested without user setup.
  ///
  /// May throw [InvalidParameterCombinationException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotAvailableException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [fleetName] :
  /// The name of the fleet.
  ///
  /// Parameter [stackName] :
  /// The name of the stack.
  ///
  /// Parameter [userId] :
  /// The identifier of the user.
  ///
  /// Parameter [applicationId] :
  /// The name of the application to launch after the session starts. This is
  /// the name that you specified as <b>Name</b> in the Image Assistant. If your
  /// fleet is enabled for the <b>Desktop</b> stream view, you can also choose
  /// to launch directly to the operating system desktop. To do so, specify
  /// <b>Desktop</b>.
  ///
  /// Parameter [sessionContext] :
  /// The session context. For more information, see <a
  /// href="https://docs.aws.amazon.com/appstream2/latest/developerguide/managing-stacks-fleets.html#managing-stacks-fleets-parameters">Session
  /// Context</a> in the <i>Amazon WorkSpaces Applications Administration
  /// Guide</i>.
  ///
  /// Parameter [validity] :
  /// The time that the streaming URL will be valid, in seconds. Specify a value
  /// between 1 and 604800 seconds. The default is 60 seconds.
  Future<CreateStreamingURLResult> createStreamingURL({
    required String fleetName,
    required String stackName,
    required String userId,
    String? applicationId,
    String? sessionContext,
    int? validity,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.CreateStreamingURL'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'FleetName': fleetName,
        'StackName': stackName,
        'UserId': userId,
        if (applicationId != null) 'ApplicationId': applicationId,
        if (sessionContext != null) 'SessionContext': sessionContext,
        if (validity != null) 'Validity': validity,
      },
    );

    return CreateStreamingURLResult.fromJson(jsonResponse.body);
  }

  /// Creates custom branding that customizes the appearance of the streaming
  /// application catalog page.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [InvalidAccountStatusException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [faviconS3Location] :
  /// The S3 location of the favicon. The favicon enables users to recognize
  /// their application streaming site in a browser full of tabs or bookmarks.
  /// It is displayed at the top of the browser tab for the application
  /// streaming site during users' streaming sessions.
  ///
  /// Parameter [organizationLogoS3Location] :
  /// The organization logo that appears on the streaming application catalog
  /// page.
  ///
  /// Parameter [stackName] :
  /// The name of the stack for the theme.
  ///
  /// Parameter [themeStyling] :
  /// The color theme that is applied to website links, text, and buttons. These
  /// colors are also applied as accents in the background for the streaming
  /// application catalog page.
  ///
  /// Parameter [titleText] :
  /// The title that is displayed at the top of the browser tab during users'
  /// application streaming sessions.
  ///
  /// Parameter [footerLinks] :
  /// The links that are displayed in the footer of the streaming application
  /// catalog page. These links are helpful resources for users, such as the
  /// organization's IT support and product marketing sites.
  Future<CreateThemeForStackResult> createThemeForStack({
    required S3Location faviconS3Location,
    required S3Location organizationLogoS3Location,
    required String stackName,
    required ThemeStyling themeStyling,
    required String titleText,
    List<ThemeFooterLink>? footerLinks,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.CreateThemeForStack'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'FaviconS3Location': faviconS3Location,
        'OrganizationLogoS3Location': organizationLogoS3Location,
        'StackName': stackName,
        'ThemeStyling': themeStyling.value,
        'TitleText': titleText,
        if (footerLinks != null) 'FooterLinks': footerLinks,
      },
    );

    return CreateThemeForStackResult.fromJson(jsonResponse.body);
  }

  /// Creates a new image with the latest Windows operating system updates,
  /// driver updates, and WorkSpaces Applications agent software.
  ///
  /// For more information, see the "Update an Image by Using Managed WorkSpaces
  /// Applications Image Updates" section in <a
  /// href="https://docs.aws.amazon.com/appstream2/latest/developerguide/administer-images.html">Administer
  /// Your WorkSpaces Applications Images</a>, in the <i>Amazon WorkSpaces
  /// Applications Administration Guide</i>.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [IncompatibleImageException].
  /// May throw [InvalidAccountStatusException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [existingImageName] :
  /// The name of the image to update.
  ///
  /// Parameter [newImageName] :
  /// The name of the new image. The name must be unique within the AWS account
  /// and Region.
  ///
  /// Parameter [dryRun] :
  /// Indicates whether to display the status of image update availability
  /// before WorkSpaces Applications initiates the process of creating a new
  /// updated image. If this value is set to <code>true</code>, WorkSpaces
  /// Applications displays whether image updates are available. If this value
  /// is set to <code>false</code>, WorkSpaces Applications initiates the
  /// process of creating a new updated image without displaying whether image
  /// updates are available.
  ///
  /// Parameter [newImageDescription] :
  /// The description to display for the new image.
  ///
  /// Parameter [newImageDisplayName] :
  /// The name to display for the new image.
  ///
  /// Parameter [newImageTags] :
  /// The tags to associate with the new image. A tag is a key-value pair, and
  /// the value is optional. For example, Environment=Test. If you do not
  /// specify a value, Environment=.
  ///
  /// Generally allowed characters are: letters, numbers, and spaces
  /// representable in UTF-8, and the following special characters:
  ///
  /// _ . : / = + \ - @
  ///
  /// If you do not specify a value, the value is set to an empty string.
  ///
  /// For more information about tags, see <a
  /// href="https://docs.aws.amazon.com/appstream2/latest/developerguide/tagging-basic.html">Tagging
  /// Your Resources</a> in the <i>Amazon WorkSpaces Applications Administration
  /// Guide</i>.
  Future<CreateUpdatedImageResult> createUpdatedImage({
    required String existingImageName,
    required String newImageName,
    bool? dryRun,
    String? newImageDescription,
    String? newImageDisplayName,
    Map<String, String>? newImageTags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.CreateUpdatedImage'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'existingImageName': existingImageName,
        'newImageName': newImageName,
        if (dryRun != null) 'dryRun': dryRun,
        if (newImageDescription != null)
          'newImageDescription': newImageDescription,
        if (newImageDisplayName != null)
          'newImageDisplayName': newImageDisplayName,
        if (newImageTags != null) 'newImageTags': newImageTags,
      },
    );

    return CreateUpdatedImageResult.fromJson(jsonResponse.body);
  }

  /// Creates a usage report subscription. Usage reports are generated daily.
  ///
  /// May throw [InvalidAccountStatusException].
  /// May throw [InvalidRoleException].
  /// May throw [LimitExceededException].
  Future<CreateUsageReportSubscriptionResult>
      createUsageReportSubscription() async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.CreateUsageReportSubscription'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
    );

    return CreateUsageReportSubscriptionResult.fromJson(jsonResponse.body);
  }

  /// Creates a new user in the user pool.
  ///
  /// May throw [InvalidAccountStatusException].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceAlreadyExistsException].
  ///
  /// Parameter [authenticationType] :
  /// The authentication type for the user. You must specify USERPOOL.
  ///
  /// Parameter [userName] :
  /// The email address of the user.
  /// <note>
  /// Users' email addresses are case-sensitive. During login, if they specify
  /// an email address that doesn't use the same capitalization as the email
  /// address specified when their user pool account was created, a "user does
  /// not exist" error message displays.
  /// </note>
  ///
  /// Parameter [firstName] :
  /// The first name, or given name, of the user.
  ///
  /// Parameter [lastName] :
  /// The last name, or surname, of the user.
  ///
  /// Parameter [messageAction] :
  /// The action to take for the welcome email that is sent to a user after the
  /// user is created in the user pool. If you specify SUPPRESS, no email is
  /// sent. If you specify RESEND, do not specify the first name or last name of
  /// the user. If the value is null, the email is sent.
  /// <note>
  /// The temporary password in the welcome email is valid for only 7 days. If
  /// users don’t set their passwords within 7 days, you must send them a new
  /// welcome email.
  /// </note>
  Future<void> createUser({
    required AuthenticationType authenticationType,
    required String userName,
    String? firstName,
    String? lastName,
    MessageAction? messageAction,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.CreateUser'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AuthenticationType': authenticationType.value,
        'UserName': userName,
        if (firstName != null) 'FirstName': firstName,
        if (lastName != null) 'LastName': lastName,
        if (messageAction != null) 'MessageAction': messageAction.value,
      },
    );
  }

  /// Deletes an app block.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [ResourceInUseException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the app block.
  Future<void> deleteAppBlock({
    required String name,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DeleteAppBlock'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
      },
    );
  }

  /// Deletes an app block builder.
  ///
  /// An app block builder can only be deleted when it has no association with
  /// an app block.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceInUseException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the app block builder.
  Future<void> deleteAppBlockBuilder({
    required String name,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DeleteAppBlockBuilder'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
      },
    );
  }

  /// Deletes an application.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceInUseException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the application.
  Future<void> deleteApplication({
    required String name,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DeleteApplication'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
      },
    );
  }

  /// Deletes the specified Directory Config object from WorkSpaces
  /// Applications. This object includes the information required to join
  /// streaming instances to an Active Directory domain.
  ///
  /// May throw [ResourceInUseException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [directoryName] :
  /// The name of the directory configuration.
  Future<void> deleteDirectoryConfig({
    required String directoryName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DeleteDirectoryConfig'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'DirectoryName': directoryName,
      },
    );
  }

  /// Deletes the specified entitlement.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [EntitlementNotFoundException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the entitlement.
  ///
  /// Parameter [stackName] :
  /// The name of the stack with which the entitlement is associated.
  Future<void> deleteEntitlement({
    required String name,
    required String stackName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DeleteEntitlement'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
        'StackName': stackName,
      },
    );
  }

  /// Deletes the specified fleet.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [ResourceInUseException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the fleet.
  Future<void> deleteFleet({
    required String name,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DeleteFleet'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
      },
    );
  }

  /// Deletes the specified image. You cannot delete an image when it is in use.
  /// After you delete an image, you cannot provision new capacity using the
  /// image.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceInUseException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the image.
  Future<DeleteImageResult> deleteImage({
    required String name,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DeleteImage'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
      },
    );

    return DeleteImageResult.fromJson(jsonResponse.body);
  }

  /// Deletes the specified image builder and releases the capacity.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the image builder.
  Future<DeleteImageBuilderResult> deleteImageBuilder({
    required String name,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DeleteImageBuilder'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
      },
    );

    return DeleteImageBuilderResult.fromJson(jsonResponse.body);
  }

  /// Deletes permissions for the specified private image. After you delete
  /// permissions for an image, AWS accounts to which you previously granted
  /// these permissions can no longer use the image.
  ///
  /// May throw [ResourceNotAvailableException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the private image.
  ///
  /// Parameter [sharedAccountId] :
  /// The 12-digit identifier of the AWS account for which to delete image
  /// permissions.
  Future<void> deleteImagePermissions({
    required String name,
    required String sharedAccountId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DeleteImagePermissions'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
        'SharedAccountId': sharedAccountId,
      },
    );
  }

  /// Deletes the specified stack. After the stack is deleted, the application
  /// streaming environment provided by the stack is no longer available to
  /// users. Also, any reservations made for application streaming sessions for
  /// the stack are released.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceInUseException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the stack.
  Future<void> deleteStack({
    required String name,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DeleteStack'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
      },
    );
  }

  /// Deletes custom branding that customizes the appearance of the streaming
  /// application catalog page.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [stackName] :
  /// The name of the stack for the theme.
  Future<void> deleteThemeForStack({
    required String stackName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DeleteThemeForStack'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'StackName': stackName,
      },
    );
  }

  /// Disables usage report generation.
  ///
  /// May throw [InvalidAccountStatusException].
  /// May throw [ResourceNotFoundException].
  Future<void> deleteUsageReportSubscription() async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DeleteUsageReportSubscription'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
    );
  }

  /// Deletes a user from the user pool.
  ///
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [authenticationType] :
  /// The authentication type for the user. You must specify USERPOOL.
  ///
  /// Parameter [userName] :
  /// The email address of the user.
  /// <note>
  /// Users' email addresses are case-sensitive.
  /// </note>
  Future<void> deleteUser({
    required AuthenticationType authenticationType,
    required String userName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DeleteUser'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AuthenticationType': authenticationType.value,
        'UserName': userName,
      },
    );
  }

  /// Retrieves a list that describes one or more app block builder
  /// associations.
  ///
  /// May throw [InvalidParameterCombinationException].
  /// May throw [OperationNotPermittedException].
  ///
  /// Parameter [appBlockArn] :
  /// The ARN of the app block.
  ///
  /// Parameter [appBlockBuilderName] :
  /// The name of the app block builder.
  ///
  /// Parameter [maxResults] :
  /// The maximum size of each page of results.
  ///
  /// Parameter [nextToken] :
  /// The pagination token used to retrieve the next page of results for this
  /// operation.
  Future<DescribeAppBlockBuilderAppBlockAssociationsResult>
      describeAppBlockBuilderAppBlockAssociations({
    String? appBlockArn,
    String? appBlockBuilderName,
    int? maxResults,
    String? nextToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target':
          'PhotonAdminProxyService.DescribeAppBlockBuilderAppBlockAssociations'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (appBlockArn != null) 'AppBlockArn': appBlockArn,
        if (appBlockBuilderName != null)
          'AppBlockBuilderName': appBlockBuilderName,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeAppBlockBuilderAppBlockAssociationsResult.fromJson(
        jsonResponse.body);
  }

  /// Retrieves a list that describes one or more app block builders.
  ///
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [maxResults] :
  /// The maximum size of each page of results. The maximum value is 25.
  ///
  /// Parameter [names] :
  /// The names of the app block builders.
  ///
  /// Parameter [nextToken] :
  /// The pagination token used to retrieve the next page of results for this
  /// operation.
  Future<DescribeAppBlockBuildersResult> describeAppBlockBuilders({
    int? maxResults,
    List<String>? names,
    String? nextToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DescribeAppBlockBuilders'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (maxResults != null) 'MaxResults': maxResults,
        if (names != null) 'Names': names,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeAppBlockBuildersResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list that describes one or more app blocks.
  ///
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [arns] :
  /// The ARNs of the app blocks.
  ///
  /// Parameter [maxResults] :
  /// The maximum size of each page of results.
  ///
  /// Parameter [nextToken] :
  /// The pagination token used to retrieve the next page of results for this
  /// operation.
  Future<DescribeAppBlocksResult> describeAppBlocks({
    List<String>? arns,
    int? maxResults,
    String? nextToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DescribeAppBlocks'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (arns != null) 'Arns': arns,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeAppBlocksResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list that describes one or more application fleet
  /// associations. Either ApplicationArn or FleetName must be specified.
  ///
  /// May throw [InvalidParameterCombinationException].
  /// May throw [OperationNotPermittedException].
  ///
  /// Parameter [applicationArn] :
  /// The ARN of the application.
  ///
  /// Parameter [fleetName] :
  /// The name of the fleet.
  ///
  /// Parameter [maxResults] :
  /// The maximum size of each page of results.
  ///
  /// Parameter [nextToken] :
  /// The pagination token used to retrieve the next page of results for this
  /// operation.
  Future<DescribeApplicationFleetAssociationsResult>
      describeApplicationFleetAssociations({
    String? applicationArn,
    String? fleetName,
    int? maxResults,
    String? nextToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target':
          'PhotonAdminProxyService.DescribeApplicationFleetAssociations'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (applicationArn != null) 'ApplicationArn': applicationArn,
        if (fleetName != null) 'FleetName': fleetName,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeApplicationFleetAssociationsResult.fromJson(
        jsonResponse.body);
  }

  /// Retrieves a list that describes one or more applications.
  ///
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [arns] :
  /// The ARNs for the applications.
  ///
  /// Parameter [maxResults] :
  /// The maximum size of each page of results.
  ///
  /// Parameter [nextToken] :
  /// The pagination token used to retrieve the next page of results for this
  /// operation.
  Future<DescribeApplicationsResult> describeApplications({
    List<String>? arns,
    int? maxResults,
    String? nextToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DescribeApplications'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (arns != null) 'Arns': arns,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeApplicationsResult.fromJson(jsonResponse.body);
  }

  /// Retrieves license included application usage information.
  ///
  /// May throw [InvalidParameterCombinationException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [billingPeriod] :
  /// Billing period for the usage record.
  ///
  /// Specify the value in <i>yyyy-mm</i> format. For example, for August 2025,
  /// use <i>2025-08</i>.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return.
  ///
  /// Parameter [nextToken] :
  /// Token for pagination of results.
  Future<DescribeAppLicenseUsageResult> describeAppLicenseUsage({
    required String billingPeriod,
    int? maxResults,
    String? nextToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DescribeAppLicenseUsage'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'BillingPeriod': billingPeriod,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeAppLicenseUsageResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list that describes one or more specified Directory Config
  /// objects for WorkSpaces Applications, if the names for these objects are
  /// provided. Otherwise, all Directory Config objects in the account are
  /// described. These objects include the configuration information required to
  /// join fleets and image builders to Microsoft Active Directory domains.
  ///
  /// Although the response syntax in this topic includes the account password,
  /// this password is not returned in the actual response.
  ///
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [directoryNames] :
  /// The directory names.
  ///
  /// Parameter [maxResults] :
  /// The maximum size of each page of results.
  ///
  /// Parameter [nextToken] :
  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If this value is null, it retrieves the first page.
  Future<DescribeDirectoryConfigsResult> describeDirectoryConfigs({
    List<String>? directoryNames,
    int? maxResults,
    String? nextToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DescribeDirectoryConfigs'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (directoryNames != null) 'DirectoryNames': directoryNames,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeDirectoryConfigsResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list that describes one of more entitlements.
  ///
  /// May throw [EntitlementNotFoundException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [stackName] :
  /// The name of the stack with which the entitlement is associated.
  ///
  /// Parameter [maxResults] :
  /// The maximum size of each page of results.
  ///
  /// Parameter [name] :
  /// The name of the entitlement.
  ///
  /// Parameter [nextToken] :
  /// The pagination token used to retrieve the next page of results for this
  /// operation.
  Future<DescribeEntitlementsResult> describeEntitlements({
    required String stackName,
    int? maxResults,
    String? name,
    String? nextToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DescribeEntitlements'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'StackName': stackName,
        if (maxResults != null) 'MaxResults': maxResults,
        if (name != null) 'Name': name,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeEntitlementsResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list that describes one or more specified fleets, if the fleet
  /// names are provided. Otherwise, all fleets in the account are described.
  ///
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [names] :
  /// The names of the fleets to describe.
  ///
  /// Parameter [nextToken] :
  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If this value is null, it retrieves the first page.
  Future<DescribeFleetsResult> describeFleets({
    List<String>? names,
    String? nextToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DescribeFleets'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (names != null) 'Names': names,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeFleetsResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list that describes one or more specified image builders, if
  /// the image builder names are provided. Otherwise, all image builders in the
  /// account are described.
  ///
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [maxResults] :
  /// The maximum size of each page of results.
  ///
  /// Parameter [names] :
  /// The names of the image builders to describe.
  ///
  /// Parameter [nextToken] :
  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If this value is null, it retrieves the first page.
  Future<DescribeImageBuildersResult> describeImageBuilders({
    int? maxResults,
    List<String>? names,
    String? nextToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DescribeImageBuilders'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (maxResults != null) 'MaxResults': maxResults,
        if (names != null) 'Names': names,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeImageBuildersResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list that describes the permissions for shared AWS account IDs
  /// on a private image that you own.
  ///
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the private image for which to describe permissions. The image
  /// must be one that you own.
  ///
  /// Parameter [maxResults] :
  /// The maximum size of each page of results.
  ///
  /// Parameter [nextToken] :
  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If this value is null, it retrieves the first page.
  ///
  /// Parameter [sharedAwsAccountIds] :
  /// The 12-digit identifier of one or more AWS accounts with which the image
  /// is shared.
  Future<DescribeImagePermissionsResult> describeImagePermissions({
    required String name,
    int? maxResults,
    String? nextToken,
    List<String>? sharedAwsAccountIds,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      0,
      500,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DescribeImagePermissions'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
        if (sharedAwsAccountIds != null)
          'SharedAwsAccountIds': sharedAwsAccountIds,
      },
    );

    return DescribeImagePermissionsResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list that describes one or more specified images, if the image
  /// names or image ARNs are provided. Otherwise, all images in the account are
  /// described.
  ///
  /// May throw [InvalidParameterCombinationException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [arns] :
  /// The ARNs of the public, private, and shared images to describe.
  ///
  /// Parameter [maxResults] :
  /// The maximum size of each page of results.
  ///
  /// Parameter [names] :
  /// The names of the public or private images to describe.
  ///
  /// Parameter [nextToken] :
  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If this value is null, it retrieves the first page.
  ///
  /// Parameter [type] :
  /// The type of image (public, private, or shared) to describe.
  Future<DescribeImagesResult> describeImages({
    List<String>? arns,
    int? maxResults,
    List<String>? names,
    String? nextToken,
    VisibilityType? type,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      0,
      25,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DescribeImages'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (arns != null) 'Arns': arns,
        if (maxResults != null) 'MaxResults': maxResults,
        if (names != null) 'Names': names,
        if (nextToken != null) 'NextToken': nextToken,
        if (type != null) 'Type': type.value,
      },
    );

    return DescribeImagesResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list that describes the streaming sessions for a specified
  /// stack and fleet. If a UserId is provided for the stack and fleet, only
  /// streaming sessions for that user are described. If an authentication type
  /// is not provided, the default is to authenticate users using a streaming
  /// URL.
  ///
  /// May throw [InvalidParameterCombinationException].
  ///
  /// Parameter [fleetName] :
  /// The name of the fleet. This value is case-sensitive.
  ///
  /// Parameter [stackName] :
  /// The name of the stack. This value is case-sensitive.
  ///
  /// Parameter [authenticationType] :
  /// The authentication method. Specify <code>API</code> for a user
  /// authenticated using a streaming URL or <code>SAML</code> for a SAML
  /// federated user. The default is to authenticate users using a streaming
  /// URL.
  ///
  /// Parameter [instanceId] :
  /// The identifier for the instance hosting the session.
  ///
  /// Parameter [limit] :
  /// The size of each page of results. The default value is 20 and the maximum
  /// value is 50.
  ///
  /// Parameter [nextToken] :
  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If this value is null, it retrieves the first page.
  ///
  /// Parameter [userId] :
  /// The user identifier (ID). If you specify a user ID, you must also specify
  /// the authentication type.
  Future<DescribeSessionsResult> describeSessions({
    required String fleetName,
    required String stackName,
    AuthenticationType? authenticationType,
    String? instanceId,
    int? limit,
    String? nextToken,
    String? userId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DescribeSessions'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'FleetName': fleetName,
        'StackName': stackName,
        if (authenticationType != null)
          'AuthenticationType': authenticationType.value,
        if (instanceId != null) 'InstanceId': instanceId,
        if (limit != null) 'Limit': limit,
        if (nextToken != null) 'NextToken': nextToken,
        if (userId != null) 'UserId': userId,
      },
    );

    return DescribeSessionsResult.fromJson(jsonResponse.body);
  }

  /// Retrieves license included application associations for a specified
  /// resource.
  ///
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [associatedResource] :
  /// The ARN of the resource to describe software associations. Possible
  /// resources are Image and ImageBuilder.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return.
  ///
  /// Parameter [nextToken] :
  /// The pagination token to use to retrieve the next page of results for this
  /// operation.
  Future<DescribeSoftwareAssociationsResult> describeSoftwareAssociations({
    required String associatedResource,
    int? maxResults,
    String? nextToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DescribeSoftwareAssociations'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AssociatedResource': associatedResource,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeSoftwareAssociationsResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list that describes one or more specified stacks, if the stack
  /// names are provided. Otherwise, all stacks in the account are described.
  ///
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [names] :
  /// The names of the stacks to describe.
  ///
  /// Parameter [nextToken] :
  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If this value is null, it retrieves the first page.
  Future<DescribeStacksResult> describeStacks({
    List<String>? names,
    String? nextToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DescribeStacks'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (names != null) 'Names': names,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeStacksResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list that describes the theme for a specified stack. A theme
  /// is custom branding that customizes the appearance of the streaming
  /// application catalog page.
  ///
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [stackName] :
  /// The name of the stack for the theme.
  Future<DescribeThemeForStackResult> describeThemeForStack({
    required String stackName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DescribeThemeForStack'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'StackName': stackName,
      },
    );

    return DescribeThemeForStackResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list that describes one or more usage report subscriptions.
  ///
  /// May throw [InvalidAccountStatusException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [maxResults] :
  /// The maximum size of each page of results.
  ///
  /// Parameter [nextToken] :
  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If this value is null, it retrieves the first page.
  Future<DescribeUsageReportSubscriptionsResult>
      describeUsageReportSubscriptions({
    int? maxResults,
    String? nextToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DescribeUsageReportSubscriptions'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeUsageReportSubscriptionsResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list that describes one or more specified users in the user
  /// pool.
  ///
  /// May throw [InvalidParameterCombinationException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [authenticationType] :
  /// The authentication type for the users in the user pool to describe. You
  /// must specify USERPOOL.
  ///
  /// Parameter [maxResults] :
  /// The maximum size of each page of results.
  ///
  /// Parameter [nextToken] :
  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If this value is null, it retrieves the first page.
  Future<DescribeUsersResult> describeUsers({
    required AuthenticationType authenticationType,
    int? maxResults,
    String? nextToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DescribeUsers'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AuthenticationType': authenticationType.value,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeUsersResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list that describes the UserStackAssociation objects. You must
  /// specify either or both of the following:
  ///
  /// <ul>
  /// <li>
  /// The stack name
  /// </li>
  /// <li>
  /// The user name (email address of the user associated with the stack) and
  /// the authentication type for the user
  /// </li>
  /// </ul>
  ///
  /// May throw [InvalidParameterCombinationException].
  /// May throw [OperationNotPermittedException].
  ///
  /// Parameter [authenticationType] :
  /// The authentication type for the user who is associated with the stack. You
  /// must specify USERPOOL.
  ///
  /// Parameter [maxResults] :
  /// The maximum size of each page of results.
  ///
  /// Parameter [nextToken] :
  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If this value is null, it retrieves the first page.
  ///
  /// Parameter [stackName] :
  /// The name of the stack that is associated with the user.
  ///
  /// Parameter [userName] :
  /// The email address of the user who is associated with the stack.
  /// <note>
  /// Users' email addresses are case-sensitive.
  /// </note>
  Future<DescribeUserStackAssociationsResult> describeUserStackAssociations({
    AuthenticationType? authenticationType,
    int? maxResults,
    String? nextToken,
    String? stackName,
    String? userName,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      0,
      500,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DescribeUserStackAssociations'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (authenticationType != null)
          'AuthenticationType': authenticationType.value,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
        if (stackName != null) 'StackName': stackName,
        if (userName != null) 'UserName': userName,
      },
    );

    return DescribeUserStackAssociationsResult.fromJson(jsonResponse.body);
  }

  /// Disables the specified user in the user pool. Users can't sign in to
  /// WorkSpaces Applications until they are re-enabled. This action does not
  /// delete the user.
  ///
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [authenticationType] :
  /// The authentication type for the user. You must specify USERPOOL.
  ///
  /// Parameter [userName] :
  /// The email address of the user.
  /// <note>
  /// Users' email addresses are case-sensitive.
  /// </note>
  Future<void> disableUser({
    required AuthenticationType authenticationType,
    required String userName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DisableUser'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AuthenticationType': authenticationType.value,
        'UserName': userName,
      },
    );
  }

  /// Disassociates a specified app block builder from a specified app block.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [appBlockArn] :
  /// The ARN of the app block.
  ///
  /// Parameter [appBlockBuilderName] :
  /// The name of the app block builder.
  Future<void> disassociateAppBlockBuilderAppBlock({
    required String appBlockArn,
    required String appBlockBuilderName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target':
          'PhotonAdminProxyService.DisassociateAppBlockBuilderAppBlock'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AppBlockArn': appBlockArn,
        'AppBlockBuilderName': appBlockBuilderName,
      },
    );
  }

  /// Disassociates the specified application from the fleet.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [OperationNotPermittedException].
  ///
  /// Parameter [applicationArn] :
  /// The ARN of the application.
  ///
  /// Parameter [fleetName] :
  /// The name of the fleet.
  Future<void> disassociateApplicationFleet({
    required String applicationArn,
    required String fleetName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DisassociateApplicationFleet'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ApplicationArn': applicationArn,
        'FleetName': fleetName,
      },
    );
  }

  /// Deletes the specified application from the specified entitlement.
  ///
  /// May throw [EntitlementNotFoundException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationIdentifier] :
  /// The identifier of the application to remove from the entitlement.
  ///
  /// Parameter [entitlementName] :
  /// The name of the entitlement.
  ///
  /// Parameter [stackName] :
  /// The name of the stack with which the entitlement is associated.
  Future<void> disassociateApplicationFromEntitlement({
    required String applicationIdentifier,
    required String entitlementName,
    required String stackName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target':
          'PhotonAdminProxyService.DisassociateApplicationFromEntitlement'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ApplicationIdentifier': applicationIdentifier,
        'EntitlementName': entitlementName,
        'StackName': stackName,
      },
    );
  }

  /// Disassociates the specified fleet from the specified stack.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceInUseException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [fleetName] :
  /// The name of the fleet.
  ///
  /// Parameter [stackName] :
  /// The name of the stack.
  Future<void> disassociateFleet({
    required String fleetName,
    required String stackName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DisassociateFleet'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'FleetName': fleetName,
        'StackName': stackName,
      },
    );
  }

  /// Removes license included application(s) association(s) from an image
  /// builder instance.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [imageBuilderName] :
  /// The name of the target image builder instance.
  ///
  /// Parameter [softwareNames] :
  /// The list of license included applications to disassociate from the image
  /// builder.
  ///
  /// Possible values include the following:
  ///
  /// <ul>
  /// <li>
  /// Microsoft_Office_2021_LTSC_Professional_Plus_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2021_LTSC_Professional_Plus_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2024_LTSC_Professional_Plus_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2024_LTSC_Professional_Plus_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2021_LTSC_Professional_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2021_LTSC_Professional_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2024_LTSC_Professional_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2024_LTSC_Professional_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2021_Professional_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2021_Professional_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2024_Professional_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2024_Professional_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2021_LTSC_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2021_LTSC_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2024_LTSC_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2024_LTSC_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2021_LTSC_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2021_LTSC_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2024_LTSC_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2024_LTSC_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2021_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2021_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2024_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2024_Standard_64Bit
  /// </li>
  /// </ul>
  Future<void> disassociateSoftwareFromImageBuilder({
    required String imageBuilderName,
    required List<String> softwareNames,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target':
          'PhotonAdminProxyService.DisassociateSoftwareFromImageBuilder'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ImageBuilderName': imageBuilderName,
        'SoftwareNames': softwareNames,
      },
    );
  }

  /// Drains the instance hosting the specified streaming session. The instance
  /// stops accepting new sessions while existing sessions continue
  /// uninterrupted. Once all sessions end, the instance is reclaimed and
  /// replaced. This only applies to multi-session fleets.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [sessionId] :
  /// The identifier of the streaming session.
  Future<void> drainSessionInstance({
    required String sessionId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.DrainSessionInstance'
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

  /// Enables a user in the user pool. After being enabled, users can sign in to
  /// WorkSpaces Applications and open applications from the stacks to which
  /// they are assigned.
  ///
  /// May throw [InvalidAccountStatusException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [authenticationType] :
  /// The authentication type for the user. You must specify USERPOOL.
  ///
  /// Parameter [userName] :
  /// The email address of the user.
  /// <note>
  /// Users' email addresses are case-sensitive. During login, if they specify
  /// an email address that doesn't use the same capitalization as the email
  /// address specified when their user pool account was created, a "user does
  /// not exist" error message displays.
  /// </note>
  Future<void> enableUser({
    required AuthenticationType authenticationType,
    required String userName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.EnableUser'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AuthenticationType': authenticationType.value,
        'UserName': userName,
      },
    );
  }

  /// Immediately stops the specified streaming session.
  ///
  /// Parameter [sessionId] :
  /// The identifier of the streaming session.
  Future<void> expireSession({
    required String sessionId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.ExpireSession'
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

  /// Retrieves information about an export image task, including its current
  /// state, progress, and any error details.
  ///
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [taskId] :
  /// The unique identifier of the export image task to retrieve information
  /// about.
  Future<GetExportImageTaskResult> getExportImageTask({
    String? taskId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.GetExportImageTask'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (taskId != null) 'TaskId': taskId,
      },
    );

    return GetExportImageTaskResult.fromJson(jsonResponse.body);
  }

  /// Retrieves the name of the fleet that is associated with the specified
  /// stack.
  ///
  /// Parameter [stackName] :
  /// The name of the stack.
  ///
  /// Parameter [nextToken] :
  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If this value is null, it retrieves the first page.
  Future<ListAssociatedFleetsResult> listAssociatedFleets({
    required String stackName,
    String? nextToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.ListAssociatedFleets'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'StackName': stackName,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListAssociatedFleetsResult.fromJson(jsonResponse.body);
  }

  /// Retrieves the name of the stack with which the specified fleet is
  /// associated.
  ///
  /// Parameter [fleetName] :
  /// The name of the fleet.
  ///
  /// Parameter [nextToken] :
  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If this value is null, it retrieves the first page.
  Future<ListAssociatedStacksResult> listAssociatedStacks({
    required String fleetName,
    String? nextToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.ListAssociatedStacks'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'FleetName': fleetName,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListAssociatedStacksResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list of entitled applications.
  ///
  /// May throw [EntitlementNotFoundException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [entitlementName] :
  /// The name of the entitlement.
  ///
  /// Parameter [stackName] :
  /// The name of the stack with which the entitlement is associated.
  ///
  /// Parameter [maxResults] :
  /// The maximum size of each page of results.
  ///
  /// Parameter [nextToken] :
  /// The pagination token used to retrieve the next page of results for this
  /// operation.
  Future<ListEntitledApplicationsResult> listEntitledApplications({
    required String entitlementName,
    required String stackName,
    int? maxResults,
    String? nextToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.ListEntitledApplications'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'EntitlementName': entitlementName,
        'StackName': stackName,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListEntitledApplicationsResult.fromJson(jsonResponse.body);
  }

  /// Lists export image tasks, with optional filtering and pagination. Use this
  /// operation to monitor the status of multiple export operations.
  ///
  /// May throw [OperationNotPermittedException].
  ///
  /// Parameter [filters] :
  /// Optional filters to apply when listing export image tasks. Filters help
  /// you narrow down the results based on specific criteria.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of export image tasks to return in a single request.
  /// The valid range is 1-500, with a default of 50.
  ///
  /// Parameter [nextToken] :
  /// The pagination token from a previous request. Use this to retrieve the
  /// next page of results when there are more tasks than the MaxResults limit.
  Future<ListExportImageTasksResult> listExportImageTasks({
    List<Filter>? filters,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      0,
      500,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.ListExportImageTasks'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (filters != null) 'Filters': filters,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListExportImageTasksResult.fromJson(jsonResponse.body);
  }

  /// Retrieves a list of all tags for the specified WorkSpaces Applications
  /// resource. You can tag WorkSpaces Applications image builders, images,
  /// fleets, and stacks.
  ///
  /// For more information about tags, see <a
  /// href="https://docs.aws.amazon.com/appstream2/latest/developerguide/tagging-basic.html">Tagging
  /// Your Resources</a> in the <i>Amazon WorkSpaces Applications Administration
  /// Guide</i>.
  ///
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) of the resource.
  Future<ListTagsForResourceResponse> listTagsForResource({
    required String resourceArn,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.ListTagsForResource'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceArn': resourceArn,
      },
    );

    return ListTagsForResourceResponse.fromJson(jsonResponse.body);
  }

  /// Starts an app block builder.
  ///
  /// An app block builder can only be started when it's associated with an app
  /// block.
  ///
  /// Starting an app block builder starts a new instance, which is equivalent
  /// to an elastic fleet instance with application builder assistance
  /// functionality.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [InvalidAccountStatusException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [RequestLimitExceededException].
  /// May throw [ResourceNotAvailableException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the app block builder.
  Future<StartAppBlockBuilderResult> startAppBlockBuilder({
    required String name,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.StartAppBlockBuilder'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
      },
    );

    return StartAppBlockBuilderResult.fromJson(jsonResponse.body);
  }

  /// Starts the specified fleet.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [InvalidAccountStatusException].
  /// May throw [InvalidRoleException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [RequestLimitExceededException].
  /// May throw [ResourceNotAvailableException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the fleet.
  Future<void> startFleet({
    required String name,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.StartFleet'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
      },
    );
  }

  /// Starts the specified image builder.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [IncompatibleImageException].
  /// May throw [InvalidAccountStatusException].
  /// May throw [ResourceNotAvailableException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the image builder.
  ///
  /// Parameter [appstreamAgentVersion] :
  /// The version of the WorkSpaces Applications agent to use for this image
  /// builder. To use the latest version of the WorkSpaces Applications agent,
  /// specify \[LATEST\].
  Future<StartImageBuilderResult> startImageBuilder({
    required String name,
    String? appstreamAgentVersion,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.StartImageBuilder'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
        if (appstreamAgentVersion != null)
          'AppstreamAgentVersion': appstreamAgentVersion,
      },
    );

    return StartImageBuilderResult.fromJson(jsonResponse.body);
  }

  /// Initiates license included applications deployment to an image builder
  /// instance.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [imageBuilderName] :
  /// The name of the target image builder instance.
  ///
  /// Parameter [retryFailedDeployments] :
  /// Whether to retry previously failed license included application
  /// deployments.
  Future<void> startSoftwareDeploymentToImageBuilder({
    required String imageBuilderName,
    bool? retryFailedDeployments,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target':
          'PhotonAdminProxyService.StartSoftwareDeploymentToImageBuilder'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ImageBuilderName': imageBuilderName,
        if (retryFailedDeployments != null)
          'RetryFailedDeployments': retryFailedDeployments,
      },
    );
  }

  /// Stops an app block builder.
  ///
  /// Stopping an app block builder terminates the instance, and the instance
  /// state is not persisted.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the app block builder.
  Future<StopAppBlockBuilderResult> stopAppBlockBuilder({
    required String name,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.StopAppBlockBuilder'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
      },
    );

    return StopAppBlockBuilderResult.fromJson(jsonResponse.body);
  }

  /// Stops the specified fleet.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the fleet.
  Future<void> stopFleet({
    required String name,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.StopFleet'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
      },
    );
  }

  /// Stops the specified image builder.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the image builder.
  Future<StopImageBuilderResult> stopImageBuilder({
    required String name,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.StopImageBuilder'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
      },
    );

    return StopImageBuilderResult.fromJson(jsonResponse.body);
  }

  /// Adds or overwrites one or more tags for the specified WorkSpaces
  /// Applications resource. You can tag WorkSpaces Applications image builders,
  /// images, fleets, and stacks.
  ///
  /// Each tag consists of a key and an optional value. If a resource already
  /// has a tag with the same key, this operation updates its value.
  ///
  /// To list the current tags for your resources, use
  /// <a>ListTagsForResource</a>. To disassociate tags from your resources, use
  /// <a>UntagResource</a>.
  ///
  /// For more information about tags, see <a
  /// href="https://docs.aws.amazon.com/appstream2/latest/developerguide/tagging-basic.html">Tagging
  /// Your Resources</a> in the <i>Amazon WorkSpaces Applications Administration
  /// Guide</i>.
  ///
  /// May throw [InvalidAccountStatusException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) of the resource.
  ///
  /// Parameter [tags] :
  /// The tags to associate. A tag is a key-value pair, and the value is
  /// optional. For example, Environment=Test. If you do not specify a value,
  /// Environment=.
  ///
  /// If you do not specify a value, the value is set to an empty string.
  ///
  /// Generally allowed characters are: letters, numbers, and spaces
  /// representable in UTF-8, and the following special characters:
  ///
  /// _ . : / = + \ - @
  Future<void> tagResource({
    required String resourceArn,
    required Map<String, String> tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.TagResource'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceArn': resourceArn,
        'Tags': tags,
      },
    );
  }

  /// Disassociates one or more specified tags from the specified WorkSpaces
  /// Applications resource.
  ///
  /// To list the current tags for your resources, use
  /// <a>ListTagsForResource</a>.
  ///
  /// For more information about tags, see <a
  /// href="https://docs.aws.amazon.com/appstream2/latest/developerguide/tagging-basic.html">Tagging
  /// Your Resources</a> in the <i>Amazon WorkSpaces Applications Administration
  /// Guide</i>.
  ///
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) of the resource.
  ///
  /// Parameter [tagKeys] :
  /// The tag keys for the tags to disassociate.
  Future<void> untagResource({
    required String resourceArn,
    required List<String> tagKeys,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.UntagResource'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceArn': resourceArn,
        'TagKeys': tagKeys,
      },
    );
  }

  /// Updates an app block builder.
  ///
  /// If the app block builder is in the <code>STARTING</code> or
  /// <code>STOPPING</code> state, you can't update it. If the app block builder
  /// is in the <code>RUNNING</code> state, you can only update the DisplayName
  /// and Description. If the app block builder is in the <code>STOPPED</code>
  /// state, you can update any attribute except the Name.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [InvalidAccountStatusException].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [InvalidRoleException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [RequestLimitExceededException].
  /// May throw [ResourceInUseException].
  /// May throw [ResourceNotAvailableException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The unique name for the app block builder.
  ///
  /// Parameter [accessEndpoints] :
  /// The list of interface VPC endpoint (interface endpoint) objects.
  /// Administrators can connect to the app block builder only through the
  /// specified endpoints.
  ///
  /// Parameter [attributesToDelete] :
  /// The attributes to delete from the app block builder.
  ///
  /// Parameter [description] :
  /// The description of the app block builder.
  ///
  /// Parameter [disableIMDSV1] :
  /// Set to true to disable Instance Metadata Service Version 1 (IMDSv1) and
  /// enforce IMDSv2. Set to false to enable both IMDSv1 and IMDSv2.
  ///
  /// Parameter [displayName] :
  /// The display name of the app block builder.
  ///
  /// Parameter [enableDefaultInternetAccess] :
  /// Enables or disables default internet access for the app block builder.
  ///
  /// Parameter [iamRoleArn] :
  /// The Amazon Resource Name (ARN) of the IAM role to apply to the app block
  /// builder. To assume a role, the app block builder calls the AWS Security
  /// Token Service (STS) <code>AssumeRole</code> API operation and passes the
  /// ARN of the role to use. The operation creates a new session with temporary
  /// credentials. WorkSpaces Applications retrieves the temporary credentials
  /// and creates the <b>appstream_machine_role</b> credential profile on the
  /// instance.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/appstream2/latest/developerguide/using-iam-roles-to-grant-permissions-to-applications-scripts-streaming-instances.html">Using
  /// an IAM Role to Grant Permissions to Applications and Scripts Running on
  /// WorkSpaces Applications Streaming Instances</a> in the <i>Amazon
  /// WorkSpaces Applications Administration Guide</i>.
  ///
  /// Parameter [instanceType] :
  /// The instance type to use when launching the app block builder. The
  /// following instance types are available:
  ///
  /// <ul>
  /// <li>
  /// stream.standard.small
  /// </li>
  /// <li>
  /// stream.standard.medium
  /// </li>
  /// <li>
  /// stream.standard.large
  /// </li>
  /// <li>
  /// stream.standard.xlarge
  /// </li>
  /// <li>
  /// stream.standard.2xlarge
  /// </li>
  /// </ul>
  ///
  /// Parameter [platform] :
  /// The platform of the app block builder.
  ///
  /// <code>WINDOWS_SERVER_2019</code> is the only valid value.
  ///
  /// Parameter [vpcConfig] :
  /// The VPC configuration for the app block builder.
  ///
  /// App block builders require that you specify at least two subnets in
  /// different availability zones.
  Future<UpdateAppBlockBuilderResult> updateAppBlockBuilder({
    required String name,
    List<AccessEndpoint>? accessEndpoints,
    List<AppBlockBuilderAttribute>? attributesToDelete,
    String? description,
    bool? disableIMDSV1,
    String? displayName,
    bool? enableDefaultInternetAccess,
    String? iamRoleArn,
    String? instanceType,
    PlatformType? platform,
    VpcConfig? vpcConfig,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.UpdateAppBlockBuilder'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
        if (accessEndpoints != null) 'AccessEndpoints': accessEndpoints,
        if (attributesToDelete != null)
          'AttributesToDelete': attributesToDelete.map((e) => e.value).toList(),
        if (description != null) 'Description': description,
        if (disableIMDSV1 != null) 'DisableIMDSV1': disableIMDSV1,
        if (displayName != null) 'DisplayName': displayName,
        if (enableDefaultInternetAccess != null)
          'EnableDefaultInternetAccess': enableDefaultInternetAccess,
        if (iamRoleArn != null) 'IamRoleArn': iamRoleArn,
        if (instanceType != null) 'InstanceType': instanceType,
        if (platform != null) 'Platform': platform.value,
        if (vpcConfig != null) 'VpcConfig': vpcConfig,
      },
    );

    return UpdateAppBlockBuilderResult.fromJson(jsonResponse.body);
  }

  /// Updates the specified application.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the application. This name is visible to users when display
  /// name is not specified.
  ///
  /// Parameter [appBlockArn] :
  /// The ARN of the app block.
  ///
  /// Parameter [attributesToDelete] :
  /// The attributes to delete for an application.
  ///
  /// Parameter [description] :
  /// The description of the application.
  ///
  /// Parameter [displayName] :
  /// The display name of the application. This name is visible to users in the
  /// application catalog.
  ///
  /// Parameter [iconS3Location] :
  /// The icon S3 location of the application.
  ///
  /// Parameter [launchParameters] :
  /// The launch parameters of the application.
  ///
  /// Parameter [launchPath] :
  /// The launch path of the application.
  ///
  /// Parameter [workingDirectory] :
  /// The working directory of the application.
  Future<UpdateApplicationResult> updateApplication({
    required String name,
    String? appBlockArn,
    List<ApplicationAttribute>? attributesToDelete,
    String? description,
    String? displayName,
    S3Location? iconS3Location,
    String? launchParameters,
    String? launchPath,
    String? workingDirectory,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.UpdateApplication'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
        if (appBlockArn != null) 'AppBlockArn': appBlockArn,
        if (attributesToDelete != null)
          'AttributesToDelete': attributesToDelete.map((e) => e.value).toList(),
        if (description != null) 'Description': description,
        if (displayName != null) 'DisplayName': displayName,
        if (iconS3Location != null) 'IconS3Location': iconS3Location,
        if (launchParameters != null) 'LaunchParameters': launchParameters,
        if (launchPath != null) 'LaunchPath': launchPath,
        if (workingDirectory != null) 'WorkingDirectory': workingDirectory,
      },
    );

    return UpdateApplicationResult.fromJson(jsonResponse.body);
  }

  /// Updates the specified Directory Config object in WorkSpaces Applications.
  /// This object includes the configuration information required to join fleets
  /// and image builders to Microsoft Active Directory domains.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [IncompatibleImageException].
  /// May throw [InvalidRoleException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceInUseException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [directoryName] :
  /// The name of the Directory Config object.
  ///
  /// Parameter [certificateBasedAuthProperties] :
  /// The certificate-based authentication properties used to authenticate SAML
  /// 2.0 Identity Provider (IdP) user identities to Active Directory
  /// domain-joined streaming instances. Fallback is turned on by default when
  /// certificate-based authentication is <b>Enabled</b> . Fallback allows users
  /// to log in using their AD domain password if certificate-based
  /// authentication is unsuccessful, or to unlock a desktop lock screen.
  /// <b>Enabled_no_directory_login_fallback</b> enables certificate-based
  /// authentication, but does not allow users to log in using their AD domain
  /// password. Users will be disconnected to re-authenticate using
  /// certificates.
  ///
  /// Parameter [organizationalUnitDistinguishedNames] :
  /// The distinguished names of the organizational units for computer accounts.
  ///
  /// Parameter [serviceAccountCredentials] :
  /// The credentials for the service account used by the fleet or image builder
  /// to connect to the directory.
  Future<UpdateDirectoryConfigResult> updateDirectoryConfig({
    required String directoryName,
    CertificateBasedAuthProperties? certificateBasedAuthProperties,
    List<String>? organizationalUnitDistinguishedNames,
    ServiceAccountCredentials? serviceAccountCredentials,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.UpdateDirectoryConfig'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'DirectoryName': directoryName,
        if (certificateBasedAuthProperties != null)
          'CertificateBasedAuthProperties': certificateBasedAuthProperties,
        if (organizationalUnitDistinguishedNames != null)
          'OrganizationalUnitDistinguishedNames':
              organizationalUnitDistinguishedNames,
        if (serviceAccountCredentials != null)
          'ServiceAccountCredentials': serviceAccountCredentials,
      },
    );

    return UpdateDirectoryConfigResult.fromJson(jsonResponse.body);
  }

  /// Updates the specified entitlement.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [EntitlementNotFoundException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the entitlement.
  ///
  /// Parameter [stackName] :
  /// The name of the stack with which the entitlement is associated.
  ///
  /// Parameter [appVisibility] :
  /// Specifies whether all or only selected apps are entitled.
  ///
  /// Parameter [attributes] :
  /// The attributes of the entitlement.
  ///
  /// Parameter [description] :
  /// The description of the entitlement.
  Future<UpdateEntitlementResult> updateEntitlement({
    required String name,
    required String stackName,
    AppVisibility? appVisibility,
    List<EntitlementAttribute>? attributes,
    String? description,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.UpdateEntitlement'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
        'StackName': stackName,
        if (appVisibility != null) 'AppVisibility': appVisibility.value,
        if (attributes != null) 'Attributes': attributes,
        if (description != null) 'Description': description,
      },
    );

    return UpdateEntitlementResult.fromJson(jsonResponse.body);
  }

  /// Updates the specified fleet.
  ///
  /// If the fleet is in the <code>STOPPED</code> state, you can update any
  /// attribute except the fleet name.
  ///
  /// If the fleet is in the <code>RUNNING</code> state, you can update the
  /// following based on the fleet type:
  ///
  /// <ul>
  /// <li>
  /// Always-On and On-Demand fleet types
  ///
  /// You can update the <code>DisplayName</code>, <code>ComputeCapacity</code>,
  /// <code>ImageARN</code>, <code>ImageName</code>,
  /// <code>IdleDisconnectTimeoutInSeconds</code>, and
  /// <code>DisconnectTimeoutInSeconds</code> attributes.
  /// </li>
  /// <li>
  /// Elastic fleet type
  ///
  /// You can update the <code>DisplayName</code>,
  /// <code>IdleDisconnectTimeoutInSeconds</code>,
  /// <code>DisconnectTimeoutInSeconds</code>,
  /// <code>MaxConcurrentSessions</code>, <code>SessionScriptS3Location</code>
  /// and <code>UsbDeviceFilterStrings</code> attributes.
  /// </li>
  /// </ul>
  /// If the fleet is in the <code>STARTING</code> or <code>STOPPED</code>
  /// state, you can't update it.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [IncompatibleImageException].
  /// May throw [InvalidAccountStatusException].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [InvalidRoleException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [RequestLimitExceededException].
  /// May throw [ResourceInUseException].
  /// May throw [ResourceNotAvailableException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [attributesToDelete] :
  /// The fleet attributes to delete.
  ///
  /// Parameter [computeCapacity] :
  /// The desired capacity for the fleet. This is not allowed for Elastic
  /// fleets.
  ///
  /// Parameter [deleteVpcConfig] :
  /// Deletes the VPC association for the specified fleet.
  ///
  /// Parameter [description] :
  /// The description to display.
  ///
  /// Parameter [disableIMDSV1] :
  /// Set to true to disable Instance Metadata Service Version 1 (IMDSv1) and
  /// enforce IMDSv2. Set to false to enable both IMDSv1 and IMDSv2.
  /// <note>
  /// Before disabling IMDSv1, ensure your WorkSpaces Applications images are
  /// running the agent version or managed image update released on or after
  /// January 16, 2024 to support IMDSv2 enforcement.
  /// </note>
  ///
  /// Parameter [disconnectTimeoutInSeconds] :
  /// The amount of time that a streaming session remains active after users
  /// disconnect. If users try to reconnect to the streaming session after a
  /// disconnection or network interruption within this time interval, they are
  /// connected to their previous session. Otherwise, they are connected to a
  /// new session with a new streaming instance.
  ///
  /// Specify a value between 60 and 36000.
  ///
  /// Parameter [displayName] :
  /// The fleet name to display.
  ///
  /// Parameter [domainJoinInfo] :
  /// The name of the directory and organizational unit (OU) to use to join the
  /// fleet to a Microsoft Active Directory domain.
  ///
  /// Parameter [enableDefaultInternetAccess] :
  /// Enables or disables default internet access for the fleet.
  ///
  /// Parameter [iamRoleArn] :
  /// The Amazon Resource Name (ARN) of the IAM role to apply to the fleet. To
  /// assume a role, a fleet instance calls the AWS Security Token Service (STS)
  /// <code>AssumeRole</code> API operation and passes the ARN of the role to
  /// use. The operation creates a new session with temporary credentials.
  /// WorkSpaces Applications retrieves the temporary credentials and creates
  /// the <b>appstream_machine_role</b> credential profile on the instance.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/appstream2/latest/developerguide/using-iam-roles-to-grant-permissions-to-applications-scripts-streaming-instances.html">Using
  /// an IAM Role to Grant Permissions to Applications and Scripts Running on
  /// WorkSpaces Applications Streaming Instances</a> in the <i>Amazon
  /// WorkSpaces Applications Administration Guide</i>.
  ///
  /// Parameter [idleDisconnectTimeoutInSeconds] :
  /// The amount of time that users can be idle (inactive) before they are
  /// disconnected from their streaming session and the
  /// <code>DisconnectTimeoutInSeconds</code> time interval begins. Users are
  /// notified before they are disconnected due to inactivity. If users try to
  /// reconnect to the streaming session before the time interval specified in
  /// <code>DisconnectTimeoutInSeconds</code> elapses, they are connected to
  /// their previous session. Users are considered idle when they stop providing
  /// keyboard or mouse input during their streaming session. File uploads and
  /// downloads, audio in, audio out, and pixels changing do not qualify as user
  /// activity. If users continue to be idle after the time interval in
  /// <code>IdleDisconnectTimeoutInSeconds</code> elapses, they are
  /// disconnected.
  ///
  /// To prevent users from being disconnected due to inactivity, specify a
  /// value of 0. Otherwise, specify a value between 60 and 36000. The default
  /// value is 0.
  /// <note>
  /// If you enable this feature, we recommend that you specify a value that
  /// corresponds exactly to a whole number of minutes (for example, 60, 120,
  /// and 180). If you don't do this, the value is rounded to the nearest
  /// minute. For example, if you specify a value of 70, users are disconnected
  /// after 1 minute of inactivity. If you specify a value that is at the
  /// midpoint between two different minutes, the value is rounded up. For
  /// example, if you specify a value of 90, users are disconnected after 2
  /// minutes of inactivity.
  /// </note>
  ///
  /// Parameter [imageArn] :
  /// The ARN of the public, private, or shared image to use.
  ///
  /// Parameter [imageName] :
  /// The name of the image used to create the fleet.
  ///
  /// Parameter [instanceType] :
  /// The instance type to use when launching fleet instances. The following
  /// instance types are available:
  ///
  /// <ul>
  /// <li>
  /// stream.standard.small
  /// </li>
  /// <li>
  /// stream.standard.medium
  /// </li>
  /// <li>
  /// stream.standard.large
  /// </li>
  /// <li>
  /// stream.standard.xlarge
  /// </li>
  /// <li>
  /// stream.standard.2xlarge
  /// </li>
  /// <li>
  /// stream.compute.large
  /// </li>
  /// <li>
  /// stream.compute.xlarge
  /// </li>
  /// <li>
  /// stream.compute.2xlarge
  /// </li>
  /// <li>
  /// stream.compute.4xlarge
  /// </li>
  /// <li>
  /// stream.compute.8xlarge
  /// </li>
  /// <li>
  /// stream.memory.large
  /// </li>
  /// <li>
  /// stream.memory.xlarge
  /// </li>
  /// <li>
  /// stream.memory.2xlarge
  /// </li>
  /// <li>
  /// stream.memory.4xlarge
  /// </li>
  /// <li>
  /// stream.memory.8xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.large
  /// </li>
  /// <li>
  /// stream.memory.z1d.xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.2xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.3xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.6xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.12xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.2xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.8xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.12xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.16xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.2xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.8xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.16xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.12xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.24xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.2xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.8xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.16xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.12xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.24xlarge
  /// </li>
  /// <li>
  /// stream.graphics.gr6.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.gr6.8xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6f.large
  /// </li>
  /// <li>
  /// stream.graphics.g6f.xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6f.2xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6f.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.gr6f.4xlarge
  /// </li>
  /// </ul>
  /// The following instance types are available for Elastic fleets:
  ///
  /// <ul>
  /// <li>
  /// stream.standard.small
  /// </li>
  /// <li>
  /// stream.standard.medium
  /// </li>
  /// <li>
  /// stream.standard.large
  /// </li>
  /// <li>
  /// stream.standard.xlarge
  /// </li>
  /// <li>
  /// stream.standard.2xlarge
  /// </li>
  /// </ul>
  ///
  /// Parameter [maxConcurrentSessions] :
  /// The maximum number of concurrent sessions for a fleet.
  ///
  /// Parameter [maxSessionsPerInstance] :
  /// The maximum number of user sessions on an instance. This only applies to
  /// multi-session fleets.
  ///
  /// Parameter [maxUserDurationInSeconds] :
  /// The maximum amount of time that a streaming session can remain active, in
  /// seconds. If users are still connected to a streaming instance five minutes
  /// before this limit is reached, they are prompted to save any open documents
  /// before being disconnected. After this time elapses, the instance is
  /// terminated and replaced by a new instance.
  ///
  /// Specify a value between 600 and 432000.
  ///
  /// Parameter [name] :
  /// A unique name for the fleet.
  ///
  /// Parameter [platform] :
  /// The platform of the fleet. WINDOWS_SERVER_2019, AMAZON_LINUX2 and
  /// UBUNTU_PRO_2404 are supported for Elastic fleets.
  ///
  /// Parameter [rootVolumeConfig] :
  /// The updated configuration for the root volume of fleet instances. Note
  /// that volume size cannot be decreased below the image volume size.
  ///
  /// Parameter [sessionScriptS3Location] :
  /// The S3 location of the session scripts configuration zip file. This only
  /// applies to Elastic fleets.
  ///
  /// Parameter [streamView] :
  /// The WorkSpaces Applications view that is displayed to your users when they
  /// stream from the fleet. When <code>APP</code> is specified, only the
  /// windows of applications opened by users display. When <code>DESKTOP</code>
  /// is specified, the standard desktop that is provided by the operating
  /// system displays.
  ///
  /// The default value is <code>APP</code>.
  ///
  /// Parameter [usbDeviceFilterStrings] :
  /// The USB device filter strings that specify which USB devices a user can
  /// redirect to the fleet streaming session, when using the Windows native
  /// client. This is allowed but not required for Elastic fleets.
  ///
  /// Parameter [vpcConfig] :
  /// The VPC configuration for the fleet. This is required for Elastic fleets,
  /// but not required for other fleet types. Elastic fleets require that you
  /// specify at least two subnets in different availability zones.
  Future<UpdateFleetResult> updateFleet({
    List<FleetAttribute>? attributesToDelete,
    ComputeCapacity? computeCapacity,
    bool? deleteVpcConfig,
    String? description,
    bool? disableIMDSV1,
    int? disconnectTimeoutInSeconds,
    String? displayName,
    DomainJoinInfo? domainJoinInfo,
    bool? enableDefaultInternetAccess,
    String? iamRoleArn,
    int? idleDisconnectTimeoutInSeconds,
    String? imageArn,
    String? imageName,
    String? instanceType,
    int? maxConcurrentSessions,
    int? maxSessionsPerInstance,
    int? maxUserDurationInSeconds,
    String? name,
    PlatformType? platform,
    VolumeConfig? rootVolumeConfig,
    S3Location? sessionScriptS3Location,
    StreamView? streamView,
    List<String>? usbDeviceFilterStrings,
    VpcConfig? vpcConfig,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.UpdateFleet'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (attributesToDelete != null)
          'AttributesToDelete': attributesToDelete.map((e) => e.value).toList(),
        if (computeCapacity != null) 'ComputeCapacity': computeCapacity,
        if (deleteVpcConfig != null) 'DeleteVpcConfig': deleteVpcConfig,
        if (description != null) 'Description': description,
        if (disableIMDSV1 != null) 'DisableIMDSV1': disableIMDSV1,
        if (disconnectTimeoutInSeconds != null)
          'DisconnectTimeoutInSeconds': disconnectTimeoutInSeconds,
        if (displayName != null) 'DisplayName': displayName,
        if (domainJoinInfo != null) 'DomainJoinInfo': domainJoinInfo,
        if (enableDefaultInternetAccess != null)
          'EnableDefaultInternetAccess': enableDefaultInternetAccess,
        if (iamRoleArn != null) 'IamRoleArn': iamRoleArn,
        if (idleDisconnectTimeoutInSeconds != null)
          'IdleDisconnectTimeoutInSeconds': idleDisconnectTimeoutInSeconds,
        if (imageArn != null) 'ImageArn': imageArn,
        if (imageName != null) 'ImageName': imageName,
        if (instanceType != null) 'InstanceType': instanceType,
        if (maxConcurrentSessions != null)
          'MaxConcurrentSessions': maxConcurrentSessions,
        if (maxSessionsPerInstance != null)
          'MaxSessionsPerInstance': maxSessionsPerInstance,
        if (maxUserDurationInSeconds != null)
          'MaxUserDurationInSeconds': maxUserDurationInSeconds,
        if (name != null) 'Name': name,
        if (platform != null) 'Platform': platform.value,
        if (rootVolumeConfig != null) 'RootVolumeConfig': rootVolumeConfig,
        if (sessionScriptS3Location != null)
          'SessionScriptS3Location': sessionScriptS3Location,
        if (streamView != null) 'StreamView': streamView.value,
        if (usbDeviceFilterStrings != null)
          'UsbDeviceFilterStrings': usbDeviceFilterStrings,
        if (vpcConfig != null) 'VpcConfig': vpcConfig,
      },
    );

    return UpdateFleetResult.fromJson(jsonResponse.body);
  }

  /// Adds or updates permissions for the specified private image.
  ///
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotAvailableException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [imagePermissions] :
  /// The permissions for the image.
  ///
  /// Parameter [name] :
  /// The name of the private image.
  ///
  /// Parameter [sharedAccountId] :
  /// The 12-digit identifier of the AWS account for which you want add or
  /// update image permissions.
  Future<void> updateImagePermissions({
    required ImagePermissions imagePermissions,
    required String name,
    required String sharedAccountId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.UpdateImagePermissions'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ImagePermissions': imagePermissions,
        'Name': name,
        'SharedAccountId': sharedAccountId,
      },
    );
  }

  /// Updates the specified fields for the specified stack.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [IncompatibleImageException].
  /// May throw [InvalidAccountStatusException].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [InvalidRoleException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceInUseException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the stack.
  ///
  /// Parameter [accessEndpoints] :
  /// The list of interface VPC endpoint (interface endpoint) objects. Users of
  /// the stack can connect to WorkSpaces Applications only through the
  /// specified endpoints.
  ///
  /// Parameter [agentAccessConfig] :
  /// The configuration for agent access on the stack. Specify this to update
  /// agent access settings. To remove agent access, use AttributesToDelete with
  /// the AGENT_ACCESS_CONFIG value.
  ///
  /// Parameter [applicationSettings] :
  /// The persistent application settings for users of a stack. When these
  /// settings are enabled, changes that users make to applications and Windows
  /// settings are automatically saved after each session and applied to the
  /// next session.
  ///
  /// Parameter [attributesToDelete] :
  /// The stack attributes to delete.
  ///
  /// Parameter [deleteStorageConnectors] :
  /// Deletes the storage connectors currently enabled for the stack.
  ///
  /// Parameter [description] :
  /// The description to display.
  ///
  /// Parameter [displayName] :
  /// The stack name to display.
  ///
  /// Parameter [embedHostDomains] :
  /// The domains where WorkSpaces Applications streaming sessions can be
  /// embedded in an iframe. You must approve the domains that you want to host
  /// embedded WorkSpaces Applications streaming sessions.
  ///
  /// Parameter [feedbackURL] :
  /// The URL that users are redirected to after they choose the Send Feedback
  /// link. If no URL is specified, no Send Feedback link is displayed.
  ///
  /// Parameter [redirectURL] :
  /// The URL that users are redirected to after their streaming session ends.
  ///
  /// Parameter [storageConnectors] :
  /// The storage connectors to enable.
  ///
  /// Parameter [streamingExperienceSettings] :
  /// The streaming protocol you want your stack to prefer. This can be UDP or
  /// TCP. Currently, UDP is only supported in the Windows native client.
  ///
  /// Parameter [userSettings] :
  /// The actions that are enabled or disabled for users during their streaming
  /// sessions. By default, these actions are enabled.
  Future<UpdateStackResult> updateStack({
    required String name,
    List<AccessEndpoint>? accessEndpoints,
    AgentAccessConfigForUpdate? agentAccessConfig,
    ApplicationSettings? applicationSettings,
    List<StackAttribute>? attributesToDelete,
    ContentRedirection? contentRedirection,
    bool? deleteStorageConnectors,
    String? description,
    String? displayName,
    List<String>? embedHostDomains,
    String? feedbackURL,
    String? redirectURL,
    List<StorageConnector>? storageConnectors,
    StreamingExperienceSettings? streamingExperienceSettings,
    List<UserSetting>? userSettings,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.UpdateStack'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
        if (accessEndpoints != null) 'AccessEndpoints': accessEndpoints,
        if (agentAccessConfig != null) 'AgentAccessConfig': agentAccessConfig,
        if (applicationSettings != null)
          'ApplicationSettings': applicationSettings,
        if (attributesToDelete != null)
          'AttributesToDelete': attributesToDelete.map((e) => e.value).toList(),
        if (contentRedirection != null)
          'ContentRedirection': contentRedirection,
        if (deleteStorageConnectors != null)
          'DeleteStorageConnectors': deleteStorageConnectors,
        if (description != null) 'Description': description,
        if (displayName != null) 'DisplayName': displayName,
        if (embedHostDomains != null) 'EmbedHostDomains': embedHostDomains,
        if (feedbackURL != null) 'FeedbackURL': feedbackURL,
        if (redirectURL != null) 'RedirectURL': redirectURL,
        if (storageConnectors != null) 'StorageConnectors': storageConnectors,
        if (streamingExperienceSettings != null)
          'StreamingExperienceSettings': streamingExperienceSettings,
        if (userSettings != null) 'UserSettings': userSettings,
      },
    );

    return UpdateStackResult.fromJson(jsonResponse.body);
  }

  /// Updates custom branding that customizes the appearance of the streaming
  /// application catalog page.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [InvalidAccountStatusException].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [LimitExceededException].
  /// May throw [OperationNotPermittedException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [stackName] :
  /// The name of the stack for the theme.
  ///
  /// Parameter [attributesToDelete] :
  /// The attributes to delete.
  ///
  /// Parameter [faviconS3Location] :
  /// The S3 location of the favicon. The favicon enables users to recognize
  /// their application streaming site in a browser full of tabs or bookmarks.
  /// It is displayed at the top of the browser tab for the application
  /// streaming site during users' streaming sessions.
  ///
  /// Parameter [footerLinks] :
  /// The links that are displayed in the footer of the streaming application
  /// catalog page. These links are helpful resources for users, such as the
  /// organization's IT support and product marketing sites.
  ///
  /// Parameter [organizationLogoS3Location] :
  /// The organization logo that appears on the streaming application catalog
  /// page.
  ///
  /// Parameter [state] :
  /// Specifies whether custom branding should be applied to catalog page or
  /// not.
  ///
  /// Parameter [themeStyling] :
  /// The color theme that is applied to website links, text, and buttons. These
  /// colors are also applied as accents in the background for the streaming
  /// application catalog page.
  ///
  /// Parameter [titleText] :
  /// The title that is displayed at the top of the browser tab during users'
  /// application streaming sessions.
  Future<UpdateThemeForStackResult> updateThemeForStack({
    required String stackName,
    List<ThemeAttribute>? attributesToDelete,
    S3Location? faviconS3Location,
    List<ThemeFooterLink>? footerLinks,
    S3Location? organizationLogoS3Location,
    ThemeState? state,
    ThemeStyling? themeStyling,
    String? titleText,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'PhotonAdminProxyService.UpdateThemeForStack'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'StackName': stackName,
        if (attributesToDelete != null)
          'AttributesToDelete': attributesToDelete.map((e) => e.value).toList(),
        if (faviconS3Location != null) 'FaviconS3Location': faviconS3Location,
        if (footerLinks != null) 'FooterLinks': footerLinks,
        if (organizationLogoS3Location != null)
          'OrganizationLogoS3Location': organizationLogoS3Location,
        if (state != null) 'State': state.value,
        if (themeStyling != null) 'ThemeStyling': themeStyling.value,
        if (titleText != null) 'TitleText': titleText,
      },
    );

    return UpdateThemeForStackResult.fromJson(jsonResponse.body);
  }
}

/// @nodoc
class AssociateAppBlockBuilderAppBlockResult {
  /// The list of app block builders associated with app blocks.
  final AppBlockBuilderAppBlockAssociation? appBlockBuilderAppBlockAssociation;

  AssociateAppBlockBuilderAppBlockResult({
    this.appBlockBuilderAppBlockAssociation,
  });

  factory AssociateAppBlockBuilderAppBlockResult.fromJson(
      Map<String, dynamic> json) {
    return AssociateAppBlockBuilderAppBlockResult(
      appBlockBuilderAppBlockAssociation:
          json['AppBlockBuilderAppBlockAssociation'] != null
              ? AppBlockBuilderAppBlockAssociation.fromJson(
                  json['AppBlockBuilderAppBlockAssociation']
                      as Map<String, dynamic>)
              : null,
    );
  }

  Map<String, dynamic> toJson() {
    final appBlockBuilderAppBlockAssociation =
        this.appBlockBuilderAppBlockAssociation;
    return {
      if (appBlockBuilderAppBlockAssociation != null)
        'AppBlockBuilderAppBlockAssociation':
            appBlockBuilderAppBlockAssociation,
    };
  }
}

/// @nodoc
class AssociateApplicationFleetResult {
  /// If fleet name is specified, this returns the list of applications that are
  /// associated to it. If application ARN is specified, this returns the list of
  /// fleets to which it is associated.
  final ApplicationFleetAssociation? applicationFleetAssociation;

  AssociateApplicationFleetResult({
    this.applicationFleetAssociation,
  });

  factory AssociateApplicationFleetResult.fromJson(Map<String, dynamic> json) {
    return AssociateApplicationFleetResult(
      applicationFleetAssociation: json['ApplicationFleetAssociation'] != null
          ? ApplicationFleetAssociation.fromJson(
              json['ApplicationFleetAssociation'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final applicationFleetAssociation = this.applicationFleetAssociation;
    return {
      if (applicationFleetAssociation != null)
        'ApplicationFleetAssociation': applicationFleetAssociation,
    };
  }
}

/// @nodoc
class AssociateApplicationToEntitlementResult {
  AssociateApplicationToEntitlementResult();

  factory AssociateApplicationToEntitlementResult.fromJson(
      Map<String, dynamic> _) {
    return AssociateApplicationToEntitlementResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class AssociateFleetResult {
  AssociateFleetResult();

  factory AssociateFleetResult.fromJson(Map<String, dynamic> _) {
    return AssociateFleetResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class AssociateSoftwareToImageBuilderResult {
  AssociateSoftwareToImageBuilderResult();

  factory AssociateSoftwareToImageBuilderResult.fromJson(
      Map<String, dynamic> _) {
    return AssociateSoftwareToImageBuilderResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class BatchAssociateUserStackResult {
  /// The list of UserStackAssociationError objects.
  final List<UserStackAssociationError>? errors;

  BatchAssociateUserStackResult({
    this.errors,
  });

  factory BatchAssociateUserStackResult.fromJson(Map<String, dynamic> json) {
    return BatchAssociateUserStackResult(
      errors: (json['errors'] as List?)
          ?.nonNulls
          .map((e) =>
              UserStackAssociationError.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final errors = this.errors;
    return {
      if (errors != null) 'errors': errors,
    };
  }
}

/// @nodoc
class BatchDisassociateUserStackResult {
  /// The list of UserStackAssociationError objects.
  final List<UserStackAssociationError>? errors;

  BatchDisassociateUserStackResult({
    this.errors,
  });

  factory BatchDisassociateUserStackResult.fromJson(Map<String, dynamic> json) {
    return BatchDisassociateUserStackResult(
      errors: (json['errors'] as List?)
          ?.nonNulls
          .map((e) =>
              UserStackAssociationError.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final errors = this.errors;
    return {
      if (errors != null) 'errors': errors,
    };
  }
}

/// @nodoc
class CopyImageResponse {
  /// The name of the destination image.
  final String? destinationImageName;

  CopyImageResponse({
    this.destinationImageName,
  });

  factory CopyImageResponse.fromJson(Map<String, dynamic> json) {
    return CopyImageResponse(
      destinationImageName: json['DestinationImageName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final destinationImageName = this.destinationImageName;
    return {
      if (destinationImageName != null)
        'DestinationImageName': destinationImageName,
    };
  }
}

/// @nodoc
class CreateAppBlockResult {
  /// The app block.
  final AppBlock? appBlock;

  CreateAppBlockResult({
    this.appBlock,
  });

  factory CreateAppBlockResult.fromJson(Map<String, dynamic> json) {
    return CreateAppBlockResult(
      appBlock: json['AppBlock'] != null
          ? AppBlock.fromJson(json['AppBlock'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final appBlock = this.appBlock;
    return {
      if (appBlock != null) 'AppBlock': appBlock,
    };
  }
}

/// @nodoc
class CreateAppBlockBuilderResult {
  final AppBlockBuilder? appBlockBuilder;

  CreateAppBlockBuilderResult({
    this.appBlockBuilder,
  });

  factory CreateAppBlockBuilderResult.fromJson(Map<String, dynamic> json) {
    return CreateAppBlockBuilderResult(
      appBlockBuilder: json['AppBlockBuilder'] != null
          ? AppBlockBuilder.fromJson(
              json['AppBlockBuilder'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final appBlockBuilder = this.appBlockBuilder;
    return {
      if (appBlockBuilder != null) 'AppBlockBuilder': appBlockBuilder,
    };
  }
}

/// @nodoc
class CreateAppBlockBuilderStreamingURLResult {
  /// The elapsed time, in seconds after the Unix epoch, when this URL expires.
  final DateTime? expires;

  /// The URL to start the streaming session.
  final String? streamingURL;

  CreateAppBlockBuilderStreamingURLResult({
    this.expires,
    this.streamingURL,
  });

  factory CreateAppBlockBuilderStreamingURLResult.fromJson(
      Map<String, dynamic> json) {
    return CreateAppBlockBuilderStreamingURLResult(
      expires: timeStampFromJson(json['Expires']),
      streamingURL: json['StreamingURL'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final expires = this.expires;
    final streamingURL = this.streamingURL;
    return {
      if (expires != null) 'Expires': unixTimestampToJson(expires),
      if (streamingURL != null) 'StreamingURL': streamingURL,
    };
  }
}

/// @nodoc
class CreateApplicationResult {
  final Application? application;

  CreateApplicationResult({
    this.application,
  });

  factory CreateApplicationResult.fromJson(Map<String, dynamic> json) {
    return CreateApplicationResult(
      application: json['Application'] != null
          ? Application.fromJson(json['Application'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final application = this.application;
    return {
      if (application != null) 'Application': application,
    };
  }
}

/// @nodoc
class CreateDirectoryConfigResult {
  /// Information about the directory configuration.
  final DirectoryConfig? directoryConfig;

  CreateDirectoryConfigResult({
    this.directoryConfig,
  });

  factory CreateDirectoryConfigResult.fromJson(Map<String, dynamic> json) {
    return CreateDirectoryConfigResult(
      directoryConfig: json['DirectoryConfig'] != null
          ? DirectoryConfig.fromJson(
              json['DirectoryConfig'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final directoryConfig = this.directoryConfig;
    return {
      if (directoryConfig != null) 'DirectoryConfig': directoryConfig,
    };
  }
}

/// @nodoc
class CreateEntitlementResult {
  /// The entitlement.
  final Entitlement? entitlement;

  CreateEntitlementResult({
    this.entitlement,
  });

  factory CreateEntitlementResult.fromJson(Map<String, dynamic> json) {
    return CreateEntitlementResult(
      entitlement: json['Entitlement'] != null
          ? Entitlement.fromJson(json['Entitlement'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final entitlement = this.entitlement;
    return {
      if (entitlement != null) 'Entitlement': entitlement,
    };
  }
}

/// @nodoc
class CreateExportImageTaskResult {
  /// Information about the export image task that was created, including the task
  /// ID and initial state.
  final ExportImageTask? exportImageTask;

  CreateExportImageTaskResult({
    this.exportImageTask,
  });

  factory CreateExportImageTaskResult.fromJson(Map<String, dynamic> json) {
    return CreateExportImageTaskResult(
      exportImageTask: json['ExportImageTask'] != null
          ? ExportImageTask.fromJson(
              json['ExportImageTask'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final exportImageTask = this.exportImageTask;
    return {
      if (exportImageTask != null) 'ExportImageTask': exportImageTask,
    };
  }
}

/// @nodoc
class CreateFleetResult {
  /// Information about the fleet.
  final Fleet? fleet;

  CreateFleetResult({
    this.fleet,
  });

  factory CreateFleetResult.fromJson(Map<String, dynamic> json) {
    return CreateFleetResult(
      fleet: json['Fleet'] != null
          ? Fleet.fromJson(json['Fleet'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final fleet = this.fleet;
    return {
      if (fleet != null) 'Fleet': fleet,
    };
  }
}

/// @nodoc
class CreateImageBuilderResult {
  /// Information about the image builder.
  final ImageBuilder? imageBuilder;

  CreateImageBuilderResult({
    this.imageBuilder,
  });

  factory CreateImageBuilderResult.fromJson(Map<String, dynamic> json) {
    return CreateImageBuilderResult(
      imageBuilder: json['ImageBuilder'] != null
          ? ImageBuilder.fromJson(json['ImageBuilder'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final imageBuilder = this.imageBuilder;
    return {
      if (imageBuilder != null) 'ImageBuilder': imageBuilder,
    };
  }
}

/// @nodoc
class CreateImageBuilderStreamingURLResult {
  /// The elapsed time, in seconds after the Unix epoch, when this URL expires.
  final DateTime? expires;

  /// The URL to start the WorkSpaces Applications streaming session.
  final String? streamingURL;

  CreateImageBuilderStreamingURLResult({
    this.expires,
    this.streamingURL,
  });

  factory CreateImageBuilderStreamingURLResult.fromJson(
      Map<String, dynamic> json) {
    return CreateImageBuilderStreamingURLResult(
      expires: timeStampFromJson(json['Expires']),
      streamingURL: json['StreamingURL'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final expires = this.expires;
    final streamingURL = this.streamingURL;
    return {
      if (expires != null) 'Expires': unixTimestampToJson(expires),
      if (streamingURL != null) 'StreamingURL': streamingURL,
    };
  }
}

/// @nodoc
class CreateImportedImageResult {
  final Image? image;

  CreateImportedImageResult({
    this.image,
  });

  factory CreateImportedImageResult.fromJson(Map<String, dynamic> json) {
    return CreateImportedImageResult(
      image: json['Image'] != null
          ? Image.fromJson(json['Image'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final image = this.image;
    return {
      if (image != null) 'Image': image,
    };
  }
}

/// @nodoc
class CreateStackResult {
  /// Information about the stack.
  final Stack? stack;

  CreateStackResult({
    this.stack,
  });

  factory CreateStackResult.fromJson(Map<String, dynamic> json) {
    return CreateStackResult(
      stack: json['Stack'] != null
          ? Stack.fromJson(json['Stack'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final stack = this.stack;
    return {
      if (stack != null) 'Stack': stack,
    };
  }
}

/// @nodoc
class CreateStreamingURLResult {
  /// The elapsed time, in seconds after the Unix epoch, when this URL expires.
  final DateTime? expires;

  /// The URL to start the WorkSpaces Applications streaming session.
  final String? streamingURL;

  CreateStreamingURLResult({
    this.expires,
    this.streamingURL,
  });

  factory CreateStreamingURLResult.fromJson(Map<String, dynamic> json) {
    return CreateStreamingURLResult(
      expires: timeStampFromJson(json['Expires']),
      streamingURL: json['StreamingURL'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final expires = this.expires;
    final streamingURL = this.streamingURL;
    return {
      if (expires != null) 'Expires': unixTimestampToJson(expires),
      if (streamingURL != null) 'StreamingURL': streamingURL,
    };
  }
}

/// @nodoc
class CreateThemeForStackResult {
  /// The theme object that contains the metadata of the custom branding.
  final Theme? theme;

  CreateThemeForStackResult({
    this.theme,
  });

  factory CreateThemeForStackResult.fromJson(Map<String, dynamic> json) {
    return CreateThemeForStackResult(
      theme: json['Theme'] != null
          ? Theme.fromJson(json['Theme'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final theme = this.theme;
    return {
      if (theme != null) 'Theme': theme,
    };
  }
}

/// @nodoc
class CreateUpdatedImageResult {
  /// Indicates whether a new image can be created.
  final bool? canUpdateImage;
  final Image? image;

  CreateUpdatedImageResult({
    this.canUpdateImage,
    this.image,
  });

  factory CreateUpdatedImageResult.fromJson(Map<String, dynamic> json) {
    return CreateUpdatedImageResult(
      canUpdateImage: json['canUpdateImage'] as bool?,
      image: json['image'] != null
          ? Image.fromJson(json['image'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final canUpdateImage = this.canUpdateImage;
    final image = this.image;
    return {
      if (canUpdateImage != null) 'canUpdateImage': canUpdateImage,
      if (image != null) 'image': image,
    };
  }
}

/// @nodoc
class CreateUsageReportSubscriptionResult {
  /// The Amazon S3 bucket where generated reports are stored.
  ///
  /// If you enabled on-instance session scripts and Amazon S3 logging for your
  /// session script configuration, WorkSpaces Applications created an S3 bucket
  /// to store the script output. The bucket is unique to your account and Region.
  /// When you enable usage reporting in this case, WorkSpaces Applications uses
  /// the same bucket to store your usage reports. If you haven't already enabled
  /// on-instance session scripts, when you enable usage reports, WorkSpaces
  /// Applications creates a new S3 bucket.
  final String? s3BucketName;

  /// The schedule for generating usage reports.
  final UsageReportSchedule? schedule;

  CreateUsageReportSubscriptionResult({
    this.s3BucketName,
    this.schedule,
  });

  factory CreateUsageReportSubscriptionResult.fromJson(
      Map<String, dynamic> json) {
    return CreateUsageReportSubscriptionResult(
      s3BucketName: json['S3BucketName'] as String?,
      schedule:
          (json['Schedule'] as String?)?.let(UsageReportSchedule.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final s3BucketName = this.s3BucketName;
    final schedule = this.schedule;
    return {
      if (s3BucketName != null) 'S3BucketName': s3BucketName,
      if (schedule != null) 'Schedule': schedule.value,
    };
  }
}

/// @nodoc
class CreateUserResult {
  CreateUserResult();

  factory CreateUserResult.fromJson(Map<String, dynamic> _) {
    return CreateUserResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteAppBlockResult {
  DeleteAppBlockResult();

  factory DeleteAppBlockResult.fromJson(Map<String, dynamic> _) {
    return DeleteAppBlockResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteAppBlockBuilderResult {
  DeleteAppBlockBuilderResult();

  factory DeleteAppBlockBuilderResult.fromJson(Map<String, dynamic> _) {
    return DeleteAppBlockBuilderResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteApplicationResult {
  DeleteApplicationResult();

  factory DeleteApplicationResult.fromJson(Map<String, dynamic> _) {
    return DeleteApplicationResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteDirectoryConfigResult {
  DeleteDirectoryConfigResult();

  factory DeleteDirectoryConfigResult.fromJson(Map<String, dynamic> _) {
    return DeleteDirectoryConfigResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteEntitlementResult {
  DeleteEntitlementResult();

  factory DeleteEntitlementResult.fromJson(Map<String, dynamic> _) {
    return DeleteEntitlementResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteFleetResult {
  DeleteFleetResult();

  factory DeleteFleetResult.fromJson(Map<String, dynamic> _) {
    return DeleteFleetResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteImageResult {
  /// Information about the image.
  final Image? image;

  DeleteImageResult({
    this.image,
  });

  factory DeleteImageResult.fromJson(Map<String, dynamic> json) {
    return DeleteImageResult(
      image: json['Image'] != null
          ? Image.fromJson(json['Image'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final image = this.image;
    return {
      if (image != null) 'Image': image,
    };
  }
}

/// @nodoc
class DeleteImageBuilderResult {
  /// Information about the image builder.
  final ImageBuilder? imageBuilder;

  DeleteImageBuilderResult({
    this.imageBuilder,
  });

  factory DeleteImageBuilderResult.fromJson(Map<String, dynamic> json) {
    return DeleteImageBuilderResult(
      imageBuilder: json['ImageBuilder'] != null
          ? ImageBuilder.fromJson(json['ImageBuilder'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final imageBuilder = this.imageBuilder;
    return {
      if (imageBuilder != null) 'ImageBuilder': imageBuilder,
    };
  }
}

/// @nodoc
class DeleteImagePermissionsResult {
  DeleteImagePermissionsResult();

  factory DeleteImagePermissionsResult.fromJson(Map<String, dynamic> _) {
    return DeleteImagePermissionsResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteStackResult {
  DeleteStackResult();

  factory DeleteStackResult.fromJson(Map<String, dynamic> _) {
    return DeleteStackResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteThemeForStackResult {
  DeleteThemeForStackResult();

  factory DeleteThemeForStackResult.fromJson(Map<String, dynamic> _) {
    return DeleteThemeForStackResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteUsageReportSubscriptionResult {
  DeleteUsageReportSubscriptionResult();

  factory DeleteUsageReportSubscriptionResult.fromJson(Map<String, dynamic> _) {
    return DeleteUsageReportSubscriptionResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteUserResult {
  DeleteUserResult();

  factory DeleteUserResult.fromJson(Map<String, dynamic> _) {
    return DeleteUserResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DescribeAppBlockBuilderAppBlockAssociationsResult {
  /// This list of app block builders associated with app blocks.
  final List<AppBlockBuilderAppBlockAssociation>?
      appBlockBuilderAppBlockAssociations;

  /// The pagination token used to retrieve the next page of results for this
  /// operation.
  final String? nextToken;

  DescribeAppBlockBuilderAppBlockAssociationsResult({
    this.appBlockBuilderAppBlockAssociations,
    this.nextToken,
  });

  factory DescribeAppBlockBuilderAppBlockAssociationsResult.fromJson(
      Map<String, dynamic> json) {
    return DescribeAppBlockBuilderAppBlockAssociationsResult(
      appBlockBuilderAppBlockAssociations:
          (json['AppBlockBuilderAppBlockAssociations'] as List?)
              ?.nonNulls
              .map((e) => AppBlockBuilderAppBlockAssociation.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appBlockBuilderAppBlockAssociations =
        this.appBlockBuilderAppBlockAssociations;
    final nextToken = this.nextToken;
    return {
      if (appBlockBuilderAppBlockAssociations != null)
        'AppBlockBuilderAppBlockAssociations':
            appBlockBuilderAppBlockAssociations,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeAppBlockBuildersResult {
  /// The list that describes one or more app block builders.
  final List<AppBlockBuilder>? appBlockBuilders;

  /// The pagination token used to retrieve the next page of results for this
  /// operation.
  final String? nextToken;

  DescribeAppBlockBuildersResult({
    this.appBlockBuilders,
    this.nextToken,
  });

  factory DescribeAppBlockBuildersResult.fromJson(Map<String, dynamic> json) {
    return DescribeAppBlockBuildersResult(
      appBlockBuilders: (json['AppBlockBuilders'] as List?)
          ?.nonNulls
          .map((e) => AppBlockBuilder.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appBlockBuilders = this.appBlockBuilders;
    final nextToken = this.nextToken;
    return {
      if (appBlockBuilders != null) 'AppBlockBuilders': appBlockBuilders,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeAppBlocksResult {
  /// The app blocks in the list.
  final List<AppBlock>? appBlocks;

  /// The pagination token used to retrieve the next page of results for this
  /// operation.
  final String? nextToken;

  DescribeAppBlocksResult({
    this.appBlocks,
    this.nextToken,
  });

  factory DescribeAppBlocksResult.fromJson(Map<String, dynamic> json) {
    return DescribeAppBlocksResult(
      appBlocks: (json['AppBlocks'] as List?)
          ?.nonNulls
          .map((e) => AppBlock.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appBlocks = this.appBlocks;
    final nextToken = this.nextToken;
    return {
      if (appBlocks != null) 'AppBlocks': appBlocks,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeApplicationFleetAssociationsResult {
  /// The application fleet associations in the list.
  final List<ApplicationFleetAssociation>? applicationFleetAssociations;

  /// The pagination token used to retrieve the next page of results for this
  /// operation.
  final String? nextToken;

  DescribeApplicationFleetAssociationsResult({
    this.applicationFleetAssociations,
    this.nextToken,
  });

  factory DescribeApplicationFleetAssociationsResult.fromJson(
      Map<String, dynamic> json) {
    return DescribeApplicationFleetAssociationsResult(
      applicationFleetAssociations: (json['ApplicationFleetAssociations']
              as List?)
          ?.nonNulls
          .map((e) =>
              ApplicationFleetAssociation.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final applicationFleetAssociations = this.applicationFleetAssociations;
    final nextToken = this.nextToken;
    return {
      if (applicationFleetAssociations != null)
        'ApplicationFleetAssociations': applicationFleetAssociations,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeApplicationsResult {
  /// The applications in the list.
  final List<Application>? applications;

  /// The pagination token used to retrieve the next page of results for this
  /// operation.
  final String? nextToken;

  DescribeApplicationsResult({
    this.applications,
    this.nextToken,
  });

  factory DescribeApplicationsResult.fromJson(Map<String, dynamic> json) {
    return DescribeApplicationsResult(
      applications: (json['Applications'] as List?)
          ?.nonNulls
          .map((e) => Application.fromJson(e as Map<String, dynamic>))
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
class DescribeAppLicenseUsageResult {
  /// Collection of license usage records.
  final List<AdminAppLicenseUsageRecord>? appLicenseUsages;

  /// Token for pagination of results.
  final String? nextToken;

  DescribeAppLicenseUsageResult({
    this.appLicenseUsages,
    this.nextToken,
  });

  factory DescribeAppLicenseUsageResult.fromJson(Map<String, dynamic> json) {
    return DescribeAppLicenseUsageResult(
      appLicenseUsages: (json['AppLicenseUsages'] as List?)
          ?.nonNulls
          .map((e) =>
              AdminAppLicenseUsageRecord.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appLicenseUsages = this.appLicenseUsages;
    final nextToken = this.nextToken;
    return {
      if (appLicenseUsages != null) 'AppLicenseUsages': appLicenseUsages,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeDirectoryConfigsResult {
  /// Information about the directory configurations. Note that although the
  /// response syntax in this topic includes the account password, this password
  /// is not returned in the actual response.
  final List<DirectoryConfig>? directoryConfigs;

  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If there are no more pages, this value is null.
  final String? nextToken;

  DescribeDirectoryConfigsResult({
    this.directoryConfigs,
    this.nextToken,
  });

  factory DescribeDirectoryConfigsResult.fromJson(Map<String, dynamic> json) {
    return DescribeDirectoryConfigsResult(
      directoryConfigs: (json['DirectoryConfigs'] as List?)
          ?.nonNulls
          .map((e) => DirectoryConfig.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final directoryConfigs = this.directoryConfigs;
    final nextToken = this.nextToken;
    return {
      if (directoryConfigs != null) 'DirectoryConfigs': directoryConfigs,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeEntitlementsResult {
  /// The entitlements.
  final List<Entitlement>? entitlements;

  /// The pagination token used to retrieve the next page of results for this
  /// operation.
  final String? nextToken;

  DescribeEntitlementsResult({
    this.entitlements,
    this.nextToken,
  });

  factory DescribeEntitlementsResult.fromJson(Map<String, dynamic> json) {
    return DescribeEntitlementsResult(
      entitlements: (json['Entitlements'] as List?)
          ?.nonNulls
          .map((e) => Entitlement.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final entitlements = this.entitlements;
    final nextToken = this.nextToken;
    return {
      if (entitlements != null) 'Entitlements': entitlements,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeFleetsResult {
  /// Information about the fleets.
  final List<Fleet>? fleets;

  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If there are no more pages, this value is null.
  final String? nextToken;

  DescribeFleetsResult({
    this.fleets,
    this.nextToken,
  });

  factory DescribeFleetsResult.fromJson(Map<String, dynamic> json) {
    return DescribeFleetsResult(
      fleets: (json['Fleets'] as List?)
          ?.nonNulls
          .map((e) => Fleet.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final fleets = this.fleets;
    final nextToken = this.nextToken;
    return {
      if (fleets != null) 'Fleets': fleets,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeImageBuildersResult {
  /// Information about the image builders.
  final List<ImageBuilder>? imageBuilders;

  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If there are no more pages, this value is null.
  final String? nextToken;

  DescribeImageBuildersResult({
    this.imageBuilders,
    this.nextToken,
  });

  factory DescribeImageBuildersResult.fromJson(Map<String, dynamic> json) {
    return DescribeImageBuildersResult(
      imageBuilders: (json['ImageBuilders'] as List?)
          ?.nonNulls
          .map((e) => ImageBuilder.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final imageBuilders = this.imageBuilders;
    final nextToken = this.nextToken;
    return {
      if (imageBuilders != null) 'ImageBuilders': imageBuilders,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeImagePermissionsResult {
  /// The name of the private image.
  final String? name;

  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If there are no more pages, this value is null.
  final String? nextToken;

  /// The permissions for a private image that you own.
  final List<SharedImagePermissions>? sharedImagePermissionsList;

  DescribeImagePermissionsResult({
    this.name,
    this.nextToken,
    this.sharedImagePermissionsList,
  });

  factory DescribeImagePermissionsResult.fromJson(Map<String, dynamic> json) {
    return DescribeImagePermissionsResult(
      name: json['Name'] as String?,
      nextToken: json['NextToken'] as String?,
      sharedImagePermissionsList: (json['SharedImagePermissionsList'] as List?)
          ?.nonNulls
          .map(
              (e) => SharedImagePermissions.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final nextToken = this.nextToken;
    final sharedImagePermissionsList = this.sharedImagePermissionsList;
    return {
      if (name != null) 'Name': name,
      if (nextToken != null) 'NextToken': nextToken,
      if (sharedImagePermissionsList != null)
        'SharedImagePermissionsList': sharedImagePermissionsList,
    };
  }
}

/// @nodoc
class DescribeImagesResult {
  /// Information about the images.
  final List<Image>? images;

  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If there are no more pages, this value is null.
  final String? nextToken;

  DescribeImagesResult({
    this.images,
    this.nextToken,
  });

  factory DescribeImagesResult.fromJson(Map<String, dynamic> json) {
    return DescribeImagesResult(
      images: (json['Images'] as List?)
          ?.nonNulls
          .map((e) => Image.fromJson(e as Map<String, dynamic>))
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
class DescribeSessionsResult {
  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If there are no more pages, this value is null.
  final String? nextToken;

  /// Information about the streaming sessions.
  final List<Session>? sessions;

  DescribeSessionsResult({
    this.nextToken,
    this.sessions,
  });

  factory DescribeSessionsResult.fromJson(Map<String, dynamic> json) {
    return DescribeSessionsResult(
      nextToken: json['NextToken'] as String?,
      sessions: (json['Sessions'] as List?)
          ?.nonNulls
          .map((e) => Session.fromJson(e as Map<String, dynamic>))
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
class DescribeSoftwareAssociationsResult {
  /// The ARN of the resource to describe software associations.
  final String? associatedResource;

  /// The pagination token to use to retrieve the next page of results for this
  /// operation.
  final String? nextToken;

  /// Collection of license included applications association details including:
  ///
  /// <ul>
  /// <li>
  /// License included application name and version information
  /// </li>
  /// <li>
  /// Deployment status (SoftwareDeploymentStatus enum)
  /// </li>
  /// <li>
  /// Error details for failed deployments
  /// </li>
  /// <li>
  /// Association timestamps
  /// </li>
  /// </ul>
  final List<SoftwareAssociations>? softwareAssociations;

  DescribeSoftwareAssociationsResult({
    this.associatedResource,
    this.nextToken,
    this.softwareAssociations,
  });

  factory DescribeSoftwareAssociationsResult.fromJson(
      Map<String, dynamic> json) {
    return DescribeSoftwareAssociationsResult(
      associatedResource: json['AssociatedResource'] as String?,
      nextToken: json['NextToken'] as String?,
      softwareAssociations: (json['SoftwareAssociations'] as List?)
          ?.nonNulls
          .map((e) => SoftwareAssociations.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final associatedResource = this.associatedResource;
    final nextToken = this.nextToken;
    final softwareAssociations = this.softwareAssociations;
    return {
      if (associatedResource != null) 'AssociatedResource': associatedResource,
      if (nextToken != null) 'NextToken': nextToken,
      if (softwareAssociations != null)
        'SoftwareAssociations': softwareAssociations,
    };
  }
}

/// @nodoc
class DescribeStacksResult {
  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If there are no more pages, this value is null.
  final String? nextToken;

  /// Information about the stacks.
  final List<Stack>? stacks;

  DescribeStacksResult({
    this.nextToken,
    this.stacks,
  });

  factory DescribeStacksResult.fromJson(Map<String, dynamic> json) {
    return DescribeStacksResult(
      nextToken: json['NextToken'] as String?,
      stacks: (json['Stacks'] as List?)
          ?.nonNulls
          .map((e) => Stack.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final stacks = this.stacks;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (stacks != null) 'Stacks': stacks,
    };
  }
}

/// @nodoc
class DescribeThemeForStackResult {
  /// The theme object that contains the metadata of the custom branding.
  final Theme? theme;

  DescribeThemeForStackResult({
    this.theme,
  });

  factory DescribeThemeForStackResult.fromJson(Map<String, dynamic> json) {
    return DescribeThemeForStackResult(
      theme: json['Theme'] != null
          ? Theme.fromJson(json['Theme'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final theme = this.theme;
    return {
      if (theme != null) 'Theme': theme,
    };
  }
}

/// @nodoc
class DescribeUsageReportSubscriptionsResult {
  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If there are no more pages, this value is null.
  final String? nextToken;

  /// Information about the usage report subscription.
  final List<UsageReportSubscription>? usageReportSubscriptions;

  DescribeUsageReportSubscriptionsResult({
    this.nextToken,
    this.usageReportSubscriptions,
  });

  factory DescribeUsageReportSubscriptionsResult.fromJson(
      Map<String, dynamic> json) {
    return DescribeUsageReportSubscriptionsResult(
      nextToken: json['NextToken'] as String?,
      usageReportSubscriptions: (json['UsageReportSubscriptions'] as List?)
          ?.nonNulls
          .map((e) =>
              UsageReportSubscription.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final usageReportSubscriptions = this.usageReportSubscriptions;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (usageReportSubscriptions != null)
        'UsageReportSubscriptions': usageReportSubscriptions,
    };
  }
}

/// @nodoc
class DescribeUsersResult {
  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If there are no more pages, this value is null.
  final String? nextToken;

  /// Information about users in the user pool.
  final List<User>? users;

  DescribeUsersResult({
    this.nextToken,
    this.users,
  });

  factory DescribeUsersResult.fromJson(Map<String, dynamic> json) {
    return DescribeUsersResult(
      nextToken: json['NextToken'] as String?,
      users: (json['Users'] as List?)
          ?.nonNulls
          .map((e) => User.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final users = this.users;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (users != null) 'Users': users,
    };
  }
}

/// @nodoc
class DescribeUserStackAssociationsResult {
  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If there are no more pages, this value is null.
  final String? nextToken;

  /// The UserStackAssociation objects.
  final List<UserStackAssociation>? userStackAssociations;

  DescribeUserStackAssociationsResult({
    this.nextToken,
    this.userStackAssociations,
  });

  factory DescribeUserStackAssociationsResult.fromJson(
      Map<String, dynamic> json) {
    return DescribeUserStackAssociationsResult(
      nextToken: json['NextToken'] as String?,
      userStackAssociations: (json['UserStackAssociations'] as List?)
          ?.nonNulls
          .map((e) => UserStackAssociation.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final userStackAssociations = this.userStackAssociations;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (userStackAssociations != null)
        'UserStackAssociations': userStackAssociations,
    };
  }
}

/// @nodoc
class DisableUserResult {
  DisableUserResult();

  factory DisableUserResult.fromJson(Map<String, dynamic> _) {
    return DisableUserResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DisassociateAppBlockBuilderAppBlockResult {
  DisassociateAppBlockBuilderAppBlockResult();

  factory DisassociateAppBlockBuilderAppBlockResult.fromJson(
      Map<String, dynamic> _) {
    return DisassociateAppBlockBuilderAppBlockResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DisassociateApplicationFleetResult {
  DisassociateApplicationFleetResult();

  factory DisassociateApplicationFleetResult.fromJson(Map<String, dynamic> _) {
    return DisassociateApplicationFleetResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DisassociateApplicationFromEntitlementResult {
  DisassociateApplicationFromEntitlementResult();

  factory DisassociateApplicationFromEntitlementResult.fromJson(
      Map<String, dynamic> _) {
    return DisassociateApplicationFromEntitlementResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DisassociateFleetResult {
  DisassociateFleetResult();

  factory DisassociateFleetResult.fromJson(Map<String, dynamic> _) {
    return DisassociateFleetResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DisassociateSoftwareFromImageBuilderResult {
  DisassociateSoftwareFromImageBuilderResult();

  factory DisassociateSoftwareFromImageBuilderResult.fromJson(
      Map<String, dynamic> _) {
    return DisassociateSoftwareFromImageBuilderResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DrainSessionInstanceResult {
  DrainSessionInstanceResult();

  factory DrainSessionInstanceResult.fromJson(Map<String, dynamic> _) {
    return DrainSessionInstanceResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class EnableUserResult {
  EnableUserResult();

  factory EnableUserResult.fromJson(Map<String, dynamic> _) {
    return EnableUserResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class ExpireSessionResult {
  ExpireSessionResult();

  factory ExpireSessionResult.fromJson(Map<String, dynamic> _) {
    return ExpireSessionResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class GetExportImageTaskResult {
  /// Information about the export image task, including its current state,
  /// created date, and any error details.
  final ExportImageTask? exportImageTask;

  GetExportImageTaskResult({
    this.exportImageTask,
  });

  factory GetExportImageTaskResult.fromJson(Map<String, dynamic> json) {
    return GetExportImageTaskResult(
      exportImageTask: json['ExportImageTask'] != null
          ? ExportImageTask.fromJson(
              json['ExportImageTask'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final exportImageTask = this.exportImageTask;
    return {
      if (exportImageTask != null) 'ExportImageTask': exportImageTask,
    };
  }
}

/// @nodoc
class ListAssociatedFleetsResult {
  /// The name of the fleet.
  final List<String>? names;

  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If there are no more pages, this value is null.
  final String? nextToken;

  ListAssociatedFleetsResult({
    this.names,
    this.nextToken,
  });

  factory ListAssociatedFleetsResult.fromJson(Map<String, dynamic> json) {
    return ListAssociatedFleetsResult(
      names:
          (json['Names'] as List?)?.nonNulls.map((e) => e as String).toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final names = this.names;
    final nextToken = this.nextToken;
    return {
      if (names != null) 'Names': names,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAssociatedStacksResult {
  /// The name of the stack.
  final List<String>? names;

  /// The pagination token to use to retrieve the next page of results for this
  /// operation. If there are no more pages, this value is null.
  final String? nextToken;

  ListAssociatedStacksResult({
    this.names,
    this.nextToken,
  });

  factory ListAssociatedStacksResult.fromJson(Map<String, dynamic> json) {
    return ListAssociatedStacksResult(
      names:
          (json['Names'] as List?)?.nonNulls.map((e) => e as String).toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final names = this.names;
    final nextToken = this.nextToken;
    return {
      if (names != null) 'Names': names,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListEntitledApplicationsResult {
  /// The entitled applications.
  final List<EntitledApplication>? entitledApplications;

  /// The pagination token used to retrieve the next page of results for this
  /// operation.
  final String? nextToken;

  ListEntitledApplicationsResult({
    this.entitledApplications,
    this.nextToken,
  });

  factory ListEntitledApplicationsResult.fromJson(Map<String, dynamic> json) {
    return ListEntitledApplicationsResult(
      entitledApplications: (json['EntitledApplications'] as List?)
          ?.nonNulls
          .map((e) => EntitledApplication.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final entitledApplications = this.entitledApplications;
    final nextToken = this.nextToken;
    return {
      if (entitledApplications != null)
        'EntitledApplications': entitledApplications,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListExportImageTasksResult {
  /// The list of export image tasks that match the specified criteria.
  final List<ExportImageTask>? exportImageTasks;

  /// The pagination token to use for retrieving the next page of results. This
  /// field is only present when there are more results available.
  final String? nextToken;

  ListExportImageTasksResult({
    this.exportImageTasks,
    this.nextToken,
  });

  factory ListExportImageTasksResult.fromJson(Map<String, dynamic> json) {
    return ListExportImageTasksResult(
      exportImageTasks: (json['ExportImageTasks'] as List?)
          ?.nonNulls
          .map((e) => ExportImageTask.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final exportImageTasks = this.exportImageTasks;
    final nextToken = this.nextToken;
    return {
      if (exportImageTasks != null) 'ExportImageTasks': exportImageTasks,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListTagsForResourceResponse {
  /// The information about the tags.
  final Map<String, String>? tags;

  ListTagsForResourceResponse({
    this.tags,
  });

  factory ListTagsForResourceResponse.fromJson(Map<String, dynamic> json) {
    return ListTagsForResourceResponse(
      tags: (json['Tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final tags = this.tags;
    return {
      if (tags != null) 'Tags': tags,
    };
  }
}

/// @nodoc
class StartAppBlockBuilderResult {
  final AppBlockBuilder? appBlockBuilder;

  StartAppBlockBuilderResult({
    this.appBlockBuilder,
  });

  factory StartAppBlockBuilderResult.fromJson(Map<String, dynamic> json) {
    return StartAppBlockBuilderResult(
      appBlockBuilder: json['AppBlockBuilder'] != null
          ? AppBlockBuilder.fromJson(
              json['AppBlockBuilder'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final appBlockBuilder = this.appBlockBuilder;
    return {
      if (appBlockBuilder != null) 'AppBlockBuilder': appBlockBuilder,
    };
  }
}

/// @nodoc
class StartFleetResult {
  StartFleetResult();

  factory StartFleetResult.fromJson(Map<String, dynamic> _) {
    return StartFleetResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class StartImageBuilderResult {
  /// Information about the image builder.
  final ImageBuilder? imageBuilder;

  StartImageBuilderResult({
    this.imageBuilder,
  });

  factory StartImageBuilderResult.fromJson(Map<String, dynamic> json) {
    return StartImageBuilderResult(
      imageBuilder: json['ImageBuilder'] != null
          ? ImageBuilder.fromJson(json['ImageBuilder'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final imageBuilder = this.imageBuilder;
    return {
      if (imageBuilder != null) 'ImageBuilder': imageBuilder,
    };
  }
}

/// @nodoc
class StartSoftwareDeploymentToImageBuilderResult {
  StartSoftwareDeploymentToImageBuilderResult();

  factory StartSoftwareDeploymentToImageBuilderResult.fromJson(
      Map<String, dynamic> _) {
    return StartSoftwareDeploymentToImageBuilderResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class StopAppBlockBuilderResult {
  final AppBlockBuilder? appBlockBuilder;

  StopAppBlockBuilderResult({
    this.appBlockBuilder,
  });

  factory StopAppBlockBuilderResult.fromJson(Map<String, dynamic> json) {
    return StopAppBlockBuilderResult(
      appBlockBuilder: json['AppBlockBuilder'] != null
          ? AppBlockBuilder.fromJson(
              json['AppBlockBuilder'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final appBlockBuilder = this.appBlockBuilder;
    return {
      if (appBlockBuilder != null) 'AppBlockBuilder': appBlockBuilder,
    };
  }
}

/// @nodoc
class StopFleetResult {
  StopFleetResult();

  factory StopFleetResult.fromJson(Map<String, dynamic> _) {
    return StopFleetResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class StopImageBuilderResult {
  /// Information about the image builder.
  final ImageBuilder? imageBuilder;

  StopImageBuilderResult({
    this.imageBuilder,
  });

  factory StopImageBuilderResult.fromJson(Map<String, dynamic> json) {
    return StopImageBuilderResult(
      imageBuilder: json['ImageBuilder'] != null
          ? ImageBuilder.fromJson(json['ImageBuilder'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final imageBuilder = this.imageBuilder;
    return {
      if (imageBuilder != null) 'ImageBuilder': imageBuilder,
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
class UpdateAppBlockBuilderResult {
  final AppBlockBuilder? appBlockBuilder;

  UpdateAppBlockBuilderResult({
    this.appBlockBuilder,
  });

  factory UpdateAppBlockBuilderResult.fromJson(Map<String, dynamic> json) {
    return UpdateAppBlockBuilderResult(
      appBlockBuilder: json['AppBlockBuilder'] != null
          ? AppBlockBuilder.fromJson(
              json['AppBlockBuilder'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final appBlockBuilder = this.appBlockBuilder;
    return {
      if (appBlockBuilder != null) 'AppBlockBuilder': appBlockBuilder,
    };
  }
}

/// @nodoc
class UpdateApplicationResult {
  final Application? application;

  UpdateApplicationResult({
    this.application,
  });

  factory UpdateApplicationResult.fromJson(Map<String, dynamic> json) {
    return UpdateApplicationResult(
      application: json['Application'] != null
          ? Application.fromJson(json['Application'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final application = this.application;
    return {
      if (application != null) 'Application': application,
    };
  }
}

/// @nodoc
class UpdateDirectoryConfigResult {
  /// Information about the Directory Config object.
  final DirectoryConfig? directoryConfig;

  UpdateDirectoryConfigResult({
    this.directoryConfig,
  });

  factory UpdateDirectoryConfigResult.fromJson(Map<String, dynamic> json) {
    return UpdateDirectoryConfigResult(
      directoryConfig: json['DirectoryConfig'] != null
          ? DirectoryConfig.fromJson(
              json['DirectoryConfig'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final directoryConfig = this.directoryConfig;
    return {
      if (directoryConfig != null) 'DirectoryConfig': directoryConfig,
    };
  }
}

/// @nodoc
class UpdateEntitlementResult {
  /// The entitlement.
  final Entitlement? entitlement;

  UpdateEntitlementResult({
    this.entitlement,
  });

  factory UpdateEntitlementResult.fromJson(Map<String, dynamic> json) {
    return UpdateEntitlementResult(
      entitlement: json['Entitlement'] != null
          ? Entitlement.fromJson(json['Entitlement'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final entitlement = this.entitlement;
    return {
      if (entitlement != null) 'Entitlement': entitlement,
    };
  }
}

/// @nodoc
class UpdateFleetResult {
  /// Information about the fleet.
  final Fleet? fleet;

  UpdateFleetResult({
    this.fleet,
  });

  factory UpdateFleetResult.fromJson(Map<String, dynamic> json) {
    return UpdateFleetResult(
      fleet: json['Fleet'] != null
          ? Fleet.fromJson(json['Fleet'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final fleet = this.fleet;
    return {
      if (fleet != null) 'Fleet': fleet,
    };
  }
}

/// @nodoc
class UpdateImagePermissionsResult {
  UpdateImagePermissionsResult();

  factory UpdateImagePermissionsResult.fromJson(Map<String, dynamic> _) {
    return UpdateImagePermissionsResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdateStackResult {
  /// Information about the stack.
  final Stack? stack;

  UpdateStackResult({
    this.stack,
  });

  factory UpdateStackResult.fromJson(Map<String, dynamic> json) {
    return UpdateStackResult(
      stack: json['Stack'] != null
          ? Stack.fromJson(json['Stack'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final stack = this.stack;
    return {
      if (stack != null) 'Stack': stack,
    };
  }
}

/// @nodoc
class UpdateThemeForStackResult {
  /// The theme object that contains the metadata of the custom branding.
  final Theme? theme;

  UpdateThemeForStackResult({
    this.theme,
  });

  factory UpdateThemeForStackResult.fromJson(Map<String, dynamic> json) {
    return UpdateThemeForStackResult(
      theme: json['Theme'] != null
          ? Theme.fromJson(json['Theme'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final theme = this.theme;
    return {
      if (theme != null) 'Theme': theme,
    };
  }
}

/// The custom branding theme, which might include a custom logo, website links,
/// and other branding to display to users.
///
/// @nodoc
class Theme {
  /// The time the theme was created.
  final DateTime? createdTime;

  /// The stack that has the custom branding theme.
  final String? stackName;

  /// The state of the theme.
  final ThemeState? state;

  /// The URL of the icon that displays at the top of a user's browser tab during
  /// streaming sessions.
  final String? themeFaviconURL;

  /// The website links that display in the catalog page footer.
  final List<ThemeFooterLink>? themeFooterLinks;

  /// The URL of the logo that displays in the catalog page header.
  final String? themeOrganizationLogoURL;

  /// The color that is used for the website links, text, buttons, and catalog
  /// page background.
  final ThemeStyling? themeStyling;

  /// The browser tab page title.
  final String? themeTitleText;

  Theme({
    this.createdTime,
    this.stackName,
    this.state,
    this.themeFaviconURL,
    this.themeFooterLinks,
    this.themeOrganizationLogoURL,
    this.themeStyling,
    this.themeTitleText,
  });

  factory Theme.fromJson(Map<String, dynamic> json) {
    return Theme(
      createdTime: timeStampFromJson(json['CreatedTime']),
      stackName: json['StackName'] as String?,
      state: (json['State'] as String?)?.let(ThemeState.fromString),
      themeFaviconURL: json['ThemeFaviconURL'] as String?,
      themeFooterLinks: (json['ThemeFooterLinks'] as List?)
          ?.nonNulls
          .map((e) => ThemeFooterLink.fromJson(e as Map<String, dynamic>))
          .toList(),
      themeOrganizationLogoURL: json['ThemeOrganizationLogoURL'] as String?,
      themeStyling:
          (json['ThemeStyling'] as String?)?.let(ThemeStyling.fromString),
      themeTitleText: json['ThemeTitleText'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final createdTime = this.createdTime;
    final stackName = this.stackName;
    final state = this.state;
    final themeFaviconURL = this.themeFaviconURL;
    final themeFooterLinks = this.themeFooterLinks;
    final themeOrganizationLogoURL = this.themeOrganizationLogoURL;
    final themeStyling = this.themeStyling;
    final themeTitleText = this.themeTitleText;
    return {
      if (createdTime != null) 'CreatedTime': unixTimestampToJson(createdTime),
      if (stackName != null) 'StackName': stackName,
      if (state != null) 'State': state.value,
      if (themeFaviconURL != null) 'ThemeFaviconURL': themeFaviconURL,
      if (themeFooterLinks != null) 'ThemeFooterLinks': themeFooterLinks,
      if (themeOrganizationLogoURL != null)
        'ThemeOrganizationLogoURL': themeOrganizationLogoURL,
      if (themeStyling != null) 'ThemeStyling': themeStyling.value,
      if (themeTitleText != null) 'ThemeTitleText': themeTitleText,
    };
  }
}

/// @nodoc
class ThemeState {
  static const enabled = ThemeState._('ENABLED');
  static const disabled = ThemeState._('DISABLED');

  final String value;

  const ThemeState._(this.value);

  static const values = [enabled, disabled];

  static ThemeState fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ThemeState._(value));

  @override
  bool operator ==(other) => other is ThemeState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ThemeStyling {
  static const lightBlue = ThemeStyling._('LIGHT_BLUE');
  static const blue = ThemeStyling._('BLUE');
  static const pink = ThemeStyling._('PINK');
  static const red = ThemeStyling._('RED');

  final String value;

  const ThemeStyling._(this.value);

  static const values = [lightBlue, blue, pink, red];

  static ThemeStyling fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ThemeStyling._(value));

  @override
  bool operator ==(other) => other is ThemeStyling && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The website links that display in the catalog page footer.
///
/// @nodoc
class ThemeFooterLink {
  /// The name of the websites that display in the catalog page footer.
  final String? displayName;

  /// The URL of the websites that display in the catalog page footer.
  final String? footerLinkURL;

  ThemeFooterLink({
    this.displayName,
    this.footerLinkURL,
  });

  factory ThemeFooterLink.fromJson(Map<String, dynamic> json) {
    return ThemeFooterLink(
      displayName: json['DisplayName'] as String?,
      footerLinkURL: json['FooterLinkURL'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final displayName = this.displayName;
    final footerLinkURL = this.footerLinkURL;
    return {
      if (displayName != null) 'DisplayName': displayName,
      if (footerLinkURL != null) 'FooterLinkURL': footerLinkURL,
    };
  }
}

/// Describes the S3 location.
///
/// @nodoc
class S3Location {
  /// The S3 bucket of the S3 object.
  final String s3Bucket;

  /// The S3 key of the S3 object.
  ///
  /// This is required when used for the following:
  ///
  /// <ul>
  /// <li>
  /// IconS3Location (Actions: CreateApplication and UpdateApplication)
  /// </li>
  /// <li>
  /// SessionScriptS3Location (Actions: CreateFleet and UpdateFleet)
  /// </li>
  /// <li>
  /// ScriptDetails (Actions: CreateAppBlock)
  /// </li>
  /// <li>
  /// SourceS3Location when creating an app block with <code>CUSTOM</code>
  /// PackagingType (Actions: CreateAppBlock)
  /// </li>
  /// <li>
  /// SourceS3Location when creating an app block with <code>APPSTREAM2</code>
  /// PackagingType, and using an existing application package (VHD file). In this
  /// case, <code>S3Key</code> refers to the VHD file. If a new application
  /// package is required, then <code>S3Key</code> is not required. (Actions:
  /// CreateAppBlock)
  /// </li>
  /// </ul>
  final String? s3Key;

  S3Location({
    required this.s3Bucket,
    this.s3Key,
  });

  factory S3Location.fromJson(Map<String, dynamic> json) {
    return S3Location(
      s3Bucket: (json['S3Bucket'] as String?) ?? '',
      s3Key: json['S3Key'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final s3Bucket = this.s3Bucket;
    final s3Key = this.s3Key;
    return {
      'S3Bucket': s3Bucket,
      if (s3Key != null) 'S3Key': s3Key,
    };
  }
}

/// @nodoc
class ThemeAttribute {
  static const footerLinks = ThemeAttribute._('FOOTER_LINKS');

  final String value;

  const ThemeAttribute._(this.value);

  static const values = [footerLinks];

  static ThemeAttribute fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ThemeAttribute._(value));

  @override
  bool operator ==(other) => other is ThemeAttribute && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes a stack.
///
/// @nodoc
class Stack {
  /// The name of the stack.
  final String name;

  /// The list of virtual private cloud (VPC) interface endpoint objects. Users of
  /// the stack can connect to WorkSpaces Applications only through the specified
  /// endpoints.
  final List<AccessEndpoint>? accessEndpoints;

  /// The agent access configuration of the stack, if agent access is enabled.
  final AgentAccessConfig? agentAccessConfig;

  /// The persistent application settings for users of the stack.
  final ApplicationSettingsResponse? applicationSettings;

  /// The ARN of the stack.
  final String? arn;

  /// Configuration for bidirectional URL redirection between the streaming
  /// session and the local client. Use HostToClient to redirect URLs from the
  /// remote desktop to the local browser.
  final ContentRedirection? contentRedirection;

  /// The time the stack was created.
  final DateTime? createdTime;

  /// The description to display.
  final String? description;

  /// The stack name to display.
  final String? displayName;

  /// The domains where WorkSpaces Applications streaming sessions can be embedded
  /// in an iframe. You must approve the domains that you want to host embedded
  /// WorkSpaces Applications streaming sessions.
  final List<String>? embedHostDomains;

  /// The URL that users are redirected to after they click the Send Feedback
  /// link. If no URL is specified, no Send Feedback link is displayed.
  final String? feedbackURL;

  /// The URL that users are redirected to after their streaming session ends.
  final String? redirectURL;

  /// The errors for the stack.
  final List<StackError>? stackErrors;

  /// The storage connectors to enable.
  final List<StorageConnector>? storageConnectors;

  /// The streaming protocol you want your stack to prefer. This can be UDP or
  /// TCP. Currently, UDP is only supported in the Windows native client.
  final StreamingExperienceSettings? streamingExperienceSettings;

  /// The actions that are enabled or disabled for users during their streaming
  /// sessions. By default these actions are enabled.
  final List<UserSetting>? userSettings;

  Stack({
    required this.name,
    this.accessEndpoints,
    this.agentAccessConfig,
    this.applicationSettings,
    this.arn,
    this.contentRedirection,
    this.createdTime,
    this.description,
    this.displayName,
    this.embedHostDomains,
    this.feedbackURL,
    this.redirectURL,
    this.stackErrors,
    this.storageConnectors,
    this.streamingExperienceSettings,
    this.userSettings,
  });

  factory Stack.fromJson(Map<String, dynamic> json) {
    return Stack(
      name: (json['Name'] as String?) ?? '',
      accessEndpoints: (json['AccessEndpoints'] as List?)
          ?.nonNulls
          .map((e) => AccessEndpoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      agentAccessConfig: json['AgentAccessConfig'] != null
          ? AgentAccessConfig.fromJson(
              json['AgentAccessConfig'] as Map<String, dynamic>)
          : null,
      applicationSettings: json['ApplicationSettings'] != null
          ? ApplicationSettingsResponse.fromJson(
              json['ApplicationSettings'] as Map<String, dynamic>)
          : null,
      arn: json['Arn'] as String?,
      contentRedirection: json['ContentRedirection'] != null
          ? ContentRedirection.fromJson(
              json['ContentRedirection'] as Map<String, dynamic>)
          : null,
      createdTime: timeStampFromJson(json['CreatedTime']),
      description: json['Description'] as String?,
      displayName: json['DisplayName'] as String?,
      embedHostDomains: (json['EmbedHostDomains'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      feedbackURL: json['FeedbackURL'] as String?,
      redirectURL: json['RedirectURL'] as String?,
      stackErrors: (json['StackErrors'] as List?)
          ?.nonNulls
          .map((e) => StackError.fromJson(e as Map<String, dynamic>))
          .toList(),
      storageConnectors: (json['StorageConnectors'] as List?)
          ?.nonNulls
          .map((e) => StorageConnector.fromJson(e as Map<String, dynamic>))
          .toList(),
      streamingExperienceSettings: json['StreamingExperienceSettings'] != null
          ? StreamingExperienceSettings.fromJson(
              json['StreamingExperienceSettings'] as Map<String, dynamic>)
          : null,
      userSettings: (json['UserSettings'] as List?)
          ?.nonNulls
          .map((e) => UserSetting.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final accessEndpoints = this.accessEndpoints;
    final agentAccessConfig = this.agentAccessConfig;
    final applicationSettings = this.applicationSettings;
    final arn = this.arn;
    final contentRedirection = this.contentRedirection;
    final createdTime = this.createdTime;
    final description = this.description;
    final displayName = this.displayName;
    final embedHostDomains = this.embedHostDomains;
    final feedbackURL = this.feedbackURL;
    final redirectURL = this.redirectURL;
    final stackErrors = this.stackErrors;
    final storageConnectors = this.storageConnectors;
    final streamingExperienceSettings = this.streamingExperienceSettings;
    final userSettings = this.userSettings;
    return {
      'Name': name,
      if (accessEndpoints != null) 'AccessEndpoints': accessEndpoints,
      if (agentAccessConfig != null) 'AgentAccessConfig': agentAccessConfig,
      if (applicationSettings != null)
        'ApplicationSettings': applicationSettings,
      if (arn != null) 'Arn': arn,
      if (contentRedirection != null) 'ContentRedirection': contentRedirection,
      if (createdTime != null) 'CreatedTime': unixTimestampToJson(createdTime),
      if (description != null) 'Description': description,
      if (displayName != null) 'DisplayName': displayName,
      if (embedHostDomains != null) 'EmbedHostDomains': embedHostDomains,
      if (feedbackURL != null) 'FeedbackURL': feedbackURL,
      if (redirectURL != null) 'RedirectURL': redirectURL,
      if (stackErrors != null) 'StackErrors': stackErrors,
      if (storageConnectors != null) 'StorageConnectors': storageConnectors,
      if (streamingExperienceSettings != null)
        'StreamingExperienceSettings': streamingExperienceSettings,
      if (userSettings != null) 'UserSettings': userSettings,
    };
  }
}

/// Describes the persistent application settings for users of a stack.
///
/// @nodoc
class ApplicationSettingsResponse {
  /// Specifies whether persistent application settings are enabled for users
  /// during their streaming sessions.
  final bool? enabled;

  /// The S3 bucket where users’ persistent application settings are stored. When
  /// persistent application settings are enabled for the first time for an
  /// account in an AWS Region, an S3 bucket is created. The bucket is unique to
  /// the AWS account and the Region.
  final String? s3BucketName;

  /// The path prefix for the S3 bucket where users’ persistent application
  /// settings are stored.
  final String? settingsGroup;

  ApplicationSettingsResponse({
    this.enabled,
    this.s3BucketName,
    this.settingsGroup,
  });

  factory ApplicationSettingsResponse.fromJson(Map<String, dynamic> json) {
    return ApplicationSettingsResponse(
      enabled: json['Enabled'] as bool?,
      s3BucketName: json['S3BucketName'] as String?,
      settingsGroup: json['SettingsGroup'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final enabled = this.enabled;
    final s3BucketName = this.s3BucketName;
    final settingsGroup = this.settingsGroup;
    return {
      if (enabled != null) 'Enabled': enabled,
      if (s3BucketName != null) 'S3BucketName': s3BucketName,
      if (settingsGroup != null) 'SettingsGroup': settingsGroup,
    };
  }
}

/// The streaming protocol you want your stack to prefer. This can be UDP or
/// TCP. Currently, UDP is only supported in the Windows native client.
///
/// @nodoc
class StreamingExperienceSettings {
  /// The preferred protocol that you want to use while streaming your
  /// application.
  final PreferredProtocol? preferredProtocol;

  StreamingExperienceSettings({
    this.preferredProtocol,
  });

  factory StreamingExperienceSettings.fromJson(Map<String, dynamic> json) {
    return StreamingExperienceSettings(
      preferredProtocol: (json['PreferredProtocol'] as String?)
          ?.let(PreferredProtocol.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final preferredProtocol = this.preferredProtocol;
    return {
      if (preferredProtocol != null)
        'PreferredProtocol': preferredProtocol.value,
    };
  }
}

/// Configuration for bidirectional URL redirection between the streaming
/// session and the local client. Use HostToClient to redirect URLs from the
/// remote desktop to the local browser.
///
/// @nodoc
class ContentRedirection {
  /// Configuration for redirecting URLs from the remote desktop to the local
  /// client browser.
  final UrlRedirectionConfig? hostToClient;

  ContentRedirection({
    this.hostToClient,
  });

  factory ContentRedirection.fromJson(Map<String, dynamic> json) {
    return ContentRedirection(
      hostToClient: json['HostToClient'] != null
          ? UrlRedirectionConfig.fromJson(
              json['HostToClient'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final hostToClient = this.hostToClient;
    return {
      if (hostToClient != null) 'HostToClient': hostToClient,
    };
  }
}

/// The configuration for agent access on a stack. Agent access enables AI
/// agents to interact with desktop applications during streaming sessions.
///
/// @nodoc
class AgentAccessConfig {
  /// The image format for agent screen captures.
  final ScreenImageFormat screenImageFormat;

  /// The screen resolution for the agent streaming environment.
  final ScreenResolution screenResolution;

  /// The list of agent access settings that define permissions for each agent
  /// action. You must specify at least one setting.
  final List<AgentAccessSetting> settings;

  /// The Amazon Resource Name (ARN) of the Amazon S3 bucket where agent
  /// screenshots are stored. Required when ScreenshotsUploadEnabled is true.
  final String? s3BucketArn;

  /// Indicates whether screenshot uploads to Amazon S3 are enabled for agent
  /// sessions.
  final bool? screenshotsUploadEnabled;

  /// The user control mode for agent sessions. This setting determines how users
  /// can interact with agent sessions.
  final UserControlMode? userControlMode;

  AgentAccessConfig({
    required this.screenImageFormat,
    required this.screenResolution,
    required this.settings,
    this.s3BucketArn,
    this.screenshotsUploadEnabled,
    this.userControlMode,
  });

  factory AgentAccessConfig.fromJson(Map<String, dynamic> json) {
    return AgentAccessConfig(
      screenImageFormat: ScreenImageFormat.fromString(
          (json['ScreenImageFormat'] as String?) ?? ''),
      screenResolution: ScreenResolution.fromString(
          (json['ScreenResolution'] as String?) ?? ''),
      settings: ((json['Settings'] as List?) ?? const [])
          .nonNulls
          .map((e) => AgentAccessSetting.fromJson(e as Map<String, dynamic>))
          .toList(),
      s3BucketArn: json['S3BucketArn'] as String?,
      screenshotsUploadEnabled: json['ScreenshotsUploadEnabled'] as bool?,
      userControlMode:
          (json['UserControlMode'] as String?)?.let(UserControlMode.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final screenImageFormat = this.screenImageFormat;
    final screenResolution = this.screenResolution;
    final settings = this.settings;
    final s3BucketArn = this.s3BucketArn;
    final screenshotsUploadEnabled = this.screenshotsUploadEnabled;
    final userControlMode = this.userControlMode;
    return {
      'ScreenImageFormat': screenImageFormat.value,
      'ScreenResolution': screenResolution.value,
      'Settings': settings,
      if (s3BucketArn != null) 'S3BucketArn': s3BucketArn,
      if (screenshotsUploadEnabled != null)
        'ScreenshotsUploadEnabled': screenshotsUploadEnabled,
      if (userControlMode != null) 'UserControlMode': userControlMode.value,
    };
  }
}

/// The screen resolution for the agent streaming environment.
///
/// <ul>
/// <li>
/// W_1280xH_720 - 1280 x 720 pixels.
/// </li>
/// </ul>
///
/// @nodoc
class ScreenResolution {
  static const w_1280xH_720 = ScreenResolution._('W_1280xH_720');

  final String value;

  const ScreenResolution._(this.value);

  static const values = [w_1280xH_720];

  static ScreenResolution fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ScreenResolution._(value));

  @override
  bool operator ==(other) => other is ScreenResolution && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The image format for agent screen captures.
///
/// <ul>
/// <li>
/// PNG - PNG format.
/// </li>
/// <li>
/// JPEG - JPEG format.
/// </li>
/// </ul>
///
/// @nodoc
class ScreenImageFormat {
  static const png = ScreenImageFormat._('PNG');
  static const jpeg = ScreenImageFormat._('JPEG');

  final String value;

  const ScreenImageFormat._(this.value);

  static const values = [png, jpeg];

  static ScreenImageFormat fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ScreenImageFormat._(value));

  @override
  bool operator ==(other) => other is ScreenImageFormat && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The user control mode for agent sessions.
///
/// <ul>
/// <li>
/// VIEW_ONLY - Users can view and observe agent actions as they happen.
/// </li>
/// <li>
/// VIEW_STOP - Users can view agent actions and stop the agent if needed.
/// </li>
/// <li>
/// DISABLED - Users cannot view or stop the agent session.
/// </li>
/// </ul>
///
/// @nodoc
class UserControlMode {
  static const viewOnly = UserControlMode._('VIEW_ONLY');
  static const viewStop = UserControlMode._('VIEW_STOP');
  static const disabled = UserControlMode._('DISABLED');

  final String value;

  const UserControlMode._(this.value);

  static const values = [viewOnly, viewStop, disabled];

  static UserControlMode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => UserControlMode._(value));

  @override
  bool operator ==(other) => other is UserControlMode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A permission setting for an agent action. Each setting specifies an agent
/// action and whether it is enabled or disabled.
///
/// @nodoc
class AgentAccessSetting {
  /// The agent action to configure. Valid values are COMPUTER_VISION,
  /// COMPUTER_INPUT, and FORWARD_MCP_TOOLS. If you enable COMPUTER_INPUT, you
  /// must also enable COMPUTER_VISION.
  final AgentAction agentAction;

  /// Whether the agent action is enabled or disabled.
  final Permission permission;

  AgentAccessSetting({
    required this.agentAction,
    required this.permission,
  });

  factory AgentAccessSetting.fromJson(Map<String, dynamic> json) {
    return AgentAccessSetting(
      agentAction:
          AgentAction.fromString((json['AgentAction'] as String?) ?? ''),
      permission: Permission.fromString((json['Permission'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final agentAction = this.agentAction;
    final permission = this.permission;
    return {
      'AgentAction': agentAction.value,
      'Permission': permission.value,
    };
  }
}

/// The type of agent action.
///
/// <ul>
/// <li>
/// COMPUTER_VISION - Allows agents to take screenshots of the desktop.
/// </li>
/// <li>
/// COMPUTER_INPUT - Allows agents to click, type, and scroll on the desktop.
/// Requires COMPUTER_VISION to also be enabled.
/// </li>
/// <li>
/// FORWARD_MCP_TOOLS - Allows agents to interact with applications and the
/// desktop operating system through direct MCP calls rather than using computer
/// use tools. Forwards MCP tools configured on the WorkSpaces application
/// session to the agent.
/// </li>
/// </ul>
///
/// @nodoc
class AgentAction {
  static const computerVision = AgentAction._('COMPUTER_VISION');
  static const computerInput = AgentAction._('COMPUTER_INPUT');
  static const forwardMcpTools = AgentAction._('FORWARD_MCP_TOOLS');

  final String value;

  const AgentAction._(this.value);

  static const values = [computerVision, computerInput, forwardMcpTools];

  static AgentAction fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => AgentAction._(value));

  @override
  bool operator ==(other) => other is AgentAction && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class Permission {
  static const enabled = Permission._('ENABLED');
  static const disabled = Permission._('DISABLED');

  final String value;

  const Permission._(this.value);

  static const values = [enabled, disabled];

  static Permission fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => Permission._(value));

  @override
  bool operator ==(other) => other is Permission && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Configuration for URL redirection in a specific direction (host-to-client or
/// client-to-host). When enabled, URLs matching the allowed or denied patterns
/// are redirected accordingly. The denied list takes precedence over the
/// allowed list.
///
/// @nodoc
class UrlRedirectionConfig {
  /// Whether URL redirection is enabled for this direction.
  final bool enabled;

  /// List of URL patterns that are allowed to be redirected. URLs matching these
  /// patterns will be redirected unless they also match a pattern in the denied
  /// list.
  final List<String>? allowedUrls;

  /// List of URL patterns that are denied from redirection. This list takes
  /// precedence over the allowed list.
  final List<String>? deniedUrls;

  UrlRedirectionConfig({
    required this.enabled,
    this.allowedUrls,
    this.deniedUrls,
  });

  factory UrlRedirectionConfig.fromJson(Map<String, dynamic> json) {
    return UrlRedirectionConfig(
      enabled: (json['Enabled'] as bool?) ?? false,
      allowedUrls: (json['AllowedUrls'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      deniedUrls: (json['DeniedUrls'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final enabled = this.enabled;
    final allowedUrls = this.allowedUrls;
    final deniedUrls = this.deniedUrls;
    return {
      'Enabled': enabled,
      if (allowedUrls != null) 'AllowedUrls': allowedUrls,
      if (deniedUrls != null) 'DeniedUrls': deniedUrls,
    };
  }
}

/// @nodoc
class PreferredProtocol {
  static const tcp = PreferredProtocol._('TCP');
  static const udp = PreferredProtocol._('UDP');

  final String value;

  const PreferredProtocol._(this.value);

  static const values = [tcp, udp];

  static PreferredProtocol fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PreferredProtocol._(value));

  @override
  bool operator ==(other) => other is PreferredProtocol && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes an interface VPC endpoint (interface endpoint) that lets you
/// create a private connection between the virtual private cloud (VPC) that you
/// specify and WorkSpaces Applications. When you specify an interface endpoint
/// for a stack, users of the stack can connect to WorkSpaces Applications only
/// through that endpoint. When you specify an interface endpoint for an image
/// builder, administrators can connect to the image builder only through that
/// endpoint.
///
/// @nodoc
class AccessEndpoint {
  /// The type of interface endpoint.
  final AccessEndpointType endpointType;

  /// The identifier (ID) of the VPC in which the interface endpoint is used.
  final String? vpceId;

  AccessEndpoint({
    required this.endpointType,
    this.vpceId,
  });

  factory AccessEndpoint.fromJson(Map<String, dynamic> json) {
    return AccessEndpoint(
      endpointType: AccessEndpointType.fromString(
          (json['EndpointType'] as String?) ?? ''),
      vpceId: json['VpceId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final endpointType = this.endpointType;
    final vpceId = this.vpceId;
    return {
      'EndpointType': endpointType.value,
      if (vpceId != null) 'VpceId': vpceId,
    };
  }
}

/// @nodoc
class AccessEndpointType {
  static const streaming = AccessEndpointType._('STREAMING');

  final String value;

  const AccessEndpointType._(this.value);

  static const values = [streaming];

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

/// Describes an action and whether the action is enabled or disabled for users
/// during their streaming sessions.
///
/// @nodoc
class UserSetting {
  /// The action that is enabled or disabled.
  final Action action;

  /// Indicates whether the action is enabled or disabled.
  final Permission permission;

  /// Specifies the number of characters that can be copied by end users from the
  /// local device to the remote session, and to the local device from the remote
  /// session.
  ///
  /// This can be specified only for the
  /// <code>CLIPBOARD_COPY_FROM_LOCAL_DEVICE</code> and
  /// <code>CLIPBOARD_COPY_TO_LOCAL_DEVICE</code> actions.
  ///
  /// This defaults to 20,971,520 (20 MB) when unspecified and the permission is
  /// <code>ENABLED</code>. This can't be specified when the permission is
  /// <code>DISABLED</code>.
  ///
  /// The value can be between 1 and 20,971,520 (20 MB).
  final int? maximumLength;

  UserSetting({
    required this.action,
    required this.permission,
    this.maximumLength,
  });

  factory UserSetting.fromJson(Map<String, dynamic> json) {
    return UserSetting(
      action: Action.fromString((json['Action'] as String?) ?? ''),
      permission: Permission.fromString((json['Permission'] as String?) ?? ''),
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
class Action {
  static const clipboardCopyFromLocalDevice =
      Action._('CLIPBOARD_COPY_FROM_LOCAL_DEVICE');
  static const clipboardCopyToLocalDevice =
      Action._('CLIPBOARD_COPY_TO_LOCAL_DEVICE');
  static const fileUpload = Action._('FILE_UPLOAD');
  static const fileDownload = Action._('FILE_DOWNLOAD');
  static const printingToLocalDevice = Action._('PRINTING_TO_LOCAL_DEVICE');
  static const domainPasswordSignin = Action._('DOMAIN_PASSWORD_SIGNIN');
  static const domainSmartCardSignin = Action._('DOMAIN_SMART_CARD_SIGNIN');
  static const autoTimeZoneRedirection = Action._('AUTO_TIME_ZONE_REDIRECTION');

  final String value;

  const Action._(this.value);

  static const values = [
    clipboardCopyFromLocalDevice,
    clipboardCopyToLocalDevice,
    fileUpload,
    fileDownload,
    printingToLocalDevice,
    domainPasswordSignin,
    domainSmartCardSignin,
    autoTimeZoneRedirection
  ];

  static Action fromString(String value) =>
      values.firstWhere((e) => e.value == value, orElse: () => Action._(value));

  @override
  bool operator ==(other) => other is Action && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes a stack error.
///
/// @nodoc
class StackError {
  /// The error code.
  final StackErrorCode? errorCode;

  /// The error message.
  final String? errorMessage;

  StackError({
    this.errorCode,
    this.errorMessage,
  });

  factory StackError.fromJson(Map<String, dynamic> json) {
    return StackError(
      errorCode: (json['ErrorCode'] as String?)?.let(StackErrorCode.fromString),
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
class StackErrorCode {
  static const storageConnectorError =
      StackErrorCode._('STORAGE_CONNECTOR_ERROR');
  static const internalServiceError =
      StackErrorCode._('INTERNAL_SERVICE_ERROR');

  final String value;

  const StackErrorCode._(this.value);

  static const values = [storageConnectorError, internalServiceError];

  static StackErrorCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StackErrorCode._(value));

  @override
  bool operator ==(other) => other is StackErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes a connector that enables persistent storage for users.
///
/// @nodoc
class StorageConnector {
  /// The type of storage connector.
  final StorageConnectorType connectorType;

  /// The names of the domains for the account.
  final List<String>? domains;

  /// The OneDrive for Business domains where you require admin consent when users
  /// try to link their OneDrive account to WorkSpaces Applications. The attribute
  /// can only be specified when ConnectorType=ONE_DRIVE.
  final List<String>? domainsRequireAdminConsent;

  /// The ARN of the storage connector.
  final String? resourceIdentifier;

  StorageConnector({
    required this.connectorType,
    this.domains,
    this.domainsRequireAdminConsent,
    this.resourceIdentifier,
  });

  factory StorageConnector.fromJson(Map<String, dynamic> json) {
    return StorageConnector(
      connectorType: StorageConnectorType.fromString(
          (json['ConnectorType'] as String?) ?? ''),
      domains:
          (json['Domains'] as List?)?.nonNulls.map((e) => e as String).toList(),
      domainsRequireAdminConsent: (json['DomainsRequireAdminConsent'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      resourceIdentifier: json['ResourceIdentifier'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final connectorType = this.connectorType;
    final domains = this.domains;
    final domainsRequireAdminConsent = this.domainsRequireAdminConsent;
    final resourceIdentifier = this.resourceIdentifier;
    return {
      'ConnectorType': connectorType.value,
      if (domains != null) 'Domains': domains,
      if (domainsRequireAdminConsent != null)
        'DomainsRequireAdminConsent': domainsRequireAdminConsent,
      if (resourceIdentifier != null) 'ResourceIdentifier': resourceIdentifier,
    };
  }
}

/// The type of storage connector.
///
/// @nodoc
class StorageConnectorType {
  static const homefolders = StorageConnectorType._('HOMEFOLDERS');
  static const googleDrive = StorageConnectorType._('GOOGLE_DRIVE');
  static const oneDrive = StorageConnectorType._('ONE_DRIVE');

  final String value;

  const StorageConnectorType._(this.value);

  static const values = [homefolders, googleDrive, oneDrive];

  static StorageConnectorType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StorageConnectorType._(value));

  @override
  bool operator ==(other) =>
      other is StorageConnectorType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The persistent application settings for users of a stack.
///
/// @nodoc
class ApplicationSettings {
  /// Enables or disables persistent application settings for users during their
  /// streaming sessions.
  final bool enabled;

  /// The path prefix for the S3 bucket where users’ persistent application
  /// settings are stored. You can allow the same persistent application settings
  /// to be used across multiple stacks by specifying the same settings group for
  /// each stack.
  final String? settingsGroup;

  ApplicationSettings({
    required this.enabled,
    this.settingsGroup,
  });

  Map<String, dynamic> toJson() {
    final enabled = this.enabled;
    final settingsGroup = this.settingsGroup;
    return {
      'Enabled': enabled,
      if (settingsGroup != null) 'SettingsGroup': settingsGroup,
    };
  }
}

/// The configuration for updating agent access on a stack. This type supports
/// partial updates, so you only need to specify the fields you want to change.
///
/// @nodoc
class AgentAccessConfigForUpdate {
  /// The Amazon Resource Name (ARN) of the Amazon S3 bucket where agent
  /// screenshots are stored.
  final String? s3BucketArn;

  /// The image format for agent screen captures.
  final ScreenImageFormat? screenImageFormat;

  /// The screen resolution for the agent streaming environment.
  final ScreenResolution? screenResolution;

  /// Indicates whether screenshot uploads to Amazon S3 are enabled for agent
  /// sessions.
  final bool? screenshotsUploadEnabled;

  /// The list of agent access settings that define permissions for each agent
  /// action.
  final List<AgentAccessSetting>? settings;

  /// The user control mode for agent sessions. This setting determines how users
  /// can interact with agent sessions.
  final UserControlMode? userControlMode;

  AgentAccessConfigForUpdate({
    this.s3BucketArn,
    this.screenImageFormat,
    this.screenResolution,
    this.screenshotsUploadEnabled,
    this.settings,
    this.userControlMode,
  });

  Map<String, dynamic> toJson() {
    final s3BucketArn = this.s3BucketArn;
    final screenImageFormat = this.screenImageFormat;
    final screenResolution = this.screenResolution;
    final screenshotsUploadEnabled = this.screenshotsUploadEnabled;
    final settings = this.settings;
    final userControlMode = this.userControlMode;
    return {
      if (s3BucketArn != null) 'S3BucketArn': s3BucketArn,
      if (screenImageFormat != null)
        'ScreenImageFormat': screenImageFormat.value,
      if (screenResolution != null) 'ScreenResolution': screenResolution.value,
      if (screenshotsUploadEnabled != null)
        'ScreenshotsUploadEnabled': screenshotsUploadEnabled,
      if (settings != null) 'Settings': settings,
      if (userControlMode != null) 'UserControlMode': userControlMode.value,
    };
  }
}

/// The stack attributes to delete.
///
/// <ul>
/// <li>
/// STORAGE_CONNECTORS
/// </li>
/// <li>
/// STORAGE_CONNECTOR_HOMEFOLDERS
/// </li>
/// <li>
/// STORAGE_CONNECTOR_GOOGLE_DRIVE
/// </li>
/// <li>
/// STORAGE_CONNECTOR_ONE_DRIVE
/// </li>
/// <li>
/// REDIRECT_URL
/// </li>
/// <li>
/// FEEDBACK_URL
/// </li>
/// <li>
/// THEME_NAME
/// </li>
/// <li>
/// USER_SETTINGS
/// </li>
/// <li>
/// EMBED_HOST_DOMAINS
/// </li>
/// <li>
/// IAM_ROLE_ARN
/// </li>
/// <li>
/// ACCESS_ENDPOINTS
/// </li>
/// <li>
/// STREAMING_EXPERIENCE_SETTINGS
/// </li>
/// <li>
/// AGENT_ACCESS_CONFIG
/// </li>
/// </ul>
///
/// @nodoc
class StackAttribute {
  static const storageConnectors = StackAttribute._('STORAGE_CONNECTORS');
  static const storageConnectorHomefolders =
      StackAttribute._('STORAGE_CONNECTOR_HOMEFOLDERS');
  static const storageConnectorGoogleDrive =
      StackAttribute._('STORAGE_CONNECTOR_GOOGLE_DRIVE');
  static const storageConnectorOneDrive =
      StackAttribute._('STORAGE_CONNECTOR_ONE_DRIVE');
  static const redirectUrl = StackAttribute._('REDIRECT_URL');
  static const feedbackUrl = StackAttribute._('FEEDBACK_URL');
  static const themeName = StackAttribute._('THEME_NAME');
  static const userSettings = StackAttribute._('USER_SETTINGS');
  static const embedHostDomains = StackAttribute._('EMBED_HOST_DOMAINS');
  static const iamRoleArn = StackAttribute._('IAM_ROLE_ARN');
  static const accessEndpoints = StackAttribute._('ACCESS_ENDPOINTS');
  static const streamingExperienceSettings =
      StackAttribute._('STREAMING_EXPERIENCE_SETTINGS');
  static const contentRedirection = StackAttribute._('CONTENT_REDIRECTION');
  static const agentAccessConfig = StackAttribute._('AGENT_ACCESS_CONFIG');

  final String value;

  const StackAttribute._(this.value);

  static const values = [
    storageConnectors,
    storageConnectorHomefolders,
    storageConnectorGoogleDrive,
    storageConnectorOneDrive,
    redirectUrl,
    feedbackUrl,
    themeName,
    userSettings,
    embedHostDomains,
    iamRoleArn,
    accessEndpoints,
    streamingExperienceSettings,
    contentRedirection,
    agentAccessConfig
  ];

  static StackAttribute fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StackAttribute._(value));

  @override
  bool operator ==(other) => other is StackAttribute && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the permissions for an image.
///
/// @nodoc
class ImagePermissions {
  /// Indicates whether the image can be used for a fleet.
  final bool? allowFleet;

  /// Indicates whether the image can be used for an image builder.
  final bool? allowImageBuilder;

  ImagePermissions({
    this.allowFleet,
    this.allowImageBuilder,
  });

  factory ImagePermissions.fromJson(Map<String, dynamic> json) {
    return ImagePermissions(
      allowFleet: json['allowFleet'] as bool?,
      allowImageBuilder: json['allowImageBuilder'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final allowFleet = this.allowFleet;
    final allowImageBuilder = this.allowImageBuilder;
    return {
      if (allowFleet != null) 'allowFleet': allowFleet,
      if (allowImageBuilder != null) 'allowImageBuilder': allowImageBuilder,
    };
  }
}

/// Describes a fleet.
///
/// @nodoc
class Fleet {
  /// The Amazon Resource Name (ARN) for the fleet.
  final String arn;

  /// The capacity status for the fleet.
  final ComputeCapacityStatus computeCapacityStatus;

  /// The instance type to use when launching fleet instances. The following
  /// instance types are available:
  ///
  /// <ul>
  /// <li>
  /// stream.standard.small
  /// </li>
  /// <li>
  /// stream.standard.medium
  /// </li>
  /// <li>
  /// stream.standard.large
  /// </li>
  /// <li>
  /// stream.compute.large
  /// </li>
  /// <li>
  /// stream.compute.xlarge
  /// </li>
  /// <li>
  /// stream.compute.2xlarge
  /// </li>
  /// <li>
  /// stream.compute.4xlarge
  /// </li>
  /// <li>
  /// stream.compute.8xlarge
  /// </li>
  /// <li>
  /// stream.memory.large
  /// </li>
  /// <li>
  /// stream.memory.xlarge
  /// </li>
  /// <li>
  /// stream.memory.2xlarge
  /// </li>
  /// <li>
  /// stream.memory.4xlarge
  /// </li>
  /// <li>
  /// stream.memory.8xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.large
  /// </li>
  /// <li>
  /// stream.memory.z1d.xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.2xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.3xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.6xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.12xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.2xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.8xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.12xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.16xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.2xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.8xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.16xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.12xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.24xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.2xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.8xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.16xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.12xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.24xlarge
  /// </li>
  /// <li>
  /// stream.graphics.gr6.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.gr6.8xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6f.large
  /// </li>
  /// <li>
  /// stream.graphics.g6f.xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6f.2xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6f.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.gr6f.4xlarge
  /// </li>
  /// </ul>
  final String instanceType;

  /// The name of the fleet.
  final String name;

  /// The current state for the fleet.
  final FleetState state;

  /// The time the fleet was created.
  final DateTime? createdTime;

  /// The description to display.
  final String? description;

  /// Indicates whether Instance Metadata Service Version 1 (IMDSv1) is disabled
  /// for the fleet.
  final bool? disableIMDSV1;

  /// The amount of time that a streaming session remains active after users
  /// disconnect. If they try to reconnect to the streaming session after a
  /// disconnection or network interruption within this time interval, they are
  /// connected to their previous session. Otherwise, they are connected to a new
  /// session with a new streaming instance.
  ///
  /// Specify a value between 60 and 36000.
  final int? disconnectTimeoutInSeconds;

  /// The fleet name to display.
  final String? displayName;

  /// The name of the directory and organizational unit (OU) to use to join the
  /// fleet to a Microsoft Active Directory domain.
  final DomainJoinInfo? domainJoinInfo;

  /// Indicates whether default internet access is enabled for the fleet.
  final bool? enableDefaultInternetAccess;

  /// The fleet errors.
  final List<FleetError>? fleetErrors;

  /// The fleet type.
  /// <dl> <dt>ALWAYS_ON</dt> <dd>
  /// Provides users with instant-on access to their apps. You are charged for all
  /// running instances in your fleet, even if no users are streaming apps.
  /// </dd> <dt>ON_DEMAND</dt> <dd>
  /// Provide users with access to applications after they connect, which takes
  /// one to two minutes. You are charged for instance streaming when users are
  /// connected and a small hourly fee for instances that are not streaming apps.
  /// </dd> </dl>
  final FleetType? fleetType;

  /// The ARN of the IAM role that is applied to the fleet. To assume a role, the
  /// fleet instance calls the AWS Security Token Service (STS)
  /// <code>AssumeRole</code> API operation and passes the ARN of the role to use.
  /// The operation creates a new session with temporary credentials. WorkSpaces
  /// Applications retrieves the temporary credentials and creates the
  /// <b>appstream_machine_role</b> credential profile on the instance.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/appstream2/latest/developerguide/using-iam-roles-to-grant-permissions-to-applications-scripts-streaming-instances.html">Using
  /// an IAM Role to Grant Permissions to Applications and Scripts Running on
  /// WorkSpaces Applications Streaming Instances</a> in the <i>Amazon WorkSpaces
  /// Applications Administration Guide</i>.
  final String? iamRoleArn;

  /// The amount of time that users can be idle (inactive) before they are
  /// disconnected from their streaming session and the
  /// <code>DisconnectTimeoutInSeconds</code> time interval begins. Users are
  /// notified before they are disconnected due to inactivity. If users try to
  /// reconnect to the streaming session before the time interval specified in
  /// <code>DisconnectTimeoutInSeconds</code> elapses, they are connected to their
  /// previous session. Users are considered idle when they stop providing
  /// keyboard or mouse input during their streaming session. File uploads and
  /// downloads, audio in, audio out, and pixels changing do not qualify as user
  /// activity. If users continue to be idle after the time interval in
  /// <code>IdleDisconnectTimeoutInSeconds</code> elapses, they are disconnected.
  ///
  /// To prevent users from being disconnected due to inactivity, specify a value
  /// of 0. Otherwise, specify a value between 60 and 36000. The default value is
  /// 0.
  /// <note>
  /// If you enable this feature, we recommend that you specify a value that
  /// corresponds exactly to a whole number of minutes (for example, 60, 120, and
  /// 180). If you don't do this, the value is rounded to the nearest minute. For
  /// example, if you specify a value of 70, users are disconnected after 1 minute
  /// of inactivity. If you specify a value that is at the midpoint between two
  /// different minutes, the value is rounded up. For example, if you specify a
  /// value of 90, users are disconnected after 2 minutes of inactivity.
  /// </note>
  final int? idleDisconnectTimeoutInSeconds;

  /// The ARN for the public, private, or shared image.
  final String? imageArn;

  /// The name of the image used to create the fleet.
  final String? imageName;

  /// The maximum number of concurrent sessions for the fleet.
  final int? maxConcurrentSessions;

  /// The maximum number of user sessions on an instance. This only applies to
  /// multi-session fleets.
  final int? maxSessionsPerInstance;

  /// The maximum amount of time that a streaming session can remain active, in
  /// seconds. If users are still connected to a streaming instance five minutes
  /// before this limit is reached, they are prompted to save any open documents
  /// before being disconnected. After this time elapses, the instance is
  /// terminated and replaced by a new instance.
  ///
  /// Specify a value between 600 and 360000.
  final int? maxUserDurationInSeconds;

  /// The platform of the fleet.
  final PlatformType? platform;

  /// The current configuration of the root volume for fleet instances, including
  /// the storage size in GB.
  final VolumeConfig? rootVolumeConfig;

  /// The S3 location of the session scripts configuration zip file. This only
  /// applies to Elastic fleets.
  final S3Location? sessionScriptS3Location;

  /// The WorkSpaces Applications view that is displayed to your users when they
  /// stream from the fleet. When <code>APP</code> is specified, only the windows
  /// of applications opened by users display. When <code>DESKTOP</code> is
  /// specified, the standard desktop that is provided by the operating system
  /// displays.
  ///
  /// The default value is <code>APP</code>.
  final StreamView? streamView;

  /// The USB device filter strings associated with the fleet.
  final List<String>? usbDeviceFilterStrings;

  /// The VPC configuration for the fleet.
  final VpcConfig? vpcConfig;

  Fleet({
    required this.arn,
    required this.computeCapacityStatus,
    required this.instanceType,
    required this.name,
    required this.state,
    this.createdTime,
    this.description,
    this.disableIMDSV1,
    this.disconnectTimeoutInSeconds,
    this.displayName,
    this.domainJoinInfo,
    this.enableDefaultInternetAccess,
    this.fleetErrors,
    this.fleetType,
    this.iamRoleArn,
    this.idleDisconnectTimeoutInSeconds,
    this.imageArn,
    this.imageName,
    this.maxConcurrentSessions,
    this.maxSessionsPerInstance,
    this.maxUserDurationInSeconds,
    this.platform,
    this.rootVolumeConfig,
    this.sessionScriptS3Location,
    this.streamView,
    this.usbDeviceFilterStrings,
    this.vpcConfig,
  });

  factory Fleet.fromJson(Map<String, dynamic> json) {
    return Fleet(
      arn: (json['Arn'] as String?) ?? '',
      computeCapacityStatus: ComputeCapacityStatus.fromJson(
          (json['ComputeCapacityStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      instanceType: (json['InstanceType'] as String?) ?? '',
      name: (json['Name'] as String?) ?? '',
      state: FleetState.fromString((json['State'] as String?) ?? ''),
      createdTime: timeStampFromJson(json['CreatedTime']),
      description: json['Description'] as String?,
      disableIMDSV1: json['DisableIMDSV1'] as bool?,
      disconnectTimeoutInSeconds: json['DisconnectTimeoutInSeconds'] as int?,
      displayName: json['DisplayName'] as String?,
      domainJoinInfo: json['DomainJoinInfo'] != null
          ? DomainJoinInfo.fromJson(
              json['DomainJoinInfo'] as Map<String, dynamic>)
          : null,
      enableDefaultInternetAccess: json['EnableDefaultInternetAccess'] as bool?,
      fleetErrors: (json['FleetErrors'] as List?)
          ?.nonNulls
          .map((e) => FleetError.fromJson(e as Map<String, dynamic>))
          .toList(),
      fleetType: (json['FleetType'] as String?)?.let(FleetType.fromString),
      iamRoleArn: json['IamRoleArn'] as String?,
      idleDisconnectTimeoutInSeconds:
          json['IdleDisconnectTimeoutInSeconds'] as int?,
      imageArn: json['ImageArn'] as String?,
      imageName: json['ImageName'] as String?,
      maxConcurrentSessions: json['MaxConcurrentSessions'] as int?,
      maxSessionsPerInstance: json['MaxSessionsPerInstance'] as int?,
      maxUserDurationInSeconds: json['MaxUserDurationInSeconds'] as int?,
      platform: (json['Platform'] as String?)?.let(PlatformType.fromString),
      rootVolumeConfig: json['RootVolumeConfig'] != null
          ? VolumeConfig.fromJson(
              json['RootVolumeConfig'] as Map<String, dynamic>)
          : null,
      sessionScriptS3Location: json['SessionScriptS3Location'] != null
          ? S3Location.fromJson(
              json['SessionScriptS3Location'] as Map<String, dynamic>)
          : null,
      streamView: (json['StreamView'] as String?)?.let(StreamView.fromString),
      usbDeviceFilterStrings: (json['UsbDeviceFilterStrings'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      vpcConfig: json['VpcConfig'] != null
          ? VpcConfig.fromJson(json['VpcConfig'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final computeCapacityStatus = this.computeCapacityStatus;
    final instanceType = this.instanceType;
    final name = this.name;
    final state = this.state;
    final createdTime = this.createdTime;
    final description = this.description;
    final disableIMDSV1 = this.disableIMDSV1;
    final disconnectTimeoutInSeconds = this.disconnectTimeoutInSeconds;
    final displayName = this.displayName;
    final domainJoinInfo = this.domainJoinInfo;
    final enableDefaultInternetAccess = this.enableDefaultInternetAccess;
    final fleetErrors = this.fleetErrors;
    final fleetType = this.fleetType;
    final iamRoleArn = this.iamRoleArn;
    final idleDisconnectTimeoutInSeconds = this.idleDisconnectTimeoutInSeconds;
    final imageArn = this.imageArn;
    final imageName = this.imageName;
    final maxConcurrentSessions = this.maxConcurrentSessions;
    final maxSessionsPerInstance = this.maxSessionsPerInstance;
    final maxUserDurationInSeconds = this.maxUserDurationInSeconds;
    final platform = this.platform;
    final rootVolumeConfig = this.rootVolumeConfig;
    final sessionScriptS3Location = this.sessionScriptS3Location;
    final streamView = this.streamView;
    final usbDeviceFilterStrings = this.usbDeviceFilterStrings;
    final vpcConfig = this.vpcConfig;
    return {
      'Arn': arn,
      'ComputeCapacityStatus': computeCapacityStatus,
      'InstanceType': instanceType,
      'Name': name,
      'State': state.value,
      if (createdTime != null) 'CreatedTime': unixTimestampToJson(createdTime),
      if (description != null) 'Description': description,
      if (disableIMDSV1 != null) 'DisableIMDSV1': disableIMDSV1,
      if (disconnectTimeoutInSeconds != null)
        'DisconnectTimeoutInSeconds': disconnectTimeoutInSeconds,
      if (displayName != null) 'DisplayName': displayName,
      if (domainJoinInfo != null) 'DomainJoinInfo': domainJoinInfo,
      if (enableDefaultInternetAccess != null)
        'EnableDefaultInternetAccess': enableDefaultInternetAccess,
      if (fleetErrors != null) 'FleetErrors': fleetErrors,
      if (fleetType != null) 'FleetType': fleetType.value,
      if (iamRoleArn != null) 'IamRoleArn': iamRoleArn,
      if (idleDisconnectTimeoutInSeconds != null)
        'IdleDisconnectTimeoutInSeconds': idleDisconnectTimeoutInSeconds,
      if (imageArn != null) 'ImageArn': imageArn,
      if (imageName != null) 'ImageName': imageName,
      if (maxConcurrentSessions != null)
        'MaxConcurrentSessions': maxConcurrentSessions,
      if (maxSessionsPerInstance != null)
        'MaxSessionsPerInstance': maxSessionsPerInstance,
      if (maxUserDurationInSeconds != null)
        'MaxUserDurationInSeconds': maxUserDurationInSeconds,
      if (platform != null) 'Platform': platform.value,
      if (rootVolumeConfig != null) 'RootVolumeConfig': rootVolumeConfig,
      if (sessionScriptS3Location != null)
        'SessionScriptS3Location': sessionScriptS3Location,
      if (streamView != null) 'StreamView': streamView.value,
      if (usbDeviceFilterStrings != null)
        'UsbDeviceFilterStrings': usbDeviceFilterStrings,
      if (vpcConfig != null) 'VpcConfig': vpcConfig,
    };
  }
}

/// @nodoc
class FleetType {
  static const alwaysOn = FleetType._('ALWAYS_ON');
  static const onDemand = FleetType._('ON_DEMAND');
  static const elastic = FleetType._('ELASTIC');

  final String value;

  const FleetType._(this.value);

  static const values = [alwaysOn, onDemand, elastic];

  static FleetType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => FleetType._(value));

  @override
  bool operator ==(other) => other is FleetType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the capacity status for a fleet.
///
/// @nodoc
class ComputeCapacityStatus {
  /// The desired number of streaming instances.
  final int desired;

  /// The number of user sessions currently being used for streaming sessions.
  /// This only applies to multi-session fleets.
  final int? activeUserSessions;

  /// The total number of session slots that are available for streaming or are
  /// currently streaming.
  ///
  /// ActualUserSessionCapacity = AvailableUserSessionCapacity +
  /// ActiveUserSessions
  ///
  /// This only applies to multi-session fleets.
  final int? actualUserSessions;

  /// The number of currently available instances that can be used to stream
  /// sessions.
  final int? available;

  /// The number of idle session slots currently available for user sessions.
  ///
  /// AvailableUserSessionCapacity = ActualUserSessionCapacity -
  /// ActiveUserSessions
  ///
  /// This only applies to multi-session fleets.
  final int? availableUserSessions;

  /// The total number of sessions slots that are either running or pending. This
  /// represents the total number of concurrent streaming sessions your fleet can
  /// support in a steady state.
  ///
  /// DesiredUserSessionCapacity = ActualUserSessionCapacity +
  /// PendingUserSessionCapacity
  ///
  /// This only applies to multi-session fleets.
  final int? desiredUserSessions;

  /// The number of active user sessions on instances in drain mode. This only
  /// applies to multi-session fleets.
  final int? drainModeActiveUserSessions;

  /// The number of unused session slots on instances in drain mode that cannot be
  /// used for user session provisioning. This only applies to multi-session
  /// fleets.
  final int? drainModeUnusedUserSessions;

  /// The number of instances in drain mode. This only applies to multi-session
  /// fleets.
  final int? draining;

  /// The number of instances in use for streaming.
  final int? inUse;

  /// The total number of simultaneous streaming instances that are running.
  final int? running;

  ComputeCapacityStatus({
    required this.desired,
    this.activeUserSessions,
    this.actualUserSessions,
    this.available,
    this.availableUserSessions,
    this.desiredUserSessions,
    this.drainModeActiveUserSessions,
    this.drainModeUnusedUserSessions,
    this.draining,
    this.inUse,
    this.running,
  });

  factory ComputeCapacityStatus.fromJson(Map<String, dynamic> json) {
    return ComputeCapacityStatus(
      desired: (json['Desired'] as int?) ?? 0,
      activeUserSessions: json['ActiveUserSessions'] as int?,
      actualUserSessions: json['ActualUserSessions'] as int?,
      available: json['Available'] as int?,
      availableUserSessions: json['AvailableUserSessions'] as int?,
      desiredUserSessions: json['DesiredUserSessions'] as int?,
      drainModeActiveUserSessions: json['DrainModeActiveUserSessions'] as int?,
      drainModeUnusedUserSessions: json['DrainModeUnusedUserSessions'] as int?,
      draining: json['Draining'] as int?,
      inUse: json['InUse'] as int?,
      running: json['Running'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final desired = this.desired;
    final activeUserSessions = this.activeUserSessions;
    final actualUserSessions = this.actualUserSessions;
    final available = this.available;
    final availableUserSessions = this.availableUserSessions;
    final desiredUserSessions = this.desiredUserSessions;
    final drainModeActiveUserSessions = this.drainModeActiveUserSessions;
    final drainModeUnusedUserSessions = this.drainModeUnusedUserSessions;
    final draining = this.draining;
    final inUse = this.inUse;
    final running = this.running;
    return {
      'Desired': desired,
      if (activeUserSessions != null) 'ActiveUserSessions': activeUserSessions,
      if (actualUserSessions != null) 'ActualUserSessions': actualUserSessions,
      if (available != null) 'Available': available,
      if (availableUserSessions != null)
        'AvailableUserSessions': availableUserSessions,
      if (desiredUserSessions != null)
        'DesiredUserSessions': desiredUserSessions,
      if (drainModeActiveUserSessions != null)
        'DrainModeActiveUserSessions': drainModeActiveUserSessions,
      if (drainModeUnusedUserSessions != null)
        'DrainModeUnusedUserSessions': drainModeUnusedUserSessions,
      if (draining != null) 'Draining': draining,
      if (inUse != null) 'InUse': inUse,
      if (running != null) 'Running': running,
    };
  }
}

/// @nodoc
class FleetState {
  static const starting = FleetState._('STARTING');
  static const running = FleetState._('RUNNING');
  static const stopping = FleetState._('STOPPING');
  static const stopped = FleetState._('STOPPED');

  final String value;

  const FleetState._(this.value);

  static const values = [starting, running, stopping, stopped];

  static FleetState fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => FleetState._(value));

  @override
  bool operator ==(other) => other is FleetState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes VPC configuration information for fleets and image builders.
///
/// @nodoc
class VpcConfig {
  /// The identifiers of the security groups for the fleet or image builder.
  final List<String>? securityGroupIds;

  /// The identifiers of the subnets to which a network interface is attached from
  /// the fleet instance or image builder instance. Fleet instances use one or
  /// more subnets. Image builder instances use one subnet.
  final List<String>? subnetIds;

  VpcConfig({
    this.securityGroupIds,
    this.subnetIds,
  });

  factory VpcConfig.fromJson(Map<String, dynamic> json) {
    return VpcConfig(
      securityGroupIds: (json['SecurityGroupIds'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      subnetIds: (json['SubnetIds'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final securityGroupIds = this.securityGroupIds;
    final subnetIds = this.subnetIds;
    return {
      if (securityGroupIds != null) 'SecurityGroupIds': securityGroupIds,
      if (subnetIds != null) 'SubnetIds': subnetIds,
    };
  }
}

/// Describes the configuration information required to join fleets and image
/// builders to Microsoft Active Directory domains.
///
/// @nodoc
class DomainJoinInfo {
  /// The fully qualified name of the directory (for example, corp.example.com).
  final String? directoryName;

  /// The distinguished name of the organizational unit for computer accounts.
  final String? organizationalUnitDistinguishedName;

  DomainJoinInfo({
    this.directoryName,
    this.organizationalUnitDistinguishedName,
  });

  factory DomainJoinInfo.fromJson(Map<String, dynamic> json) {
    return DomainJoinInfo(
      directoryName: json['DirectoryName'] as String?,
      organizationalUnitDistinguishedName:
          json['OrganizationalUnitDistinguishedName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final directoryName = this.directoryName;
    final organizationalUnitDistinguishedName =
        this.organizationalUnitDistinguishedName;
    return {
      if (directoryName != null) 'DirectoryName': directoryName,
      if (organizationalUnitDistinguishedName != null)
        'OrganizationalUnitDistinguishedName':
            organizationalUnitDistinguishedName,
    };
  }
}

/// @nodoc
class StreamView {
  static const app = StreamView._('APP');
  static const desktop = StreamView._('DESKTOP');

  final String value;

  const StreamView._(this.value);

  static const values = [app, desktop];

  static StreamView fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => StreamView._(value));

  @override
  bool operator ==(other) => other is StreamView && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class PlatformType {
  static const windows = PlatformType._('WINDOWS');
  static const windowsServer_2016 = PlatformType._('WINDOWS_SERVER_2016');
  static const windowsServer_2019 = PlatformType._('WINDOWS_SERVER_2019');
  static const windowsServer_2022 = PlatformType._('WINDOWS_SERVER_2022');
  static const windowsServer_2025 = PlatformType._('WINDOWS_SERVER_2025');
  static const amazonLinux2 = PlatformType._('AMAZON_LINUX2');
  static const rhel8 = PlatformType._('RHEL8');
  static const rockyLinux8 = PlatformType._('ROCKY_LINUX8');
  static const ubuntuPro_2404 = PlatformType._('UBUNTU_PRO_2404');

  final String value;

  const PlatformType._(this.value);

  static const values = [
    windows,
    windowsServer_2016,
    windowsServer_2019,
    windowsServer_2022,
    windowsServer_2025,
    amazonLinux2,
    rhel8,
    rockyLinux8,
    ubuntuPro_2404
  ];

  static PlatformType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => PlatformType._(value));

  @override
  bool operator ==(other) => other is PlatformType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Configuration for the root volume of fleet instances and image builders.
/// This allows you to customize the storage capacity beyond the default 200 GB.
///
/// @nodoc
class VolumeConfig {
  /// The size of the root volume in GB. Valid range is 200-500 GB. The default is
  /// 200 GB, which is included in the hourly instance rate. Additional storage
  /// beyond 200 GB incurs extra charges and applies to instances regardless of
  /// their running state.
  final int? volumeSizeInGb;

  VolumeConfig({
    this.volumeSizeInGb,
  });

  factory VolumeConfig.fromJson(Map<String, dynamic> json) {
    return VolumeConfig(
      volumeSizeInGb: json['VolumeSizeInGb'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final volumeSizeInGb = this.volumeSizeInGb;
    return {
      if (volumeSizeInGb != null) 'VolumeSizeInGb': volumeSizeInGb,
    };
  }
}

/// Describes a fleet error.
///
/// @nodoc
class FleetError {
  /// The error code.
  final FleetErrorCode? errorCode;

  /// The error message.
  final String? errorMessage;

  FleetError({
    this.errorCode,
    this.errorMessage,
  });

  factory FleetError.fromJson(Map<String, dynamic> json) {
    return FleetError(
      errorCode: (json['ErrorCode'] as String?)?.let(FleetErrorCode.fromString),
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
class FleetErrorCode {
  static const iamServiceRoleMissingEniDescribeAction =
      FleetErrorCode._('IAM_SERVICE_ROLE_MISSING_ENI_DESCRIBE_ACTION');
  static const iamServiceRoleMissingEniCreateAction =
      FleetErrorCode._('IAM_SERVICE_ROLE_MISSING_ENI_CREATE_ACTION');
  static const iamServiceRoleMissingEniDeleteAction =
      FleetErrorCode._('IAM_SERVICE_ROLE_MISSING_ENI_DELETE_ACTION');
  static const networkInterfaceLimitExceeded =
      FleetErrorCode._('NETWORK_INTERFACE_LIMIT_EXCEEDED');
  static const internalServiceError =
      FleetErrorCode._('INTERNAL_SERVICE_ERROR');
  static const iamServiceRoleIsMissing =
      FleetErrorCode._('IAM_SERVICE_ROLE_IS_MISSING');
  static const machineRoleIsMissing =
      FleetErrorCode._('MACHINE_ROLE_IS_MISSING');
  static const stsDisabledInRegion = FleetErrorCode._('STS_DISABLED_IN_REGION');
  static const subnetHasInsufficientIpAddresses =
      FleetErrorCode._('SUBNET_HAS_INSUFFICIENT_IP_ADDRESSES');
  static const iamServiceRoleMissingDescribeSubnetAction =
      FleetErrorCode._('IAM_SERVICE_ROLE_MISSING_DESCRIBE_SUBNET_ACTION');
  static const subnetNotFound = FleetErrorCode._('SUBNET_NOT_FOUND');
  static const imageNotFound = FleetErrorCode._('IMAGE_NOT_FOUND');
  static const invalidSubnetConfiguration =
      FleetErrorCode._('INVALID_SUBNET_CONFIGURATION');
  static const securityGroupsNotFound =
      FleetErrorCode._('SECURITY_GROUPS_NOT_FOUND');
  static const igwNotAttached = FleetErrorCode._('IGW_NOT_ATTACHED');
  static const iamServiceRoleMissingDescribeSecurityGroupsAction =
      FleetErrorCode._(
          'IAM_SERVICE_ROLE_MISSING_DESCRIBE_SECURITY_GROUPS_ACTION');
  static const fleetStopped = FleetErrorCode._('FLEET_STOPPED');
  static const fleetInstanceProvisioningFailure =
      FleetErrorCode._('FLEET_INSTANCE_PROVISIONING_FAILURE');
  static const domainJoinErrorFileNotFound =
      FleetErrorCode._('DOMAIN_JOIN_ERROR_FILE_NOT_FOUND');
  static const domainJoinErrorAccessDenied =
      FleetErrorCode._('DOMAIN_JOIN_ERROR_ACCESS_DENIED');
  static const domainJoinErrorLogonFailure =
      FleetErrorCode._('DOMAIN_JOIN_ERROR_LOGON_FAILURE');
  static const domainJoinErrorInvalidParameter =
      FleetErrorCode._('DOMAIN_JOIN_ERROR_INVALID_PARAMETER');
  static const domainJoinErrorMoreData =
      FleetErrorCode._('DOMAIN_JOIN_ERROR_MORE_DATA');
  static const domainJoinErrorNoSuchDomain =
      FleetErrorCode._('DOMAIN_JOIN_ERROR_NO_SUCH_DOMAIN');
  static const domainJoinErrorNotSupported =
      FleetErrorCode._('DOMAIN_JOIN_ERROR_NOT_SUPPORTED');
  static const domainJoinNerrInvalidWorkgroupName =
      FleetErrorCode._('DOMAIN_JOIN_NERR_INVALID_WORKGROUP_NAME');
  static const domainJoinNerrWorkstationNotStarted =
      FleetErrorCode._('DOMAIN_JOIN_NERR_WORKSTATION_NOT_STARTED');
  static const domainJoinErrorDsMachineAccountQuotaExceeded =
      FleetErrorCode._('DOMAIN_JOIN_ERROR_DS_MACHINE_ACCOUNT_QUOTA_EXCEEDED');
  static const domainJoinNerrPasswordExpired =
      FleetErrorCode._('DOMAIN_JOIN_NERR_PASSWORD_EXPIRED');
  static const domainJoinInternalServiceError =
      FleetErrorCode._('DOMAIN_JOIN_INTERNAL_SERVICE_ERROR');
  static const validationError = FleetErrorCode._('VALIDATION_ERROR');

  final String value;

  const FleetErrorCode._(this.value);

  static const values = [
    iamServiceRoleMissingEniDescribeAction,
    iamServiceRoleMissingEniCreateAction,
    iamServiceRoleMissingEniDeleteAction,
    networkInterfaceLimitExceeded,
    internalServiceError,
    iamServiceRoleIsMissing,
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
    fleetStopped,
    fleetInstanceProvisioningFailure,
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
    validationError
  ];

  static FleetErrorCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => FleetErrorCode._(value));

  @override
  bool operator ==(other) => other is FleetErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the capacity for a fleet.
///
/// @nodoc
class ComputeCapacity {
  /// The desired number of streaming instances.
  final int? desiredInstances;

  /// The desired number of user sessions for a multi-session fleet. This is not
  /// allowed for single-session fleets.
  ///
  /// When you create a fleet, you must set either the DesiredSessions or
  /// DesiredInstances attribute, based on the type of fleet you create. You can’t
  /// define both attributes or leave both attributes blank.
  final int? desiredSessions;

  ComputeCapacity({
    this.desiredInstances,
    this.desiredSessions,
  });

  Map<String, dynamic> toJson() {
    final desiredInstances = this.desiredInstances;
    final desiredSessions = this.desiredSessions;
    return {
      if (desiredInstances != null) 'DesiredInstances': desiredInstances,
      if (desiredSessions != null) 'DesiredSessions': desiredSessions,
    };
  }
}

/// The fleet attribute.
///
/// @nodoc
class FleetAttribute {
  static const vpcConfiguration = FleetAttribute._('VPC_CONFIGURATION');
  static const vpcConfigurationSecurityGroupIds =
      FleetAttribute._('VPC_CONFIGURATION_SECURITY_GROUP_IDS');
  static const domainJoinInfo = FleetAttribute._('DOMAIN_JOIN_INFO');
  static const iamRoleArn = FleetAttribute._('IAM_ROLE_ARN');
  static const usbDeviceFilterStrings =
      FleetAttribute._('USB_DEVICE_FILTER_STRINGS');
  static const sessionScriptS3Location =
      FleetAttribute._('SESSION_SCRIPT_S3_LOCATION');
  static const maxSessionsPerInstance =
      FleetAttribute._('MAX_SESSIONS_PER_INSTANCE');
  static const volumeConfiguration = FleetAttribute._('VOLUME_CONFIGURATION');

  final String value;

  const FleetAttribute._(this.value);

  static const values = [
    vpcConfiguration,
    vpcConfigurationSecurityGroupIds,
    domainJoinInfo,
    iamRoleArn,
    usbDeviceFilterStrings,
    sessionScriptS3Location,
    maxSessionsPerInstance,
    volumeConfiguration
  ];

  static FleetAttribute fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => FleetAttribute._(value));

  @override
  bool operator ==(other) => other is FleetAttribute && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Specifies an entitlement. Entitlements control access to specific
/// applications within a stack, based on user attributes. Entitlements apply to
/// SAML 2.0 federated user identities. WorkSpaces Applications user pool and
/// streaming URL users are entitled to all applications in a stack.
/// Entitlements don't apply to the desktop stream view application, or to
/// applications managed by a dynamic app provider using the Dynamic Application
/// Framework.
///
/// @nodoc
class Entitlement {
  /// Specifies whether all or selected apps are entitled.
  final AppVisibility appVisibility;

  /// The attributes of the entitlement.
  final List<EntitlementAttribute> attributes;

  /// The name of the entitlement.
  final String name;

  /// The name of the stack with which the entitlement is associated.
  final String stackName;

  /// The time when the entitlement was created.
  final DateTime? createdTime;

  /// The description of the entitlement.
  final String? description;

  /// The time when the entitlement was last modified.
  final DateTime? lastModifiedTime;

  Entitlement({
    required this.appVisibility,
    required this.attributes,
    required this.name,
    required this.stackName,
    this.createdTime,
    this.description,
    this.lastModifiedTime,
  });

  factory Entitlement.fromJson(Map<String, dynamic> json) {
    return Entitlement(
      appVisibility:
          AppVisibility.fromString((json['AppVisibility'] as String?) ?? ''),
      attributes: ((json['Attributes'] as List?) ?? const [])
          .nonNulls
          .map((e) => EntitlementAttribute.fromJson(e as Map<String, dynamic>))
          .toList(),
      name: (json['Name'] as String?) ?? '',
      stackName: (json['StackName'] as String?) ?? '',
      createdTime: timeStampFromJson(json['CreatedTime']),
      description: json['Description'] as String?,
      lastModifiedTime: timeStampFromJson(json['LastModifiedTime']),
    );
  }

  Map<String, dynamic> toJson() {
    final appVisibility = this.appVisibility;
    final attributes = this.attributes;
    final name = this.name;
    final stackName = this.stackName;
    final createdTime = this.createdTime;
    final description = this.description;
    final lastModifiedTime = this.lastModifiedTime;
    return {
      'AppVisibility': appVisibility.value,
      'Attributes': attributes,
      'Name': name,
      'StackName': stackName,
      if (createdTime != null) 'CreatedTime': unixTimestampToJson(createdTime),
      if (description != null) 'Description': description,
      if (lastModifiedTime != null)
        'LastModifiedTime': unixTimestampToJson(lastModifiedTime),
    };
  }
}

/// @nodoc
class AppVisibility {
  static const all = AppVisibility._('ALL');
  static const associated = AppVisibility._('ASSOCIATED');

  final String value;

  const AppVisibility._(this.value);

  static const values = [all, associated];

  static AppVisibility fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AppVisibility._(value));

  @override
  bool operator ==(other) => other is AppVisibility && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// An attribute associated with an entitlement. Application entitlements work
/// by matching a supported SAML 2.0 attribute name to a value when a user
/// identity federates to a WorkSpaces Applications SAML application.
///
/// @nodoc
class EntitlementAttribute {
  /// A supported AWS IAM SAML <code>PrincipalTag</code> attribute that is matched
  /// to the associated value when a user identity federates into a WorkSpaces
  /// Applications SAML application.
  ///
  /// The following are valid values:
  ///
  /// <ul>
  /// <li>
  /// roles
  /// </li>
  /// <li>
  /// department
  /// </li>
  /// <li>
  /// organization
  /// </li>
  /// <li>
  /// groups
  /// </li>
  /// <li>
  /// title
  /// </li>
  /// <li>
  /// costCenter
  /// </li>
  /// <li>
  /// userType
  /// </li>
  /// </ul>
  ///
  final String name;

  /// A value that is matched to a supported SAML attribute name when a user
  /// identity federates into a WorkSpaces Applications SAML application.
  final String value;

  EntitlementAttribute({
    required this.name,
    required this.value,
  });

  factory EntitlementAttribute.fromJson(Map<String, dynamic> json) {
    return EntitlementAttribute(
      name: (json['Name'] as String?) ?? '',
      value: (json['Value'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final value = this.value;
    return {
      'Name': name,
      'Value': value,
    };
  }
}

/// Describes the configuration information required to join fleets and image
/// builders to Microsoft Active Directory domains.
///
/// @nodoc
class DirectoryConfig {
  /// The fully qualified name of the directory (for example, corp.example.com).
  final String directoryName;

  /// The certificate-based authentication properties used to authenticate SAML
  /// 2.0 Identity Provider (IdP) user identities to Active Directory
  /// domain-joined streaming instances. Fallback is turned on by default when
  /// certificate-based authentication is <b>Enabled</b> . Fallback allows users
  /// to log in using their AD domain password if certificate-based authentication
  /// is unsuccessful, or to unlock a desktop lock screen.
  /// <b>Enabled_no_directory_login_fallback</b> enables certificate-based
  /// authentication, but does not allow users to log in using their AD domain
  /// password. Users will be disconnected to re-authenticate using certificates.
  final CertificateBasedAuthProperties? certificateBasedAuthProperties;

  /// The time the directory configuration was created.
  final DateTime? createdTime;

  /// The distinguished names of the organizational units for computer accounts.
  final List<String>? organizationalUnitDistinguishedNames;

  /// The credentials for the service account used by the fleet or image builder
  /// to connect to the directory.
  final ServiceAccountCredentials? serviceAccountCredentials;

  DirectoryConfig({
    required this.directoryName,
    this.certificateBasedAuthProperties,
    this.createdTime,
    this.organizationalUnitDistinguishedNames,
    this.serviceAccountCredentials,
  });

  factory DirectoryConfig.fromJson(Map<String, dynamic> json) {
    return DirectoryConfig(
      directoryName: (json['DirectoryName'] as String?) ?? '',
      certificateBasedAuthProperties: json['CertificateBasedAuthProperties'] !=
              null
          ? CertificateBasedAuthProperties.fromJson(
              json['CertificateBasedAuthProperties'] as Map<String, dynamic>)
          : null,
      createdTime: timeStampFromJson(json['CreatedTime']),
      organizationalUnitDistinguishedNames:
          (json['OrganizationalUnitDistinguishedNames'] as List?)
              ?.nonNulls
              .map((e) => e as String)
              .toList(),
      serviceAccountCredentials: json['ServiceAccountCredentials'] != null
          ? ServiceAccountCredentials.fromJson(
              json['ServiceAccountCredentials'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final directoryName = this.directoryName;
    final certificateBasedAuthProperties = this.certificateBasedAuthProperties;
    final createdTime = this.createdTime;
    final organizationalUnitDistinguishedNames =
        this.organizationalUnitDistinguishedNames;
    final serviceAccountCredentials = this.serviceAccountCredentials;
    return {
      'DirectoryName': directoryName,
      if (certificateBasedAuthProperties != null)
        'CertificateBasedAuthProperties': certificateBasedAuthProperties,
      if (createdTime != null) 'CreatedTime': unixTimestampToJson(createdTime),
      if (organizationalUnitDistinguishedNames != null)
        'OrganizationalUnitDistinguishedNames':
            organizationalUnitDistinguishedNames,
      if (serviceAccountCredentials != null)
        'ServiceAccountCredentials': serviceAccountCredentials,
    };
  }
}

/// Describes the credentials for the service account used by the fleet or image
/// builder to connect to the directory.
///
/// @nodoc
class ServiceAccountCredentials {
  /// The user name of the account. This account must have the following
  /// privileges: create computer objects, join computers to the domain, and
  /// change/reset the password on descendant computer objects for the
  /// organizational units specified.
  final String accountName;

  /// The password for the account.
  final String accountPassword;

  ServiceAccountCredentials({
    required this.accountName,
    required this.accountPassword,
  });

  factory ServiceAccountCredentials.fromJson(Map<String, dynamic> json) {
    return ServiceAccountCredentials(
      accountName: (json['AccountName'] as String?) ?? '',
      accountPassword: (json['AccountPassword'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final accountName = this.accountName;
    final accountPassword = this.accountPassword;
    return {
      'AccountName': accountName,
      'AccountPassword': accountPassword,
    };
  }
}

/// The certificate-based authentication properties used to authenticate SAML
/// 2.0 Identity Provider (IdP) user identities to Active Directory
/// domain-joined streaming instances. Fallback is turned on by default when
/// certificate-based authentication is <b>Enabled</b> . Fallback allows users
/// to log in using their AD domain password if certificate-based authentication
/// is unsuccessful, or to unlock a desktop lock screen.
/// <b>Enabled_no_directory_login_fallback</b> enables certificate-based
/// authentication, but does not allow users to log in using their AD domain
/// password. Users will be disconnected to re-authenticate using certificates.
///
/// @nodoc
class CertificateBasedAuthProperties {
  /// The ARN of the AWS Certificate Manager Private CA resource.
  final String? certificateAuthorityArn;

  /// The status of the certificate-based authentication properties.
  final CertificateBasedAuthStatus? status;

  CertificateBasedAuthProperties({
    this.certificateAuthorityArn,
    this.status,
  });

  factory CertificateBasedAuthProperties.fromJson(Map<String, dynamic> json) {
    return CertificateBasedAuthProperties(
      certificateAuthorityArn: json['CertificateAuthorityArn'] as String?,
      status: (json['Status'] as String?)
          ?.let(CertificateBasedAuthStatus.fromString),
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
class CertificateBasedAuthStatus {
  static const disabled = CertificateBasedAuthStatus._('DISABLED');
  static const enabled = CertificateBasedAuthStatus._('ENABLED');
  static const enabledNoDirectoryLoginFallback =
      CertificateBasedAuthStatus._('ENABLED_NO_DIRECTORY_LOGIN_FALLBACK');

  final String value;

  const CertificateBasedAuthStatus._(this.value);

  static const values = [disabled, enabled, enabledNoDirectoryLoginFallback];

  static CertificateBasedAuthStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => CertificateBasedAuthStatus._(value));

  @override
  bool operator ==(other) =>
      other is CertificateBasedAuthStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes an application in the application catalog.
///
/// @nodoc
class Application {
  /// The app block ARN of the application.
  final String? appBlockArn;

  /// The ARN of the application.
  final String? arn;

  /// The time at which the application was created within the app block.
  final DateTime? createdTime;

  /// The description of the application.
  final String? description;

  /// The application name to display.
  final String? displayName;

  /// If there is a problem, the application can be disabled after image creation.
  final bool? enabled;

  /// The S3 location of the application icon.
  final S3Location? iconS3Location;

  /// The URL for the application icon. This URL might be time-limited.
  final String? iconURL;

  /// The instance families for the application.
  final List<String>? instanceFamilies;

  /// The arguments that are passed to the application at launch.
  final String? launchParameters;

  /// The path to the application executable in the instance.
  final String? launchPath;

  /// Additional attributes that describe the application.
  final Map<String, String>? metadata;

  /// The name of the application.
  final String? name;

  /// The platforms on which the application can run.
  final List<PlatformType>? platforms;

  /// The working directory for the application.
  final String? workingDirectory;

  Application({
    this.appBlockArn,
    this.arn,
    this.createdTime,
    this.description,
    this.displayName,
    this.enabled,
    this.iconS3Location,
    this.iconURL,
    this.instanceFamilies,
    this.launchParameters,
    this.launchPath,
    this.metadata,
    this.name,
    this.platforms,
    this.workingDirectory,
  });

  factory Application.fromJson(Map<String, dynamic> json) {
    return Application(
      appBlockArn: json['AppBlockArn'] as String?,
      arn: json['Arn'] as String?,
      createdTime: timeStampFromJson(json['CreatedTime']),
      description: json['Description'] as String?,
      displayName: json['DisplayName'] as String?,
      enabled: json['Enabled'] as bool?,
      iconS3Location: json['IconS3Location'] != null
          ? S3Location.fromJson(json['IconS3Location'] as Map<String, dynamic>)
          : null,
      iconURL: json['IconURL'] as String?,
      instanceFamilies: (json['InstanceFamilies'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      launchParameters: json['LaunchParameters'] as String?,
      launchPath: json['LaunchPath'] as String?,
      metadata: (json['Metadata'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      name: json['Name'] as String?,
      platforms: (json['Platforms'] as List?)
          ?.nonNulls
          .map((e) => PlatformType.fromString((e as String)))
          .toList(),
      workingDirectory: json['WorkingDirectory'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appBlockArn = this.appBlockArn;
    final arn = this.arn;
    final createdTime = this.createdTime;
    final description = this.description;
    final displayName = this.displayName;
    final enabled = this.enabled;
    final iconS3Location = this.iconS3Location;
    final iconURL = this.iconURL;
    final instanceFamilies = this.instanceFamilies;
    final launchParameters = this.launchParameters;
    final launchPath = this.launchPath;
    final metadata = this.metadata;
    final name = this.name;
    final platforms = this.platforms;
    final workingDirectory = this.workingDirectory;
    return {
      if (appBlockArn != null) 'AppBlockArn': appBlockArn,
      if (arn != null) 'Arn': arn,
      if (createdTime != null) 'CreatedTime': unixTimestampToJson(createdTime),
      if (description != null) 'Description': description,
      if (displayName != null) 'DisplayName': displayName,
      if (enabled != null) 'Enabled': enabled,
      if (iconS3Location != null) 'IconS3Location': iconS3Location,
      if (iconURL != null) 'IconURL': iconURL,
      if (instanceFamilies != null) 'InstanceFamilies': instanceFamilies,
      if (launchParameters != null) 'LaunchParameters': launchParameters,
      if (launchPath != null) 'LaunchPath': launchPath,
      if (metadata != null) 'Metadata': metadata,
      if (name != null) 'Name': name,
      if (platforms != null)
        'Platforms': platforms.map((e) => e.value).toList(),
      if (workingDirectory != null) 'WorkingDirectory': workingDirectory,
    };
  }
}

/// @nodoc
class ApplicationAttribute {
  static const launchParameters = ApplicationAttribute._('LAUNCH_PARAMETERS');
  static const workingDirectory = ApplicationAttribute._('WORKING_DIRECTORY');

  final String value;

  const ApplicationAttribute._(this.value);

  static const values = [launchParameters, workingDirectory];

  static ApplicationAttribute fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ApplicationAttribute._(value));

  @override
  bool operator ==(other) =>
      other is ApplicationAttribute && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes an app block builder.
///
/// @nodoc
class AppBlockBuilder {
  /// The ARN of the app block builder.
  final String arn;

  /// The instance type of the app block builder.
  final String instanceType;

  /// The name of the app block builder.
  final String name;

  /// The platform of the app block builder.
  ///
  /// <code>WINDOWS_SERVER_2019</code> is the only valid value.
  final AppBlockBuilderPlatformType platform;

  /// The state of the app block builder.
  final AppBlockBuilderState state;

  /// The VPC configuration for the app block builder.
  final VpcConfig vpcConfig;

  /// The list of interface VPC endpoint (interface endpoint) objects.
  /// Administrators can connect to the app block builder only through the
  /// specified endpoints.
  final List<AccessEndpoint>? accessEndpoints;

  /// The app block builder errors.
  final List<ResourceError>? appBlockBuilderErrors;

  /// The creation time of the app block builder.
  final DateTime? createdTime;

  /// The description of the app block builder.
  final String? description;

  /// Indicates whether Instance Metadata Service Version 1 (IMDSv1) is disabled
  /// for the app block builder.
  final bool? disableIMDSV1;

  /// The display name of the app block builder.
  final String? displayName;

  /// Indicates whether default internet access is enabled for the app block
  /// builder.
  final bool? enableDefaultInternetAccess;

  /// The ARN of the IAM role that is applied to the app block builder.
  final String? iamRoleArn;

  /// The state change reason.
  final AppBlockBuilderStateChangeReason? stateChangeReason;

  AppBlockBuilder({
    required this.arn,
    required this.instanceType,
    required this.name,
    required this.platform,
    required this.state,
    required this.vpcConfig,
    this.accessEndpoints,
    this.appBlockBuilderErrors,
    this.createdTime,
    this.description,
    this.disableIMDSV1,
    this.displayName,
    this.enableDefaultInternetAccess,
    this.iamRoleArn,
    this.stateChangeReason,
  });

  factory AppBlockBuilder.fromJson(Map<String, dynamic> json) {
    return AppBlockBuilder(
      arn: (json['Arn'] as String?) ?? '',
      instanceType: (json['InstanceType'] as String?) ?? '',
      name: (json['Name'] as String?) ?? '',
      platform: AppBlockBuilderPlatformType.fromString(
          (json['Platform'] as String?) ?? ''),
      state: AppBlockBuilderState.fromString((json['State'] as String?) ?? ''),
      vpcConfig: VpcConfig.fromJson(
          (json['VpcConfig'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      accessEndpoints: (json['AccessEndpoints'] as List?)
          ?.nonNulls
          .map((e) => AccessEndpoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      appBlockBuilderErrors: (json['AppBlockBuilderErrors'] as List?)
          ?.nonNulls
          .map((e) => ResourceError.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdTime: timeStampFromJson(json['CreatedTime']),
      description: json['Description'] as String?,
      disableIMDSV1: json['DisableIMDSV1'] as bool?,
      displayName: json['DisplayName'] as String?,
      enableDefaultInternetAccess: json['EnableDefaultInternetAccess'] as bool?,
      iamRoleArn: json['IamRoleArn'] as String?,
      stateChangeReason: json['StateChangeReason'] != null
          ? AppBlockBuilderStateChangeReason.fromJson(
              json['StateChangeReason'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final instanceType = this.instanceType;
    final name = this.name;
    final platform = this.platform;
    final state = this.state;
    final vpcConfig = this.vpcConfig;
    final accessEndpoints = this.accessEndpoints;
    final appBlockBuilderErrors = this.appBlockBuilderErrors;
    final createdTime = this.createdTime;
    final description = this.description;
    final disableIMDSV1 = this.disableIMDSV1;
    final displayName = this.displayName;
    final enableDefaultInternetAccess = this.enableDefaultInternetAccess;
    final iamRoleArn = this.iamRoleArn;
    final stateChangeReason = this.stateChangeReason;
    return {
      'Arn': arn,
      'InstanceType': instanceType,
      'Name': name,
      'Platform': platform.value,
      'State': state.value,
      'VpcConfig': vpcConfig,
      if (accessEndpoints != null) 'AccessEndpoints': accessEndpoints,
      if (appBlockBuilderErrors != null)
        'AppBlockBuilderErrors': appBlockBuilderErrors,
      if (createdTime != null) 'CreatedTime': unixTimestampToJson(createdTime),
      if (description != null) 'Description': description,
      if (disableIMDSV1 != null) 'DisableIMDSV1': disableIMDSV1,
      if (displayName != null) 'DisplayName': displayName,
      if (enableDefaultInternetAccess != null)
        'EnableDefaultInternetAccess': enableDefaultInternetAccess,
      if (iamRoleArn != null) 'IamRoleArn': iamRoleArn,
      if (stateChangeReason != null) 'StateChangeReason': stateChangeReason,
    };
  }
}

/// @nodoc
class AppBlockBuilderPlatformType {
  static const windowsServer_2019 =
      AppBlockBuilderPlatformType._('WINDOWS_SERVER_2019');

  final String value;

  const AppBlockBuilderPlatformType._(this.value);

  static const values = [windowsServer_2019];

  static AppBlockBuilderPlatformType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AppBlockBuilderPlatformType._(value));

  @override
  bool operator ==(other) =>
      other is AppBlockBuilderPlatformType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AppBlockBuilderState {
  static const starting = AppBlockBuilderState._('STARTING');
  static const running = AppBlockBuilderState._('RUNNING');
  static const stopping = AppBlockBuilderState._('STOPPING');
  static const stopped = AppBlockBuilderState._('STOPPED');

  final String value;

  const AppBlockBuilderState._(this.value);

  static const values = [starting, running, stopping, stopped];

  static AppBlockBuilderState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AppBlockBuilderState._(value));

  @override
  bool operator ==(other) =>
      other is AppBlockBuilderState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the reason why the last app block builder state change occurred.
///
/// @nodoc
class AppBlockBuilderStateChangeReason {
  /// The state change reason code.
  final AppBlockBuilderStateChangeReasonCode? code;

  /// The state change reason message.
  final String? message;

  AppBlockBuilderStateChangeReason({
    this.code,
    this.message,
  });

  factory AppBlockBuilderStateChangeReason.fromJson(Map<String, dynamic> json) {
    return AppBlockBuilderStateChangeReason(
      code: (json['Code'] as String?)
          ?.let(AppBlockBuilderStateChangeReasonCode.fromString),
      message: json['Message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final code = this.code;
    final message = this.message;
    return {
      if (code != null) 'Code': code.value,
      if (message != null) 'Message': message,
    };
  }
}

/// @nodoc
class AppBlockBuilderStateChangeReasonCode {
  static const internalError =
      AppBlockBuilderStateChangeReasonCode._('INTERNAL_ERROR');

  final String value;

  const AppBlockBuilderStateChangeReasonCode._(this.value);

  static const values = [internalError];

  static AppBlockBuilderStateChangeReasonCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AppBlockBuilderStateChangeReasonCode._(value));

  @override
  bool operator ==(other) =>
      other is AppBlockBuilderStateChangeReasonCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes a resource error.
///
/// @nodoc
class ResourceError {
  /// The error code.
  final FleetErrorCode? errorCode;

  /// The error message.
  final String? errorMessage;

  /// The time the error occurred.
  final DateTime? errorTimestamp;

  ResourceError({
    this.errorCode,
    this.errorMessage,
    this.errorTimestamp,
  });

  factory ResourceError.fromJson(Map<String, dynamic> json) {
    return ResourceError(
      errorCode: (json['ErrorCode'] as String?)?.let(FleetErrorCode.fromString),
      errorMessage: json['ErrorMessage'] as String?,
      errorTimestamp: timeStampFromJson(json['ErrorTimestamp']),
    );
  }

  Map<String, dynamic> toJson() {
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    final errorTimestamp = this.errorTimestamp;
    return {
      if (errorCode != null) 'ErrorCode': errorCode.value,
      if (errorMessage != null) 'ErrorMessage': errorMessage,
      if (errorTimestamp != null)
        'ErrorTimestamp': unixTimestampToJson(errorTimestamp),
    };
  }
}

/// @nodoc
class AppBlockBuilderAttribute {
  static const iamRoleArn = AppBlockBuilderAttribute._('IAM_ROLE_ARN');
  static const accessEndpoints = AppBlockBuilderAttribute._('ACCESS_ENDPOINTS');
  static const vpcConfigurationSecurityGroupIds =
      AppBlockBuilderAttribute._('VPC_CONFIGURATION_SECURITY_GROUP_IDS');

  final String value;

  const AppBlockBuilderAttribute._(this.value);

  static const values = [
    iamRoleArn,
    accessEndpoints,
    vpcConfigurationSecurityGroupIds
  ];

  static AppBlockBuilderAttribute fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AppBlockBuilderAttribute._(value));

  @override
  bool operator ==(other) =>
      other is AppBlockBuilderAttribute && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes a virtual machine that is used to create an image.
///
/// @nodoc
class ImageBuilder {
  /// The name of the image builder.
  final String name;

  /// The list of virtual private cloud (VPC) interface endpoint objects.
  /// Administrators can connect to the image builder only through the specified
  /// endpoints.
  final List<AccessEndpoint>? accessEndpoints;

  /// The version of the WorkSpaces Applications agent that is currently being
  /// used by the image builder.
  final String? appstreamAgentVersion;

  /// The ARN for the image builder.
  final String? arn;

  /// The time stamp when the image builder was created.
  final DateTime? createdTime;

  /// The description to display.
  final String? description;

  /// Indicates whether Instance Metadata Service Version 1 (IMDSv1) is disabled
  /// for the image builder.
  final bool? disableIMDSV1;

  /// The image builder name to display.
  final String? displayName;

  /// The name of the directory and organizational unit (OU) to use to join the
  /// image builder to a Microsoft Active Directory domain.
  final DomainJoinInfo? domainJoinInfo;

  /// Enables or disables default internet access for the image builder.
  final bool? enableDefaultInternetAccess;

  /// The ARN of the IAM role that is applied to the image builder. To assume a
  /// role, the image builder calls the AWS Security Token Service (STS)
  /// <code>AssumeRole</code> API operation and passes the ARN of the role to use.
  /// The operation creates a new session with temporary credentials. WorkSpaces
  /// Applications retrieves the temporary credentials and creates the
  /// <b>appstream_machine_role</b> credential profile on the instance.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/appstream2/latest/developerguide/using-iam-roles-to-grant-permissions-to-applications-scripts-streaming-instances.html">Using
  /// an IAM Role to Grant Permissions to Applications and Scripts Running on
  /// WorkSpaces Applications Streaming Instances</a> in the <i>Amazon WorkSpaces
  /// Applications Administration Guide</i>.
  final String? iamRoleArn;

  /// The ARN of the image from which this builder was created.
  final String? imageArn;

  /// The image builder errors.
  final List<ResourceError>? imageBuilderErrors;

  /// The instance type for the image builder. The following instance types are
  /// available:
  ///
  /// <ul>
  /// <li>
  /// stream.standard.small
  /// </li>
  /// <li>
  /// stream.standard.medium
  /// </li>
  /// <li>
  /// stream.standard.large
  /// </li>
  /// <li>
  /// stream.compute.large
  /// </li>
  /// <li>
  /// stream.compute.xlarge
  /// </li>
  /// <li>
  /// stream.compute.2xlarge
  /// </li>
  /// <li>
  /// stream.compute.4xlarge
  /// </li>
  /// <li>
  /// stream.compute.8xlarge
  /// </li>
  /// <li>
  /// stream.memory.large
  /// </li>
  /// <li>
  /// stream.memory.xlarge
  /// </li>
  /// <li>
  /// stream.memory.2xlarge
  /// </li>
  /// <li>
  /// stream.memory.4xlarge
  /// </li>
  /// <li>
  /// stream.memory.8xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.large
  /// </li>
  /// <li>
  /// stream.memory.z1d.xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.2xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.3xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.6xlarge
  /// </li>
  /// <li>
  /// stream.memory.z1d.12xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.2xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.8xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.12xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g4dn.16xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.2xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.8xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.16xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.12xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g5.24xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.2xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.8xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.16xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.12xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6.24xlarge
  /// </li>
  /// <li>
  /// stream.graphics.gr6.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.gr6.8xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6f.large
  /// </li>
  /// <li>
  /// stream.graphics.g6f.xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6f.2xlarge
  /// </li>
  /// <li>
  /// stream.graphics.g6f.4xlarge
  /// </li>
  /// <li>
  /// stream.graphics.gr6f.4xlarge
  /// </li>
  /// </ul>
  final String? instanceType;

  /// Indicates whether the image builder is using the latest WorkSpaces
  /// Applications agent version or not.
  final LatestAppstreamAgentVersion? latestAppstreamAgentVersion;
  final NetworkAccessConfiguration? networkAccessConfiguration;

  /// The operating system platform of the image builder.
  final PlatformType? platform;

  /// The current configuration of the root volume for the image builder,
  /// including the storage size in GB.
  final VolumeConfig? rootVolumeConfig;

  /// The state of the image builder.
  final ImageBuilderState? state;

  /// The reason why the last state change occurred.
  final ImageBuilderStateChangeReason? stateChangeReason;

  /// The VPC configuration of the image builder.
  final VpcConfig? vpcConfig;

  ImageBuilder({
    required this.name,
    this.accessEndpoints,
    this.appstreamAgentVersion,
    this.arn,
    this.createdTime,
    this.description,
    this.disableIMDSV1,
    this.displayName,
    this.domainJoinInfo,
    this.enableDefaultInternetAccess,
    this.iamRoleArn,
    this.imageArn,
    this.imageBuilderErrors,
    this.instanceType,
    this.latestAppstreamAgentVersion,
    this.networkAccessConfiguration,
    this.platform,
    this.rootVolumeConfig,
    this.state,
    this.stateChangeReason,
    this.vpcConfig,
  });

  factory ImageBuilder.fromJson(Map<String, dynamic> json) {
    return ImageBuilder(
      name: (json['Name'] as String?) ?? '',
      accessEndpoints: (json['AccessEndpoints'] as List?)
          ?.nonNulls
          .map((e) => AccessEndpoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      appstreamAgentVersion: json['AppstreamAgentVersion'] as String?,
      arn: json['Arn'] as String?,
      createdTime: timeStampFromJson(json['CreatedTime']),
      description: json['Description'] as String?,
      disableIMDSV1: json['DisableIMDSV1'] as bool?,
      displayName: json['DisplayName'] as String?,
      domainJoinInfo: json['DomainJoinInfo'] != null
          ? DomainJoinInfo.fromJson(
              json['DomainJoinInfo'] as Map<String, dynamic>)
          : null,
      enableDefaultInternetAccess: json['EnableDefaultInternetAccess'] as bool?,
      iamRoleArn: json['IamRoleArn'] as String?,
      imageArn: json['ImageArn'] as String?,
      imageBuilderErrors: (json['ImageBuilderErrors'] as List?)
          ?.nonNulls
          .map((e) => ResourceError.fromJson(e as Map<String, dynamic>))
          .toList(),
      instanceType: json['InstanceType'] as String?,
      latestAppstreamAgentVersion:
          (json['LatestAppstreamAgentVersion'] as String?)
              ?.let(LatestAppstreamAgentVersion.fromString),
      networkAccessConfiguration: json['NetworkAccessConfiguration'] != null
          ? NetworkAccessConfiguration.fromJson(
              json['NetworkAccessConfiguration'] as Map<String, dynamic>)
          : null,
      platform: (json['Platform'] as String?)?.let(PlatformType.fromString),
      rootVolumeConfig: json['RootVolumeConfig'] != null
          ? VolumeConfig.fromJson(
              json['RootVolumeConfig'] as Map<String, dynamic>)
          : null,
      state: (json['State'] as String?)?.let(ImageBuilderState.fromString),
      stateChangeReason: json['StateChangeReason'] != null
          ? ImageBuilderStateChangeReason.fromJson(
              json['StateChangeReason'] as Map<String, dynamic>)
          : null,
      vpcConfig: json['VpcConfig'] != null
          ? VpcConfig.fromJson(json['VpcConfig'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final accessEndpoints = this.accessEndpoints;
    final appstreamAgentVersion = this.appstreamAgentVersion;
    final arn = this.arn;
    final createdTime = this.createdTime;
    final description = this.description;
    final disableIMDSV1 = this.disableIMDSV1;
    final displayName = this.displayName;
    final domainJoinInfo = this.domainJoinInfo;
    final enableDefaultInternetAccess = this.enableDefaultInternetAccess;
    final iamRoleArn = this.iamRoleArn;
    final imageArn = this.imageArn;
    final imageBuilderErrors = this.imageBuilderErrors;
    final instanceType = this.instanceType;
    final latestAppstreamAgentVersion = this.latestAppstreamAgentVersion;
    final networkAccessConfiguration = this.networkAccessConfiguration;
    final platform = this.platform;
    final rootVolumeConfig = this.rootVolumeConfig;
    final state = this.state;
    final stateChangeReason = this.stateChangeReason;
    final vpcConfig = this.vpcConfig;
    return {
      'Name': name,
      if (accessEndpoints != null) 'AccessEndpoints': accessEndpoints,
      if (appstreamAgentVersion != null)
        'AppstreamAgentVersion': appstreamAgentVersion,
      if (arn != null) 'Arn': arn,
      if (createdTime != null) 'CreatedTime': unixTimestampToJson(createdTime),
      if (description != null) 'Description': description,
      if (disableIMDSV1 != null) 'DisableIMDSV1': disableIMDSV1,
      if (displayName != null) 'DisplayName': displayName,
      if (domainJoinInfo != null) 'DomainJoinInfo': domainJoinInfo,
      if (enableDefaultInternetAccess != null)
        'EnableDefaultInternetAccess': enableDefaultInternetAccess,
      if (iamRoleArn != null) 'IamRoleArn': iamRoleArn,
      if (imageArn != null) 'ImageArn': imageArn,
      if (imageBuilderErrors != null) 'ImageBuilderErrors': imageBuilderErrors,
      if (instanceType != null) 'InstanceType': instanceType,
      if (latestAppstreamAgentVersion != null)
        'LatestAppstreamAgentVersion': latestAppstreamAgentVersion.value,
      if (networkAccessConfiguration != null)
        'NetworkAccessConfiguration': networkAccessConfiguration,
      if (platform != null) 'Platform': platform.value,
      if (rootVolumeConfig != null) 'RootVolumeConfig': rootVolumeConfig,
      if (state != null) 'State': state.value,
      if (stateChangeReason != null) 'StateChangeReason': stateChangeReason,
      if (vpcConfig != null) 'VpcConfig': vpcConfig,
    };
  }
}

/// @nodoc
class ImageBuilderState {
  static const pending = ImageBuilderState._('PENDING');
  static const updatingAgent = ImageBuilderState._('UPDATING_AGENT');
  static const running = ImageBuilderState._('RUNNING');
  static const stopping = ImageBuilderState._('STOPPING');
  static const stopped = ImageBuilderState._('STOPPED');
  static const rebooting = ImageBuilderState._('REBOOTING');
  static const snapshotting = ImageBuilderState._('SNAPSHOTTING');
  static const deleting = ImageBuilderState._('DELETING');
  static const failed = ImageBuilderState._('FAILED');
  static const updating = ImageBuilderState._('UPDATING');
  static const pendingQualification =
      ImageBuilderState._('PENDING_QUALIFICATION');
  static const pendingSyncingApps = ImageBuilderState._('PENDING_SYNCING_APPS');
  static const syncingApps = ImageBuilderState._('SYNCING_APPS');
  static const pendingImageImport = ImageBuilderState._('PENDING_IMAGE_IMPORT');

  final String value;

  const ImageBuilderState._(this.value);

  static const values = [
    pending,
    updatingAgent,
    running,
    stopping,
    stopped,
    rebooting,
    snapshotting,
    deleting,
    failed,
    updating,
    pendingQualification,
    pendingSyncingApps,
    syncingApps,
    pendingImageImport
  ];

  static ImageBuilderState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ImageBuilderState._(value));

  @override
  bool operator ==(other) => other is ImageBuilderState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the reason why the last image builder state change occurred.
///
/// @nodoc
class ImageBuilderStateChangeReason {
  /// The state change reason code.
  final ImageBuilderStateChangeReasonCode? code;

  /// The state change reason message.
  final String? message;

  ImageBuilderStateChangeReason({
    this.code,
    this.message,
  });

  factory ImageBuilderStateChangeReason.fromJson(Map<String, dynamic> json) {
    return ImageBuilderStateChangeReason(
      code: (json['Code'] as String?)
          ?.let(ImageBuilderStateChangeReasonCode.fromString),
      message: json['Message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final code = this.code;
    final message = this.message;
    return {
      if (code != null) 'Code': code.value,
      if (message != null) 'Message': message,
    };
  }
}

/// Describes the network details of the fleet or image builder instance.
///
/// @nodoc
class NetworkAccessConfiguration {
  /// The resource identifier of the elastic network interface that is attached to
  /// instances in your VPC. All network interfaces have the eni-xxxxxxxx resource
  /// identifier.
  final String? eniId;

  /// The IPv6 addresses assigned to the elastic network interface. This field
  /// supports IPv6 connectivity for WorkSpaces Applications instances.
  final List<String>? eniIpv6Addresses;

  /// The private IP address of the elastic network interface that is attached to
  /// instances in your VPC.
  final String? eniPrivateIpAddress;

  NetworkAccessConfiguration({
    this.eniId,
    this.eniIpv6Addresses,
    this.eniPrivateIpAddress,
  });

  factory NetworkAccessConfiguration.fromJson(Map<String, dynamic> json) {
    return NetworkAccessConfiguration(
      eniId: json['EniId'] as String?,
      eniIpv6Addresses: (json['EniIpv6Addresses'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      eniPrivateIpAddress: json['EniPrivateIpAddress'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final eniId = this.eniId;
    final eniIpv6Addresses = this.eniIpv6Addresses;
    final eniPrivateIpAddress = this.eniPrivateIpAddress;
    return {
      if (eniId != null) 'EniId': eniId,
      if (eniIpv6Addresses != null) 'EniIpv6Addresses': eniIpv6Addresses,
      if (eniPrivateIpAddress != null)
        'EniPrivateIpAddress': eniPrivateIpAddress,
    };
  }
}

/// @nodoc
class LatestAppstreamAgentVersion {
  static const $true = LatestAppstreamAgentVersion._('TRUE');
  static const $false = LatestAppstreamAgentVersion._('FALSE');

  final String value;

  const LatestAppstreamAgentVersion._(this.value);

  static const values = [$true, $false];

  static LatestAppstreamAgentVersion fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => LatestAppstreamAgentVersion._(value));

  @override
  bool operator ==(other) =>
      other is LatestAppstreamAgentVersion && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ImageBuilderStateChangeReasonCode {
  static const internalError =
      ImageBuilderStateChangeReasonCode._('INTERNAL_ERROR');
  static const imageUnavailable =
      ImageBuilderStateChangeReasonCode._('IMAGE_UNAVAILABLE');

  final String value;

  const ImageBuilderStateChangeReasonCode._(this.value);

  static const values = [internalError, imageUnavailable];

  static ImageBuilderStateChangeReasonCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ImageBuilderStateChangeReasonCode._(value));

  @override
  bool operator ==(other) =>
      other is ImageBuilderStateChangeReasonCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information about an export image task, including its current state,
/// timestamps, and any error details.
///
/// @nodoc
class ExportImageTask {
  /// The name of the EC2 AMI that will be created by this export task.
  final String amiName;

  /// The date and time when the export image task was created.
  final DateTime createdDate;

  /// The ARN of the WorkSpaces Applications image being exported.
  final String imageArn;

  /// The unique identifier for the export image task. Use this ID to track the
  /// task's progress and retrieve its details.
  final String taskId;

  /// The description that will be applied to the exported EC2 AMI.
  final String? amiDescription;

  /// The ID of the EC2 AMI that was created by this export task. This field is
  /// only populated when the task completes successfully.
  final String? amiId;

  /// Details about any errors that occurred during the export process. This field
  /// is only populated when the task fails.
  final List<ErrorDetails>? errorDetails;

  /// The current state of the export image task, such as PENDING, RUNNING,
  /// COMPLETED, or FAILED.
  final ExportImageTaskState? state;

  /// The tags that will be applied to the exported EC2 AMI.
  final Map<String, String>? tagSpecifications;

  ExportImageTask({
    required this.amiName,
    required this.createdDate,
    required this.imageArn,
    required this.taskId,
    this.amiDescription,
    this.amiId,
    this.errorDetails,
    this.state,
    this.tagSpecifications,
  });

  factory ExportImageTask.fromJson(Map<String, dynamic> json) {
    return ExportImageTask(
      amiName: (json['AmiName'] as String?) ?? '',
      createdDate: nonNullableTimeStampFromJson(json['CreatedDate'] ?? 0),
      imageArn: (json['ImageArn'] as String?) ?? '',
      taskId: (json['TaskId'] as String?) ?? '',
      amiDescription: json['AmiDescription'] as String?,
      amiId: json['AmiId'] as String?,
      errorDetails: (json['ErrorDetails'] as List?)
          ?.nonNulls
          .map((e) => ErrorDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      state: (json['State'] as String?)?.let(ExportImageTaskState.fromString),
      tagSpecifications: (json['TagSpecifications'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final amiName = this.amiName;
    final createdDate = this.createdDate;
    final imageArn = this.imageArn;
    final taskId = this.taskId;
    final amiDescription = this.amiDescription;
    final amiId = this.amiId;
    final errorDetails = this.errorDetails;
    final state = this.state;
    final tagSpecifications = this.tagSpecifications;
    return {
      'AmiName': amiName,
      'CreatedDate': unixTimestampToJson(createdDate),
      'ImageArn': imageArn,
      'TaskId': taskId,
      if (amiDescription != null) 'AmiDescription': amiDescription,
      if (amiId != null) 'AmiId': amiId,
      if (errorDetails != null) 'ErrorDetails': errorDetails,
      if (state != null) 'State': state.value,
      if (tagSpecifications != null) 'TagSpecifications': tagSpecifications,
    };
  }
}

/// @nodoc
class ExportImageTaskState {
  static const exporting = ExportImageTaskState._('EXPORTING');
  static const completed = ExportImageTaskState._('COMPLETED');
  static const failed = ExportImageTaskState._('FAILED');
  static const timedOut = ExportImageTaskState._('TIMED_OUT');

  final String value;

  const ExportImageTaskState._(this.value);

  static const values = [exporting, completed, failed, timedOut];

  static ExportImageTaskState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ExportImageTaskState._(value));

  @override
  bool operator ==(other) =>
      other is ExportImageTaskState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The error details.
///
/// @nodoc
class ErrorDetails {
  /// The error code.
  final String? errorCode;

  /// The error message.
  final String? errorMessage;

  ErrorDetails({
    this.errorCode,
    this.errorMessage,
  });

  factory ErrorDetails.fromJson(Map<String, dynamic> json) {
    return ErrorDetails(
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

/// A filter for narrowing down the results when listing export image tasks.
/// Filters allow you to specify criteria such as task state or creation date.
///
/// @nodoc
class Filter {
  /// The name of the filter. Valid filter names depend on the operation being
  /// performed.
  final String name;

  /// The values for the filter. Multiple values can be specified for a single
  /// filter name.
  final List<String> values;

  Filter({
    required this.name,
    required this.values,
  });

  Map<String, dynamic> toJson() {
    final name = this.name;
    final values = this.values;
    return {
      'Name': name,
      'Values': values,
    };
  }
}

/// The application associated to an entitlement. Access is controlled based on
/// user attributes.
///
/// @nodoc
class EntitledApplication {
  /// The identifier of the application.
  final String applicationIdentifier;

  EntitledApplication({
    required this.applicationIdentifier,
  });

  factory EntitledApplication.fromJson(Map<String, dynamic> json) {
    return EntitledApplication(
      applicationIdentifier: (json['ApplicationIdentifier'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final applicationIdentifier = this.applicationIdentifier;
    return {
      'ApplicationIdentifier': applicationIdentifier,
    };
  }
}

/// @nodoc
class AuthenticationType {
  static const api = AuthenticationType._('API');
  static const saml = AuthenticationType._('SAML');
  static const userpool = AuthenticationType._('USERPOOL');
  static const awsAd = AuthenticationType._('AWS_AD');

  final String value;

  const AuthenticationType._(this.value);

  static const values = [api, saml, userpool, awsAd];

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

/// Describes a user in the user pool and the associated stack.
///
/// @nodoc
class UserStackAssociation {
  /// The authentication type for the user.
  final AuthenticationType authenticationType;

  /// The name of the stack that is associated with the user.
  final String stackName;

  /// The email address of the user who is associated with the stack.
  /// <note>
  /// Users' email addresses are case-sensitive.
  /// </note>
  final String userName;

  /// Specifies whether a welcome email is sent to a user after the user is
  /// created in the user pool.
  final bool? sendEmailNotification;

  UserStackAssociation({
    required this.authenticationType,
    required this.stackName,
    required this.userName,
    this.sendEmailNotification,
  });

  factory UserStackAssociation.fromJson(Map<String, dynamic> json) {
    return UserStackAssociation(
      authenticationType: AuthenticationType.fromString(
          (json['AuthenticationType'] as String?) ?? ''),
      stackName: (json['StackName'] as String?) ?? '',
      userName: (json['UserName'] as String?) ?? '',
      sendEmailNotification: json['SendEmailNotification'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final authenticationType = this.authenticationType;
    final stackName = this.stackName;
    final userName = this.userName;
    final sendEmailNotification = this.sendEmailNotification;
    return {
      'AuthenticationType': authenticationType.value,
      'StackName': stackName,
      'UserName': userName,
      if (sendEmailNotification != null)
        'SendEmailNotification': sendEmailNotification,
    };
  }
}

/// Describes a user in the user pool.
///
/// @nodoc
class User {
  /// The authentication type for the user.
  final AuthenticationType authenticationType;

  /// The ARN of the user.
  final String? arn;

  /// The date and time the user was created in the user pool.
  final DateTime? createdTime;

  /// Specifies whether the user in the user pool is enabled.
  final bool? enabled;

  /// The first name, or given name, of the user.
  final String? firstName;

  /// The last name, or surname, of the user.
  final String? lastName;

  /// The status of the user in the user pool. The status can be one of the
  /// following:
  ///
  /// <ul>
  /// <li>
  /// UNCONFIRMED – The user is created but not confirmed.
  /// </li>
  /// <li>
  /// CONFIRMED – The user is confirmed.
  /// </li>
  /// <li>
  /// ARCHIVED – The user is no longer active.
  /// </li>
  /// <li>
  /// COMPROMISED – The user is disabled because of a potential security threat.
  /// </li>
  /// <li>
  /// UNKNOWN – The user status is not known.
  /// </li>
  /// </ul>
  final String? status;

  /// The email address of the user.
  /// <note>
  /// Users' email addresses are case-sensitive.
  /// </note>
  final String? userName;

  User({
    required this.authenticationType,
    this.arn,
    this.createdTime,
    this.enabled,
    this.firstName,
    this.lastName,
    this.status,
    this.userName,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      authenticationType: AuthenticationType.fromString(
          (json['AuthenticationType'] as String?) ?? ''),
      arn: json['Arn'] as String?,
      createdTime: timeStampFromJson(json['CreatedTime']),
      enabled: json['Enabled'] as bool?,
      firstName: json['FirstName'] as String?,
      lastName: json['LastName'] as String?,
      status: json['Status'] as String?,
      userName: json['UserName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final authenticationType = this.authenticationType;
    final arn = this.arn;
    final createdTime = this.createdTime;
    final enabled = this.enabled;
    final firstName = this.firstName;
    final lastName = this.lastName;
    final status = this.status;
    final userName = this.userName;
    return {
      'AuthenticationType': authenticationType.value,
      if (arn != null) 'Arn': arn,
      if (createdTime != null) 'CreatedTime': unixTimestampToJson(createdTime),
      if (enabled != null) 'Enabled': enabled,
      if (firstName != null) 'FirstName': firstName,
      if (lastName != null) 'LastName': lastName,
      if (status != null) 'Status': status,
      if (userName != null) 'UserName': userName,
    };
  }
}

/// Describes information about the usage report subscription.
///
/// @nodoc
class UsageReportSubscription {
  /// The time when the last usage report was generated.
  final DateTime? lastGeneratedReportDate;

  /// The Amazon S3 bucket where generated reports are stored.
  ///
  /// If you enabled on-instance session scripts and Amazon S3 logging for your
  /// session script configuration, WorkSpaces Applications created an S3 bucket
  /// to store the script output. The bucket is unique to your account and Region.
  /// When you enable usage reporting in this case, WorkSpaces Applications uses
  /// the same bucket to store your usage reports. If you haven't already enabled
  /// on-instance session scripts, when you enable usage reports, WorkSpaces
  /// Applications creates a new S3 bucket.
  final String? s3BucketName;

  /// The schedule for generating usage reports.
  final UsageReportSchedule? schedule;

  /// The errors that were returned if usage reports couldn't be generated.
  final List<LastReportGenerationExecutionError>? subscriptionErrors;

  UsageReportSubscription({
    this.lastGeneratedReportDate,
    this.s3BucketName,
    this.schedule,
    this.subscriptionErrors,
  });

  factory UsageReportSubscription.fromJson(Map<String, dynamic> json) {
    return UsageReportSubscription(
      lastGeneratedReportDate:
          timeStampFromJson(json['LastGeneratedReportDate']),
      s3BucketName: json['S3BucketName'] as String?,
      schedule:
          (json['Schedule'] as String?)?.let(UsageReportSchedule.fromString),
      subscriptionErrors: (json['SubscriptionErrors'] as List?)
          ?.nonNulls
          .map((e) => LastReportGenerationExecutionError.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final lastGeneratedReportDate = this.lastGeneratedReportDate;
    final s3BucketName = this.s3BucketName;
    final schedule = this.schedule;
    final subscriptionErrors = this.subscriptionErrors;
    return {
      if (lastGeneratedReportDate != null)
        'LastGeneratedReportDate': unixTimestampToJson(lastGeneratedReportDate),
      if (s3BucketName != null) 'S3BucketName': s3BucketName,
      if (schedule != null) 'Schedule': schedule.value,
      if (subscriptionErrors != null) 'SubscriptionErrors': subscriptionErrors,
    };
  }
}

/// @nodoc
class UsageReportSchedule {
  static const daily = UsageReportSchedule._('DAILY');

  final String value;

  const UsageReportSchedule._(this.value);

  static const values = [daily];

  static UsageReportSchedule fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => UsageReportSchedule._(value));

  @override
  bool operator ==(other) =>
      other is UsageReportSchedule && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the error that is returned when a usage report can't be generated.
///
/// @nodoc
class LastReportGenerationExecutionError {
  /// The error code for the error that is returned when a usage report can't be
  /// generated.
  final UsageReportExecutionErrorCode? errorCode;

  /// The error message for the error that is returned when a usage report can't
  /// be generated.
  final String? errorMessage;

  LastReportGenerationExecutionError({
    this.errorCode,
    this.errorMessage,
  });

  factory LastReportGenerationExecutionError.fromJson(
      Map<String, dynamic> json) {
    return LastReportGenerationExecutionError(
      errorCode: (json['ErrorCode'] as String?)
          ?.let(UsageReportExecutionErrorCode.fromString),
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
class UsageReportExecutionErrorCode {
  static const resourceNotFound =
      UsageReportExecutionErrorCode._('RESOURCE_NOT_FOUND');
  static const accessDenied = UsageReportExecutionErrorCode._('ACCESS_DENIED');
  static const internalServiceError =
      UsageReportExecutionErrorCode._('INTERNAL_SERVICE_ERROR');

  final String value;

  const UsageReportExecutionErrorCode._(this.value);

  static const values = [resourceNotFound, accessDenied, internalServiceError];

  static UsageReportExecutionErrorCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => UsageReportExecutionErrorCode._(value));

  @override
  bool operator ==(other) =>
      other is UsageReportExecutionErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The association between a license-included application and a resource.
///
/// @nodoc
class SoftwareAssociations {
  /// The error details for failed deployments of the license-included
  /// application.
  final List<ErrorDetails>? deploymentError;

  /// The name of the license-included application.
  ///
  /// Possible values include the following:
  ///
  /// <ul>
  /// <li>
  /// Microsoft_Office_2021_LTSC_Professional_Plus_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2021_LTSC_Professional_Plus_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2024_LTSC_Professional_Plus_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2024_LTSC_Professional_Plus_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2021_LTSC_Professional_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2021_LTSC_Professional_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2024_LTSC_Professional_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2024_LTSC_Professional_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2021_Professional_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2021_Professional_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2024_Professional_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2024_Professional_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2021_LTSC_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2021_LTSC_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2024_LTSC_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Office_2024_LTSC_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2021_LTSC_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2021_LTSC_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2024_LTSC_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Visio_2024_LTSC_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2021_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2021_Standard_64Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2024_Standard_32Bit
  /// </li>
  /// <li>
  /// Microsoft_Project_2024_Standard_64Bit
  /// </li>
  /// </ul>
  final String? softwareName;

  /// The deployment status of the license-included application.
  final SoftwareDeploymentStatus? status;

  SoftwareAssociations({
    this.deploymentError,
    this.softwareName,
    this.status,
  });

  factory SoftwareAssociations.fromJson(Map<String, dynamic> json) {
    return SoftwareAssociations(
      deploymentError: (json['DeploymentError'] as List?)
          ?.nonNulls
          .map((e) => ErrorDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      softwareName: json['SoftwareName'] as String?,
      status:
          (json['Status'] as String?)?.let(SoftwareDeploymentStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final deploymentError = this.deploymentError;
    final softwareName = this.softwareName;
    final status = this.status;
    return {
      if (deploymentError != null) 'DeploymentError': deploymentError,
      if (softwareName != null) 'SoftwareName': softwareName,
      if (status != null) 'Status': status.value,
    };
  }
}

/// @nodoc
class SoftwareDeploymentStatus {
  static const stagedForInstallation =
      SoftwareDeploymentStatus._('STAGED_FOR_INSTALLATION');
  static const pendingInstallation =
      SoftwareDeploymentStatus._('PENDING_INSTALLATION');
  static const installed = SoftwareDeploymentStatus._('INSTALLED');
  static const stagedForUninstallation =
      SoftwareDeploymentStatus._('STAGED_FOR_UNINSTALLATION');
  static const pendingUninstallation =
      SoftwareDeploymentStatus._('PENDING_UNINSTALLATION');
  static const failedToInstall =
      SoftwareDeploymentStatus._('FAILED_TO_INSTALL');
  static const failedToUninstall =
      SoftwareDeploymentStatus._('FAILED_TO_UNINSTALL');

  final String value;

  const SoftwareDeploymentStatus._(this.value);

  static const values = [
    stagedForInstallation,
    pendingInstallation,
    installed,
    stagedForUninstallation,
    pendingUninstallation,
    failedToInstall,
    failedToUninstall
  ];

  static SoftwareDeploymentStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => SoftwareDeploymentStatus._(value));

  @override
  bool operator ==(other) =>
      other is SoftwareDeploymentStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes a streaming session.
///
/// @nodoc
class Session {
  /// The name of the fleet for the streaming session.
  final String fleetName;

  /// The identifier of the streaming session.
  final String id;

  /// The name of the stack for the streaming session.
  final String stackName;

  /// The current state of the streaming session.
  final SessionState state;

  /// The identifier of the user for whom the session was created.
  final String userId;

  /// The authentication method. The user is authenticated using a streaming URL
  /// (<code>API</code>) or SAML 2.0 federation (<code>SAML</code>).
  final AuthenticationType? authenticationType;

  /// Specifies whether a user is connected to the streaming session.
  final SessionConnectionState? connectionState;

  /// The drain status of the instance hosting the streaming session. This only
  /// applies to multi-session fleets.
  final InstanceDrainStatus? instanceDrainStatus;

  /// The identifier for the instance hosting the session.
  final String? instanceId;

  /// The time when the streaming session is set to expire. This time is based on
  /// the <code>MaxUserDurationinSeconds</code> value, which determines the
  /// maximum length of time that a streaming session can run. A streaming session
  /// might end earlier than the time specified in
  /// <code>SessionMaxExpirationTime</code>, when the
  /// <code>DisconnectTimeOutInSeconds</code> elapses or the user chooses to end
  /// his or her session. If the <code>DisconnectTimeOutInSeconds</code> elapses,
  /// or the user chooses to end his or her session, the streaming instance is
  /// terminated and the streaming session ends.
  final DateTime? maxExpirationTime;

  /// The network details for the streaming session.
  final NetworkAccessConfiguration? networkAccessConfiguration;

  /// The time when a streaming instance is dedicated for the user.
  final DateTime? startTime;

  Session({
    required this.fleetName,
    required this.id,
    required this.stackName,
    required this.state,
    required this.userId,
    this.authenticationType,
    this.connectionState,
    this.instanceDrainStatus,
    this.instanceId,
    this.maxExpirationTime,
    this.networkAccessConfiguration,
    this.startTime,
  });

  factory Session.fromJson(Map<String, dynamic> json) {
    return Session(
      fleetName: (json['FleetName'] as String?) ?? '',
      id: (json['Id'] as String?) ?? '',
      stackName: (json['StackName'] as String?) ?? '',
      state: SessionState.fromString((json['State'] as String?) ?? ''),
      userId: (json['UserId'] as String?) ?? '',
      authenticationType: (json['AuthenticationType'] as String?)
          ?.let(AuthenticationType.fromString),
      connectionState: (json['ConnectionState'] as String?)
          ?.let(SessionConnectionState.fromString),
      instanceDrainStatus: (json['InstanceDrainStatus'] as String?)
          ?.let(InstanceDrainStatus.fromString),
      instanceId: json['InstanceId'] as String?,
      maxExpirationTime: timeStampFromJson(json['MaxExpirationTime']),
      networkAccessConfiguration: json['NetworkAccessConfiguration'] != null
          ? NetworkAccessConfiguration.fromJson(
              json['NetworkAccessConfiguration'] as Map<String, dynamic>)
          : null,
      startTime: timeStampFromJson(json['StartTime']),
    );
  }

  Map<String, dynamic> toJson() {
    final fleetName = this.fleetName;
    final id = this.id;
    final stackName = this.stackName;
    final state = this.state;
    final userId = this.userId;
    final authenticationType = this.authenticationType;
    final connectionState = this.connectionState;
    final instanceDrainStatus = this.instanceDrainStatus;
    final instanceId = this.instanceId;
    final maxExpirationTime = this.maxExpirationTime;
    final networkAccessConfiguration = this.networkAccessConfiguration;
    final startTime = this.startTime;
    return {
      'FleetName': fleetName,
      'Id': id,
      'StackName': stackName,
      'State': state.value,
      'UserId': userId,
      if (authenticationType != null)
        'AuthenticationType': authenticationType.value,
      if (connectionState != null) 'ConnectionState': connectionState.value,
      if (instanceDrainStatus != null)
        'InstanceDrainStatus': instanceDrainStatus.value,
      if (instanceId != null) 'InstanceId': instanceId,
      if (maxExpirationTime != null)
        'MaxExpirationTime': unixTimestampToJson(maxExpirationTime),
      if (networkAccessConfiguration != null)
        'NetworkAccessConfiguration': networkAccessConfiguration,
      if (startTime != null) 'StartTime': unixTimestampToJson(startTime),
    };
  }
}

/// Possible values for the state of a streaming session.
///
/// @nodoc
class SessionState {
  static const active = SessionState._('ACTIVE');
  static const pending = SessionState._('PENDING');
  static const expired = SessionState._('EXPIRED');

  final String value;

  const SessionState._(this.value);

  static const values = [active, pending, expired];

  static SessionState fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => SessionState._(value));

  @override
  bool operator ==(other) => other is SessionState && other.value == value;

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

/// Possible values for the drain status of a streaming instance.
///
/// @nodoc
class InstanceDrainStatus {
  static const active = InstanceDrainStatus._('ACTIVE');
  static const draining = InstanceDrainStatus._('DRAINING');
  static const notApplicable = InstanceDrainStatus._('NOT_APPLICABLE');

  final String value;

  const InstanceDrainStatus._(this.value);

  static const values = [active, draining, notApplicable];

  static InstanceDrainStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => InstanceDrainStatus._(value));

  @override
  bool operator ==(other) =>
      other is InstanceDrainStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes an image.
///
/// @nodoc
class Image {
  /// The name of the image.
  final String name;

  /// The applications associated with the image.
  final List<Application>? applications;

  /// The version of the WorkSpaces Applications agent to use for instances that
  /// are launched from this image.
  final String? appstreamAgentVersion;

  /// The ARN of the image.
  final String? arn;

  /// The ARN of the image from which this image was created.
  final String? baseImageArn;

  /// The time the image was created.
  final DateTime? createdTime;

  /// The description to display.
  final String? description;

  /// The image name to display.
  final String? displayName;

  /// Indicates whether dynamic app providers are enabled within an WorkSpaces
  /// Applications image or not.
  final DynamicAppProvidersEnabled? dynamicAppProvidersEnabled;

  /// The name of the image builder that was used to create the private image. If
  /// the image is shared, copied, or updated by using Managed Image Updates, this
  /// value is null.
  final String? imageBuilderName;

  /// Indicates whether an image builder can be launched from this image.
  final bool? imageBuilderSupported;

  /// Describes the errors that are returned when a new image can't be created.
  final List<ResourceError>? imageErrors;

  /// The permissions to provide to the destination AWS account for the specified
  /// image.
  final ImagePermissions? imagePermissions;

  /// Indicates whether the image is shared with another account ID.
  final ImageSharedWithOthers? imageSharedWithOthers;

  /// The type of the image. Images created through AMI import have type "custom",
  /// while WorkSpaces Applications provided images have type "native". Custom
  /// images support additional instance types including GeneralPurpose,
  /// MemoryOptimized, ComputeOptimized, and Accelerated instance families.
  final ImageType? imageType;

  /// Indicates whether the image is using the latest WorkSpaces Applications
  /// agent version or not.
  final LatestAppstreamAgentVersion? latestAppstreamAgentVersion;

  /// Indicates whether the image includes license-included applications.
  final bool? managedSoftwareIncluded;

  /// The operating system platform of the image.
  final PlatformType? platform;

  /// The release date of the public base image. For private images, this date is
  /// the release date of the base image from which the image was created.
  final DateTime? publicBaseImageReleasedDate;

  /// The image starts in the <code>PENDING</code> state. If image creation
  /// succeeds, the state is <code>AVAILABLE</code>. If image creation fails, the
  /// state is <code>FAILED</code>.
  final ImageState? state;

  /// The reason why the last state change occurred.
  final ImageStateChangeReason? stateChangeReason;

  /// The supported instances families that determine which image a customer can
  /// use when the customer launches a fleet or image builder. The following
  /// instances families are supported:
  ///
  /// <ul>
  /// <li>
  /// General Purpose
  /// </li>
  /// <li>
  /// Compute Optimized
  /// </li>
  /// <li>
  /// Memory Optimized
  /// </li>
  /// <li>
  /// Graphics G4
  /// </li>
  /// <li>
  /// Graphics G5
  /// </li>
  /// <li>
  /// Graphics G6
  /// </li>
  /// </ul>
  final List<String>? supportedInstanceFamilies;

  /// Indicates whether the image is public or private.
  final VisibilityType? visibility;

  Image({
    required this.name,
    this.applications,
    this.appstreamAgentVersion,
    this.arn,
    this.baseImageArn,
    this.createdTime,
    this.description,
    this.displayName,
    this.dynamicAppProvidersEnabled,
    this.imageBuilderName,
    this.imageBuilderSupported,
    this.imageErrors,
    this.imagePermissions,
    this.imageSharedWithOthers,
    this.imageType,
    this.latestAppstreamAgentVersion,
    this.managedSoftwareIncluded,
    this.platform,
    this.publicBaseImageReleasedDate,
    this.state,
    this.stateChangeReason,
    this.supportedInstanceFamilies,
    this.visibility,
  });

  factory Image.fromJson(Map<String, dynamic> json) {
    return Image(
      name: (json['Name'] as String?) ?? '',
      applications: (json['Applications'] as List?)
          ?.nonNulls
          .map((e) => Application.fromJson(e as Map<String, dynamic>))
          .toList(),
      appstreamAgentVersion: json['AppstreamAgentVersion'] as String?,
      arn: json['Arn'] as String?,
      baseImageArn: json['BaseImageArn'] as String?,
      createdTime: timeStampFromJson(json['CreatedTime']),
      description: json['Description'] as String?,
      displayName: json['DisplayName'] as String?,
      dynamicAppProvidersEnabled:
          (json['DynamicAppProvidersEnabled'] as String?)
              ?.let(DynamicAppProvidersEnabled.fromString),
      imageBuilderName: json['ImageBuilderName'] as String?,
      imageBuilderSupported: json['ImageBuilderSupported'] as bool?,
      imageErrors: (json['ImageErrors'] as List?)
          ?.nonNulls
          .map((e) => ResourceError.fromJson(e as Map<String, dynamic>))
          .toList(),
      imagePermissions: json['ImagePermissions'] != null
          ? ImagePermissions.fromJson(
              json['ImagePermissions'] as Map<String, dynamic>)
          : null,
      imageSharedWithOthers: (json['ImageSharedWithOthers'] as String?)
          ?.let(ImageSharedWithOthers.fromString),
      imageType: (json['ImageType'] as String?)?.let(ImageType.fromString),
      latestAppstreamAgentVersion:
          (json['LatestAppstreamAgentVersion'] as String?)
              ?.let(LatestAppstreamAgentVersion.fromString),
      managedSoftwareIncluded: json['ManagedSoftwareIncluded'] as bool?,
      platform: (json['Platform'] as String?)?.let(PlatformType.fromString),
      publicBaseImageReleasedDate:
          timeStampFromJson(json['PublicBaseImageReleasedDate']),
      state: (json['State'] as String?)?.let(ImageState.fromString),
      stateChangeReason: json['StateChangeReason'] != null
          ? ImageStateChangeReason.fromJson(
              json['StateChangeReason'] as Map<String, dynamic>)
          : null,
      supportedInstanceFamilies: (json['SupportedInstanceFamilies'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      visibility:
          (json['Visibility'] as String?)?.let(VisibilityType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final applications = this.applications;
    final appstreamAgentVersion = this.appstreamAgentVersion;
    final arn = this.arn;
    final baseImageArn = this.baseImageArn;
    final createdTime = this.createdTime;
    final description = this.description;
    final displayName = this.displayName;
    final dynamicAppProvidersEnabled = this.dynamicAppProvidersEnabled;
    final imageBuilderName = this.imageBuilderName;
    final imageBuilderSupported = this.imageBuilderSupported;
    final imageErrors = this.imageErrors;
    final imagePermissions = this.imagePermissions;
    final imageSharedWithOthers = this.imageSharedWithOthers;
    final imageType = this.imageType;
    final latestAppstreamAgentVersion = this.latestAppstreamAgentVersion;
    final managedSoftwareIncluded = this.managedSoftwareIncluded;
    final platform = this.platform;
    final publicBaseImageReleasedDate = this.publicBaseImageReleasedDate;
    final state = this.state;
    final stateChangeReason = this.stateChangeReason;
    final supportedInstanceFamilies = this.supportedInstanceFamilies;
    final visibility = this.visibility;
    return {
      'Name': name,
      if (applications != null) 'Applications': applications,
      if (appstreamAgentVersion != null)
        'AppstreamAgentVersion': appstreamAgentVersion,
      if (arn != null) 'Arn': arn,
      if (baseImageArn != null) 'BaseImageArn': baseImageArn,
      if (createdTime != null) 'CreatedTime': unixTimestampToJson(createdTime),
      if (description != null) 'Description': description,
      if (displayName != null) 'DisplayName': displayName,
      if (dynamicAppProvidersEnabled != null)
        'DynamicAppProvidersEnabled': dynamicAppProvidersEnabled.value,
      if (imageBuilderName != null) 'ImageBuilderName': imageBuilderName,
      if (imageBuilderSupported != null)
        'ImageBuilderSupported': imageBuilderSupported,
      if (imageErrors != null) 'ImageErrors': imageErrors,
      if (imagePermissions != null) 'ImagePermissions': imagePermissions,
      if (imageSharedWithOthers != null)
        'ImageSharedWithOthers': imageSharedWithOthers.value,
      if (imageType != null) 'ImageType': imageType.value,
      if (latestAppstreamAgentVersion != null)
        'LatestAppstreamAgentVersion': latestAppstreamAgentVersion.value,
      if (managedSoftwareIncluded != null)
        'ManagedSoftwareIncluded': managedSoftwareIncluded,
      if (platform != null) 'Platform': platform.value,
      if (publicBaseImageReleasedDate != null)
        'PublicBaseImageReleasedDate':
            unixTimestampToJson(publicBaseImageReleasedDate),
      if (state != null) 'State': state.value,
      if (stateChangeReason != null) 'StateChangeReason': stateChangeReason,
      if (supportedInstanceFamilies != null)
        'SupportedInstanceFamilies': supportedInstanceFamilies,
      if (visibility != null) 'Visibility': visibility.value,
    };
  }
}

/// @nodoc
class ImageState {
  static const pending = ImageState._('PENDING');
  static const available = ImageState._('AVAILABLE');
  static const failed = ImageState._('FAILED');
  static const copying = ImageState._('COPYING');
  static const deleting = ImageState._('DELETING');
  static const creating = ImageState._('CREATING');
  static const importing = ImageState._('IMPORTING');
  static const validating = ImageState._('VALIDATING');

  final String value;

  const ImageState._(this.value);

  static const values = [
    pending,
    available,
    failed,
    copying,
    deleting,
    creating,
    importing,
    validating
  ];

  static ImageState fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ImageState._(value));

  @override
  bool operator ==(other) => other is ImageState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class VisibilityType {
  static const public = VisibilityType._('PUBLIC');
  static const private = VisibilityType._('PRIVATE');
  static const shared = VisibilityType._('SHARED');

  final String value;

  const VisibilityType._(this.value);

  static const values = [public, private, shared];

  static VisibilityType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => VisibilityType._(value));

  @override
  bool operator ==(other) => other is VisibilityType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the reason why the last image state change occurred.
///
/// @nodoc
class ImageStateChangeReason {
  /// The state change reason code.
  final ImageStateChangeReasonCode? code;

  /// The state change reason message.
  final String? message;

  ImageStateChangeReason({
    this.code,
    this.message,
  });

  factory ImageStateChangeReason.fromJson(Map<String, dynamic> json) {
    return ImageStateChangeReason(
      code:
          (json['Code'] as String?)?.let(ImageStateChangeReasonCode.fromString),
      message: json['Message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final code = this.code;
    final message = this.message;
    return {
      if (code != null) 'Code': code.value,
      if (message != null) 'Message': message,
    };
  }
}

/// @nodoc
class DynamicAppProvidersEnabled {
  static const enabled = DynamicAppProvidersEnabled._('ENABLED');
  static const disabled = DynamicAppProvidersEnabled._('DISABLED');

  final String value;

  const DynamicAppProvidersEnabled._(this.value);

  static const values = [enabled, disabled];

  static DynamicAppProvidersEnabled fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DynamicAppProvidersEnabled._(value));

  @override
  bool operator ==(other) =>
      other is DynamicAppProvidersEnabled && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ImageSharedWithOthers {
  static const $true = ImageSharedWithOthers._('TRUE');
  static const $false = ImageSharedWithOthers._('FALSE');

  final String value;

  const ImageSharedWithOthers._(this.value);

  static const values = [$true, $false];

  static ImageSharedWithOthers fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ImageSharedWithOthers._(value));

  @override
  bool operator ==(other) =>
      other is ImageSharedWithOthers && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The image type is the type of AppStream image resource.
///
/// @nodoc
class ImageType {
  static const custom = ImageType._('CUSTOM');
  static const native = ImageType._('NATIVE');
  static const byol = ImageType._('BYOL');

  final String value;

  const ImageType._(this.value);

  static const values = [custom, native, byol];

  static ImageType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ImageType._(value));

  @override
  bool operator ==(other) => other is ImageType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ImageStateChangeReasonCode {
  static const internalError = ImageStateChangeReasonCode._('INTERNAL_ERROR');
  static const imageBuilderNotAvailable =
      ImageStateChangeReasonCode._('IMAGE_BUILDER_NOT_AVAILABLE');
  static const imageCopyFailure =
      ImageStateChangeReasonCode._('IMAGE_COPY_FAILURE');
  static const imageUpdateFailure =
      ImageStateChangeReasonCode._('IMAGE_UPDATE_FAILURE');
  static const imageImportFailure =
      ImageStateChangeReasonCode._('IMAGE_IMPORT_FAILURE');

  final String value;

  const ImageStateChangeReasonCode._(this.value);

  static const values = [
    internalError,
    imageBuilderNotAvailable,
    imageCopyFailure,
    imageUpdateFailure,
    imageImportFailure
  ];

  static ImageStateChangeReasonCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ImageStateChangeReasonCode._(value));

  @override
  bool operator ==(other) =>
      other is ImageStateChangeReasonCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the permissions that are available to the specified AWS account
/// for a shared image.
///
/// @nodoc
class SharedImagePermissions {
  /// Describes the permissions for a shared image.
  final ImagePermissions imagePermissions;

  /// The 12-digit identifier of the AWS account with which the image is shared.
  final String sharedAccountId;

  SharedImagePermissions({
    required this.imagePermissions,
    required this.sharedAccountId,
  });

  factory SharedImagePermissions.fromJson(Map<String, dynamic> json) {
    return SharedImagePermissions(
      imagePermissions: ImagePermissions.fromJson(
          (json['imagePermissions'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      sharedAccountId: (json['sharedAccountId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final imagePermissions = this.imagePermissions;
    final sharedAccountId = this.sharedAccountId;
    return {
      'imagePermissions': imagePermissions,
      'sharedAccountId': sharedAccountId,
    };
  }
}

/// The collection of license usage records.
///
/// @nodoc
class AdminAppLicenseUsageRecord {
  /// The billing period for the license usage record.
  final String billingPeriod;

  /// The type of license (for example, Microsoft Office).
  final String licenseType;

  /// The account ID of the owner of the license.
  final String ownerAWSAccountId;

  /// The date and time when the license was first used.
  final DateTime subscriptionFirstUsedDate;

  /// The date and time when the license was last used.
  final DateTime subscriptionLastUsedDate;

  /// The ARN of the user who used the license-included application.
  final String userArn;

  /// The ID of the user who used the license-included application.
  final String userId;

  AdminAppLicenseUsageRecord({
    required this.billingPeriod,
    required this.licenseType,
    required this.ownerAWSAccountId,
    required this.subscriptionFirstUsedDate,
    required this.subscriptionLastUsedDate,
    required this.userArn,
    required this.userId,
  });

  factory AdminAppLicenseUsageRecord.fromJson(Map<String, dynamic> json) {
    return AdminAppLicenseUsageRecord(
      billingPeriod: (json['BillingPeriod'] as String?) ?? '',
      licenseType: (json['LicenseType'] as String?) ?? '',
      ownerAWSAccountId: (json['OwnerAWSAccountId'] as String?) ?? '',
      subscriptionFirstUsedDate:
          nonNullableTimeStampFromJson(json['SubscriptionFirstUsedDate'] ?? 0),
      subscriptionLastUsedDate:
          nonNullableTimeStampFromJson(json['SubscriptionLastUsedDate'] ?? 0),
      userArn: (json['UserArn'] as String?) ?? '',
      userId: (json['UserId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final billingPeriod = this.billingPeriod;
    final licenseType = this.licenseType;
    final ownerAWSAccountId = this.ownerAWSAccountId;
    final subscriptionFirstUsedDate = this.subscriptionFirstUsedDate;
    final subscriptionLastUsedDate = this.subscriptionLastUsedDate;
    final userArn = this.userArn;
    final userId = this.userId;
    return {
      'BillingPeriod': billingPeriod,
      'LicenseType': licenseType,
      'OwnerAWSAccountId': ownerAWSAccountId,
      'SubscriptionFirstUsedDate':
          unixTimestampToJson(subscriptionFirstUsedDate),
      'SubscriptionLastUsedDate': unixTimestampToJson(subscriptionLastUsedDate),
      'UserArn': userArn,
      'UserId': userId,
    };
  }
}

/// Describes the application fleet association.
///
/// @nodoc
class ApplicationFleetAssociation {
  /// The ARN of the application associated with the fleet.
  final String applicationArn;

  /// The name of the fleet associated with the application.
  final String fleetName;

  ApplicationFleetAssociation({
    required this.applicationArn,
    required this.fleetName,
  });

  factory ApplicationFleetAssociation.fromJson(Map<String, dynamic> json) {
    return ApplicationFleetAssociation(
      applicationArn: (json['ApplicationArn'] as String?) ?? '',
      fleetName: (json['FleetName'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final applicationArn = this.applicationArn;
    final fleetName = this.fleetName;
    return {
      'ApplicationArn': applicationArn,
      'FleetName': fleetName,
    };
  }
}

/// Describes an app block.
///
/// App blocks are a WorkSpaces Applications resource that stores the details
/// about the virtual hard disk in an S3 bucket. It also stores the setup script
/// with details about how to mount the virtual hard disk. The virtual hard disk
/// includes the application binaries and other files necessary to launch your
/// applications. Multiple applications can be assigned to a single app block.
///
/// This is only supported for Elastic fleets.
///
/// @nodoc
class AppBlock {
  /// The ARN of the app block.
  final String arn;

  /// The name of the app block.
  final String name;

  /// The errors of the app block.
  final List<ErrorDetails>? appBlockErrors;

  /// The created time of the app block.
  final DateTime? createdTime;

  /// The description of the app block.
  final String? description;

  /// The display name of the app block.
  final String? displayName;

  /// The packaging type of the app block.
  final PackagingType? packagingType;

  /// The post setup script details of the app block.
  ///
  /// This only applies to app blocks with PackagingType <code>APPSTREAM2</code>.
  final ScriptDetails? postSetupScriptDetails;

  /// The setup script details of the app block.
  ///
  /// This only applies to app blocks with PackagingType <code>CUSTOM</code>.
  final ScriptDetails? setupScriptDetails;

  /// The source S3 location of the app block.
  final S3Location? sourceS3Location;

  /// The state of the app block.
  ///
  /// An app block with WorkSpaces Applications packaging will be in the
  /// <code>INACTIVE</code> state if no application package (VHD) is assigned to
  /// it. After an application package (VHD) is created by an app block builder
  /// for an app block, it becomes <code>ACTIVE</code>.
  ///
  /// Custom app blocks are always in the <code>ACTIVE</code> state and no action
  /// is required to use them.
  final AppBlockState? state;

  AppBlock({
    required this.arn,
    required this.name,
    this.appBlockErrors,
    this.createdTime,
    this.description,
    this.displayName,
    this.packagingType,
    this.postSetupScriptDetails,
    this.setupScriptDetails,
    this.sourceS3Location,
    this.state,
  });

  factory AppBlock.fromJson(Map<String, dynamic> json) {
    return AppBlock(
      arn: (json['Arn'] as String?) ?? '',
      name: (json['Name'] as String?) ?? '',
      appBlockErrors: (json['AppBlockErrors'] as List?)
          ?.nonNulls
          .map((e) => ErrorDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdTime: timeStampFromJson(json['CreatedTime']),
      description: json['Description'] as String?,
      displayName: json['DisplayName'] as String?,
      packagingType:
          (json['PackagingType'] as String?)?.let(PackagingType.fromString),
      postSetupScriptDetails: json['PostSetupScriptDetails'] != null
          ? ScriptDetails.fromJson(
              json['PostSetupScriptDetails'] as Map<String, dynamic>)
          : null,
      setupScriptDetails: json['SetupScriptDetails'] != null
          ? ScriptDetails.fromJson(
              json['SetupScriptDetails'] as Map<String, dynamic>)
          : null,
      sourceS3Location: json['SourceS3Location'] != null
          ? S3Location.fromJson(
              json['SourceS3Location'] as Map<String, dynamic>)
          : null,
      state: (json['State'] as String?)?.let(AppBlockState.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final name = this.name;
    final appBlockErrors = this.appBlockErrors;
    final createdTime = this.createdTime;
    final description = this.description;
    final displayName = this.displayName;
    final packagingType = this.packagingType;
    final postSetupScriptDetails = this.postSetupScriptDetails;
    final setupScriptDetails = this.setupScriptDetails;
    final sourceS3Location = this.sourceS3Location;
    final state = this.state;
    return {
      'Arn': arn,
      'Name': name,
      if (appBlockErrors != null) 'AppBlockErrors': appBlockErrors,
      if (createdTime != null) 'CreatedTime': unixTimestampToJson(createdTime),
      if (description != null) 'Description': description,
      if (displayName != null) 'DisplayName': displayName,
      if (packagingType != null) 'PackagingType': packagingType.value,
      if (postSetupScriptDetails != null)
        'PostSetupScriptDetails': postSetupScriptDetails,
      if (setupScriptDetails != null) 'SetupScriptDetails': setupScriptDetails,
      if (sourceS3Location != null) 'SourceS3Location': sourceS3Location,
      if (state != null) 'State': state.value,
    };
  }
}

/// Describes the details of the script.
///
/// @nodoc
class ScriptDetails {
  /// The run path for the script.
  final String executablePath;

  /// The S3 object location for the script.
  final S3Location scriptS3Location;

  /// The run timeout, in seconds, for the script.
  final int timeoutInSeconds;

  /// The runtime parameters passed to the run path for the script.
  final String? executableParameters;

  ScriptDetails({
    required this.executablePath,
    required this.scriptS3Location,
    required this.timeoutInSeconds,
    this.executableParameters,
  });

  factory ScriptDetails.fromJson(Map<String, dynamic> json) {
    return ScriptDetails(
      executablePath: (json['ExecutablePath'] as String?) ?? '',
      scriptS3Location: S3Location.fromJson(
          (json['ScriptS3Location'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      timeoutInSeconds: (json['TimeoutInSeconds'] as int?) ?? 0,
      executableParameters: json['ExecutableParameters'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final executablePath = this.executablePath;
    final scriptS3Location = this.scriptS3Location;
    final timeoutInSeconds = this.timeoutInSeconds;
    final executableParameters = this.executableParameters;
    return {
      'ExecutablePath': executablePath,
      'ScriptS3Location': scriptS3Location,
      'TimeoutInSeconds': timeoutInSeconds,
      if (executableParameters != null)
        'ExecutableParameters': executableParameters,
    };
  }
}

/// @nodoc
class PackagingType {
  static const custom = PackagingType._('CUSTOM');
  static const appstream2 = PackagingType._('APPSTREAM2');

  final String value;

  const PackagingType._(this.value);

  static const values = [custom, appstream2];

  static PackagingType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PackagingType._(value));

  @override
  bool operator ==(other) => other is PackagingType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AppBlockState {
  static const inactive = AppBlockState._('INACTIVE');
  static const active = AppBlockState._('ACTIVE');

  final String value;

  const AppBlockState._(this.value);

  static const values = [inactive, active];

  static AppBlockState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AppBlockState._(value));

  @override
  bool operator ==(other) => other is AppBlockState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes an association between an app block builder and app block.
///
/// @nodoc
class AppBlockBuilderAppBlockAssociation {
  /// The ARN of the app block.
  final String appBlockArn;

  /// The name of the app block builder.
  final String appBlockBuilderName;

  AppBlockBuilderAppBlockAssociation({
    required this.appBlockArn,
    required this.appBlockBuilderName,
  });

  factory AppBlockBuilderAppBlockAssociation.fromJson(
      Map<String, dynamic> json) {
    return AppBlockBuilderAppBlockAssociation(
      appBlockArn: (json['AppBlockArn'] as String?) ?? '',
      appBlockBuilderName: (json['AppBlockBuilderName'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final appBlockArn = this.appBlockArn;
    final appBlockBuilderName = this.appBlockBuilderName;
    return {
      'AppBlockArn': appBlockArn,
      'AppBlockBuilderName': appBlockBuilderName,
    };
  }
}

/// @nodoc
class MessageAction {
  static const suppress = MessageAction._('SUPPRESS');
  static const resend = MessageAction._('RESEND');

  final String value;

  const MessageAction._(this.value);

  static const values = [suppress, resend];

  static MessageAction fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => MessageAction._(value));

  @override
  bool operator ==(other) => other is MessageAction && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Configuration for runtime validation of imported images. This structure
/// specifies the instance type to use for testing the imported image's
/// streaming capabilities.
///
/// @nodoc
class RuntimeValidationConfig {
  /// The instance type to use for runtime validation testing. It's recommended to
  /// use the same instance type you plan to use for your fleet to ensure accurate
  /// validation results.
  final String? intendedInstanceType;

  RuntimeValidationConfig({
    this.intendedInstanceType,
  });

  Map<String, dynamic> toJson() {
    final intendedInstanceType = this.intendedInstanceType;
    return {
      if (intendedInstanceType != null)
        'IntendedInstanceType': intendedInstanceType,
    };
  }
}

/// The image type is the type of AppStream image resource.
///
/// @nodoc
class AgentSoftwareVersion {
  static const currentLatest = AgentSoftwareVersion._('CURRENT_LATEST');
  static const alwaysLatest = AgentSoftwareVersion._('ALWAYS_LATEST');

  final String value;

  const AgentSoftwareVersion._(this.value);

  static const values = [currentLatest, alwaysLatest];

  static AgentSoftwareVersion fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AgentSoftwareVersion._(value));

  @override
  bool operator ==(other) =>
      other is AgentSoftwareVersion && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Configuration for an application in the imported image's application
/// catalog. This structure defines how applications appear and launch for
/// users.
///
/// @nodoc
class ApplicationConfig {
  /// The absolute path to the executable file that launches the application. This
  /// is a required field that can be 1-32767 characters to support Windows
  /// extended file paths. Use escaped file path strings like
  /// "C:\\\\Windows\\\\System32\\\\notepad.exe".
  final String absoluteAppPath;

  /// The name of the application. This is a required field that must be unique
  /// within the application catalog and between 1-100 characters, matching the
  /// pattern ^\[a-zA-Z0-9\]\[a-zA-Z0-9_.-\]{0,99}$.
  final String name;

  /// The absolute path to the icon file for the application. This field is
  /// optional and can be 1-32767 characters. If not provided, the icon is derived
  /// from the executable. Use PNG images with proper transparency for the best
  /// user experience.
  final String? absoluteIconPath;

  /// The absolute path to the prewarm manifest file for this application. This
  /// field is optional and only applicable when using application-specific
  /// manifests. The path can be 1-32767 characters and should point to a text
  /// file containing file paths to prewarm.
  final String? absoluteManifestPath;

  /// The display name shown to users for this application. This field is optional
  /// and can be 0-100 characters, matching the pattern
  /// ^\[a-zA-Z0-9\]\[a-zA-Z0-9_. -\]{0,99}$.
  final String? displayName;

  /// The launch parameters to pass to the application executable. This field is
  /// optional and can be 0-1024 characters. Use escaped strings with the full
  /// list of required parameters, such as PowerShell script paths or command-line
  /// arguments.
  final String? launchParameters;

  /// The working directory to use when launching the application. This field is
  /// optional and can be 0-32767 characters. Use escaped file path strings like
  /// "C:\\\\Path\\\\To\\\\Working\\\\Directory".
  final String? workingDirectory;

  ApplicationConfig({
    required this.absoluteAppPath,
    required this.name,
    this.absoluteIconPath,
    this.absoluteManifestPath,
    this.displayName,
    this.launchParameters,
    this.workingDirectory,
  });

  Map<String, dynamic> toJson() {
    final absoluteAppPath = this.absoluteAppPath;
    final name = this.name;
    final absoluteIconPath = this.absoluteIconPath;
    final absoluteManifestPath = this.absoluteManifestPath;
    final displayName = this.displayName;
    final launchParameters = this.launchParameters;
    final workingDirectory = this.workingDirectory;
    return {
      'AbsoluteAppPath': absoluteAppPath,
      'Name': name,
      if (absoluteIconPath != null) 'AbsoluteIconPath': absoluteIconPath,
      if (absoluteManifestPath != null)
        'AbsoluteManifestPath': absoluteManifestPath,
      if (displayName != null) 'DisplayName': displayName,
      if (launchParameters != null) 'LaunchParameters': launchParameters,
      if (workingDirectory != null) 'WorkingDirectory': workingDirectory,
    };
  }
}

/// Describes the error that is returned when a user can’t be associated with or
/// disassociated from a stack.
///
/// @nodoc
class UserStackAssociationError {
  /// The error code for the error that is returned when a user can’t be
  /// associated with or disassociated from a stack.
  final UserStackAssociationErrorCode? errorCode;

  /// The error message for the error that is returned when a user can’t be
  /// associated with or disassociated from a stack.
  final String? errorMessage;

  /// Information about the user and associated stack.
  final UserStackAssociation? userStackAssociation;

  UserStackAssociationError({
    this.errorCode,
    this.errorMessage,
    this.userStackAssociation,
  });

  factory UserStackAssociationError.fromJson(Map<String, dynamic> json) {
    return UserStackAssociationError(
      errorCode: (json['ErrorCode'] as String?)
          ?.let(UserStackAssociationErrorCode.fromString),
      errorMessage: json['ErrorMessage'] as String?,
      userStackAssociation: json['UserStackAssociation'] != null
          ? UserStackAssociation.fromJson(
              json['UserStackAssociation'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    final userStackAssociation = this.userStackAssociation;
    return {
      if (errorCode != null) 'ErrorCode': errorCode.value,
      if (errorMessage != null) 'ErrorMessage': errorMessage,
      if (userStackAssociation != null)
        'UserStackAssociation': userStackAssociation,
    };
  }
}

/// @nodoc
class UserStackAssociationErrorCode {
  static const stackNotFound =
      UserStackAssociationErrorCode._('STACK_NOT_FOUND');
  static const userNameNotFound =
      UserStackAssociationErrorCode._('USER_NAME_NOT_FOUND');
  static const directoryNotFound =
      UserStackAssociationErrorCode._('DIRECTORY_NOT_FOUND');
  static const internalError =
      UserStackAssociationErrorCode._('INTERNAL_ERROR');

  final String value;

  const UserStackAssociationErrorCode._(this.value);

  static const values = [
    stackNotFound,
    userNameNotFound,
    directoryNotFound,
    internalError
  ];

  static UserStackAssociationErrorCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => UserStackAssociationErrorCode._(value));

  @override
  bool operator ==(other) =>
      other is UserStackAssociationErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ConcurrentModificationException extends _s.GenericAwsException {
  ConcurrentModificationException({String? type, String? message})
      : super(
            type: type,
            code: 'ConcurrentModificationException',
            message: message);
}

/// @nodoc
class DryRunOperationException extends _s.GenericAwsException {
  DryRunOperationException({String? type, String? message})
      : super(type: type, code: 'DryRunOperationException', message: message);
}

/// @nodoc
class EntitlementAlreadyExistsException extends _s.GenericAwsException {
  EntitlementAlreadyExistsException({String? type, String? message})
      : super(
            type: type,
            code: 'EntitlementAlreadyExistsException',
            message: message);
}

/// @nodoc
class EntitlementNotFoundException extends _s.GenericAwsException {
  EntitlementNotFoundException({String? type, String? message})
      : super(
            type: type, code: 'EntitlementNotFoundException', message: message);
}

/// @nodoc
class IncompatibleImageException extends _s.GenericAwsException {
  IncompatibleImageException({String? type, String? message})
      : super(type: type, code: 'IncompatibleImageException', message: message);
}

/// @nodoc
class InvalidAccountStatusException extends _s.GenericAwsException {
  InvalidAccountStatusException({String? type, String? message})
      : super(
            type: type,
            code: 'InvalidAccountStatusException',
            message: message);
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
class InvalidRoleException extends _s.GenericAwsException {
  InvalidRoleException({String? type, String? message})
      : super(type: type, code: 'InvalidRoleException', message: message);
}

/// @nodoc
class LimitExceededException extends _s.GenericAwsException {
  LimitExceededException({String? type, String? message})
      : super(type: type, code: 'LimitExceededException', message: message);
}

/// @nodoc
class OperationNotPermittedException extends _s.GenericAwsException {
  OperationNotPermittedException({String? type, String? message})
      : super(
            type: type,
            code: 'OperationNotPermittedException',
            message: message);
}

/// @nodoc
class RequestLimitExceededException extends _s.GenericAwsException {
  RequestLimitExceededException({String? type, String? message})
      : super(
            type: type,
            code: 'RequestLimitExceededException',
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
class ResourceInUseException extends _s.GenericAwsException {
  ResourceInUseException({String? type, String? message})
      : super(type: type, code: 'ResourceInUseException', message: message);
}

/// @nodoc
class ResourceNotAvailableException extends _s.GenericAwsException {
  ResourceNotAvailableException({String? type, String? message})
      : super(
            type: type,
            code: 'ResourceNotAvailableException',
            message: message);
}

/// @nodoc
class ResourceNotFoundException extends _s.GenericAwsException {
  ResourceNotFoundException({String? type, String? message})
      : super(type: type, code: 'ResourceNotFoundException', message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'ConcurrentModificationException': (type, message) =>
      ConcurrentModificationException(type: type, message: message),
  'DryRunOperationException': (type, message) =>
      DryRunOperationException(type: type, message: message),
  'EntitlementAlreadyExistsException': (type, message) =>
      EntitlementAlreadyExistsException(type: type, message: message),
  'EntitlementNotFoundException': (type, message) =>
      EntitlementNotFoundException(type: type, message: message),
  'IncompatibleImageException': (type, message) =>
      IncompatibleImageException(type: type, message: message),
  'InvalidAccountStatusException': (type, message) =>
      InvalidAccountStatusException(type: type, message: message),
  'InvalidParameterCombinationException': (type, message) =>
      InvalidParameterCombinationException(type: type, message: message),
  'InvalidRoleException': (type, message) =>
      InvalidRoleException(type: type, message: message),
  'LimitExceededException': (type, message) =>
      LimitExceededException(type: type, message: message),
  'OperationNotPermittedException': (type, message) =>
      OperationNotPermittedException(type: type, message: message),
  'RequestLimitExceededException': (type, message) =>
      RequestLimitExceededException(type: type, message: message),
  'ResourceAlreadyExistsException': (type, message) =>
      ResourceAlreadyExistsException(type: type, message: message),
  'ResourceInUseException': (type, message) =>
      ResourceInUseException(type: type, message: message),
  'ResourceNotAvailableException': (type, message) =>
      ResourceNotAvailableException(type: type, message: message),
  'ResourceNotFoundException': (type, message) =>
      ResourceNotFoundException(type: type, message: message),
};
