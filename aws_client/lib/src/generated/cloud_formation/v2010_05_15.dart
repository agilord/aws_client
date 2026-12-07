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

import 'v2010_05_15.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// CloudFormation allows you to create and manage Amazon Web Services
/// infrastructure deployments predictably and repeatedly. You can use
/// CloudFormation to leverage Amazon Web Services products, such as Amazon
/// Elastic Compute Cloud, Amazon Elastic Block Store, Amazon Simple
/// Notification Service, Elastic Load Balancing, and Amazon EC2 Auto Scaling to
/// build highly reliable, highly scalable, cost-effective applications without
/// creating or configuring the underlying Amazon Web Services infrastructure.
class CloudFormation {
  final _s.QueryProtocol _protocol;
  factory CloudFormation({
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
      endpointPrefix: 'cloudformation',
    );
    return CloudFormation._(
      protocol: _s.QueryProtocol(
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
  CloudFormation._({
    required _s.QueryProtocol protocol,
  }) : _protocol = protocol;

  /// Closes the internal HTTP client if none was provided at creation.
  /// If a client was passed as a constructor argument, this becomes a noop.
  ///
  /// It's important to close all clients when it's done being used; failing to
  /// do so can cause the Dart process to hang.
  void close() {
    _protocol.close();
  }

  /// Activate trusted access with Organizations. With trusted access between
  /// StackSets and Organizations activated, the management account has
  /// permissions to create and manage StackSets for your organization.
  ///
  /// May throw [InvalidOperationException].
  /// May throw [OperationNotFoundException].
  Future<void> activateOrganizationsAccess() async {
    final $request = <String, String>{};
    await _protocol.send(
      $request,
      action: 'ActivateOrganizationsAccess',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ActivateOrganizationsAccessResult',
    );
  }

  /// Activates a public third-party extension, such as a resource or module, to
  /// make it available for use in stack templates in your current account and
  /// Region. It can also create CloudFormation Hooks, which allow you to
  /// evaluate resource configurations before CloudFormation provisions them.
  /// Hooks integrate with both CloudFormation and Cloud Control API operations.
  ///
  /// After you activate an extension, you can use <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_SetTypeConfiguration.html">SetTypeConfiguration</a>
  /// to set specific properties for the extension.
  ///
  /// To see which extensions have been activated, use <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ListTypes.html">ListTypes</a>.
  /// To see configuration details for an extension, use <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_DescribeType.html">DescribeType</a>.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-public-activate-extension.html">Activate
  /// a third-party public extension in your account</a> in the
  /// <i>CloudFormation User Guide</i>. For information about creating Hooks,
  /// see the <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/hooks-userguide/what-is-cloudformation-hooks.html">CloudFormation
  /// Hooks User Guide</a>.
  ///
  /// May throw [CFNRegistryException].
  /// May throw [TypeNotFoundException].
  ///
  /// Parameter [autoUpdate] :
  /// Whether to automatically update the extension in this account and Region
  /// when a new <i>minor</i> version is published by the extension publisher.
  /// Major versions released by the publisher must be manually updated.
  ///
  /// The default is <code>true</code>.
  ///
  /// Parameter [executionRoleArn] :
  /// The name of the IAM execution role to use to activate the extension.
  ///
  /// Parameter [loggingConfig] :
  /// Contains logging configuration information for an extension.
  ///
  /// Parameter [majorVersion] :
  /// The major version of this extension you want to activate, if multiple
  /// major versions are available. The default is the latest major version.
  /// CloudFormation uses the latest available <i>minor</i> version of the major
  /// version selected.
  ///
  /// You can specify <code>MajorVersion</code> or <code>VersionBump</code>, but
  /// not both.
  ///
  /// Parameter [publicTypeArn] :
  /// The Amazon Resource Name (ARN) of the public extension.
  ///
  /// Conditional: You must specify <code>PublicTypeArn</code>, or
  /// <code>TypeName</code>, <code>Type</code>, and <code>PublisherId</code>.
  ///
  /// Parameter [publisherId] :
  /// The ID of the extension publisher.
  ///
  /// Conditional: You must specify <code>PublicTypeArn</code>, or
  /// <code>TypeName</code>, <code>Type</code>, and <code>PublisherId</code>.
  ///
  /// Parameter [type] :
  /// The extension type.
  ///
  /// Conditional: You must specify <code>PublicTypeArn</code>, or
  /// <code>TypeName</code>, <code>Type</code>, and <code>PublisherId</code>.
  ///
  /// Parameter [typeName] :
  /// The name of the extension.
  ///
  /// Conditional: You must specify <code>PublicTypeArn</code>, or
  /// <code>TypeName</code>, <code>Type</code>, and <code>PublisherId</code>.
  ///
  /// Parameter [typeNameAlias] :
  /// An alias to assign to the public extension in this account and Region. If
  /// you specify an alias for the extension, CloudFormation treats the alias as
  /// the extension type name within this account and Region. You must use the
  /// alias to refer to the extension in your templates, API calls, and
  /// CloudFormation console.
  ///
  /// An extension alias must be unique within a given account and Region. You
  /// can activate the same public resource multiple times in the same account
  /// and Region, using different type name aliases.
  ///
  /// Parameter [versionBump] :
  /// Manually updates a previously-activated type to a new major or minor
  /// version, if available. You can also use this parameter to update the value
  /// of <code>AutoUpdate</code>.
  ///
  /// <ul>
  /// <li>
  /// <code>MAJOR</code>: CloudFormation updates the extension to the newest
  /// major version, if one is available.
  /// </li>
  /// <li>
  /// <code>MINOR</code>: CloudFormation updates the extension to the newest
  /// minor version, if one is available.
  /// </li>
  /// </ul>
  Future<ActivateTypeOutput> activateType({
    bool? autoUpdate,
    String? executionRoleArn,
    LoggingConfig? loggingConfig,
    int? majorVersion,
    String? publicTypeArn,
    String? publisherId,
    ThirdPartyType? type,
    String? typeName,
    String? typeNameAlias,
    VersionBump? versionBump,
  }) async {
    _s.validateNumRange(
      'majorVersion',
      majorVersion,
      1,
      100000,
    );
    final $request = <String, String>{
      if (autoUpdate != null) 'AutoUpdate': autoUpdate.toString(),
      if (executionRoleArn != null) 'ExecutionRoleArn': executionRoleArn,
      if (loggingConfig != null)
        for (var e1 in loggingConfig.toQueryMap().entries)
          'LoggingConfig.${e1.key}': e1.value,
      if (majorVersion != null) 'MajorVersion': majorVersion.toString(),
      if (publicTypeArn != null) 'PublicTypeArn': publicTypeArn,
      if (publisherId != null) 'PublisherId': publisherId,
      if (type != null) 'Type': type.value,
      if (typeName != null) 'TypeName': typeName,
      if (typeNameAlias != null) 'TypeNameAlias': typeNameAlias,
      if (versionBump != null) 'VersionBump': versionBump.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ActivateType',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ActivateTypeResult',
    );
    return ActivateTypeOutput.fromXml($result);
  }

  /// Returns configuration data for the specified CloudFormation extensions,
  /// from the CloudFormation registry in your current account and Region.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-set-configuration.html">Edit
  /// configuration data for extensions in your account</a> in the
  /// <i>CloudFormation User Guide</i>.
  ///
  /// May throw [CFNRegistryException].
  /// May throw [TypeConfigurationNotFoundException].
  ///
  /// Parameter [typeConfigurationIdentifiers] :
  /// The list of identifiers for the desired extension configurations.
  Future<BatchDescribeTypeConfigurationsOutput>
      batchDescribeTypeConfigurations({
    required List<TypeConfigurationIdentifier> typeConfigurationIdentifiers,
  }) async {
    final $request = <String, String>{
      if (typeConfigurationIdentifiers.isEmpty)
        'TypeConfigurationIdentifiers': ''
      else
        for (var i1 = 0; i1 < typeConfigurationIdentifiers.length; i1++)
          for (var e3 in typeConfigurationIdentifiers[i1].toQueryMap().entries)
            'TypeConfigurationIdentifiers.member.${i1 + 1}.${e3.key}': e3.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'BatchDescribeTypeConfigurations',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'BatchDescribeTypeConfigurationsResult',
    );
    return BatchDescribeTypeConfigurationsOutput.fromXml($result);
  }

  /// Cancels an update on the specified stack. If the call completes
  /// successfully, the stack rolls back the update and reverts to the previous
  /// stack configuration.
  /// <note>
  /// You can cancel only stacks that are in the <code>UPDATE_IN_PROGRESS</code>
  /// state.
  /// </note>
  ///
  /// May throw [TokenAlreadyExistsException].
  ///
  /// Parameter [stackName] :
  /// <note>
  /// If you don't pass a parameter to <code>StackName</code>, the API returns a
  /// response that describes all resources in the account.
  ///
  /// The IAM policy below can be added to IAM policies when you want to limit
  /// resource-level permissions and avoid returning a response when no
  /// parameter is sent in the request:
  ///
  /// <code>{ "Version": "2012-10-17", "Statement": \[{ "Effect": "Deny",
  /// "Action": "cloudformation:DescribeStacks", "NotResource":
  /// "arn:aws:cloudformation:*:*:stack/*/*" }\] }</code>
  /// </note>
  /// The name or the unique stack ID that's associated with the stack.
  ///
  /// Parameter [clientRequestToken] :
  /// A unique identifier for this <code>CancelUpdateStack</code> request.
  /// Specify this token if you plan to retry requests so that CloudFormation
  /// knows that you're not attempting to cancel an update on a stack with the
  /// same name. You might retry <code>CancelUpdateStack</code> requests to
  /// ensure that CloudFormation successfully received them.
  Future<void> cancelUpdateStack({
    required String stackName,
    String? clientRequestToken,
  }) async {
    final $request = <String, String>{
      'StackName': stackName,
      if (clientRequestToken != null) 'ClientRequestToken': clientRequestToken,
    };
    await _protocol.send(
      $request,
      action: 'CancelUpdateStack',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Continues rolling back a stack from <code>UPDATE_ROLLBACK_FAILED</code> to
  /// <code>UPDATE_ROLLBACK_COMPLETE</code> state. Depending on the cause of the
  /// failure, you can manually fix the error and continue the rollback. By
  /// continuing the rollback, you can return your stack to a working state (the
  /// <code>UPDATE_ROLLBACK_COMPLETE</code> state) and then try to update the
  /// stack again.
  ///
  /// A stack enters the <code>UPDATE_ROLLBACK_FAILED</code> state when
  /// CloudFormation can't roll back all changes after a failed stack update.
  /// For example, this might occur when a stack attempts to roll back to an old
  /// database that was deleted outside of CloudFormation. Because
  /// CloudFormation doesn't know the instance was deleted, it assumes the
  /// instance still exists and attempts to roll back to it, causing the update
  /// rollback to fail.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-updating-stacks-continueupdaterollback.html">Continue
  /// rolling back an update</a> in the <i>CloudFormation User Guide</i>. For
  /// information for troubleshooting a failed update rollback, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/troubleshooting.html#troubleshooting-errors-update-rollback-failed">Update
  /// rollback failed</a>.
  ///
  /// May throw [TokenAlreadyExistsException].
  ///
  /// Parameter [stackName] :
  /// The name or the unique ID of the stack that you want to continue rolling
  /// back.
  /// <note>
  /// Don't specify the name of a nested stack (a stack that was created by
  /// using the <code>AWS::CloudFormation::Stack</code> resource). Instead, use
  /// this operation on the parent stack (the stack that contains the
  /// <code>AWS::CloudFormation::Stack</code> resource).
  /// </note>
  ///
  /// Parameter [clientRequestToken] :
  /// A unique identifier for this <code>ContinueUpdateRollback</code> request.
  /// Specify this token if you plan to retry requests so that CloudFormation
  /// knows that you're not attempting to continue the rollback to a stack with
  /// the same name. You might retry <code>ContinueUpdateRollback</code>
  /// requests to ensure that CloudFormation successfully received them.
  ///
  /// Parameter [resourcesToSkip] :
  /// A list of the logical IDs of the resources that CloudFormation skips
  /// during the continue update rollback operation. You can specify only
  /// resources that are in the <code>UPDATE_FAILED</code> state because a
  /// rollback failed. You can't specify resources that are in the
  /// <code>UPDATE_FAILED</code> state for other reasons, for example, because
  /// an update was canceled. To check why a resource update failed, use the
  /// <a>DescribeStackResources</a> action, and view the resource status reason.
  /// <important>
  /// Specify this property to skip rolling back resources that CloudFormation
  /// can't successfully roll back. We recommend that you <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/troubleshooting.html#troubleshooting-errors-update-rollback-failed">
  /// troubleshoot</a> resources before skipping them. CloudFormation sets the
  /// status of the specified resources to <code>UPDATE_COMPLETE</code> and
  /// continues to roll back the stack. After the rollback is complete, the
  /// state of the skipped resources will be inconsistent with the state of the
  /// resources in the stack template. Before performing another stack update,
  /// you must update the stack or resources to be consistent with each other.
  /// If you don't, subsequent stack updates might fail, and the stack will
  /// become unrecoverable.
  /// </important>
  /// Specify the minimum number of resources required to successfully roll back
  /// your stack. For example, a failed resource update might cause dependent
  /// resources to fail. In this case, it might not be necessary to skip the
  /// dependent resources.
  ///
  /// To skip resources that are part of nested stacks, use the following
  /// format: <code>NestedStackName.ResourceLogicalID</code>. If you want to
  /// specify the logical ID of a stack resource (<code>Type:
  /// AWS::CloudFormation::Stack</code>) in the <code>ResourcesToSkip</code>
  /// list, then its corresponding embedded stack must be in one of the
  /// following states: <code>DELETE_IN_PROGRESS</code>,
  /// <code>DELETE_COMPLETE</code>, or <code>DELETE_FAILED</code>.
  /// <note>
  /// Don't confuse a child stack's name with its corresponding logical ID
  /// defined in the parent stack. For an example of a continue update rollback
  /// operation with nested stacks, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-updating-stacks-continueupdaterollback.html#nested-stacks">Continue
  /// rolling back from failed nested stack updates</a>.
  /// </note>
  ///
  /// Parameter [roleARN] :
  /// The Amazon Resource Name (ARN) of an IAM role that CloudFormation assumes
  /// to roll back the stack. CloudFormation uses the role's credentials to make
  /// calls on your behalf. CloudFormation always uses this role for all future
  /// operations on the stack. Provided that users have permission to operate on
  /// the stack, CloudFormation uses this role even if the users don't have
  /// permission to pass it. Ensure that the role grants least permission.
  ///
  /// If you don't specify a value, CloudFormation uses the role that was
  /// previously associated with the stack. If no role is available,
  /// CloudFormation uses a temporary session that's generated from your user
  /// credentials.
  Future<void> continueUpdateRollback({
    required String stackName,
    String? clientRequestToken,
    List<String>? resourcesToSkip,
    String? roleARN,
  }) async {
    final $request = <String, String>{
      'StackName': stackName,
      if (clientRequestToken != null) 'ClientRequestToken': clientRequestToken,
      if (resourcesToSkip != null)
        if (resourcesToSkip.isEmpty)
          'ResourcesToSkip': ''
        else
          for (var i1 = 0; i1 < resourcesToSkip.length; i1++)
            'ResourcesToSkip.member.${i1 + 1}': resourcesToSkip[i1],
      if (roleARN != null) 'RoleARN': roleARN,
    };
    await _protocol.send(
      $request,
      action: 'ContinueUpdateRollback',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ContinueUpdateRollbackResult',
    );
  }

  /// Creates a list of changes that will be applied to a stack so that you can
  /// review the changes before executing them. You can create a change set for
  /// a stack that doesn't exist or an existing stack. If you create a change
  /// set for a stack that doesn't exist, the change set shows all of the
  /// resources that CloudFormation will create. If you create a change set for
  /// an existing stack, CloudFormation compares the stack's information with
  /// the information that you submit in the change set and lists the
  /// differences. Use change sets to understand which resources CloudFormation
  /// will create or change, and how it will change resources in an existing
  /// stack, before you create or update a stack.
  ///
  /// To create a change set for a stack that doesn't exist, for the
  /// <code>ChangeSetType</code> parameter, specify <code>CREATE</code>. To
  /// create a change set for an existing stack, specify <code>UPDATE</code> for
  /// the <code>ChangeSetType</code> parameter. To create a change set for an
  /// import operation, specify <code>IMPORT</code> for the
  /// <code>ChangeSetType</code> parameter. After the
  /// <code>CreateChangeSet</code> call successfully completes, CloudFormation
  /// starts creating the change set. To check the status of the change set or
  /// to review it, use the <a>DescribeChangeSet</a> action.
  ///
  /// When you are satisfied with the changes the change set will make, execute
  /// the change set by using the <a>ExecuteChangeSet</a> action. CloudFormation
  /// doesn't make changes until you execute the change set.
  ///
  /// To create a change set for the entire stack hierarchy, set
  /// <code>IncludeNestedStacks</code> to <code>True</code>.
  ///
  /// May throw [AlreadyExistsException].
  /// May throw [InsufficientCapabilitiesException].
  /// May throw [LimitExceededException].
  ///
  /// Parameter [changeSetName] :
  /// The name of the change set. The name must be unique among all change sets
  /// that are associated with the specified stack.
  ///
  /// A change set name can contain only alphanumeric, case sensitive
  /// characters, and hyphens. It must start with an alphabetical character and
  /// can't exceed 128 characters.
  ///
  /// Parameter [stackName] :
  /// The name or the unique ID of the stack for which you are creating a change
  /// set. CloudFormation generates the change set by comparing this stack's
  /// information with the information that you submit, such as a modified
  /// template or different parameter input values.
  ///
  /// Parameter [capabilities] :
  /// In some cases, you must explicitly acknowledge that your stack template
  /// contains certain capabilities in order for CloudFormation to create the
  /// stack.
  ///
  /// <ul>
  /// <li>
  /// <code>CAPABILITY_IAM</code> and <code>CAPABILITY_NAMED_IAM</code>
  ///
  /// Some stack templates might include resources that can affect permissions
  /// in your Amazon Web Services account, for example, by creating new IAM
  /// users. For those stacks, you must explicitly acknowledge this by
  /// specifying one of these capabilities.
  ///
  /// The following IAM resources require you to specify either the
  /// <code>CAPABILITY_IAM</code> or <code>CAPABILITY_NAMED_IAM</code>
  /// capability.
  ///
  /// <ul>
  /// <li>
  /// If you have IAM resources, you can specify either capability.
  /// </li>
  /// <li>
  /// If you have IAM resources with custom names, you <i>must</i> specify
  /// <code>CAPABILITY_NAMED_IAM</code>.
  /// </li>
  /// <li>
  /// If you don't specify either of these capabilities, CloudFormation returns
  /// an <code>InsufficientCapabilities</code> error.
  /// </li>
  /// </ul>
  /// If your stack template contains these resources, we suggest that you
  /// review all permissions associated with them and edit their permissions if
  /// necessary.
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-accesskey.html">
  /// AWS::IAM::AccessKey</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-group.html">
  /// AWS::IAM::Group</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-instanceprofile.html">AWS::IAM::InstanceProfile</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-managedpolicy.html">
  /// AWS::IAM::ManagedPolicy</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-policy.html">
  /// AWS::IAM::Policy</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-role.html">
  /// AWS::IAM::Role</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-user.html">
  /// AWS::IAM::User</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-usertogroupaddition.html">AWS::IAM::UserToGroupAddition</a>
  /// </li>
  /// </ul>
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html#using-iam-capabilities">Acknowledging
  /// IAM resources in CloudFormation templates</a>.
  /// </li>
  /// <li>
  /// <code>CAPABILITY_AUTO_EXPAND</code>
  ///
  /// Some template contain macros. Macros perform custom processing on
  /// templates; this can include simple actions like find-and-replace
  /// operations, all the way to extensive transformations of entire templates.
  /// Because of this, users typically create a change set from the processed
  /// template, so that they can review the changes resulting from the macros
  /// before actually creating the stack. If your stack template contains one or
  /// more macros, and you choose to create a stack directly from the processed
  /// template, without first reviewing the resulting changes in a change set,
  /// you must acknowledge this capability. This includes the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/transform-aws-include.html">AWS::Include</a>
  /// and <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/transform-aws-serverless.html">AWS::Serverless</a>
  /// transforms, which are macros hosted by CloudFormation.
  /// <note>
  /// This capacity doesn't apply to creating change sets, and specifying it
  /// when creating change sets has no effect.
  ///
  /// If you want to create a stack from a stack template that contains macros
  /// <i>and</i> nested stacks, you must create or update the stack directly
  /// from the template using the <a>CreateStack</a> or <a>UpdateStack</a>
  /// action, and specifying this capability.
  /// </note>
  /// For more information about macros, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/template-macros.html">Perform
  /// custom processing on CloudFormation templates with template macros</a>.
  /// </li>
  /// </ul> <note>
  /// Only one of the <code>Capabilities</code> and <code>ResourceType</code>
  /// parameters can be specified.
  /// </note>
  ///
  /// Parameter [changeSetType] :
  /// The type of change set operation. To create a change set for a new stack,
  /// specify <code>CREATE</code>. To create a change set for an existing stack,
  /// specify <code>UPDATE</code>. To create a change set for an import
  /// operation, specify <code>IMPORT</code>.
  ///
  /// If you create a change set for a new stack, CloudFormation creates a stack
  /// with a unique stack ID, but no template or resources. The stack will be in
  /// the <code>REVIEW_IN_PROGRESS</code> state until you execute the change
  /// set.
  ///
  /// By default, CloudFormation specifies <code>UPDATE</code>. You can't use
  /// the <code>UPDATE</code> type to create a change set for a new stack or the
  /// <code>CREATE</code> type to create a change set for an existing stack.
  ///
  /// Parameter [clientToken] :
  /// A unique identifier for this <code>CreateChangeSet</code> request. Specify
  /// this token if you plan to retry requests so that CloudFormation knows that
  /// you're not attempting to create another change set with the same name. You
  /// might retry <code>CreateChangeSet</code> requests to ensure that
  /// CloudFormation successfully received them.
  ///
  /// Parameter [deploymentConfig] :
  /// The deployment configuration for this stack operation, including the
  /// deployment mode.
  ///
  /// Parameter [deploymentMode] :
  /// Determines how CloudFormation handles configuration drift during
  /// deployment.
  ///
  /// <ul>
  /// <li>
  /// <code>REVERT_DRIFT</code> – Creates a drift-aware change set that brings
  /// actual resource states in line with template definitions. Provides a
  /// three-way comparison between actual state, previous deployment state, and
  /// desired state.
  /// </li>
  /// </ul>
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/drift-aware-change-sets.html">Using
  /// drift-aware change sets</a> in the <i>CloudFormation User Guide</i>.
  ///
  /// Parameter [description] :
  /// A description to help you identify this change set.
  ///
  /// Parameter [disableValidation] :
  /// Set to <code>true</code> to disable pre-deployment validations in
  /// changeset or stack operations.
  ///
  /// Default: <code>false</code>
  ///
  /// Parameter [importExistingResources] :
  /// Indicates if the change set auto-imports resources that already exist. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/import-resources-automatically.html">Import
  /// Amazon Web Services resources into a CloudFormation stack
  /// automatically</a> in the <i>CloudFormation User Guide</i>.
  /// <note>
  /// This parameter can only import resources that have custom names in
  /// templates. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-properties-name.html">name
  /// type</a> in the <i>CloudFormation User Guide</i>. To import resources that
  /// do not accept custom names, such as EC2 instances, use the
  /// <code>ResourcesToImport</code> parameter instead.
  /// </note>
  ///
  /// Parameter [includeNestedStacks] :
  /// Creates a change set for the all nested stacks specified in the template.
  /// The default behavior of this action is set to <code>False</code>. To
  /// include nested sets in a change set, specify <code>True</code>.
  ///
  /// Parameter [notificationARNs] :
  /// The Amazon Resource Names (ARNs) of Amazon SNS topics that CloudFormation
  /// associates with the stack. To remove all associated notification topics,
  /// specify an empty list.
  ///
  /// Parameter [onStackFailure] :
  /// Determines what action will be taken if stack creation fails. If this
  /// parameter is specified, the <code>DisableRollback</code> parameter to the
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ExecuteChangeSet.html">ExecuteChangeSet</a>
  /// API operation must not be specified. This must be one of these values:
  ///
  /// <ul>
  /// <li>
  /// <code>DELETE</code> - Deletes the change set if the stack creation fails.
  /// This is only valid when the <code>ChangeSetType</code> parameter is set to
  /// <code>CREATE</code>. If the deletion of the stack fails, the status of the
  /// stack is <code>DELETE_FAILED</code>.
  /// </li>
  /// <li>
  /// <code>DO_NOTHING</code> - if the stack creation fails, do nothing. This is
  /// equivalent to specifying <code>true</code> for the
  /// <code>DisableRollback</code> parameter to the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ExecuteChangeSet.html">ExecuteChangeSet</a>
  /// API operation.
  /// </li>
  /// <li>
  /// <code>ROLLBACK</code> - if the stack creation fails, roll back the stack.
  /// This is equivalent to specifying <code>false</code> for the
  /// <code>DisableRollback</code> parameter to the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ExecuteChangeSet.html">ExecuteChangeSet</a>
  /// API operation.
  /// </li>
  /// </ul>
  /// For nested stacks, when the <code>OnStackFailure</code> parameter is set
  /// to <code>DELETE</code> for the change set for the parent stack, any
  /// failure in a child stack will cause the parent stack creation to fail and
  /// all stacks to be deleted.
  ///
  /// Parameter [parameters] :
  /// A list of <code>Parameter</code> structures that specify input parameters
  /// for the change set. For more information, see the <a>Parameter</a> data
  /// type.
  ///
  /// Parameter [resourceTypes] :
  /// Specifies which resource types you can work with, such as
  /// <code>AWS::EC2::Instance</code> or <code>Custom::MyCustomInstance</code>.
  ///
  /// If the list of resource types doesn't include a resource type that you're
  /// updating, the stack update fails. By default, CloudFormation grants
  /// permissions to all resource types. IAM uses this parameter for condition
  /// keys in IAM policies for CloudFormation. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html">Control
  /// CloudFormation access with Identity and Access Management</a> in the
  /// <i>CloudFormation User Guide</i>.
  /// <note>
  /// Only one of the <code>Capabilities</code> and <code>ResourceType</code>
  /// parameters can be specified.
  /// </note>
  ///
  /// Parameter [resourcesToImport] :
  /// The resources to import into your stack.
  ///
  /// Parameter [roleARN] :
  /// The Amazon Resource Name (ARN) of an IAM role that CloudFormation assumes
  /// when executing the change set. CloudFormation uses the role's credentials
  /// to make calls on your behalf. CloudFormation uses this role for all future
  /// operations on the stack. Provided that users have permission to operate on
  /// the stack, CloudFormation uses this role even if the users don't have
  /// permission to pass it. Ensure that the role grants least permission.
  ///
  /// If you don't specify a value, CloudFormation uses the role that was
  /// previously associated with the stack. If no role is available,
  /// CloudFormation uses a temporary session that is generated from your user
  /// credentials.
  ///
  /// Parameter [rollbackConfiguration] :
  /// The rollback triggers for CloudFormation to monitor during stack creation
  /// and updating operations, and for the specified monitoring period
  /// afterwards.
  ///
  /// Parameter [tags] :
  /// Key-value pairs to associate with this stack. CloudFormation also
  /// propagates these tags to resources in the stack. You can specify a maximum
  /// of 50 tags.
  ///
  /// Parameter [templateBody] :
  /// A structure that contains the body of the revised template, with a minimum
  /// length of 1 byte and a maximum length of 51,200 bytes. CloudFormation
  /// generates the change set by comparing this template with the template of
  /// the stack that you specified.
  ///
  /// Conditional: You must specify only one of the following parameters:
  /// <code>TemplateBody</code>, <code>TemplateURL</code>, or set the
  /// <code>UsePreviousTemplate</code> to <code>true</code>.
  ///
  /// Parameter [templateURL] :
  /// The URL of the file that contains the revised template. The URL must point
  /// to a template (max size: 1 MB) that's located in an Amazon S3 bucket or a
  /// Systems Manager document. CloudFormation generates the change set by
  /// comparing this template with the stack that you specified. The location
  /// for an Amazon S3 bucket must start with <code>https://</code>. URLs from
  /// S3 static websites are not supported.
  ///
  /// Conditional: You must specify only one of the following parameters:
  /// <code>TemplateBody</code>, <code>TemplateURL</code>, or set the
  /// <code>UsePreviousTemplate</code> to <code>true</code>.
  ///
  /// Parameter [usePreviousTemplate] :
  /// Whether to reuse the template that's associated with the stack to create
  /// the change set.
  ///
  /// When using templates with the <code>AWS::LanguageExtensions</code>
  /// transform, provide the template instead of using
  /// <code>UsePreviousTemplate</code> to ensure new parameter values and
  /// Systems Manager parameter updates are applied correctly. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/transform-aws-languageextensions.html">AWS::LanguageExtensions
  /// transform</a>.
  ///
  /// Conditional: You must specify only one of the following parameters:
  /// <code>TemplateBody</code>, <code>TemplateURL</code>, or set the
  /// <code>UsePreviousTemplate</code> to <code>true</code>.
  Future<CreateChangeSetOutput> createChangeSet({
    required String changeSetName,
    required String stackName,
    List<Capability>? capabilities,
    ChangeSetType? changeSetType,
    String? clientToken,
    DeploymentConfig? deploymentConfig,
    DeploymentMode? deploymentMode,
    String? description,
    bool? disableValidation,
    bool? importExistingResources,
    bool? includeNestedStacks,
    List<String>? notificationARNs,
    OnStackFailure? onStackFailure,
    List<Parameter>? parameters,
    List<String>? resourceTypes,
    List<ResourceToImport>? resourcesToImport,
    String? roleARN,
    RollbackConfiguration? rollbackConfiguration,
    List<Tag>? tags,
    String? templateBody,
    String? templateURL,
    bool? usePreviousTemplate,
  }) async {
    final $request = <String, String>{
      'ChangeSetName': changeSetName,
      'StackName': stackName,
      if (capabilities != null)
        if (capabilities.isEmpty)
          'Capabilities': ''
        else
          for (var i1 = 0; i1 < capabilities.length; i1++)
            'Capabilities.member.${i1 + 1}': capabilities[i1].value,
      if (changeSetType != null) 'ChangeSetType': changeSetType.value,
      if (clientToken != null) 'ClientToken': clientToken,
      if (deploymentConfig != null)
        for (var e1 in deploymentConfig.toQueryMap().entries)
          'DeploymentConfig.${e1.key}': e1.value,
      if (deploymentMode != null) 'DeploymentMode': deploymentMode.value,
      if (description != null) 'Description': description,
      if (disableValidation != null)
        'DisableValidation': disableValidation.toString(),
      if (importExistingResources != null)
        'ImportExistingResources': importExistingResources.toString(),
      if (includeNestedStacks != null)
        'IncludeNestedStacks': includeNestedStacks.toString(),
      if (notificationARNs != null)
        if (notificationARNs.isEmpty)
          'NotificationARNs': ''
        else
          for (var i1 = 0; i1 < notificationARNs.length; i1++)
            'NotificationARNs.member.${i1 + 1}': notificationARNs[i1],
      if (onStackFailure != null) 'OnStackFailure': onStackFailure.value,
      if (parameters != null)
        if (parameters.isEmpty)
          'Parameters': ''
        else
          for (var i1 = 0; i1 < parameters.length; i1++)
            for (var e3 in parameters[i1].toQueryMap().entries)
              'Parameters.member.${i1 + 1}.${e3.key}': e3.value,
      if (resourceTypes != null)
        if (resourceTypes.isEmpty)
          'ResourceTypes': ''
        else
          for (var i1 = 0; i1 < resourceTypes.length; i1++)
            'ResourceTypes.member.${i1 + 1}': resourceTypes[i1],
      if (resourcesToImport != null)
        if (resourcesToImport.isEmpty)
          'ResourcesToImport': ''
        else
          for (var i1 = 0; i1 < resourcesToImport.length; i1++)
            for (var e3 in resourcesToImport[i1].toQueryMap().entries)
              'ResourcesToImport.member.${i1 + 1}.${e3.key}': e3.value,
      if (roleARN != null) 'RoleARN': roleARN,
      if (rollbackConfiguration != null)
        for (var e1 in rollbackConfiguration.toQueryMap().entries)
          'RollbackConfiguration.${e1.key}': e1.value,
      if (tags != null)
        if (tags.isEmpty)
          'Tags': ''
        else
          for (var i1 = 0; i1 < tags.length; i1++)
            for (var e3 in tags[i1].toQueryMap().entries)
              'Tags.member.${i1 + 1}.${e3.key}': e3.value,
      if (templateBody != null) 'TemplateBody': templateBody,
      if (templateURL != null) 'TemplateURL': templateURL,
      if (usePreviousTemplate != null)
        'UsePreviousTemplate': usePreviousTemplate.toString(),
    };
    final $result = await _protocol.send(
      $request,
      action: 'CreateChangeSet',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'CreateChangeSetResult',
    );
    return CreateChangeSetOutput.fromXml($result);
  }

  /// Creates a template from existing resources that are not already managed
  /// with CloudFormation. You can check the status of the template generation
  /// using the <code>DescribeGeneratedTemplate</code> API action.
  ///
  /// May throw [AlreadyExistsException].
  /// May throw [ConcurrentResourcesLimitExceededException].
  /// May throw [LimitExceededException].
  ///
  /// Parameter [generatedTemplateName] :
  /// The name assigned to the generated template.
  ///
  /// Parameter [resources] :
  /// An optional list of resources to be included in the generated template.
  ///
  /// If no resources are specified,the template will be created without any
  /// resources. Resources can be added to the template using the
  /// <code>UpdateGeneratedTemplate</code> API action.
  ///
  /// Parameter [stackName] :
  /// An optional name or ARN of a stack to use as the base stack for the
  /// generated template.
  ///
  /// Parameter [templateConfiguration] :
  /// The configuration details of the generated template, including the
  /// <code>DeletionPolicy</code> and <code>UpdateReplacePolicy</code>.
  Future<CreateGeneratedTemplateOutput> createGeneratedTemplate({
    required String generatedTemplateName,
    List<ResourceDefinition>? resources,
    String? stackName,
    TemplateConfiguration? templateConfiguration,
  }) async {
    final $request = <String, String>{
      'GeneratedTemplateName': generatedTemplateName,
      if (resources != null)
        if (resources.isEmpty)
          'Resources': ''
        else
          for (var i1 = 0; i1 < resources.length; i1++)
            for (var e3 in resources[i1].toQueryMap().entries)
              'Resources.member.${i1 + 1}.${e3.key}': e3.value,
      if (stackName != null) 'StackName': stackName,
      if (templateConfiguration != null)
        for (var e1 in templateConfiguration.toQueryMap().entries)
          'TemplateConfiguration.${e1.key}': e1.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'CreateGeneratedTemplate',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'CreateGeneratedTemplateResult',
    );
    return CreateGeneratedTemplateOutput.fromXml($result);
  }

  /// Creates a stack as specified in the template. After the call completes
  /// successfully, the stack creation starts. You can check the status of the
  /// stack through the <a>DescribeStacks</a> operation.
  ///
  /// For more information about creating a stack and monitoring stack progress,
  /// see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacks.html">Managing
  /// Amazon Web Services resources as a single unit with CloudFormation
  /// stacks</a> in the <i>CloudFormation User Guide</i>.
  ///
  /// May throw [AlreadyExistsException].
  /// May throw [InsufficientCapabilitiesException].
  /// May throw [LimitExceededException].
  /// May throw [TokenAlreadyExistsException].
  ///
  /// Parameter [stackName] :
  /// The name that's associated with the stack. The name must be unique in the
  /// Region in which you are creating the stack.
  /// <note>
  /// A stack name can contain only alphanumeric characters (case sensitive) and
  /// hyphens. It must start with an alphabetical character and can't be longer
  /// than 128 characters.
  /// </note>
  ///
  /// Parameter [capabilities] :
  /// In some cases, you must explicitly acknowledge that your stack template
  /// contains certain capabilities in order for CloudFormation to create the
  /// stack.
  ///
  /// <ul>
  /// <li>
  /// <code>CAPABILITY_IAM</code> and <code>CAPABILITY_NAMED_IAM</code>
  ///
  /// Some stack templates might include resources that can affect permissions
  /// in your Amazon Web Services account; for example, by creating new IAM
  /// users. For those stacks, you must explicitly acknowledge this by
  /// specifying one of these capabilities.
  ///
  /// The following IAM resources require you to specify either the
  /// <code>CAPABILITY_IAM</code> or <code>CAPABILITY_NAMED_IAM</code>
  /// capability.
  ///
  /// <ul>
  /// <li>
  /// If you have IAM resources, you can specify either capability.
  /// </li>
  /// <li>
  /// If you have IAM resources with custom names, you <i>must</i> specify
  /// <code>CAPABILITY_NAMED_IAM</code>.
  /// </li>
  /// <li>
  /// If you don't specify either of these capabilities, CloudFormation returns
  /// an <code>InsufficientCapabilities</code> error.
  /// </li>
  /// </ul>
  /// If your stack template contains these resources, we recommend that you
  /// review all permissions associated with them and edit their permissions if
  /// necessary.
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-accesskey.html">AWS::IAM::AccessKey</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-group.html">AWS::IAM::Group</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-instanceprofile.html">AWS::IAM::InstanceProfile</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-managedpolicy.html">
  /// AWS::IAM::ManagedPolicy</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-policy.html">AWS::IAM::Policy</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-role.html">AWS::IAM::Role</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-user.html">AWS::IAM::User</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-usertogroupaddition.html">AWS::IAM::UserToGroupAddition</a>
  /// </li>
  /// </ul>
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html#using-iam-capabilities">Acknowledging
  /// IAM resources in CloudFormation templates</a>.
  /// </li>
  /// <li>
  /// <code>CAPABILITY_AUTO_EXPAND</code>
  ///
  /// Some template contain macros. Macros perform custom processing on
  /// templates; this can include simple actions like find-and-replace
  /// operations, all the way to extensive transformations of entire templates.
  /// Because of this, users typically create a change set from the processed
  /// template, so that they can review the changes resulting from the macros
  /// before actually creating the stack. If your stack template contains one or
  /// more macros, and you choose to create a stack directly from the processed
  /// template, without first reviewing the resulting changes in a change set,
  /// you must acknowledge this capability. This includes the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/transform-aws-include.html">AWS::Include</a>
  /// and <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/transform-aws-serverless.html">AWS::Serverless</a>
  /// transforms, which are macros hosted by CloudFormation.
  ///
  /// If you want to create a stack from a stack template that contains macros
  /// <i>and</i> nested stacks, you must create the stack directly from the
  /// template using this capability.
  /// <important>
  /// You should only create stacks directly from a stack template that contains
  /// macros if you know what processing the macro performs.
  ///
  /// Each macro relies on an underlying Lambda service function for processing
  /// stack templates. Be aware that the Lambda function owner can update the
  /// function operation without CloudFormation being notified.
  /// </important>
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/template-macros.html">Perform
  /// custom processing on CloudFormation templates with template macros</a>.
  /// </li>
  /// </ul> <note>
  /// Only one of the <code>Capabilities</code> and <code>ResourceType</code>
  /// parameters can be specified.
  /// </note>
  ///
  /// Parameter [clientRequestToken] :
  /// A unique identifier for this <code>CreateStack</code> request. Specify
  /// this token if you plan to retry requests so that CloudFormation knows that
  /// you're not attempting to create a stack with the same name. You might
  /// retry <code>CreateStack</code> requests to ensure that CloudFormation
  /// successfully received them.
  ///
  /// All events initiated by a given stack operation are assigned the same
  /// client request token, which you can use to track operations. For example,
  /// if you execute a <code>CreateStack</code> operation with the token
  /// <code>token1</code>, then all the <code>StackEvents</code> generated by
  /// that operation will have <code>ClientRequestToken</code> set as
  /// <code>token1</code>.
  ///
  /// In the console, stack operations display the client request token on the
  /// Events tab. Stack operations that are initiated from the console use the
  /// token format <i>Console-StackOperation-ID</i>, which helps you easily
  /// identify the stack operation . For example, if you create a stack using
  /// the console, each stack event would be assigned the same token in the
  /// following format:
  /// <code>Console-CreateStack-7f59c3cf-00d2-40c7-b2ff-e75db0987002</code>.
  ///
  /// Parameter [deploymentConfig] :
  /// The deployment configuration for this stack operation, including the
  /// deployment mode.
  ///
  /// Parameter [disableRollback] :
  /// Set to <code>true</code> to disable rollback of the stack if stack
  /// creation failed. You can specify either <code>DisableRollback</code> or
  /// <code>OnFailure</code>, but not both.
  ///
  /// Default: <code>false</code>
  ///
  /// Parameter [disableValidation] :
  /// Set to <code>true</code> to disable pre-deployment validations in
  /// changeset or stack operations.
  ///
  /// Default: <code>false</code>
  ///
  /// Parameter [enableTerminationProtection] :
  /// Whether to enable termination protection on the specified stack. If a user
  /// attempts to delete a stack with termination protection enabled, the
  /// operation fails and the stack remains unchanged. For more information, see
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-protect-stacks.html">Protect
  /// CloudFormation stacks from being deleted</a> in the <i>CloudFormation User
  /// Guide</i>. Termination protection is deactivated on stacks by default.
  ///
  /// For <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-nested-stacks.html">nested
  /// stacks</a>, termination protection is set on the root stack and can't be
  /// changed directly on the nested stack.
  ///
  /// Parameter [notificationARNs] :
  /// The Amazon SNS topic ARNs to publish stack related events. You can find
  /// your Amazon SNS topic ARNs using the Amazon SNS console or your Command
  /// Line Interface (CLI).
  ///
  /// Parameter [onFailure] :
  /// Determines what action will be taken if stack creation fails. This must be
  /// one of: <code>DO_NOTHING</code>, <code>ROLLBACK</code>, or
  /// <code>DELETE</code>. You can specify either <code>OnFailure</code> or
  /// <code>DisableRollback</code>, but not both.
  /// <note>
  /// Although the default setting is <code>ROLLBACK</code>, there is one
  /// exception. This exception occurs when a StackSet attempts to deploy a
  /// stack instance and the stack instance fails to create successfully. In
  /// this case, the <code>CreateStack</code> call overrides the default setting
  /// and sets the value of <code>OnFailure</code> to <code>DELETE</code>.
  /// </note>
  /// Default: <code>ROLLBACK</code>
  ///
  /// Parameter [parameters] :
  /// A list of <code>Parameter</code> structures that specify input parameters
  /// for the stack. For more information, see the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_Parameter.html">Parameter</a>
  /// data type.
  ///
  /// Parameter [resourceTypes] :
  /// Specifies which resource types you can work with, such as
  /// <code>AWS::EC2::Instance</code> or <code>Custom::MyCustomInstance</code>.
  ///
  /// If the list of resource types doesn't include a resource that you're
  /// creating, the stack creation fails. By default, CloudFormation grants
  /// permissions to all resource types. IAM uses this parameter for
  /// CloudFormation-specific condition keys in IAM policies. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html">Control
  /// CloudFormation access with Identity and Access Management</a>.
  /// <note>
  /// Only one of the <code>Capabilities</code> and <code>ResourceType</code>
  /// parameters can be specified.
  /// </note>
  ///
  /// Parameter [retainExceptOnCreate] :
  /// When set to <code>true</code>, newly created resources are deleted when
  /// the operation rolls back. This includes newly created resources marked
  /// with a deletion policy of <code>Retain</code>.
  ///
  /// Default: <code>false</code>
  ///
  /// Parameter [roleARN] :
  /// The Amazon Resource Name (ARN) of an IAM role that CloudFormation assumes
  /// to create the stack. CloudFormation uses the role's credentials to make
  /// calls on your behalf. CloudFormation always uses this role for all future
  /// operations on the stack. Provided that users have permission to operate on
  /// the stack, CloudFormation uses this role even if the users don't have
  /// permission to pass it. Ensure that the role grants least privilege.
  ///
  /// If you don't specify a value, CloudFormation uses the role that was
  /// previously associated with the stack. If no role is available,
  /// CloudFormation uses a temporary session that's generated from your user
  /// credentials.
  ///
  /// Parameter [rollbackConfiguration] :
  /// The rollback triggers for CloudFormation to monitor during stack creation
  /// and updating operations, and for the specified monitoring period
  /// afterwards.
  ///
  /// Parameter [stackPolicyBody] :
  /// Structure that contains the stack policy body. For more information, see
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/protect-stack-resources.html">Prevent
  /// updates to stack resources</a> in the <i>CloudFormation User Guide</i>.
  /// You can specify either the <code>StackPolicyBody</code> or the
  /// <code>StackPolicyURL</code> parameter, but not both.
  ///
  /// Parameter [stackPolicyURL] :
  /// Location of a file that contains the stack policy. The URL must point to a
  /// policy (maximum size: 16 KB) located in an S3 bucket in the same Region as
  /// the stack. The location for an Amazon S3 bucket must start with
  /// <code>https://</code>. URLs from S3 static websites are not supported.
  ///
  /// You can specify either the <code>StackPolicyBody</code> or the
  /// <code>StackPolicyURL</code> parameter, but not both.
  ///
  /// Parameter [tags] :
  /// Key-value pairs to associate with this stack. CloudFormation also
  /// propagates these tags to the resources created in the stack. A maximum
  /// number of 50 tags can be specified.
  ///
  /// Parameter [templateBody] :
  /// Structure that contains the template body with a minimum length of 1 byte
  /// and a maximum length of 51,200 bytes.
  ///
  /// Conditional: You must specify either <code>TemplateBody</code> or
  /// <code>TemplateURL</code>, but not both.
  ///
  /// Parameter [templateURL] :
  /// The URL of a file that contains the template body. The URL must point to a
  /// template (max size: 1 MB) that's located in an Amazon S3 bucket or a
  /// Systems Manager document. The location for an Amazon S3 bucket must start
  /// with <code>https://</code>. URLs from S3 static websites are not
  /// supported.
  ///
  /// Conditional: You must specify either the <code>TemplateBody</code> or the
  /// <code>TemplateURL</code> parameter, but not both.
  ///
  /// Parameter [timeoutInMinutes] :
  /// The amount of time that can pass before the stack status becomes
  /// <code>CREATE_FAILED</code>; if <code>DisableRollback</code> is not set or
  /// is set to <code>false</code>, the stack will be rolled back.
  Future<CreateStackOutput> createStack({
    required String stackName,
    List<Capability>? capabilities,
    String? clientRequestToken,
    DeploymentConfig? deploymentConfig,
    bool? disableRollback,
    bool? disableValidation,
    bool? enableTerminationProtection,
    List<String>? notificationARNs,
    OnFailure? onFailure,
    List<Parameter>? parameters,
    List<String>? resourceTypes,
    bool? retainExceptOnCreate,
    String? roleARN,
    RollbackConfiguration? rollbackConfiguration,
    String? stackPolicyBody,
    String? stackPolicyURL,
    List<Tag>? tags,
    String? templateBody,
    String? templateURL,
    int? timeoutInMinutes,
  }) async {
    _s.validateNumRange(
      'timeoutInMinutes',
      timeoutInMinutes,
      1,
      1152921504606846976,
    );
    final $request = <String, String>{
      'StackName': stackName,
      if (capabilities != null)
        if (capabilities.isEmpty)
          'Capabilities': ''
        else
          for (var i1 = 0; i1 < capabilities.length; i1++)
            'Capabilities.member.${i1 + 1}': capabilities[i1].value,
      if (clientRequestToken != null) 'ClientRequestToken': clientRequestToken,
      if (deploymentConfig != null)
        for (var e1 in deploymentConfig.toQueryMap().entries)
          'DeploymentConfig.${e1.key}': e1.value,
      if (disableRollback != null)
        'DisableRollback': disableRollback.toString(),
      if (disableValidation != null)
        'DisableValidation': disableValidation.toString(),
      if (enableTerminationProtection != null)
        'EnableTerminationProtection': enableTerminationProtection.toString(),
      if (notificationARNs != null)
        if (notificationARNs.isEmpty)
          'NotificationARNs': ''
        else
          for (var i1 = 0; i1 < notificationARNs.length; i1++)
            'NotificationARNs.member.${i1 + 1}': notificationARNs[i1],
      if (onFailure != null) 'OnFailure': onFailure.value,
      if (parameters != null)
        if (parameters.isEmpty)
          'Parameters': ''
        else
          for (var i1 = 0; i1 < parameters.length; i1++)
            for (var e3 in parameters[i1].toQueryMap().entries)
              'Parameters.member.${i1 + 1}.${e3.key}': e3.value,
      if (resourceTypes != null)
        if (resourceTypes.isEmpty)
          'ResourceTypes': ''
        else
          for (var i1 = 0; i1 < resourceTypes.length; i1++)
            'ResourceTypes.member.${i1 + 1}': resourceTypes[i1],
      if (retainExceptOnCreate != null)
        'RetainExceptOnCreate': retainExceptOnCreate.toString(),
      if (roleARN != null) 'RoleARN': roleARN,
      if (rollbackConfiguration != null)
        for (var e1 in rollbackConfiguration.toQueryMap().entries)
          'RollbackConfiguration.${e1.key}': e1.value,
      if (stackPolicyBody != null) 'StackPolicyBody': stackPolicyBody,
      if (stackPolicyURL != null) 'StackPolicyURL': stackPolicyURL,
      if (tags != null)
        if (tags.isEmpty)
          'Tags': ''
        else
          for (var i1 = 0; i1 < tags.length; i1++)
            for (var e3 in tags[i1].toQueryMap().entries)
              'Tags.member.${i1 + 1}.${e3.key}': e3.value,
      if (templateBody != null) 'TemplateBody': templateBody,
      if (templateURL != null) 'TemplateURL': templateURL,
      if (timeoutInMinutes != null)
        'TimeoutInMinutes': timeoutInMinutes.toString(),
    };
    final $result = await _protocol.send(
      $request,
      action: 'CreateStack',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'CreateStackResult',
    );
    return CreateStackOutput.fromXml($result);
  }

  /// Creates stack instances for the specified accounts, within the specified
  /// Amazon Web Services Regions. A stack instance refers to a stack in a
  /// specific account and Region. You must specify at least one value for
  /// either <code>Accounts</code> or <code>DeploymentTargets</code>, and you
  /// must specify at least one value for <code>Regions</code>.
  /// <note>
  /// The maximum number of organizational unit (OUs) supported by a
  /// <code>CreateStackInstances</code> operation is 50.
  ///
  /// If you need more than 50, consider the following options:
  ///
  /// <ul>
  /// <li>
  /// <i>Batch processing:</i> If you don't want to expose your OU hierarchy,
  /// split up the operations into multiple calls with less than 50 OUs each.
  /// </li>
  /// <li>
  /// <i>Parent OU strategy:</i> If you don't mind exposing the OU hierarchy,
  /// target a parent OU that contains all desired child OUs.
  /// </li>
  /// </ul> </note>
  ///
  /// May throw [InvalidOperationException].
  /// May throw [LimitExceededException].
  /// May throw [OperationIdAlreadyExistsException].
  /// May throw [OperationInProgressException].
  /// May throw [StackSetNotFoundException].
  /// May throw [StaleRequestException].
  ///
  /// Parameter [regions] :
  /// The names of one or more Amazon Web Services Regions where you want to
  /// create stack instances using the specified Amazon Web Services accounts.
  ///
  /// Parameter [stackSetName] :
  /// The name or unique ID of the StackSet that you want to create stack
  /// instances from.
  ///
  /// Parameter [accounts] :
  /// \[Self-managed permissions\] The account IDs of one or more Amazon Web
  /// Services accounts that you want to create stack instances in the specified
  /// Region(s) for.
  ///
  /// You can specify <code>Accounts</code> or <code>DeploymentTargets</code>,
  /// but not both.
  ///
  /// Parameter [callAs] :
  /// \[Service-managed permissions\] Specifies whether you are acting as an
  /// account administrator in the organization's management account or as a
  /// delegated administrator in a member account.
  ///
  /// By default, <code>SELF</code> is specified. Use <code>SELF</code> for
  /// StackSets with self-managed permissions.
  ///
  /// <ul>
  /// <li>
  /// If you are signed in to the management account, specify <code>SELF</code>.
  /// </li>
  /// <li>
  /// If you are signed in to a delegated administrator account, specify
  /// <code>DELEGATED_ADMIN</code>.
  ///
  /// Your Amazon Web Services account must be registered as a delegated
  /// administrator in the management account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html">Register
  /// a delegated administrator</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [deploymentTargets] :
  /// \[Service-managed permissions\] The Organizations accounts in which to
  /// create stack instances in the specified Amazon Web Services Regions.
  ///
  /// You can specify <code>Accounts</code> or <code>DeploymentTargets</code>,
  /// but not both.
  ///
  /// Parameter [operationId] :
  /// The unique identifier for this StackSet operation.
  ///
  /// The operation ID also functions as an idempotency token, to ensure that
  /// CloudFormation performs the StackSet operation only once, even if you
  /// retry the request multiple times. You might retry StackSet operation
  /// requests to ensure that CloudFormation successfully received them.
  ///
  /// If you don't specify an operation ID, the SDK generates one automatically.
  ///
  /// Repeating this StackSet operation with a new operation ID retries all
  /// stack instances whose status is <code>OUTDATED</code>.
  ///
  /// Parameter [operationPreferences] :
  /// Preferences for how CloudFormation performs this StackSet operation.
  ///
  /// Parameter [parameterOverrides] :
  /// A list of StackSet parameters whose values you want to override in the
  /// selected stack instances.
  ///
  /// Any overridden parameter values will be applied to all stack instances in
  /// the specified accounts and Amazon Web Services Regions. When specifying
  /// parameters and their values, be aware of how CloudFormation sets parameter
  /// values during stack instance operations:
  ///
  /// <ul>
  /// <li>
  /// To override the current value for a parameter, include the parameter and
  /// specify its value.
  /// </li>
  /// <li>
  /// To leave an overridden parameter set to its present value, include the
  /// parameter and specify <code>UsePreviousValue</code> as <code>true</code>.
  /// (You can't specify both a value and set <code>UsePreviousValue</code> to
  /// <code>true</code>.)
  /// </li>
  /// <li>
  /// To set an overridden parameter back to the value specified in the
  /// StackSet, specify a parameter list but don't include the parameter in the
  /// list.
  /// </li>
  /// <li>
  /// To leave all parameters set to their present values, don't specify this
  /// property at all.
  /// </li>
  /// </ul>
  /// During StackSet updates, any parameter values overridden for a stack
  /// instance aren't updated, but retain their overridden value.
  ///
  /// You can only override the parameter <i>values</i> that are specified in
  /// the StackSet; to add or delete a parameter itself, use <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_UpdateStackSet.html">UpdateStackSet</a>
  /// to update the StackSet template.
  Future<CreateStackInstancesOutput> createStackInstances({
    required List<String> regions,
    required String stackSetName,
    List<String>? accounts,
    CallAs? callAs,
    DeploymentTargets? deploymentTargets,
    String? operationId,
    StackSetOperationPreferences? operationPreferences,
    List<Parameter>? parameterOverrides,
  }) async {
    final $request = <String, String>{
      if (regions.isEmpty)
        'Regions': ''
      else
        for (var i1 = 0; i1 < regions.length; i1++)
          'Regions.member.${i1 + 1}': regions[i1],
      'StackSetName': stackSetName,
      if (accounts != null)
        if (accounts.isEmpty)
          'Accounts': ''
        else
          for (var i1 = 0; i1 < accounts.length; i1++)
            'Accounts.member.${i1 + 1}': accounts[i1],
      if (callAs != null) 'CallAs': callAs.value,
      if (deploymentTargets != null)
        for (var e1 in deploymentTargets.toQueryMap().entries)
          'DeploymentTargets.${e1.key}': e1.value,
      'OperationId': operationId ?? _s.generateIdempotencyToken(),
      if (operationPreferences != null)
        for (var e1 in operationPreferences.toQueryMap().entries)
          'OperationPreferences.${e1.key}': e1.value,
      if (parameterOverrides != null)
        if (parameterOverrides.isEmpty)
          'ParameterOverrides': ''
        else
          for (var i1 = 0; i1 < parameterOverrides.length; i1++)
            for (var e3 in parameterOverrides[i1].toQueryMap().entries)
              'ParameterOverrides.member.${i1 + 1}.${e3.key}': e3.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'CreateStackInstances',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'CreateStackInstancesResult',
    );
    return CreateStackInstancesOutput.fromXml($result);
  }

  /// Creates a refactor across multiple stacks, with the list of stacks and
  /// resources that are affected.
  ///
  /// Parameter [stackDefinitions] :
  /// The stacks being refactored.
  ///
  /// Parameter [description] :
  /// A description to help you identify the stack refactor.
  ///
  /// Parameter [enableStackCreation] :
  /// Determines if a new stack is created with the refactor.
  ///
  /// Parameter [resourceMappings] :
  /// The mappings for the stack resource <code>Source</code> and stack resource
  /// <code>Destination</code>.
  Future<CreateStackRefactorOutput> createStackRefactor({
    required List<StackDefinition> stackDefinitions,
    String? description,
    bool? enableStackCreation,
    List<ResourceMapping>? resourceMappings,
  }) async {
    final $request = <String, String>{
      if (stackDefinitions.isEmpty)
        'StackDefinitions': ''
      else
        for (var i1 = 0; i1 < stackDefinitions.length; i1++)
          for (var e3 in stackDefinitions[i1].toQueryMap().entries)
            'StackDefinitions.member.${i1 + 1}.${e3.key}': e3.value,
      if (description != null) 'Description': description,
      if (enableStackCreation != null)
        'EnableStackCreation': enableStackCreation.toString(),
      if (resourceMappings != null)
        if (resourceMappings.isEmpty)
          'ResourceMappings': ''
        else
          for (var i1 = 0; i1 < resourceMappings.length; i1++)
            for (var e3 in resourceMappings[i1].toQueryMap().entries)
              'ResourceMappings.member.${i1 + 1}.${e3.key}': e3.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'CreateStackRefactor',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'CreateStackRefactorResult',
    );
    return CreateStackRefactorOutput.fromXml($result);
  }

  /// Creates a StackSet.
  ///
  /// May throw [CreatedButModifiedException].
  /// May throw [LimitExceededException].
  /// May throw [NameAlreadyExistsException].
  ///
  /// Parameter [stackSetName] :
  /// The name to associate with the StackSet. The name must be unique in the
  /// Region where you create your StackSet.
  /// <note>
  /// A stack name can contain only alphanumeric characters (case-sensitive) and
  /// hyphens. It must start with an alphabetic character and can't be longer
  /// than 128 characters.
  /// </note>
  ///
  /// Parameter [administrationRoleARN] :
  /// The Amazon Resource Name (ARN) of the IAM role to use to create this
  /// StackSet.
  ///
  /// Specify an IAM role only if you are using customized administrator roles
  /// to control which users or groups can manage specific StackSets within the
  /// same administrator account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-prereqs-self-managed.html">Grant
  /// self-managed permissions</a> in the <i>CloudFormation User Guide</i>.
  ///
  /// Valid only if the permissions model is <code>SELF_MANAGED</code>.
  ///
  /// Parameter [autoDeployment] :
  /// Describes whether StackSets automatically deploys to Organizations
  /// accounts that are added to the target organization or organizational unit
  /// (OU). For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-manage-auto-deployment.html">Enable
  /// or disable automatic deployments for StackSets in Organizations</a> in the
  /// <i>CloudFormation User Guide</i>.
  ///
  /// Required if the permissions model is <code>SERVICE_MANAGED</code>. (Not
  /// used with self-managed permissions.)
  ///
  /// Parameter [callAs] :
  /// Specifies whether you are acting as an account administrator in the
  /// organization's management account or as a delegated administrator in a
  /// member account.
  ///
  /// By default, <code>SELF</code> is specified. Use <code>SELF</code> for
  /// StackSets with self-managed permissions.
  ///
  /// <ul>
  /// <li>
  /// To create a StackSet with service-managed permissions while signed in to
  /// the management account, specify <code>SELF</code>.
  /// </li>
  /// <li>
  /// To create a StackSet with service-managed permissions while signed in to a
  /// delegated administrator account, specify <code>DELEGATED_ADMIN</code>.
  ///
  /// Your Amazon Web Services account must be registered as a delegated admin
  /// in the management account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html">Register
  /// a delegated administrator</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// </ul>
  /// StackSets with service-managed permissions are created in the management
  /// account, including StackSets that are created by delegated administrators.
  ///
  /// Valid only if the permissions model is <code>SERVICE_MANAGED</code>.
  ///
  /// Parameter [capabilities] :
  /// In some cases, you must explicitly acknowledge that your StackSet template
  /// contains certain capabilities in order for CloudFormation to create the
  /// StackSet and related stack instances.
  ///
  /// <ul>
  /// <li>
  /// <code>CAPABILITY_IAM</code> and <code>CAPABILITY_NAMED_IAM</code>
  ///
  /// Some stack templates might include resources that can affect permissions
  /// in your Amazon Web Services account; for example, by creating new IAM
  /// users. For those StackSets, you must explicitly acknowledge this by
  /// specifying one of these capabilities.
  ///
  /// The following IAM resources require you to specify either the
  /// <code>CAPABILITY_IAM</code> or <code>CAPABILITY_NAMED_IAM</code>
  /// capability.
  ///
  /// <ul>
  /// <li>
  /// If you have IAM resources, you can specify either capability.
  /// </li>
  /// <li>
  /// If you have IAM resources with custom names, you <i>must</i> specify
  /// <code>CAPABILITY_NAMED_IAM</code>.
  /// </li>
  /// <li>
  /// If you don't specify either of these capabilities, CloudFormation returns
  /// an <code>InsufficientCapabilities</code> error.
  /// </li>
  /// </ul>
  /// If your stack template contains these resources, we recommend that you
  /// review all permissions associated with them and edit their permissions if
  /// necessary.
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-accesskey.html">AWS::IAM::AccessKey</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-group.html">AWS::IAM::Group</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-instanceprofile.html">AWS::IAM::InstanceProfile</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-policy.html">AWS::IAM::Policy</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-role.html">AWS::IAM::Role</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-user.html">AWS::IAM::User</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-usertogroupaddition.html">AWS::IAM::UserToGroupAddition</a>
  /// </li>
  /// </ul>
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html#using-iam-capabilities">Acknowledging
  /// IAM resources in CloudFormation templates</a>.
  /// </li>
  /// <li>
  /// <code>CAPABILITY_AUTO_EXPAND</code>
  ///
  /// Some templates reference macros. If your StackSet template references one
  /// or more macros, you must create the StackSet directly from the processed
  /// template, without first reviewing the resulting changes in a change set.
  /// To create the StackSet directly, you must acknowledge this capability. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/template-macros.html">Perform
  /// custom processing on CloudFormation templates with template macros</a>.
  /// <important>
  /// StackSets with service-managed permissions don't currently support the use
  /// of macros in templates. (This includes the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/transform-aws-include.html">AWS::Include</a>
  /// and <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/transform-aws-serverless.html">AWS::Serverless</a>
  /// transforms, which are macros hosted by CloudFormation.) Even if you
  /// specify this capability for a StackSet with service-managed permissions,
  /// if you reference a macro in your template the StackSet operation will
  /// fail.
  /// </important> </li>
  /// </ul>
  ///
  /// Parameter [clientRequestToken] :
  /// A unique identifier for this <code>CreateStackSet</code> request. Specify
  /// this token if you plan to retry requests so that CloudFormation knows that
  /// you're not attempting to create another StackSet with the same name. You
  /// might retry <code>CreateStackSet</code> requests to ensure that
  /// CloudFormation successfully received them.
  ///
  /// If you don't specify an operation ID, the SDK generates one automatically.
  ///
  /// Parameter [description] :
  /// A description of the StackSet. You can use the description to identify the
  /// StackSet's purpose or other important information.
  ///
  /// Parameter [executionRoleName] :
  /// The name of the IAM execution role to use to create the StackSet. If you
  /// do not specify an execution role, CloudFormation uses the
  /// <code>AWSCloudFormationStackSetExecutionRole</code> role for the StackSet
  /// operation.
  ///
  /// Specify an IAM role only if you are using customized execution roles to
  /// control which stack resources users and groups can include in their
  /// StackSets.
  ///
  /// Valid only if the permissions model is <code>SELF_MANAGED</code>.
  ///
  /// Parameter [managedExecution] :
  /// Describes whether CloudFormation performs non-conflicting operations
  /// concurrently and queues conflicting operations.
  ///
  /// Parameter [parameters] :
  /// The input parameters for the StackSet template.
  ///
  /// Parameter [permissionModel] :
  /// Describes how the IAM roles required for StackSet operations are created.
  /// By default, <code>SELF-MANAGED</code> is specified.
  ///
  /// <ul>
  /// <li>
  /// With <code>self-managed</code> permissions, you must create the
  /// administrator and execution roles required to deploy to target accounts.
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-prereqs-self-managed.html">Grant
  /// self-managed permissions</a>.
  /// </li>
  /// <li>
  /// With <code>service-managed</code> permissions, StackSets automatically
  /// creates the IAM roles required to deploy to accounts managed by
  /// Organizations. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-activate-trusted-access.html">Activate
  /// trusted access for StackSets with Organizations</a>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [stackId] :
  /// The stack ID you are importing into a new StackSet. Specify the Amazon
  /// Resource Name (ARN) of the stack.
  ///
  /// Parameter [tags] :
  /// The key-value pairs to associate with this StackSet and the stacks created
  /// from it. CloudFormation also propagates these tags to supported resources
  /// that are created in the stacks. A maximum number of 50 tags can be
  /// specified.
  ///
  /// If you specify tags as part of a <code>CreateStackSet</code> action,
  /// CloudFormation checks to see if you have the required IAM permission to
  /// tag resources. If you don't, the entire <code>CreateStackSet</code> action
  /// fails with an <code>access denied</code> error, and the StackSet is not
  /// created.
  ///
  /// Parameter [templateBody] :
  /// The structure that contains the template body, with a minimum length of 1
  /// byte and a maximum length of 51,200 bytes.
  ///
  /// Conditional: You must specify either the <code>TemplateBody</code> or the
  /// <code>TemplateURL</code> parameter, but not both.
  ///
  /// Parameter [templateURL] :
  /// The URL of a file that contains the template body. The URL must point to a
  /// template (maximum size: 1 MB) that's located in an Amazon S3 bucket or a
  /// Systems Manager document. The location for an Amazon S3 bucket must start
  /// with <code>https://</code>. S3 static website URLs are not supported.
  ///
  /// Conditional: You must specify either the <code>TemplateBody</code> or the
  /// <code>TemplateURL</code> parameter, but not both.
  Future<CreateStackSetOutput> createStackSet({
    required String stackSetName,
    String? administrationRoleARN,
    AutoDeployment? autoDeployment,
    CallAs? callAs,
    List<Capability>? capabilities,
    String? clientRequestToken,
    String? description,
    String? executionRoleName,
    ManagedExecution? managedExecution,
    List<Parameter>? parameters,
    PermissionModels? permissionModel,
    String? stackId,
    List<Tag>? tags,
    String? templateBody,
    String? templateURL,
  }) async {
    final $request = <String, String>{
      'StackSetName': stackSetName,
      if (administrationRoleARN != null)
        'AdministrationRoleARN': administrationRoleARN,
      if (autoDeployment != null)
        for (var e1 in autoDeployment.toQueryMap().entries)
          'AutoDeployment.${e1.key}': e1.value,
      if (callAs != null) 'CallAs': callAs.value,
      if (capabilities != null)
        if (capabilities.isEmpty)
          'Capabilities': ''
        else
          for (var i1 = 0; i1 < capabilities.length; i1++)
            'Capabilities.member.${i1 + 1}': capabilities[i1].value,
      'ClientRequestToken': clientRequestToken ?? _s.generateIdempotencyToken(),
      if (description != null) 'Description': description,
      if (executionRoleName != null) 'ExecutionRoleName': executionRoleName,
      if (managedExecution != null)
        for (var e1 in managedExecution.toQueryMap().entries)
          'ManagedExecution.${e1.key}': e1.value,
      if (parameters != null)
        if (parameters.isEmpty)
          'Parameters': ''
        else
          for (var i1 = 0; i1 < parameters.length; i1++)
            for (var e3 in parameters[i1].toQueryMap().entries)
              'Parameters.member.${i1 + 1}.${e3.key}': e3.value,
      if (permissionModel != null) 'PermissionModel': permissionModel.value,
      if (stackId != null) 'StackId': stackId,
      if (tags != null)
        if (tags.isEmpty)
          'Tags': ''
        else
          for (var i1 = 0; i1 < tags.length; i1++)
            for (var e3 in tags[i1].toQueryMap().entries)
              'Tags.member.${i1 + 1}.${e3.key}': e3.value,
      if (templateBody != null) 'TemplateBody': templateBody,
      if (templateURL != null) 'TemplateURL': templateURL,
    };
    final $result = await _protocol.send(
      $request,
      action: 'CreateStackSet',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'CreateStackSetResult',
    );
    return CreateStackSetOutput.fromXml($result);
  }

  /// Deactivates trusted access with Organizations. If trusted access is
  /// deactivated, the management account does not have permissions to create
  /// and manage service-managed StackSets for your organization.
  ///
  /// May throw [InvalidOperationException].
  /// May throw [OperationNotFoundException].
  Future<void> deactivateOrganizationsAccess() async {
    final $request = <String, String>{};
    await _protocol.send(
      $request,
      action: 'DeactivateOrganizationsAccess',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DeactivateOrganizationsAccessResult',
    );
  }

  /// Deactivates a public third-party extension, such as a resource or module,
  /// or a CloudFormation Hook when you no longer use it.
  ///
  /// Deactivating an extension deletes the configuration details that are
  /// associated with it. To temporarily disable a CloudFormation Hook instead,
  /// you can use <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_SetTypeConfiguration.html">SetTypeConfiguration</a>.
  ///
  /// Once deactivated, an extension can't be used in any CloudFormation
  /// operation. This includes stack update operations where the stack template
  /// includes the extension, even if no updates are being made to the
  /// extension. In addition, deactivated extensions aren't automatically
  /// updated if a new version of the extension is released.
  ///
  /// To see which extensions are currently activated, use <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ListTypes.html">ListTypes</a>.
  ///
  /// May throw [CFNRegistryException].
  /// May throw [TypeNotFoundException].
  ///
  /// Parameter [arn] :
  /// The Amazon Resource Name (ARN) for the extension in this account and
  /// Region.
  ///
  /// Conditional: You must specify either <code>Arn</code>, or
  /// <code>TypeName</code> and <code>Type</code>.
  ///
  /// Parameter [type] :
  /// The extension type.
  ///
  /// Conditional: You must specify either <code>Arn</code>, or
  /// <code>TypeName</code> and <code>Type</code>.
  ///
  /// Parameter [typeName] :
  /// The type name of the extension in this account and Region. If you
  /// specified a type name alias when enabling the extension, use the type name
  /// alias.
  ///
  /// Conditional: You must specify either <code>Arn</code>, or
  /// <code>TypeName</code> and <code>Type</code>.
  Future<void> deactivateType({
    String? arn,
    ThirdPartyType? type,
    String? typeName,
  }) async {
    final $request = <String, String>{
      if (arn != null) 'Arn': arn,
      if (type != null) 'Type': type.value,
      if (typeName != null) 'TypeName': typeName,
    };
    await _protocol.send(
      $request,
      action: 'DeactivateType',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DeactivateTypeResult',
    );
  }

  /// Deletes the specified change set. Deleting change sets ensures that no one
  /// executes the wrong change set.
  ///
  /// If the call successfully completes, CloudFormation successfully deleted
  /// the change set.
  ///
  /// If <code>IncludeNestedStacks</code> specifies <code>True</code> during the
  /// creation of the nested change set, then <code>DeleteChangeSet</code> will
  /// delete all change sets that belong to the stacks hierarchy and will also
  /// delete all change sets for nested stacks with the status of
  /// <code>REVIEW_IN_PROGRESS</code>.
  ///
  /// May throw [InvalidChangeSetStatusException].
  ///
  /// Parameter [changeSetName] :
  /// The name or Amazon Resource Name (ARN) of the change set that you want to
  /// delete.
  ///
  /// Parameter [stackName] :
  /// If you specified the name of a change set to delete, specify the stack
  /// name or Amazon Resource Name (ARN) that's associated with it.
  Future<void> deleteChangeSet({
    required String changeSetName,
    String? stackName,
  }) async {
    final $request = <String, String>{
      'ChangeSetName': changeSetName,
      if (stackName != null) 'StackName': stackName,
    };
    await _protocol.send(
      $request,
      action: 'DeleteChangeSet',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DeleteChangeSetResult',
    );
  }

  /// Deleted a generated template.
  ///
  /// May throw [ConcurrentResourcesLimitExceededException].
  /// May throw [GeneratedTemplateNotFoundException].
  ///
  /// Parameter [generatedTemplateName] :
  /// The name or Amazon Resource Name (ARN) of a generated template.
  Future<void> deleteGeneratedTemplate({
    required String generatedTemplateName,
  }) async {
    final $request = <String, String>{
      'GeneratedTemplateName': generatedTemplateName,
    };
    await _protocol.send(
      $request,
      action: 'DeleteGeneratedTemplate',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes a specified stack. Once the call completes successfully, stack
  /// deletion starts. Deleted stacks don't show up in the <a>DescribeStacks</a>
  /// operation if the deletion has been completed successfully.
  ///
  /// For more information about deleting a stack, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/cfn-console-delete-stack.html">Delete
  /// a stack from the CloudFormation console</a> in the <i>CloudFormation User
  /// Guide</i>.
  ///
  /// May throw [TokenAlreadyExistsException].
  ///
  /// Parameter [stackName] :
  /// The name or the unique stack ID that's associated with the stack.
  ///
  /// Parameter [clientRequestToken] :
  /// A unique identifier for this <code>DeleteStack</code> request. Specify
  /// this token if you plan to retry requests so that CloudFormation knows that
  /// you're not attempting to delete a stack with the same name. You might
  /// retry <code>DeleteStack</code> requests to ensure that CloudFormation
  /// successfully received them.
  ///
  /// All events initiated by a given stack operation are assigned the same
  /// client request token, which you can use to track operations. For example,
  /// if you execute a <code>CreateStack</code> operation with the token
  /// <code>token1</code>, then all the <code>StackEvents</code> generated by
  /// that operation will have <code>ClientRequestToken</code> set as
  /// <code>token1</code>.
  ///
  /// In the console, stack operations display the client request token on the
  /// Events tab. Stack operations that are initiated from the console use the
  /// token format <i>Console-StackOperation-ID</i>, which helps you easily
  /// identify the stack operation . For example, if you create a stack using
  /// the console, each stack event would be assigned the same token in the
  /// following format:
  /// <code>Console-CreateStack-7f59c3cf-00d2-40c7-b2ff-e75db0987002</code>.
  ///
  /// Parameter [deletionMode] :
  /// Specifies the deletion mode for the stack. Possible values are:
  ///
  /// <ul>
  /// <li>
  /// <code>STANDARD</code> - Use the standard behavior. Specifying this value
  /// is the same as not specifying this parameter.
  /// </li>
  /// <li>
  /// <code>FORCE_DELETE_STACK</code> - Delete the stack if it's stuck in a
  /// <code>DELETE_FAILED</code> state due to resource deletion failure.
  /// </li>
  /// </ul>
  ///
  /// Parameter [deploymentConfig] :
  /// The deployment configuration for this stack operation, including the
  /// deployment mode.
  ///
  /// Parameter [retainResources] :
  /// For stacks in the <code>DELETE_FAILED</code> state, a list of resource
  /// logical IDs that are associated with the resources you want to retain.
  /// During deletion, CloudFormation deletes the stack but doesn't delete the
  /// retained resources.
  ///
  /// Retaining resources is useful when you can't delete a resource, such as a
  /// non-empty S3 bucket, but you want to delete the stack.
  ///
  /// Parameter [roleARN] :
  /// The Amazon Resource Name (ARN) of an IAM role that CloudFormation assumes
  /// to delete the stack. CloudFormation uses the role's credentials to make
  /// calls on your behalf.
  ///
  /// If you don't specify a value, CloudFormation uses the role that was
  /// previously associated with the stack. If no role is available,
  /// CloudFormation uses a temporary session that's generated from your user
  /// credentials.
  Future<void> deleteStack({
    required String stackName,
    String? clientRequestToken,
    DeletionMode? deletionMode,
    DeploymentConfig? deploymentConfig,
    List<String>? retainResources,
    String? roleARN,
  }) async {
    final $request = <String, String>{
      'StackName': stackName,
      if (clientRequestToken != null) 'ClientRequestToken': clientRequestToken,
      if (deletionMode != null) 'DeletionMode': deletionMode.value,
      if (deploymentConfig != null)
        for (var e1 in deploymentConfig.toQueryMap().entries)
          'DeploymentConfig.${e1.key}': e1.value,
      if (retainResources != null)
        if (retainResources.isEmpty)
          'RetainResources': ''
        else
          for (var i1 = 0; i1 < retainResources.length; i1++)
            'RetainResources.member.${i1 + 1}': retainResources[i1],
      if (roleARN != null) 'RoleARN': roleARN,
    };
    await _protocol.send(
      $request,
      action: 'DeleteStack',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes stack instances for the specified accounts, in the specified
  /// Amazon Web Services Regions.
  /// <note>
  /// The maximum number of organizational unit (OUs) supported by a
  /// <code>DeleteStackInstances</code> operation is 50.
  ///
  /// If you need more than 50, consider the following options:
  ///
  /// <ul>
  /// <li>
  /// <i>Batch processing:</i> If you don't want to expose your OU hierarchy,
  /// split up the operations into multiple calls with less than 50 OUs each.
  /// </li>
  /// <li>
  /// <i>Parent OU strategy:</i> If you don't mind exposing the OU hierarchy,
  /// target a parent OU that contains all desired child OUs.
  /// </li>
  /// </ul> </note>
  ///
  /// May throw [InvalidOperationException].
  /// May throw [OperationIdAlreadyExistsException].
  /// May throw [OperationInProgressException].
  /// May throw [StackSetNotFoundException].
  /// May throw [StaleRequestException].
  ///
  /// Parameter [regions] :
  /// The Amazon Web Services Regions where you want to delete StackSet
  /// instances.
  ///
  /// Parameter [retainStacks] :
  /// Removes the stack instances from the specified StackSet, but doesn't
  /// delete the stacks. You can't reassociate a retained stack or add an
  /// existing, saved stack to a new stack set.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-concepts.html#stackset-ops-options">StackSet
  /// operation options</a>.
  ///
  /// Parameter [stackSetName] :
  /// The name or unique ID of the StackSet that you want to delete stack
  /// instances for.
  ///
  /// Parameter [accounts] :
  /// \[Self-managed permissions\] The account IDs of the Amazon Web Services
  /// accounts that you want to delete stack instances for.
  ///
  /// You can specify <code>Accounts</code> or <code>DeploymentTargets</code>,
  /// but not both.
  ///
  /// Parameter [callAs] :
  /// \[Service-managed permissions\] Specifies whether you are acting as an
  /// account administrator in the organization's management account or as a
  /// delegated administrator in a member account.
  ///
  /// By default, <code>SELF</code> is specified. Use <code>SELF</code> for
  /// StackSets with self-managed permissions.
  ///
  /// <ul>
  /// <li>
  /// If you are signed in to the management account, specify <code>SELF</code>.
  /// </li>
  /// <li>
  /// If you are signed in to a delegated administrator account, specify
  /// <code>DELEGATED_ADMIN</code>.
  ///
  /// Your Amazon Web Services account must be registered as a delegated
  /// administrator in the management account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html">Register
  /// a delegated administrator</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [deploymentTargets] :
  /// \[Service-managed permissions\] The Organizations accounts from which to
  /// delete stack instances.
  ///
  /// You can specify <code>Accounts</code> or <code>DeploymentTargets</code>,
  /// but not both.
  ///
  /// Parameter [operationId] :
  /// The unique identifier for this StackSet operation.
  ///
  /// If you don't specify an operation ID, the SDK generates one automatically.
  ///
  /// The operation ID also functions as an idempotency token, to ensure that
  /// CloudFormation performs the StackSet operation only once, even if you
  /// retry the request multiple times. You can retry StackSet operation
  /// requests to ensure that CloudFormation successfully received them.
  ///
  /// Repeating this StackSet operation with a new operation ID retries all
  /// stack instances whose status is <code>OUTDATED</code>.
  ///
  /// Parameter [operationPreferences] :
  /// Preferences for how CloudFormation performs this StackSet operation.
  Future<DeleteStackInstancesOutput> deleteStackInstances({
    required List<String> regions,
    required bool retainStacks,
    required String stackSetName,
    List<String>? accounts,
    CallAs? callAs,
    DeploymentTargets? deploymentTargets,
    String? operationId,
    StackSetOperationPreferences? operationPreferences,
  }) async {
    final $request = <String, String>{
      if (regions.isEmpty)
        'Regions': ''
      else
        for (var i1 = 0; i1 < regions.length; i1++)
          'Regions.member.${i1 + 1}': regions[i1],
      'RetainStacks': retainStacks.toString(),
      'StackSetName': stackSetName,
      if (accounts != null)
        if (accounts.isEmpty)
          'Accounts': ''
        else
          for (var i1 = 0; i1 < accounts.length; i1++)
            'Accounts.member.${i1 + 1}': accounts[i1],
      if (callAs != null) 'CallAs': callAs.value,
      if (deploymentTargets != null)
        for (var e1 in deploymentTargets.toQueryMap().entries)
          'DeploymentTargets.${e1.key}': e1.value,
      'OperationId': operationId ?? _s.generateIdempotencyToken(),
      if (operationPreferences != null)
        for (var e1 in operationPreferences.toQueryMap().entries)
          'OperationPreferences.${e1.key}': e1.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DeleteStackInstances',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DeleteStackInstancesResult',
    );
    return DeleteStackInstancesOutput.fromXml($result);
  }

  /// Deletes a StackSet. Before you can delete a StackSet, all its member stack
  /// instances must be deleted. For more information about how to complete
  /// this, see <a>DeleteStackInstances</a>.
  ///
  /// May throw [OperationInProgressException].
  /// May throw [StackSetNotEmptyException].
  ///
  /// Parameter [stackSetName] :
  /// The name or unique ID of the StackSet that you're deleting. You can obtain
  /// this value by running <a>ListStackSets</a>.
  ///
  /// Parameter [callAs] :
  /// \[Service-managed permissions\] Specifies whether you are acting as an
  /// account administrator in the organization's management account or as a
  /// delegated administrator in a member account.
  ///
  /// By default, <code>SELF</code> is specified. Use <code>SELF</code> for
  /// StackSets with self-managed permissions.
  ///
  /// <ul>
  /// <li>
  /// If you are signed in to the management account, specify <code>SELF</code>.
  /// </li>
  /// <li>
  /// If you are signed in to a delegated administrator account, specify
  /// <code>DELEGATED_ADMIN</code>.
  ///
  /// Your Amazon Web Services account must be registered as a delegated
  /// administrator in the management account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html">Register
  /// a delegated administrator</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// </ul>
  Future<void> deleteStackSet({
    required String stackSetName,
    CallAs? callAs,
  }) async {
    final $request = <String, String>{
      'StackSetName': stackSetName,
      if (callAs != null) 'CallAs': callAs.value,
    };
    await _protocol.send(
      $request,
      action: 'DeleteStackSet',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DeleteStackSetResult',
    );
  }

  /// Marks an extension or extension version as <code>DEPRECATED</code> in the
  /// CloudFormation registry, removing it from active use. Deprecated
  /// extensions or extension versions cannot be used in CloudFormation
  /// operations.
  ///
  /// To deregister an entire extension, you must individually deregister all
  /// active versions of that extension. If an extension has only a single
  /// active version, deregistering that version results in the extension itself
  /// being deregistered and marked as deprecated in the registry.
  ///
  /// You can't deregister the default version of an extension if there are
  /// other active version of that extension. If you do deregister the default
  /// version of an extension, the extension type itself is deregistered as well
  /// and marked as deprecated.
  ///
  /// To view the deprecation status of an extension or extension version, use
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_DescribeType.html">DescribeType</a>.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-private-deregister-extension.html">Remove
  /// third-party private extensions from your account</a> in the
  /// <i>CloudFormation User Guide</i>.
  ///
  /// May throw [CFNRegistryException].
  /// May throw [TypeNotFoundException].
  ///
  /// Parameter [arn] :
  /// The Amazon Resource Name (ARN) of the extension.
  ///
  /// Conditional: You must specify either <code>TypeName</code> and
  /// <code>Type</code>, or <code>Arn</code>.
  ///
  /// Parameter [type] :
  /// The kind of extension.
  ///
  /// Conditional: You must specify either <code>TypeName</code> and
  /// <code>Type</code>, or <code>Arn</code>.
  ///
  /// Parameter [typeName] :
  /// The name of the extension.
  ///
  /// Conditional: You must specify either <code>TypeName</code> and
  /// <code>Type</code>, or <code>Arn</code>.
  ///
  /// Parameter [versionId] :
  /// The ID of a specific version of the extension. The version ID is the value
  /// at the end of the Amazon Resource Name (ARN) assigned to the extension
  /// version when it is registered.
  Future<void> deregisterType({
    String? arn,
    RegistryType? type,
    String? typeName,
    String? versionId,
  }) async {
    final $request = <String, String>{
      if (arn != null) 'Arn': arn,
      if (type != null) 'Type': type.value,
      if (typeName != null) 'TypeName': typeName,
      if (versionId != null) 'VersionId': versionId,
    };
    await _protocol.send(
      $request,
      action: 'DeregisterType',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DeregisterTypeResult',
    );
  }

  /// Retrieves your account's CloudFormation limits, such as the maximum number
  /// of stacks that you can create in your account. For more information about
  /// account limits, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/cloudformation-limits.html">Understand
  /// CloudFormation quotas</a> in the <i>CloudFormation User Guide</i>.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  Future<DescribeAccountLimitsOutput> describeAccountLimits({
    String? nextToken,
  }) async {
    final $request = <String, String>{
      if (nextToken != null) 'NextToken': nextToken,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeAccountLimits',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeAccountLimitsResult',
    );
    return DescribeAccountLimitsOutput.fromXml($result);
  }

  /// Returns the inputs for the change set and a list of changes that
  /// CloudFormation will make if you execute the change set. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-updating-stacks-changesets.html">Update
  /// CloudFormation stacks using change sets</a> in the <i>CloudFormation User
  /// Guide</i>.
  ///
  /// May throw [ChangeSetNotFoundException].
  ///
  /// Parameter [changeSetName] :
  /// The name or Amazon Resource Name (ARN) of the change set that you want to
  /// describe.
  ///
  /// Parameter [includePropertyValues] :
  /// If <code>true</code>, the returned changes include detailed changes in the
  /// property values.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  ///
  /// Parameter [stackName] :
  /// If you specified the name of a change set, specify the stack name or ID
  /// (ARN) of the change set you want to describe.
  Future<DescribeChangeSetOutput> describeChangeSet({
    required String changeSetName,
    bool? includePropertyValues,
    String? nextToken,
    String? stackName,
  }) async {
    final $request = <String, String>{
      'ChangeSetName': changeSetName,
      if (includePropertyValues != null)
        'IncludePropertyValues': includePropertyValues.toString(),
      if (nextToken != null) 'NextToken': nextToken,
      if (stackName != null) 'StackName': stackName,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeChangeSet',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeChangeSetResult',
    );
    return DescribeChangeSetOutput.fromXml($result);
  }

  /// Returns Hook-related information for the change set and a list of changes
  /// that CloudFormation makes when you run the change set.
  ///
  /// May throw [ChangeSetNotFoundException].
  ///
  /// Parameter [changeSetName] :
  /// The name or Amazon Resource Name (ARN) of the change set that you want to
  /// describe.
  ///
  /// Parameter [logicalResourceId] :
  /// If specified, lists only the Hooks related to the specified
  /// <code>LogicalResourceId</code>.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  ///
  /// Parameter [stackName] :
  /// If you specified the name of a change set, specify the stack name or stack
  /// ID (ARN) of the change set you want to describe.
  Future<DescribeChangeSetHooksOutput> describeChangeSetHooks({
    required String changeSetName,
    String? logicalResourceId,
    String? nextToken,
    String? stackName,
  }) async {
    final $request = <String, String>{
      'ChangeSetName': changeSetName,
      if (logicalResourceId != null) 'LogicalResourceId': logicalResourceId,
      if (nextToken != null) 'NextToken': nextToken,
      if (stackName != null) 'StackName': stackName,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeChangeSetHooks',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeChangeSetHooksResult',
    );
    return DescribeChangeSetHooksOutput.fromXml($result);
  }

  /// Returns CloudFormation events based on flexible query criteria. Groups
  /// events by operation ID, enabling you to focus on individual stack
  /// operations during deployment.
  ///
  /// An operation is any action performed on a stack, including stack lifecycle
  /// actions (Create, Update, Delete, Rollback), change set creation, nested
  /// stack creation, and automatic rollbacks triggered by failures. Each
  /// operation has a unique identifier (Operation ID) and represents a discrete
  /// change attempt on the stack.
  ///
  /// Returns different types of events including:
  ///
  /// <ul>
  /// <li>
  /// <b>Progress events</b> - Status updates during stack operation execution.
  /// </li>
  /// <li>
  /// <b>Validation errors</b> - Failures from CloudFormation Early Validations.
  /// </li>
  /// <li>
  /// <b>Provisioning errors</b> - Resource creation and update failures.
  /// </li>
  /// <li>
  /// <b>Hook invocation errors</b> - Failures from CloudFormation Hook during
  /// stack operations.
  /// </li>
  /// </ul> <note>
  /// One of <code>ChangeSetName</code>, <code>OperationId</code> or
  /// <code>StackName</code> must be specified as input.
  /// </note>
  ///
  /// Parameter [changeSetName] :
  /// The name or Amazon Resource Name (ARN) of the change set for which you
  /// want to retrieve events.
  ///
  /// Parameter [filters] :
  /// Filters to apply when retrieving events.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  ///
  /// Parameter [operationId] :
  /// The unique identifier of the operation for which you want to retrieve
  /// events.
  ///
  /// Parameter [stackName] :
  /// The name or unique stack ID for which you want to retrieve events. If you
  /// specified the name of a change set, specify the stack name or ID (ARN) of
  /// the change set you want to describe.
  Future<DescribeEventsOutput> describeEvents({
    String? changeSetName,
    EventFilter? filters,
    String? nextToken,
    String? operationId,
    String? stackName,
  }) async {
    final $request = <String, String>{
      if (changeSetName != null) 'ChangeSetName': changeSetName,
      if (filters != null)
        for (var e1 in filters.toQueryMap().entries)
          'Filters.${e1.key}': e1.value,
      if (nextToken != null) 'NextToken': nextToken,
      if (operationId != null) 'OperationId': operationId,
      if (stackName != null) 'StackName': stackName,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeEvents',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeEventsResult',
    );
    return DescribeEventsOutput.fromXml($result);
  }

  /// Describes a generated template. The output includes details about the
  /// progress of the creation of a generated template started by a
  /// <code>CreateGeneratedTemplate</code> API action or the update of a
  /// generated template started with an <code>UpdateGeneratedTemplate</code>
  /// API action.
  ///
  /// May throw [GeneratedTemplateNotFoundException].
  ///
  /// Parameter [generatedTemplateName] :
  /// The name or Amazon Resource Name (ARN) of a generated template.
  Future<DescribeGeneratedTemplateOutput> describeGeneratedTemplate({
    required String generatedTemplateName,
  }) async {
    final $request = <String, String>{
      'GeneratedTemplateName': generatedTemplateName,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeGeneratedTemplate',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeGeneratedTemplateResult',
    );
    return DescribeGeneratedTemplateOutput.fromXml($result);
  }

  /// Retrieves information about the account's <code>OrganizationAccess</code>
  /// status. This API can be called either by the management account or the
  /// delegated administrator by using the <code>CallAs</code> parameter. This
  /// API can also be called without the <code>CallAs</code> parameter by the
  /// management account.
  ///
  /// May throw [InvalidOperationException].
  /// May throw [OperationNotFoundException].
  ///
  /// Parameter [callAs] :
  /// \[Service-managed permissions\] Specifies whether you are acting as an
  /// account administrator in the organization's management account or as a
  /// delegated administrator in a member account.
  ///
  /// By default, <code>SELF</code> is specified.
  ///
  /// <ul>
  /// <li>
  /// If you are signed in to the management account, specify <code>SELF</code>.
  /// </li>
  /// <li>
  /// If you are signed in to a delegated administrator account, specify
  /// <code>DELEGATED_ADMIN</code>.
  ///
  /// Your Amazon Web Services account must be registered as a delegated
  /// administrator in the management account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html">Register
  /// a delegated administrator</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// </ul>
  Future<DescribeOrganizationsAccessOutput> describeOrganizationsAccess({
    CallAs? callAs,
  }) async {
    final $request = <String, String>{
      if (callAs != null) 'CallAs': callAs.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeOrganizationsAccess',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeOrganizationsAccessResult',
    );
    return DescribeOrganizationsAccessOutput.fromXml($result);
  }

  /// Returns information about a CloudFormation extension publisher.
  ///
  /// If you don't supply a <code>PublisherId</code>, and you have registered as
  /// an extension publisher, <code>DescribePublisher</code> returns information
  /// about your own publisher account.
  ///
  /// For more information about registering as a publisher, see:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterPublisher.html">RegisterPublisher</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/publish-extension.html">Publishing
  /// extensions to make them available for public use</a> in the
  /// <i>CloudFormation Command Line Interface (CLI) User Guide</i>
  /// </li>
  /// </ul>
  ///
  /// May throw [CFNRegistryException].
  ///
  /// Parameter [publisherId] :
  /// The ID of the extension publisher.
  ///
  /// If you don't supply a <code>PublisherId</code>, and you have registered as
  /// an extension publisher, <code>DescribePublisher</code> returns information
  /// about your own publisher account.
  Future<DescribePublisherOutput> describePublisher({
    String? publisherId,
  }) async {
    final $request = <String, String>{
      if (publisherId != null) 'PublisherId': publisherId,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribePublisher',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribePublisherResult',
    );
    return DescribePublisherOutput.fromXml($result);
  }

  /// Describes details of a resource scan.
  ///
  /// May throw [ResourceScanNotFoundException].
  ///
  /// Parameter [resourceScanId] :
  /// The Amazon Resource Name (ARN) of the resource scan.
  Future<DescribeResourceScanOutput> describeResourceScan({
    required String resourceScanId,
  }) async {
    final $request = <String, String>{
      'ResourceScanId': resourceScanId,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeResourceScan',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeResourceScanResult',
    );
    return DescribeResourceScanOutput.fromXml($result);
  }

  /// Returns information about a stack drift detection operation. A stack drift
  /// detection operation detects whether a stack's actual configuration
  /// differs, or has <i>drifted</i>, from its expected configuration, as
  /// defined in the stack template and any values specified as template
  /// parameters. A stack is considered to have drifted if one or more of its
  /// resources have drifted. For more information about stack and resource
  /// drift, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-drift.html">Detect
  /// unmanaged configuration changes to stacks and resources with drift
  /// detection</a>.
  ///
  /// Use <a>DetectStackDrift</a> to initiate a stack drift detection operation.
  /// <code>DetectStackDrift</code> returns a <code>StackDriftDetectionId</code>
  /// you can use to monitor the progress of the operation using
  /// <code>DescribeStackDriftDetectionStatus</code>. Once the drift detection
  /// operation has completed, use <a>DescribeStackResourceDrifts</a> to return
  /// drift information about the stack and its resources.
  ///
  /// Parameter [stackDriftDetectionId] :
  /// The ID of the drift detection results of this operation.
  ///
  /// CloudFormation generates new results, with a new drift detection ID, each
  /// time this operation is run. However, the number of drift results
  /// CloudFormation retains for any given stack, and for how long, may vary.
  Future<DescribeStackDriftDetectionStatusOutput>
      describeStackDriftDetectionStatus({
    required String stackDriftDetectionId,
  }) async {
    final $request = <String, String>{
      'StackDriftDetectionId': stackDriftDetectionId,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeStackDriftDetectionStatus',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeStackDriftDetectionStatusResult',
    );
    return DescribeStackDriftDetectionStatusOutput.fromXml($result);
  }

  /// Returns all stack related events for a specified stack in reverse
  /// chronological order. For more information about a stack's event history,
  /// see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stack-resource-configuration-complete.html">Understand
  /// CloudFormation stack creation events</a> in the <i>CloudFormation User
  /// Guide</i>.
  /// <note>
  /// You can list events for stacks that have failed to create or have been
  /// deleted by specifying the unique stack identifier (stack ID).
  /// </note>
  ///
  /// Parameter [stackName] :
  /// The name or the unique stack ID that's associated with the stack, which
  /// aren't always interchangeable:
  ///
  /// <ul>
  /// <li>
  /// Running stacks: You can specify either the stack's name or its unique
  /// stack ID.
  /// </li>
  /// <li>
  /// Deleted stacks: You must specify the unique stack ID.
  /// </li>
  /// </ul>
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  Future<DescribeStackEventsOutput> describeStackEvents({
    required String stackName,
    String? nextToken,
  }) async {
    final $request = <String, String>{
      'StackName': stackName,
      if (nextToken != null) 'NextToken': nextToken,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeStackEvents',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeStackEventsResult',
    );
    return DescribeStackEventsOutput.fromXml($result);
  }

  /// Returns the stack instance that's associated with the specified StackSet,
  /// Amazon Web Services account, and Amazon Web Services Region.
  ///
  /// For a list of stack instances that are associated with a specific
  /// StackSet, use <a>ListStackInstances</a>.
  ///
  /// May throw [StackInstanceNotFoundException].
  /// May throw [StackSetNotFoundException].
  ///
  /// Parameter [stackInstanceAccount] :
  /// The ID of an Amazon Web Services account that's associated with this stack
  /// instance.
  ///
  /// Parameter [stackInstanceRegion] :
  /// The name of a Region that's associated with this stack instance.
  ///
  /// Parameter [stackSetName] :
  /// The name or the unique stack ID of the StackSet that you want to get stack
  /// instance information for.
  ///
  /// Parameter [callAs] :
  /// \[Service-managed permissions\] Specifies whether you are acting as an
  /// account administrator in the organization's management account or as a
  /// delegated administrator in a member account.
  ///
  /// By default, <code>SELF</code> is specified. Use <code>SELF</code> for
  /// StackSets with self-managed permissions.
  ///
  /// <ul>
  /// <li>
  /// If you are signed in to the management account, specify <code>SELF</code>.
  /// </li>
  /// <li>
  /// If you are signed in to a delegated administrator account, specify
  /// <code>DELEGATED_ADMIN</code>.
  ///
  /// Your Amazon Web Services account must be registered as a delegated
  /// administrator in the management account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html">Register
  /// a delegated administrator</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// </ul>
  Future<DescribeStackInstanceOutput> describeStackInstance({
    required String stackInstanceAccount,
    required String stackInstanceRegion,
    required String stackSetName,
    CallAs? callAs,
  }) async {
    final $request = <String, String>{
      'StackInstanceAccount': stackInstanceAccount,
      'StackInstanceRegion': stackInstanceRegion,
      'StackSetName': stackSetName,
      if (callAs != null) 'CallAs': callAs.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeStackInstance',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeStackInstanceResult',
    );
    return DescribeStackInstanceOutput.fromXml($result);
  }

  /// Describes the stack refactor status.
  ///
  /// May throw [StackRefactorNotFoundException].
  ///
  /// Parameter [stackRefactorId] :
  /// The ID associated with the stack refactor created from the
  /// <a>CreateStackRefactor</a> action.
  Future<DescribeStackRefactorOutput> describeStackRefactor({
    required String stackRefactorId,
  }) async {
    final $request = <String, String>{
      'StackRefactorId': stackRefactorId,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeStackRefactor',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeStackRefactorResult',
    );
    return DescribeStackRefactorOutput.fromXml($result);
  }

  /// Returns a description of the specified resource in the specified stack.
  ///
  /// For deleted stacks, DescribeStackResource returns resource information for
  /// up to 90 days after the stack has been deleted.
  ///
  /// Parameter [logicalResourceId] :
  /// The logical name of the resource as specified in the template.
  ///
  /// Parameter [stackName] :
  /// The name or the unique stack ID that's associated with the stack, which
  /// aren't always interchangeable:
  ///
  /// <ul>
  /// <li>
  /// Running stacks: You can specify either the stack's name or its unique
  /// stack ID.
  /// </li>
  /// <li>
  /// Deleted stacks: You must specify the unique stack ID.
  /// </li>
  /// </ul>
  Future<DescribeStackResourceOutput> describeStackResource({
    required String logicalResourceId,
    required String stackName,
  }) async {
    final $request = <String, String>{
      'LogicalResourceId': logicalResourceId,
      'StackName': stackName,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeStackResource',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeStackResourceResult',
    );
    return DescribeStackResourceOutput.fromXml($result);
  }

  /// Returns drift information for the resources that have been checked for
  /// drift in the specified stack. This includes actual and expected
  /// configuration values for resources where CloudFormation detects
  /// configuration drift.
  ///
  /// For a given stack, there will be one <code>StackResourceDrift</code> for
  /// each stack resource that has been checked for drift. Resources that
  /// haven't yet been checked for drift aren't included. Resources that don't
  /// currently support drift detection aren't checked, and so not included. For
  /// a list of resources that support drift detection, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html">Resource
  /// type support for imports and drift detection</a>.
  ///
  /// Use <a>DetectStackResourceDrift</a> to detect drift on individual
  /// resources, or <a>DetectStackDrift</a> to detect drift on all supported
  /// resources for a given stack.
  ///
  /// Parameter [stackName] :
  /// The name of the stack for which you want drift information.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to be returned with a single call. If the
  /// number of available results exceeds this maximum, the response includes a
  /// <code>NextToken</code> value that you can assign to the
  /// <code>NextToken</code> request parameter to get the next set of results.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  ///
  /// Parameter [stackResourceDriftStatusFilters] :
  /// The resource drift status values to use as filters for the resource drift
  /// results returned.
  ///
  /// <ul>
  /// <li>
  /// <code>DELETED</code>: The resource differs from its expected template
  /// configuration in that the resource has been deleted.
  /// </li>
  /// <li>
  /// <code>MODIFIED</code>: One or more resource properties differ from their
  /// expected template values.
  /// </li>
  /// <li>
  /// <code>IN_SYNC</code>: The resource's actual configuration matches its
  /// expected template configuration.
  /// </li>
  /// <li>
  /// <code>NOT_CHECKED</code>: CloudFormation doesn't currently return this
  /// value.
  /// </li>
  /// <li>
  /// <code>UNKNOWN</code>: CloudFormation could not run drift detection for the
  /// resource.
  /// </li>
  /// </ul>
  Future<DescribeStackResourceDriftsOutput> describeStackResourceDrifts({
    required String stackName,
    int? maxResults,
    String? nextToken,
    List<StackResourceDriftStatus>? stackResourceDriftStatusFilters,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $request = <String, String>{
      'StackName': stackName,
      if (maxResults != null) 'MaxResults': maxResults.toString(),
      if (nextToken != null) 'NextToken': nextToken,
      if (stackResourceDriftStatusFilters != null)
        if (stackResourceDriftStatusFilters.isEmpty)
          'StackResourceDriftStatusFilters': ''
        else
          for (var i1 = 0; i1 < stackResourceDriftStatusFilters.length; i1++)
            'StackResourceDriftStatusFilters.member.${i1 + 1}':
                stackResourceDriftStatusFilters[i1].value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeStackResourceDrifts',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeStackResourceDriftsResult',
    );
    return DescribeStackResourceDriftsOutput.fromXml($result);
  }

  /// Returns Amazon Web Services resource descriptions for running and deleted
  /// stacks. If <code>StackName</code> is specified, all the associated
  /// resources that are part of the stack are returned. If
  /// <code>PhysicalResourceId</code> is specified, the associated resources of
  /// the stack that the resource belongs to are returned.
  /// <note>
  /// Only the first 100 resources will be returned. If your stack has more
  /// resources than this, you should use <code>ListStackResources</code>
  /// instead.
  /// </note>
  /// For deleted stacks, <code>DescribeStackResources</code> returns resource
  /// information for up to 90 days after the stack has been deleted.
  ///
  /// You must specify either <code>StackName</code> or
  /// <code>PhysicalResourceId</code>, but not both. In addition, you can
  /// specify <code>LogicalResourceId</code> to filter the returned result. For
  /// more information about resources, the <code>LogicalResourceId</code> and
  /// <code>PhysicalResourceId</code>, see the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/">CloudFormation
  /// User Guide</a>.
  /// <note>
  /// A <code>ValidationError</code> is returned if you specify both
  /// <code>StackName</code> and <code>PhysicalResourceId</code> in the same
  /// request.
  /// </note>
  ///
  /// Parameter [logicalResourceId] :
  /// The logical name of the resource as specified in the template.
  ///
  /// Parameter [physicalResourceId] :
  /// The name or unique identifier that corresponds to a physical instance ID
  /// of a resource supported by CloudFormation.
  ///
  /// For example, for an Amazon Elastic Compute Cloud (EC2) instance,
  /// <code>PhysicalResourceId</code> corresponds to the
  /// <code>InstanceId</code>. You can pass the EC2 <code>InstanceId</code> to
  /// <code>DescribeStackResources</code> to find which stack the instance
  /// belongs to and what other resources are part of the stack.
  ///
  /// Required: Conditional. If you don't specify
  /// <code>PhysicalResourceId</code>, you must specify <code>StackName</code>.
  ///
  /// Parameter [stackName] :
  /// The name or the unique stack ID that is associated with the stack, which
  /// aren't always interchangeable:
  ///
  /// <ul>
  /// <li>
  /// Running stacks: You can specify either the stack's name or its unique
  /// stack ID.
  /// </li>
  /// <li>
  /// Deleted stacks: You must specify the unique stack ID.
  /// </li>
  /// </ul>
  /// Required: Conditional. If you don't specify <code>StackName</code>, you
  /// must specify <code>PhysicalResourceId</code>.
  Future<DescribeStackResourcesOutput> describeStackResources({
    String? logicalResourceId,
    String? physicalResourceId,
    String? stackName,
  }) async {
    final $request = <String, String>{
      if (logicalResourceId != null) 'LogicalResourceId': logicalResourceId,
      if (physicalResourceId != null) 'PhysicalResourceId': physicalResourceId,
      if (stackName != null) 'StackName': stackName,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeStackResources',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeStackResourcesResult',
    );
    return DescribeStackResourcesOutput.fromXml($result);
  }

  /// Returns the description for the specified stack; if no stack name was
  /// specified, then it returns the description for all the stacks created. For
  /// more information about a stack's event history, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stack-resource-configuration-complete.html">Understand
  /// CloudFormation stack creation events</a> in the <i>CloudFormation User
  /// Guide</i>.
  /// <note>
  /// If the stack doesn't exist, a <code>ValidationError</code> is returned.
  /// </note>
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  ///
  /// Parameter [stackName] :
  /// <note>
  /// If you don't pass a parameter to <code>StackName</code>, the API returns a
  /// response that describes all resources in the account, which can impact
  /// performance. This requires <code>ListStacks</code> and
  /// <code>DescribeStacks</code> permissions.
  ///
  /// Consider using the <a>ListStacks</a> API if you're not passing a parameter
  /// to <code>StackName</code>.
  ///
  /// The IAM policy below can be added to IAM policies when you want to limit
  /// resource-level permissions and avoid returning a response when no
  /// parameter is sent in the request:
  ///
  /// { "Version": "2012-10-17", "Statement": \[{ "Effect": "Deny", "Action":
  /// "cloudformation:DescribeStacks", "NotResource":
  /// "arn:aws:cloudformation:*:*:stack/*/*" }\] }
  /// </note>
  /// The name or the unique stack ID that's associated with the stack, which
  /// aren't always interchangeable:
  ///
  /// <ul>
  /// <li>
  /// Running stacks: You can specify either the stack's name or its unique
  /// stack ID.
  /// </li>
  /// <li>
  /// Deleted stacks: You must specify the unique stack ID.
  /// </li>
  /// </ul>
  Future<DescribeStacksOutput> describeStacks({
    String? nextToken,
    String? stackName,
  }) async {
    final $request = <String, String>{
      if (nextToken != null) 'NextToken': nextToken,
      if (stackName != null) 'StackName': stackName,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeStacks',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeStacksResult',
    );
    return DescribeStacksOutput.fromXml($result);
  }

  /// Returns the description of the specified StackSet.
  /// <note>
  /// This API provides <i>strongly consistent</i> reads meaning it will always
  /// return the most up-to-date data.
  /// </note>
  ///
  /// May throw [StackSetNotFoundException].
  ///
  /// Parameter [stackSetName] :
  /// The name or unique ID of the StackSet whose description you want.
  ///
  /// Parameter [callAs] :
  /// \[Service-managed permissions\] Specifies whether you are acting as an
  /// account administrator in the organization's management account or as a
  /// delegated administrator in a member account.
  ///
  /// By default, <code>SELF</code> is specified. Use <code>SELF</code> for
  /// StackSets with self-managed permissions.
  ///
  /// <ul>
  /// <li>
  /// If you are signed in to the management account, specify <code>SELF</code>.
  /// </li>
  /// <li>
  /// If you are signed in to a delegated administrator account, specify
  /// <code>DELEGATED_ADMIN</code>.
  ///
  /// Your Amazon Web Services account must be registered as a delegated
  /// administrator in the management account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html">Register
  /// a delegated administrator</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// </ul>
  Future<DescribeStackSetOutput> describeStackSet({
    required String stackSetName,
    CallAs? callAs,
  }) async {
    final $request = <String, String>{
      'StackSetName': stackSetName,
      if (callAs != null) 'CallAs': callAs.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeStackSet',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeStackSetResult',
    );
    return DescribeStackSetOutput.fromXml($result);
  }

  /// Returns the description of the specified StackSet operation.
  /// <note>
  /// This API provides <i>strongly consistent</i> reads meaning it will always
  /// return the most up-to-date data.
  /// </note>
  ///
  /// May throw [OperationNotFoundException].
  /// May throw [StackSetNotFoundException].
  ///
  /// Parameter [operationId] :
  /// The unique ID of the StackSet operation.
  ///
  /// Parameter [stackSetName] :
  /// The name or the unique stack ID of the StackSet for the stack operation.
  ///
  /// Parameter [callAs] :
  /// \[Service-managed permissions\] Specifies whether you are acting as an
  /// account administrator in the organization's management account or as a
  /// delegated administrator in a member account.
  ///
  /// By default, <code>SELF</code> is specified. Use <code>SELF</code> for
  /// StackSets with self-managed permissions.
  ///
  /// <ul>
  /// <li>
  /// If you are signed in to the management account, specify <code>SELF</code>.
  /// </li>
  /// <li>
  /// If you are signed in to a delegated administrator account, specify
  /// <code>DELEGATED_ADMIN</code>.
  ///
  /// Your Amazon Web Services account must be registered as a delegated
  /// administrator in the management account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html">Register
  /// a delegated administrator</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// </ul>
  Future<DescribeStackSetOperationOutput> describeStackSetOperation({
    required String operationId,
    required String stackSetName,
    CallAs? callAs,
  }) async {
    final $request = <String, String>{
      'OperationId': operationId,
      'StackSetName': stackSetName,
      if (callAs != null) 'CallAs': callAs.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeStackSetOperation',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeStackSetOperationResult',
    );
    return DescribeStackSetOperationOutput.fromXml($result);
  }

  /// Returns detailed information about an extension from the CloudFormation
  /// registry in your current account and Region.
  ///
  /// If you specify a <code>VersionId</code>, <code>DescribeType</code> returns
  /// information about that specific extension version. Otherwise, it returns
  /// information about the default extension version.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-set-configuration.html">Edit
  /// configuration data for extensions in your account</a> in the
  /// <i>CloudFormation User Guide</i>.
  ///
  /// May throw [CFNRegistryException].
  /// May throw [TypeNotFoundException].
  ///
  /// Parameter [arn] :
  /// The Amazon Resource Name (ARN) of the extension.
  ///
  /// Conditional: You must specify either <code>TypeName</code> and
  /// <code>Type</code>, or <code>Arn</code>.
  ///
  /// Parameter [publicVersionNumber] :
  /// The version number of a public third-party extension.
  ///
  /// Parameter [publisherId] :
  /// The publisher ID of the extension publisher.
  ///
  /// Extensions provided by Amazon Web Services are not assigned a publisher
  /// ID.
  ///
  /// Parameter [type] :
  /// The kind of extension.
  ///
  /// Conditional: You must specify either <code>TypeName</code> and
  /// <code>Type</code>, or <code>Arn</code>.
  ///
  /// Parameter [typeName] :
  /// The name of the extension.
  ///
  /// Conditional: You must specify either <code>TypeName</code> and
  /// <code>Type</code>, or <code>Arn</code>.
  ///
  /// Parameter [versionId] :
  /// The ID of a specific version of the extension. The version ID is the value
  /// at the end of the Amazon Resource Name (ARN) assigned to the extension
  /// version when it is registered.
  ///
  /// If you specify a <code>VersionId</code>, <code>DescribeType</code> returns
  /// information about that specific extension version. Otherwise, it returns
  /// information about the default extension version.
  Future<DescribeTypeOutput> describeType({
    String? arn,
    String? publicVersionNumber,
    String? publisherId,
    RegistryType? type,
    String? typeName,
    String? versionId,
  }) async {
    final $request = <String, String>{
      if (arn != null) 'Arn': arn,
      if (publicVersionNumber != null)
        'PublicVersionNumber': publicVersionNumber,
      if (publisherId != null) 'PublisherId': publisherId,
      if (type != null) 'Type': type.value,
      if (typeName != null) 'TypeName': typeName,
      if (versionId != null) 'VersionId': versionId,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeType',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeTypeResult',
    );
    return DescribeTypeOutput.fromXml($result);
  }

  /// Returns information about an extension's registration, including its
  /// current status and type and version identifiers.
  ///
  /// When you initiate a registration request using <a>RegisterType</a>, you
  /// can then use <a>DescribeTypeRegistration</a> to monitor the progress of
  /// that registration request.
  ///
  /// Once the registration request has completed, use <a>DescribeType</a> to
  /// return detailed information about an extension.
  ///
  /// May throw [CFNRegistryException].
  ///
  /// Parameter [registrationToken] :
  /// The identifier for this registration request.
  ///
  /// This registration token is generated by CloudFormation when you initiate a
  /// registration request using <a>RegisterType</a>.
  Future<DescribeTypeRegistrationOutput> describeTypeRegistration({
    required String registrationToken,
  }) async {
    final $request = <String, String>{
      'RegistrationToken': registrationToken,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeTypeRegistration',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeTypeRegistrationResult',
    );
    return DescribeTypeRegistrationOutput.fromXml($result);
  }

  /// Detects whether a stack's actual configuration differs, or has
  /// <i>drifted</i>, from its expected configuration, as defined in the stack
  /// template and any values specified as template parameters. For each
  /// resource in the stack that supports drift detection, CloudFormation
  /// compares the actual configuration of the resource with its expected
  /// template configuration. Only resource properties explicitly defined in the
  /// stack template are checked for drift. A stack is considered to have
  /// drifted if one or more of its resources differ from their expected
  /// template configurations. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-drift.html">Detect
  /// unmanaged configuration changes to stacks and resources with drift
  /// detection</a>.
  ///
  /// Use <code>DetectStackDrift</code> to detect drift on all supported
  /// resources for a given stack, or <a>DetectStackResourceDrift</a> to detect
  /// drift on individual resources.
  ///
  /// For a list of stack resources that currently support drift detection, see
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html">Resource
  /// type support for imports and drift detection</a>.
  ///
  /// <code>DetectStackDrift</code> can take up to several minutes, depending on
  /// the number of resources contained within the stack. Use
  /// <a>DescribeStackDriftDetectionStatus</a> to monitor the progress of a
  /// detect stack drift operation. Once the drift detection operation has
  /// completed, use <a>DescribeStackResourceDrifts</a> to return drift
  /// information about the stack and its resources.
  ///
  /// When detecting drift on a stack, CloudFormation doesn't detect drift on
  /// any nested stacks belonging to that stack. Perform
  /// <code>DetectStackDrift</code> directly on the nested stack itself.
  ///
  /// Parameter [stackName] :
  /// The name of the stack for which you want to detect drift.
  ///
  /// Parameter [logicalResourceIds] :
  /// The logical names of any resources you want to use as filters.
  Future<DetectStackDriftOutput> detectStackDrift({
    required String stackName,
    List<String>? logicalResourceIds,
  }) async {
    final $request = <String, String>{
      'StackName': stackName,
      if (logicalResourceIds != null)
        if (logicalResourceIds.isEmpty)
          'LogicalResourceIds': ''
        else
          for (var i1 = 0; i1 < logicalResourceIds.length; i1++)
            'LogicalResourceIds.member.${i1 + 1}': logicalResourceIds[i1],
    };
    final $result = await _protocol.send(
      $request,
      action: 'DetectStackDrift',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DetectStackDriftResult',
    );
    return DetectStackDriftOutput.fromXml($result);
  }

  /// Returns information about whether a resource's actual configuration
  /// differs, or has <i>drifted</i>, from its expected configuration, as
  /// defined in the stack template and any values specified as template
  /// parameters. This information includes actual and expected property values
  /// for resources in which CloudFormation detects drift. Only resource
  /// properties explicitly defined in the stack template are checked for drift.
  /// For more information about stack and resource drift, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-drift.html">Detect
  /// unmanaged configuration changes to stacks and resources with drift
  /// detection</a>.
  ///
  /// Use <code>DetectStackResourceDrift</code> to detect drift on individual
  /// resources, or <a>DetectStackDrift</a> to detect drift on all resources in
  /// a given stack that support drift detection.
  ///
  /// Resources that don't currently support drift detection can't be checked.
  /// For a list of resources that support drift detection, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html">Resource
  /// type support for imports and drift detection</a>.
  ///
  /// Parameter [logicalResourceId] :
  /// The logical name of the resource for which to return drift information.
  ///
  /// Parameter [stackName] :
  /// The name of the stack to which the resource belongs.
  Future<DetectStackResourceDriftOutput> detectStackResourceDrift({
    required String logicalResourceId,
    required String stackName,
  }) async {
    final $request = <String, String>{
      'LogicalResourceId': logicalResourceId,
      'StackName': stackName,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DetectStackResourceDrift',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DetectStackResourceDriftResult',
    );
    return DetectStackResourceDriftOutput.fromXml($result);
  }

  /// Detect drift on a StackSet. When CloudFormation performs drift detection
  /// on a StackSet, it performs drift detection on the stack associated with
  /// each stack instance in the StackSet. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-drift.html">Performing
  /// drift detection on CloudFormation StackSets</a>.
  ///
  /// <code>DetectStackSetDrift</code> returns the <code>OperationId</code> of
  /// the StackSet drift detection operation. Use this operation id with
  /// <a>DescribeStackSetOperation</a> to monitor the progress of the drift
  /// detection operation. The drift detection operation may take some time,
  /// depending on the number of stack instances included in the StackSet, in
  /// addition to the number of resources included in each stack.
  ///
  /// Once the operation has completed, use the following actions to return
  /// drift information:
  ///
  /// <ul>
  /// <li>
  /// Use <a>DescribeStackSet</a> to return detailed information about the stack
  /// set, including detailed information about the last <i>completed</i> drift
  /// operation performed on the StackSet. (Information about drift operations
  /// that are in progress isn't included.)
  /// </li>
  /// <li>
  /// Use <a>ListStackInstances</a> to return a list of stack instances
  /// belonging to the StackSet, including the drift status and last drift time
  /// checked of each instance.
  /// </li>
  /// <li>
  /// Use <a>DescribeStackInstance</a> to return detailed information about a
  /// specific stack instance, including its drift status and last drift time
  /// checked.
  /// </li>
  /// </ul>
  /// You can only run a single drift detection operation on a given StackSet at
  /// one time.
  ///
  /// To stop a drift detection StackSet operation, use
  /// <a>StopStackSetOperation</a>.
  ///
  /// May throw [InvalidOperationException].
  /// May throw [OperationInProgressException].
  /// May throw [StackSetNotFoundException].
  ///
  /// Parameter [stackSetName] :
  /// The name of the StackSet on which to perform the drift detection
  /// operation.
  ///
  /// Parameter [callAs] :
  /// \[Service-managed permissions\] Specifies whether you are acting as an
  /// account administrator in the organization's management account or as a
  /// delegated administrator in a member account.
  ///
  /// By default, <code>SELF</code> is specified. Use <code>SELF</code> for
  /// StackSets with self-managed permissions.
  ///
  /// <ul>
  /// <li>
  /// If you are signed in to the management account, specify <code>SELF</code>.
  /// </li>
  /// <li>
  /// If you are signed in to a delegated administrator account, specify
  /// <code>DELEGATED_ADMIN</code>.
  ///
  /// Your Amazon Web Services account must be registered as a delegated
  /// administrator in the management account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html">Register
  /// a delegated administrator</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [operationId] :
  /// <i>The ID of the StackSet operation.</i>
  ///
  /// Parameter [operationPreferences] :
  /// The user-specified preferences for how CloudFormation performs a StackSet
  /// operation.
  ///
  /// For more information about maximum concurrent accounts and failure
  /// tolerance, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-concepts.html#stackset-ops-options">StackSet
  /// operation options</a>.
  Future<DetectStackSetDriftOutput> detectStackSetDrift({
    required String stackSetName,
    CallAs? callAs,
    String? operationId,
    StackSetOperationPreferences? operationPreferences,
  }) async {
    final $request = <String, String>{
      'StackSetName': stackSetName,
      if (callAs != null) 'CallAs': callAs.value,
      'OperationId': operationId ?? _s.generateIdempotencyToken(),
      if (operationPreferences != null)
        for (var e1 in operationPreferences.toQueryMap().entries)
          'OperationPreferences.${e1.key}': e1.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DetectStackSetDrift',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DetectStackSetDriftResult',
    );
    return DetectStackSetDriftOutput.fromXml($result);
  }

  /// Returns the estimated monthly cost of a template. The return value is an
  /// Amazon Web Services Simple Monthly Calculator URL with a query string that
  /// describes the resources required to run the template.
  ///
  /// Parameter [parameters] :
  /// A list of <code>Parameter</code> structures that specify input parameters.
  ///
  /// Parameter [templateBody] :
  /// Structure that contains the template body with a minimum length of 1 byte
  /// and a maximum length of 51,200 bytes.
  ///
  /// Conditional: You must pass <code>TemplateBody</code> or
  /// <code>TemplateURL</code>. If both are passed, only
  /// <code>TemplateBody</code> is used.
  ///
  /// Parameter [templateURL] :
  /// The URL of a file that contains the template body. The URL must point to a
  /// template that's located in an Amazon S3 bucket or a Systems Manager
  /// document. The location for an Amazon S3 bucket must start with
  /// <code>https://</code>. URLs from S3 static websites are not supported.
  ///
  /// Conditional: You must pass <code>TemplateURL</code> or
  /// <code>TemplateBody</code>. If both are passed, only
  /// <code>TemplateBody</code> is used.
  Future<EstimateTemplateCostOutput> estimateTemplateCost({
    List<Parameter>? parameters,
    String? templateBody,
    String? templateURL,
  }) async {
    final $request = <String, String>{
      if (parameters != null)
        if (parameters.isEmpty)
          'Parameters': ''
        else
          for (var i1 = 0; i1 < parameters.length; i1++)
            for (var e3 in parameters[i1].toQueryMap().entries)
              'Parameters.member.${i1 + 1}.${e3.key}': e3.value,
      if (templateBody != null) 'TemplateBody': templateBody,
      if (templateURL != null) 'TemplateURL': templateURL,
    };
    final $result = await _protocol.send(
      $request,
      action: 'EstimateTemplateCost',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'EstimateTemplateCostResult',
    );
    return EstimateTemplateCostOutput.fromXml($result);
  }

  /// Updates a stack using the input information that was provided when the
  /// specified change set was created. After the call successfully completes,
  /// CloudFormation starts updating the stack. Use the <a>DescribeStacks</a>
  /// action to view the status of the update.
  ///
  /// When you execute a change set, CloudFormation deletes all other change
  /// sets associated with the stack because they aren't valid for the updated
  /// stack.
  ///
  /// If a stack policy is associated with the stack, CloudFormation enforces
  /// the policy during the update. You can't specify a temporary stack policy
  /// that overrides the current policy.
  ///
  /// To create a change set for the entire stack hierarchy,
  /// <code>IncludeNestedStacks</code> must have been set to <code>True</code>.
  ///
  /// May throw [ChangeSetNotFoundException].
  /// May throw [InsufficientCapabilitiesException].
  /// May throw [InvalidChangeSetStatusException].
  /// May throw [TokenAlreadyExistsException].
  ///
  /// Parameter [changeSetName] :
  /// The name or Amazon Resource Name (ARN) of the change set that you want use
  /// to update the specified stack.
  ///
  /// Parameter [clientRequestToken] :
  /// A unique identifier for this <code>ExecuteChangeSet</code> request.
  /// Specify this token if you plan to retry requests so that CloudFormation
  /// knows that you're not attempting to execute a change set to update a stack
  /// with the same name. You might retry <code>ExecuteChangeSet</code> requests
  /// to ensure that CloudFormation successfully received them.
  ///
  /// Parameter [disableRollback] :
  /// Preserves the state of previously provisioned resources when an operation
  /// fails. This parameter can't be specified when the
  /// <code>OnStackFailure</code> parameter to the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_CreateChangeSet.html">CreateChangeSet</a>
  /// API operation was specified.
  ///
  /// <ul>
  /// <li>
  /// <code>True</code> - if the stack creation fails, do nothing. This is
  /// equivalent to specifying <code>DO_NOTHING</code> for the
  /// <code>OnStackFailure</code> parameter to the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_CreateChangeSet.html">CreateChangeSet</a>
  /// API operation.
  /// </li>
  /// <li>
  /// <code>False</code> - if the stack creation fails, roll back the stack.
  /// This is equivalent to specifying <code>ROLLBACK</code> for the
  /// <code>OnStackFailure</code> parameter to the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_CreateChangeSet.html">CreateChangeSet</a>
  /// API operation.
  /// </li>
  /// </ul>
  /// Default: <code>True</code>
  ///
  /// Parameter [retainExceptOnCreate] :
  /// When set to <code>true</code>, newly created resources are deleted when
  /// the operation rolls back. This includes newly created resources marked
  /// with a deletion policy of <code>Retain</code>.
  ///
  /// Default: <code>false</code>
  ///
  /// Parameter [stackName] :
  /// If you specified the name of a change set, specify the stack name or
  /// Amazon Resource Name (ARN) that's associated with the change set you want
  /// to execute.
  Future<void> executeChangeSet({
    required String changeSetName,
    String? clientRequestToken,
    bool? disableRollback,
    bool? retainExceptOnCreate,
    String? stackName,
  }) async {
    final $request = <String, String>{
      'ChangeSetName': changeSetName,
      if (clientRequestToken != null) 'ClientRequestToken': clientRequestToken,
      if (disableRollback != null)
        'DisableRollback': disableRollback.toString(),
      if (retainExceptOnCreate != null)
        'RetainExceptOnCreate': retainExceptOnCreate.toString(),
      if (stackName != null) 'StackName': stackName,
    };
    await _protocol.send(
      $request,
      action: 'ExecuteChangeSet',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ExecuteChangeSetResult',
    );
  }

  /// Executes the stack refactor operation.
  ///
  /// Parameter [stackRefactorId] :
  /// The ID associated with the stack refactor created from the
  /// <a>CreateStackRefactor</a> action.
  Future<void> executeStackRefactor({
    required String stackRefactorId,
  }) async {
    final $request = <String, String>{
      'StackRefactorId': stackRefactorId,
    };
    await _protocol.send(
      $request,
      action: 'ExecuteStackRefactor',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Retrieves a generated template. If the template is in an
  /// <code>InProgress</code> or <code>Pending</code> status then the template
  /// returned will be the template when the template was last in a
  /// <code>Complete</code> status. If the template has not yet been in a
  /// <code>Complete</code> status then an empty template will be returned.
  ///
  /// May throw [GeneratedTemplateNotFoundException].
  ///
  /// Parameter [generatedTemplateName] :
  /// The name or Amazon Resource Name (ARN) of the generated template. The
  /// format is
  /// <code>arn:${Partition}:cloudformation:${Region}:${Account}:generatedtemplate/${Id}</code>.
  /// For example,
  /// <code>arn:aws:cloudformation:<i>us-east-1</i>:<i>123456789012</i>:generatedtemplate/<i>2e8465c1-9a80-43ea-a3a3-4f2d692fe6dc</i>
  /// </code>.
  ///
  /// Parameter [format] :
  /// The language to use to retrieve for the generated template. Supported
  /// values are:
  ///
  /// <ul>
  /// <li>
  /// <code>JSON</code>
  /// </li>
  /// <li>
  /// <code>YAML</code>
  /// </li>
  /// </ul>
  Future<GetGeneratedTemplateOutput> getGeneratedTemplate({
    required String generatedTemplateName,
    TemplateFormat? format,
  }) async {
    final $request = <String, String>{
      'GeneratedTemplateName': generatedTemplateName,
      if (format != null) 'Format': format.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'GetGeneratedTemplate',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'GetGeneratedTemplateResult',
    );
    return GetGeneratedTemplateOutput.fromXml($result);
  }

  /// Retrieves detailed information and remediation guidance for a Hook
  /// invocation result.
  ///
  /// If the Hook uses a KMS key to encrypt annotations, callers of the
  /// <code>GetHookResult</code> operation must have <code>kms:Decrypt</code>
  /// permissions. For more information, see <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/hooks-userguide/hooks-kms-key-policy.html">KMS
  /// key policy and permissions for encrypting CloudFormation Hooks results at
  /// rest</a> in the <i>CloudFormation Hooks User Guide</i>.
  ///
  /// May throw [HookResultNotFoundException].
  ///
  /// Parameter [hookResultId] :
  /// The unique identifier (ID) of the Hook invocation result that you want
  /// details about. You can get the ID from the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ListHookResults.html">ListHookResults</a>
  /// operation.
  Future<GetHookResultOutput> getHookResult({
    String? hookResultId,
  }) async {
    final $request = <String, String>{
      if (hookResultId != null) 'HookResultId': hookResultId,
    };
    final $result = await _protocol.send(
      $request,
      action: 'GetHookResult',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'GetHookResultResult',
    );
    return GetHookResultOutput.fromXml($result);
  }

  /// Returns the stack policy for a specified stack. If a stack doesn't have a
  /// policy, a null value is returned.
  ///
  /// Parameter [stackName] :
  /// The name or unique stack ID that's associated with the stack whose policy
  /// you want to get.
  Future<GetStackPolicyOutput> getStackPolicy({
    required String stackName,
  }) async {
    final $request = <String, String>{
      'StackName': stackName,
    };
    final $result = await _protocol.send(
      $request,
      action: 'GetStackPolicy',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'GetStackPolicyResult',
    );
    return GetStackPolicyOutput.fromXml($result);
  }

  /// Returns the template body for a specified stack. You can get the template
  /// for running or deleted stacks.
  ///
  /// For deleted stacks, <code>GetTemplate</code> returns the template for up
  /// to 90 days after the stack has been deleted.
  /// <note>
  /// If the template doesn't exist, a <code>ValidationError</code> is returned.
  /// </note>
  ///
  /// May throw [ChangeSetNotFoundException].
  ///
  /// Parameter [changeSetName] :
  /// The name or Amazon Resource Name (ARN) of a change set for which
  /// CloudFormation returns the associated template. If you specify a name, you
  /// must also specify the <code>StackName</code>.
  ///
  /// Parameter [stackName] :
  /// The name or the unique stack ID that's associated with the stack, which
  /// aren't always interchangeable:
  ///
  /// <ul>
  /// <li>
  /// Running stacks: You can specify either the stack's name or its unique
  /// stack ID.
  /// </li>
  /// <li>
  /// Deleted stacks: You must specify the unique stack ID.
  /// </li>
  /// </ul>
  ///
  /// Parameter [templateStage] :
  /// For templates that include transforms, the stage of the template that
  /// CloudFormation returns. To get the user-submitted template, specify
  /// <code>Original</code>. To get the template after CloudFormation has
  /// processed all transforms, specify <code>Processed</code>.
  ///
  /// If the template doesn't include transforms, <code>Original</code> and
  /// <code>Processed</code> return the same template. By default,
  /// CloudFormation specifies <code>Processed</code>.
  Future<GetTemplateOutput> getTemplate({
    String? changeSetName,
    String? stackName,
    TemplateStage? templateStage,
  }) async {
    final $request = <String, String>{
      if (changeSetName != null) 'ChangeSetName': changeSetName,
      if (stackName != null) 'StackName': stackName,
      if (templateStage != null) 'TemplateStage': templateStage.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'GetTemplate',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'GetTemplateResult',
    );
    return GetTemplateOutput.fromXml($result);
  }

  /// Returns information about a new or existing template. The
  /// <code>GetTemplateSummary</code> action is useful for viewing parameter
  /// information, such as default parameter values and parameter types, before
  /// you create or update a stack or StackSet.
  ///
  /// You can use the <code>GetTemplateSummary</code> action when you submit a
  /// template, or you can get template information for a StackSet, or a running
  /// or deleted stack.
  ///
  /// For deleted stacks, <code>GetTemplateSummary</code> returns the template
  /// information for up to 90 days after the stack has been deleted. If the
  /// template doesn't exist, a <code>ValidationError</code> is returned.
  ///
  /// May throw [StackSetNotFoundException].
  ///
  /// Parameter [callAs] :
  /// \[Service-managed permissions\] Specifies whether you are acting as an
  /// account administrator in the organization's management account or as a
  /// delegated administrator in a member account.
  ///
  /// By default, <code>SELF</code> is specified. Use <code>SELF</code> for
  /// StackSets with self-managed permissions.
  ///
  /// <ul>
  /// <li>
  /// If you are signed in to the management account, specify <code>SELF</code>.
  /// </li>
  /// <li>
  /// If you are signed in to a delegated administrator account, specify
  /// <code>DELEGATED_ADMIN</code>.
  ///
  /// Your Amazon Web Services account must be registered as a delegated
  /// administrator in the management account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html">Register
  /// a delegated administrator</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [stackName] :
  /// The name or the stack ID that's associated with the stack, which aren't
  /// always interchangeable. For running stacks, you can specify either the
  /// stack's name or its unique stack ID. For deleted stack, you must specify
  /// the unique stack ID.
  ///
  /// Conditional: You must specify only one of the following parameters:
  /// <code>StackName</code>, <code>StackSetName</code>,
  /// <code>TemplateBody</code>, or <code>TemplateURL</code>.
  ///
  /// Parameter [stackSetName] :
  /// The name or unique ID of the StackSet from which the stack was created.
  ///
  /// Conditional: You must specify only one of the following parameters:
  /// <code>StackName</code>, <code>StackSetName</code>,
  /// <code>TemplateBody</code>, or <code>TemplateURL</code>.
  ///
  /// Parameter [templateBody] :
  /// Structure that contains the template body with a minimum length of 1 byte
  /// and a maximum length of 51,200 bytes.
  ///
  /// Conditional: You must specify only one of the following parameters:
  /// <code>StackName</code>, <code>StackSetName</code>,
  /// <code>TemplateBody</code>, or <code>TemplateURL</code>.
  ///
  /// Parameter [templateSummaryConfig] :
  /// Specifies options for the <code>GetTemplateSummary</code> API action.
  ///
  /// Parameter [templateURL] :
  /// The URL of a file that contains the template body. The URL must point to a
  /// template (max size: 1 MB) that's located in an Amazon S3 bucket or a
  /// Systems Manager document. The location for an Amazon S3 bucket must start
  /// with <code>https://</code>.
  ///
  /// Conditional: You must specify only one of the following parameters:
  /// <code>StackName</code>, <code>StackSetName</code>,
  /// <code>TemplateBody</code>, or <code>TemplateURL</code>.
  Future<GetTemplateSummaryOutput> getTemplateSummary({
    CallAs? callAs,
    String? stackName,
    String? stackSetName,
    String? templateBody,
    TemplateSummaryConfig? templateSummaryConfig,
    String? templateURL,
  }) async {
    final $request = <String, String>{
      if (callAs != null) 'CallAs': callAs.value,
      if (stackName != null) 'StackName': stackName,
      if (stackSetName != null) 'StackSetName': stackSetName,
      if (templateBody != null) 'TemplateBody': templateBody,
      if (templateSummaryConfig != null)
        for (var e1 in templateSummaryConfig.toQueryMap().entries)
          'TemplateSummaryConfig.${e1.key}': e1.value,
      if (templateURL != null) 'TemplateURL': templateURL,
    };
    final $result = await _protocol.send(
      $request,
      action: 'GetTemplateSummary',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'GetTemplateSummaryResult',
    );
    return GetTemplateSummaryOutput.fromXml($result);
  }

  /// Import existing stacks into a new StackSets. Use the stack import
  /// operation to import up to 10 stacks into a new StackSet in the same
  /// account as the source stack or in a different administrator account and
  /// Region, by specifying the stack ID of the stack you intend to import.
  ///
  /// May throw [InvalidOperationException].
  /// May throw [LimitExceededException].
  /// May throw [OperationIdAlreadyExistsException].
  /// May throw [OperationInProgressException].
  /// May throw [StackNotFoundException].
  /// May throw [StackSetNotFoundException].
  /// May throw [StaleRequestException].
  ///
  /// Parameter [stackSetName] :
  /// The name of the StackSet. The name must be unique in the Region where you
  /// create your StackSet.
  ///
  /// Parameter [callAs] :
  /// By default, <code>SELF</code> is specified. Use <code>SELF</code> for
  /// StackSets with self-managed permissions.
  ///
  /// <ul>
  /// <li>
  /// If you are signed in to the management account, specify <code>SELF</code>.
  /// </li>
  /// <li>
  /// For service managed StackSets, specify <code>DELEGATED_ADMIN</code>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [operationId] :
  /// A unique, user defined, identifier for the StackSet operation.
  ///
  /// Parameter [operationPreferences] :
  /// The user-specified preferences for how CloudFormation performs a StackSet
  /// operation.
  ///
  /// For more information about maximum concurrent accounts and failure
  /// tolerance, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-concepts.html#stackset-ops-options">StackSet
  /// operation options</a>.
  ///
  /// Parameter [organizationalUnitIds] :
  /// The list of OU ID's to which the imported stacks must be mapped as
  /// deployment targets.
  ///
  /// Parameter [stackIds] :
  /// The IDs of the stacks you are importing into a StackSet. You import up to
  /// 10 stacks per StackSet at a time.
  ///
  /// Specify either <code>StackIds</code> or <code>StackIdsUrl</code>.
  ///
  /// Parameter [stackIdsUrl] :
  /// The Amazon S3 URL which contains list of stack ids to be inputted.
  ///
  /// Specify either <code>StackIds</code> or <code>StackIdsUrl</code>.
  Future<ImportStacksToStackSetOutput> importStacksToStackSet({
    required String stackSetName,
    CallAs? callAs,
    String? operationId,
    StackSetOperationPreferences? operationPreferences,
    List<String>? organizationalUnitIds,
    List<String>? stackIds,
    String? stackIdsUrl,
  }) async {
    final $request = <String, String>{
      'StackSetName': stackSetName,
      if (callAs != null) 'CallAs': callAs.value,
      'OperationId': operationId ?? _s.generateIdempotencyToken(),
      if (operationPreferences != null)
        for (var e1 in operationPreferences.toQueryMap().entries)
          'OperationPreferences.${e1.key}': e1.value,
      if (organizationalUnitIds != null)
        if (organizationalUnitIds.isEmpty)
          'OrganizationalUnitIds': ''
        else
          for (var i1 = 0; i1 < organizationalUnitIds.length; i1++)
            'OrganizationalUnitIds.member.${i1 + 1}': organizationalUnitIds[i1],
      if (stackIds != null)
        if (stackIds.isEmpty)
          'StackIds': ''
        else
          for (var i1 = 0; i1 < stackIds.length; i1++)
            'StackIds.member.${i1 + 1}': stackIds[i1],
      if (stackIdsUrl != null) 'StackIdsUrl': stackIdsUrl,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ImportStacksToStackSet',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ImportStacksToStackSetResult',
    );
    return ImportStacksToStackSetOutput.fromXml($result);
  }

  /// Returns the ID and status of each active change set for a stack. For
  /// example, CloudFormation lists change sets that are in the
  /// <code>CREATE_IN_PROGRESS</code> or <code>CREATE_PENDING</code> state.
  ///
  /// Parameter [stackName] :
  /// The name or the Amazon Resource Name (ARN) of the stack for which you want
  /// to list change sets.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  Future<ListChangeSetsOutput> listChangeSets({
    required String stackName,
    String? nextToken,
  }) async {
    final $request = <String, String>{
      'StackName': stackName,
      if (nextToken != null) 'NextToken': nextToken,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListChangeSets',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListChangeSetsResult',
    );
    return ListChangeSetsOutput.fromXml($result);
  }

  /// Lists all exported output values in the account and Region in which you
  /// call this action. Use this action to see the exported output values that
  /// you can import into other stacks. To import values, use the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/intrinsic-function-reference-importvalue.html">
  /// Fn::ImportValue</a> function.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-exports.html">Get
  /// exported outputs from a deployed CloudFormation stack</a>.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  Future<ListExportsOutput> listExports({
    String? nextToken,
  }) async {
    final $request = <String, String>{
      if (nextToken != null) 'NextToken': nextToken,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListExports',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListExportsResult',
    );
    return ListExportsOutput.fromXml($result);
  }

  /// Lists your generated templates in this Region.
  ///
  /// Parameter [maxResults] :
  /// If the number of available results exceeds this maximum, the response
  /// includes a <code>NextToken</code> value that you can use for the
  /// <code>NextToken</code> parameter to get the next set of results. By
  /// default the <code>ListGeneratedTemplates</code> API action will return at
  /// most 50 results in each response. The maximum value is 100.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  Future<ListGeneratedTemplatesOutput> listGeneratedTemplates({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $request = <String, String>{
      if (maxResults != null) 'MaxResults': maxResults.toString(),
      if (nextToken != null) 'NextToken': nextToken,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListGeneratedTemplates',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListGeneratedTemplatesResult',
    );
    return ListGeneratedTemplatesOutput.fromXml($result);
  }

  /// Returns summaries of invoked Hooks. For more information, see <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/hooks-userguide/hooks-view-invocations.html">View
  /// invocation summaries for CloudFormation Hooks</a> in the <i>CloudFormation
  /// Hooks User Guide</i>.
  ///
  /// This operation supports the following parameter combinations:
  ///
  /// <ul>
  /// <li>
  /// No parameters: Returns all Hook invocation summaries.
  /// </li>
  /// <li>
  /// <code>TypeArn</code> only: Returns summaries for a specific Hook.
  /// </li>
  /// <li>
  /// <code>TypeArn</code> and <code>Status</code>: Returns summaries for a
  /// specific Hook filtered by status.
  /// </li>
  /// <li>
  /// <code>TargetId</code> and <code>TargetType</code>: Returns summaries for a
  /// specific Hook invocation target.
  /// </li>
  /// </ul>
  ///
  /// May throw [HookResultNotFoundException].
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  ///
  /// Parameter [status] :
  /// Filters results by the status of Hook invocations. Can only be used in
  /// combination with <code>TypeArn</code>. Valid values are:
  ///
  /// <ul>
  /// <li>
  /// <code>HOOK_IN_PROGRESS</code>: The Hook is currently running.
  /// </li>
  /// <li>
  /// <code>HOOK_COMPLETE_SUCCEEDED</code>: The Hook completed successfully.
  /// </li>
  /// <li>
  /// <code>HOOK_COMPLETE_FAILED</code>: The Hook completed but failed
  /// validation.
  /// </li>
  /// <li>
  /// <code>HOOK_FAILED</code>: The Hook encountered an error during execution.
  /// </li>
  /// </ul>
  ///
  /// Parameter [targetId] :
  /// Filters results by the unique identifier of the target the Hook was
  /// invoked against.
  ///
  /// For change sets, this is the change set ARN. When the target is a Cloud
  /// Control API operation, this value must be the
  /// <code>HookRequestToken</code> returned by the Cloud Control API request.
  /// For more information on the <code>HookRequestToken</code>, see <a
  /// href="https://docs.aws.amazon.com/cloudcontrolapi/latest/APIReference/API_ProgressEvent.html">ProgressEvent</a>.
  ///
  /// Required when <code>TargetType</code> is specified and cannot be used
  /// otherwise.
  ///
  /// Parameter [targetType] :
  /// Filters results by target type. Currently, only <code>CHANGE_SET</code>
  /// and <code>CLOUD_CONTROL</code> are supported filter options.
  ///
  /// Required when <code>TargetId</code> is specified and cannot be used
  /// otherwise.
  ///
  /// Parameter [typeArn] :
  /// Filters results by the ARN of the Hook. Can be used alone or in
  /// combination with <code>Status</code>.
  Future<ListHookResultsOutput> listHookResults({
    String? nextToken,
    HookStatus? status,
    String? targetId,
    ListHookResultsTargetType? targetType,
    String? typeArn,
  }) async {
    final $request = <String, String>{
      if (nextToken != null) 'NextToken': nextToken,
      if (status != null) 'Status': status.value,
      if (targetId != null) 'TargetId': targetId,
      if (targetType != null) 'TargetType': targetType.value,
      if (typeArn != null) 'TypeArn': typeArn,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListHookResults',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListHookResultsResult',
    );
    return ListHookResultsOutput.fromXml($result);
  }

  /// Lists all stacks that are importing an exported output value. To modify or
  /// remove an exported output value, first use this action to see which stacks
  /// are using it. To see the exported output values in your account, see
  /// <a>ListExports</a>.
  ///
  /// For more information about importing an exported output value, see the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/intrinsic-function-reference-importvalue.html">Fn::ImportValue</a>
  /// function.
  ///
  /// Parameter [exportName] :
  /// The name of the exported output value. CloudFormation returns the stack
  /// names that are importing this value.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  Future<ListImportsOutput> listImports({
    required String exportName,
    String? nextToken,
  }) async {
    final $request = <String, String>{
      'ExportName': exportName,
      if (nextToken != null) 'NextToken': nextToken,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListImports',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListImportsResult',
    );
    return ListImportsOutput.fromXml($result);
  }

  /// Lists the related resources for a list of resources from a resource scan.
  /// The response indicates whether each returned resource is already managed
  /// by CloudFormation.
  ///
  /// May throw [ResourceScanInProgressException].
  /// May throw [ResourceScanNotFoundException].
  ///
  /// Parameter [resourceScanId] :
  /// The Amazon Resource Name (ARN) of the resource scan.
  ///
  /// Parameter [resources] :
  /// The list of resources for which you want to get the related resources. Up
  /// to 100 resources can be provided.
  ///
  /// Parameter [maxResults] :
  /// If the number of available results exceeds this maximum, the response
  /// includes a <code>NextToken</code> value that you can use for the
  /// <code>NextToken</code> parameter to get the next set of results. By
  /// default the <code>ListResourceScanRelatedResources</code> API action will
  /// return up to 100 results in each response. The maximum value is 100.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  Future<ListResourceScanRelatedResourcesOutput>
      listResourceScanRelatedResources({
    required String resourceScanId,
    required List<ScannedResourceIdentifier> resources,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $request = <String, String>{
      'ResourceScanId': resourceScanId,
      if (resources.isEmpty)
        'Resources': ''
      else
        for (var i1 = 0; i1 < resources.length; i1++)
          for (var e3 in resources[i1].toQueryMap().entries)
            'Resources.member.${i1 + 1}.${e3.key}': e3.value,
      if (maxResults != null) 'MaxResults': maxResults.toString(),
      if (nextToken != null) 'NextToken': nextToken,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListResourceScanRelatedResources',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListResourceScanRelatedResourcesResult',
    );
    return ListResourceScanRelatedResourcesOutput.fromXml($result);
  }

  /// Lists the resources from a resource scan. The results can be filtered by
  /// resource identifier, resource type prefix, tag key, and tag value. Only
  /// resources that match all specified filters are returned. The response
  /// indicates whether each returned resource is already managed by
  /// CloudFormation.
  ///
  /// May throw [ResourceScanInProgressException].
  /// May throw [ResourceScanNotFoundException].
  ///
  /// Parameter [resourceScanId] :
  /// The Amazon Resource Name (ARN) of the resource scan.
  ///
  /// Parameter [maxResults] :
  /// If the number of available results exceeds this maximum, the response
  /// includes a <code>NextToken</code> value that you can use for the
  /// <code>NextToken</code> parameter to get the next set of results. By
  /// default the <code>ListResourceScanResources</code> API action will return
  /// at most 100 results in each response. The maximum value is 100.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  ///
  /// Parameter [resourceIdentifier] :
  /// If specified, the returned resources will have the specified resource
  /// identifier (or one of them in the case where the resource has multiple
  /// identifiers).
  ///
  /// Parameter [resourceTypePrefix] :
  /// If specified, the returned resources will be of any of the resource types
  /// with the specified prefix.
  ///
  /// Parameter [tagKey] :
  /// If specified, the returned resources will have a matching tag key.
  ///
  /// Parameter [tagValue] :
  /// If specified, the returned resources will have a matching tag value.
  Future<ListResourceScanResourcesOutput> listResourceScanResources({
    required String resourceScanId,
    int? maxResults,
    String? nextToken,
    String? resourceIdentifier,
    String? resourceTypePrefix,
    String? tagKey,
    String? tagValue,
  }) async {
    final $request = <String, String>{
      'ResourceScanId': resourceScanId,
      if (maxResults != null) 'MaxResults': maxResults.toString(),
      if (nextToken != null) 'NextToken': nextToken,
      if (resourceIdentifier != null) 'ResourceIdentifier': resourceIdentifier,
      if (resourceTypePrefix != null) 'ResourceTypePrefix': resourceTypePrefix,
      if (tagKey != null) 'TagKey': tagKey,
      if (tagValue != null) 'TagValue': tagValue,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListResourceScanResources',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListResourceScanResourcesResult',
    );
    return ListResourceScanResourcesOutput.fromXml($result);
  }

  /// List the resource scans from newest to oldest. By default it will return
  /// up to 10 resource scans.
  ///
  /// Parameter [maxResults] :
  /// If the number of available results exceeds this maximum, the response
  /// includes a <code>NextToken</code> value that you can use for the
  /// <code>NextToken</code> parameter to get the next set of results. The
  /// default value is 10. The maximum value is 100.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  ///
  /// Parameter [scanTypeFilter] :
  /// The scan type that you want to get summary information about. The default
  /// is <code>FULL</code>.
  Future<ListResourceScansOutput> listResourceScans({
    int? maxResults,
    String? nextToken,
    ScanType? scanTypeFilter,
  }) async {
    final $request = <String, String>{
      if (maxResults != null) 'MaxResults': maxResults.toString(),
      if (nextToken != null) 'NextToken': nextToken,
      if (scanTypeFilter != null) 'ScanTypeFilter': scanTypeFilter.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListResourceScans',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListResourceScansResult',
    );
    return ListResourceScansOutput.fromXml($result);
  }

  /// Returns drift information for resources in a stack instance.
  /// <note>
  /// <code>ListStackInstanceResourceDrifts</code> returns drift information for
  /// the most recent drift detection operation. If an operation is in progress,
  /// it may only return partial results.
  /// </note>
  ///
  /// May throw [OperationNotFoundException].
  /// May throw [StackInstanceNotFoundException].
  /// May throw [StackSetNotFoundException].
  ///
  /// Parameter [operationId] :
  /// The unique ID of the drift operation.
  ///
  /// Parameter [stackInstanceAccount] :
  /// The name of the Amazon Web Services account that you want to list resource
  /// drifts for.
  ///
  /// Parameter [stackInstanceRegion] :
  /// The name of the Region where you want to list resource drifts.
  ///
  /// Parameter [stackSetName] :
  /// The name or unique ID of the StackSet that you want to list drifted
  /// resources for.
  ///
  /// Parameter [callAs] :
  /// \[Service-managed permissions\] Specifies whether you are acting as an
  /// account administrator in the organization's management account or as a
  /// delegated administrator in a member account.
  ///
  /// By default, <code>SELF</code> is specified. Use <code>SELF</code> for
  /// StackSets with self-managed permissions.
  ///
  /// <ul>
  /// <li>
  /// If you are signed in to the management account, specify <code>SELF</code>.
  /// </li>
  /// <li>
  /// If you are signed in to a delegated administrator account, specify
  /// <code>DELEGATED_ADMIN</code>.
  ///
  /// Your Amazon Web Services account must be registered as a delegated
  /// administrator in the management account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html">Register
  /// a delegated administrator</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to be returned with a single call. If the
  /// number of available results exceeds this maximum, the response includes a
  /// <code>NextToken</code> value that you can assign to the
  /// <code>NextToken</code> request parameter to get the next set of results.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  ///
  /// Parameter [stackInstanceResourceDriftStatuses] :
  /// The resource drift status of the stack instance.
  ///
  /// <ul>
  /// <li>
  /// <code>DELETED</code>: The resource differs from its expected template
  /// configuration in that the resource has been deleted.
  /// </li>
  /// <li>
  /// <code>MODIFIED</code>: One or more resource properties differ from their
  /// expected template values.
  /// </li>
  /// <li>
  /// <code>IN_SYNC</code>: The resource's actual configuration matches its
  /// expected template configuration.
  /// </li>
  /// <li>
  /// <code>NOT_CHECKED</code>: CloudFormation doesn't currently return this
  /// value.
  /// </li>
  /// </ul>
  Future<ListStackInstanceResourceDriftsOutput>
      listStackInstanceResourceDrifts({
    required String operationId,
    required String stackInstanceAccount,
    required String stackInstanceRegion,
    required String stackSetName,
    CallAs? callAs,
    int? maxResults,
    String? nextToken,
    List<StackResourceDriftStatus>? stackInstanceResourceDriftStatuses,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $request = <String, String>{
      'OperationId': operationId,
      'StackInstanceAccount': stackInstanceAccount,
      'StackInstanceRegion': stackInstanceRegion,
      'StackSetName': stackSetName,
      if (callAs != null) 'CallAs': callAs.value,
      if (maxResults != null) 'MaxResults': maxResults.toString(),
      if (nextToken != null) 'NextToken': nextToken,
      if (stackInstanceResourceDriftStatuses != null)
        if (stackInstanceResourceDriftStatuses.isEmpty)
          'StackInstanceResourceDriftStatuses': ''
        else
          for (var i1 = 0; i1 < stackInstanceResourceDriftStatuses.length; i1++)
            'StackInstanceResourceDriftStatuses.member.${i1 + 1}':
                stackInstanceResourceDriftStatuses[i1].value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListStackInstanceResourceDrifts',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListStackInstanceResourceDriftsResult',
    );
    return ListStackInstanceResourceDriftsOutput.fromXml($result);
  }

  /// Returns summary information about stack instances that are associated with
  /// the specified StackSet. You can filter for stack instances that are
  /// associated with a specific Amazon Web Services account name or Region, or
  /// that have a specific status.
  ///
  /// May throw [StackSetNotFoundException].
  ///
  /// Parameter [stackSetName] :
  /// The name or unique ID of the StackSet that you want to list stack
  /// instances for.
  ///
  /// Parameter [callAs] :
  /// \[Service-managed permissions\] Specifies whether you are acting as an
  /// account administrator in the organization's management account or as a
  /// delegated administrator in a member account.
  ///
  /// By default, <code>SELF</code> is specified. Use <code>SELF</code> for
  /// StackSets with self-managed permissions.
  ///
  /// <ul>
  /// <li>
  /// If you are signed in to the management account, specify <code>SELF</code>.
  /// </li>
  /// <li>
  /// If you are signed in to a delegated administrator account, specify
  /// <code>DELEGATED_ADMIN</code>.
  ///
  /// Your Amazon Web Services account must be registered as a delegated
  /// administrator in the management account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html">Register
  /// a delegated administrator</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [filters] :
  /// The filter to apply to stack instances
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to be returned with a single call. If the
  /// number of available results exceeds this maximum, the response includes a
  /// <code>NextToken</code> value that you can assign to the
  /// <code>NextToken</code> request parameter to get the next set of results.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  ///
  /// Parameter [stackInstanceAccount] :
  /// The name of the Amazon Web Services account that you want to list stack
  /// instances for.
  ///
  /// Parameter [stackInstanceRegion] :
  /// The name of the Region where you want to list stack instances.
  Future<ListStackInstancesOutput> listStackInstances({
    required String stackSetName,
    CallAs? callAs,
    List<StackInstanceFilter>? filters,
    int? maxResults,
    String? nextToken,
    String? stackInstanceAccount,
    String? stackInstanceRegion,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $request = <String, String>{
      'StackSetName': stackSetName,
      if (callAs != null) 'CallAs': callAs.value,
      if (filters != null)
        if (filters.isEmpty)
          'Filters': ''
        else
          for (var i1 = 0; i1 < filters.length; i1++)
            for (var e3 in filters[i1].toQueryMap().entries)
              'Filters.member.${i1 + 1}.${e3.key}': e3.value,
      if (maxResults != null) 'MaxResults': maxResults.toString(),
      if (nextToken != null) 'NextToken': nextToken,
      if (stackInstanceAccount != null)
        'StackInstanceAccount': stackInstanceAccount,
      if (stackInstanceRegion != null)
        'StackInstanceRegion': stackInstanceRegion,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListStackInstances',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListStackInstancesResult',
    );
    return ListStackInstancesOutput.fromXml($result);
  }

  /// Lists the stack refactor actions that will be taken after calling the
  /// <a>ExecuteStackRefactor</a> action.
  ///
  /// Parameter [stackRefactorId] :
  /// The ID associated with the stack refactor created from the
  /// <a>CreateStackRefactor</a> action.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to be returned with a single call. If the
  /// number of available results exceeds this maximum, the response includes a
  /// <code>NextToken</code> value that you can assign to the
  /// <code>NextToken</code> request parameter to get the next set of results.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  Future<ListStackRefactorActionsOutput> listStackRefactorActions({
    required String stackRefactorId,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $request = <String, String>{
      'StackRefactorId': stackRefactorId,
      if (maxResults != null) 'MaxResults': maxResults.toString(),
      if (nextToken != null) 'NextToken': nextToken,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListStackRefactorActions',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListStackRefactorActionsResult',
    );
    return ListStackRefactorActionsOutput.fromXml($result);
  }

  /// Lists all account stack refactor operations and their statuses.
  ///
  /// Parameter [executionStatusFilter] :
  /// Execution status to use as a filter. Specify one or more execution status
  /// codes to list only stack refactors with the specified execution status
  /// codes.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to be returned with a single call. If the
  /// number of available results exceeds this maximum, the response includes a
  /// <code>NextToken</code> value that you can assign to the
  /// <code>NextToken</code> request parameter to get the next set of results.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  Future<ListStackRefactorsOutput> listStackRefactors({
    List<StackRefactorExecutionStatus>? executionStatusFilter,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $request = <String, String>{
      if (executionStatusFilter != null)
        if (executionStatusFilter.isEmpty)
          'ExecutionStatusFilter': ''
        else
          for (var i1 = 0; i1 < executionStatusFilter.length; i1++)
            'ExecutionStatusFilter.member.${i1 + 1}':
                executionStatusFilter[i1].value,
      if (maxResults != null) 'MaxResults': maxResults.toString(),
      if (nextToken != null) 'NextToken': nextToken,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListStackRefactors',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListStackRefactorsResult',
    );
    return ListStackRefactorsOutput.fromXml($result);
  }

  /// Returns descriptions of all resources of the specified stack.
  ///
  /// For deleted stacks, ListStackResources returns resource information for up
  /// to 90 days after the stack has been deleted.
  ///
  /// Parameter [stackName] :
  /// The name or the unique stack ID that is associated with the stack, which
  /// aren't always interchangeable:
  ///
  /// <ul>
  /// <li>
  /// Running stacks: You can specify either the stack's name or its unique
  /// stack ID.
  /// </li>
  /// <li>
  /// Deleted stacks: You must specify the unique stack ID.
  /// </li>
  /// </ul>
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  Future<ListStackResourcesOutput> listStackResources({
    required String stackName,
    String? nextToken,
  }) async {
    final $request = <String, String>{
      'StackName': stackName,
      if (nextToken != null) 'NextToken': nextToken,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListStackResources',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListStackResourcesResult',
    );
    return ListStackResourcesOutput.fromXml($result);
  }

  /// Returns the summary information for stacks whose status matches the
  /// specified <code>StackStatusFilter</code>. Summary information for stacks
  /// that have been deleted is kept for 90 days after the stack is deleted. If
  /// no <code>StackStatusFilter</code> is specified, summary information for
  /// all stacks is returned (including existing stacks and stacks that have
  /// been deleted).
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  ///
  /// Parameter [stackStatusFilter] :
  /// Stack status to use as a filter. Specify one or more stack status codes to
  /// list only stacks with the specified status codes. For a complete list of
  /// stack status codes, see the <code>StackStatus</code> parameter of the
  /// <a>Stack</a> data type.
  Future<ListStacksOutput> listStacks({
    String? nextToken,
    List<StackStatus>? stackStatusFilter,
  }) async {
    final $request = <String, String>{
      if (nextToken != null) 'NextToken': nextToken,
      if (stackStatusFilter != null)
        if (stackStatusFilter.isEmpty)
          'StackStatusFilter': ''
        else
          for (var i1 = 0; i1 < stackStatusFilter.length; i1++)
            'StackStatusFilter.member.${i1 + 1}': stackStatusFilter[i1].value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListStacks',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListStacksResult',
    );
    return ListStacksOutput.fromXml($result);
  }

  /// Returns summary information about deployment targets for a StackSet.
  ///
  /// May throw [StackSetNotFoundException].
  ///
  /// Parameter [stackSetName] :
  /// The name or unique ID of the StackSet that you want to get automatic
  /// deployment targets for.
  ///
  /// Parameter [callAs] :
  /// Specifies whether you are acting as an account administrator in the
  /// organization's management account or as a delegated administrator in a
  /// member account.
  ///
  /// By default, <code>SELF</code> is specified. Use <code>SELF</code> for
  /// StackSets with self-managed permissions.
  ///
  /// <ul>
  /// <li>
  /// If you are signed in to the management account, specify <code>SELF</code>.
  /// </li>
  /// <li>
  /// If you are signed in to a delegated administrator account, specify
  /// <code>DELEGATED_ADMIN</code>.
  ///
  /// Your Amazon Web Services account must be registered as a delegated
  /// administrator in the management account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html">Register
  /// a delegated administrator</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to be returned with a single call. If the
  /// number of available results exceeds this maximum, the response includes a
  /// <code>NextToken</code> value that you can assign to the
  /// <code>NextToken</code> request parameter to get the next set of results.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  Future<ListStackSetAutoDeploymentTargetsOutput>
      listStackSetAutoDeploymentTargets({
    required String stackSetName,
    CallAs? callAs,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $request = <String, String>{
      'StackSetName': stackSetName,
      if (callAs != null) 'CallAs': callAs.value,
      if (maxResults != null) 'MaxResults': maxResults.toString(),
      if (nextToken != null) 'NextToken': nextToken,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListStackSetAutoDeploymentTargets',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListStackSetAutoDeploymentTargetsResult',
    );
    return ListStackSetAutoDeploymentTargetsOutput.fromXml($result);
  }

  /// Returns summary information about the results of a StackSet operation.
  /// <note>
  /// This API provides <i>eventually consistent</i> reads meaning it may take
  /// some time but will eventually return the most up-to-date data.
  /// </note>
  ///
  /// May throw [OperationNotFoundException].
  /// May throw [StackSetNotFoundException].
  ///
  /// Parameter [operationId] :
  /// The ID of the StackSet operation.
  ///
  /// Parameter [stackSetName] :
  /// The name or unique ID of the StackSet that you want to get operation
  /// results for.
  ///
  /// Parameter [callAs] :
  /// \[Service-managed permissions\] Specifies whether you are acting as an
  /// account administrator in the organization's management account or as a
  /// delegated administrator in a member account.
  ///
  /// By default, <code>SELF</code> is specified. Use <code>SELF</code> for
  /// StackSets with self-managed permissions.
  ///
  /// <ul>
  /// <li>
  /// If you are signed in to the management account, specify <code>SELF</code>.
  /// </li>
  /// <li>
  /// If you are signed in to a delegated administrator account, specify
  /// <code>DELEGATED_ADMIN</code>.
  ///
  /// Your Amazon Web Services account must be registered as a delegated
  /// administrator in the management account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html">Register
  /// a delegated administrator</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [filters] :
  /// The filter to apply to operation results.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to be returned with a single call. If the
  /// number of available results exceeds this maximum, the response includes a
  /// <code>NextToken</code> value that you can assign to the
  /// <code>NextToken</code> request parameter to get the next set of results.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  Future<ListStackSetOperationResultsOutput> listStackSetOperationResults({
    required String operationId,
    required String stackSetName,
    CallAs? callAs,
    List<OperationResultFilter>? filters,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $request = <String, String>{
      'OperationId': operationId,
      'StackSetName': stackSetName,
      if (callAs != null) 'CallAs': callAs.value,
      if (filters != null)
        if (filters.isEmpty)
          'Filters': ''
        else
          for (var i1 = 0; i1 < filters.length; i1++)
            for (var e3 in filters[i1].toQueryMap().entries)
              'Filters.member.${i1 + 1}.${e3.key}': e3.value,
      if (maxResults != null) 'MaxResults': maxResults.toString(),
      if (nextToken != null) 'NextToken': nextToken,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListStackSetOperationResults',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListStackSetOperationResultsResult',
    );
    return ListStackSetOperationResultsOutput.fromXml($result);
  }

  /// Returns summary information about operations performed on a StackSet.
  /// <note>
  /// This API provides <i>eventually consistent</i> reads meaning it may take
  /// some time but will eventually return the most up-to-date data.
  /// </note>
  ///
  /// May throw [StackSetNotFoundException].
  ///
  /// Parameter [stackSetName] :
  /// The name or unique ID of the StackSet that you want to get operation
  /// summaries for.
  ///
  /// Parameter [callAs] :
  /// \[Service-managed permissions\] Specifies whether you are acting as an
  /// account administrator in the organization's management account or as a
  /// delegated administrator in a member account.
  ///
  /// By default, <code>SELF</code> is specified. Use <code>SELF</code> for
  /// StackSets with self-managed permissions.
  ///
  /// <ul>
  /// <li>
  /// If you are signed in to the management account, specify <code>SELF</code>.
  /// </li>
  /// <li>
  /// If you are signed in to a delegated administrator account, specify
  /// <code>DELEGATED_ADMIN</code>.
  ///
  /// Your Amazon Web Services account must be registered as a delegated
  /// administrator in the management account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html">Register
  /// a delegated administrator</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to be returned with a single call. If the
  /// number of available results exceeds this maximum, the response includes a
  /// <code>NextToken</code> value that you can assign to the
  /// <code>NextToken</code> request parameter to get the next set of results.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  Future<ListStackSetOperationsOutput> listStackSetOperations({
    required String stackSetName,
    CallAs? callAs,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $request = <String, String>{
      'StackSetName': stackSetName,
      if (callAs != null) 'CallAs': callAs.value,
      if (maxResults != null) 'MaxResults': maxResults.toString(),
      if (nextToken != null) 'NextToken': nextToken,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListStackSetOperations',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListStackSetOperationsResult',
    );
    return ListStackSetOperationsOutput.fromXml($result);
  }

  /// Returns summary information about StackSets that are associated with the
  /// user.
  /// <note>
  /// This API provides <i>strongly consistent</i> reads meaning it will always
  /// return the most up-to-date data.
  /// </note>
  /// <ul>
  /// <li>
  /// \[Self-managed permissions\] If you set the <code>CallAs</code> parameter
  /// to <code>SELF</code> while signed in to your Amazon Web Services account,
  /// <code>ListStackSets</code> returns all self-managed StackSets in your
  /// Amazon Web Services account.
  /// </li>
  /// <li>
  /// \[Service-managed permissions\] If you set the <code>CallAs</code>
  /// parameter to <code>SELF</code> while signed in to the organization's
  /// management account, <code>ListStackSets</code> returns all StackSets in
  /// the management account.
  /// </li>
  /// <li>
  /// \[Service-managed permissions\] If you set the <code>CallAs</code>
  /// parameter to <code>DELEGATED_ADMIN</code> while signed in to your member
  /// account, <code>ListStackSets</code> returns all StackSets with
  /// service-managed permissions in the management account.
  /// </li>
  /// </ul>
  ///
  /// Parameter [callAs] :
  /// \[Service-managed permissions\] Specifies whether you are acting as an
  /// account administrator in the management account or as a delegated
  /// administrator in a member account.
  ///
  /// By default, <code>SELF</code> is specified. Use <code>SELF</code> for
  /// StackSets with self-managed permissions.
  ///
  /// <ul>
  /// <li>
  /// If you are signed in to the management account, specify <code>SELF</code>.
  /// </li>
  /// <li>
  /// If you are signed in to a delegated administrator account, specify
  /// <code>DELEGATED_ADMIN</code>.
  ///
  /// Your Amazon Web Services account must be registered as a delegated
  /// administrator in the management account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html">Register
  /// a delegated administrator</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to be returned with a single call. If the
  /// number of available results exceeds this maximum, the response includes a
  /// <code>NextToken</code> value that you can assign to the
  /// <code>NextToken</code> request parameter to get the next set of results.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  ///
  /// Parameter [status] :
  /// The status of the StackSets that you want to get summary information
  /// about.
  Future<ListStackSetsOutput> listStackSets({
    CallAs? callAs,
    int? maxResults,
    String? nextToken,
    StackSetStatus? status,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $request = <String, String>{
      if (callAs != null) 'CallAs': callAs.value,
      if (maxResults != null) 'MaxResults': maxResults.toString(),
      if (nextToken != null) 'NextToken': nextToken,
      if (status != null) 'Status': status.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListStackSets',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListStackSetsResult',
    );
    return ListStackSetsOutput.fromXml($result);
  }

  /// Returns a list of registration tokens for the specified extension(s).
  ///
  /// May throw [CFNRegistryException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to be returned with a single call. If the
  /// number of available results exceeds this maximum, the response includes a
  /// <code>NextToken</code> value that you can assign to the
  /// <code>NextToken</code> request parameter to get the next set of results.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  ///
  /// Parameter [registrationStatusFilter] :
  /// The current status of the extension registration request.
  ///
  /// The default is <code>IN_PROGRESS</code>.
  ///
  /// Parameter [type] :
  /// The kind of extension.
  ///
  /// Conditional: You must specify either <code>TypeName</code> and
  /// <code>Type</code>, or <code>Arn</code>.
  ///
  /// Parameter [typeArn] :
  /// The Amazon Resource Name (ARN) of the extension.
  ///
  /// Conditional: You must specify either <code>TypeName</code> and
  /// <code>Type</code>, or <code>Arn</code>.
  ///
  /// Parameter [typeName] :
  /// The name of the extension.
  ///
  /// Conditional: You must specify either <code>TypeName</code> and
  /// <code>Type</code>, or <code>Arn</code>.
  Future<ListTypeRegistrationsOutput> listTypeRegistrations({
    int? maxResults,
    String? nextToken,
    RegistrationStatus? registrationStatusFilter,
    RegistryType? type,
    String? typeArn,
    String? typeName,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $request = <String, String>{
      if (maxResults != null) 'MaxResults': maxResults.toString(),
      if (nextToken != null) 'NextToken': nextToken,
      if (registrationStatusFilter != null)
        'RegistrationStatusFilter': registrationStatusFilter.value,
      if (type != null) 'Type': type.value,
      if (typeArn != null) 'TypeArn': typeArn,
      if (typeName != null) 'TypeName': typeName,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListTypeRegistrations',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListTypeRegistrationsResult',
    );
    return ListTypeRegistrationsOutput.fromXml($result);
  }

  /// Returns summary information about all extensions, including your private
  /// resource types, modules, and Hooks as well as all public extensions from
  /// Amazon Web Services and third-party publishers.
  ///
  /// May throw [CFNRegistryException].
  ///
  /// Parameter [deprecatedStatus] :
  /// The deprecation status of the extension that you want to get summary
  /// information about.
  ///
  /// Valid values include:
  ///
  /// <ul>
  /// <li>
  /// <code>LIVE</code>: The extension is registered for use in CloudFormation
  /// operations.
  /// </li>
  /// <li>
  /// <code>DEPRECATED</code>: The extension has been deregistered and can no
  /// longer be used in CloudFormation operations.
  /// </li>
  /// </ul>
  ///
  /// Parameter [filters] :
  /// Filter criteria to use in determining which extensions to return.
  ///
  /// Filters must be compatible with <code>Visibility</code> to return valid
  /// results. For example, specifying <code>AWS_TYPES</code> for
  /// <code>Category</code> and <code>PRIVATE</code> for <code>Visibility</code>
  /// returns an empty list of types, but specifying <code>PUBLIC</code> for
  /// <code>Visibility</code> returns the desired list.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to be returned with a single call. If the
  /// number of available results exceeds this maximum, the response includes a
  /// <code>NextToken</code> value that you can assign to the
  /// <code>NextToken</code> request parameter to get the next set of results.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  ///
  /// Parameter [provisioningType] :
  /// For resource types, the provisioning behavior of the resource type.
  /// CloudFormation determines the provisioning type during registration, based
  /// on the types of handlers in the schema handler package submitted.
  ///
  /// Valid values include:
  ///
  /// <ul>
  /// <li>
  /// <code>FULLY_MUTABLE</code>: The resource type includes an update handler
  /// to process updates to the type during stack update operations.
  /// </li>
  /// <li>
  /// <code>IMMUTABLE</code>: The resource type doesn't include an update
  /// handler, so the type can't be updated and must instead be replaced during
  /// stack update operations.
  /// </li>
  /// <li>
  /// <code>NON_PROVISIONABLE</code>: The resource type doesn't include create,
  /// read, and delete handlers, and therefore can't actually be provisioned.
  /// </li>
  /// </ul>
  /// The default is <code>FULLY_MUTABLE</code>.
  ///
  /// Parameter [type] :
  /// The type of extension.
  ///
  /// Parameter [visibility] :
  /// The scope at which the extensions are visible and usable in CloudFormation
  /// operations.
  ///
  /// Valid values include:
  ///
  /// <ul>
  /// <li>
  /// <code>PRIVATE</code>: Extensions that are visible and usable within this
  /// account and Region. This includes:
  ///
  /// <ul>
  /// <li>
  /// Private extensions you have registered in this account and Region.
  /// </li>
  /// <li>
  /// Public extensions that you have activated in this account and Region.
  /// </li>
  /// </ul> </li>
  /// <li>
  /// <code>PUBLIC</code>: Extensions that are publicly visible and available to
  /// be activated within any Amazon Web Services account. This includes
  /// extensions from Amazon Web Services and third-party publishers.
  /// </li>
  /// </ul>
  /// The default is <code>PRIVATE</code>.
  Future<ListTypesOutput> listTypes({
    DeprecatedStatus? deprecatedStatus,
    TypeFilters? filters,
    int? maxResults,
    String? nextToken,
    ProvisioningType? provisioningType,
    RegistryType? type,
    Visibility? visibility,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $request = <String, String>{
      if (deprecatedStatus != null) 'DeprecatedStatus': deprecatedStatus.value,
      if (filters != null)
        for (var e1 in filters.toQueryMap().entries)
          'Filters.${e1.key}': e1.value,
      if (maxResults != null) 'MaxResults': maxResults.toString(),
      if (nextToken != null) 'NextToken': nextToken,
      if (provisioningType != null) 'ProvisioningType': provisioningType.value,
      if (type != null) 'Type': type.value,
      if (visibility != null) 'Visibility': visibility.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListTypes',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListTypesResult',
    );
    return ListTypesOutput.fromXml($result);
  }

  /// Returns summary information about the versions of an extension.
  ///
  /// May throw [CFNRegistryException].
  ///
  /// Parameter [arn] :
  /// The Amazon Resource Name (ARN) of the extension for which you want version
  /// summary information.
  ///
  /// Conditional: You must specify either <code>TypeName</code> and
  /// <code>Type</code>, or <code>Arn</code>.
  ///
  /// Parameter [deprecatedStatus] :
  /// The deprecation status of the extension versions that you want to get
  /// summary information about.
  ///
  /// Valid values include:
  ///
  /// <ul>
  /// <li>
  /// <code>LIVE</code>: The extension version is registered and can be used in
  /// CloudFormation operations, dependent on its provisioning behavior and
  /// visibility scope.
  /// </li>
  /// <li>
  /// <code>DEPRECATED</code>: The extension version has been deregistered and
  /// can no longer be used in CloudFormation operations.
  /// </li>
  /// </ul>
  /// The default is <code>LIVE</code>.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to be returned with a single call. If the
  /// number of available results exceeds this maximum, the response includes a
  /// <code>NextToken</code> value that you can assign to the
  /// <code>NextToken</code> request parameter to get the next set of results.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of items to return. (You received this token
  /// from a previous call.)
  ///
  /// Parameter [publisherId] :
  /// The publisher ID of the extension publisher.
  ///
  /// Extensions published by Amazon aren't assigned a publisher ID.
  ///
  /// Parameter [type] :
  /// The kind of the extension.
  ///
  /// Conditional: You must specify either <code>TypeName</code> and
  /// <code>Type</code>, or <code>Arn</code>.
  ///
  /// Parameter [typeName] :
  /// The name of the extension for which you want version summary information.
  ///
  /// Conditional: You must specify either <code>TypeName</code> and
  /// <code>Type</code>, or <code>Arn</code>.
  Future<ListTypeVersionsOutput> listTypeVersions({
    String? arn,
    DeprecatedStatus? deprecatedStatus,
    int? maxResults,
    String? nextToken,
    String? publisherId,
    RegistryType? type,
    String? typeName,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $request = <String, String>{
      if (arn != null) 'Arn': arn,
      if (deprecatedStatus != null) 'DeprecatedStatus': deprecatedStatus.value,
      if (maxResults != null) 'MaxResults': maxResults.toString(),
      if (nextToken != null) 'NextToken': nextToken,
      if (publisherId != null) 'PublisherId': publisherId,
      if (type != null) 'Type': type.value,
      if (typeName != null) 'TypeName': typeName,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListTypeVersions',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListTypeVersionsResult',
    );
    return ListTypeVersionsOutput.fromXml($result);
  }

  /// Publishes the specified extension to the CloudFormation registry as a
  /// public extension in this Region. Public extensions are available for use
  /// by all CloudFormation users. For more information about publishing
  /// extensions, see <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/publish-extension.html">Publishing
  /// extensions to make them available for public use</a> in the
  /// <i>CloudFormation Command Line Interface (CLI) User Guide</i>.
  ///
  /// To publish an extension, you must be registered as a publisher with
  /// CloudFormation. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterPublisher.html">RegisterPublisher</a>.
  ///
  /// May throw [CFNRegistryException].
  /// May throw [TypeNotFoundException].
  ///
  /// Parameter [arn] :
  /// The Amazon Resource Name (ARN) of the extension.
  ///
  /// Conditional: You must specify <code>Arn</code>, or <code>TypeName</code>
  /// and <code>Type</code>.
  ///
  /// Parameter [publicVersionNumber] :
  /// The version number to assign to this version of the extension.
  ///
  /// Use the following format, and adhere to semantic versioning when assigning
  /// a version number to your extension:
  ///
  /// <code>MAJOR.MINOR.PATCH</code>
  ///
  /// For more information, see <a href="https://semver.org/">Semantic
  /// Versioning 2.0.0</a>.
  ///
  /// If you don't specify a version number, CloudFormation increments the
  /// version number by one minor version release.
  ///
  /// You cannot specify a version number the first time you publish a type.
  /// CloudFormation automatically sets the first version number to be
  /// <code>1.0.0</code>.
  ///
  /// Parameter [type] :
  /// The type of the extension.
  ///
  /// Conditional: You must specify <code>Arn</code>, or <code>TypeName</code>
  /// and <code>Type</code>.
  ///
  /// Parameter [typeName] :
  /// The name of the extension.
  ///
  /// Conditional: You must specify <code>Arn</code>, or <code>TypeName</code>
  /// and <code>Type</code>.
  Future<PublishTypeOutput> publishType({
    String? arn,
    String? publicVersionNumber,
    ThirdPartyType? type,
    String? typeName,
  }) async {
    final $request = <String, String>{
      if (arn != null) 'Arn': arn,
      if (publicVersionNumber != null)
        'PublicVersionNumber': publicVersionNumber,
      if (type != null) 'Type': type.value,
      if (typeName != null) 'TypeName': typeName,
    };
    final $result = await _protocol.send(
      $request,
      action: 'PublishType',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'PublishTypeResult',
    );
    return PublishTypeOutput.fromXml($result);
  }

  /// Reports progress of a resource handler to CloudFormation.
  ///
  /// Reserved for use by the <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/what-is-cloudformation-cli.html">CloudFormation
  /// CLI</a>. Don't use this API in your code.
  ///
  /// May throw [InvalidStateTransitionException].
  /// May throw [OperationStatusCheckFailedException].
  ///
  /// Parameter [bearerToken] :
  /// Reserved for use by the <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/what-is-cloudformation-cli.html">CloudFormation
  /// CLI</a>.
  ///
  /// Parameter [operationStatus] :
  /// Reserved for use by the <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/what-is-cloudformation-cli.html">CloudFormation
  /// CLI</a>.
  ///
  /// Parameter [clientRequestToken] :
  /// Reserved for use by the <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/what-is-cloudformation-cli.html">CloudFormation
  /// CLI</a>.
  ///
  /// Parameter [currentOperationStatus] :
  /// Reserved for use by the <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/what-is-cloudformation-cli.html">CloudFormation
  /// CLI</a>.
  ///
  /// Parameter [errorCode] :
  /// Reserved for use by the <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/what-is-cloudformation-cli.html">CloudFormation
  /// CLI</a>.
  ///
  /// Parameter [resourceModel] :
  /// Reserved for use by the <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/what-is-cloudformation-cli.html">CloudFormation
  /// CLI</a>.
  ///
  /// Parameter [statusMessage] :
  /// Reserved for use by the <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/what-is-cloudformation-cli.html">CloudFormation
  /// CLI</a>.
  Future<void> recordHandlerProgress({
    required String bearerToken,
    required OperationStatus operationStatus,
    String? clientRequestToken,
    OperationStatus? currentOperationStatus,
    HandlerErrorCode? errorCode,
    String? resourceModel,
    String? statusMessage,
  }) async {
    final $request = <String, String>{
      'BearerToken': bearerToken,
      'OperationStatus': operationStatus.value,
      if (clientRequestToken != null) 'ClientRequestToken': clientRequestToken,
      if (currentOperationStatus != null)
        'CurrentOperationStatus': currentOperationStatus.value,
      if (errorCode != null) 'ErrorCode': errorCode.value,
      if (resourceModel != null) 'ResourceModel': resourceModel,
      if (statusMessage != null) 'StatusMessage': statusMessage,
    };
    await _protocol.send(
      $request,
      action: 'RecordHandlerProgress',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'RecordHandlerProgressResult',
    );
  }

  /// Registers your account as a publisher of public extensions in the
  /// CloudFormation registry. Public extensions are available for use by all
  /// CloudFormation users. This publisher ID applies to your account in all
  /// Amazon Web Services Regions.
  ///
  /// For information about requirements for registering as a public extension
  /// publisher, see <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/publish-extension.html#publish-extension-prereqs">Prerequisite:
  /// Registering your account to publish CloudFormation extensions</a> in the
  /// <i>CloudFormation Command Line Interface (CLI) User Guide</i>.
  ///
  ///
  ///
  /// May throw [CFNRegistryException].
  ///
  /// Parameter [acceptTermsAndConditions] :
  /// Whether you accept the <a
  /// href="https://cloudformation-registry-documents.s3.amazonaws.com/Terms_and_Conditions_for_AWS_CloudFormation_Registry_Publishers.pdf">Terms
  /// and Conditions</a> for publishing extensions in the CloudFormation
  /// registry. You must accept the terms and conditions in order to register to
  /// publish public extensions to the CloudFormation registry.
  ///
  /// The default is <code>false</code>.
  ///
  /// Parameter [connectionArn] :
  /// If you are using a Bitbucket or GitHub account for identity verification,
  /// the Amazon Resource Name (ARN) for your connection to that account.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/publish-extension.html#publish-extension-prereqs">Prerequisite:
  /// Registering your account to publish CloudFormation extensions</a> in the
  /// <i>CloudFormation Command Line Interface (CLI) User Guide</i>.
  Future<RegisterPublisherOutput> registerPublisher({
    bool? acceptTermsAndConditions,
    String? connectionArn,
  }) async {
    final $request = <String, String>{
      if (acceptTermsAndConditions != null)
        'AcceptTermsAndConditions': acceptTermsAndConditions.toString(),
      if (connectionArn != null) 'ConnectionArn': connectionArn,
    };
    final $result = await _protocol.send(
      $request,
      action: 'RegisterPublisher',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'RegisterPublisherResult',
    );
    return RegisterPublisherOutput.fromXml($result);
  }

  /// Registers an extension with the CloudFormation service. Registering an
  /// extension makes it available for use in CloudFormation templates in your
  /// Amazon Web Services account, and includes:
  ///
  /// <ul>
  /// <li>
  /// Validating the extension schema.
  /// </li>
  /// <li>
  /// Determining which handlers, if any, have been specified for the extension.
  /// </li>
  /// <li>
  /// Making the extension available for use in your account.
  /// </li>
  /// </ul>
  /// For more information about how to develop extensions and ready them for
  /// registration, see <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-types.html">Creating
  /// resource types using the CloudFormation CLI</a> in the <i>CloudFormation
  /// Command Line Interface (CLI) User Guide</i>.
  ///
  /// You can have a maximum of 50 resource extension versions registered at a
  /// time. This maximum is per account and per Region. Use <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_DeregisterType.html">DeregisterType</a>
  /// to deregister specific extension versions if necessary.
  ///
  /// Once you have initiated a registration request using <a>RegisterType</a>,
  /// you can use <a>DescribeTypeRegistration</a> to monitor the progress of the
  /// registration request.
  ///
  /// Once you have registered a private extension in your account and Region,
  /// use <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_SetTypeConfiguration.html">SetTypeConfiguration</a>
  /// to specify configuration properties for the extension. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-set-configuration.html">Edit
  /// configuration data for extensions in your account</a> in the
  /// <i>CloudFormation User Guide</i>.
  ///
  /// May throw [CFNRegistryException].
  ///
  /// Parameter [schemaHandlerPackage] :
  /// A URL to the S3 bucket that contains the extension project package that
  /// contains the necessary files for the extension you want to register.
  ///
  /// For information about generating a schema handler package for the
  /// extension you want to register, see <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-cli-submit.html">submit</a>
  /// in the <i>CloudFormation Command Line Interface (CLI) User Guide</i>.
  /// <note>
  /// The user registering the extension must be able to access the package in
  /// the S3 bucket. That's, the user needs to have <a
  /// href="https://docs.aws.amazon.com/AmazonS3/latest/API/API_GetObject.html">GetObject</a>
  /// permissions for the schema handler package. For more information, see <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/list_amazons3.html">Actions,
  /// Resources, and Condition Keys for Amazon S3</a> in the <i>Identity and
  /// Access Management User Guide</i>.
  /// </note>
  ///
  /// Parameter [typeName] :
  /// The name of the extension being registered.
  ///
  /// We suggest that extension names adhere to the following patterns:
  ///
  /// <ul>
  /// <li>
  /// For resource types, <code>company_or_organization::service::type</code>.
  /// </li>
  /// <li>
  /// For modules, <code>company_or_organization::service::type::MODULE</code>.
  /// </li>
  /// <li>
  /// For Hooks, <code>MyCompany::Testing::MyTestHook</code>.
  /// </li>
  /// </ul> <note>
  /// The following organization namespaces are reserved and can't be used in
  /// your extension names:
  ///
  /// <ul>
  /// <li>
  /// <code>Alexa</code>
  /// </li>
  /// <li>
  /// <code>AMZN</code>
  /// </li>
  /// <li>
  /// <code>Amazon</code>
  /// </li>
  /// <li>
  /// <code>AWS</code>
  /// </li>
  /// <li>
  /// <code>Custom</code>
  /// </li>
  /// <li>
  /// <code>Dev</code>
  /// </li>
  /// </ul> </note>
  ///
  /// Parameter [clientRequestToken] :
  /// A unique identifier that acts as an idempotency key for this registration
  /// request. Specifying a client request token prevents CloudFormation from
  /// generating more than one version of an extension from the same
  /// registration request, even if the request is submitted multiple times.
  ///
  /// Parameter [executionRoleArn] :
  /// The Amazon Resource Name (ARN) of the IAM role for CloudFormation to
  /// assume when invoking the extension.
  ///
  /// For CloudFormation to assume the specified execution role, the role must
  /// contain a trust relationship with the CloudFormation service principal
  /// (<code>resources.cloudformation.amazonaws.com</code>). For more
  /// information about adding trust relationships, see <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/roles-managingrole-editing-console.html#roles-managingrole_edit-trust-policy">Modifying
  /// a role trust policy</a> in the <i>Identity and Access Management User
  /// Guide</i>.
  ///
  /// If your extension calls Amazon Web Services APIs in any of its handlers,
  /// you must create an <i> <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html">IAM
  /// execution role</a> </i> that includes the necessary permissions to call
  /// those Amazon Web Services APIs, and provision that execution role in your
  /// account. When CloudFormation needs to invoke the resource type handler,
  /// CloudFormation assumes this execution role to create a temporary session
  /// token, which it then passes to the resource type handler, thereby
  /// supplying your resource type with the appropriate credentials.
  ///
  /// Parameter [loggingConfig] :
  /// Specifies logging configuration information for an extension.
  ///
  /// Parameter [type] :
  /// The kind of extension.
  Future<RegisterTypeOutput> registerType({
    required String schemaHandlerPackage,
    required String typeName,
    String? clientRequestToken,
    String? executionRoleArn,
    LoggingConfig? loggingConfig,
    RegistryType? type,
  }) async {
    final $request = <String, String>{
      'SchemaHandlerPackage': schemaHandlerPackage,
      'TypeName': typeName,
      if (clientRequestToken != null) 'ClientRequestToken': clientRequestToken,
      if (executionRoleArn != null) 'ExecutionRoleArn': executionRoleArn,
      if (loggingConfig != null)
        for (var e1 in loggingConfig.toQueryMap().entries)
          'LoggingConfig.${e1.key}': e1.value,
      if (type != null) 'Type': type.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'RegisterType',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'RegisterTypeResult',
    );
    return RegisterTypeOutput.fromXml($result);
  }

  /// When specifying <code>RollbackStack</code>, you preserve the state of
  /// previously provisioned resources when an operation fails. You can check
  /// the status of the stack through the <a>DescribeStacks</a> operation.
  ///
  /// Rolls back the specified stack to the last known stable state from
  /// <code>CREATE_FAILED</code> or <code>UPDATE_FAILED</code> stack statuses.
  ///
  /// This operation will delete a stack if it doesn't contain a last known
  /// stable state. A last known stable state includes any status in a
  /// <code>*_COMPLETE</code>. This includes the following stack statuses.
  ///
  /// <ul>
  /// <li>
  /// <code>CREATE_COMPLETE</code>
  /// </li>
  /// <li>
  /// <code>UPDATE_COMPLETE</code>
  /// </li>
  /// <li>
  /// <code>UPDATE_ROLLBACK_COMPLETE</code>
  /// </li>
  /// <li>
  /// <code>IMPORT_COMPLETE</code>
  /// </li>
  /// <li>
  /// <code>IMPORT_ROLLBACK_COMPLETE</code>
  /// </li>
  /// </ul>
  ///
  /// May throw [TokenAlreadyExistsException].
  ///
  /// Parameter [stackName] :
  /// The name that's associated with the stack.
  ///
  /// Parameter [clientRequestToken] :
  /// A unique identifier for this <code>RollbackStack</code> request.
  ///
  /// Parameter [deploymentConfig] :
  /// The deployment configuration for this stack operation, including the
  /// deployment mode.
  ///
  /// Parameter [retainExceptOnCreate] :
  /// When set to <code>true</code>, newly created resources are deleted when
  /// the operation rolls back. This includes newly created resources marked
  /// with a deletion policy of <code>Retain</code>.
  ///
  /// Default: <code>false</code>
  ///
  /// Parameter [roleARN] :
  /// The Amazon Resource Name (ARN) of an IAM role that CloudFormation assumes
  /// to rollback the stack.
  Future<RollbackStackOutput> rollbackStack({
    required String stackName,
    String? clientRequestToken,
    DeploymentConfig? deploymentConfig,
    bool? retainExceptOnCreate,
    String? roleARN,
  }) async {
    final $request = <String, String>{
      'StackName': stackName,
      if (clientRequestToken != null) 'ClientRequestToken': clientRequestToken,
      if (deploymentConfig != null)
        for (var e1 in deploymentConfig.toQueryMap().entries)
          'DeploymentConfig.${e1.key}': e1.value,
      if (retainExceptOnCreate != null)
        'RetainExceptOnCreate': retainExceptOnCreate.toString(),
      if (roleARN != null) 'RoleARN': roleARN,
    };
    final $result = await _protocol.send(
      $request,
      action: 'RollbackStack',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'RollbackStackResult',
    );
    return RollbackStackOutput.fromXml($result);
  }

  /// Sets a stack policy for a specified stack.
  ///
  /// Parameter [stackName] :
  /// The name or unique stack ID that you want to associate a policy with.
  ///
  /// Parameter [stackPolicyBody] :
  /// Structure that contains the stack policy body. For more information, see
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/protect-stack-resources.html">Prevent
  /// updates to stack resources</a> in the <i>CloudFormation User Guide</i>.
  /// You can specify either the <code>StackPolicyBody</code> or the
  /// <code>StackPolicyURL</code> parameter, but not both.
  ///
  /// Parameter [stackPolicyURL] :
  /// Location of a file that contains the stack policy. The URL must point to a
  /// policy (maximum size: 16 KB) located in an Amazon S3 bucket in the same
  /// Amazon Web Services Region as the stack. The location for an Amazon S3
  /// bucket must start with <code>https://</code>. URLs from S3 static websites
  /// are not supported.
  ///
  /// You can specify either the <code>StackPolicyBody</code> or the
  /// <code>StackPolicyURL</code> parameter, but not both.
  Future<void> setStackPolicy({
    required String stackName,
    String? stackPolicyBody,
    String? stackPolicyURL,
  }) async {
    final $request = <String, String>{
      'StackName': stackName,
      if (stackPolicyBody != null) 'StackPolicyBody': stackPolicyBody,
      if (stackPolicyURL != null) 'StackPolicyURL': stackPolicyURL,
    };
    await _protocol.send(
      $request,
      action: 'SetStackPolicy',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Specifies the configuration data for a CloudFormation extension, such as a
  /// resource or Hook, in the given account and Region.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-set-configuration.html">Edit
  /// configuration data for extensions in your account</a> in the
  /// <i>CloudFormation User Guide</i>.
  ///
  /// To view the current configuration data for an extension, refer to the
  /// <code>ConfigurationSchema</code> element of <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_DescribeType.html">DescribeType</a>.
  /// <important>
  /// It's strongly recommended that you use dynamic references to restrict
  /// sensitive configuration definitions, such as third-party credentials. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/dynamic-references.html">Specify
  /// values stored in other services using dynamic references</a> in the
  /// <i>CloudFormation User Guide</i>.
  /// </important>
  /// For more information about setting the configuration data for resource
  /// types, see <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-model.html#resource-type-howto-configuration">Defining
  /// the account-level configuration of an extension</a> in the
  /// <i>CloudFormation Command Line Interface (CLI) User Guide</i>. For more
  /// information about setting the configuration data for Hooks, see the <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/hooks-userguide/what-is-cloudformation-hooks.html">CloudFormation
  /// Hooks User Guide</a>.
  ///
  /// May throw [CFNRegistryException].
  /// May throw [TypeNotFoundException].
  ///
  /// Parameter [configuration] :
  /// The configuration data for the extension in this account and Region.
  ///
  /// The configuration data must be formatted as JSON and validate against the
  /// extension's schema returned in the <code>Schema</code> response element of
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_DescribeType.html">DescribeType</a>.
  ///
  /// Parameter [configurationAlias] :
  /// An alias by which to refer to this extension configuration data.
  ///
  /// Conditional: Specifying a configuration alias is required when setting a
  /// configuration for a resource type extension.
  ///
  /// Parameter [type] :
  /// The type of extension.
  ///
  /// Conditional: You must specify <code>ConfigurationArn</code>, or
  /// <code>Type</code> and <code>TypeName</code>.
  ///
  /// Parameter [typeArn] :
  /// The Amazon Resource Name (ARN) for the extension in this account and
  /// Region.
  ///
  /// For public extensions, this will be the ARN assigned when you call the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ActivateType.html">ActivateType</a>
  /// API operation in this account and Region. For private extensions, this
  /// will be the ARN assigned when you call the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterType.html">RegisterType</a>
  /// API operation in this account and Region.
  ///
  /// Do not include the extension versions suffix at the end of the ARN. You
  /// can set the configuration for an extension, but not for a specific
  /// extension version.
  ///
  /// Parameter [typeName] :
  /// The name of the extension.
  ///
  /// Conditional: You must specify <code>ConfigurationArn</code>, or
  /// <code>Type</code> and <code>TypeName</code>.
  Future<SetTypeConfigurationOutput> setTypeConfiguration({
    required String configuration,
    String? configurationAlias,
    ThirdPartyType? type,
    String? typeArn,
    String? typeName,
  }) async {
    final $request = <String, String>{
      'Configuration': configuration,
      if (configurationAlias != null) 'ConfigurationAlias': configurationAlias,
      if (type != null) 'Type': type.value,
      if (typeArn != null) 'TypeArn': typeArn,
      if (typeName != null) 'TypeName': typeName,
    };
    final $result = await _protocol.send(
      $request,
      action: 'SetTypeConfiguration',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'SetTypeConfigurationResult',
    );
    return SetTypeConfigurationOutput.fromXml($result);
  }

  /// Specify the default version of an extension. The default version of an
  /// extension will be used in CloudFormation operations.
  ///
  /// May throw [CFNRegistryException].
  /// May throw [TypeNotFoundException].
  ///
  /// Parameter [arn] :
  /// The Amazon Resource Name (ARN) of the extension for which you want version
  /// summary information.
  ///
  /// Conditional: You must specify either <code>TypeName</code> and
  /// <code>Type</code>, or <code>Arn</code>.
  ///
  /// Parameter [type] :
  /// The kind of extension.
  ///
  /// Conditional: You must specify either <code>TypeName</code> and
  /// <code>Type</code>, or <code>Arn</code>.
  ///
  /// Parameter [typeName] :
  /// The name of the extension.
  ///
  /// Conditional: You must specify either <code>TypeName</code> and
  /// <code>Type</code>, or <code>Arn</code>.
  ///
  /// Parameter [versionId] :
  /// The ID of a specific version of the extension. The version ID is the value
  /// at the end of the Amazon Resource Name (ARN) assigned to the extension
  /// version when it is registered.
  Future<void> setTypeDefaultVersion({
    String? arn,
    RegistryType? type,
    String? typeName,
    String? versionId,
  }) async {
    final $request = <String, String>{
      if (arn != null) 'Arn': arn,
      if (type != null) 'Type': type.value,
      if (typeName != null) 'TypeName': typeName,
      if (versionId != null) 'VersionId': versionId,
    };
    await _protocol.send(
      $request,
      action: 'SetTypeDefaultVersion',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'SetTypeDefaultVersionResult',
    );
  }

  /// Sends a signal to the specified resource with a success or failure status.
  /// You can use the <code>SignalResource</code> operation in conjunction with
  /// a creation policy or update policy. CloudFormation doesn't proceed with a
  /// stack creation or update until resources receive the required number of
  /// signals or the timeout period is exceeded. The <code>SignalResource</code>
  /// operation is useful in cases where you want to send signals from anywhere
  /// other than an Amazon EC2 instance.
  ///
  /// Parameter [logicalResourceId] :
  /// The logical ID of the resource that you want to signal. The logical ID is
  /// the name of the resource that given in the template.
  ///
  /// Parameter [stackName] :
  /// The stack name or unique stack ID that includes the resource that you want
  /// to signal.
  ///
  /// Parameter [status] :
  /// The status of the signal, which is either success or failure. A failure
  /// signal causes CloudFormation to immediately fail the stack creation or
  /// update.
  ///
  /// Parameter [uniqueId] :
  /// A unique ID of the signal. When you signal Amazon EC2 instances or Auto
  /// Scaling groups, specify the instance ID that you are signaling as the
  /// unique ID. If you send multiple signals to a single resource (such as
  /// signaling a wait condition), each signal requires a different unique ID.
  Future<void> signalResource({
    required String logicalResourceId,
    required String stackName,
    required ResourceSignalStatus status,
    required String uniqueId,
  }) async {
    final $request = <String, String>{
      'LogicalResourceId': logicalResourceId,
      'StackName': stackName,
      'Status': status.value,
      'UniqueId': uniqueId,
    };
    await _protocol.send(
      $request,
      action: 'SignalResource',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Starts a scan of the resources in this account in this Region. You can the
  /// status of a scan using the <code>ListResourceScans</code> API action.
  ///
  /// May throw [ResourceScanInProgressException].
  /// May throw [ResourceScanLimitExceededException].
  ///
  /// Parameter [clientRequestToken] :
  /// A unique identifier for this <code>StartResourceScan</code> request.
  /// Specify this token if you plan to retry requests so that CloudFormation
  /// knows that you're not attempting to start a new resource scan.
  ///
  /// Parameter [scanFilters] :
  /// The scan filters to use.
  Future<StartResourceScanOutput> startResourceScan({
    String? clientRequestToken,
    List<ScanFilter>? scanFilters,
  }) async {
    final $request = <String, String>{
      if (clientRequestToken != null) 'ClientRequestToken': clientRequestToken,
      if (scanFilters != null)
        if (scanFilters.isEmpty)
          'ScanFilters': ''
        else
          for (var i1 = 0; i1 < scanFilters.length; i1++)
            for (var e3 in scanFilters[i1].toQueryMap().entries)
              'ScanFilters.member.${i1 + 1}.${e3.key}': e3.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'StartResourceScan',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'StartResourceScanResult',
    );
    return StartResourceScanOutput.fromXml($result);
  }

  /// Stops an in-progress operation on a StackSet and its associated stack
  /// instances. StackSets will cancel all the unstarted stack instance
  /// deployments and wait for those are in-progress to complete.
  ///
  /// May throw [InvalidOperationException].
  /// May throw [OperationNotFoundException].
  /// May throw [StackSetNotFoundException].
  ///
  /// Parameter [operationId] :
  /// The ID of the stack operation.
  ///
  /// Parameter [stackSetName] :
  /// The name or unique ID of the StackSet that you want to stop the operation
  /// for.
  ///
  /// Parameter [callAs] :
  /// Specifies whether you are acting as an account administrator in the
  /// organization's management account or as a delegated administrator in a
  /// member account. Valid only if the StackSet uses service-managed
  /// permissions.
  ///
  /// By default, <code>SELF</code> is specified. Use <code>SELF</code> for
  /// StackSets with self-managed permissions.
  ///
  /// <ul>
  /// <li>
  /// If you are signed in to the management account, specify <code>SELF</code>.
  /// </li>
  /// <li>
  /// If you are signed in to a delegated administrator account, specify
  /// <code>DELEGATED_ADMIN</code>.
  ///
  /// Your Amazon Web Services account must be registered as a delegated
  /// administrator in the management account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html">Register
  /// a delegated administrator</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// </ul>
  Future<void> stopStackSetOperation({
    required String operationId,
    required String stackSetName,
    CallAs? callAs,
  }) async {
    final $request = <String, String>{
      'OperationId': operationId,
      'StackSetName': stackSetName,
      if (callAs != null) 'CallAs': callAs.value,
    };
    await _protocol.send(
      $request,
      action: 'StopStackSetOperation',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'StopStackSetOperationResult',
    );
  }

  /// Tests a registered extension to make sure it meets all necessary
  /// requirements for being published in the CloudFormation registry.
  ///
  /// <ul>
  /// <li>
  /// For resource types, this includes passing all contracts tests defined for
  /// the type.
  /// </li>
  /// <li>
  /// For modules, this includes determining if the module's model meets all
  /// necessary requirements.
  /// </li>
  /// </ul>
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/publish-extension.html#publish-extension-testing">Testing
  /// your public extension before publishing</a> in the <i>CloudFormation
  /// Command Line Interface (CLI) User Guide</i>.
  ///
  /// If you don't specify a version, CloudFormation uses the default version of
  /// the extension in your account and Region for testing.
  ///
  /// To perform testing, CloudFormation assumes the execution role specified
  /// when the type was registered. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterType.html">RegisterType</a>.
  ///
  /// Once you've initiated testing on an extension using <code>TestType</code>,
  /// you can pass the returned <code>TypeVersionArn</code> into <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_DescribeType.html">DescribeType</a>
  /// to monitor the current test status and test status description for the
  /// extension.
  ///
  /// An extension must have a test status of <code>PASSED</code> before it can
  /// be published. For more information, see <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-publish.html">Publishing
  /// extensions to make them available for public use</a> in the
  /// <i>CloudFormation Command Line Interface (CLI) User Guide</i>.
  ///
  /// May throw [CFNRegistryException].
  /// May throw [TypeNotFoundException].
  ///
  /// Parameter [arn] :
  /// The Amazon Resource Name (ARN) of the extension.
  ///
  /// Conditional: You must specify <code>Arn</code>, or <code>TypeName</code>
  /// and <code>Type</code>.
  ///
  /// Parameter [logDeliveryBucket] :
  /// The S3 bucket to which CloudFormation delivers the contract test execution
  /// logs.
  ///
  /// CloudFormation delivers the logs by the time contract testing has
  /// completed and the extension has been assigned a test type status of
  /// <code>PASSED</code> or <code>FAILED</code>.
  ///
  /// The user calling <code>TestType</code> must be able to access items in the
  /// specified S3 bucket. Specifically, the user needs the following
  /// permissions:
  ///
  /// <ul>
  /// <li>
  /// <code>GetObject</code>
  /// </li>
  /// <li>
  /// <code>PutObject</code>
  /// </li>
  /// </ul>
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_amazons3.html">Actions,
  /// Resources, and Condition Keys for Amazon S3</a> in the <i>Identity and
  /// Access Management User Guide</i>.
  ///
  /// Parameter [type] :
  /// The type of the extension to test.
  ///
  /// Conditional: You must specify <code>Arn</code>, or <code>TypeName</code>
  /// and <code>Type</code>.
  ///
  /// Parameter [typeName] :
  /// The name of the extension to test.
  ///
  /// Conditional: You must specify <code>Arn</code>, or <code>TypeName</code>
  /// and <code>Type</code>.
  ///
  /// Parameter [versionId] :
  /// The version of the extension to test.
  ///
  /// You can specify the version id with either <code>Arn</code>, or with
  /// <code>TypeName</code> and <code>Type</code>.
  ///
  /// If you don't specify a version, CloudFormation uses the default version of
  /// the extension in this account and Region for testing.
  Future<TestTypeOutput> testType({
    String? arn,
    String? logDeliveryBucket,
    ThirdPartyType? type,
    String? typeName,
    String? versionId,
  }) async {
    final $request = <String, String>{
      if (arn != null) 'Arn': arn,
      if (logDeliveryBucket != null) 'LogDeliveryBucket': logDeliveryBucket,
      if (type != null) 'Type': type.value,
      if (typeName != null) 'TypeName': typeName,
      if (versionId != null) 'VersionId': versionId,
    };
    final $result = await _protocol.send(
      $request,
      action: 'TestType',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'TestTypeResult',
    );
    return TestTypeOutput.fromXml($result);
  }

  /// Updates a generated template. This can be used to change the name, add and
  /// remove resources, refresh resources, and change the
  /// <code>DeletionPolicy</code> and <code>UpdateReplacePolicy</code> settings.
  /// You can check the status of the update to the generated template using the
  /// <code>DescribeGeneratedTemplate</code> API action.
  ///
  /// May throw [AlreadyExistsException].
  /// May throw [GeneratedTemplateNotFoundException].
  /// May throw [LimitExceededException].
  ///
  /// Parameter [generatedTemplateName] :
  /// The name or Amazon Resource Name (ARN) of a generated template.
  ///
  /// Parameter [addResources] :
  /// An optional list of resources to be added to the generated template.
  ///
  /// Parameter [newGeneratedTemplateName] :
  /// An optional new name to assign to the generated template.
  ///
  /// Parameter [refreshAllResources] :
  /// If <code>true</code>, update the resource properties in the generated
  /// template with their current live state. This feature is useful when the
  /// resource properties in your generated a template does not reflect the live
  /// state of the resource properties. This happens when a user update the
  /// resource properties after generating a template.
  ///
  /// Parameter [removeResources] :
  /// A list of logical ids for resources to remove from the generated template.
  ///
  /// Parameter [templateConfiguration] :
  /// The configuration details of the generated template, including the
  /// <code>DeletionPolicy</code> and <code>UpdateReplacePolicy</code>.
  Future<UpdateGeneratedTemplateOutput> updateGeneratedTemplate({
    required String generatedTemplateName,
    List<ResourceDefinition>? addResources,
    String? newGeneratedTemplateName,
    bool? refreshAllResources,
    List<String>? removeResources,
    TemplateConfiguration? templateConfiguration,
  }) async {
    final $request = <String, String>{
      'GeneratedTemplateName': generatedTemplateName,
      if (addResources != null)
        if (addResources.isEmpty)
          'AddResources': ''
        else
          for (var i1 = 0; i1 < addResources.length; i1++)
            for (var e3 in addResources[i1].toQueryMap().entries)
              'AddResources.member.${i1 + 1}.${e3.key}': e3.value,
      if (newGeneratedTemplateName != null)
        'NewGeneratedTemplateName': newGeneratedTemplateName,
      if (refreshAllResources != null)
        'RefreshAllResources': refreshAllResources.toString(),
      if (removeResources != null)
        if (removeResources.isEmpty)
          'RemoveResources': ''
        else
          for (var i1 = 0; i1 < removeResources.length; i1++)
            'RemoveResources.member.${i1 + 1}': removeResources[i1],
      if (templateConfiguration != null)
        for (var e1 in templateConfiguration.toQueryMap().entries)
          'TemplateConfiguration.${e1.key}': e1.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'UpdateGeneratedTemplate',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'UpdateGeneratedTemplateResult',
    );
    return UpdateGeneratedTemplateOutput.fromXml($result);
  }

  /// Updates a stack as specified in the template. After the call completes
  /// successfully, the stack update starts. You can check the status of the
  /// stack through the <a>DescribeStacks</a> action.
  ///
  /// To get a copy of the template for an existing stack, you can use the
  /// <a>GetTemplate</a> action.
  ///
  /// For more information about updating a stack and monitoring the progress of
  /// the update, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacks.html">Managing
  /// Amazon Web Services resources as a single unit with CloudFormation
  /// stacks</a> in the <i>CloudFormation User Guide</i>.
  ///
  /// May throw [InsufficientCapabilitiesException].
  /// May throw [TokenAlreadyExistsException].
  ///
  /// Parameter [stackName] :
  /// The name or unique stack ID of the stack to update.
  ///
  /// Parameter [capabilities] :
  /// In some cases, you must explicitly acknowledge that your stack template
  /// contains certain capabilities in order for CloudFormation to update the
  /// stack.
  ///
  /// <ul>
  /// <li>
  /// <code>CAPABILITY_IAM</code> and <code>CAPABILITY_NAMED_IAM</code>
  ///
  /// Some stack templates might include resources that can affect permissions
  /// in your Amazon Web Services account, for example, by creating new IAM
  /// users. For those stacks, you must explicitly acknowledge this by
  /// specifying one of these capabilities.
  ///
  /// The following IAM resources require you to specify either the
  /// <code>CAPABILITY_IAM</code> or <code>CAPABILITY_NAMED_IAM</code>
  /// capability.
  ///
  /// <ul>
  /// <li>
  /// If you have IAM resources, you can specify either capability.
  /// </li>
  /// <li>
  /// If you have IAM resources with custom names, you <i>must</i> specify
  /// <code>CAPABILITY_NAMED_IAM</code>.
  /// </li>
  /// <li>
  /// If you don't specify either of these capabilities, CloudFormation returns
  /// an <code>InsufficientCapabilities</code> error.
  /// </li>
  /// </ul>
  /// If your stack template contains these resources, we suggest that you
  /// review all permissions associated with them and edit their permissions if
  /// necessary.
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-accesskey.html">
  /// AWS::IAM::AccessKey</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-group.html">
  /// AWS::IAM::Group</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-instanceprofile.html">AWS::IAM::InstanceProfile</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-managedpolicy.html">
  /// AWS::IAM::ManagedPolicy</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-policy.html">AWS::IAM::Policy</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-role.html">
  /// AWS::IAM::Role</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-user.html">
  /// AWS::IAM::User</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-usertogroupaddition.html">AWS::IAM::UserToGroupAddition</a>
  /// </li>
  /// </ul>
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html#using-iam-capabilities">Acknowledging
  /// IAM resources in CloudFormation templates</a>.
  /// </li>
  /// <li>
  /// <code>CAPABILITY_AUTO_EXPAND</code>
  ///
  /// Some template contain macros. Macros perform custom processing on
  /// templates; this can include simple actions like find-and-replace
  /// operations, all the way to extensive transformations of entire templates.
  /// Because of this, users typically create a change set from the processed
  /// template, so that they can review the changes resulting from the macros
  /// before actually updating the stack. If your stack template contains one or
  /// more macros, and you choose to update a stack directly from the processed
  /// template, without first reviewing the resulting changes in a change set,
  /// you must acknowledge this capability. This includes the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/transform-aws-include.html">AWS::Include</a>
  /// and <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/transform-aws-serverless.html">AWS::Serverless</a>
  /// transforms, which are macros hosted by CloudFormation.
  ///
  /// If you want to update a stack from a stack template that contains macros
  /// <i>and</i> nested stacks, you must update the stack directly from the
  /// template using this capability.
  /// <important>
  /// You should only update stacks directly from a stack template that contains
  /// macros if you know what processing the macro performs.
  ///
  /// Each macro relies on an underlying Lambda service function for processing
  /// stack templates. Be aware that the Lambda function owner can update the
  /// function operation without CloudFormation being notified.
  /// </important>
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/template-macros.html">Perform
  /// custom processing on CloudFormation templates with template macros</a>.
  /// </li>
  /// </ul> <note>
  /// Only one of the <code>Capabilities</code> and <code>ResourceType</code>
  /// parameters can be specified.
  /// </note>
  ///
  /// Parameter [clientRequestToken] :
  /// A unique identifier for this <code>UpdateStack</code> request. Specify
  /// this token if you plan to retry requests so that CloudFormation knows that
  /// you're not attempting to update a stack with the same name. You might
  /// retry <code>UpdateStack</code> requests to ensure that CloudFormation
  /// successfully received them.
  ///
  /// All events triggered by a given stack operation are assigned the same
  /// client request token, which you can use to track operations. For example,
  /// if you execute a <code>CreateStack</code> operation with the token
  /// <code>token1</code>, then all the <code>StackEvents</code> generated by
  /// that operation will have <code>ClientRequestToken</code> set as
  /// <code>token1</code>.
  ///
  /// In the console, stack operations display the client request token on the
  /// Events tab. Stack operations that are initiated from the console use the
  /// token format <i>Console-StackOperation-ID</i>, which helps you easily
  /// identify the stack operation . For example, if you create a stack using
  /// the console, each stack event would be assigned the same token in the
  /// following format:
  /// <code>Console-CreateStack-7f59c3cf-00d2-40c7-b2ff-e75db0987002</code>.
  ///
  /// Parameter [deploymentConfig] :
  /// The deployment configuration for this stack operation, including the
  /// deployment mode.
  ///
  /// Parameter [disableRollback] :
  /// Preserve the state of previously provisioned resources when an operation
  /// fails.
  ///
  /// Default: <code>False</code>
  ///
  /// Parameter [disableValidation] :
  /// Set to <code>true</code> to disable pre-deployment validations in
  /// changeset or stack operations.
  ///
  /// Default: <code>false</code>
  ///
  /// Parameter [notificationARNs] :
  /// Amazon Simple Notification Service topic Amazon Resource Names (ARNs) that
  /// CloudFormation associates with the stack. Specify an empty list to remove
  /// all notification topics.
  ///
  /// Parameter [parameters] :
  /// A list of <code>Parameter</code> structures that specify input parameters
  /// for the stack. For more information, see the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_Parameter.html">Parameter</a>
  /// data type.
  ///
  /// Parameter [resourceTypes] :
  /// Specifies which resource types you can work with, such as
  /// <code>AWS::EC2::Instance</code> or <code>Custom::MyCustomInstance</code>.
  ///
  /// If the list of resource types doesn't include a resource that you're
  /// updating, the stack update fails. By default, CloudFormation grants
  /// permissions to all resource types. IAM uses this parameter for
  /// CloudFormation-specific condition keys in IAM policies. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html">Control
  /// CloudFormation access with Identity and Access Management</a>.
  /// <note>
  /// Only one of the <code>Capabilities</code> and <code>ResourceType</code>
  /// parameters can be specified.
  /// </note>
  ///
  /// Parameter [retainExceptOnCreate] :
  /// When set to <code>true</code>, newly created resources are deleted when
  /// the operation rolls back. This includes newly created resources marked
  /// with a deletion policy of <code>Retain</code>.
  ///
  /// Default: <code>false</code>
  ///
  /// Parameter [roleARN] :
  /// The Amazon Resource Name (ARN) of an IAM role that CloudFormation assumes
  /// to update the stack. CloudFormation uses the role's credentials to make
  /// calls on your behalf. CloudFormation always uses this role for all future
  /// operations on the stack. Provided that users have permission to operate on
  /// the stack, CloudFormation uses this role even if the users don't have
  /// permission to pass it. Ensure that the role grants least privilege.
  ///
  /// If you don't specify a value, CloudFormation uses the role that was
  /// previously associated with the stack. If no role is available,
  /// CloudFormation uses a temporary session that is generated from your user
  /// credentials.
  ///
  /// Parameter [rollbackConfiguration] :
  /// The rollback triggers for CloudFormation to monitor during stack creation
  /// and updating operations, and for the specified monitoring period
  /// afterwards.
  ///
  /// Parameter [stackPolicyBody] :
  /// Structure that contains a new stack policy body. You can specify either
  /// the <code>StackPolicyBody</code> or the <code>StackPolicyURL</code>
  /// parameter, but not both.
  ///
  /// You might update the stack policy, for example, in order to protect a new
  /// resource that you created during a stack update. If you don't specify a
  /// stack policy, the current policy that is associated with the stack is
  /// unchanged.
  ///
  /// Parameter [stackPolicyDuringUpdateBody] :
  /// Structure that contains the temporary overriding stack policy body. You
  /// can specify either the <code>StackPolicyDuringUpdateBody</code> or the
  /// <code>StackPolicyDuringUpdateURL</code> parameter, but not both.
  ///
  /// If you want to update protected resources, specify a temporary overriding
  /// stack policy during this update. If you don't specify a stack policy, the
  /// current policy that is associated with the stack will be used.
  ///
  /// Parameter [stackPolicyDuringUpdateURL] :
  /// Location of a file that contains the temporary overriding stack policy.
  /// The URL must point to a policy (max size: 16KB) located in an S3 bucket in
  /// the same Region as the stack. The location for an Amazon S3 bucket must
  /// start with <code>https://</code>. URLs from S3 static websites are not
  /// supported.
  ///
  /// You can specify either the <code>StackPolicyDuringUpdateBody</code> or the
  /// <code>StackPolicyDuringUpdateURL</code> parameter, but not both.
  ///
  /// If you want to update protected resources, specify a temporary overriding
  /// stack policy during this update. If you don't specify a stack policy, the
  /// current policy that is associated with the stack will be used.
  ///
  /// Parameter [stackPolicyURL] :
  /// Location of a file that contains the updated stack policy. The URL must
  /// point to a policy (max size: 16KB) located in an S3 bucket in the same
  /// Region as the stack. The location for an Amazon S3 bucket must start with
  /// <code>https://</code>. URLs from S3 static websites are not supported.
  ///
  /// You can specify either the <code>StackPolicyBody</code> or the
  /// <code>StackPolicyURL</code> parameter, but not both.
  ///
  /// You might update the stack policy, for example, in order to protect a new
  /// resource that you created during a stack update. If you don't specify a
  /// stack policy, the current policy that is associated with the stack is
  /// unchanged.
  ///
  /// Parameter [tags] :
  /// Key-value pairs to associate with this stack. CloudFormation also
  /// propagates these tags to supported resources in the stack. You can specify
  /// a maximum number of 50 tags.
  ///
  /// If you don't specify this parameter, CloudFormation doesn't modify the
  /// stack's tags. If you specify an empty value, CloudFormation removes all
  /// associated tags.
  ///
  /// Parameter [templateBody] :
  /// Structure that contains the template body with a minimum length of 1 byte
  /// and a maximum length of 51,200 bytes.
  ///
  /// Conditional: You must specify only one of the following parameters:
  /// <code>TemplateBody</code>, <code>TemplateURL</code>, or set the
  /// <code>UsePreviousTemplate</code> to <code>true</code>.
  ///
  /// Parameter [templateURL] :
  /// The URL of a file that contains the template body. The URL must point to a
  /// template that's located in an Amazon S3 bucket or a Systems Manager
  /// document. The location for an Amazon S3 bucket must start with
  /// <code>https://</code>.
  ///
  /// Conditional: You must specify only one of the following parameters:
  /// <code>TemplateBody</code>, <code>TemplateURL</code>, or set the
  /// <code>UsePreviousTemplate</code> to <code>true</code>.
  ///
  /// Parameter [usePreviousTemplate] :
  /// Reuse the existing template that is associated with the stack that you are
  /// updating.
  ///
  /// When using templates with the <code>AWS::LanguageExtensions</code>
  /// transform, provide the template instead of using
  /// <code>UsePreviousTemplate</code> to ensure new parameter values and
  /// Systems Manager parameter updates are applied correctly. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/transform-aws-languageextensions.html">AWS::LanguageExtensions
  /// transform</a>.
  ///
  /// Conditional: You must specify only one of the following parameters:
  /// <code>TemplateBody</code>, <code>TemplateURL</code>, or set the
  /// <code>UsePreviousTemplate</code> to <code>true</code>.
  Future<UpdateStackOutput> updateStack({
    required String stackName,
    List<Capability>? capabilities,
    String? clientRequestToken,
    DeploymentConfig? deploymentConfig,
    bool? disableRollback,
    bool? disableValidation,
    List<String>? notificationARNs,
    List<Parameter>? parameters,
    List<String>? resourceTypes,
    bool? retainExceptOnCreate,
    String? roleARN,
    RollbackConfiguration? rollbackConfiguration,
    String? stackPolicyBody,
    String? stackPolicyDuringUpdateBody,
    String? stackPolicyDuringUpdateURL,
    String? stackPolicyURL,
    List<Tag>? tags,
    String? templateBody,
    String? templateURL,
    bool? usePreviousTemplate,
  }) async {
    final $request = <String, String>{
      'StackName': stackName,
      if (capabilities != null)
        if (capabilities.isEmpty)
          'Capabilities': ''
        else
          for (var i1 = 0; i1 < capabilities.length; i1++)
            'Capabilities.member.${i1 + 1}': capabilities[i1].value,
      if (clientRequestToken != null) 'ClientRequestToken': clientRequestToken,
      if (deploymentConfig != null)
        for (var e1 in deploymentConfig.toQueryMap().entries)
          'DeploymentConfig.${e1.key}': e1.value,
      if (disableRollback != null)
        'DisableRollback': disableRollback.toString(),
      if (disableValidation != null)
        'DisableValidation': disableValidation.toString(),
      if (notificationARNs != null)
        if (notificationARNs.isEmpty)
          'NotificationARNs': ''
        else
          for (var i1 = 0; i1 < notificationARNs.length; i1++)
            'NotificationARNs.member.${i1 + 1}': notificationARNs[i1],
      if (parameters != null)
        if (parameters.isEmpty)
          'Parameters': ''
        else
          for (var i1 = 0; i1 < parameters.length; i1++)
            for (var e3 in parameters[i1].toQueryMap().entries)
              'Parameters.member.${i1 + 1}.${e3.key}': e3.value,
      if (resourceTypes != null)
        if (resourceTypes.isEmpty)
          'ResourceTypes': ''
        else
          for (var i1 = 0; i1 < resourceTypes.length; i1++)
            'ResourceTypes.member.${i1 + 1}': resourceTypes[i1],
      if (retainExceptOnCreate != null)
        'RetainExceptOnCreate': retainExceptOnCreate.toString(),
      if (roleARN != null) 'RoleARN': roleARN,
      if (rollbackConfiguration != null)
        for (var e1 in rollbackConfiguration.toQueryMap().entries)
          'RollbackConfiguration.${e1.key}': e1.value,
      if (stackPolicyBody != null) 'StackPolicyBody': stackPolicyBody,
      if (stackPolicyDuringUpdateBody != null)
        'StackPolicyDuringUpdateBody': stackPolicyDuringUpdateBody,
      if (stackPolicyDuringUpdateURL != null)
        'StackPolicyDuringUpdateURL': stackPolicyDuringUpdateURL,
      if (stackPolicyURL != null) 'StackPolicyURL': stackPolicyURL,
      if (tags != null)
        if (tags.isEmpty)
          'Tags': ''
        else
          for (var i1 = 0; i1 < tags.length; i1++)
            for (var e3 in tags[i1].toQueryMap().entries)
              'Tags.member.${i1 + 1}.${e3.key}': e3.value,
      if (templateBody != null) 'TemplateBody': templateBody,
      if (templateURL != null) 'TemplateURL': templateURL,
      if (usePreviousTemplate != null)
        'UsePreviousTemplate': usePreviousTemplate.toString(),
    };
    final $result = await _protocol.send(
      $request,
      action: 'UpdateStack',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'UpdateStackResult',
    );
    return UpdateStackOutput.fromXml($result);
  }

  /// Updates the parameter values for stack instances for the specified
  /// accounts, within the specified Amazon Web Services Regions. A stack
  /// instance refers to a stack in a specific account and Region.
  ///
  /// You can only update stack instances in Amazon Web Services Regions and
  /// accounts where they already exist; to create additional stack instances,
  /// use <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_CreateStackInstances.html">CreateStackInstances</a>.
  ///
  /// During StackSet updates, any parameters overridden for a stack instance
  /// aren't updated, but retain their overridden value.
  ///
  /// You can only update the parameter <i>values</i> that are specified in the
  /// StackSet. To add or delete a parameter itself, use <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_UpdateStackSet.html">UpdateStackSet</a>
  /// to update the StackSet template. If you add a parameter to a template,
  /// before you can override the parameter value specified in the StackSet you
  /// must first use <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_UpdateStackSet.html">UpdateStackSet</a>
  /// to update all stack instances with the updated template and parameter
  /// value specified in the StackSet. Once a stack instance has been updated
  /// with the new parameter, you can then override the parameter value using
  /// <code>UpdateStackInstances</code>.
  /// <note>
  /// The maximum number of organizational unit (OUs) supported by a
  /// <code>UpdateStackInstances</code> operation is 50.
  ///
  /// If you need more than 50, consider the following options:
  ///
  /// <ul>
  /// <li>
  /// <i>Batch processing:</i> If you don't want to expose your OU hierarchy,
  /// split up the operations into multiple calls with less than 50 OUs each.
  /// </li>
  /// <li>
  /// <i>Parent OU strategy:</i> If you don't mind exposing the OU hierarchy,
  /// target a parent OU that contains all desired child OUs.
  /// </li>
  /// </ul> </note>
  ///
  /// May throw [InvalidOperationException].
  /// May throw [OperationIdAlreadyExistsException].
  /// May throw [OperationInProgressException].
  /// May throw [StackInstanceNotFoundException].
  /// May throw [StackSetNotFoundException].
  /// May throw [StaleRequestException].
  ///
  /// Parameter [regions] :
  /// The names of one or more Amazon Web Services Regions in which you want to
  /// update parameter values for stack instances. The overridden parameter
  /// values will be applied to all stack instances in the specified accounts
  /// and Amazon Web Services Regions.
  ///
  /// Parameter [stackSetName] :
  /// The name or unique ID of the StackSet associated with the stack instances.
  ///
  /// Parameter [accounts] :
  /// \[Self-managed permissions\] The account IDs of one or more Amazon Web
  /// Services accounts in which you want to update parameter values for stack
  /// instances. The overridden parameter values will be applied to all stack
  /// instances in the specified accounts and Amazon Web Services Regions.
  ///
  /// You can specify <code>Accounts</code> or <code>DeploymentTargets</code>,
  /// but not both.
  ///
  /// Parameter [callAs] :
  /// \[Service-managed permissions\] Specifies whether you are acting as an
  /// account administrator in the organization's management account or as a
  /// delegated administrator in a member account.
  ///
  /// By default, <code>SELF</code> is specified. Use <code>SELF</code> for
  /// StackSets with self-managed permissions.
  ///
  /// <ul>
  /// <li>
  /// If you are signed in to the management account, specify <code>SELF</code>.
  /// </li>
  /// <li>
  /// If you are signed in to a delegated administrator account, specify
  /// <code>DELEGATED_ADMIN</code>.
  ///
  /// Your Amazon Web Services account must be registered as a delegated
  /// administrator in the management account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html">Register
  /// a delegated administrator</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [deploymentTargets] :
  /// \[Service-managed permissions\] The Organizations accounts in which you
  /// want to update parameter values for stack instances. If your update
  /// targets OUs, the overridden parameter values only apply to the accounts
  /// that are currently in the target OUs and their child OUs. Accounts added
  /// to the target OUs and their child OUs in the future won't use the
  /// overridden values.
  ///
  /// You can specify <code>Accounts</code> or <code>DeploymentTargets</code>,
  /// but not both.
  ///
  /// Parameter [operationId] :
  /// The unique identifier for this StackSet operation.
  ///
  /// The operation ID also functions as an idempotency token, to ensure that
  /// CloudFormation performs the StackSet operation only once, even if you
  /// retry the request multiple times. You might retry StackSet operation
  /// requests to ensure that CloudFormation successfully received them.
  ///
  /// If you don't specify an operation ID, the SDK generates one automatically.
  ///
  /// Parameter [operationPreferences] :
  /// Preferences for how CloudFormation performs this StackSet operation.
  ///
  /// Parameter [parameterOverrides] :
  /// A list of input parameters whose values you want to update for the
  /// specified stack instances.
  ///
  /// Any overridden parameter values will be applied to all stack instances in
  /// the specified accounts and Amazon Web Services Regions. When specifying
  /// parameters and their values, be aware of how CloudFormation sets parameter
  /// values during stack instance update operations:
  ///
  /// <ul>
  /// <li>
  /// To override the current value for a parameter, include the parameter and
  /// specify its value.
  /// </li>
  /// <li>
  /// To leave an overridden parameter set to its present value, include the
  /// parameter and specify <code>UsePreviousValue</code> as <code>true</code>.
  /// (You can't specify both a value and set <code>UsePreviousValue</code> to
  /// <code>true</code>.)
  /// </li>
  /// <li>
  /// To set an overridden parameter back to the value specified in the
  /// StackSet, specify a parameter list but don't include the parameter in the
  /// list.
  /// </li>
  /// <li>
  /// To leave all parameters set to their present values, don't specify this
  /// property at all.
  /// </li>
  /// </ul>
  /// During StackSet updates, any parameter values overridden for a stack
  /// instance aren't updated, but retain their overridden value.
  ///
  /// You can only override the parameter <i>values</i> that are specified in
  /// the StackSet. To add or delete a parameter itself, use
  /// <code>UpdateStackSet</code> to update the StackSet template. If you add a
  /// parameter to a template, before you can override the parameter value
  /// specified in the StackSet you must first use <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_UpdateStackSet.html">UpdateStackSet</a>
  /// to update all stack instances with the updated template and parameter
  /// value specified in the StackSet. Once a stack instance has been updated
  /// with the new parameter, you can then override the parameter value using
  /// <code>UpdateStackInstances</code>.
  Future<UpdateStackInstancesOutput> updateStackInstances({
    required List<String> regions,
    required String stackSetName,
    List<String>? accounts,
    CallAs? callAs,
    DeploymentTargets? deploymentTargets,
    String? operationId,
    StackSetOperationPreferences? operationPreferences,
    List<Parameter>? parameterOverrides,
  }) async {
    final $request = <String, String>{
      if (regions.isEmpty)
        'Regions': ''
      else
        for (var i1 = 0; i1 < regions.length; i1++)
          'Regions.member.${i1 + 1}': regions[i1],
      'StackSetName': stackSetName,
      if (accounts != null)
        if (accounts.isEmpty)
          'Accounts': ''
        else
          for (var i1 = 0; i1 < accounts.length; i1++)
            'Accounts.member.${i1 + 1}': accounts[i1],
      if (callAs != null) 'CallAs': callAs.value,
      if (deploymentTargets != null)
        for (var e1 in deploymentTargets.toQueryMap().entries)
          'DeploymentTargets.${e1.key}': e1.value,
      'OperationId': operationId ?? _s.generateIdempotencyToken(),
      if (operationPreferences != null)
        for (var e1 in operationPreferences.toQueryMap().entries)
          'OperationPreferences.${e1.key}': e1.value,
      if (parameterOverrides != null)
        if (parameterOverrides.isEmpty)
          'ParameterOverrides': ''
        else
          for (var i1 = 0; i1 < parameterOverrides.length; i1++)
            for (var e3 in parameterOverrides[i1].toQueryMap().entries)
              'ParameterOverrides.member.${i1 + 1}.${e3.key}': e3.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'UpdateStackInstances',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'UpdateStackInstancesResult',
    );
    return UpdateStackInstancesOutput.fromXml($result);
  }

  /// Updates the StackSet and associated stack instances in the specified
  /// accounts and Amazon Web Services Regions.
  ///
  /// Even if the StackSet operation created by updating the StackSet fails
  /// (completely or partially, below or above a specified failure tolerance),
  /// the StackSet is updated with your changes. Subsequent
  /// <a>CreateStackInstances</a> calls on the specified StackSet use the
  /// updated StackSet.
  /// <note>
  /// The maximum number of organizational unit (OUs) supported by a
  /// <code>UpdateStackSet</code> operation is 50.
  ///
  /// If you need more than 50, consider the following options:
  ///
  /// <ul>
  /// <li>
  /// <i>Batch processing:</i> If you don't want to expose your OU hierarchy,
  /// split up the operations into multiple calls with less than 50 OUs each.
  /// </li>
  /// <li>
  /// <i>Parent OU strategy:</i> If you don't mind exposing the OU hierarchy,
  /// target a parent OU that contains all desired child OUs.
  /// </li>
  /// </ul> </note>
  ///
  /// May throw [InvalidOperationException].
  /// May throw [OperationIdAlreadyExistsException].
  /// May throw [OperationInProgressException].
  /// May throw [StackInstanceNotFoundException].
  /// May throw [StackSetNotFoundException].
  /// May throw [StaleRequestException].
  ///
  /// Parameter [stackSetName] :
  /// The name or unique ID of the StackSet that you want to update.
  ///
  /// Parameter [accounts] :
  /// \[Self-managed permissions\] The accounts in which to update associated
  /// stack instances. If you specify accounts, you must also specify the Amazon
  /// Web Services Regions in which to update StackSet instances.
  ///
  /// To update <i>all</i> the stack instances associated with this StackSet,
  /// don't specify the <code>Accounts</code> or <code>Regions</code>
  /// properties.
  ///
  /// If the StackSet update includes changes to the template (that is, if the
  /// <code>TemplateBody</code> or <code>TemplateURL</code> properties are
  /// specified), or the <code>Parameters</code> property, CloudFormation marks
  /// all stack instances with a status of <code>OUTDATED</code> prior to
  /// updating the stack instances in the specified accounts and Amazon Web
  /// Services Regions. If the StackSet update does not include changes to the
  /// template or parameters, CloudFormation updates the stack instances in the
  /// specified accounts and Amazon Web Services Regions, while leaving all
  /// other stack instances with their existing stack instance status.
  ///
  /// Parameter [administrationRoleARN] :
  /// \[Self-managed permissions\] The Amazon Resource Name (ARN) of the IAM
  /// role to use to update this StackSet.
  ///
  /// Specify an IAM role only if you are using customized administrator roles
  /// to control which users or groups can manage specific StackSets within the
  /// same administrator account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-prereqs-self-managed.html">Grant
  /// self-managed permissions</a> in the <i>CloudFormation User Guide</i>.
  ///
  /// If you specified a customized administrator role when you created the
  /// StackSet, you must specify a customized administrator role, even if it is
  /// the same customized administrator role used with this StackSet previously.
  ///
  /// Parameter [autoDeployment] :
  /// \[Service-managed permissions\] Describes whether StackSets automatically
  /// deploys to Organizations accounts that are added to a target organization
  /// or organizational unit (OU). For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-manage-auto-deployment.html">Enable
  /// or disable automatic deployments for StackSets in Organizations</a> in the
  /// <i>CloudFormation User Guide</i>.
  ///
  /// If you specify <code>AutoDeployment</code>, don't specify
  /// <code>DeploymentTargets</code> or <code>Regions</code>.
  ///
  /// Parameter [callAs] :
  /// \[Service-managed permissions\] Specifies whether you are acting as an
  /// account administrator in the organization's management account or as a
  /// delegated administrator in a member account.
  ///
  /// By default, <code>SELF</code> is specified. Use <code>SELF</code> for
  /// StackSets with self-managed permissions.
  ///
  /// <ul>
  /// <li>
  /// If you are signed in to the management account, specify <code>SELF</code>.
  /// </li>
  /// <li>
  /// If you are signed in to a delegated administrator account, specify
  /// <code>DELEGATED_ADMIN</code>.
  ///
  /// Your Amazon Web Services account must be registered as a delegated
  /// administrator in the management account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-delegated-admin.html">Register
  /// a delegated administrator</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [capabilities] :
  /// In some cases, you must explicitly acknowledge that your stack template
  /// contains certain capabilities in order for CloudFormation to update the
  /// StackSet and its associated stack instances.
  ///
  /// <ul>
  /// <li>
  /// <code>CAPABILITY_IAM</code> and <code>CAPABILITY_NAMED_IAM</code>
  ///
  /// Some stack templates might include resources that can affect permissions
  /// in your Amazon Web Services account, for example, by creating new IAM
  /// users. For those stacks sets, you must explicitly acknowledge this by
  /// specifying one of these capabilities.
  ///
  /// The following IAM resources require you to specify either the
  /// <code>CAPABILITY_IAM</code> or <code>CAPABILITY_NAMED_IAM</code>
  /// capability.
  ///
  /// <ul>
  /// <li>
  /// If you have IAM resources, you can specify either capability.
  /// </li>
  /// <li>
  /// If you have IAM resources with custom names, you <i>must</i> specify
  /// <code>CAPABILITY_NAMED_IAM</code>.
  /// </li>
  /// <li>
  /// If you don't specify either of these capabilities, CloudFormation returns
  /// an <code>InsufficientCapabilities</code> error.
  /// </li>
  /// </ul>
  /// If your stack template contains these resources, we recommend that you
  /// review all permissions associated with them and edit their permissions if
  /// necessary.
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-accesskey.html">AWS::IAM::AccessKey</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-group.html">AWS::IAM::Group</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-instanceprofile.html">AWS::IAM::InstanceProfile</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-policy.html">AWS::IAM::Policy</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-role.html">AWS::IAM::Role</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-user.html">AWS::IAM::User</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-iam-usertogroupaddition.html">AWS::IAM::UserToGroupAddition</a>
  /// </li>
  /// </ul>
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html#using-iam-capabilities">Acknowledging
  /// IAM resources in CloudFormation templates</a>.
  /// </li>
  /// <li>
  /// <code>CAPABILITY_AUTO_EXPAND</code>
  ///
  /// Some templates reference macros. If your StackSet template references one
  /// or more macros, you must update the StackSet directly from the processed
  /// template, without first reviewing the resulting changes in a change set.
  /// To update the StackSet directly, you must acknowledge this capability. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/template-macros.html">Perform
  /// custom processing on CloudFormation templates with template macros</a>.
  /// <important>
  /// StackSets with service-managed permissions do not currently support the
  /// use of macros in templates. (This includes the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/transform-aws-include.html">AWS::Include</a>
  /// and <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/transform-aws-serverless.html">AWS::Serverless</a>
  /// transforms, which are macros hosted by CloudFormation.) Even if you
  /// specify this capability for a StackSet with service-managed permissions,
  /// if you reference a macro in your template the StackSet operation will
  /// fail.
  /// </important> </li>
  /// </ul>
  ///
  /// Parameter [deploymentTargets] :
  /// \[Service-managed permissions\] The Organizations accounts in which to
  /// update associated stack instances.
  ///
  /// To update all the stack instances associated with this StackSet, do not
  /// specify <code>DeploymentTargets</code> or <code>Regions</code>.
  ///
  /// If the StackSet update includes changes to the template (that is, if
  /// <code>TemplateBody</code> or <code>TemplateURL</code> is specified), or
  /// the <code>Parameters</code>, CloudFormation marks all stack instances with
  /// a status of <code>OUTDATED</code> prior to updating the stack instances in
  /// the specified accounts and Amazon Web Services Regions. If the StackSet
  /// update doesn't include changes to the template or parameters,
  /// CloudFormation updates the stack instances in the specified accounts and
  /// Regions, while leaving all other stack instances with their existing stack
  /// instance status.
  ///
  /// Parameter [description] :
  /// A brief description of updates that you are making.
  ///
  /// Parameter [executionRoleName] :
  /// \[Self-managed permissions\] The name of the IAM execution role to use to
  /// update the stack set. If you do not specify an execution role,
  /// CloudFormation uses the
  /// <code>AWSCloudFormationStackSetExecutionRole</code> role for the StackSet
  /// operation.
  ///
  /// Specify an IAM role only if you are using customized execution roles to
  /// control which stack resources users and groups can include in their
  /// StackSets.
  ///
  /// If you specify a customized execution role, CloudFormation uses that role
  /// to update the stack. If you do not specify a customized execution role,
  /// CloudFormation performs the update using the role previously associated
  /// with the StackSet, so long as you have permissions to perform operations
  /// on the StackSet.
  ///
  /// Parameter [managedExecution] :
  /// Describes whether CloudFormation performs non-conflicting operations
  /// concurrently and queues conflicting operations.
  ///
  /// Parameter [operationId] :
  /// The unique ID for this StackSet operation.
  ///
  /// The operation ID also functions as an idempotency token, to ensure that
  /// CloudFormation performs the StackSet operation only once, even if you
  /// retry the request multiple times. You might retry StackSet operation
  /// requests to ensure that CloudFormation successfully received them.
  ///
  /// If you don't specify an operation ID, CloudFormation generates one
  /// automatically.
  ///
  /// Repeating this StackSet operation with a new operation ID retries all
  /// stack instances whose status is <code>OUTDATED</code>.
  ///
  /// Parameter [operationPreferences] :
  /// Preferences for how CloudFormation performs this StackSet operation.
  ///
  /// Parameter [parameters] :
  /// A list of input parameters for the StackSet template.
  ///
  /// Parameter [permissionModel] :
  /// Describes how the IAM roles required for StackSet operations are created.
  /// You cannot modify <code>PermissionModel</code> if there are stack
  /// instances associated with your stack set.
  ///
  /// <ul>
  /// <li>
  /// With <code>self-managed</code> permissions, you must create the
  /// administrator and execution roles required to deploy to target accounts.
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-prereqs-self-managed.html">Grant
  /// self-managed permissions</a>.
  /// </li>
  /// <li>
  /// With <code>service-managed</code> permissions, StackSets automatically
  /// creates the IAM roles required to deploy to accounts managed by
  /// Organizations. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-activate-trusted-access.html">Activate
  /// trusted access for StackSets with Organizations</a>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [regions] :
  /// The Amazon Web Services Regions in which to update associated stack
  /// instances. If you specify Regions, you must also specify accounts in which
  /// to update StackSet instances.
  ///
  /// To update <i>all</i> the stack instances associated with this StackSet, do
  /// not specify the <code>Accounts</code> or <code>Regions</code> properties.
  ///
  /// If the StackSet update includes changes to the template (that is, if the
  /// <code>TemplateBody</code> or <code>TemplateURL</code> properties are
  /// specified), or the <code>Parameters</code> property, CloudFormation marks
  /// all stack instances with a status of <code>OUTDATED</code> prior to
  /// updating the stack instances in the specified accounts and Regions. If the
  /// StackSet update does not include changes to the template or parameters,
  /// CloudFormation updates the stack instances in the specified accounts and
  /// Regions, while leaving all other stack instances with their existing stack
  /// instance status.
  ///
  /// Parameter [tags] :
  /// The key-value pairs to associate with this StackSet and the stacks created
  /// from it. CloudFormation also propagates these tags to supported resources
  /// that are created in the stacks. You can specify a maximum number of 50
  /// tags.
  ///
  /// If you specify tags for this parameter, those tags replace any list of
  /// tags that are currently associated with this StackSet. This means:
  ///
  /// <ul>
  /// <li>
  /// If you don't specify this parameter, CloudFormation doesn't modify the
  /// stack's tags.
  /// </li>
  /// <li>
  /// If you specify <i>any</i> tags using this parameter, you must specify
  /// <i>all</i> the tags that you want associated with this StackSet, even tags
  /// you've specified before (for example, when creating the StackSet or during
  /// a previous update of the StackSet.). Any tags that you don't include in
  /// the updated list of tags are removed from the StackSet, and therefore from
  /// the stacks and resources as well.
  /// </li>
  /// <li>
  /// If you specify an empty value, CloudFormation removes all currently
  /// associated tags.
  /// </li>
  /// </ul>
  /// If you specify new tags as part of an <code>UpdateStackSet</code> action,
  /// CloudFormation checks to see if you have the required IAM permission to
  /// tag resources. If you omit tags that are currently associated with the
  /// StackSet from the list of tags you specify, CloudFormation assumes that
  /// you want to remove those tags from the StackSet, and checks to see if you
  /// have permission to untag resources. If you don't have the necessary
  /// permission(s), the entire <code>UpdateStackSet</code> action fails with an
  /// <code>access denied</code> error, and the StackSet is not updated.
  ///
  /// Parameter [templateBody] :
  /// The structure that contains the template body, with a minimum length of 1
  /// byte and a maximum length of 51,200 bytes.
  ///
  /// Conditional: You must specify only one of the following parameters:
  /// <code>TemplateBody</code> or <code>TemplateURL</code>—or set
  /// <code>UsePreviousTemplate</code> to true.
  ///
  /// Parameter [templateURL] :
  /// The URL of a file that contains the template body. The URL must point to a
  /// template (maximum size: 1 MB) that is located in an Amazon S3 bucket or a
  /// Systems Manager document. The location for an Amazon S3 bucket must start
  /// with <code>https://</code>. S3 static website URLs are not supported.
  ///
  /// Conditional: You must specify only one of the following parameters:
  /// <code>TemplateBody</code> or <code>TemplateURL</code>—or set
  /// <code>UsePreviousTemplate</code> to true.
  ///
  /// Parameter [usePreviousTemplate] :
  /// Use the existing template that's associated with the StackSet that you're
  /// updating.
  ///
  /// Conditional: You must specify only one of the following parameters:
  /// <code>TemplateBody</code> or <code>TemplateURL</code>—or set
  /// <code>UsePreviousTemplate</code> to true.
  Future<UpdateStackSetOutput> updateStackSet({
    required String stackSetName,
    List<String>? accounts,
    String? administrationRoleARN,
    AutoDeployment? autoDeployment,
    CallAs? callAs,
    List<Capability>? capabilities,
    DeploymentTargets? deploymentTargets,
    String? description,
    String? executionRoleName,
    ManagedExecution? managedExecution,
    String? operationId,
    StackSetOperationPreferences? operationPreferences,
    List<Parameter>? parameters,
    PermissionModels? permissionModel,
    List<String>? regions,
    List<Tag>? tags,
    String? templateBody,
    String? templateURL,
    bool? usePreviousTemplate,
  }) async {
    final $request = <String, String>{
      'StackSetName': stackSetName,
      if (accounts != null)
        if (accounts.isEmpty)
          'Accounts': ''
        else
          for (var i1 = 0; i1 < accounts.length; i1++)
            'Accounts.member.${i1 + 1}': accounts[i1],
      if (administrationRoleARN != null)
        'AdministrationRoleARN': administrationRoleARN,
      if (autoDeployment != null)
        for (var e1 in autoDeployment.toQueryMap().entries)
          'AutoDeployment.${e1.key}': e1.value,
      if (callAs != null) 'CallAs': callAs.value,
      if (capabilities != null)
        if (capabilities.isEmpty)
          'Capabilities': ''
        else
          for (var i1 = 0; i1 < capabilities.length; i1++)
            'Capabilities.member.${i1 + 1}': capabilities[i1].value,
      if (deploymentTargets != null)
        for (var e1 in deploymentTargets.toQueryMap().entries)
          'DeploymentTargets.${e1.key}': e1.value,
      if (description != null) 'Description': description,
      if (executionRoleName != null) 'ExecutionRoleName': executionRoleName,
      if (managedExecution != null)
        for (var e1 in managedExecution.toQueryMap().entries)
          'ManagedExecution.${e1.key}': e1.value,
      'OperationId': operationId ?? _s.generateIdempotencyToken(),
      if (operationPreferences != null)
        for (var e1 in operationPreferences.toQueryMap().entries)
          'OperationPreferences.${e1.key}': e1.value,
      if (parameters != null)
        if (parameters.isEmpty)
          'Parameters': ''
        else
          for (var i1 = 0; i1 < parameters.length; i1++)
            for (var e3 in parameters[i1].toQueryMap().entries)
              'Parameters.member.${i1 + 1}.${e3.key}': e3.value,
      if (permissionModel != null) 'PermissionModel': permissionModel.value,
      if (regions != null)
        if (regions.isEmpty)
          'Regions': ''
        else
          for (var i1 = 0; i1 < regions.length; i1++)
            'Regions.member.${i1 + 1}': regions[i1],
      if (tags != null)
        if (tags.isEmpty)
          'Tags': ''
        else
          for (var i1 = 0; i1 < tags.length; i1++)
            for (var e3 in tags[i1].toQueryMap().entries)
              'Tags.member.${i1 + 1}.${e3.key}': e3.value,
      if (templateBody != null) 'TemplateBody': templateBody,
      if (templateURL != null) 'TemplateURL': templateURL,
      if (usePreviousTemplate != null)
        'UsePreviousTemplate': usePreviousTemplate.toString(),
    };
    final $result = await _protocol.send(
      $request,
      action: 'UpdateStackSet',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'UpdateStackSetResult',
    );
    return UpdateStackSetOutput.fromXml($result);
  }

  /// Updates termination protection for the specified stack. If a user attempts
  /// to delete a stack with termination protection enabled, the operation fails
  /// and the stack remains unchanged. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-protect-stacks.html">Protect
  /// a CloudFormation stack from being deleted</a> in the <i>CloudFormation
  /// User Guide</i>.
  ///
  /// For <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-nested-stacks.html">nested
  /// stacks</a>, termination protection is set on the root stack and can't be
  /// changed directly on the nested stack.
  ///
  /// Parameter [enableTerminationProtection] :
  /// Whether to enable termination protection on the specified stack.
  ///
  /// Parameter [stackName] :
  /// The name or unique ID of the stack for which you want to set termination
  /// protection.
  Future<UpdateTerminationProtectionOutput> updateTerminationProtection({
    required bool enableTerminationProtection,
    required String stackName,
  }) async {
    final $request = <String, String>{
      'EnableTerminationProtection': enableTerminationProtection.toString(),
      'StackName': stackName,
    };
    final $result = await _protocol.send(
      $request,
      action: 'UpdateTerminationProtection',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'UpdateTerminationProtectionResult',
    );
    return UpdateTerminationProtectionOutput.fromXml($result);
  }

  /// Validates a specified template. CloudFormation first checks if the
  /// template is valid JSON. If it isn't, CloudFormation checks if the template
  /// is valid YAML. If both these checks fail, CloudFormation returns a
  /// template validation error.
  ///
  /// Parameter [templateBody] :
  /// Structure that contains the template body with a minimum length of 1 byte
  /// and a maximum length of 51,200 bytes.
  ///
  /// Conditional: You must pass <code>TemplateURL</code> or
  /// <code>TemplateBody</code>. If both are passed, only
  /// <code>TemplateBody</code> is used.
  ///
  /// Parameter [templateURL] :
  /// The URL of a file that contains the template body. The URL must point to a
  /// template (max size: 1 MB) that is located in an Amazon S3 bucket or a
  /// Systems Manager document. The location for an Amazon S3 bucket must start
  /// with <code>https://</code>.
  ///
  /// Conditional: You must pass <code>TemplateURL</code> or
  /// <code>TemplateBody</code>. If both are passed, only
  /// <code>TemplateBody</code> is used.
  Future<ValidateTemplateOutput> validateTemplate({
    String? templateBody,
    String? templateURL,
  }) async {
    final $request = <String, String>{
      if (templateBody != null) 'TemplateBody': templateBody,
      if (templateURL != null) 'TemplateURL': templateURL,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ValidateTemplate',
      version: '2010-05-15',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ValidateTemplateResult',
    );
    return ValidateTemplateOutput.fromXml($result);
  }
}

/// @nodoc
class ActivateOrganizationsAccessOutput {
  ActivateOrganizationsAccessOutput();
  factory ActivateOrganizationsAccessOutput.fromXml(
      // ignore: avoid_unused_constructor_parameters
      _s.XmlElement elem) {
    return ActivateOrganizationsAccessOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class ActivateTypeOutput {
  /// The Amazon Resource Name (ARN) of the activated extension in this account
  /// and Region.
  final String? arn;

  ActivateTypeOutput({
    this.arn,
  });
  factory ActivateTypeOutput.fromXml(_s.XmlElement elem) {
    return ActivateTypeOutput(
      arn: _s.extractXmlStringValue(elem, 'Arn'),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    return {
      if (arn != null) 'Arn': arn,
    };
  }
}

/// @nodoc
class BatchDescribeTypeConfigurationsOutput {
  /// A list of information concerning any errors generated during the setting of
  /// the specified configurations.
  final List<BatchDescribeTypeConfigurationsError>? errors;

  /// A list of any of the specified extension configurations from the
  /// CloudFormation registry.
  final List<TypeConfigurationDetails>? typeConfigurations;

  /// A list of any of the specified extension configurations that CloudFormation
  /// could not process for any reason.
  final List<TypeConfigurationIdentifier>? unprocessedTypeConfigurations;

  BatchDescribeTypeConfigurationsOutput({
    this.errors,
    this.typeConfigurations,
    this.unprocessedTypeConfigurations,
  });
  factory BatchDescribeTypeConfigurationsOutput.fromXml(_s.XmlElement elem) {
    return BatchDescribeTypeConfigurationsOutput(
      errors: _s.extractXmlChild(elem, 'Errors')?.let((elem) => elem
          .findElements('member')
          .map(BatchDescribeTypeConfigurationsError.fromXml)
          .toList()),
      typeConfigurations: _s.extractXmlChild(elem, 'TypeConfigurations')?.let(
          (elem) => elem
              .findElements('member')
              .map(TypeConfigurationDetails.fromXml)
              .toList()),
      unprocessedTypeConfigurations: _s
          .extractXmlChild(elem, 'UnprocessedTypeConfigurations')
          ?.let((elem) => elem
              .findElements('member')
              .map(TypeConfigurationIdentifier.fromXml)
              .toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final errors = this.errors;
    final typeConfigurations = this.typeConfigurations;
    final unprocessedTypeConfigurations = this.unprocessedTypeConfigurations;
    return {
      if (errors != null) 'Errors': errors,
      if (typeConfigurations != null) 'TypeConfigurations': typeConfigurations,
      if (unprocessedTypeConfigurations != null)
        'UnprocessedTypeConfigurations': unprocessedTypeConfigurations,
    };
  }
}

/// The output for a <a>ContinueUpdateRollback</a> operation.
///
/// @nodoc
class ContinueUpdateRollbackOutput {
  ContinueUpdateRollbackOutput();
  factory ContinueUpdateRollbackOutput.fromXml(
      // ignore: avoid_unused_constructor_parameters
      _s.XmlElement elem) {
    return ContinueUpdateRollbackOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// The output for the <a>CreateChangeSet</a> action.
///
/// @nodoc
class CreateChangeSetOutput {
  /// The Amazon Resource Name (ARN) of the change set.
  final String? id;

  /// The unique ID of the stack.
  final String? stackId;

  CreateChangeSetOutput({
    this.id,
    this.stackId,
  });
  factory CreateChangeSetOutput.fromXml(_s.XmlElement elem) {
    return CreateChangeSetOutput(
      id: _s.extractXmlStringValue(elem, 'Id'),
      stackId: _s.extractXmlStringValue(elem, 'StackId'),
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    final stackId = this.stackId;
    return {
      if (id != null) 'Id': id,
      if (stackId != null) 'StackId': stackId,
    };
  }
}

/// @nodoc
class CreateGeneratedTemplateOutput {
  /// The ID of the generated template.
  final String? generatedTemplateId;

  CreateGeneratedTemplateOutput({
    this.generatedTemplateId,
  });
  factory CreateGeneratedTemplateOutput.fromXml(_s.XmlElement elem) {
    return CreateGeneratedTemplateOutput(
      generatedTemplateId:
          _s.extractXmlStringValue(elem, 'GeneratedTemplateId'),
    );
  }

  Map<String, dynamic> toJson() {
    final generatedTemplateId = this.generatedTemplateId;
    return {
      if (generatedTemplateId != null)
        'GeneratedTemplateId': generatedTemplateId,
    };
  }
}

/// The output for a <a>CreateStack</a> action.
///
/// @nodoc
class CreateStackOutput {
  /// A unique identifier for this stack operation that can be used to track the
  /// operation's progress and events.
  final String? operationId;

  /// Unique identifier of the stack.
  final String? stackId;

  CreateStackOutput({
    this.operationId,
    this.stackId,
  });
  factory CreateStackOutput.fromXml(_s.XmlElement elem) {
    return CreateStackOutput(
      operationId: _s.extractXmlStringValue(elem, 'OperationId'),
      stackId: _s.extractXmlStringValue(elem, 'StackId'),
    );
  }

  Map<String, dynamic> toJson() {
    final operationId = this.operationId;
    final stackId = this.stackId;
    return {
      if (operationId != null) 'OperationId': operationId,
      if (stackId != null) 'StackId': stackId,
    };
  }
}

/// @nodoc
class CreateStackInstancesOutput {
  /// The unique identifier for this StackSet operation.
  final String? operationId;

  CreateStackInstancesOutput({
    this.operationId,
  });
  factory CreateStackInstancesOutput.fromXml(_s.XmlElement elem) {
    return CreateStackInstancesOutput(
      operationId: _s.extractXmlStringValue(elem, 'OperationId'),
    );
  }

  Map<String, dynamic> toJson() {
    final operationId = this.operationId;
    return {
      if (operationId != null) 'OperationId': operationId,
    };
  }
}

/// @nodoc
class CreateStackRefactorOutput {
  /// The ID associated with the stack refactor created from the
  /// <a>CreateStackRefactor</a> action.
  final String stackRefactorId;

  CreateStackRefactorOutput({
    required this.stackRefactorId,
  });
  factory CreateStackRefactorOutput.fromXml(_s.XmlElement elem) {
    return CreateStackRefactorOutput(
      stackRefactorId: _s.extractXmlStringValue(elem, 'StackRefactorId')!,
    );
  }

  Map<String, dynamic> toJson() {
    final stackRefactorId = this.stackRefactorId;
    return {
      'StackRefactorId': stackRefactorId,
    };
  }
}

/// @nodoc
class CreateStackSetOutput {
  /// The ID of the StackSet that you're creating.
  final String? stackSetId;

  CreateStackSetOutput({
    this.stackSetId,
  });
  factory CreateStackSetOutput.fromXml(_s.XmlElement elem) {
    return CreateStackSetOutput(
      stackSetId: _s.extractXmlStringValue(elem, 'StackSetId'),
    );
  }

  Map<String, dynamic> toJson() {
    final stackSetId = this.stackSetId;
    return {
      if (stackSetId != null) 'StackSetId': stackSetId,
    };
  }
}

/// @nodoc
class DeactivateOrganizationsAccessOutput {
  DeactivateOrganizationsAccessOutput();
  factory DeactivateOrganizationsAccessOutput.fromXml(
      // ignore: avoid_unused_constructor_parameters
      _s.XmlElement elem) {
    return DeactivateOrganizationsAccessOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeactivateTypeOutput {
  DeactivateTypeOutput();
  factory DeactivateTypeOutput.fromXml(
      // ignore: avoid_unused_constructor_parameters
      _s.XmlElement elem) {
    return DeactivateTypeOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// The output for the <a>DeleteChangeSet</a> action.
///
/// @nodoc
class DeleteChangeSetOutput {
  DeleteChangeSetOutput();
  factory DeleteChangeSetOutput.fromXml(
      // ignore: avoid_unused_constructor_parameters
      _s.XmlElement elem) {
    return DeleteChangeSetOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteStackInstancesOutput {
  /// The unique identifier for this StackSet operation.
  final String? operationId;

  DeleteStackInstancesOutput({
    this.operationId,
  });
  factory DeleteStackInstancesOutput.fromXml(_s.XmlElement elem) {
    return DeleteStackInstancesOutput(
      operationId: _s.extractXmlStringValue(elem, 'OperationId'),
    );
  }

  Map<String, dynamic> toJson() {
    final operationId = this.operationId;
    return {
      if (operationId != null) 'OperationId': operationId,
    };
  }
}

/// @nodoc
class DeleteStackSetOutput {
  DeleteStackSetOutput();
  factory DeleteStackSetOutput.fromXml(
      // ignore: avoid_unused_constructor_parameters
      _s.XmlElement elem) {
    return DeleteStackSetOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeregisterTypeOutput {
  DeregisterTypeOutput();
  factory DeregisterTypeOutput.fromXml(
      // ignore: avoid_unused_constructor_parameters
      _s.XmlElement elem) {
    return DeregisterTypeOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// The output for the <a>DescribeAccountLimits</a> action.
///
/// @nodoc
class DescribeAccountLimitsOutput {
  /// An account limit structure that contain a list of CloudFormation account
  /// limits and their values.
  final List<AccountLimit>? accountLimits;

  /// If the output exceeds 1 MB in size, a string that identifies the next page
  /// of limits. If no additional page exists, this value is null.
  final String? nextToken;

  DescribeAccountLimitsOutput({
    this.accountLimits,
    this.nextToken,
  });
  factory DescribeAccountLimitsOutput.fromXml(_s.XmlElement elem) {
    return DescribeAccountLimitsOutput(
      accountLimits: _s.extractXmlChild(elem, 'AccountLimits')?.let((elem) =>
          elem.findElements('member').map(AccountLimit.fromXml).toList()),
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
    );
  }

  Map<String, dynamic> toJson() {
    final accountLimits = this.accountLimits;
    final nextToken = this.nextToken;
    return {
      if (accountLimits != null) 'AccountLimits': accountLimits,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// The output for the <a>DescribeChangeSet</a> action.
///
/// @nodoc
class DescribeChangeSetOutput {
  /// If you execute the change set, the list of capabilities that were explicitly
  /// acknowledged when the change set was created.
  final List<Capability>? capabilities;

  /// The Amazon Resource Name (ARN) of the change set.
  final String? changeSetId;

  /// The name of the change set.
  final String? changeSetName;

  /// A list of <code>Change</code> structures that describes the resources
  /// CloudFormation changes if you execute the change set.
  final List<Change>? changes;

  /// The start time when the change set was created, in UTC.
  final DateTime? creationTime;

  /// The deployment configuration specified when the change set was created.
  final DeploymentConfig? deploymentConfig;

  /// The deployment mode specified when the change set was created. Valid value
  /// is <code>REVERT_DRIFT</code>. Only present for drift-aware change sets.
  final DeploymentMode? deploymentMode;

  /// Information about the change set.
  final String? description;

  /// If the change set execution status is <code>AVAILABLE</code>, you can
  /// execute the change set. If you can't execute the change set, the status
  /// indicates why. For example, a change set might be in an
  /// <code>UNAVAILABLE</code> state because CloudFormation is still creating it
  /// or in an <code>OBSOLETE</code> state because the stack was already updated.
  final ExecutionStatus? executionStatus;

  /// Indicates if the change set imports resources that already exist.
  /// <note>
  /// This parameter can only import resources that have <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-properties-name.html">custom
  /// names</a> in templates. To import resources that do not accept custom names,
  /// such as EC2 instances, use the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import.html">resource
  /// import</a> feature instead.
  /// </note>
  final bool? importExistingResources;

  /// Verifies if <code>IncludeNestedStacks</code> is set to <code>True</code>.
  final bool? includeNestedStacks;

  /// If the output exceeds 1 MB, a string that identifies the next page of
  /// changes. If there is no additional page, this value is null.
  final String? nextToken;

  /// The ARNs of the Amazon SNS topics that will be associated with the stack if
  /// you execute the change set.
  final List<String>? notificationARNs;

  /// Determines what action will be taken if stack creation fails. When this
  /// parameter is specified, the <code>DisableRollback</code> parameter to the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ExecuteChangeSet.html">ExecuteChangeSet</a>
  /// API operation must not be specified. This must be one of these values:
  ///
  /// <ul>
  /// <li>
  /// <code>DELETE</code> - Deletes the change set if the stack creation fails.
  /// This is only valid when the <code>ChangeSetType</code> parameter is set to
  /// <code>CREATE</code>. If the deletion of the stack fails, the status of the
  /// stack is <code>DELETE_FAILED</code>.
  /// </li>
  /// <li>
  /// <code>DO_NOTHING</code> - if the stack creation fails, do nothing. This is
  /// equivalent to specifying <code>true</code> for the
  /// <code>DisableRollback</code> parameter to the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ExecuteChangeSet.html">ExecuteChangeSet</a>
  /// API operation.
  /// </li>
  /// <li>
  /// <code>ROLLBACK</code> - if the stack creation fails, roll back the stack.
  /// This is equivalent to specifying <code>false</code> for the
  /// <code>DisableRollback</code> parameter to the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ExecuteChangeSet.html">ExecuteChangeSet</a>
  /// API operation.
  /// </li>
  /// </ul>
  final OnStackFailure? onStackFailure;

  /// A list of <code>Parameter</code> structures that describes the input
  /// parameters and their values used to create the change set. For more
  /// information, see the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_Parameter.html">Parameter</a>
  /// data type.
  final List<Parameter>? parameters;

  /// Specifies the change set ID of the parent change set in the current nested
  /// change set hierarchy.
  final String? parentChangeSetId;

  /// The rollback triggers for CloudFormation to monitor during stack creation
  /// and updating operations, and for the specified monitoring period afterwards.
  final RollbackConfiguration? rollbackConfiguration;

  /// Specifies the change set ID of the root change set in the current nested
  /// change set hierarchy.
  final String? rootChangeSetId;

  /// The drift status of the stack when the change set was created. Valid values:
  ///
  /// <ul>
  /// <li>
  /// <code>DRIFTED</code> – The stack has drifted from its last deployment.
  /// </li>
  /// <li>
  /// <code>IN_SYNC</code> – The stack is in sync with its last deployment.
  /// </li>
  /// <li>
  /// <code>NOT_CHECKED</code> – CloudFormation doesn’t currently return this
  /// value.
  /// </li>
  /// <li>
  /// <code>UNKNOWN</code> – The drift status could not be determined.
  /// </li>
  /// </ul>
  /// Only present for drift-aware change sets.
  final StackDriftStatus? stackDriftStatus;

  /// The Amazon Resource Name (ARN) of the stack that's associated with the
  /// change set.
  final String? stackId;

  /// The name of the stack that's associated with the change set.
  final String? stackName;

  /// The current status of the change set, such as <code>CREATE_PENDING</code>,
  /// <code>CREATE_COMPLETE</code>, or <code>FAILED</code>.
  final ChangeSetStatus? status;

  /// A description of the change set's status. For example, if your attempt to
  /// create a change set failed, CloudFormation shows the error message.
  final String? statusReason;

  /// If you execute the change set, the tags that will be associated with the
  /// stack.
  final List<Tag>? tags;

  DescribeChangeSetOutput({
    this.capabilities,
    this.changeSetId,
    this.changeSetName,
    this.changes,
    this.creationTime,
    this.deploymentConfig,
    this.deploymentMode,
    this.description,
    this.executionStatus,
    this.importExistingResources,
    this.includeNestedStacks,
    this.nextToken,
    this.notificationARNs,
    this.onStackFailure,
    this.parameters,
    this.parentChangeSetId,
    this.rollbackConfiguration,
    this.rootChangeSetId,
    this.stackDriftStatus,
    this.stackId,
    this.stackName,
    this.status,
    this.statusReason,
    this.tags,
  });
  factory DescribeChangeSetOutput.fromXml(_s.XmlElement elem) {
    return DescribeChangeSetOutput(
      capabilities: _s.extractXmlChild(elem, 'Capabilities')?.let((elem) => _s
          .extractXmlStringListValues(elem, 'member')
          .map(Capability.fromString)
          .toList()),
      changeSetId: _s.extractXmlStringValue(elem, 'ChangeSetId'),
      changeSetName: _s.extractXmlStringValue(elem, 'ChangeSetName'),
      changes: _s.extractXmlChild(elem, 'Changes')?.let(
          (elem) => elem.findElements('member').map(Change.fromXml).toList()),
      creationTime: _s.extractXmlDateTimeValue(elem, 'CreationTime'),
      deploymentConfig: _s
          .extractXmlChild(elem, 'DeploymentConfig')
          ?.let(DeploymentConfig.fromXml),
      deploymentMode: _s
          .extractXmlStringValue(elem, 'DeploymentMode')
          ?.let(DeploymentMode.fromString),
      description: _s.extractXmlStringValue(elem, 'Description'),
      executionStatus: _s
          .extractXmlStringValue(elem, 'ExecutionStatus')
          ?.let(ExecutionStatus.fromString),
      importExistingResources:
          _s.extractXmlBoolValue(elem, 'ImportExistingResources'),
      includeNestedStacks: _s.extractXmlBoolValue(elem, 'IncludeNestedStacks'),
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      notificationARNs: _s
          .extractXmlChild(elem, 'NotificationARNs')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
      onStackFailure: _s
          .extractXmlStringValue(elem, 'OnStackFailure')
          ?.let(OnStackFailure.fromString),
      parameters: _s.extractXmlChild(elem, 'Parameters')?.let((elem) =>
          elem.findElements('member').map(Parameter.fromXml).toList()),
      parentChangeSetId: _s.extractXmlStringValue(elem, 'ParentChangeSetId'),
      rollbackConfiguration: _s
          .extractXmlChild(elem, 'RollbackConfiguration')
          ?.let(RollbackConfiguration.fromXml),
      rootChangeSetId: _s.extractXmlStringValue(elem, 'RootChangeSetId'),
      stackDriftStatus: _s
          .extractXmlStringValue(elem, 'StackDriftStatus')
          ?.let(StackDriftStatus.fromString),
      stackId: _s.extractXmlStringValue(elem, 'StackId'),
      stackName: _s.extractXmlStringValue(elem, 'StackName'),
      status: _s
          .extractXmlStringValue(elem, 'Status')
          ?.let(ChangeSetStatus.fromString),
      statusReason: _s.extractXmlStringValue(elem, 'StatusReason'),
      tags: _s.extractXmlChild(elem, 'Tags')?.let(
          (elem) => elem.findElements('member').map(Tag.fromXml).toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final capabilities = this.capabilities;
    final changeSetId = this.changeSetId;
    final changeSetName = this.changeSetName;
    final changes = this.changes;
    final creationTime = this.creationTime;
    final deploymentConfig = this.deploymentConfig;
    final deploymentMode = this.deploymentMode;
    final description = this.description;
    final executionStatus = this.executionStatus;
    final importExistingResources = this.importExistingResources;
    final includeNestedStacks = this.includeNestedStacks;
    final nextToken = this.nextToken;
    final notificationARNs = this.notificationARNs;
    final onStackFailure = this.onStackFailure;
    final parameters = this.parameters;
    final parentChangeSetId = this.parentChangeSetId;
    final rollbackConfiguration = this.rollbackConfiguration;
    final rootChangeSetId = this.rootChangeSetId;
    final stackDriftStatus = this.stackDriftStatus;
    final stackId = this.stackId;
    final stackName = this.stackName;
    final status = this.status;
    final statusReason = this.statusReason;
    final tags = this.tags;
    return {
      if (capabilities != null)
        'Capabilities': capabilities.map((e) => e.value).toList(),
      if (changeSetId != null) 'ChangeSetId': changeSetId,
      if (changeSetName != null) 'ChangeSetName': changeSetName,
      if (changes != null) 'Changes': changes,
      if (creationTime != null) 'CreationTime': iso8601ToJson(creationTime),
      if (deploymentConfig != null) 'DeploymentConfig': deploymentConfig,
      if (deploymentMode != null) 'DeploymentMode': deploymentMode.value,
      if (description != null) 'Description': description,
      if (executionStatus != null) 'ExecutionStatus': executionStatus.value,
      if (importExistingResources != null)
        'ImportExistingResources': importExistingResources,
      if (includeNestedStacks != null)
        'IncludeNestedStacks': includeNestedStacks,
      if (nextToken != null) 'NextToken': nextToken,
      if (notificationARNs != null) 'NotificationARNs': notificationARNs,
      if (onStackFailure != null) 'OnStackFailure': onStackFailure.value,
      if (parameters != null) 'Parameters': parameters,
      if (parentChangeSetId != null) 'ParentChangeSetId': parentChangeSetId,
      if (rollbackConfiguration != null)
        'RollbackConfiguration': rollbackConfiguration,
      if (rootChangeSetId != null) 'RootChangeSetId': rootChangeSetId,
      if (stackDriftStatus != null) 'StackDriftStatus': stackDriftStatus.value,
      if (stackId != null) 'StackId': stackId,
      if (stackName != null) 'StackName': stackName,
      if (status != null) 'Status': status.value,
      if (statusReason != null) 'StatusReason': statusReason,
      if (tags != null) 'Tags': tags,
    };
  }
}

/// @nodoc
class DescribeChangeSetHooksOutput {
  /// The change set identifier (stack ID).
  final String? changeSetId;

  /// The change set name.
  final String? changeSetName;

  /// List of Hook objects.
  final List<ChangeSetHook>? hooks;

  /// Pagination token, <code>null</code> or empty if no more results.
  final String? nextToken;

  /// The stack identifier (stack ID).
  final String? stackId;

  /// The stack name.
  final String? stackName;

  /// Provides the status of the change set Hook.
  final ChangeSetHooksStatus? status;

  DescribeChangeSetHooksOutput({
    this.changeSetId,
    this.changeSetName,
    this.hooks,
    this.nextToken,
    this.stackId,
    this.stackName,
    this.status,
  });
  factory DescribeChangeSetHooksOutput.fromXml(_s.XmlElement elem) {
    return DescribeChangeSetHooksOutput(
      changeSetId: _s.extractXmlStringValue(elem, 'ChangeSetId'),
      changeSetName: _s.extractXmlStringValue(elem, 'ChangeSetName'),
      hooks: _s.extractXmlChild(elem, 'Hooks')?.let((elem) =>
          elem.findElements('member').map(ChangeSetHook.fromXml).toList()),
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      stackId: _s.extractXmlStringValue(elem, 'StackId'),
      stackName: _s.extractXmlStringValue(elem, 'StackName'),
      status: _s
          .extractXmlStringValue(elem, 'Status')
          ?.let(ChangeSetHooksStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final changeSetId = this.changeSetId;
    final changeSetName = this.changeSetName;
    final hooks = this.hooks;
    final nextToken = this.nextToken;
    final stackId = this.stackId;
    final stackName = this.stackName;
    final status = this.status;
    return {
      if (changeSetId != null) 'ChangeSetId': changeSetId,
      if (changeSetName != null) 'ChangeSetName': changeSetName,
      if (hooks != null) 'Hooks': hooks,
      if (nextToken != null) 'NextToken': nextToken,
      if (stackId != null) 'StackId': stackId,
      if (stackName != null) 'StackName': stackName,
      if (status != null) 'Status': status.value,
    };
  }
}

/// @nodoc
class DescribeEventsOutput {
  /// If the request doesn't return all the remaining results,
  /// <code>NextToken</code> is set to a token. To retrieve the next set of
  /// results, call <code>DescribeEvents</code> again and assign that token to the
  /// request object's <code>NextToken</code> parameter. If the request returns
  /// all results, <code>NextToken</code> is set to <code>null</code>.
  final String? nextToken;

  /// A list of operation events that match the specified criteria.
  final List<OperationEvent>? operationEvents;

  DescribeEventsOutput({
    this.nextToken,
    this.operationEvents,
  });
  factory DescribeEventsOutput.fromXml(_s.XmlElement elem) {
    return DescribeEventsOutput(
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      operationEvents: _s.extractXmlChild(elem, 'OperationEvents')?.let(
          (elem) =>
              elem.findElements('member').map(OperationEvent.fromXml).toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final operationEvents = this.operationEvents;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (operationEvents != null) 'OperationEvents': operationEvents,
    };
  }
}

/// @nodoc
class DescribeGeneratedTemplateOutput {
  /// The time the generated template was created.
  final DateTime? creationTime;

  /// The Amazon Resource Name (ARN) of the generated template. The format is
  /// <code>arn:${Partition}:cloudformation:${Region}:${Account}:generatedtemplate/${Id}</code>.
  /// For example,
  /// <code>arn:aws:cloudformation:<i>us-east-1</i>:<i>123456789012</i>:generatedtemplate/<i>2e8465c1-9a80-43ea-a3a3-4f2d692fe6dc</i>
  /// </code>.
  final String? generatedTemplateId;

  /// The name of the generated template.
  final String? generatedTemplateName;

  /// The time the generated template was last updated.
  final DateTime? lastUpdatedTime;

  /// An object describing the progress of the template generation.
  final TemplateProgress? progress;

  /// A list of objects describing the details of the resources in the template
  /// generation.
  final List<ResourceDetail>? resources;

  /// The stack ARN of the base stack if a base stack was provided when generating
  /// the template.
  final String? stackId;

  /// The status of the template generation. Supported values are:
  ///
  /// <ul>
  /// <li>
  /// <code>CreatePending</code> - the creation of the template is pending.
  /// </li>
  /// <li>
  /// <code>CreateInProgress</code> - the creation of the template is in progress.
  /// </li>
  /// <li>
  /// <code>DeletePending</code> - the deletion of the template is pending.
  /// </li>
  /// <li>
  /// <code>DeleteInProgress</code> - the deletion of the template is in progress.
  /// </li>
  /// <li>
  /// <code>UpdatePending</code> - the update of the template is pending.
  /// </li>
  /// <li>
  /// <code>UpdateInProgress</code> - the update of the template is in progress.
  /// </li>
  /// <li>
  /// <code>Failed</code> - the template operation failed.
  /// </li>
  /// <li>
  /// <code>Complete</code> - the template operation is complete.
  /// </li>
  /// </ul>
  final GeneratedTemplateStatus? status;

  /// The reason for the current template generation status. This will provide
  /// more details if a failure happened.
  final String? statusReason;

  /// The configuration details of the generated template, including the
  /// <code>DeletionPolicy</code> and <code>UpdateReplacePolicy</code>.
  final TemplateConfiguration? templateConfiguration;

  /// The number of warnings generated for this template. The warnings are found
  /// in the details of each of the resources in the template.
  final int? totalWarnings;

  DescribeGeneratedTemplateOutput({
    this.creationTime,
    this.generatedTemplateId,
    this.generatedTemplateName,
    this.lastUpdatedTime,
    this.progress,
    this.resources,
    this.stackId,
    this.status,
    this.statusReason,
    this.templateConfiguration,
    this.totalWarnings,
  });
  factory DescribeGeneratedTemplateOutput.fromXml(_s.XmlElement elem) {
    return DescribeGeneratedTemplateOutput(
      creationTime: _s.extractXmlDateTimeValue(elem, 'CreationTime'),
      generatedTemplateId:
          _s.extractXmlStringValue(elem, 'GeneratedTemplateId'),
      generatedTemplateName:
          _s.extractXmlStringValue(elem, 'GeneratedTemplateName'),
      lastUpdatedTime: _s.extractXmlDateTimeValue(elem, 'LastUpdatedTime'),
      progress:
          _s.extractXmlChild(elem, 'Progress')?.let(TemplateProgress.fromXml),
      resources: _s.extractXmlChild(elem, 'Resources')?.let((elem) =>
          elem.findElements('member').map(ResourceDetail.fromXml).toList()),
      stackId: _s.extractXmlStringValue(elem, 'StackId'),
      status: _s
          .extractXmlStringValue(elem, 'Status')
          ?.let(GeneratedTemplateStatus.fromString),
      statusReason: _s.extractXmlStringValue(elem, 'StatusReason'),
      templateConfiguration: _s
          .extractXmlChild(elem, 'TemplateConfiguration')
          ?.let(TemplateConfiguration.fromXml),
      totalWarnings: _s.extractXmlIntValue(elem, 'TotalWarnings'),
    );
  }

  Map<String, dynamic> toJson() {
    final creationTime = this.creationTime;
    final generatedTemplateId = this.generatedTemplateId;
    final generatedTemplateName = this.generatedTemplateName;
    final lastUpdatedTime = this.lastUpdatedTime;
    final progress = this.progress;
    final resources = this.resources;
    final stackId = this.stackId;
    final status = this.status;
    final statusReason = this.statusReason;
    final templateConfiguration = this.templateConfiguration;
    final totalWarnings = this.totalWarnings;
    return {
      if (creationTime != null) 'CreationTime': iso8601ToJson(creationTime),
      if (generatedTemplateId != null)
        'GeneratedTemplateId': generatedTemplateId,
      if (generatedTemplateName != null)
        'GeneratedTemplateName': generatedTemplateName,
      if (lastUpdatedTime != null)
        'LastUpdatedTime': iso8601ToJson(lastUpdatedTime),
      if (progress != null) 'Progress': progress,
      if (resources != null) 'Resources': resources,
      if (stackId != null) 'StackId': stackId,
      if (status != null) 'Status': status.value,
      if (statusReason != null) 'StatusReason': statusReason,
      if (templateConfiguration != null)
        'TemplateConfiguration': templateConfiguration,
      if (totalWarnings != null) 'TotalWarnings': totalWarnings,
    };
  }
}

/// @nodoc
class DescribeOrganizationsAccessOutput {
  /// Presents the status of the <code>OrganizationAccess</code>.
  final OrganizationStatus? status;

  DescribeOrganizationsAccessOutput({
    this.status,
  });
  factory DescribeOrganizationsAccessOutput.fromXml(_s.XmlElement elem) {
    return DescribeOrganizationsAccessOutput(
      status: _s
          .extractXmlStringValue(elem, 'Status')
          ?.let(OrganizationStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    return {
      if (status != null) 'Status': status.value,
    };
  }
}

/// @nodoc
class DescribePublisherOutput {
  /// The type of account used as the identity provider when registering this
  /// publisher with CloudFormation.
  final IdentityProvider? identityProvider;

  /// The ID of the extension publisher.
  final String? publisherId;

  /// The URL to the publisher's profile with the identity provider.
  final String? publisherProfile;

  /// Whether the publisher is verified. Currently, all registered publishers are
  /// verified.
  final PublisherStatus? publisherStatus;

  DescribePublisherOutput({
    this.identityProvider,
    this.publisherId,
    this.publisherProfile,
    this.publisherStatus,
  });
  factory DescribePublisherOutput.fromXml(_s.XmlElement elem) {
    return DescribePublisherOutput(
      identityProvider: _s
          .extractXmlStringValue(elem, 'IdentityProvider')
          ?.let(IdentityProvider.fromString),
      publisherId: _s.extractXmlStringValue(elem, 'PublisherId'),
      publisherProfile: _s.extractXmlStringValue(elem, 'PublisherProfile'),
      publisherStatus: _s
          .extractXmlStringValue(elem, 'PublisherStatus')
          ?.let(PublisherStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final identityProvider = this.identityProvider;
    final publisherId = this.publisherId;
    final publisherProfile = this.publisherProfile;
    final publisherStatus = this.publisherStatus;
    return {
      if (identityProvider != null) 'IdentityProvider': identityProvider.value,
      if (publisherId != null) 'PublisherId': publisherId,
      if (publisherProfile != null) 'PublisherProfile': publisherProfile,
      if (publisherStatus != null) 'PublisherStatus': publisherStatus.value,
    };
  }
}

/// @nodoc
class DescribeResourceScanOutput {
  /// The time that the resource scan was finished.
  final DateTime? endTime;

  /// The percentage of the resource scan that has been completed.
  final double? percentageCompleted;

  /// The Amazon Resource Name (ARN) of the resource scan. The format is
  /// <code>arn:${Partition}:cloudformation:${Region}:${Account}:resourceScan/${Id}</code>.
  /// An example is
  /// <code>arn:aws:cloudformation:<i>us-east-1</i>:<i>123456789012</i>:resourceScan/<i>f5b490f7-7ed4-428a-aa06-31ff25db0772</i>
  /// </code>.
  final String? resourceScanId;

  /// The list of resource types for the specified scan. Resource types are only
  /// available for scans with a <code>Status</code> set to <code>COMPLETE</code>
  /// or <code>FAILED </code>.
  final List<String>? resourceTypes;

  /// The number of resources that were read. This is only available for scans
  /// with a <code>Status</code> set to <code>COMPLETE</code>,
  /// <code>EXPIRED</code>, or <code>FAILED</code>.
  /// <note>
  /// This field may be 0 if the resource scan failed with a
  /// <code>ResourceScanLimitExceededException</code>.
  /// </note>
  final int? resourcesRead;

  /// The number of resources that were listed. This is only available for scans
  /// with a <code>Status</code> set to <code>COMPLETE</code>,
  /// <code>EXPIRED</code>, or <code>FAILED </code>.
  final int? resourcesScanned;

  /// The scan filters that were used.
  final List<ScanFilter>? scanFilters;

  /// The time that the resource scan was started.
  final DateTime? startTime;

  /// Status of the resource scan.
  /// <dl> <dt> IN_PROGRESS </dt> <dd>
  /// The resource scan is still in progress.
  /// </dd> <dt> COMPLETE </dt> <dd>
  /// The resource scan is complete.
  /// </dd> <dt> EXPIRED </dt> <dd>
  /// The resource scan has expired.
  /// </dd> <dt> FAILED </dt> <dd>
  /// The resource scan has failed.
  /// </dd> </dl>
  final ResourceScanStatus? status;

  /// The reason for the resource scan status, providing more information if a
  /// failure happened.
  final String? statusReason;

  DescribeResourceScanOutput({
    this.endTime,
    this.percentageCompleted,
    this.resourceScanId,
    this.resourceTypes,
    this.resourcesRead,
    this.resourcesScanned,
    this.scanFilters,
    this.startTime,
    this.status,
    this.statusReason,
  });
  factory DescribeResourceScanOutput.fromXml(_s.XmlElement elem) {
    return DescribeResourceScanOutput(
      endTime: _s.extractXmlDateTimeValue(elem, 'EndTime'),
      percentageCompleted:
          _s.extractXmlDoubleValue(elem, 'PercentageCompleted'),
      resourceScanId: _s.extractXmlStringValue(elem, 'ResourceScanId'),
      resourceTypes: _s
          .extractXmlChild(elem, 'ResourceTypes')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
      resourcesRead: _s.extractXmlIntValue(elem, 'ResourcesRead'),
      resourcesScanned: _s.extractXmlIntValue(elem, 'ResourcesScanned'),
      scanFilters: _s.extractXmlChild(elem, 'ScanFilters')?.let((elem) =>
          elem.findElements('member').map(ScanFilter.fromXml).toList()),
      startTime: _s.extractXmlDateTimeValue(elem, 'StartTime'),
      status: _s
          .extractXmlStringValue(elem, 'Status')
          ?.let(ResourceScanStatus.fromString),
      statusReason: _s.extractXmlStringValue(elem, 'StatusReason'),
    );
  }

  Map<String, dynamic> toJson() {
    final endTime = this.endTime;
    final percentageCompleted = this.percentageCompleted;
    final resourceScanId = this.resourceScanId;
    final resourceTypes = this.resourceTypes;
    final resourcesRead = this.resourcesRead;
    final resourcesScanned = this.resourcesScanned;
    final scanFilters = this.scanFilters;
    final startTime = this.startTime;
    final status = this.status;
    final statusReason = this.statusReason;
    return {
      if (endTime != null) 'EndTime': iso8601ToJson(endTime),
      if (percentageCompleted != null)
        'PercentageCompleted': _s.encodeJsonDouble(percentageCompleted),
      if (resourceScanId != null) 'ResourceScanId': resourceScanId,
      if (resourceTypes != null) 'ResourceTypes': resourceTypes,
      if (resourcesRead != null) 'ResourcesRead': resourcesRead,
      if (resourcesScanned != null) 'ResourcesScanned': resourcesScanned,
      if (scanFilters != null) 'ScanFilters': scanFilters,
      if (startTime != null) 'StartTime': iso8601ToJson(startTime),
      if (status != null) 'Status': status.value,
      if (statusReason != null) 'StatusReason': statusReason,
    };
  }
}

/// @nodoc
class DescribeStackDriftDetectionStatusOutput {
  /// The status of the stack drift detection operation.
  ///
  /// <ul>
  /// <li>
  /// <code>DETECTION_COMPLETE</code>: The stack drift detection operation has
  /// successfully completed for all resources in the stack that support drift
  /// detection. (Resources that don't currently support stack detection remain
  /// unchecked.)
  ///
  /// If you specified logical resource IDs for CloudFormation to use as a filter
  /// for the stack drift detection operation, only the resources with those
  /// logical IDs are checked for drift.
  /// </li>
  /// <li>
  /// <code>DETECTION_FAILED</code>: The stack drift detection operation has
  /// failed for at least one resource in the stack. Results will be available for
  /// resources on which CloudFormation successfully completed drift detection.
  /// </li>
  /// <li>
  /// <code>DETECTION_IN_PROGRESS</code>: The stack drift detection operation is
  /// currently in progress.
  /// </li>
  /// </ul>
  final StackDriftDetectionStatus detectionStatus;

  /// The ID of the drift detection results of this operation.
  ///
  /// CloudFormation generates new results, with a new drift detection ID, each
  /// time this operation is run. However, the number of reports CloudFormation
  /// retains for any given stack, and for how long, may vary.
  final String stackDriftDetectionId;

  /// The ID of the stack.
  final String stackId;

  /// Time at which the stack drift detection operation was initiated.
  final DateTime timestamp;

  /// The reason the stack drift detection operation has its current status.
  final String? detectionStatusReason;

  /// Total number of stack resources that have drifted. This is NULL until the
  /// drift detection operation reaches a status of
  /// <code>DETECTION_COMPLETE</code>. This value will be 0 for stacks whose drift
  /// status is <code>IN_SYNC</code>.
  final int? driftedStackResourceCount;

  /// Status of the stack's actual configuration compared to its expected
  /// configuration.
  ///
  /// <ul>
  /// <li>
  /// <code>DRIFTED</code>: The stack differs from its expected template
  /// configuration. A stack is considered to have drifted if one or more of its
  /// resources have drifted.
  /// </li>
  /// <li>
  /// <code>NOT_CHECKED</code>: CloudFormation hasn't checked if the stack differs
  /// from its expected template configuration.
  /// </li>
  /// <li>
  /// <code>IN_SYNC</code>: The stack's actual configuration matches its expected
  /// template configuration.
  /// </li>
  /// <li>
  /// <code>UNKNOWN</code>: CloudFormation could not run drift detection for a
  /// resource in the stack. See the <code>DetectionStatusReason</code> for
  /// details.
  /// </li>
  /// </ul>
  final StackDriftStatus? stackDriftStatus;

  DescribeStackDriftDetectionStatusOutput({
    required this.detectionStatus,
    required this.stackDriftDetectionId,
    required this.stackId,
    required this.timestamp,
    this.detectionStatusReason,
    this.driftedStackResourceCount,
    this.stackDriftStatus,
  });
  factory DescribeStackDriftDetectionStatusOutput.fromXml(_s.XmlElement elem) {
    return DescribeStackDriftDetectionStatusOutput(
      detectionStatus: _s
          .extractXmlStringValue(elem, 'DetectionStatus')!
          .let(StackDriftDetectionStatus.fromString),
      stackDriftDetectionId:
          _s.extractXmlStringValue(elem, 'StackDriftDetectionId')!,
      stackId: _s.extractXmlStringValue(elem, 'StackId')!,
      timestamp: _s.extractXmlDateTimeValue(elem, 'Timestamp')!,
      detectionStatusReason:
          _s.extractXmlStringValue(elem, 'DetectionStatusReason'),
      driftedStackResourceCount:
          _s.extractXmlIntValue(elem, 'DriftedStackResourceCount'),
      stackDriftStatus: _s
          .extractXmlStringValue(elem, 'StackDriftStatus')
          ?.let(StackDriftStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final detectionStatus = this.detectionStatus;
    final stackDriftDetectionId = this.stackDriftDetectionId;
    final stackId = this.stackId;
    final timestamp = this.timestamp;
    final detectionStatusReason = this.detectionStatusReason;
    final driftedStackResourceCount = this.driftedStackResourceCount;
    final stackDriftStatus = this.stackDriftStatus;
    return {
      'DetectionStatus': detectionStatus.value,
      'StackDriftDetectionId': stackDriftDetectionId,
      'StackId': stackId,
      'Timestamp': iso8601ToJson(timestamp),
      if (detectionStatusReason != null)
        'DetectionStatusReason': detectionStatusReason,
      if (driftedStackResourceCount != null)
        'DriftedStackResourceCount': driftedStackResourceCount,
      if (stackDriftStatus != null) 'StackDriftStatus': stackDriftStatus.value,
    };
  }
}

/// The output for a <a>DescribeStackEvents</a> action.
///
/// @nodoc
class DescribeStackEventsOutput {
  /// If the output exceeds 1 MB in size, a string that identifies the next page
  /// of events. If no additional page exists, this value is null.
  final String? nextToken;

  /// A list of <code>StackEvents</code> structures.
  final List<StackEvent>? stackEvents;

  DescribeStackEventsOutput({
    this.nextToken,
    this.stackEvents,
  });
  factory DescribeStackEventsOutput.fromXml(_s.XmlElement elem) {
    return DescribeStackEventsOutput(
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      stackEvents: _s.extractXmlChild(elem, 'StackEvents')?.let((elem) =>
          elem.findElements('member').map(StackEvent.fromXml).toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final stackEvents = this.stackEvents;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (stackEvents != null) 'StackEvents': stackEvents,
    };
  }
}

/// @nodoc
class DescribeStackInstanceOutput {
  /// The stack instance that matches the specified request parameters.
  final StackInstance? stackInstance;

  DescribeStackInstanceOutput({
    this.stackInstance,
  });
  factory DescribeStackInstanceOutput.fromXml(_s.XmlElement elem) {
    return DescribeStackInstanceOutput(
      stackInstance:
          _s.extractXmlChild(elem, 'StackInstance')?.let(StackInstance.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final stackInstance = this.stackInstance;
    return {
      if (stackInstance != null) 'StackInstance': stackInstance,
    };
  }
}

/// @nodoc
class DescribeStackRefactorOutput {
  /// A description to help you identify the refactor.
  final String? description;

  /// The stack refactor execution operation status that's provided after calling
  /// the <a>ExecuteStackRefactor</a> action.
  final StackRefactorExecutionStatus? executionStatus;

  /// A detailed explanation for the stack refactor <code>ExecutionStatus</code>.
  final String? executionStatusReason;

  /// The unique ID for each stack.
  final List<String>? stackIds;

  /// The ID associated with the stack refactor created from the
  /// <a>CreateStackRefactor</a> action.
  final String? stackRefactorId;

  /// The stack refactor operation status that's provided after calling the
  /// <a>CreateStackRefactor</a> action.
  final StackRefactorStatus? status;

  /// A detailed explanation for the stack refactor operation <code>Status</code>.
  final String? statusReason;

  DescribeStackRefactorOutput({
    this.description,
    this.executionStatus,
    this.executionStatusReason,
    this.stackIds,
    this.stackRefactorId,
    this.status,
    this.statusReason,
  });
  factory DescribeStackRefactorOutput.fromXml(_s.XmlElement elem) {
    return DescribeStackRefactorOutput(
      description: _s.extractXmlStringValue(elem, 'Description'),
      executionStatus: _s
          .extractXmlStringValue(elem, 'ExecutionStatus')
          ?.let(StackRefactorExecutionStatus.fromString),
      executionStatusReason:
          _s.extractXmlStringValue(elem, 'ExecutionStatusReason'),
      stackIds: _s
          .extractXmlChild(elem, 'StackIds')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
      stackRefactorId: _s.extractXmlStringValue(elem, 'StackRefactorId'),
      status: _s
          .extractXmlStringValue(elem, 'Status')
          ?.let(StackRefactorStatus.fromString),
      statusReason: _s.extractXmlStringValue(elem, 'StatusReason'),
    );
  }

  Map<String, dynamic> toJson() {
    final description = this.description;
    final executionStatus = this.executionStatus;
    final executionStatusReason = this.executionStatusReason;
    final stackIds = this.stackIds;
    final stackRefactorId = this.stackRefactorId;
    final status = this.status;
    final statusReason = this.statusReason;
    return {
      if (description != null) 'Description': description,
      if (executionStatus != null) 'ExecutionStatus': executionStatus.value,
      if (executionStatusReason != null)
        'ExecutionStatusReason': executionStatusReason,
      if (stackIds != null) 'StackIds': stackIds,
      if (stackRefactorId != null) 'StackRefactorId': stackRefactorId,
      if (status != null) 'Status': status.value,
      if (statusReason != null) 'StatusReason': statusReason,
    };
  }
}

/// The output for a <a>DescribeStackResource</a> action.
///
/// @nodoc
class DescribeStackResourceOutput {
  /// A <code>StackResourceDetail</code> structure that contains the description
  /// of the specified resource in the specified stack.
  final StackResourceDetail? stackResourceDetail;

  DescribeStackResourceOutput({
    this.stackResourceDetail,
  });
  factory DescribeStackResourceOutput.fromXml(_s.XmlElement elem) {
    return DescribeStackResourceOutput(
      stackResourceDetail: _s
          .extractXmlChild(elem, 'StackResourceDetail')
          ?.let(StackResourceDetail.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final stackResourceDetail = this.stackResourceDetail;
    return {
      if (stackResourceDetail != null)
        'StackResourceDetail': stackResourceDetail,
    };
  }
}

/// @nodoc
class DescribeStackResourceDriftsOutput {
  /// Drift information for the resources that have been checked for drift in the
  /// specified stack. This includes actual and expected configuration values for
  /// resources where CloudFormation detects drift.
  ///
  /// For a given stack, there will be one <code>StackResourceDrift</code> for
  /// each stack resource that has been checked for drift. Resources that haven't
  /// yet been checked for drift aren't included. Resources that do not currently
  /// support drift detection aren't checked, and so not included. For a list of
  /// resources that support drift detection, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html">Resource
  /// type support for imports and drift detection</a>.
  final List<StackResourceDrift> stackResourceDrifts;

  /// If the request doesn't return all the remaining results,
  /// <code>NextToken</code> is set to a token. To retrieve the next set of
  /// results, call <code>DescribeStackResourceDrifts</code> again and assign that
  /// token to the request object's <code>NextToken</code> parameter. If the
  /// request returns all results, <code>NextToken</code> is set to
  /// <code>null</code>.
  final String? nextToken;

  DescribeStackResourceDriftsOutput({
    required this.stackResourceDrifts,
    this.nextToken,
  });
  factory DescribeStackResourceDriftsOutput.fromXml(_s.XmlElement elem) {
    return DescribeStackResourceDriftsOutput(
      stackResourceDrifts: _s
          .extractXmlChild(elem, 'StackResourceDrifts')!
          .findElements('member')
          .map(StackResourceDrift.fromXml)
          .toList(),
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
    );
  }

  Map<String, dynamic> toJson() {
    final stackResourceDrifts = this.stackResourceDrifts;
    final nextToken = this.nextToken;
    return {
      'StackResourceDrifts': stackResourceDrifts,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// The output for a <a>DescribeStackResources</a> action.
///
/// @nodoc
class DescribeStackResourcesOutput {
  /// A list of <code>StackResource</code> structures.
  final List<StackResource>? stackResources;

  DescribeStackResourcesOutput({
    this.stackResources,
  });
  factory DescribeStackResourcesOutput.fromXml(_s.XmlElement elem) {
    return DescribeStackResourcesOutput(
      stackResources: _s.extractXmlChild(elem, 'StackResources')?.let((elem) =>
          elem.findElements('member').map(StackResource.fromXml).toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final stackResources = this.stackResources;
    return {
      if (stackResources != null) 'StackResources': stackResources,
    };
  }
}

/// The output for a <a>DescribeStacks</a> action.
///
/// @nodoc
class DescribeStacksOutput {
  /// If the output exceeds 1 MB in size, a string that identifies the next page
  /// of stacks. If no additional page exists, this value is null.
  final String? nextToken;

  /// A list of stack structures.
  final List<Stack>? stacks;

  DescribeStacksOutput({
    this.nextToken,
    this.stacks,
  });
  factory DescribeStacksOutput.fromXml(_s.XmlElement elem) {
    return DescribeStacksOutput(
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      stacks: _s.extractXmlChild(elem, 'Stacks')?.let(
          (elem) => elem.findElements('member').map(Stack.fromXml).toList()),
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
class DescribeStackSetOutput {
  /// The specified StackSet.
  final StackSet? stackSet;

  DescribeStackSetOutput({
    this.stackSet,
  });
  factory DescribeStackSetOutput.fromXml(_s.XmlElement elem) {
    return DescribeStackSetOutput(
      stackSet: _s.extractXmlChild(elem, 'StackSet')?.let(StackSet.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final stackSet = this.stackSet;
    return {
      if (stackSet != null) 'StackSet': stackSet,
    };
  }
}

/// @nodoc
class DescribeStackSetOperationOutput {
  /// The specified StackSet operation.
  final StackSetOperation? stackSetOperation;

  DescribeStackSetOperationOutput({
    this.stackSetOperation,
  });
  factory DescribeStackSetOperationOutput.fromXml(_s.XmlElement elem) {
    return DescribeStackSetOperationOutput(
      stackSetOperation: _s
          .extractXmlChild(elem, 'StackSetOperation')
          ?.let(StackSetOperation.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final stackSetOperation = this.stackSetOperation;
    return {
      if (stackSetOperation != null) 'StackSetOperation': stackSetOperation,
    };
  }
}

/// @nodoc
class DescribeTypeOutput {
  /// The Amazon Resource Name (ARN) of the extension.
  final String? arn;

  /// Whether CloudFormation automatically updates the extension in this account
  /// and Region when a new <i>minor</i> version is published by the extension
  /// publisher. Major versions released by the publisher must be manually
  /// updated. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-public.html#registry-public-enable-auto">Automatically
  /// use new versions of extensions</a> in the <i>CloudFormation User Guide</i>.
  final bool? autoUpdate;

  /// A JSON string that represent the current configuration data for the
  /// extension in this account and Region.
  ///
  /// To set the configuration data for an extension, use <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_SetTypeConfiguration.html">SetTypeConfiguration</a>.
  final String? configurationSchema;

  /// The ID of the default version of the extension. The default version is used
  /// when the extension version isn't specified.
  ///
  /// This applies only to private extensions you have registered in your account.
  /// For public extensions, both those provided by Amazon Web Services and
  /// published by third parties, CloudFormation returns <code>null</code>. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterType.html">RegisterType</a>.
  ///
  /// To set the default version of an extension, use
  /// <a>SetTypeDefaultVersion</a>.
  final String? defaultVersionId;

  /// The deprecation status of the extension version.
  ///
  /// Valid values include:
  ///
  /// <ul>
  /// <li>
  /// <code>LIVE</code>: The extension is activated or registered and can be used
  /// in CloudFormation operations, dependent on its provisioning behavior and
  /// visibility scope.
  /// </li>
  /// <li>
  /// <code>DEPRECATED</code>: The extension has been deactivated or deregistered
  /// and can no longer be used in CloudFormation operations.
  /// </li>
  /// </ul>
  /// For public third-party extensions, CloudFormation returns <code>null</code>.
  final DeprecatedStatus? deprecatedStatus;

  /// The description of the extension.
  final String? description;

  /// The URL of a page providing detailed documentation for this extension.
  final String? documentationUrl;

  /// The Amazon Resource Name (ARN) of the IAM execution role used to register
  /// the extension. This applies only to private extensions you have registered
  /// in your account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterType.html">RegisterType</a>.
  ///
  /// If the registered extension calls any Amazon Web Services APIs, you must
  /// create an <i> <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html">IAM
  /// execution role</a> </i> that includes the necessary permissions to call
  /// those Amazon Web Services APIs, and provision that execution role in your
  /// account. CloudFormation then assumes that execution role to provide your
  /// extension with the appropriate credentials.
  final String? executionRoleArn;

  /// Whether the extension is activated in the account and Region.
  ///
  /// This only applies to public third-party extensions. For all other
  /// extensions, CloudFormation returns <code>null</code>.
  final bool? isActivated;

  /// Whether the specified extension version is set as the default version.
  ///
  /// This applies only to private extensions you have registered in your account,
  /// and extensions published by Amazon Web Services. For public third-party
  /// extensions, whether they are activated in your account, CloudFormation
  /// returns <code>null</code>.
  final bool? isDefaultVersion;

  /// When the specified extension version was registered. This applies only to:
  ///
  /// <ul>
  /// <li>
  /// Private extensions you have registered in your account. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterType.html">RegisterType</a>.
  /// </li>
  /// <li>
  /// Public extensions you have activated in your account with auto-update
  /// specified. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ActivateType.html">ActivateType</a>.
  /// </li>
  /// </ul>
  final DateTime? lastUpdated;

  /// The latest version of a public extension <i>that is available</i> for use.
  ///
  /// This only applies if you specify a public extension, and you don't specify a
  /// version. For all other requests, CloudFormation returns <code>null</code>.
  final String? latestPublicVersion;

  /// Contains logging configuration information for private extensions. This
  /// applies only to private extensions you have registered in your account. For
  /// public extensions, both those provided by Amazon Web Services and published
  /// by third parties, CloudFormation returns <code>null</code>. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterType.html">RegisterType</a>.
  final LoggingConfig? loggingConfig;

  /// For public extensions that have been activated for this account and Region,
  /// the Amazon Resource Name (ARN) of the public extension.
  final String? originalTypeArn;

  /// For public extensions that have been activated for this account and Region,
  /// the type name of the public extension.
  ///
  /// If you specified a <code>TypeNameAlias</code> when enabling the extension in
  /// this account and Region, CloudFormation treats that alias as the extension's
  /// type name within the account and Region, not the type name of the public
  /// extension. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-public.html#registry-public-enable-alias">Use
  /// aliases to refer to extensions</a> in the <i>CloudFormation User Guide</i>.
  final String? originalTypeName;

  /// For resource type extensions, the provisioning behavior of the resource
  /// type. CloudFormation determines the provisioning type during registration,
  /// based on the types of handlers in the schema handler package submitted.
  ///
  /// Valid values include:
  ///
  /// <ul>
  /// <li>
  /// <code>FULLY_MUTABLE</code>: The resource type includes an update handler to
  /// process updates to the type during stack update operations.
  /// </li>
  /// <li>
  /// <code>IMMUTABLE</code>: The resource type doesn't include an update handler,
  /// so the type can't be updated and must instead be replaced during stack
  /// update operations.
  /// </li>
  /// <li>
  /// <code>NON_PROVISIONABLE</code>: The resource type doesn't include all the
  /// following handlers, and therefore can't actually be provisioned.
  ///
  /// <ul>
  /// <li>
  /// create
  /// </li>
  /// <li>
  /// read
  /// </li>
  /// <li>
  /// delete
  /// </li>
  /// </ul> </li>
  /// </ul>
  final ProvisioningType? provisioningType;

  /// The version number of a public third-party extension.
  ///
  /// This applies only if you specify a public extension you have activated in
  /// your account, or specify a public extension without specifying a version.
  /// For all other extensions, CloudFormation returns <code>null</code>.
  final String? publicVersionNumber;

  /// The publisher ID of the extension publisher.
  ///
  /// This applies only to public third-party extensions. For private registered
  /// extensions, and extensions provided by Amazon Web Services, CloudFormation
  /// returns <code>null</code>.
  final String? publisherId;

  /// For extensions that are modules, the public third-party extensions that must
  /// be activated in your account in order for the module itself to be activated.
  final List<RequiredActivatedType>? requiredActivatedTypes;

  /// The schema that defines the extension.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-schema.html">Resource
  /// type schema</a> in the <i>CloudFormation Command Line Interface (CLI) User
  /// Guide</i> and the <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/hooks-userguide/what-is-cloudformation-hooks.html">CloudFormation
  /// Hooks User Guide</a>.
  final String? schema;

  /// The URL of the source code for the extension.
  final String? sourceUrl;

  /// When the specified private extension version was registered or activated in
  /// your account.
  final DateTime? timeCreated;

  /// The kind of extension.
  final RegistryType? type;

  /// The name of the extension.
  ///
  /// If the extension is a public third-party type you have activated with a type
  /// name alias, CloudFormation returns the type name alias. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ActivateType.html">ActivateType</a>.
  final String? typeName;

  /// The contract test status of the registered extension version. To return the
  /// extension test status of a specific extension version, you must specify
  /// <code>VersionId</code>.
  ///
  /// This applies only to registered private extension versions. CloudFormation
  /// doesn't return this information for public extensions, whether they are
  /// activated in your account.
  ///
  /// <ul>
  /// <li>
  /// <code>PASSED</code>: The extension has passed all its contract tests.
  ///
  /// An extension must have a test status of <code>PASSED</code> before it can be
  /// published. For more information, see <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-publish.html">Publishing
  /// extensions to make them available for public use</a> in the
  /// <i>CloudFormation Command Line Interface (CLI) User Guide</i>.
  /// </li>
  /// <li>
  /// <code>FAILED</code>: The extension has failed one or more contract tests.
  /// </li>
  /// <li>
  /// <code>IN_PROGRESS</code>: Contract tests are currently being performed on
  /// the extension.
  /// </li>
  /// <li>
  /// <code>NOT_TESTED</code>: Contract tests haven't been performed on the
  /// extension.
  /// </li>
  /// </ul>
  final TypeTestsStatus? typeTestsStatus;

  /// The description of the test status. To return the extension test status of a
  /// specific extension version, you must specify <code>VersionId</code>.
  ///
  /// This applies only to registered private extension versions. CloudFormation
  /// doesn't return this information for public extensions, whether they are
  /// activated in your account.
  final String? typeTestsStatusDescription;

  /// The scope at which the extension is visible and usable in CloudFormation
  /// operations.
  ///
  /// Valid values include:
  ///
  /// <ul>
  /// <li>
  /// <code>PRIVATE</code>: The extension is only visible and usable within the
  /// account in which it is registered. CloudFormation marks any extensions you
  /// register as <code>PRIVATE</code>.
  /// </li>
  /// <li>
  /// <code>PUBLIC</code>: The extension is publicly visible and usable within any
  /// Amazon Web Services account.
  /// </li>
  /// </ul>
  final Visibility? visibility;

  DescribeTypeOutput({
    this.arn,
    this.autoUpdate,
    this.configurationSchema,
    this.defaultVersionId,
    this.deprecatedStatus,
    this.description,
    this.documentationUrl,
    this.executionRoleArn,
    this.isActivated,
    this.isDefaultVersion,
    this.lastUpdated,
    this.latestPublicVersion,
    this.loggingConfig,
    this.originalTypeArn,
    this.originalTypeName,
    this.provisioningType,
    this.publicVersionNumber,
    this.publisherId,
    this.requiredActivatedTypes,
    this.schema,
    this.sourceUrl,
    this.timeCreated,
    this.type,
    this.typeName,
    this.typeTestsStatus,
    this.typeTestsStatusDescription,
    this.visibility,
  });
  factory DescribeTypeOutput.fromXml(_s.XmlElement elem) {
    return DescribeTypeOutput(
      arn: _s.extractXmlStringValue(elem, 'Arn'),
      autoUpdate: _s.extractXmlBoolValue(elem, 'AutoUpdate'),
      configurationSchema:
          _s.extractXmlStringValue(elem, 'ConfigurationSchema'),
      defaultVersionId: _s.extractXmlStringValue(elem, 'DefaultVersionId'),
      deprecatedStatus: _s
          .extractXmlStringValue(elem, 'DeprecatedStatus')
          ?.let(DeprecatedStatus.fromString),
      description: _s.extractXmlStringValue(elem, 'Description'),
      documentationUrl: _s.extractXmlStringValue(elem, 'DocumentationUrl'),
      executionRoleArn: _s.extractXmlStringValue(elem, 'ExecutionRoleArn'),
      isActivated: _s.extractXmlBoolValue(elem, 'IsActivated'),
      isDefaultVersion: _s.extractXmlBoolValue(elem, 'IsDefaultVersion'),
      lastUpdated: _s.extractXmlDateTimeValue(elem, 'LastUpdated'),
      latestPublicVersion:
          _s.extractXmlStringValue(elem, 'LatestPublicVersion'),
      loggingConfig:
          _s.extractXmlChild(elem, 'LoggingConfig')?.let(LoggingConfig.fromXml),
      originalTypeArn: _s.extractXmlStringValue(elem, 'OriginalTypeArn'),
      originalTypeName: _s.extractXmlStringValue(elem, 'OriginalTypeName'),
      provisioningType: _s
          .extractXmlStringValue(elem, 'ProvisioningType')
          ?.let(ProvisioningType.fromString),
      publicVersionNumber:
          _s.extractXmlStringValue(elem, 'PublicVersionNumber'),
      publisherId: _s.extractXmlStringValue(elem, 'PublisherId'),
      requiredActivatedTypes: _s
          .extractXmlChild(elem, 'RequiredActivatedTypes')
          ?.let((elem) => elem
              .findElements('member')
              .map(RequiredActivatedType.fromXml)
              .toList()),
      schema: _s.extractXmlStringValue(elem, 'Schema'),
      sourceUrl: _s.extractXmlStringValue(elem, 'SourceUrl'),
      timeCreated: _s.extractXmlDateTimeValue(elem, 'TimeCreated'),
      type:
          _s.extractXmlStringValue(elem, 'Type')?.let(RegistryType.fromString),
      typeName: _s.extractXmlStringValue(elem, 'TypeName'),
      typeTestsStatus: _s
          .extractXmlStringValue(elem, 'TypeTestsStatus')
          ?.let(TypeTestsStatus.fromString),
      typeTestsStatusDescription:
          _s.extractXmlStringValue(elem, 'TypeTestsStatusDescription'),
      visibility: _s
          .extractXmlStringValue(elem, 'Visibility')
          ?.let(Visibility.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final autoUpdate = this.autoUpdate;
    final configurationSchema = this.configurationSchema;
    final defaultVersionId = this.defaultVersionId;
    final deprecatedStatus = this.deprecatedStatus;
    final description = this.description;
    final documentationUrl = this.documentationUrl;
    final executionRoleArn = this.executionRoleArn;
    final isActivated = this.isActivated;
    final isDefaultVersion = this.isDefaultVersion;
    final lastUpdated = this.lastUpdated;
    final latestPublicVersion = this.latestPublicVersion;
    final loggingConfig = this.loggingConfig;
    final originalTypeArn = this.originalTypeArn;
    final originalTypeName = this.originalTypeName;
    final provisioningType = this.provisioningType;
    final publicVersionNumber = this.publicVersionNumber;
    final publisherId = this.publisherId;
    final requiredActivatedTypes = this.requiredActivatedTypes;
    final schema = this.schema;
    final sourceUrl = this.sourceUrl;
    final timeCreated = this.timeCreated;
    final type = this.type;
    final typeName = this.typeName;
    final typeTestsStatus = this.typeTestsStatus;
    final typeTestsStatusDescription = this.typeTestsStatusDescription;
    final visibility = this.visibility;
    return {
      if (arn != null) 'Arn': arn,
      if (autoUpdate != null) 'AutoUpdate': autoUpdate,
      if (configurationSchema != null)
        'ConfigurationSchema': configurationSchema,
      if (defaultVersionId != null) 'DefaultVersionId': defaultVersionId,
      if (deprecatedStatus != null) 'DeprecatedStatus': deprecatedStatus.value,
      if (description != null) 'Description': description,
      if (documentationUrl != null) 'DocumentationUrl': documentationUrl,
      if (executionRoleArn != null) 'ExecutionRoleArn': executionRoleArn,
      if (isActivated != null) 'IsActivated': isActivated,
      if (isDefaultVersion != null) 'IsDefaultVersion': isDefaultVersion,
      if (lastUpdated != null) 'LastUpdated': iso8601ToJson(lastUpdated),
      if (latestPublicVersion != null)
        'LatestPublicVersion': latestPublicVersion,
      if (loggingConfig != null) 'LoggingConfig': loggingConfig,
      if (originalTypeArn != null) 'OriginalTypeArn': originalTypeArn,
      if (originalTypeName != null) 'OriginalTypeName': originalTypeName,
      if (provisioningType != null) 'ProvisioningType': provisioningType.value,
      if (publicVersionNumber != null)
        'PublicVersionNumber': publicVersionNumber,
      if (publisherId != null) 'PublisherId': publisherId,
      if (requiredActivatedTypes != null)
        'RequiredActivatedTypes': requiredActivatedTypes,
      if (schema != null) 'Schema': schema,
      if (sourceUrl != null) 'SourceUrl': sourceUrl,
      if (timeCreated != null) 'TimeCreated': iso8601ToJson(timeCreated),
      if (type != null) 'Type': type.value,
      if (typeName != null) 'TypeName': typeName,
      if (typeTestsStatus != null) 'TypeTestsStatus': typeTestsStatus.value,
      if (typeTestsStatusDescription != null)
        'TypeTestsStatusDescription': typeTestsStatusDescription,
      if (visibility != null) 'Visibility': visibility.value,
    };
  }
}

/// @nodoc
class DescribeTypeRegistrationOutput {
  /// The description of the extension registration request.
  final String? description;

  /// The current status of the extension registration request.
  final RegistrationStatus? progressStatus;

  /// The Amazon Resource Name (ARN) of the extension being registered.
  ///
  /// For registration requests with a <code>ProgressStatus</code> of other than
  /// <code>COMPLETE</code>, this will be <code>null</code>.
  final String? typeArn;

  /// The Amazon Resource Name (ARN) of this specific version of the extension
  /// being registered.
  ///
  /// For registration requests with a <code>ProgressStatus</code> of other than
  /// <code>COMPLETE</code>, this will be <code>null</code>.
  final String? typeVersionArn;

  DescribeTypeRegistrationOutput({
    this.description,
    this.progressStatus,
    this.typeArn,
    this.typeVersionArn,
  });
  factory DescribeTypeRegistrationOutput.fromXml(_s.XmlElement elem) {
    return DescribeTypeRegistrationOutput(
      description: _s.extractXmlStringValue(elem, 'Description'),
      progressStatus: _s
          .extractXmlStringValue(elem, 'ProgressStatus')
          ?.let(RegistrationStatus.fromString),
      typeArn: _s.extractXmlStringValue(elem, 'TypeArn'),
      typeVersionArn: _s.extractXmlStringValue(elem, 'TypeVersionArn'),
    );
  }

  Map<String, dynamic> toJson() {
    final description = this.description;
    final progressStatus = this.progressStatus;
    final typeArn = this.typeArn;
    final typeVersionArn = this.typeVersionArn;
    return {
      if (description != null) 'Description': description,
      if (progressStatus != null) 'ProgressStatus': progressStatus.value,
      if (typeArn != null) 'TypeArn': typeArn,
      if (typeVersionArn != null) 'TypeVersionArn': typeVersionArn,
    };
  }
}

/// @nodoc
class DetectStackDriftOutput {
  /// The ID of the drift detection results of this operation.
  ///
  /// CloudFormation generates new results, with a new drift detection ID, each
  /// time this operation is run. However, the number of drift results
  /// CloudFormation retains for any given stack, and for how long, may vary.
  final String stackDriftDetectionId;

  DetectStackDriftOutput({
    required this.stackDriftDetectionId,
  });
  factory DetectStackDriftOutput.fromXml(_s.XmlElement elem) {
    return DetectStackDriftOutput(
      stackDriftDetectionId:
          _s.extractXmlStringValue(elem, 'StackDriftDetectionId')!,
    );
  }

  Map<String, dynamic> toJson() {
    final stackDriftDetectionId = this.stackDriftDetectionId;
    return {
      'StackDriftDetectionId': stackDriftDetectionId,
    };
  }
}

/// @nodoc
class DetectStackResourceDriftOutput {
  /// Information about whether the resource's actual configuration has drifted
  /// from its expected template configuration, including actual and expected
  /// property values and any differences detected.
  final StackResourceDrift stackResourceDrift;

  DetectStackResourceDriftOutput({
    required this.stackResourceDrift,
  });
  factory DetectStackResourceDriftOutput.fromXml(_s.XmlElement elem) {
    return DetectStackResourceDriftOutput(
      stackResourceDrift: StackResourceDrift.fromXml(
          _s.extractXmlChild(elem, 'StackResourceDrift')!),
    );
  }

  Map<String, dynamic> toJson() {
    final stackResourceDrift = this.stackResourceDrift;
    return {
      'StackResourceDrift': stackResourceDrift,
    };
  }
}

/// @nodoc
class DetectStackSetDriftOutput {
  /// The ID of the drift detection StackSet operation.
  ///
  /// You can use this operation ID with <a>DescribeStackSetOperation</a> to
  /// monitor the progress of the drift detection operation.
  final String? operationId;

  DetectStackSetDriftOutput({
    this.operationId,
  });
  factory DetectStackSetDriftOutput.fromXml(_s.XmlElement elem) {
    return DetectStackSetDriftOutput(
      operationId: _s.extractXmlStringValue(elem, 'OperationId'),
    );
  }

  Map<String, dynamic> toJson() {
    final operationId = this.operationId;
    return {
      if (operationId != null) 'OperationId': operationId,
    };
  }
}

/// The output for a <a>EstimateTemplateCost</a> action.
///
/// @nodoc
class EstimateTemplateCostOutput {
  /// An Amazon Web Services Simple Monthly Calculator URL with a query string
  /// that describes the resources required to run the template.
  final String? url;

  EstimateTemplateCostOutput({
    this.url,
  });
  factory EstimateTemplateCostOutput.fromXml(_s.XmlElement elem) {
    return EstimateTemplateCostOutput(
      url: _s.extractXmlStringValue(elem, 'Url'),
    );
  }

  Map<String, dynamic> toJson() {
    final url = this.url;
    return {
      if (url != null) 'Url': url,
    };
  }
}

/// The output for the <a>ExecuteChangeSet</a> action.
///
/// @nodoc
class ExecuteChangeSetOutput {
  ExecuteChangeSetOutput();
  factory ExecuteChangeSetOutput.fromXml(
      // ignore: avoid_unused_constructor_parameters
      _s.XmlElement elem) {
    return ExecuteChangeSetOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class GetGeneratedTemplateOutput {
  /// The status of the template generation. Supported values are:
  ///
  /// <ul>
  /// <li>
  /// <code>CreatePending</code> - the creation of the template is pending.
  /// </li>
  /// <li>
  /// <code>CreateInProgress</code> - the creation of the template is in progress.
  /// </li>
  /// <li>
  /// <code>DeletePending</code> - the deletion of the template is pending.
  /// </li>
  /// <li>
  /// <code>DeleteInProgress</code> - the deletion of the template is in progress.
  /// </li>
  /// <li>
  /// <code>UpdatePending</code> - the update of the template is pending.
  /// </li>
  /// <li>
  /// <code>UpdateInProgress</code> - the update of the template is in progress.
  /// </li>
  /// <li>
  /// <code>Failed</code> - the template operation failed.
  /// </li>
  /// <li>
  /// <code>Complete</code> - the template operation is complete.
  /// </li>
  /// </ul>
  final GeneratedTemplateStatus? status;

  /// The template body of the generated template, in the language specified by
  /// the <code>Language</code> parameter.
  final String? templateBody;

  GetGeneratedTemplateOutput({
    this.status,
    this.templateBody,
  });
  factory GetGeneratedTemplateOutput.fromXml(_s.XmlElement elem) {
    return GetGeneratedTemplateOutput(
      status: _s
          .extractXmlStringValue(elem, 'Status')
          ?.let(GeneratedTemplateStatus.fromString),
      templateBody: _s.extractXmlStringValue(elem, 'TemplateBody'),
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    final templateBody = this.templateBody;
    return {
      if (status != null) 'Status': status.value,
      if (templateBody != null) 'TemplateBody': templateBody,
    };
  }
}

/// @nodoc
class GetHookResultOutput {
  /// A list of objects with additional information and guidance that can help you
  /// resolve a failed Hook invocation.
  final List<Annotation>? annotations;

  /// The failure mode of the invocation.
  final HookFailureMode? failureMode;

  /// The unique identifier of the Hook result.
  final String? hookResultId;

  /// A message that provides additional details about the Hook invocation status.
  final String? hookStatusReason;

  /// The specific point in the provisioning process where the Hook is invoked.
  final HookInvocationPoint? invocationPoint;

  /// The timestamp when the Hook was invoked.
  final DateTime? invokedAt;

  /// The original public type name of the Hook when an alias is used.
  ///
  /// For example, if you activate <code>AWS::Hooks::GuardHook</code> with alias
  /// <code>MyCompany::Custom::GuardHook</code>, then <code>TypeName</code> will
  /// be <code>MyCompany::Custom::GuardHook</code> and
  /// <code>OriginalTypeName</code> will be <code>AWS::Hooks::GuardHook</code>.
  final String? originalTypeName;

  /// The status of the Hook invocation. The following statuses are possible:
  ///
  /// <ul>
  /// <li>
  /// <code>HOOK_IN_PROGRESS</code>: The Hook is currently running.
  /// </li>
  /// <li>
  /// <code>HOOK_COMPLETE_SUCCEEDED</code>: The Hook completed successfully.
  /// </li>
  /// <li>
  /// <code>HOOK_COMPLETE_FAILED</code>: The Hook completed but failed validation.
  /// </li>
  /// <li>
  /// <code>HOOK_FAILED</code>: The Hook encountered an error during execution.
  /// </li>
  /// </ul>
  final HookStatus? status;

  /// Information about the target of the Hook invocation.
  final HookTarget? target;

  /// The Amazon Resource Name (ARN) of the Hook.
  final String? typeArn;

  /// The version identifier of the Hook configuration data that was used during
  /// invocation.
  final String? typeConfigurationVersionId;

  /// The name of the Hook that was invoked.
  final String? typeName;

  /// The version identifier of the Hook that was invoked.
  final String? typeVersionId;

  GetHookResultOutput({
    this.annotations,
    this.failureMode,
    this.hookResultId,
    this.hookStatusReason,
    this.invocationPoint,
    this.invokedAt,
    this.originalTypeName,
    this.status,
    this.target,
    this.typeArn,
    this.typeConfigurationVersionId,
    this.typeName,
    this.typeVersionId,
  });
  factory GetHookResultOutput.fromXml(_s.XmlElement elem) {
    return GetHookResultOutput(
      annotations: _s.extractXmlChild(elem, 'Annotations')?.let((elem) =>
          elem.findElements('member').map(Annotation.fromXml).toList()),
      failureMode: _s
          .extractXmlStringValue(elem, 'FailureMode')
          ?.let(HookFailureMode.fromString),
      hookResultId: _s.extractXmlStringValue(elem, 'HookResultId'),
      hookStatusReason: _s.extractXmlStringValue(elem, 'HookStatusReason'),
      invocationPoint: _s
          .extractXmlStringValue(elem, 'InvocationPoint')
          ?.let(HookInvocationPoint.fromString),
      invokedAt: _s.extractXmlDateTimeValue(elem, 'InvokedAt'),
      originalTypeName: _s.extractXmlStringValue(elem, 'OriginalTypeName'),
      status:
          _s.extractXmlStringValue(elem, 'Status')?.let(HookStatus.fromString),
      target: _s.extractXmlChild(elem, 'Target')?.let(HookTarget.fromXml),
      typeArn: _s.extractXmlStringValue(elem, 'TypeArn'),
      typeConfigurationVersionId:
          _s.extractXmlStringValue(elem, 'TypeConfigurationVersionId'),
      typeName: _s.extractXmlStringValue(elem, 'TypeName'),
      typeVersionId: _s.extractXmlStringValue(elem, 'TypeVersionId'),
    );
  }

  Map<String, dynamic> toJson() {
    final annotations = this.annotations;
    final failureMode = this.failureMode;
    final hookResultId = this.hookResultId;
    final hookStatusReason = this.hookStatusReason;
    final invocationPoint = this.invocationPoint;
    final invokedAt = this.invokedAt;
    final originalTypeName = this.originalTypeName;
    final status = this.status;
    final target = this.target;
    final typeArn = this.typeArn;
    final typeConfigurationVersionId = this.typeConfigurationVersionId;
    final typeName = this.typeName;
    final typeVersionId = this.typeVersionId;
    return {
      if (annotations != null) 'Annotations': annotations,
      if (failureMode != null) 'FailureMode': failureMode.value,
      if (hookResultId != null) 'HookResultId': hookResultId,
      if (hookStatusReason != null) 'HookStatusReason': hookStatusReason,
      if (invocationPoint != null) 'InvocationPoint': invocationPoint.value,
      if (invokedAt != null) 'InvokedAt': iso8601ToJson(invokedAt),
      if (originalTypeName != null) 'OriginalTypeName': originalTypeName,
      if (status != null) 'Status': status.value,
      if (target != null) 'Target': target,
      if (typeArn != null) 'TypeArn': typeArn,
      if (typeConfigurationVersionId != null)
        'TypeConfigurationVersionId': typeConfigurationVersionId,
      if (typeName != null) 'TypeName': typeName,
      if (typeVersionId != null) 'TypeVersionId': typeVersionId,
    };
  }
}

/// The output for the <a>GetStackPolicy</a> action.
///
/// @nodoc
class GetStackPolicyOutput {
  /// Structure that contains the stack policy body. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/protect-stack-resources.html">Prevent
  /// updates to stack resources</a> in the <i>CloudFormation User Guide</i>.
  final String? stackPolicyBody;

  GetStackPolicyOutput({
    this.stackPolicyBody,
  });
  factory GetStackPolicyOutput.fromXml(_s.XmlElement elem) {
    return GetStackPolicyOutput(
      stackPolicyBody: _s.extractXmlStringValue(elem, 'StackPolicyBody'),
    );
  }

  Map<String, dynamic> toJson() {
    final stackPolicyBody = this.stackPolicyBody;
    return {
      if (stackPolicyBody != null) 'StackPolicyBody': stackPolicyBody,
    };
  }
}

/// The output for <a>GetTemplate</a> action.
///
/// @nodoc
class GetTemplateOutput {
  /// The stage of the template that you can retrieve. For stacks, the
  /// <code>Original</code> and <code>Processed</code> templates are always
  /// available. For change sets, the <code>Original</code> template is always
  /// available. After CloudFormation finishes creating the change set, the
  /// <code>Processed</code> template becomes available.
  final List<TemplateStage>? stagesAvailable;

  /// Structure that contains the template body.
  ///
  /// CloudFormation returns the same template that was used when the stack was
  /// created.
  final String? templateBody;

  GetTemplateOutput({
    this.stagesAvailable,
    this.templateBody,
  });
  factory GetTemplateOutput.fromXml(_s.XmlElement elem) {
    return GetTemplateOutput(
      stagesAvailable: _s.extractXmlChild(elem, 'StagesAvailable')?.let(
          (elem) => _s
              .extractXmlStringListValues(elem, 'member')
              .map(TemplateStage.fromString)
              .toList()),
      templateBody: _s.extractXmlStringValue(elem, 'TemplateBody'),
    );
  }

  Map<String, dynamic> toJson() {
    final stagesAvailable = this.stagesAvailable;
    final templateBody = this.templateBody;
    return {
      if (stagesAvailable != null)
        'StagesAvailable': stagesAvailable.map((e) => e.value).toList(),
      if (templateBody != null) 'TemplateBody': templateBody,
    };
  }
}

/// The output for the <a>GetTemplateSummary</a> action.
///
/// @nodoc
class GetTemplateSummaryOutput {
  /// The capabilities found within the template. If your template contains IAM
  /// resources, you must specify the <code>CAPABILITY_IAM</code> or
  /// <code>CAPABILITY_NAMED_IAM</code> value for this parameter when you use the
  /// <a>CreateStack</a> or <a>UpdateStack</a> actions with your template;
  /// otherwise, those actions return an <code>InsufficientCapabilities</code>
  /// error.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html#using-iam-capabilities">Acknowledging
  /// IAM resources in CloudFormation templates</a>.
  final List<Capability>? capabilities;

  /// The list of resources that generated the values in the
  /// <code>Capabilities</code> response element.
  final String? capabilitiesReason;

  /// A list of the transforms that are declared in the template.
  final List<String>? declaredTransforms;

  /// The value that's defined in the <code>Description</code> property of the
  /// template.
  final String? description;

  /// The value that's defined for the <code>Metadata</code> property of the
  /// template.
  final String? metadata;

  /// A list of parameter declarations that describe various properties for each
  /// parameter.
  final List<ParameterDeclaration>? parameters;

  /// A list of resource identifier summaries that describe the target resources
  /// of an import operation and the properties you can provide during the import
  /// to identify the target resources. For example, <code>BucketName</code> is a
  /// possible identifier property for an <code>AWS::S3::Bucket</code> resource.
  final List<ResourceIdentifierSummary>? resourceIdentifierSummaries;

  /// A list of all the template resource types that are defined in the template,
  /// such as <code>AWS::EC2::Instance</code>, <code>AWS::Dynamo::Table</code>,
  /// and <code>Custom::MyCustomInstance</code>.
  final List<String>? resourceTypes;

  /// The Amazon Web Services template format version, which identifies the
  /// capabilities of the template.
  final String? version;

  /// An object that contains any warnings returned.
  final Warnings? warnings;

  GetTemplateSummaryOutput({
    this.capabilities,
    this.capabilitiesReason,
    this.declaredTransforms,
    this.description,
    this.metadata,
    this.parameters,
    this.resourceIdentifierSummaries,
    this.resourceTypes,
    this.version,
    this.warnings,
  });
  factory GetTemplateSummaryOutput.fromXml(_s.XmlElement elem) {
    return GetTemplateSummaryOutput(
      capabilities: _s.extractXmlChild(elem, 'Capabilities')?.let((elem) => _s
          .extractXmlStringListValues(elem, 'member')
          .map(Capability.fromString)
          .toList()),
      capabilitiesReason: _s.extractXmlStringValue(elem, 'CapabilitiesReason'),
      declaredTransforms: _s
          .extractXmlChild(elem, 'DeclaredTransforms')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
      description: _s.extractXmlStringValue(elem, 'Description'),
      metadata: _s.extractXmlStringValue(elem, 'Metadata'),
      parameters: _s.extractXmlChild(elem, 'Parameters')?.let((elem) => elem
          .findElements('member')
          .map(ParameterDeclaration.fromXml)
          .toList()),
      resourceIdentifierSummaries: _s
          .extractXmlChild(elem, 'ResourceIdentifierSummaries')
          ?.let((elem) => elem
              .findElements('member')
              .map(ResourceIdentifierSummary.fromXml)
              .toList()),
      resourceTypes: _s
          .extractXmlChild(elem, 'ResourceTypes')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
      version: _s.extractXmlStringValue(elem, 'Version'),
      warnings: _s.extractXmlChild(elem, 'Warnings')?.let(Warnings.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final capabilities = this.capabilities;
    final capabilitiesReason = this.capabilitiesReason;
    final declaredTransforms = this.declaredTransforms;
    final description = this.description;
    final metadata = this.metadata;
    final parameters = this.parameters;
    final resourceIdentifierSummaries = this.resourceIdentifierSummaries;
    final resourceTypes = this.resourceTypes;
    final version = this.version;
    final warnings = this.warnings;
    return {
      if (capabilities != null)
        'Capabilities': capabilities.map((e) => e.value).toList(),
      if (capabilitiesReason != null) 'CapabilitiesReason': capabilitiesReason,
      if (declaredTransforms != null) 'DeclaredTransforms': declaredTransforms,
      if (description != null) 'Description': description,
      if (metadata != null) 'Metadata': metadata,
      if (parameters != null) 'Parameters': parameters,
      if (resourceIdentifierSummaries != null)
        'ResourceIdentifierSummaries': resourceIdentifierSummaries,
      if (resourceTypes != null) 'ResourceTypes': resourceTypes,
      if (version != null) 'Version': version,
      if (warnings != null) 'Warnings': warnings,
    };
  }
}

/// @nodoc
class ImportStacksToStackSetOutput {
  /// The unique identifier for the StackSet operation.
  final String? operationId;

  ImportStacksToStackSetOutput({
    this.operationId,
  });
  factory ImportStacksToStackSetOutput.fromXml(_s.XmlElement elem) {
    return ImportStacksToStackSetOutput(
      operationId: _s.extractXmlStringValue(elem, 'OperationId'),
    );
  }

  Map<String, dynamic> toJson() {
    final operationId = this.operationId;
    return {
      if (operationId != null) 'OperationId': operationId,
    };
  }
}

/// The output for the <a>ListChangeSets</a> action.
///
/// @nodoc
class ListChangeSetsOutput {
  /// If the output exceeds 1 MB, a string that identifies the next page of change
  /// sets. If there is no additional page, this value is <code>null</code>.
  final String? nextToken;

  /// A list of <code>ChangeSetSummary</code> structures that provides the ID and
  /// status of each change set for the specified stack.
  final List<ChangeSetSummary>? summaries;

  ListChangeSetsOutput({
    this.nextToken,
    this.summaries,
  });
  factory ListChangeSetsOutput.fromXml(_s.XmlElement elem) {
    return ListChangeSetsOutput(
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      summaries: _s.extractXmlChild(elem, 'Summaries')?.let((elem) =>
          elem.findElements('member').map(ChangeSetSummary.fromXml).toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final summaries = this.summaries;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (summaries != null) 'Summaries': summaries,
    };
  }
}

/// @nodoc
class ListExportsOutput {
  /// The output for the <a>ListExports</a> action.
  final List<Export>? exports;

  /// If the output exceeds 100 exported output values, a string that identifies
  /// the next page of exports. If there is no additional page, this value is
  /// null.
  final String? nextToken;

  ListExportsOutput({
    this.exports,
    this.nextToken,
  });
  factory ListExportsOutput.fromXml(_s.XmlElement elem) {
    return ListExportsOutput(
      exports: _s.extractXmlChild(elem, 'Exports')?.let(
          (elem) => elem.findElements('member').map(Export.fromXml).toList()),
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
    );
  }

  Map<String, dynamic> toJson() {
    final exports = this.exports;
    final nextToken = this.nextToken;
    return {
      if (exports != null) 'Exports': exports,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListGeneratedTemplatesOutput {
  /// If the request doesn't return all the remaining results,
  /// <code>NextToken</code> is set to a token. To retrieve the next set of
  /// results, call <code>ListGeneratedTemplates</code> again and use that value
  /// for the <code>NextToken</code> parameter. If the request returns all
  /// results, <code>NextToken</code> is set to an empty string.
  final String? nextToken;

  /// A list of summaries of the generated templates.
  final List<TemplateSummary>? summaries;

  ListGeneratedTemplatesOutput({
    this.nextToken,
    this.summaries,
  });
  factory ListGeneratedTemplatesOutput.fromXml(_s.XmlElement elem) {
    return ListGeneratedTemplatesOutput(
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      summaries: _s.extractXmlChild(elem, 'Summaries')?.let((elem) =>
          elem.findElements('member').map(TemplateSummary.fromXml).toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final summaries = this.summaries;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (summaries != null) 'Summaries': summaries,
    };
  }
}

/// @nodoc
class ListHookResultsOutput {
  /// A list of <code>HookResultSummary</code> structures that provides the status
  /// and Hook status reason for each Hook invocation for the specified target.
  final List<HookResultSummary>? hookResults;

  /// Pagination token, <code>null</code> or empty if no more results.
  final String? nextToken;

  /// The unique identifier of the Hook invocation target.
  final String? targetId;

  /// The target type.
  final ListHookResultsTargetType? targetType;

  ListHookResultsOutput({
    this.hookResults,
    this.nextToken,
    this.targetId,
    this.targetType,
  });
  factory ListHookResultsOutput.fromXml(_s.XmlElement elem) {
    return ListHookResultsOutput(
      hookResults: _s.extractXmlChild(elem, 'HookResults')?.let((elem) =>
          elem.findElements('member').map(HookResultSummary.fromXml).toList()),
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      targetId: _s.extractXmlStringValue(elem, 'TargetId'),
      targetType: _s
          .extractXmlStringValue(elem, 'TargetType')
          ?.let(ListHookResultsTargetType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final hookResults = this.hookResults;
    final nextToken = this.nextToken;
    final targetId = this.targetId;
    final targetType = this.targetType;
    return {
      if (hookResults != null) 'HookResults': hookResults,
      if (nextToken != null) 'NextToken': nextToken,
      if (targetId != null) 'TargetId': targetId,
      if (targetType != null) 'TargetType': targetType.value,
    };
  }
}

/// @nodoc
class ListImportsOutput {
  /// A list of stack names that are importing the specified exported output
  /// value.
  final List<String>? imports;

  /// A string that identifies the next page of exports. If there is no additional
  /// page, this value is null.
  final String? nextToken;

  ListImportsOutput({
    this.imports,
    this.nextToken,
  });
  factory ListImportsOutput.fromXml(_s.XmlElement elem) {
    return ListImportsOutput(
      imports: _s
          .extractXmlChild(elem, 'Imports')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
    );
  }

  Map<String, dynamic> toJson() {
    final imports = this.imports;
    final nextToken = this.nextToken;
    return {
      if (imports != null) 'Imports': imports,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListResourceScanRelatedResourcesOutput {
  /// If the request doesn't return all the remaining results,
  /// <code>NextToken</code> is set to a token. To retrieve the next set of
  /// results, call <code>ListResourceScanRelatedResources</code> again and use
  /// that value for the <code>NextToken</code> parameter. If the request returns
  /// all results, <code>NextToken</code> is set to an empty string.
  final String? nextToken;

  /// List of up to <code>MaxResults</code> resources in the specified resource
  /// scan related to the specified resources.
  final List<ScannedResource>? relatedResources;

  ListResourceScanRelatedResourcesOutput({
    this.nextToken,
    this.relatedResources,
  });
  factory ListResourceScanRelatedResourcesOutput.fromXml(_s.XmlElement elem) {
    return ListResourceScanRelatedResourcesOutput(
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      relatedResources: _s.extractXmlChild(elem, 'RelatedResources')?.let(
          (elem) => elem
              .findElements('member')
              .map(ScannedResource.fromXml)
              .toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final relatedResources = this.relatedResources;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (relatedResources != null) 'RelatedResources': relatedResources,
    };
  }
}

/// @nodoc
class ListResourceScanResourcesOutput {
  /// If the request doesn't return all the remaining results,
  /// <code>NextToken</code> is set to a token. To retrieve the next set of
  /// results, call <code>ListResourceScanResources</code> again and use that
  /// value for the <code>NextToken</code> parameter. If the request returns all
  /// results, <code>NextToken</code> is set to an empty string.
  final String? nextToken;

  /// List of up to <code>MaxResults</code> resources in the specified resource
  /// scan that match all of the specified filters.
  final List<ScannedResource>? resources;

  ListResourceScanResourcesOutput({
    this.nextToken,
    this.resources,
  });
  factory ListResourceScanResourcesOutput.fromXml(_s.XmlElement elem) {
    return ListResourceScanResourcesOutput(
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      resources: _s.extractXmlChild(elem, 'Resources')?.let((elem) =>
          elem.findElements('member').map(ScannedResource.fromXml).toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final resources = this.resources;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (resources != null) 'Resources': resources,
    };
  }
}

/// @nodoc
class ListResourceScansOutput {
  /// If the request doesn't return all the remaining results,
  /// <code>NextToken</code> is set to a token. To retrieve the next set of
  /// results, call <code>ListResourceScans</code> again and use that value for
  /// the <code>NextToken</code> parameter. If the request returns all results,
  /// <code>NextToken</code> is set to an empty string.
  final String? nextToken;

  /// The list of scans returned.
  final List<ResourceScanSummary>? resourceScanSummaries;

  ListResourceScansOutput({
    this.nextToken,
    this.resourceScanSummaries,
  });
  factory ListResourceScansOutput.fromXml(_s.XmlElement elem) {
    return ListResourceScansOutput(
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      resourceScanSummaries: _s
          .extractXmlChild(elem, 'ResourceScanSummaries')
          ?.let((elem) => elem
              .findElements('member')
              .map(ResourceScanSummary.fromXml)
              .toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final resourceScanSummaries = this.resourceScanSummaries;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (resourceScanSummaries != null)
        'ResourceScanSummaries': resourceScanSummaries,
    };
  }
}

/// @nodoc
class ListStackInstanceResourceDriftsOutput {
  /// If the previous paginated request didn't return all of the remaining
  /// results, the response object's <code>NextToken</code> parameter value is set
  /// to a token. To retrieve the next set of results, call this action again and
  /// assign that token to the request object's <code>NextToken</code> parameter.
  /// If there are no remaining results, the previous response object's
  /// <code>NextToken</code> parameter is set to <code>null</code>.
  final String? nextToken;

  /// A list of <code>StackInstanceResourceDriftsSummary</code> structures that
  /// contain information about the specified stack instances.
  final List<StackInstanceResourceDriftsSummary>? summaries;

  ListStackInstanceResourceDriftsOutput({
    this.nextToken,
    this.summaries,
  });
  factory ListStackInstanceResourceDriftsOutput.fromXml(_s.XmlElement elem) {
    return ListStackInstanceResourceDriftsOutput(
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      summaries: _s.extractXmlChild(elem, 'Summaries')?.let((elem) => elem
          .findElements('member')
          .map(StackInstanceResourceDriftsSummary.fromXml)
          .toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final summaries = this.summaries;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (summaries != null) 'Summaries': summaries,
    };
  }
}

/// @nodoc
class ListStackInstancesOutput {
  /// If the request doesn't return all the remaining results,
  /// <code>NextToken</code> is set to a token. To retrieve the next set of
  /// results, call <code>ListStackInstances</code> again and assign that token to
  /// the request object's <code>NextToken</code> parameter. If the request
  /// returns all results, <code>NextToken</code> is set to <code>null</code>.
  final String? nextToken;

  /// A list of <code>StackInstanceSummary</code> structures that contain
  /// information about the specified stack instances.
  final List<StackInstanceSummary>? summaries;

  ListStackInstancesOutput({
    this.nextToken,
    this.summaries,
  });
  factory ListStackInstancesOutput.fromXml(_s.XmlElement elem) {
    return ListStackInstancesOutput(
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      summaries: _s.extractXmlChild(elem, 'Summaries')?.let((elem) => elem
          .findElements('member')
          .map(StackInstanceSummary.fromXml)
          .toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final summaries = this.summaries;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (summaries != null) 'Summaries': summaries,
    };
  }
}

/// @nodoc
class ListStackRefactorActionsOutput {
  /// The stack refactor actions.
  final List<StackRefactorAction> stackRefactorActions;

  /// If the request doesn't return all the remaining results,
  /// <code>NextToken</code> is set to a token. To retrieve the next set of
  /// results, call this action again and assign that token to the request
  /// object's <code>NextToken</code> parameter. If the request returns all
  /// results, <code>NextToken</code> is set to <code>null</code>.
  final String? nextToken;

  ListStackRefactorActionsOutput({
    required this.stackRefactorActions,
    this.nextToken,
  });
  factory ListStackRefactorActionsOutput.fromXml(_s.XmlElement elem) {
    return ListStackRefactorActionsOutput(
      stackRefactorActions: _s
          .extractXmlChild(elem, 'StackRefactorActions')!
          .findElements('member')
          .map(StackRefactorAction.fromXml)
          .toList(),
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
    );
  }

  Map<String, dynamic> toJson() {
    final stackRefactorActions = this.stackRefactorActions;
    final nextToken = this.nextToken;
    return {
      'StackRefactorActions': stackRefactorActions,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListStackRefactorsOutput {
  /// Provides a summary of a stack refactor, including the following:
  ///
  /// <ul>
  /// <li>
  /// <code>StackRefactorId</code>
  /// </li>
  /// <li>
  /// <code>Status</code>
  /// </li>
  /// <li>
  /// <code>StatusReason</code>
  /// </li>
  /// <li>
  /// <code>ExecutionStatus</code>
  /// </li>
  /// <li>
  /// <code>ExecutionStatusReason</code>
  /// </li>
  /// <li>
  /// <code>Description</code>
  /// </li>
  /// </ul>
  final List<StackRefactorSummary> stackRefactorSummaries;

  /// If the request doesn't return all the remaining results,
  /// <code>NextToken</code> is set to a token. To retrieve the next set of
  /// results, call this action again and assign that token to the request
  /// object's <code>NextToken</code> parameter. If the request returns all
  /// results, <code>NextToken</code> is set to <code>null</code>.
  final String? nextToken;

  ListStackRefactorsOutput({
    required this.stackRefactorSummaries,
    this.nextToken,
  });
  factory ListStackRefactorsOutput.fromXml(_s.XmlElement elem) {
    return ListStackRefactorsOutput(
      stackRefactorSummaries: _s
          .extractXmlChild(elem, 'StackRefactorSummaries')!
          .findElements('member')
          .map(StackRefactorSummary.fromXml)
          .toList(),
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
    );
  }

  Map<String, dynamic> toJson() {
    final stackRefactorSummaries = this.stackRefactorSummaries;
    final nextToken = this.nextToken;
    return {
      'StackRefactorSummaries': stackRefactorSummaries,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// The output for a <a>ListStackResources</a> action.
///
/// @nodoc
class ListStackResourcesOutput {
  /// If the output exceeds 1 MB, a string that identifies the next page of stack
  /// resources. If no additional page exists, this value is null.
  final String? nextToken;

  /// A list of <code>StackResourceSummary</code> structures.
  final List<StackResourceSummary>? stackResourceSummaries;

  ListStackResourcesOutput({
    this.nextToken,
    this.stackResourceSummaries,
  });
  factory ListStackResourcesOutput.fromXml(_s.XmlElement elem) {
    return ListStackResourcesOutput(
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      stackResourceSummaries: _s
          .extractXmlChild(elem, 'StackResourceSummaries')
          ?.let((elem) => elem
              .findElements('member')
              .map(StackResourceSummary.fromXml)
              .toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final stackResourceSummaries = this.stackResourceSummaries;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (stackResourceSummaries != null)
        'StackResourceSummaries': stackResourceSummaries,
    };
  }
}

/// The output for <a>ListStacks</a> action.
///
/// @nodoc
class ListStacksOutput {
  /// If the output exceeds 1 MB in size, a string that identifies the next page
  /// of stacks. If no additional page exists, this value is null.
  final String? nextToken;

  /// A list of <code>StackSummary</code> structures that contains information
  /// about the specified stacks.
  final List<StackSummary>? stackSummaries;

  ListStacksOutput({
    this.nextToken,
    this.stackSummaries,
  });
  factory ListStacksOutput.fromXml(_s.XmlElement elem) {
    return ListStacksOutput(
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      stackSummaries: _s.extractXmlChild(elem, 'StackSummaries')?.let((elem) =>
          elem.findElements('member').map(StackSummary.fromXml).toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final stackSummaries = this.stackSummaries;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (stackSummaries != null) 'StackSummaries': stackSummaries,
    };
  }
}

/// @nodoc
class ListStackSetAutoDeploymentTargetsOutput {
  /// If the request doesn't return all the remaining results,
  /// <code>NextToken</code> is set to a token. To retrieve the next set of
  /// results, call <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ListStackSetAutoDeploymentTargets.html">ListStackSetAutoDeploymentTargets</a>
  /// again and use that value for the <code>NextToken</code> parameter. If the
  /// request returns all results, <code>NextToken</code> is set to an empty
  /// string.
  final String? nextToken;

  /// An array of summaries of the deployment targets for the StackSet.
  final List<StackSetAutoDeploymentTargetSummary>? summaries;

  ListStackSetAutoDeploymentTargetsOutput({
    this.nextToken,
    this.summaries,
  });
  factory ListStackSetAutoDeploymentTargetsOutput.fromXml(_s.XmlElement elem) {
    return ListStackSetAutoDeploymentTargetsOutput(
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      summaries: _s.extractXmlChild(elem, 'Summaries')?.let((elem) => elem
          .findElements('member')
          .map(StackSetAutoDeploymentTargetSummary.fromXml)
          .toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final summaries = this.summaries;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (summaries != null) 'Summaries': summaries,
    };
  }
}

/// @nodoc
class ListStackSetOperationResultsOutput {
  /// If the request doesn't return all results, <code>NextToken</code> is set to
  /// a token. To retrieve the next set of results, call
  /// <code>ListOperationResults</code> again and assign that token to the request
  /// object's <code>NextToken</code> parameter. If there are no remaining
  /// results, <code>NextToken</code> is set to <code>null</code>.
  final String? nextToken;

  /// A list of <code>StackSetOperationResultSummary</code> structures that
  /// contain information about the specified operation results, for accounts and
  /// Amazon Web Services Regions that are included in the operation.
  final List<StackSetOperationResultSummary>? summaries;

  ListStackSetOperationResultsOutput({
    this.nextToken,
    this.summaries,
  });
  factory ListStackSetOperationResultsOutput.fromXml(_s.XmlElement elem) {
    return ListStackSetOperationResultsOutput(
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      summaries: _s.extractXmlChild(elem, 'Summaries')?.let((elem) => elem
          .findElements('member')
          .map(StackSetOperationResultSummary.fromXml)
          .toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final summaries = this.summaries;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (summaries != null) 'Summaries': summaries,
    };
  }
}

/// @nodoc
class ListStackSetOperationsOutput {
  /// If the request doesn't return all results, <code>NextToken</code> is set to
  /// a token. To retrieve the next set of results, call
  /// <code>ListOperationResults</code> again and assign that token to the request
  /// object's <code>NextToken</code> parameter. If there are no remaining
  /// results, <code>NextToken</code> is set to <code>null</code>.
  final String? nextToken;

  /// A list of <code>StackSetOperationSummary</code> structures that contain
  /// summary information about operations for the specified StackSet.
  final List<StackSetOperationSummary>? summaries;

  ListStackSetOperationsOutput({
    this.nextToken,
    this.summaries,
  });
  factory ListStackSetOperationsOutput.fromXml(_s.XmlElement elem) {
    return ListStackSetOperationsOutput(
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      summaries: _s.extractXmlChild(elem, 'Summaries')?.let((elem) => elem
          .findElements('member')
          .map(StackSetOperationSummary.fromXml)
          .toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final summaries = this.summaries;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (summaries != null) 'Summaries': summaries,
    };
  }
}

/// @nodoc
class ListStackSetsOutput {
  /// If the request doesn't return all of the remaining results,
  /// <code>NextToken</code> is set to a token. To retrieve the next set of
  /// results, call <code>ListStackInstances</code> again and assign that token to
  /// the request object's <code>NextToken</code> parameter. If the request
  /// returns all results, <code>NextToken</code> is set to <code>null</code>.
  final String? nextToken;

  /// A list of <code>StackSetSummary</code> structures that contain information
  /// about the user's StackSets.
  final List<StackSetSummary>? summaries;

  ListStackSetsOutput({
    this.nextToken,
    this.summaries,
  });
  factory ListStackSetsOutput.fromXml(_s.XmlElement elem) {
    return ListStackSetsOutput(
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      summaries: _s.extractXmlChild(elem, 'Summaries')?.let((elem) =>
          elem.findElements('member').map(StackSetSummary.fromXml).toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final summaries = this.summaries;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (summaries != null) 'Summaries': summaries,
    };
  }
}

/// @nodoc
class ListTypeRegistrationsOutput {
  /// If the request doesn't return all the remaining results,
  /// <code>NextToken</code> is set to a token. To retrieve the next set of
  /// results, call this action again and assign that token to the request
  /// object's <code>NextToken</code> parameter. If the request returns all
  /// results, <code>NextToken</code> is set to <code>null</code>.
  final String? nextToken;

  /// A list of extension registration tokens.
  ///
  /// Use <a>DescribeTypeRegistration</a> to return detailed information about a
  /// type registration request.
  final List<String>? registrationTokenList;

  ListTypeRegistrationsOutput({
    this.nextToken,
    this.registrationTokenList,
  });
  factory ListTypeRegistrationsOutput.fromXml(_s.XmlElement elem) {
    return ListTypeRegistrationsOutput(
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      registrationTokenList: _s
          .extractXmlChild(elem, 'RegistrationTokenList')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final registrationTokenList = this.registrationTokenList;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (registrationTokenList != null)
        'RegistrationTokenList': registrationTokenList,
    };
  }
}

/// @nodoc
class ListTypesOutput {
  /// If the request doesn't return all the remaining results,
  /// <code>NextToken</code> is set to a token. To retrieve the next set of
  /// results, call this action again and assign that token to the request
  /// object's <code>NextToken</code> parameter. If the request returns all
  /// results, <code>NextToken</code> is set to <code>null</code>.
  final String? nextToken;

  /// A list of <code>TypeSummary</code> structures that contain information about
  /// the specified extensions.
  final List<TypeSummary>? typeSummaries;

  ListTypesOutput({
    this.nextToken,
    this.typeSummaries,
  });
  factory ListTypesOutput.fromXml(_s.XmlElement elem) {
    return ListTypesOutput(
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      typeSummaries: _s.extractXmlChild(elem, 'TypeSummaries')?.let((elem) =>
          elem.findElements('member').map(TypeSummary.fromXml).toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final typeSummaries = this.typeSummaries;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (typeSummaries != null) 'TypeSummaries': typeSummaries,
    };
  }
}

/// @nodoc
class ListTypeVersionsOutput {
  /// If the request doesn't return all of the remaining results,
  /// <code>NextToken</code> is set to a token. To retrieve the next set of
  /// results, call this action again and assign that token to the request
  /// object's <code>NextToken</code> parameter. If the request returns all
  /// results, <code>NextToken</code> is set to <code>null</code>.
  final String? nextToken;

  /// A list of <code>TypeVersionSummary</code> structures that contain
  /// information about the specified extension's versions.
  final List<TypeVersionSummary>? typeVersionSummaries;

  ListTypeVersionsOutput({
    this.nextToken,
    this.typeVersionSummaries,
  });
  factory ListTypeVersionsOutput.fromXml(_s.XmlElement elem) {
    return ListTypeVersionsOutput(
      nextToken: _s.extractXmlStringValue(elem, 'NextToken'),
      typeVersionSummaries: _s
          .extractXmlChild(elem, 'TypeVersionSummaries')
          ?.let((elem) => elem
              .findElements('member')
              .map(TypeVersionSummary.fromXml)
              .toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final typeVersionSummaries = this.typeVersionSummaries;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (typeVersionSummaries != null)
        'TypeVersionSummaries': typeVersionSummaries,
    };
  }
}

/// @nodoc
class PublishTypeOutput {
  /// The Amazon Resource Name (ARN) assigned to the public extension upon
  /// publication.
  final String? publicTypeArn;

  PublishTypeOutput({
    this.publicTypeArn,
  });
  factory PublishTypeOutput.fromXml(_s.XmlElement elem) {
    return PublishTypeOutput(
      publicTypeArn: _s.extractXmlStringValue(elem, 'PublicTypeArn'),
    );
  }

  Map<String, dynamic> toJson() {
    final publicTypeArn = this.publicTypeArn;
    return {
      if (publicTypeArn != null) 'PublicTypeArn': publicTypeArn,
    };
  }
}

/// @nodoc
class RecordHandlerProgressOutput {
  RecordHandlerProgressOutput();
  factory RecordHandlerProgressOutput.fromXml(
      // ignore: avoid_unused_constructor_parameters
      _s.XmlElement elem) {
    return RecordHandlerProgressOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class RegisterPublisherOutput {
  /// The ID assigned this account by CloudFormation for publishing extensions.
  final String? publisherId;

  RegisterPublisherOutput({
    this.publisherId,
  });
  factory RegisterPublisherOutput.fromXml(_s.XmlElement elem) {
    return RegisterPublisherOutput(
      publisherId: _s.extractXmlStringValue(elem, 'PublisherId'),
    );
  }

  Map<String, dynamic> toJson() {
    final publisherId = this.publisherId;
    return {
      if (publisherId != null) 'PublisherId': publisherId,
    };
  }
}

/// @nodoc
class RegisterTypeOutput {
  /// The identifier for this registration request.
  ///
  /// Use this registration token when calling <a>DescribeTypeRegistration</a>,
  /// which returns information about the status and IDs of the extension
  /// registration.
  final String? registrationToken;

  RegisterTypeOutput({
    this.registrationToken,
  });
  factory RegisterTypeOutput.fromXml(_s.XmlElement elem) {
    return RegisterTypeOutput(
      registrationToken: _s.extractXmlStringValue(elem, 'RegistrationToken'),
    );
  }

  Map<String, dynamic> toJson() {
    final registrationToken = this.registrationToken;
    return {
      if (registrationToken != null) 'RegistrationToken': registrationToken,
    };
  }
}

/// @nodoc
class RollbackStackOutput {
  /// A unique identifier for this rollback operation that can be used to track
  /// the operation's progress and events.
  final String? operationId;

  /// Unique identifier of the stack.
  final String? stackId;

  RollbackStackOutput({
    this.operationId,
    this.stackId,
  });
  factory RollbackStackOutput.fromXml(_s.XmlElement elem) {
    return RollbackStackOutput(
      operationId: _s.extractXmlStringValue(elem, 'OperationId'),
      stackId: _s.extractXmlStringValue(elem, 'StackId'),
    );
  }

  Map<String, dynamic> toJson() {
    final operationId = this.operationId;
    final stackId = this.stackId;
    return {
      if (operationId != null) 'OperationId': operationId,
      if (stackId != null) 'StackId': stackId,
    };
  }
}

/// @nodoc
class SetTypeConfigurationOutput {
  /// The Amazon Resource Name (ARN) for the configuration data in this account
  /// and Region.
  ///
  /// Conditional: You must specify <code>ConfigurationArn</code>, or
  /// <code>Type</code> and <code>TypeName</code>.
  final String? configurationArn;

  SetTypeConfigurationOutput({
    this.configurationArn,
  });
  factory SetTypeConfigurationOutput.fromXml(_s.XmlElement elem) {
    return SetTypeConfigurationOutput(
      configurationArn: _s.extractXmlStringValue(elem, 'ConfigurationArn'),
    );
  }

  Map<String, dynamic> toJson() {
    final configurationArn = this.configurationArn;
    return {
      if (configurationArn != null) 'ConfigurationArn': configurationArn,
    };
  }
}

/// @nodoc
class SetTypeDefaultVersionOutput {
  SetTypeDefaultVersionOutput();
  factory SetTypeDefaultVersionOutput.fromXml(
      // ignore: avoid_unused_constructor_parameters
      _s.XmlElement elem) {
    return SetTypeDefaultVersionOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class StartResourceScanOutput {
  /// The Amazon Resource Name (ARN) of the resource scan. The format is
  /// <code>arn:${Partition}:cloudformation:${Region}:${Account}:resourceScan/${Id}</code>.
  /// An example is
  /// <code>arn:aws:cloudformation:<i>us-east-1</i>:<i>123456789012</i>:resourceScan/<i>f5b490f7-7ed4-428a-aa06-31ff25db0772</i>
  /// </code>.
  final String? resourceScanId;

  StartResourceScanOutput({
    this.resourceScanId,
  });
  factory StartResourceScanOutput.fromXml(_s.XmlElement elem) {
    return StartResourceScanOutput(
      resourceScanId: _s.extractXmlStringValue(elem, 'ResourceScanId'),
    );
  }

  Map<String, dynamic> toJson() {
    final resourceScanId = this.resourceScanId;
    return {
      if (resourceScanId != null) 'ResourceScanId': resourceScanId,
    };
  }
}

/// @nodoc
class StopStackSetOperationOutput {
  StopStackSetOperationOutput();
  factory StopStackSetOperationOutput.fromXml(
      // ignore: avoid_unused_constructor_parameters
      _s.XmlElement elem) {
    return StopStackSetOperationOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class TestTypeOutput {
  /// The Amazon Resource Name (ARN) of the extension.
  final String? typeVersionArn;

  TestTypeOutput({
    this.typeVersionArn,
  });
  factory TestTypeOutput.fromXml(_s.XmlElement elem) {
    return TestTypeOutput(
      typeVersionArn: _s.extractXmlStringValue(elem, 'TypeVersionArn'),
    );
  }

  Map<String, dynamic> toJson() {
    final typeVersionArn = this.typeVersionArn;
    return {
      if (typeVersionArn != null) 'TypeVersionArn': typeVersionArn,
    };
  }
}

/// @nodoc
class UpdateGeneratedTemplateOutput {
  /// The Amazon Resource Name (ARN) of the generated template. The format is
  /// <code>arn:${Partition}:cloudformation:${Region}:${Account}:generatedtemplate/${Id}</code>.
  /// For example,
  /// <code>arn:aws:cloudformation:<i>us-east-1</i>:<i>123456789012</i>:generatedtemplate/<i>2e8465c1-9a80-43ea-a3a3-4f2d692fe6dc</i>
  /// </code>.
  final String? generatedTemplateId;

  UpdateGeneratedTemplateOutput({
    this.generatedTemplateId,
  });
  factory UpdateGeneratedTemplateOutput.fromXml(_s.XmlElement elem) {
    return UpdateGeneratedTemplateOutput(
      generatedTemplateId:
          _s.extractXmlStringValue(elem, 'GeneratedTemplateId'),
    );
  }

  Map<String, dynamic> toJson() {
    final generatedTemplateId = this.generatedTemplateId;
    return {
      if (generatedTemplateId != null)
        'GeneratedTemplateId': generatedTemplateId,
    };
  }
}

/// The output for an <a>UpdateStack</a> action.
///
/// @nodoc
class UpdateStackOutput {
  /// A unique identifier for this update operation that can be used to track the
  /// operation's progress and events.
  final String? operationId;

  /// Unique identifier of the stack.
  final String? stackId;

  UpdateStackOutput({
    this.operationId,
    this.stackId,
  });
  factory UpdateStackOutput.fromXml(_s.XmlElement elem) {
    return UpdateStackOutput(
      operationId: _s.extractXmlStringValue(elem, 'OperationId'),
      stackId: _s.extractXmlStringValue(elem, 'StackId'),
    );
  }

  Map<String, dynamic> toJson() {
    final operationId = this.operationId;
    final stackId = this.stackId;
    return {
      if (operationId != null) 'OperationId': operationId,
      if (stackId != null) 'StackId': stackId,
    };
  }
}

/// @nodoc
class UpdateStackInstancesOutput {
  /// The unique identifier for this StackSet operation.
  final String? operationId;

  UpdateStackInstancesOutput({
    this.operationId,
  });
  factory UpdateStackInstancesOutput.fromXml(_s.XmlElement elem) {
    return UpdateStackInstancesOutput(
      operationId: _s.extractXmlStringValue(elem, 'OperationId'),
    );
  }

  Map<String, dynamic> toJson() {
    final operationId = this.operationId;
    return {
      if (operationId != null) 'OperationId': operationId,
    };
  }
}

/// @nodoc
class UpdateStackSetOutput {
  /// The unique ID for this StackSet operation.
  final String? operationId;

  UpdateStackSetOutput({
    this.operationId,
  });
  factory UpdateStackSetOutput.fromXml(_s.XmlElement elem) {
    return UpdateStackSetOutput(
      operationId: _s.extractXmlStringValue(elem, 'OperationId'),
    );
  }

  Map<String, dynamic> toJson() {
    final operationId = this.operationId;
    return {
      if (operationId != null) 'OperationId': operationId,
    };
  }
}

/// @nodoc
class UpdateTerminationProtectionOutput {
  /// The unique ID of the stack.
  final String? stackId;

  UpdateTerminationProtectionOutput({
    this.stackId,
  });
  factory UpdateTerminationProtectionOutput.fromXml(_s.XmlElement elem) {
    return UpdateTerminationProtectionOutput(
      stackId: _s.extractXmlStringValue(elem, 'StackId'),
    );
  }

  Map<String, dynamic> toJson() {
    final stackId = this.stackId;
    return {
      if (stackId != null) 'StackId': stackId,
    };
  }
}

/// The output for <a>ValidateTemplate</a> action.
///
/// @nodoc
class ValidateTemplateOutput {
  /// The capabilities found within the template. If your template contains IAM
  /// resources, you must specify the CAPABILITY_IAM or CAPABILITY_NAMED_IAM value
  /// for this parameter when you use the <a>CreateStack</a> or <a>UpdateStack</a>
  /// actions with your template; otherwise, those actions return an
  /// InsufficientCapabilities error.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html#using-iam-capabilities">Acknowledging
  /// IAM resources in CloudFormation templates</a>.
  final List<Capability>? capabilities;

  /// The list of resources that generated the values in the
  /// <code>Capabilities</code> response element.
  final String? capabilitiesReason;

  /// A list of the transforms that are declared in the template.
  final List<String>? declaredTransforms;

  /// The description found within the template.
  final String? description;

  /// A list of <code>TemplateParameter</code> structures.
  final List<TemplateParameter>? parameters;

  ValidateTemplateOutput({
    this.capabilities,
    this.capabilitiesReason,
    this.declaredTransforms,
    this.description,
    this.parameters,
  });
  factory ValidateTemplateOutput.fromXml(_s.XmlElement elem) {
    return ValidateTemplateOutput(
      capabilities: _s.extractXmlChild(elem, 'Capabilities')?.let((elem) => _s
          .extractXmlStringListValues(elem, 'member')
          .map(Capability.fromString)
          .toList()),
      capabilitiesReason: _s.extractXmlStringValue(elem, 'CapabilitiesReason'),
      declaredTransforms: _s
          .extractXmlChild(elem, 'DeclaredTransforms')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
      description: _s.extractXmlStringValue(elem, 'Description'),
      parameters: _s.extractXmlChild(elem, 'Parameters')?.let((elem) =>
          elem.findElements('member').map(TemplateParameter.fromXml).toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final capabilities = this.capabilities;
    final capabilitiesReason = this.capabilitiesReason;
    final declaredTransforms = this.declaredTransforms;
    final description = this.description;
    final parameters = this.parameters;
    return {
      if (capabilities != null)
        'Capabilities': capabilities.map((e) => e.value).toList(),
      if (capabilitiesReason != null) 'CapabilitiesReason': capabilitiesReason,
      if (declaredTransforms != null) 'DeclaredTransforms': declaredTransforms,
      if (description != null) 'Description': description,
      if (parameters != null) 'Parameters': parameters,
    };
  }
}

/// @nodoc
class Capability {
  static const capabilityIam = Capability._('CAPABILITY_IAM');
  static const capabilityNamedIam = Capability._('CAPABILITY_NAMED_IAM');
  static const capabilityAutoExpand = Capability._('CAPABILITY_AUTO_EXPAND');

  final String value;

  const Capability._(this.value);

  static const values = [
    capabilityIam,
    capabilityNamedIam,
    capabilityAutoExpand
  ];

  static Capability fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => Capability._(value));

  @override
  bool operator ==(other) => other is Capability && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The <code>TemplateParameter</code> data type.
///
/// @nodoc
class TemplateParameter {
  /// The default value associated with the parameter.
  final String? defaultValue;

  /// User defined description associated with the parameter.
  final String? description;

  /// Flag indicating whether the parameter should be displayed as plain text in
  /// logs and UIs.
  final bool? noEcho;

  /// The name associated with the parameter.
  final String? parameterKey;

  TemplateParameter({
    this.defaultValue,
    this.description,
    this.noEcho,
    this.parameterKey,
  });
  factory TemplateParameter.fromXml(_s.XmlElement elem) {
    return TemplateParameter(
      defaultValue: _s.extractXmlStringValue(elem, 'DefaultValue'),
      description: _s.extractXmlStringValue(elem, 'Description'),
      noEcho: _s.extractXmlBoolValue(elem, 'NoEcho'),
      parameterKey: _s.extractXmlStringValue(elem, 'ParameterKey'),
    );
  }

  Map<String, dynamic> toJson() {
    final defaultValue = this.defaultValue;
    final description = this.description;
    final noEcho = this.noEcho;
    final parameterKey = this.parameterKey;
    return {
      if (defaultValue != null) 'DefaultValue': defaultValue,
      if (description != null) 'Description': description,
      if (noEcho != null) 'NoEcho': noEcho,
      if (parameterKey != null) 'ParameterKey': parameterKey,
    };
  }
}

/// The user-specified preferences for how CloudFormation performs a StackSet
/// operation.
///
/// For more information about maximum concurrent accounts and failure
/// tolerance, see <a
/// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-concepts.html#stackset-ops-options">StackSet
/// operation options</a>.
/// <note>
/// <code>StackSetOperationPreferences</code> don't apply to
/// <code>AutoDeployment</code>, even if it's enabled.
/// </note>
///
/// @nodoc
class StackSetOperationPreferences {
  /// Specifies how the concurrency level behaves during the operation execution.
  ///
  /// <ul>
  /// <li>
  /// <code>STRICT_FAILURE_TOLERANCE</code>: This option dynamically lowers the
  /// concurrency level to ensure the number of failed accounts never exceeds the
  /// value of <code>FailureToleranceCount</code> +1. The initial actual
  /// concurrency is set to the lower of either the value of the
  /// <code>MaxConcurrentCount</code>, or the value of
  /// <code>FailureToleranceCount</code> +1. The actual concurrency is then
  /// reduced proportionally by the number of failures. This is the default
  /// behavior.
  ///
  /// If failure tolerance or Maximum concurrent accounts are set to percentages,
  /// the behavior is similar.
  /// </li>
  /// <li>
  /// <code>SOFT_FAILURE_TOLERANCE</code>: This option decouples
  /// <code>FailureToleranceCount</code> from the actual concurrency. This allows
  /// StackSet operations to run at the concurrency level set by the
  /// <code>MaxConcurrentCount</code> value, or
  /// <code>MaxConcurrentPercentage</code>, regardless of the number of failures.
  /// </li>
  /// </ul>
  final ConcurrencyMode? concurrencyMode;

  /// The number of accounts per Region this operation can fail in before
  /// CloudFormation stops the operation in that Region. If the operation is
  /// stopped in a Region, CloudFormation doesn't attempt the operation in any
  /// subsequent Regions.
  ///
  /// You can specify either <code>FailureToleranceCount</code> or
  /// <code>FailureTolerancePercentage</code>, but not both.
  ///
  /// By default, <code>0</code> is specified.
  final int? failureToleranceCount;

  /// The percentage of accounts per Region this stack operation can fail in
  /// before CloudFormation stops the operation in that Region. If the operation
  /// is stopped in a Region, CloudFormation doesn't attempt the operation in any
  /// subsequent Regions.
  ///
  /// When calculating the number of accounts based on the specified percentage,
  /// CloudFormation rounds <i>down</i> to the next whole number.
  ///
  /// You can specify either <code>FailureToleranceCount</code> or
  /// <code>FailureTolerancePercentage</code>, but not both.
  ///
  /// By default, <code>0</code> is specified.
  final int? failureTolerancePercentage;

  /// The maximum number of accounts in which to perform this operation at one
  /// time. This can depend on the value of <code>FailureToleranceCount</code>
  /// depending on your <code>ConcurrencyMode</code>.
  /// <code>MaxConcurrentCount</code> is at most one more than the
  /// <code>FailureToleranceCount</code> if you're using
  /// <code>STRICT_FAILURE_TOLERANCE</code>.
  ///
  /// Note that this setting lets you specify the <i>maximum</i> for operations.
  /// For large deployments, under certain circumstances the actual number of
  /// accounts acted upon concurrently may be lower due to service throttling.
  ///
  /// You can specify either <code>MaxConcurrentCount</code> or
  /// <code>MaxConcurrentPercentage</code>, but not both.
  ///
  /// By default, <code>1</code> is specified.
  final int? maxConcurrentCount;

  /// The maximum percentage of accounts in which to perform this operation at one
  /// time.
  ///
  /// When calculating the number of accounts based on the specified percentage,
  /// CloudFormation rounds down to the next whole number. This is true except in
  /// cases where rounding down would result is zero. In this case, CloudFormation
  /// sets the number as one instead.
  ///
  /// Note that this setting lets you specify the <i>maximum</i> for operations.
  /// For large deployments, under certain circumstances the actual number of
  /// accounts acted upon concurrently may be lower due to service throttling.
  ///
  /// You can specify either <code>MaxConcurrentCount</code> or
  /// <code>MaxConcurrentPercentage</code>, but not both.
  ///
  /// By default, <code>1</code> is specified.
  final int? maxConcurrentPercentage;

  /// The concurrency type of deploying StackSets operations in Regions, could be
  /// in parallel or one Region at a time.
  final RegionConcurrencyType? regionConcurrencyType;

  /// The order of the Regions where you want to perform the stack operation.
  final List<String>? regionOrder;

  StackSetOperationPreferences({
    this.concurrencyMode,
    this.failureToleranceCount,
    this.failureTolerancePercentage,
    this.maxConcurrentCount,
    this.maxConcurrentPercentage,
    this.regionConcurrencyType,
    this.regionOrder,
  });
  factory StackSetOperationPreferences.fromXml(_s.XmlElement elem) {
    return StackSetOperationPreferences(
      concurrencyMode: _s
          .extractXmlStringValue(elem, 'ConcurrencyMode')
          ?.let(ConcurrencyMode.fromString),
      failureToleranceCount:
          _s.extractXmlIntValue(elem, 'FailureToleranceCount'),
      failureTolerancePercentage:
          _s.extractXmlIntValue(elem, 'FailureTolerancePercentage'),
      maxConcurrentCount: _s.extractXmlIntValue(elem, 'MaxConcurrentCount'),
      maxConcurrentPercentage:
          _s.extractXmlIntValue(elem, 'MaxConcurrentPercentage'),
      regionConcurrencyType: _s
          .extractXmlStringValue(elem, 'RegionConcurrencyType')
          ?.let(RegionConcurrencyType.fromString),
      regionOrder: _s
          .extractXmlChild(elem, 'RegionOrder')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
    );
  }

  Map<String, dynamic> toJson() {
    final concurrencyMode = this.concurrencyMode;
    final failureToleranceCount = this.failureToleranceCount;
    final failureTolerancePercentage = this.failureTolerancePercentage;
    final maxConcurrentCount = this.maxConcurrentCount;
    final maxConcurrentPercentage = this.maxConcurrentPercentage;
    final regionConcurrencyType = this.regionConcurrencyType;
    final regionOrder = this.regionOrder;
    return {
      if (concurrencyMode != null) 'ConcurrencyMode': concurrencyMode.value,
      if (failureToleranceCount != null)
        'FailureToleranceCount': failureToleranceCount,
      if (failureTolerancePercentage != null)
        'FailureTolerancePercentage': failureTolerancePercentage,
      if (maxConcurrentCount != null) 'MaxConcurrentCount': maxConcurrentCount,
      if (maxConcurrentPercentage != null)
        'MaxConcurrentPercentage': maxConcurrentPercentage,
      if (regionConcurrencyType != null)
        'RegionConcurrencyType': regionConcurrencyType.value,
      if (regionOrder != null) 'RegionOrder': regionOrder,
    };
  }

  Map<String, String> toQueryMap() {
    final concurrencyMode = this.concurrencyMode;
    final failureToleranceCount = this.failureToleranceCount;
    final failureTolerancePercentage = this.failureTolerancePercentage;
    final maxConcurrentCount = this.maxConcurrentCount;
    final maxConcurrentPercentage = this.maxConcurrentPercentage;
    final regionConcurrencyType = this.regionConcurrencyType;
    final regionOrder = this.regionOrder;
    return {
      if (concurrencyMode != null) 'ConcurrencyMode': concurrencyMode.value,
      if (failureToleranceCount != null)
        'FailureToleranceCount': failureToleranceCount.toString(),
      if (failureTolerancePercentage != null)
        'FailureTolerancePercentage': failureTolerancePercentage.toString(),
      if (maxConcurrentCount != null)
        'MaxConcurrentCount': maxConcurrentCount.toString(),
      if (maxConcurrentPercentage != null)
        'MaxConcurrentPercentage': maxConcurrentPercentage.toString(),
      if (regionConcurrencyType != null)
        'RegionConcurrencyType': regionConcurrencyType.value,
      if (regionOrder != null)
        if (regionOrder.isEmpty)
          'RegionOrder': ''
        else
          for (var i1 = 0; i1 < regionOrder.length; i1++)
            'RegionOrder.member.${i1 + 1}': regionOrder[i1],
    };
  }
}

/// Specifies the Organizations accounts where you want to create, update, or
/// delete stack instances. You can target either your entire organization or
/// specific accounts using organizational units (OUs) and account filter
/// options.
///
/// CloudFormation doesn't deploy stack instances to the organization management
/// account, even if the organization management account is in your organization
/// or in an OU in your organization.
///
/// When performing create operations, if you specify both
/// <code>OrganizationalUnitIds</code> and <code>Accounts</code>, you must also
/// specify the <code>AccountFilterType</code> property.
///
/// @nodoc
class DeploymentTargets {
  /// Refines which accounts will have stack operations performed on them by
  /// specifying how to use the <code>Accounts</code> and
  /// <code>OrganizationalUnitIds</code> properties together.
  ///
  /// The following values determine how CloudFormation selects target accounts:
  ///
  /// <ul>
  /// <li>
  /// <code>INTERSECTION</code>: Performs stack operations only on specific
  /// individual accounts within the selected OUs. Only accounts that are both
  /// specified in the <code>Accounts</code> property and belong to the specified
  /// OUs will be targeted.
  /// </li>
  /// <li>
  /// <code>DIFFERENCE</code>: Performs stack operations on all accounts in the
  /// selected OUs except for specific accounts listed in the
  /// <code>Accounts</code> property. This enables you to exclude certain accounts
  /// within an OU, such as suspended accounts.
  /// </li>
  /// <li>
  /// <code>UNION</code>: Performs stack operations on the specified OUs plus
  /// additional individual accounts listed in the <code>Accounts</code> property.
  /// This is the default value if <code>AccountFilterType</code> is not provided.
  /// This lets you target an entire OU and individual accounts from a different
  /// OU in one request. Note that <code>UNION</code> is not supported for
  /// <code>CreateStackInstances</code> operations.
  /// </li>
  /// <li>
  /// <code>NONE</code>: Performs stack operations on all accounts in the
  /// specified organizational units (OUs).
  /// </li>
  /// </ul>
  final AccountFilterType? accountFilterType;

  /// The Amazon Web Services account IDs where you want to perform stack
  /// operations. How these accounts are used depends on the
  /// <code>AccountFilterType</code> property.
  ///
  /// If you have many account numbers, you can provide those accounts using the
  /// <code>AccountsUrl</code> property instead.
  final List<String>? accounts;

  /// The Amazon S3 URL path to a file that contains a list of Amazon Web Services
  /// account IDs. The file format must be either <code>.csv</code> or
  /// <code>.txt</code>, and the data can be comma-separated or
  /// new-line-separated. There is currently a 10MB limit for the data
  /// (approximately 800,000 accounts).
  ///
  /// This property serves the same purpose as <code>Accounts</code> but allows
  /// you to specify a large number of accounts.
  final String? accountsUrl;

  /// The organization root ID or organizational unit (OU) IDs where you want to
  /// perform stack operations. CloudFormation will perform operations on accounts
  /// within these OUs and their child OUs.
  final List<String>? organizationalUnitIds;

  DeploymentTargets({
    this.accountFilterType,
    this.accounts,
    this.accountsUrl,
    this.organizationalUnitIds,
  });
  factory DeploymentTargets.fromXml(_s.XmlElement elem) {
    return DeploymentTargets(
      accountFilterType: _s
          .extractXmlStringValue(elem, 'AccountFilterType')
          ?.let(AccountFilterType.fromString),
      accounts: _s
          .extractXmlChild(elem, 'Accounts')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
      accountsUrl: _s.extractXmlStringValue(elem, 'AccountsUrl'),
      organizationalUnitIds: _s
          .extractXmlChild(elem, 'OrganizationalUnitIds')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
    );
  }

  Map<String, dynamic> toJson() {
    final accountFilterType = this.accountFilterType;
    final accounts = this.accounts;
    final accountsUrl = this.accountsUrl;
    final organizationalUnitIds = this.organizationalUnitIds;
    return {
      if (accountFilterType != null)
        'AccountFilterType': accountFilterType.value,
      if (accounts != null) 'Accounts': accounts,
      if (accountsUrl != null) 'AccountsUrl': accountsUrl,
      if (organizationalUnitIds != null)
        'OrganizationalUnitIds': organizationalUnitIds,
    };
  }

  Map<String, String> toQueryMap() {
    final accountFilterType = this.accountFilterType;
    final accounts = this.accounts;
    final accountsUrl = this.accountsUrl;
    final organizationalUnitIds = this.organizationalUnitIds;
    return {
      if (accountFilterType != null)
        'AccountFilterType': accountFilterType.value,
      if (accounts != null)
        if (accounts.isEmpty)
          'Accounts': ''
        else
          for (var i1 = 0; i1 < accounts.length; i1++)
            'Accounts.member.${i1 + 1}': accounts[i1],
      if (accountsUrl != null) 'AccountsUrl': accountsUrl,
      if (organizationalUnitIds != null)
        if (organizationalUnitIds.isEmpty)
          'OrganizationalUnitIds': ''
        else
          for (var i1 = 0; i1 < organizationalUnitIds.length; i1++)
            'OrganizationalUnitIds.member.${i1 + 1}': organizationalUnitIds[i1],
    };
  }
}

/// @nodoc
class PermissionModels {
  static const serviceManaged = PermissionModels._('SERVICE_MANAGED');
  static const selfManaged = PermissionModels._('SELF_MANAGED');

  final String value;

  const PermissionModels._(this.value);

  static const values = [serviceManaged, selfManaged];

  static PermissionModels fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PermissionModels._(value));

  @override
  bool operator ==(other) => other is PermissionModels && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes whether StackSets automatically deploys to Organizations accounts
/// that are added to a target organization or organizational unit (OU). For
/// more information, see <a
/// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-manage-auto-deployment.html">Enable
/// or disable automatic deployments for StackSets in Organizations</a> in the
/// <i>CloudFormation User Guide</i>.
///
/// @nodoc
class AutoDeployment {
  /// A list of StackSet ARNs that this StackSet depends on for auto-deployment
  /// operations. When auto-deployment is triggered, operations will be sequenced
  /// to ensure all dependencies complete successfully before this StackSet's
  /// operation begins.
  final List<String>? dependsOn;

  /// If set to <code>true</code>, StackSets automatically deploys additional
  /// stack instances to Organizations accounts that are added to a target
  /// organization or organizational unit (OU) in the specified Regions. If an
  /// account is removed from a target organization or OU, StackSets deletes stack
  /// instances from the account in the specified Regions.
  final bool? enabled;

  /// If set to <code>true</code>, stack resources are retained when an account is
  /// removed from a target organization or OU. If set to <code>false</code>,
  /// stack resources are deleted. Specify only if <code>Enabled</code> is set to
  /// <code>True</code>.
  final bool? retainStacksOnAccountRemoval;

  AutoDeployment({
    this.dependsOn,
    this.enabled,
    this.retainStacksOnAccountRemoval,
  });
  factory AutoDeployment.fromXml(_s.XmlElement elem) {
    return AutoDeployment(
      dependsOn: _s
          .extractXmlChild(elem, 'DependsOn')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
      enabled: _s.extractXmlBoolValue(elem, 'Enabled'),
      retainStacksOnAccountRemoval:
          _s.extractXmlBoolValue(elem, 'RetainStacksOnAccountRemoval'),
    );
  }

  Map<String, dynamic> toJson() {
    final dependsOn = this.dependsOn;
    final enabled = this.enabled;
    final retainStacksOnAccountRemoval = this.retainStacksOnAccountRemoval;
    return {
      if (dependsOn != null) 'DependsOn': dependsOn,
      if (enabled != null) 'Enabled': enabled,
      if (retainStacksOnAccountRemoval != null)
        'RetainStacksOnAccountRemoval': retainStacksOnAccountRemoval,
    };
  }

  Map<String, String> toQueryMap() {
    final dependsOn = this.dependsOn;
    final enabled = this.enabled;
    final retainStacksOnAccountRemoval = this.retainStacksOnAccountRemoval;
    return {
      if (dependsOn != null)
        if (dependsOn.isEmpty)
          'DependsOn': ''
        else
          for (var i1 = 0; i1 < dependsOn.length; i1++)
            'DependsOn.member.${i1 + 1}': dependsOn[i1],
      if (enabled != null) 'Enabled': enabled.toString(),
      if (retainStacksOnAccountRemoval != null)
        'RetainStacksOnAccountRemoval': retainStacksOnAccountRemoval.toString(),
    };
  }
}

/// @nodoc
class CallAs {
  static const self = CallAs._('SELF');
  static const delegatedAdmin = CallAs._('DELEGATED_ADMIN');

  final String value;

  const CallAs._(this.value);

  static const values = [self, delegatedAdmin];

  static CallAs fromString(String value) =>
      values.firstWhere((e) => e.value == value, orElse: () => CallAs._(value));

  @override
  bool operator ==(other) => other is CallAs && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes whether StackSets performs non-conflicting operations concurrently
/// and queues conflicting operations.
///
/// @nodoc
class ManagedExecution {
  /// When <code>true</code>, CloudFormation performs non-conflicting operations
  /// concurrently and queues conflicting operations. After conflicting operations
  /// finish, CloudFormation starts queued operations in request order.
  /// <note>
  /// If there are already running or queued operations, CloudFormation queues all
  /// incoming operations even if they are non-conflicting.
  ///
  /// You can't modify your StackSet's execution configuration while there are
  /// running or queued operations for that StackSet.
  /// </note>
  /// When <code>false</code> (default), StackSets performs one operation at a
  /// time in request order.
  final bool? active;

  ManagedExecution({
    this.active,
  });
  factory ManagedExecution.fromXml(_s.XmlElement elem) {
    return ManagedExecution(
      active: _s.extractXmlBoolValue(elem, 'Active'),
    );
  }

  Map<String, dynamic> toJson() {
    final active = this.active;
    return {
      if (active != null) 'Active': active,
    };
  }

  Map<String, String> toQueryMap() {
    final active = this.active;
    return {
      if (active != null) 'Active': active.toString(),
    };
  }
}

/// @nodoc
class AccountFilterType {
  static const none = AccountFilterType._('NONE');
  static const intersection = AccountFilterType._('INTERSECTION');
  static const difference = AccountFilterType._('DIFFERENCE');
  static const union = AccountFilterType._('UNION');

  final String value;

  const AccountFilterType._(this.value);

  static const values = [none, intersection, difference, union];

  static AccountFilterType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AccountFilterType._(value));

  @override
  bool operator ==(other) => other is AccountFilterType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class RegionConcurrencyType {
  static const sequential = RegionConcurrencyType._('SEQUENTIAL');
  static const parallel = RegionConcurrencyType._('PARALLEL');

  final String value;

  const RegionConcurrencyType._(this.value);

  static const values = [sequential, parallel];

  static RegionConcurrencyType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => RegionConcurrencyType._(value));

  @override
  bool operator ==(other) =>
      other is RegionConcurrencyType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ConcurrencyMode {
  static const strictFailureTolerance =
      ConcurrencyMode._('STRICT_FAILURE_TOLERANCE');
  static const softFailureTolerance =
      ConcurrencyMode._('SOFT_FAILURE_TOLERANCE');

  final String value;

  const ConcurrencyMode._(this.value);

  static const values = [strictFailureTolerance, softFailureTolerance];

  static ConcurrencyMode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ConcurrencyMode._(value));

  @override
  bool operator ==(other) => other is ConcurrencyMode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The Tag type enables you to specify a key-value pair that can be used to
/// store information about an CloudFormation stack.
///
/// @nodoc
class Tag {
  /// A string used to identify this tag. You can specify a maximum of 128
  /// characters for a tag key. Tags owned by Amazon Web Services have the
  /// reserved prefix: <code>aws:</code>.
  final String key;

  /// A string that contains the value for this tag. You can specify a maximum of
  /// 256 characters for a tag value.
  final String value;

  Tag({
    required this.key,
    required this.value,
  });
  factory Tag.fromXml(_s.XmlElement elem) {
    return Tag(
      key: _s.extractXmlStringValue(elem, 'Key')!,
      value: _s.extractXmlStringValue(elem, 'Value')!,
    );
  }

  Map<String, dynamic> toJson() {
    final key = this.key;
    final value = this.value;
    return {
      'Key': key,
      'Value': value,
    };
  }

  Map<String, String> toQueryMap() {
    final key = this.key;
    final value = this.value;
    return {
      'Key': key,
      'Value': value,
    };
  }
}

/// The <code>Parameter</code> data type.
///
/// @nodoc
class Parameter {
  /// The key associated with the parameter. If you don't specify a key and value
  /// for a particular parameter, CloudFormation uses the default value that's
  /// specified in your template.
  final String? parameterKey;

  /// The input value associated with the parameter.
  final String? parameterValue;

  /// Read-only. The value that corresponds to a Systems Manager parameter key.
  /// This field is returned only for Systems Manager parameter types in the
  /// template. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/cloudformation-supplied-parameter-types.html">Specify
  /// existing resources at runtime with CloudFormation-supplied parameter
  /// types</a> in the <i>CloudFormation User Guide</i>.
  final String? resolvedValue;

  /// During a stack update, use the existing parameter value that the stack is
  /// using for a given parameter key. If you specify <code>true</code>, do not
  /// specify a parameter value.
  final bool? usePreviousValue;

  Parameter({
    this.parameterKey,
    this.parameterValue,
    this.resolvedValue,
    this.usePreviousValue,
  });
  factory Parameter.fromXml(_s.XmlElement elem) {
    return Parameter(
      parameterKey: _s.extractXmlStringValue(elem, 'ParameterKey'),
      parameterValue: _s.extractXmlStringValue(elem, 'ParameterValue'),
      resolvedValue: _s.extractXmlStringValue(elem, 'ResolvedValue'),
      usePreviousValue: _s.extractXmlBoolValue(elem, 'UsePreviousValue'),
    );
  }

  Map<String, dynamic> toJson() {
    final parameterKey = this.parameterKey;
    final parameterValue = this.parameterValue;
    final resolvedValue = this.resolvedValue;
    final usePreviousValue = this.usePreviousValue;
    return {
      if (parameterKey != null) 'ParameterKey': parameterKey,
      if (parameterValue != null) 'ParameterValue': parameterValue,
      if (resolvedValue != null) 'ResolvedValue': resolvedValue,
      if (usePreviousValue != null) 'UsePreviousValue': usePreviousValue,
    };
  }

  Map<String, String> toQueryMap() {
    final parameterKey = this.parameterKey;
    final parameterValue = this.parameterValue;
    final resolvedValue = this.resolvedValue;
    final usePreviousValue = this.usePreviousValue;
    return {
      if (parameterKey != null) 'ParameterKey': parameterKey,
      if (parameterValue != null) 'ParameterValue': parameterValue,
      if (resolvedValue != null) 'ResolvedValue': resolvedValue,
      if (usePreviousValue != null)
        'UsePreviousValue': usePreviousValue.toString(),
    };
  }
}

/// Structure that contains the rollback triggers for CloudFormation to monitor
/// during stack creation and updating operations, and for the specified
/// monitoring period afterwards.
///
/// Rollback triggers enable you to have CloudFormation monitor the state of
/// your application during stack creation and updating, and to roll back that
/// operation if the application breaches the threshold of any of the alarms
/// you've specified. For more information, see <a
/// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-rollback-triggers.html">Roll
/// back your CloudFormation stack on alarm breach with rollback triggers</a>.
///
/// @nodoc
class RollbackConfiguration {
  /// The amount of time, in minutes, during which CloudFormation should monitor
  /// all the rollback triggers after the stack creation or update operation
  /// deploys all necessary resources.
  ///
  /// The default is 0 minutes.
  ///
  /// If you specify a monitoring period but don't specify any rollback triggers,
  /// CloudFormation still waits the specified period of time before cleaning up
  /// old resources after update operations. You can use this monitoring period to
  /// perform any manual stack validation desired, and manually cancel the stack
  /// creation or update (using <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_CancelUpdateStack.html">CancelUpdateStack</a>,
  /// for example) as necessary.
  ///
  /// If you specify 0 for this parameter, CloudFormation still monitors the
  /// specified rollback triggers during stack creation and update operations.
  /// Then, for update operations, it begins disposing of old resources
  /// immediately once the operation completes.
  final int? monitoringTimeInMinutes;

  /// The triggers to monitor during stack creation or update actions.
  ///
  /// By default, CloudFormation saves the rollback triggers specified for a stack
  /// and applies them to any subsequent update operations for the stack, unless
  /// you specify otherwise. If you do specify rollback triggers for this
  /// parameter, those triggers replace any list of triggers previously specified
  /// for the stack. This means:
  ///
  /// <ul>
  /// <li>
  /// To use the rollback triggers previously specified for this stack, if any,
  /// don't specify this parameter.
  /// </li>
  /// <li>
  /// To specify new or updated rollback triggers, you must specify <i>all</i> the
  /// triggers that you want used for this stack, even triggers you've specified
  /// before (for example, when creating the stack or during a previous stack
  /// update). Any triggers that you don't include in the updated list of triggers
  /// are no longer applied to the stack.
  /// </li>
  /// <li>
  /// To remove all currently specified triggers, specify an empty list for this
  /// parameter.
  /// </li>
  /// </ul>
  /// If a specified trigger is missing, the entire stack operation fails and is
  /// rolled back.
  final List<RollbackTrigger>? rollbackTriggers;

  RollbackConfiguration({
    this.monitoringTimeInMinutes,
    this.rollbackTriggers,
  });
  factory RollbackConfiguration.fromXml(_s.XmlElement elem) {
    return RollbackConfiguration(
      monitoringTimeInMinutes:
          _s.extractXmlIntValue(elem, 'MonitoringTimeInMinutes'),
      rollbackTriggers: _s.extractXmlChild(elem, 'RollbackTriggers')?.let(
          (elem) => elem
              .findElements('member')
              .map(RollbackTrigger.fromXml)
              .toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final monitoringTimeInMinutes = this.monitoringTimeInMinutes;
    final rollbackTriggers = this.rollbackTriggers;
    return {
      if (monitoringTimeInMinutes != null)
        'MonitoringTimeInMinutes': monitoringTimeInMinutes,
      if (rollbackTriggers != null) 'RollbackTriggers': rollbackTriggers,
    };
  }

  Map<String, String> toQueryMap() {
    final monitoringTimeInMinutes = this.monitoringTimeInMinutes;
    final rollbackTriggers = this.rollbackTriggers;
    return {
      if (monitoringTimeInMinutes != null)
        'MonitoringTimeInMinutes': monitoringTimeInMinutes.toString(),
      if (rollbackTriggers != null)
        if (rollbackTriggers.isEmpty)
          'RollbackTriggers': ''
        else
          for (var i1 = 0; i1 < rollbackTriggers.length; i1++)
            for (var e3 in rollbackTriggers[i1].toQueryMap().entries)
              'RollbackTriggers.member.${i1 + 1}.${e3.key}': e3.value,
    };
  }
}

/// The deployment configuration for a stack operation, including the deployment
/// mode.
///
/// @nodoc
class DeploymentConfig {
  /// Specifies whether to disable rollback of the stack if the stack operation
  /// fails.
  ///
  /// Default: <code>false</code>
  final bool? disableRollback;

  /// Specifies the deployment mode for the stack operation. Possible values are:
  ///
  /// <ul>
  /// <li>
  /// <code>STANDARD</code> - Use the standard deployment behavior, ensuring
  /// resources are ready to serve traffic before completing the operation. This
  /// is the default. You do not need to specify this value explicitly.
  /// </li>
  /// <li>
  /// <code>EXPRESS</code> - Complete the stack operation when resource
  /// configuration is applied, without waiting for resources to become ready to
  /// serve traffic. Resources continue becoming ready in the background.
  /// </li>
  /// </ul>
  final DeploymentConfigMode? mode;

  DeploymentConfig({
    this.disableRollback,
    this.mode,
  });
  factory DeploymentConfig.fromXml(_s.XmlElement elem) {
    return DeploymentConfig(
      disableRollback: _s.extractXmlBoolValue(elem, 'DisableRollback'),
      mode: _s
          .extractXmlStringValue(elem, 'Mode')
          ?.let(DeploymentConfigMode.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final disableRollback = this.disableRollback;
    final mode = this.mode;
    return {
      if (disableRollback != null) 'DisableRollback': disableRollback,
      if (mode != null) 'Mode': mode.value,
    };
  }

  Map<String, String> toQueryMap() {
    final disableRollback = this.disableRollback;
    final mode = this.mode;
    return {
      if (disableRollback != null)
        'DisableRollback': disableRollback.toString(),
      if (mode != null) 'Mode': mode.value,
    };
  }
}

/// @nodoc
class DeploymentConfigMode {
  static const standard = DeploymentConfigMode._('STANDARD');
  static const express = DeploymentConfigMode._('EXPRESS');

  final String value;

  const DeploymentConfigMode._(this.value);

  static const values = [standard, express];

  static DeploymentConfigMode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DeploymentConfigMode._(value));

  @override
  bool operator ==(other) =>
      other is DeploymentConfigMode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A rollback trigger CloudFormation monitors during creation and updating of
/// stacks. If any of the alarms you specify goes to ALARM state during the
/// stack operation or within the specified monitoring period afterwards,
/// CloudFormation rolls back the entire stack operation.
///
/// @nodoc
class RollbackTrigger {
  /// The Amazon Resource Name (ARN) of the rollback trigger.
  ///
  /// If a specified trigger is missing, the entire stack operation fails and is
  /// rolled back.
  final String arn;

  /// The resource type of the rollback trigger. Specify either <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-cloudwatch-alarm.html">AWS::CloudWatch::Alarm</a>
  /// or <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/TemplateReference/aws-resource-cloudwatch-compositealarm.html">AWS::CloudWatch::CompositeAlarm</a>
  /// resource types.
  final String type;

  RollbackTrigger({
    required this.arn,
    required this.type,
  });
  factory RollbackTrigger.fromXml(_s.XmlElement elem) {
    return RollbackTrigger(
      arn: _s.extractXmlStringValue(elem, 'Arn')!,
      type: _s.extractXmlStringValue(elem, 'Type')!,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final type = this.type;
    return {
      'Arn': arn,
      'Type': type,
    };
  }

  Map<String, String> toQueryMap() {
    final arn = this.arn;
    final type = this.type;
    return {
      'Arn': arn,
      'Type': type,
    };
  }
}

/// The configuration details of a generated template.
///
/// @nodoc
class TemplateConfiguration {
  /// The <code>DeletionPolicy</code> assigned to resources in the generated
  /// template. Supported values are:
  ///
  /// <ul>
  /// <li>
  /// <code>DELETE</code> - delete all resources when the stack is deleted.
  /// </li>
  /// <li>
  /// <code>RETAIN</code> - retain all resources when the stack is deleted.
  /// </li>
  /// </ul>
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-attribute-deletionpolicy.html">DeletionPolicy
  /// attribute</a> in the <i>CloudFormation User Guide</i>.
  final GeneratedTemplateDeletionPolicy? deletionPolicy;

  /// The <code>UpdateReplacePolicy</code> assigned to resources in the generated
  /// template. Supported values are:
  ///
  /// <ul>
  /// <li>
  /// <code>DELETE</code> - delete all resources when the resource is replaced
  /// during an update operation.
  /// </li>
  /// <li>
  /// <code>RETAIN</code> - retain all resources when the resource is replaced
  /// during an update operation.
  /// </li>
  /// </ul>
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-attribute-updatereplacepolicy.html">UpdateReplacePolicy
  /// attribute</a> in the <i>CloudFormation User Guide</i>.
  final GeneratedTemplateUpdateReplacePolicy? updateReplacePolicy;

  TemplateConfiguration({
    this.deletionPolicy,
    this.updateReplacePolicy,
  });
  factory TemplateConfiguration.fromXml(_s.XmlElement elem) {
    return TemplateConfiguration(
      deletionPolicy: _s
          .extractXmlStringValue(elem, 'DeletionPolicy')
          ?.let(GeneratedTemplateDeletionPolicy.fromString),
      updateReplacePolicy: _s
          .extractXmlStringValue(elem, 'UpdateReplacePolicy')
          ?.let(GeneratedTemplateUpdateReplacePolicy.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final deletionPolicy = this.deletionPolicy;
    final updateReplacePolicy = this.updateReplacePolicy;
    return {
      if (deletionPolicy != null) 'DeletionPolicy': deletionPolicy.value,
      if (updateReplacePolicy != null)
        'UpdateReplacePolicy': updateReplacePolicy.value,
    };
  }

  Map<String, String> toQueryMap() {
    final deletionPolicy = this.deletionPolicy;
    final updateReplacePolicy = this.updateReplacePolicy;
    return {
      if (deletionPolicy != null) 'DeletionPolicy': deletionPolicy.value,
      if (updateReplacePolicy != null)
        'UpdateReplacePolicy': updateReplacePolicy.value,
    };
  }
}

/// @nodoc
class GeneratedTemplateDeletionPolicy {
  static const delete = GeneratedTemplateDeletionPolicy._('DELETE');
  static const retain = GeneratedTemplateDeletionPolicy._('RETAIN');

  final String value;

  const GeneratedTemplateDeletionPolicy._(this.value);

  static const values = [delete, retain];

  static GeneratedTemplateDeletionPolicy fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => GeneratedTemplateDeletionPolicy._(value));

  @override
  bool operator ==(other) =>
      other is GeneratedTemplateDeletionPolicy && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class GeneratedTemplateUpdateReplacePolicy {
  static const delete = GeneratedTemplateUpdateReplacePolicy._('DELETE');
  static const retain = GeneratedTemplateUpdateReplacePolicy._('RETAIN');

  final String value;

  const GeneratedTemplateUpdateReplacePolicy._(this.value);

  static const values = [delete, retain];

  static GeneratedTemplateUpdateReplacePolicy fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => GeneratedTemplateUpdateReplacePolicy._(value));

  @override
  bool operator ==(other) =>
      other is GeneratedTemplateUpdateReplacePolicy && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A resource included in a generated template. This data type is used with the
/// <code>CreateGeneratedTemplate</code> and
/// <code>UpdateGeneratedTemplate</code> API actions.
///
/// @nodoc
class ResourceDefinition {
  /// A list of up to 256 key-value pairs that identifies the scanned resource.
  /// The key is the name of one of the primary identifiers for the resource.
  /// (Primary identifiers are specified in the <code>primaryIdentifier</code>
  /// list in the resource schema.) The value is the value of that primary
  /// identifier. For example, for a <code>AWS::DynamoDB::Table</code> resource,
  /// the primary identifiers is <code>TableName</code> so the key-value pair
  /// could be <code>"TableName": "MyDDBTable"</code>. For more information, see
  /// <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-schema.html#schema-properties-primaryidentifier">primaryIdentifier</a>
  /// in the <i>CloudFormation Command Line Interface (CLI) User Guide</i>.
  final Map<String, String> resourceIdentifier;

  /// The type of the resource, such as <code>AWS::DynamoDB::Table</code>. For the
  /// list of supported resources, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html">Resource
  /// type support for imports and drift detection</a> in the <i>CloudFormation
  /// User Guide</i>
  final String resourceType;

  /// The logical resource id for this resource in the generated template.
  final String? logicalResourceId;

  ResourceDefinition({
    required this.resourceIdentifier,
    required this.resourceType,
    this.logicalResourceId,
  });

  Map<String, dynamic> toJson() {
    final resourceIdentifier = this.resourceIdentifier;
    final resourceType = this.resourceType;
    final logicalResourceId = this.logicalResourceId;
    return {
      'ResourceIdentifier': resourceIdentifier,
      'ResourceType': resourceType,
      if (logicalResourceId != null) 'LogicalResourceId': logicalResourceId,
    };
  }

  Map<String, String> toQueryMap() {
    final resourceIdentifier = this.resourceIdentifier;
    final resourceType = this.resourceType;
    final logicalResourceId = this.logicalResourceId;
    return {
      for (var e1 in resourceIdentifier.entries.toList().asMap().entries) ...{
        'ResourceIdentifier.entry.${e1.key + 1}.key': e1.value.key,
        'ResourceIdentifier.entry.${e1.key + 1}.value': e1.value.value,
      },
      'ResourceType': resourceType,
      if (logicalResourceId != null) 'LogicalResourceId': logicalResourceId,
    };
  }
}

/// @nodoc
class ThirdPartyType {
  static const resource = ThirdPartyType._('RESOURCE');
  static const module = ThirdPartyType._('MODULE');
  static const hook = ThirdPartyType._('HOOK');

  final String value;

  const ThirdPartyType._(this.value);

  static const values = [resource, module, hook];

  static ThirdPartyType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ThirdPartyType._(value));

  @override
  bool operator ==(other) => other is ThirdPartyType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A filter that is used to specify which resource types to scan.
///
/// @nodoc
class ScanFilter {
  /// An array of strings where each string represents an Amazon Web Services
  /// resource type you want to scan. Each string defines the resource type using
  /// the format <code>AWS::ServiceName::ResourceType</code>, for example,
  /// <code>AWS::DynamoDB::Table</code>. For the full list of supported resource
  /// types, see the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html">Resource
  /// type support</a> table in the <i>CloudFormation User Guide</i>.
  ///
  /// To scan all resource types within a service, you can use a wildcard,
  /// represented by an asterisk (<code>*</code>). You can place an asterisk at
  /// only the end of the string, for example, <code>AWS::S3::*</code>.
  final List<String>? types;

  ScanFilter({
    this.types,
  });
  factory ScanFilter.fromXml(_s.XmlElement elem) {
    return ScanFilter(
      types: _s
          .extractXmlChild(elem, 'Types')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
    );
  }

  Map<String, dynamic> toJson() {
    final types = this.types;
    return {
      if (types != null) 'Types': types,
    };
  }

  Map<String, String> toQueryMap() {
    final types = this.types;
    return {
      if (types != null)
        if (types.isEmpty)
          'Types': ''
        else
          for (var i1 = 0; i1 < types.length; i1++)
            'Types.member.${i1 + 1}': types[i1],
    };
  }
}

/// @nodoc
class ResourceSignalStatus {
  static const success = ResourceSignalStatus._('SUCCESS');
  static const failure = ResourceSignalStatus._('FAILURE');

  final String value;

  const ResourceSignalStatus._(this.value);

  static const values = [success, failure];

  static ResourceSignalStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResourceSignalStatus._(value));

  @override
  bool operator ==(other) =>
      other is ResourceSignalStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class RegistryType {
  static const resource = RegistryType._('RESOURCE');
  static const module = RegistryType._('MODULE');
  static const hook = RegistryType._('HOOK');

  final String value;

  const RegistryType._(this.value);

  static const values = [resource, module, hook];

  static RegistryType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => RegistryType._(value));

  @override
  bool operator ==(other) => other is RegistryType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains logging configuration information for an extension.
///
/// @nodoc
class LoggingConfig {
  /// The Amazon CloudWatch Logs group to which CloudFormation sends error logging
  /// information when invoking the extension's handlers.
  final String logGroupName;

  /// The Amazon Resource Name (ARN) of the role that CloudFormation should assume
  /// when sending log entries to CloudWatch Logs.
  final String logRoleArn;

  LoggingConfig({
    required this.logGroupName,
    required this.logRoleArn,
  });
  factory LoggingConfig.fromXml(_s.XmlElement elem) {
    return LoggingConfig(
      logGroupName: _s.extractXmlStringValue(elem, 'LogGroupName')!,
      logRoleArn: _s.extractXmlStringValue(elem, 'LogRoleArn')!,
    );
  }

  Map<String, dynamic> toJson() {
    final logGroupName = this.logGroupName;
    final logRoleArn = this.logRoleArn;
    return {
      'LogGroupName': logGroupName,
      'LogRoleArn': logRoleArn,
    };
  }

  Map<String, String> toQueryMap() {
    final logGroupName = this.logGroupName;
    final logRoleArn = this.logRoleArn;
    return {
      'LogGroupName': logGroupName,
      'LogRoleArn': logRoleArn,
    };
  }
}

/// @nodoc
class OperationStatus {
  static const pending = OperationStatus._('PENDING');
  static const inProgress = OperationStatus._('IN_PROGRESS');
  static const success = OperationStatus._('SUCCESS');
  static const failed = OperationStatus._('FAILED');

  final String value;

  const OperationStatus._(this.value);

  static const values = [pending, inProgress, success, failed];

  static OperationStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => OperationStatus._(value));

  @override
  bool operator ==(other) => other is OperationStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class HandlerErrorCode {
  static const notUpdatable = HandlerErrorCode._('NotUpdatable');
  static const invalidRequest = HandlerErrorCode._('InvalidRequest');
  static const accessDenied = HandlerErrorCode._('AccessDenied');
  static const invalidCredentials = HandlerErrorCode._('InvalidCredentials');
  static const alreadyExists = HandlerErrorCode._('AlreadyExists');
  static const notFound = HandlerErrorCode._('NotFound');
  static const resourceConflict = HandlerErrorCode._('ResourceConflict');
  static const throttling = HandlerErrorCode._('Throttling');
  static const serviceLimitExceeded =
      HandlerErrorCode._('ServiceLimitExceeded');
  static const notStabilized = HandlerErrorCode._('NotStabilized');
  static const generalServiceException =
      HandlerErrorCode._('GeneralServiceException');
  static const serviceInternalError =
      HandlerErrorCode._('ServiceInternalError');
  static const networkFailure = HandlerErrorCode._('NetworkFailure');
  static const internalFailure = HandlerErrorCode._('InternalFailure');
  static const invalidTypeConfiguration =
      HandlerErrorCode._('InvalidTypeConfiguration');
  static const handlerInternalFailure =
      HandlerErrorCode._('HandlerInternalFailure');
  static const nonCompliant = HandlerErrorCode._('NonCompliant');
  static const unknown = HandlerErrorCode._('Unknown');
  static const unsupportedTarget = HandlerErrorCode._('UnsupportedTarget');

  final String value;

  const HandlerErrorCode._(this.value);

  static const values = [
    notUpdatable,
    invalidRequest,
    accessDenied,
    invalidCredentials,
    alreadyExists,
    notFound,
    resourceConflict,
    throttling,
    serviceLimitExceeded,
    notStabilized,
    generalServiceException,
    serviceInternalError,
    networkFailure,
    internalFailure,
    invalidTypeConfiguration,
    handlerInternalFailure,
    nonCompliant,
    unknown,
    unsupportedTarget
  ];

  static HandlerErrorCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => HandlerErrorCode._(value));

  @override
  bool operator ==(other) => other is HandlerErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains summary information about a specific version of a CloudFormation
/// extension.
///
/// @nodoc
class TypeVersionSummary {
  /// The ARN of the extension version.
  final String? arn;

  /// The description of the extension version.
  final String? description;

  /// Whether the specified extension version is set as the default version.
  ///
  /// This applies only to private extensions you have registered in your account,
  /// and extensions published by Amazon. For public third-party extensions,
  /// CloudFormation returns <code>null</code>.
  final bool? isDefaultVersion;

  /// For public extensions that have been activated for this account and Region,
  /// the version of the public extension to be used for CloudFormation operations
  /// in this account and Region. For any extensions other than activated
  /// third-party extensions, CloudFormation returns <code>null</code>.
  ///
  /// How you specified <code>AutoUpdate</code> when enabling the extension
  /// affects whether CloudFormation automatically updates the extension in this
  /// account and Region when a new version is released. For more information, see
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-public.html#registry-public-enable-auto">Automatically
  /// use new versions of extensions</a> in the <i>CloudFormation User Guide</i>.
  final String? publicVersionNumber;

  /// When the version was registered.
  final DateTime? timeCreated;

  /// The kind of extension.
  final RegistryType? type;

  /// The name of the extension.
  final String? typeName;

  /// The ID of a specific version of the extension. The version ID is the value
  /// at the end of the ARN assigned to the extension version when it's
  /// registered.
  final String? versionId;

  TypeVersionSummary({
    this.arn,
    this.description,
    this.isDefaultVersion,
    this.publicVersionNumber,
    this.timeCreated,
    this.type,
    this.typeName,
    this.versionId,
  });
  factory TypeVersionSummary.fromXml(_s.XmlElement elem) {
    return TypeVersionSummary(
      arn: _s.extractXmlStringValue(elem, 'Arn'),
      description: _s.extractXmlStringValue(elem, 'Description'),
      isDefaultVersion: _s.extractXmlBoolValue(elem, 'IsDefaultVersion'),
      publicVersionNumber:
          _s.extractXmlStringValue(elem, 'PublicVersionNumber'),
      timeCreated: _s.extractXmlDateTimeValue(elem, 'TimeCreated'),
      type:
          _s.extractXmlStringValue(elem, 'Type')?.let(RegistryType.fromString),
      typeName: _s.extractXmlStringValue(elem, 'TypeName'),
      versionId: _s.extractXmlStringValue(elem, 'VersionId'),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final description = this.description;
    final isDefaultVersion = this.isDefaultVersion;
    final publicVersionNumber = this.publicVersionNumber;
    final timeCreated = this.timeCreated;
    final type = this.type;
    final typeName = this.typeName;
    final versionId = this.versionId;
    return {
      if (arn != null) 'Arn': arn,
      if (description != null) 'Description': description,
      if (isDefaultVersion != null) 'IsDefaultVersion': isDefaultVersion,
      if (publicVersionNumber != null)
        'PublicVersionNumber': publicVersionNumber,
      if (timeCreated != null) 'TimeCreated': iso8601ToJson(timeCreated),
      if (type != null) 'Type': type.value,
      if (typeName != null) 'TypeName': typeName,
      if (versionId != null) 'VersionId': versionId,
    };
  }
}

/// @nodoc
class DeprecatedStatus {
  static const live = DeprecatedStatus._('LIVE');
  static const deprecated = DeprecatedStatus._('DEPRECATED');

  final String value;

  const DeprecatedStatus._(this.value);

  static const values = [live, deprecated];

  static DeprecatedStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DeprecatedStatus._(value));

  @override
  bool operator ==(other) => other is DeprecatedStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains summary information about the specified CloudFormation extension.
///
/// @nodoc
class TypeSummary {
  /// The ID of the default version of the extension. The default version is used
  /// when the extension version isn't specified.
  ///
  /// This applies only to private extensions you have registered in your account.
  /// For public extensions, both those provided by Amazon and published by third
  /// parties, CloudFormation returns <code>null</code>. For more information, see
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterType.html">RegisterType</a>.
  ///
  /// To set the default version of an extension, use
  /// <a>SetTypeDefaultVersion</a>.
  final String? defaultVersionId;

  /// The description of the extension.
  final String? description;

  /// Whether the extension is activated for this account and Region.
  ///
  /// This applies only to third-party public extensions. Extensions published by
  /// Amazon are activated by default.
  final bool? isActivated;

  /// When the specified extension version was registered. This applies only to:
  ///
  /// <ul>
  /// <li>
  /// Private extensions you have registered in your account. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterType.html">RegisterType</a>.
  /// </li>
  /// <li>
  /// Public extensions you have activated in your account with auto-update
  /// specified. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ActivateType.html">ActivateType</a>.
  /// </li>
  /// </ul>
  /// For all other extension types, CloudFormation returns <code>null</code>.
  final DateTime? lastUpdated;

  /// For public extensions that have been activated for this account and Region,
  /// the latest version of the public extension <i>that is available</i>. For any
  /// extensions other than activated third-party extensions, CloudFormation
  /// returns <code>null</code>.
  ///
  /// How you specified <code>AutoUpdate</code> when enabling the extension
  /// affects whether CloudFormation automatically updates the extension in this
  /// account and Region when a new version is released. For more information, see
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-public.html#registry-public-enable-auto">Automatically
  /// use new versions of extensions</a> in the <i>CloudFormation User Guide</i>.
  final String? latestPublicVersion;

  /// For public extensions that have been activated for this account and Region,
  /// the type name of the public extension.
  ///
  /// If you specified a <code>TypeNameAlias</code> when enabling the extension in
  /// this account and Region, CloudFormation treats that alias as the extension's
  /// type name within the account and Region, not the type name of the public
  /// extension. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-public.html#registry-public-enable-alias">Use
  /// aliases to refer to extensions</a> in the <i>CloudFormation User Guide</i>.
  final String? originalTypeName;

  /// For public extensions that have been activated for this account and Region,
  /// the version of the public extension to be used for CloudFormation operations
  /// in this account and Region.
  ///
  /// How you specified <code>AutoUpdate</code> when enabling the extension
  /// affects whether CloudFormation automatically updates the extension in this
  /// account and Region when a new version is released. For more information, see
  /// <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-public.html#registry-public-enable-auto">Automatically
  /// use new versions of extensions</a> in the <i>CloudFormation User Guide</i>.
  final String? publicVersionNumber;

  /// The ID of the extension publisher, if the extension is published by a third
  /// party. Extensions published by Amazon don't return a publisher ID.
  final String? publisherId;

  /// The service used to verify the publisher identity.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/publish-extension.html">Publishing
  /// extensions to make them available for public use</a> in the
  /// <i>CloudFormation Command Line Interface (CLI) User Guide</i>.
  final IdentityProvider? publisherIdentity;

  /// The publisher name, as defined in the public profile for that publisher in
  /// the service used to verify the publisher identity.
  final String? publisherName;

  /// The kind of extension.
  final RegistryType? type;

  /// The ARN of the extension.
  final String? typeArn;

  /// The name of the extension.
  ///
  /// If you specified a <code>TypeNameAlias</code> when you call the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ActivateType.html">ActivateType</a>
  /// API operation in your account and Region, CloudFormation considers that
  /// alias as the type name.
  final String? typeName;

  TypeSummary({
    this.defaultVersionId,
    this.description,
    this.isActivated,
    this.lastUpdated,
    this.latestPublicVersion,
    this.originalTypeName,
    this.publicVersionNumber,
    this.publisherId,
    this.publisherIdentity,
    this.publisherName,
    this.type,
    this.typeArn,
    this.typeName,
  });
  factory TypeSummary.fromXml(_s.XmlElement elem) {
    return TypeSummary(
      defaultVersionId: _s.extractXmlStringValue(elem, 'DefaultVersionId'),
      description: _s.extractXmlStringValue(elem, 'Description'),
      isActivated: _s.extractXmlBoolValue(elem, 'IsActivated'),
      lastUpdated: _s.extractXmlDateTimeValue(elem, 'LastUpdated'),
      latestPublicVersion:
          _s.extractXmlStringValue(elem, 'LatestPublicVersion'),
      originalTypeName: _s.extractXmlStringValue(elem, 'OriginalTypeName'),
      publicVersionNumber:
          _s.extractXmlStringValue(elem, 'PublicVersionNumber'),
      publisherId: _s.extractXmlStringValue(elem, 'PublisherId'),
      publisherIdentity: _s
          .extractXmlStringValue(elem, 'PublisherIdentity')
          ?.let(IdentityProvider.fromString),
      publisherName: _s.extractXmlStringValue(elem, 'PublisherName'),
      type:
          _s.extractXmlStringValue(elem, 'Type')?.let(RegistryType.fromString),
      typeArn: _s.extractXmlStringValue(elem, 'TypeArn'),
      typeName: _s.extractXmlStringValue(elem, 'TypeName'),
    );
  }

  Map<String, dynamic> toJson() {
    final defaultVersionId = this.defaultVersionId;
    final description = this.description;
    final isActivated = this.isActivated;
    final lastUpdated = this.lastUpdated;
    final latestPublicVersion = this.latestPublicVersion;
    final originalTypeName = this.originalTypeName;
    final publicVersionNumber = this.publicVersionNumber;
    final publisherId = this.publisherId;
    final publisherIdentity = this.publisherIdentity;
    final publisherName = this.publisherName;
    final type = this.type;
    final typeArn = this.typeArn;
    final typeName = this.typeName;
    return {
      if (defaultVersionId != null) 'DefaultVersionId': defaultVersionId,
      if (description != null) 'Description': description,
      if (isActivated != null) 'IsActivated': isActivated,
      if (lastUpdated != null) 'LastUpdated': iso8601ToJson(lastUpdated),
      if (latestPublicVersion != null)
        'LatestPublicVersion': latestPublicVersion,
      if (originalTypeName != null) 'OriginalTypeName': originalTypeName,
      if (publicVersionNumber != null)
        'PublicVersionNumber': publicVersionNumber,
      if (publisherId != null) 'PublisherId': publisherId,
      if (publisherIdentity != null)
        'PublisherIdentity': publisherIdentity.value,
      if (publisherName != null) 'PublisherName': publisherName,
      if (type != null) 'Type': type.value,
      if (typeArn != null) 'TypeArn': typeArn,
      if (typeName != null) 'TypeName': typeName,
    };
  }
}

/// @nodoc
class IdentityProvider {
  static const awsMarketplace = IdentityProvider._('AWS_Marketplace');
  static const gitHub = IdentityProvider._('GitHub');
  static const bitbucket = IdentityProvider._('Bitbucket');

  final String value;

  const IdentityProvider._(this.value);

  static const values = [awsMarketplace, gitHub, bitbucket];

  static IdentityProvider fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => IdentityProvider._(value));

  @override
  bool operator ==(other) => other is IdentityProvider && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class Visibility {
  static const public = Visibility._('PUBLIC');
  static const private = Visibility._('PRIVATE');

  final String value;

  const Visibility._(this.value);

  static const values = [public, private];

  static Visibility fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => Visibility._(value));

  @override
  bool operator ==(other) => other is Visibility && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ProvisioningType {
  static const nonProvisionable = ProvisioningType._('NON_PROVISIONABLE');
  static const immutable = ProvisioningType._('IMMUTABLE');
  static const fullyMutable = ProvisioningType._('FULLY_MUTABLE');

  final String value;

  const ProvisioningType._(this.value);

  static const values = [nonProvisionable, immutable, fullyMutable];

  static ProvisioningType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ProvisioningType._(value));

  @override
  bool operator ==(other) => other is ProvisioningType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Filter criteria to use in determining which extensions to return.
///
/// @nodoc
class TypeFilters {
  /// The category of extensions to return.
  ///
  /// <ul>
  /// <li>
  /// <code>REGISTERED</code>: Private extensions that have been registered for
  /// this account and Region.
  /// </li>
  /// <li>
  /// <code>ACTIVATED</code>: Public extensions that have been activated for this
  /// account and Region.
  /// </li>
  /// <li>
  /// <code>THIRD_PARTY</code>: Extensions available for use from publishers other
  /// than Amazon. This includes:
  ///
  /// <ul>
  /// <li>
  /// Private extensions registered in the account.
  /// </li>
  /// <li>
  /// Public extensions from publishers other than Amazon, whether activated or
  /// not.
  /// </li>
  /// </ul> </li>
  /// <li>
  /// <code>AWS_TYPES</code>: Extensions available for use from Amazon.
  /// </li>
  /// </ul>
  final Category? category;

  /// The id of the publisher of the extension.
  ///
  /// Extensions published by Amazon aren't assigned a publisher ID. Use the
  /// <code>AWS_TYPES</code> category to specify a list of types published by
  /// Amazon.
  final String? publisherId;

  /// A prefix to use as a filter for results.
  final String? typeNamePrefix;

  TypeFilters({
    this.category,
    this.publisherId,
    this.typeNamePrefix,
  });

  Map<String, dynamic> toJson() {
    final category = this.category;
    final publisherId = this.publisherId;
    final typeNamePrefix = this.typeNamePrefix;
    return {
      if (category != null) 'Category': category.value,
      if (publisherId != null) 'PublisherId': publisherId,
      if (typeNamePrefix != null) 'TypeNamePrefix': typeNamePrefix,
    };
  }

  Map<String, String> toQueryMap() {
    final category = this.category;
    final publisherId = this.publisherId;
    final typeNamePrefix = this.typeNamePrefix;
    return {
      if (category != null) 'Category': category.value,
      if (publisherId != null) 'PublisherId': publisherId,
      if (typeNamePrefix != null) 'TypeNamePrefix': typeNamePrefix,
    };
  }
}

/// @nodoc
class Category {
  static const registered = Category._('REGISTERED');
  static const activated = Category._('ACTIVATED');
  static const thirdParty = Category._('THIRD_PARTY');
  static const awsTypes = Category._('AWS_TYPES');

  final String value;

  const Category._(this.value);

  static const values = [registered, activated, thirdParty, awsTypes];

  static Category fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => Category._(value));

  @override
  bool operator ==(other) => other is Category && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class RegistrationStatus {
  static const complete = RegistrationStatus._('COMPLETE');
  static const inProgress = RegistrationStatus._('IN_PROGRESS');
  static const failed = RegistrationStatus._('FAILED');

  final String value;

  const RegistrationStatus._(this.value);

  static const values = [complete, inProgress, failed];

  static RegistrationStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => RegistrationStatus._(value));

  @override
  bool operator ==(other) =>
      other is RegistrationStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The structures that contain summary information about the specified
/// StackSet.
///
/// @nodoc
class StackSetSummary {
  /// \[Service-managed permissions\] Describes whether StackSets automatically
  /// deploys to Organizations accounts that are added to a target organizational
  /// unit (OU).
  final AutoDeployment? autoDeployment;

  /// A description of the StackSet that you specify when the StackSet is created
  /// or updated.
  final String? description;

  /// Status of the StackSet's actual configuration compared to its expected
  /// template and parameter configuration.
  ///
  /// <ul>
  /// <li>
  /// <code>DRIFTED</code>: One or more of the stack instances belonging to the
  /// StackSet differs from the expected template and parameter configuration. A
  /// stack instance is considered to have drifted if one or more of the resources
  /// in the associated stack have drifted.
  /// </li>
  /// <li>
  /// <code>NOT_CHECKED</code>: CloudFormation hasn't checked the StackSet for
  /// drift.
  /// </li>
  /// <li>
  /// <code>IN_SYNC</code>: All the stack instances belonging to the StackSet
  /// match the expected template and parameter configuration.
  /// </li>
  /// <li>
  /// <code>UNKNOWN</code>: This value is reserved for future use.
  /// </li>
  /// </ul>
  final StackDriftStatus? driftStatus;

  /// Most recent time when CloudFormation performed a drift detection operation
  /// on the StackSet. This value will be <code>NULL</code> for any StackSet that
  /// drift detection hasn't yet been performed on.
  final DateTime? lastDriftCheckTimestamp;

  /// Describes whether StackSets performs non-conflicting operations concurrently
  /// and queues conflicting operations.
  final ManagedExecution? managedExecution;

  /// Describes how the IAM roles required for StackSet operations are created.
  ///
  /// <ul>
  /// <li>
  /// With <code>self-managed</code> permissions, you must create the
  /// administrator and execution roles required to deploy to target accounts. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-prereqs-self-managed.html">Grant
  /// self-managed permissions</a>.
  /// </li>
  /// <li>
  /// With <code>service-managed</code> permissions, StackSets automatically
  /// creates the IAM roles required to deploy to accounts managed by
  /// Organizations. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-activate-trusted-access.html">Activate
  /// trusted access for StackSets with Organizations</a>.
  /// </li>
  /// </ul>
  final PermissionModels? permissionModel;

  /// The ID of the StackSet.
  final String? stackSetId;

  /// The name of the StackSet.
  final String? stackSetName;

  /// The status of the StackSet.
  final StackSetStatus? status;

  StackSetSummary({
    this.autoDeployment,
    this.description,
    this.driftStatus,
    this.lastDriftCheckTimestamp,
    this.managedExecution,
    this.permissionModel,
    this.stackSetId,
    this.stackSetName,
    this.status,
  });
  factory StackSetSummary.fromXml(_s.XmlElement elem) {
    return StackSetSummary(
      autoDeployment: _s
          .extractXmlChild(elem, 'AutoDeployment')
          ?.let(AutoDeployment.fromXml),
      description: _s.extractXmlStringValue(elem, 'Description'),
      driftStatus: _s
          .extractXmlStringValue(elem, 'DriftStatus')
          ?.let(StackDriftStatus.fromString),
      lastDriftCheckTimestamp:
          _s.extractXmlDateTimeValue(elem, 'LastDriftCheckTimestamp'),
      managedExecution: _s
          .extractXmlChild(elem, 'ManagedExecution')
          ?.let(ManagedExecution.fromXml),
      permissionModel: _s
          .extractXmlStringValue(elem, 'PermissionModel')
          ?.let(PermissionModels.fromString),
      stackSetId: _s.extractXmlStringValue(elem, 'StackSetId'),
      stackSetName: _s.extractXmlStringValue(elem, 'StackSetName'),
      status: _s
          .extractXmlStringValue(elem, 'Status')
          ?.let(StackSetStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final autoDeployment = this.autoDeployment;
    final description = this.description;
    final driftStatus = this.driftStatus;
    final lastDriftCheckTimestamp = this.lastDriftCheckTimestamp;
    final managedExecution = this.managedExecution;
    final permissionModel = this.permissionModel;
    final stackSetId = this.stackSetId;
    final stackSetName = this.stackSetName;
    final status = this.status;
    return {
      if (autoDeployment != null) 'AutoDeployment': autoDeployment,
      if (description != null) 'Description': description,
      if (driftStatus != null) 'DriftStatus': driftStatus.value,
      if (lastDriftCheckTimestamp != null)
        'LastDriftCheckTimestamp': iso8601ToJson(lastDriftCheckTimestamp),
      if (managedExecution != null) 'ManagedExecution': managedExecution,
      if (permissionModel != null) 'PermissionModel': permissionModel.value,
      if (stackSetId != null) 'StackSetId': stackSetId,
      if (stackSetName != null) 'StackSetName': stackSetName,
      if (status != null) 'Status': status.value,
    };
  }
}

/// @nodoc
class StackSetStatus {
  static const active = StackSetStatus._('ACTIVE');
  static const deleted = StackSetStatus._('DELETED');

  final String value;

  const StackSetStatus._(this.value);

  static const values = [active, deleted];

  static StackSetStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StackSetStatus._(value));

  @override
  bool operator ==(other) => other is StackSetStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class StackDriftStatus {
  static const drifted = StackDriftStatus._('DRIFTED');
  static const inSync = StackDriftStatus._('IN_SYNC');
  static const unknown = StackDriftStatus._('UNKNOWN');
  static const notChecked = StackDriftStatus._('NOT_CHECKED');

  final String value;

  const StackDriftStatus._(this.value);

  static const values = [drifted, inSync, unknown, notChecked];

  static StackDriftStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StackDriftStatus._(value));

  @override
  bool operator ==(other) => other is StackDriftStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The structures that contain summary information about the specified
/// operation.
///
/// @nodoc
class StackSetOperationSummary {
  /// The type of operation: <code>CREATE</code>, <code>UPDATE</code>, or
  /// <code>DELETE</code>. Create and delete operations affect only the specified
  /// stack instances that are associated with the specified StackSet. Update
  /// operations affect both the StackSet itself and <i>all</i> associated
  /// StackSet instances.
  final StackSetOperationAction? action;

  /// The time at which the operation was initiated. Note that the creation times
  /// for the StackSet operation might differ from the creation time of the
  /// individual stacks themselves. This is because CloudFormation needs to
  /// perform preparatory work for the operation, such as dispatching the work to
  /// the requested Regions, before actually creating the first stacks.
  final DateTime? creationTimestamp;

  /// The time at which the StackSet operation ended, across all accounts and
  /// Regions specified. Note that this doesn't necessarily mean that the StackSet
  /// operation was successful, or even attempted, in each account or Region.
  final DateTime? endTimestamp;

  /// The unique ID of the StackSet operation.
  final String? operationId;

  /// The user-specified preferences for how CloudFormation performs a StackSet
  /// operation.
  ///
  /// For more information about maximum concurrent accounts and failure
  /// tolerance, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-concepts.html#stackset-ops-options">StackSet
  /// operation options</a>.
  final StackSetOperationPreferences? operationPreferences;

  /// The overall status of the operation.
  ///
  /// <ul>
  /// <li>
  /// <code>FAILED</code>: The operation exceeded the specified failure tolerance.
  /// The failure tolerance value that you've set for an operation is applied for
  /// each Region during stack create and update operations. If the number of
  /// failed stacks within a Region exceeds the failure tolerance, the status of
  /// the operation in the Region is set to <code>FAILED</code>. This in turn sets
  /// the status of the operation as a whole to <code>FAILED</code>, and
  /// CloudFormation cancels the operation in any remaining Regions.
  /// </li>
  /// <li>
  /// <code>QUEUED</code>: \[Service-managed permissions\] For automatic
  /// deployments that require a sequence of operations, the operation is queued
  /// to be performed. For more information, see the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-concepts.html#stackset-status-codes">StackSet
  /// status codes</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// <li>
  /// <code>RUNNING</code>: The operation is currently being performed.
  /// </li>
  /// <li>
  /// <code>STOPPED</code>: The user has canceled the operation.
  /// </li>
  /// <li>
  /// <code>STOPPING</code>: The operation is in the process of stopping, at user
  /// request.
  /// </li>
  /// <li>
  /// <code>SUCCEEDED</code>: The operation completed creating or updating all the
  /// specified stacks without exceeding the failure tolerance for the operation.
  /// </li>
  /// </ul>
  final StackSetOperationStatus? status;

  /// Detailed information about the StackSet operation.
  final StackSetOperationStatusDetails? statusDetails;

  /// The status of the operation in details.
  final String? statusReason;

  StackSetOperationSummary({
    this.action,
    this.creationTimestamp,
    this.endTimestamp,
    this.operationId,
    this.operationPreferences,
    this.status,
    this.statusDetails,
    this.statusReason,
  });
  factory StackSetOperationSummary.fromXml(_s.XmlElement elem) {
    return StackSetOperationSummary(
      action: _s
          .extractXmlStringValue(elem, 'Action')
          ?.let(StackSetOperationAction.fromString),
      creationTimestamp: _s.extractXmlDateTimeValue(elem, 'CreationTimestamp'),
      endTimestamp: _s.extractXmlDateTimeValue(elem, 'EndTimestamp'),
      operationId: _s.extractXmlStringValue(elem, 'OperationId'),
      operationPreferences: _s
          .extractXmlChild(elem, 'OperationPreferences')
          ?.let(StackSetOperationPreferences.fromXml),
      status: _s
          .extractXmlStringValue(elem, 'Status')
          ?.let(StackSetOperationStatus.fromString),
      statusDetails: _s
          .extractXmlChild(elem, 'StatusDetails')
          ?.let(StackSetOperationStatusDetails.fromXml),
      statusReason: _s.extractXmlStringValue(elem, 'StatusReason'),
    );
  }

  Map<String, dynamic> toJson() {
    final action = this.action;
    final creationTimestamp = this.creationTimestamp;
    final endTimestamp = this.endTimestamp;
    final operationId = this.operationId;
    final operationPreferences = this.operationPreferences;
    final status = this.status;
    final statusDetails = this.statusDetails;
    final statusReason = this.statusReason;
    return {
      if (action != null) 'Action': action.value,
      if (creationTimestamp != null)
        'CreationTimestamp': iso8601ToJson(creationTimestamp),
      if (endTimestamp != null) 'EndTimestamp': iso8601ToJson(endTimestamp),
      if (operationId != null) 'OperationId': operationId,
      if (operationPreferences != null)
        'OperationPreferences': operationPreferences,
      if (status != null) 'Status': status.value,
      if (statusDetails != null) 'StatusDetails': statusDetails,
      if (statusReason != null) 'StatusReason': statusReason,
    };
  }
}

/// @nodoc
class StackSetOperationAction {
  static const create = StackSetOperationAction._('CREATE');
  static const update = StackSetOperationAction._('UPDATE');
  static const delete = StackSetOperationAction._('DELETE');
  static const detectDrift = StackSetOperationAction._('DETECT_DRIFT');

  final String value;

  const StackSetOperationAction._(this.value);

  static const values = [create, update, delete, detectDrift];

  static StackSetOperationAction fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StackSetOperationAction._(value));

  @override
  bool operator ==(other) =>
      other is StackSetOperationAction && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class StackSetOperationStatus {
  static const running = StackSetOperationStatus._('RUNNING');
  static const succeeded = StackSetOperationStatus._('SUCCEEDED');
  static const failed = StackSetOperationStatus._('FAILED');
  static const stopping = StackSetOperationStatus._('STOPPING');
  static const stopped = StackSetOperationStatus._('STOPPED');
  static const queued = StackSetOperationStatus._('QUEUED');

  final String value;

  const StackSetOperationStatus._(this.value);

  static const values = [running, succeeded, failed, stopping, stopped, queued];

  static StackSetOperationStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StackSetOperationStatus._(value));

  @override
  bool operator ==(other) =>
      other is StackSetOperationStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Detailed information about the StackSet operation.
///
/// @nodoc
class StackSetOperationStatusDetails {
  /// The number of stack instances for which the StackSet operation failed.
  final int? failedStackInstancesCount;

  StackSetOperationStatusDetails({
    this.failedStackInstancesCount,
  });
  factory StackSetOperationStatusDetails.fromXml(_s.XmlElement elem) {
    return StackSetOperationStatusDetails(
      failedStackInstancesCount:
          _s.extractXmlIntValue(elem, 'FailedStackInstancesCount'),
    );
  }

  Map<String, dynamic> toJson() {
    final failedStackInstancesCount = this.failedStackInstancesCount;
    return {
      if (failedStackInstancesCount != null)
        'FailedStackInstancesCount': failedStackInstancesCount,
    };
  }
}

/// The structure that contains information about a specified operation's
/// results for a given account in a given Region.
///
/// @nodoc
class StackSetOperationResultSummary {
  /// \[Self-managed permissions\] The name of the Amazon Web Services account for
  /// this operation result.
  final String? account;

  /// The results of the account gate function CloudFormation invokes, if present,
  /// before proceeding with StackSet operations in an account.
  final AccountGateResult? accountGateResult;

  /// \[Service-managed permissions\] The organization root ID or organizational
  /// unit (OU) IDs that you specified for <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_DeploymentTargets.html">DeploymentTargets</a>.
  final String? organizationalUnitId;

  /// The name of the Amazon Web Services Region for this operation result.
  final String? region;

  /// The result status of the StackSet operation for the given account in the
  /// given Region.
  ///
  /// <ul>
  /// <li>
  /// <code>CANCELLED</code>: The operation in the specified account and Region
  /// has been canceled. This is either because a user has stopped the StackSet
  /// operation, or because the failure tolerance of the StackSet operation has
  /// been exceeded.
  /// </li>
  /// <li>
  /// <code>FAILED</code>: The operation in the specified account and Region
  /// failed.
  ///
  /// If the StackSet operation fails in enough accounts within a Region, the
  /// failure tolerance for the StackSet operation as a whole might be exceeded.
  /// </li>
  /// <li>
  /// <code>RUNNING</code>: The operation in the specified account and Region is
  /// currently in progress.
  /// </li>
  /// <li>
  /// <code>PENDING</code>: The operation in the specified account and Region has
  /// yet to start.
  /// </li>
  /// <li>
  /// <code>SUCCEEDED</code>: The operation in the specified account and Region
  /// completed successfully.
  /// </li>
  /// </ul>
  final StackSetOperationResultStatus? status;

  /// The reason for the assigned result status.
  final String? statusReason;

  StackSetOperationResultSummary({
    this.account,
    this.accountGateResult,
    this.organizationalUnitId,
    this.region,
    this.status,
    this.statusReason,
  });
  factory StackSetOperationResultSummary.fromXml(_s.XmlElement elem) {
    return StackSetOperationResultSummary(
      account: _s.extractXmlStringValue(elem, 'Account'),
      accountGateResult: _s
          .extractXmlChild(elem, 'AccountGateResult')
          ?.let(AccountGateResult.fromXml),
      organizationalUnitId:
          _s.extractXmlStringValue(elem, 'OrganizationalUnitId'),
      region: _s.extractXmlStringValue(elem, 'Region'),
      status: _s
          .extractXmlStringValue(elem, 'Status')
          ?.let(StackSetOperationResultStatus.fromString),
      statusReason: _s.extractXmlStringValue(elem, 'StatusReason'),
    );
  }

  Map<String, dynamic> toJson() {
    final account = this.account;
    final accountGateResult = this.accountGateResult;
    final organizationalUnitId = this.organizationalUnitId;
    final region = this.region;
    final status = this.status;
    final statusReason = this.statusReason;
    return {
      if (account != null) 'Account': account,
      if (accountGateResult != null) 'AccountGateResult': accountGateResult,
      if (organizationalUnitId != null)
        'OrganizationalUnitId': organizationalUnitId,
      if (region != null) 'Region': region,
      if (status != null) 'Status': status.value,
      if (statusReason != null) 'StatusReason': statusReason,
    };
  }
}

/// @nodoc
class StackSetOperationResultStatus {
  static const pending = StackSetOperationResultStatus._('PENDING');
  static const running = StackSetOperationResultStatus._('RUNNING');
  static const succeeded = StackSetOperationResultStatus._('SUCCEEDED');
  static const failed = StackSetOperationResultStatus._('FAILED');
  static const cancelled = StackSetOperationResultStatus._('CANCELLED');

  final String value;

  const StackSetOperationResultStatus._(this.value);

  static const values = [pending, running, succeeded, failed, cancelled];

  static StackSetOperationResultStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StackSetOperationResultStatus._(value));

  @override
  bool operator ==(other) =>
      other is StackSetOperationResultStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Structure that contains the results of the account gate function which
/// CloudFormation invokes, if present, before proceeding with a StackSet
/// operation in an account and Region.
///
/// For each account and Region, CloudFormation lets you specify a Lambda
/// function that encapsulates any requirements that must be met before
/// CloudFormation can proceed with a StackSet operation in that account and
/// Region. CloudFormation invokes the function each time a StackSet operation
/// is requested for that account and Region; if the function returns
/// <code>FAILED</code>, CloudFormation cancels the operation in that account
/// and Region, and sets the StackSet operation result status for that account
/// and Region to <code>FAILED</code>.
///
/// For more information, see <a
/// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-account-gating.html">Prevent
/// failed StackSets deployments using target account gates</a> in the
/// <i>CloudFormation User Guide</i>.
///
/// @nodoc
class AccountGateResult {
  /// The status of the account gate function.
  ///
  /// <ul>
  /// <li>
  /// <code>SUCCEEDED</code>: The account gate function has determined that the
  /// account and Region passes any requirements for a StackSet operation to
  /// occur. CloudFormation proceeds with the stack operation in that account and
  /// Region.
  /// </li>
  /// <li>
  /// <code>FAILED</code>: The account gate function has determined that the
  /// account and Region doesn't meet the requirements for a StackSet operation to
  /// occur. CloudFormation cancels the StackSet operation in that account and
  /// Region, and sets the StackSet operation result status for that account and
  /// Region to <code>FAILED</code>.
  /// </li>
  /// <li>
  /// <code>SKIPPED</code>: CloudFormation has skipped calling the account gate
  /// function for this account and Region, for one of the following reasons:
  ///
  /// <ul>
  /// <li>
  /// An account gate function hasn't been specified for the account and Region.
  /// CloudFormation proceeds with the StackSet operation in this account and
  /// Region.
  /// </li>
  /// <li>
  /// The <code>AWSCloudFormationStackSetExecutionRole</code> of the
  /// administration account lacks permissions to invoke the function.
  /// CloudFormation proceeds with the StackSet operation in this account and
  /// Region.
  /// </li>
  /// <li>
  /// Either no action is necessary, or no action is possible, on the stack.
  /// CloudFormation skips the StackSet operation in this account and Region.
  /// </li>
  /// </ul> </li>
  /// </ul>
  final AccountGateStatus? status;

  /// The reason for the account gate status assigned to this account and Region
  /// for the StackSet operation.
  final String? statusReason;

  AccountGateResult({
    this.status,
    this.statusReason,
  });
  factory AccountGateResult.fromXml(_s.XmlElement elem) {
    return AccountGateResult(
      status: _s
          .extractXmlStringValue(elem, 'Status')
          ?.let(AccountGateStatus.fromString),
      statusReason: _s.extractXmlStringValue(elem, 'StatusReason'),
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    final statusReason = this.statusReason;
    return {
      if (status != null) 'Status': status.value,
      if (statusReason != null) 'StatusReason': statusReason,
    };
  }
}

/// @nodoc
class AccountGateStatus {
  static const succeeded = AccountGateStatus._('SUCCEEDED');
  static const failed = AccountGateStatus._('FAILED');
  static const skipped = AccountGateStatus._('SKIPPED');

  final String value;

  const AccountGateStatus._(this.value);

  static const values = [succeeded, failed, skipped];

  static AccountGateStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AccountGateStatus._(value));

  @override
  bool operator ==(other) => other is AccountGateStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The status that operation results are filtered by.
///
/// @nodoc
class OperationResultFilter {
  /// The type of filter to apply.
  final OperationResultFilterName? name;

  /// The value to filter by.
  final String? values;

  OperationResultFilter({
    this.name,
    this.values,
  });

  Map<String, dynamic> toJson() {
    final name = this.name;
    final values = this.values;
    return {
      if (name != null) 'Name': name.value,
      if (values != null) 'Values': values,
    };
  }

  Map<String, String> toQueryMap() {
    final name = this.name;
    final values = this.values;
    return {
      if (name != null) 'Name': name.value,
      if (values != null) 'Values': values,
    };
  }
}

/// @nodoc
class OperationResultFilterName {
  static const operationResultStatus =
      OperationResultFilterName._('OPERATION_RESULT_STATUS');

  final String value;

  const OperationResultFilterName._(this.value);

  static const values = [operationResultStatus];

  static OperationResultFilterName fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => OperationResultFilterName._(value));

  @override
  bool operator ==(other) =>
      other is OperationResultFilterName && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// One of the targets for the StackSet. Returned by the <a
/// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ListStackSetAutoDeploymentTargets.html">ListStackSetAutoDeploymentTargets</a>
/// API operation.
///
/// @nodoc
class StackSetAutoDeploymentTargetSummary {
  /// The organization root ID or organizational unit (OU) IDs where the StackSet
  /// is targeted.
  final String? organizationalUnitId;

  /// The list of Regions targeted for this organization or OU.
  final List<String>? regions;

  StackSetAutoDeploymentTargetSummary({
    this.organizationalUnitId,
    this.regions,
  });
  factory StackSetAutoDeploymentTargetSummary.fromXml(_s.XmlElement elem) {
    return StackSetAutoDeploymentTargetSummary(
      organizationalUnitId:
          _s.extractXmlStringValue(elem, 'OrganizationalUnitId'),
      regions: _s
          .extractXmlChild(elem, 'Regions')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
    );
  }

  Map<String, dynamic> toJson() {
    final organizationalUnitId = this.organizationalUnitId;
    final regions = this.regions;
    return {
      if (organizationalUnitId != null)
        'OrganizationalUnitId': organizationalUnitId,
      if (regions != null) 'Regions': regions,
    };
  }
}

/// The <code>StackSummary</code> Data Type
///
/// @nodoc
class StackSummary {
  /// The time the stack was created.
  final DateTime creationTime;

  /// The name associated with the stack.
  final String stackName;

  /// The current status of the stack.
  final StackStatus stackStatus;

  /// The time the stack was deleted.
  final DateTime? deletionTime;

  /// Summarizes information about whether a stack's actual configuration differs,
  /// or has <i>drifted</i>, from its expected configuration, as defined in the
  /// stack template and any values specified as template parameters. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-drift.html">Detect
  /// unmanaged configuration changes to stacks and resources with drift
  /// detection</a>.
  final StackDriftInformationSummary? driftInformation;

  /// Information about the most recent operations performed on this stack.
  final List<OperationEntry>? lastOperations;

  /// The time the stack was last updated. This field will only be returned if the
  /// stack has been updated at least once.
  final DateTime? lastUpdatedTime;

  /// For nested stacks, the stack ID of the direct parent of this stack. For the
  /// first level of nested stacks, the root stack is also the parent stack.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-nested-stacks.html">Nested
  /// stacks</a> in the <i>CloudFormation User Guide</i>.
  final String? parentId;

  /// For nested stacks, the stack ID of the top-level stack to which the nested
  /// stack ultimately belongs.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-nested-stacks.html">Nested
  /// stacks</a> in the <i>CloudFormation User Guide</i>.
  final String? rootId;

  /// Unique stack identifier.
  final String? stackId;

  /// Success/Failure message associated with the stack status.
  final String? stackStatusReason;

  /// The template description of the template used to create the stack.
  final String? templateDescription;

  StackSummary({
    required this.creationTime,
    required this.stackName,
    required this.stackStatus,
    this.deletionTime,
    this.driftInformation,
    this.lastOperations,
    this.lastUpdatedTime,
    this.parentId,
    this.rootId,
    this.stackId,
    this.stackStatusReason,
    this.templateDescription,
  });
  factory StackSummary.fromXml(_s.XmlElement elem) {
    return StackSummary(
      creationTime: _s.extractXmlDateTimeValue(elem, 'CreationTime')!,
      stackName: _s.extractXmlStringValue(elem, 'StackName')!,
      stackStatus: _s
          .extractXmlStringValue(elem, 'StackStatus')!
          .let(StackStatus.fromString),
      deletionTime: _s.extractXmlDateTimeValue(elem, 'DeletionTime'),
      driftInformation: _s
          .extractXmlChild(elem, 'DriftInformation')
          ?.let(StackDriftInformationSummary.fromXml),
      lastOperations: _s.extractXmlChild(elem, 'LastOperations')?.let((elem) =>
          elem.findElements('member').map(OperationEntry.fromXml).toList()),
      lastUpdatedTime: _s.extractXmlDateTimeValue(elem, 'LastUpdatedTime'),
      parentId: _s.extractXmlStringValue(elem, 'ParentId'),
      rootId: _s.extractXmlStringValue(elem, 'RootId'),
      stackId: _s.extractXmlStringValue(elem, 'StackId'),
      stackStatusReason: _s.extractXmlStringValue(elem, 'StackStatusReason'),
      templateDescription:
          _s.extractXmlStringValue(elem, 'TemplateDescription'),
    );
  }

  Map<String, dynamic> toJson() {
    final creationTime = this.creationTime;
    final stackName = this.stackName;
    final stackStatus = this.stackStatus;
    final deletionTime = this.deletionTime;
    final driftInformation = this.driftInformation;
    final lastOperations = this.lastOperations;
    final lastUpdatedTime = this.lastUpdatedTime;
    final parentId = this.parentId;
    final rootId = this.rootId;
    final stackId = this.stackId;
    final stackStatusReason = this.stackStatusReason;
    final templateDescription = this.templateDescription;
    return {
      'CreationTime': iso8601ToJson(creationTime),
      'StackName': stackName,
      'StackStatus': stackStatus.value,
      if (deletionTime != null) 'DeletionTime': iso8601ToJson(deletionTime),
      if (driftInformation != null) 'DriftInformation': driftInformation,
      if (lastOperations != null) 'LastOperations': lastOperations,
      if (lastUpdatedTime != null)
        'LastUpdatedTime': iso8601ToJson(lastUpdatedTime),
      if (parentId != null) 'ParentId': parentId,
      if (rootId != null) 'RootId': rootId,
      if (stackId != null) 'StackId': stackId,
      if (stackStatusReason != null) 'StackStatusReason': stackStatusReason,
      if (templateDescription != null)
        'TemplateDescription': templateDescription,
    };
  }
}

/// @nodoc
class StackStatus {
  static const createInProgress = StackStatus._('CREATE_IN_PROGRESS');
  static const createFailed = StackStatus._('CREATE_FAILED');
  static const createComplete = StackStatus._('CREATE_COMPLETE');
  static const rollbackInProgress = StackStatus._('ROLLBACK_IN_PROGRESS');
  static const rollbackFailed = StackStatus._('ROLLBACK_FAILED');
  static const rollbackComplete = StackStatus._('ROLLBACK_COMPLETE');
  static const deleteInProgress = StackStatus._('DELETE_IN_PROGRESS');
  static const deleteFailed = StackStatus._('DELETE_FAILED');
  static const deleteComplete = StackStatus._('DELETE_COMPLETE');
  static const updateInProgress = StackStatus._('UPDATE_IN_PROGRESS');
  static const updateCompleteCleanupInProgress =
      StackStatus._('UPDATE_COMPLETE_CLEANUP_IN_PROGRESS');
  static const updateComplete = StackStatus._('UPDATE_COMPLETE');
  static const updateFailed = StackStatus._('UPDATE_FAILED');
  static const updateRollbackInProgress =
      StackStatus._('UPDATE_ROLLBACK_IN_PROGRESS');
  static const updateRollbackFailed = StackStatus._('UPDATE_ROLLBACK_FAILED');
  static const updateRollbackCompleteCleanupInProgress =
      StackStatus._('UPDATE_ROLLBACK_COMPLETE_CLEANUP_IN_PROGRESS');
  static const updateRollbackComplete =
      StackStatus._('UPDATE_ROLLBACK_COMPLETE');
  static const reviewInProgress = StackStatus._('REVIEW_IN_PROGRESS');
  static const importInProgress = StackStatus._('IMPORT_IN_PROGRESS');
  static const importComplete = StackStatus._('IMPORT_COMPLETE');
  static const importRollbackInProgress =
      StackStatus._('IMPORT_ROLLBACK_IN_PROGRESS');
  static const importRollbackFailed = StackStatus._('IMPORT_ROLLBACK_FAILED');
  static const importRollbackComplete =
      StackStatus._('IMPORT_ROLLBACK_COMPLETE');

  final String value;

  const StackStatus._(this.value);

  static const values = [
    createInProgress,
    createFailed,
    createComplete,
    rollbackInProgress,
    rollbackFailed,
    rollbackComplete,
    deleteInProgress,
    deleteFailed,
    deleteComplete,
    updateInProgress,
    updateCompleteCleanupInProgress,
    updateComplete,
    updateFailed,
    updateRollbackInProgress,
    updateRollbackFailed,
    updateRollbackCompleteCleanupInProgress,
    updateRollbackComplete,
    reviewInProgress,
    importInProgress,
    importComplete,
    importRollbackInProgress,
    importRollbackFailed,
    importRollbackComplete
  ];

  static StackStatus fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => StackStatus._(value));

  @override
  bool operator ==(other) => other is StackStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about whether the stack's actual configuration differs,
/// or has <i>drifted</i>, from its expected configuration, as defined in the
/// stack template and any values specified as template parameters. A stack is
/// considered to have drifted if one or more of its resources have drifted.
///
/// @nodoc
class StackDriftInformationSummary {
  /// Status of the stack's actual configuration compared to its expected template
  /// configuration.
  ///
  /// <ul>
  /// <li>
  /// <code>DRIFTED</code>: The stack differs from its expected template
  /// configuration. A stack is considered to have drifted if one or more of its
  /// resources have drifted.
  /// </li>
  /// <li>
  /// <code>NOT_CHECKED</code>: CloudFormation hasn't checked if the stack differs
  /// from its expected template configuration.
  /// </li>
  /// <li>
  /// <code>IN_SYNC</code>: The stack's actual configuration matches its expected
  /// template configuration.
  /// </li>
  /// <li>
  /// <code>UNKNOWN</code>: CloudFormation could not run drift detection for a
  /// resource in the stack.
  /// </li>
  /// </ul>
  final StackDriftStatus stackDriftStatus;

  /// Most recent time when a drift detection operation was initiated on the
  /// stack, or any of its individual resources that support drift detection.
  final DateTime? lastCheckTimestamp;

  StackDriftInformationSummary({
    required this.stackDriftStatus,
    this.lastCheckTimestamp,
  });
  factory StackDriftInformationSummary.fromXml(_s.XmlElement elem) {
    return StackDriftInformationSummary(
      stackDriftStatus: _s
          .extractXmlStringValue(elem, 'StackDriftStatus')!
          .let(StackDriftStatus.fromString),
      lastCheckTimestamp:
          _s.extractXmlDateTimeValue(elem, 'LastCheckTimestamp'),
    );
  }

  Map<String, dynamic> toJson() {
    final stackDriftStatus = this.stackDriftStatus;
    final lastCheckTimestamp = this.lastCheckTimestamp;
    return {
      'StackDriftStatus': stackDriftStatus.value,
      if (lastCheckTimestamp != null)
        'LastCheckTimestamp': iso8601ToJson(lastCheckTimestamp),
    };
  }
}

/// Contains information about a CloudFormation operation.
///
/// @nodoc
class OperationEntry {
  /// The unique identifier for the operation.
  final String? operationId;

  /// The type of operation.
  final OperationType? operationType;

  OperationEntry({
    this.operationId,
    this.operationType,
  });
  factory OperationEntry.fromXml(_s.XmlElement elem) {
    return OperationEntry(
      operationId: _s.extractXmlStringValue(elem, 'OperationId'),
      operationType: _s
          .extractXmlStringValue(elem, 'OperationType')
          ?.let(OperationType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final operationId = this.operationId;
    final operationType = this.operationType;
    return {
      if (operationId != null) 'OperationId': operationId,
      if (operationType != null) 'OperationType': operationType.value,
    };
  }
}

/// @nodoc
class OperationType {
  static const createStack = OperationType._('CREATE_STACK');
  static const updateStack = OperationType._('UPDATE_STACK');
  static const deleteStack = OperationType._('DELETE_STACK');
  static const continueRollback = OperationType._('CONTINUE_ROLLBACK');
  static const rollback = OperationType._('ROLLBACK');
  static const createChangeset = OperationType._('CREATE_CHANGESET');

  final String value;

  const OperationType._(this.value);

  static const values = [
    createStack,
    updateStack,
    deleteStack,
    continueRollback,
    rollback,
    createChangeset
  ];

  static OperationType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => OperationType._(value));

  @override
  bool operator ==(other) => other is OperationType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains high-level information about the specified stack resource.
///
/// @nodoc
class StackResourceSummary {
  /// Time the status was updated.
  final DateTime lastUpdatedTimestamp;

  /// The logical name of the resource specified in the template.
  final String logicalResourceId;

  /// Current status of the resource.
  final ResourceStatus resourceStatus;

  /// Type of resource. (For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html">Amazon
  /// Web Services resource and property types reference</a> in the
  /// <i>CloudFormation User Guide</i>.)
  final String resourceType;

  /// Information about whether the resource's actual configuration differs, or
  /// has <i>drifted</i>, from its expected configuration, as defined in the stack
  /// template and any values specified as template parameters. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-drift.html">Detect
  /// unmanaged configuration changes to stacks and resources with drift
  /// detection</a>.
  final StackResourceDriftInformationSummary? driftInformation;

  /// Contains information about the module from which the resource was created,
  /// if the resource was created from a module included in the stack template.
  final ModuleInfo? moduleInfo;

  /// The name or unique identifier that corresponds to a physical instance ID of
  /// the resource.
  final String? physicalResourceId;

  /// Success/failure message associated with the resource.
  final String? resourceStatusReason;

  StackResourceSummary({
    required this.lastUpdatedTimestamp,
    required this.logicalResourceId,
    required this.resourceStatus,
    required this.resourceType,
    this.driftInformation,
    this.moduleInfo,
    this.physicalResourceId,
    this.resourceStatusReason,
  });
  factory StackResourceSummary.fromXml(_s.XmlElement elem) {
    return StackResourceSummary(
      lastUpdatedTimestamp:
          _s.extractXmlDateTimeValue(elem, 'LastUpdatedTimestamp')!,
      logicalResourceId: _s.extractXmlStringValue(elem, 'LogicalResourceId')!,
      resourceStatus: _s
          .extractXmlStringValue(elem, 'ResourceStatus')!
          .let(ResourceStatus.fromString),
      resourceType: _s.extractXmlStringValue(elem, 'ResourceType')!,
      driftInformation: _s
          .extractXmlChild(elem, 'DriftInformation')
          ?.let(StackResourceDriftInformationSummary.fromXml),
      moduleInfo:
          _s.extractXmlChild(elem, 'ModuleInfo')?.let(ModuleInfo.fromXml),
      physicalResourceId: _s.extractXmlStringValue(elem, 'PhysicalResourceId'),
      resourceStatusReason:
          _s.extractXmlStringValue(elem, 'ResourceStatusReason'),
    );
  }

  Map<String, dynamic> toJson() {
    final lastUpdatedTimestamp = this.lastUpdatedTimestamp;
    final logicalResourceId = this.logicalResourceId;
    final resourceStatus = this.resourceStatus;
    final resourceType = this.resourceType;
    final driftInformation = this.driftInformation;
    final moduleInfo = this.moduleInfo;
    final physicalResourceId = this.physicalResourceId;
    final resourceStatusReason = this.resourceStatusReason;
    return {
      'LastUpdatedTimestamp': iso8601ToJson(lastUpdatedTimestamp),
      'LogicalResourceId': logicalResourceId,
      'ResourceStatus': resourceStatus.value,
      'ResourceType': resourceType,
      if (driftInformation != null) 'DriftInformation': driftInformation,
      if (moduleInfo != null) 'ModuleInfo': moduleInfo,
      if (physicalResourceId != null) 'PhysicalResourceId': physicalResourceId,
      if (resourceStatusReason != null)
        'ResourceStatusReason': resourceStatusReason,
    };
  }
}

/// @nodoc
class ResourceStatus {
  static const createInProgress = ResourceStatus._('CREATE_IN_PROGRESS');
  static const createFailed = ResourceStatus._('CREATE_FAILED');
  static const createComplete = ResourceStatus._('CREATE_COMPLETE');
  static const deleteInProgress = ResourceStatus._('DELETE_IN_PROGRESS');
  static const deleteFailed = ResourceStatus._('DELETE_FAILED');
  static const deleteComplete = ResourceStatus._('DELETE_COMPLETE');
  static const deleteSkipped = ResourceStatus._('DELETE_SKIPPED');
  static const updateInProgress = ResourceStatus._('UPDATE_IN_PROGRESS');
  static const updateFailed = ResourceStatus._('UPDATE_FAILED');
  static const updateComplete = ResourceStatus._('UPDATE_COMPLETE');
  static const importFailed = ResourceStatus._('IMPORT_FAILED');
  static const importComplete = ResourceStatus._('IMPORT_COMPLETE');
  static const importInProgress = ResourceStatus._('IMPORT_IN_PROGRESS');
  static const importRollbackInProgress =
      ResourceStatus._('IMPORT_ROLLBACK_IN_PROGRESS');
  static const importRollbackFailed =
      ResourceStatus._('IMPORT_ROLLBACK_FAILED');
  static const importRollbackComplete =
      ResourceStatus._('IMPORT_ROLLBACK_COMPLETE');
  static const exportFailed = ResourceStatus._('EXPORT_FAILED');
  static const exportComplete = ResourceStatus._('EXPORT_COMPLETE');
  static const exportInProgress = ResourceStatus._('EXPORT_IN_PROGRESS');
  static const exportRollbackInProgress =
      ResourceStatus._('EXPORT_ROLLBACK_IN_PROGRESS');
  static const exportRollbackFailed =
      ResourceStatus._('EXPORT_ROLLBACK_FAILED');
  static const exportRollbackComplete =
      ResourceStatus._('EXPORT_ROLLBACK_COMPLETE');
  static const updateRollbackInProgress =
      ResourceStatus._('UPDATE_ROLLBACK_IN_PROGRESS');
  static const updateRollbackComplete =
      ResourceStatus._('UPDATE_ROLLBACK_COMPLETE');
  static const updateRollbackFailed =
      ResourceStatus._('UPDATE_ROLLBACK_FAILED');
  static const rollbackInProgress = ResourceStatus._('ROLLBACK_IN_PROGRESS');
  static const rollbackComplete = ResourceStatus._('ROLLBACK_COMPLETE');
  static const rollbackFailed = ResourceStatus._('ROLLBACK_FAILED');

  final String value;

  const ResourceStatus._(this.value);

  static const values = [
    createInProgress,
    createFailed,
    createComplete,
    deleteInProgress,
    deleteFailed,
    deleteComplete,
    deleteSkipped,
    updateInProgress,
    updateFailed,
    updateComplete,
    importFailed,
    importComplete,
    importInProgress,
    importRollbackInProgress,
    importRollbackFailed,
    importRollbackComplete,
    exportFailed,
    exportComplete,
    exportInProgress,
    exportRollbackInProgress,
    exportRollbackFailed,
    exportRollbackComplete,
    updateRollbackInProgress,
    updateRollbackComplete,
    updateRollbackFailed,
    rollbackInProgress,
    rollbackComplete,
    rollbackFailed
  ];

  static ResourceStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResourceStatus._(value));

  @override
  bool operator ==(other) => other is ResourceStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Summarizes information about whether the resource's actual configuration
/// differs, or has <i>drifted</i>, from its expected configuration.
///
/// @nodoc
class StackResourceDriftInformationSummary {
  /// Status of the resource's actual configuration compared to its expected
  /// configuration.
  ///
  /// <ul>
  /// <li>
  /// <code>DELETED</code>: The resource differs from its expected configuration
  /// in that it has been deleted.
  /// </li>
  /// <li>
  /// <code>MODIFIED</code>: The resource differs from its expected configuration.
  /// </li>
  /// <li>
  /// <code>NOT_CHECKED</code>: CloudFormation hasn't checked if the resource
  /// differs from its expected configuration.
  ///
  /// Any resources that don't currently support drift detection have a status of
  /// <code>NOT_CHECKED</code>. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html">Resource
  /// type support for imports and drift detection</a>. If you performed an
  /// <a>ContinueUpdateRollback</a> operation on a stack, any resources included
  /// in <code>ResourcesToSkip</code> will also have a status of
  /// <code>NOT_CHECKED</code>. For more information about skipping resources
  /// during rollback operations, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-updating-stacks-continueupdaterollback.html">Continue
  /// rolling back an update</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// <li>
  /// <code>IN_SYNC</code>: The resource's actual configuration matches its
  /// expected configuration.
  /// </li>
  /// </ul>
  final StackResourceDriftStatus stackResourceDriftStatus;

  /// When CloudFormation last checked if the resource had drifted from its
  /// expected configuration.
  final DateTime? lastCheckTimestamp;

  StackResourceDriftInformationSummary({
    required this.stackResourceDriftStatus,
    this.lastCheckTimestamp,
  });
  factory StackResourceDriftInformationSummary.fromXml(_s.XmlElement elem) {
    return StackResourceDriftInformationSummary(
      stackResourceDriftStatus: _s
          .extractXmlStringValue(elem, 'StackResourceDriftStatus')!
          .let(StackResourceDriftStatus.fromString),
      lastCheckTimestamp:
          _s.extractXmlDateTimeValue(elem, 'LastCheckTimestamp'),
    );
  }

  Map<String, dynamic> toJson() {
    final stackResourceDriftStatus = this.stackResourceDriftStatus;
    final lastCheckTimestamp = this.lastCheckTimestamp;
    return {
      'StackResourceDriftStatus': stackResourceDriftStatus.value,
      if (lastCheckTimestamp != null)
        'LastCheckTimestamp': iso8601ToJson(lastCheckTimestamp),
    };
  }
}

/// Contains information about the module from which the resource was created,
/// if the resource was created from a module included in the stack template.
///
/// For more information about modules, see <a
/// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/modules.html">Create
/// reusable resource configurations that can be included across templates with
/// CloudFormation modules</a> in the <i>CloudFormation User Guide</i>.
///
/// @nodoc
class ModuleInfo {
  /// A concatenated list of the logical IDs of the module or modules that
  /// contains the resource. Modules are listed starting with the inner-most
  /// nested module, and separated by <code>/</code>.
  ///
  /// In the following example, the resource was created from a module,
  /// <code>moduleA</code>, that's nested inside a parent module,
  /// <code>moduleB</code>.
  ///
  /// <code>moduleA/moduleB</code>
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/module-ref-resources.html">Reference
  /// module resources in CloudFormation templates</a> in the <i>CloudFormation
  /// User Guide</i>.
  final String? logicalIdHierarchy;

  /// A concatenated list of the module type or types that contains the resource.
  /// Module types are listed starting with the inner-most nested module, and
  /// separated by <code>/</code>.
  ///
  /// In the following example, the resource was created from a module of type
  /// <code>AWS::First::Example::MODULE</code>, that's nested inside a parent
  /// module of type <code>AWS::Second::Example::MODULE</code>.
  ///
  /// <code>AWS::First::Example::MODULE/AWS::Second::Example::MODULE</code>
  final String? typeHierarchy;

  ModuleInfo({
    this.logicalIdHierarchy,
    this.typeHierarchy,
  });
  factory ModuleInfo.fromXml(_s.XmlElement elem) {
    return ModuleInfo(
      logicalIdHierarchy: _s.extractXmlStringValue(elem, 'LogicalIdHierarchy'),
      typeHierarchy: _s.extractXmlStringValue(elem, 'TypeHierarchy'),
    );
  }

  Map<String, dynamic> toJson() {
    final logicalIdHierarchy = this.logicalIdHierarchy;
    final typeHierarchy = this.typeHierarchy;
    return {
      if (logicalIdHierarchy != null) 'LogicalIdHierarchy': logicalIdHierarchy,
      if (typeHierarchy != null) 'TypeHierarchy': typeHierarchy,
    };
  }
}

/// @nodoc
class StackResourceDriftStatus {
  static const inSync = StackResourceDriftStatus._('IN_SYNC');
  static const modified = StackResourceDriftStatus._('MODIFIED');
  static const deleted = StackResourceDriftStatus._('DELETED');
  static const notChecked = StackResourceDriftStatus._('NOT_CHECKED');
  static const unknown = StackResourceDriftStatus._('UNKNOWN');
  static const unsupported = StackResourceDriftStatus._('UNSUPPORTED');

  final String value;

  const StackResourceDriftStatus._(this.value);

  static const values = [
    inSync,
    modified,
    deleted,
    notChecked,
    unknown,
    unsupported
  ];

  static StackResourceDriftStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StackResourceDriftStatus._(value));

  @override
  bool operator ==(other) =>
      other is StackResourceDriftStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The summary of a stack refactor operation.
///
/// @nodoc
class StackRefactorSummary {
  /// A description to help you identify the refactor.
  final String? description;

  /// The operation status that's provided after calling the
  /// <a>ExecuteStackRefactor</a> action.
  final StackRefactorExecutionStatus? executionStatus;

  /// A detailed explanation for the stack refactor <code>ExecutionStatus</code>.
  final String? executionStatusReason;

  /// The ID associated with the stack refactor created from the
  /// <a>CreateStackRefactor</a> action.
  final String? stackRefactorId;

  /// The stack refactor operation status that's provided after calling the
  /// <a>CreateStackRefactor</a> action.
  final StackRefactorStatus? status;

  /// A detailed explanation for the stack refactor <code>Status</code>.
  final String? statusReason;

  StackRefactorSummary({
    this.description,
    this.executionStatus,
    this.executionStatusReason,
    this.stackRefactorId,
    this.status,
    this.statusReason,
  });
  factory StackRefactorSummary.fromXml(_s.XmlElement elem) {
    return StackRefactorSummary(
      description: _s.extractXmlStringValue(elem, 'Description'),
      executionStatus: _s
          .extractXmlStringValue(elem, 'ExecutionStatus')
          ?.let(StackRefactorExecutionStatus.fromString),
      executionStatusReason:
          _s.extractXmlStringValue(elem, 'ExecutionStatusReason'),
      stackRefactorId: _s.extractXmlStringValue(elem, 'StackRefactorId'),
      status: _s
          .extractXmlStringValue(elem, 'Status')
          ?.let(StackRefactorStatus.fromString),
      statusReason: _s.extractXmlStringValue(elem, 'StatusReason'),
    );
  }

  Map<String, dynamic> toJson() {
    final description = this.description;
    final executionStatus = this.executionStatus;
    final executionStatusReason = this.executionStatusReason;
    final stackRefactorId = this.stackRefactorId;
    final status = this.status;
    final statusReason = this.statusReason;
    return {
      if (description != null) 'Description': description,
      if (executionStatus != null) 'ExecutionStatus': executionStatus.value,
      if (executionStatusReason != null)
        'ExecutionStatusReason': executionStatusReason,
      if (stackRefactorId != null) 'StackRefactorId': stackRefactorId,
      if (status != null) 'Status': status.value,
      if (statusReason != null) 'StatusReason': statusReason,
    };
  }
}

/// @nodoc
class StackRefactorExecutionStatus {
  static const unavailable = StackRefactorExecutionStatus._('UNAVAILABLE');
  static const available = StackRefactorExecutionStatus._('AVAILABLE');
  static const obsolete = StackRefactorExecutionStatus._('OBSOLETE');
  static const executeInProgress =
      StackRefactorExecutionStatus._('EXECUTE_IN_PROGRESS');
  static const executeComplete =
      StackRefactorExecutionStatus._('EXECUTE_COMPLETE');
  static const executeFailed = StackRefactorExecutionStatus._('EXECUTE_FAILED');
  static const rollbackInProgress =
      StackRefactorExecutionStatus._('ROLLBACK_IN_PROGRESS');
  static const rollbackComplete =
      StackRefactorExecutionStatus._('ROLLBACK_COMPLETE');
  static const rollbackFailed =
      StackRefactorExecutionStatus._('ROLLBACK_FAILED');

  final String value;

  const StackRefactorExecutionStatus._(this.value);

  static const values = [
    unavailable,
    available,
    obsolete,
    executeInProgress,
    executeComplete,
    executeFailed,
    rollbackInProgress,
    rollbackComplete,
    rollbackFailed
  ];

  static StackRefactorExecutionStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StackRefactorExecutionStatus._(value));

  @override
  bool operator ==(other) =>
      other is StackRefactorExecutionStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class StackRefactorStatus {
  static const createInProgress = StackRefactorStatus._('CREATE_IN_PROGRESS');
  static const createComplete = StackRefactorStatus._('CREATE_COMPLETE');
  static const createFailed = StackRefactorStatus._('CREATE_FAILED');
  static const deleteInProgress = StackRefactorStatus._('DELETE_IN_PROGRESS');
  static const deleteComplete = StackRefactorStatus._('DELETE_COMPLETE');
  static const deleteFailed = StackRefactorStatus._('DELETE_FAILED');

  final String value;

  const StackRefactorStatus._(this.value);

  static const values = [
    createInProgress,
    createComplete,
    createFailed,
    deleteInProgress,
    deleteComplete,
    deleteFailed
  ];

  static StackRefactorStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StackRefactorStatus._(value));

  @override
  bool operator ==(other) =>
      other is StackRefactorStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the stack and the action that CloudFormation will perform on it if
/// you execute the stack refactor.
///
/// @nodoc
class StackRefactorAction {
  /// The action that CloudFormation takes on the stack.
  final StackRefactorActionType? action;

  /// A description to help you identify the refactor.
  final String? description;

  /// The detection type is one of the following:
  ///
  /// <ul>
  /// <li>
  /// Auto: CloudFormation figured out the mapping on its own.
  /// </li>
  /// <li>
  /// Manual: The customer provided the mapping in the
  /// <code>ResourceMapping</code> parameter.
  /// </li>
  /// </ul>
  final StackRefactorDetection? detection;

  /// The description of the detection type.
  final String? detectionReason;

  /// The type that will be evaluated in the <code>StackRefactorAction</code>. The
  /// following are potential <code>Entity</code> types:
  ///
  /// <ul>
  /// <li>
  /// <code>Stack</code>
  /// </li>
  /// <li>
  /// <code>Resource</code>
  /// </li>
  /// </ul>
  final StackRefactorActionEntity? entity;

  /// The name or unique identifier associated with the physical instance of the
  /// resource.
  final String? physicalResourceId;

  /// A key-value pair that identifies the target resource. The key is an
  /// identifier property (for example, <code>BucketName</code> for
  /// <code>AWS::S3::Bucket</code> resources) and the value is the actual property
  /// value (for example, <code>MyS3Bucket</code>).
  final String? resourceIdentifier;

  /// The mapping for the stack resource <code>Source</code> and stack resource
  /// <code>Destination</code>.
  final ResourceMapping? resourceMapping;

  /// Assigns one or more tags to specified resources.
  final List<Tag>? tagResources;

  /// Removes one or more tags to specified resources.
  final List<String>? untagResources;

  StackRefactorAction({
    this.action,
    this.description,
    this.detection,
    this.detectionReason,
    this.entity,
    this.physicalResourceId,
    this.resourceIdentifier,
    this.resourceMapping,
    this.tagResources,
    this.untagResources,
  });
  factory StackRefactorAction.fromXml(_s.XmlElement elem) {
    return StackRefactorAction(
      action: _s
          .extractXmlStringValue(elem, 'Action')
          ?.let(StackRefactorActionType.fromString),
      description: _s.extractXmlStringValue(elem, 'Description'),
      detection: _s
          .extractXmlStringValue(elem, 'Detection')
          ?.let(StackRefactorDetection.fromString),
      detectionReason: _s.extractXmlStringValue(elem, 'DetectionReason'),
      entity: _s
          .extractXmlStringValue(elem, 'Entity')
          ?.let(StackRefactorActionEntity.fromString),
      physicalResourceId: _s.extractXmlStringValue(elem, 'PhysicalResourceId'),
      resourceIdentifier: _s.extractXmlStringValue(elem, 'ResourceIdentifier'),
      resourceMapping: _s
          .extractXmlChild(elem, 'ResourceMapping')
          ?.let(ResourceMapping.fromXml),
      tagResources: _s.extractXmlChild(elem, 'TagResources')?.let(
          (elem) => elem.findElements('member').map(Tag.fromXml).toList()),
      untagResources: _s
          .extractXmlChild(elem, 'UntagResources')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
    );
  }

  Map<String, dynamic> toJson() {
    final action = this.action;
    final description = this.description;
    final detection = this.detection;
    final detectionReason = this.detectionReason;
    final entity = this.entity;
    final physicalResourceId = this.physicalResourceId;
    final resourceIdentifier = this.resourceIdentifier;
    final resourceMapping = this.resourceMapping;
    final tagResources = this.tagResources;
    final untagResources = this.untagResources;
    return {
      if (action != null) 'Action': action.value,
      if (description != null) 'Description': description,
      if (detection != null) 'Detection': detection.value,
      if (detectionReason != null) 'DetectionReason': detectionReason,
      if (entity != null) 'Entity': entity.value,
      if (physicalResourceId != null) 'PhysicalResourceId': physicalResourceId,
      if (resourceIdentifier != null) 'ResourceIdentifier': resourceIdentifier,
      if (resourceMapping != null) 'ResourceMapping': resourceMapping,
      if (tagResources != null) 'TagResources': tagResources,
      if (untagResources != null) 'UntagResources': untagResources,
    };
  }
}

/// @nodoc
class StackRefactorActionType {
  static const move = StackRefactorActionType._('MOVE');
  static const create = StackRefactorActionType._('CREATE');

  final String value;

  const StackRefactorActionType._(this.value);

  static const values = [move, create];

  static StackRefactorActionType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StackRefactorActionType._(value));

  @override
  bool operator ==(other) =>
      other is StackRefactorActionType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class StackRefactorActionEntity {
  static const resource = StackRefactorActionEntity._('RESOURCE');
  static const stack = StackRefactorActionEntity._('STACK');

  final String value;

  const StackRefactorActionEntity._(this.value);

  static const values = [resource, stack];

  static StackRefactorActionEntity fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StackRefactorActionEntity._(value));

  @override
  bool operator ==(other) =>
      other is StackRefactorActionEntity && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class StackRefactorDetection {
  static const auto = StackRefactorDetection._('AUTO');
  static const manual = StackRefactorDetection._('MANUAL');

  final String value;

  const StackRefactorDetection._(this.value);

  static const values = [auto, manual];

  static StackRefactorDetection fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StackRefactorDetection._(value));

  @override
  bool operator ==(other) =>
      other is StackRefactorDetection && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Specifies the current source of the resource and the destination of where it
/// will be moved to.
///
/// @nodoc
class ResourceMapping {
  /// The destination stack <code>StackName</code> and
  /// <code>LogicalResourceId</code> for the resource being refactored.
  final ResourceLocation destination;

  /// The source stack <code>StackName</code> and <code>LogicalResourceId</code>
  /// for the resource being refactored.
  final ResourceLocation source;

  ResourceMapping({
    required this.destination,
    required this.source,
  });
  factory ResourceMapping.fromXml(_s.XmlElement elem) {
    return ResourceMapping(
      destination:
          ResourceLocation.fromXml(_s.extractXmlChild(elem, 'Destination')!),
      source: ResourceLocation.fromXml(_s.extractXmlChild(elem, 'Source')!),
    );
  }

  Map<String, dynamic> toJson() {
    final destination = this.destination;
    final source = this.source;
    return {
      'Destination': destination,
      'Source': source,
    };
  }

  Map<String, String> toQueryMap() {
    final destination = this.destination;
    final source = this.source;
    return {
      for (var e1 in destination.toQueryMap().entries)
        'Destination.${e1.key}': e1.value,
      for (var e1 in source.toQueryMap().entries) 'Source.${e1.key}': e1.value,
    };
  }
}

/// The location of the resource in a stack template.
///
/// @nodoc
class ResourceLocation {
  /// The logical name of the resource specified in the template.
  final String logicalResourceId;

  /// The name associated with the stack.
  final String stackName;

  ResourceLocation({
    required this.logicalResourceId,
    required this.stackName,
  });
  factory ResourceLocation.fromXml(_s.XmlElement elem) {
    return ResourceLocation(
      logicalResourceId: _s.extractXmlStringValue(elem, 'LogicalResourceId')!,
      stackName: _s.extractXmlStringValue(elem, 'StackName')!,
    );
  }

  Map<String, dynamic> toJson() {
    final logicalResourceId = this.logicalResourceId;
    final stackName = this.stackName;
    return {
      'LogicalResourceId': logicalResourceId,
      'StackName': stackName,
    };
  }

  Map<String, String> toQueryMap() {
    final logicalResourceId = this.logicalResourceId;
    final stackName = this.stackName;
    return {
      'LogicalResourceId': logicalResourceId,
      'StackName': stackName,
    };
  }
}

/// The structure that contains summary information about a stack instance.
///
/// @nodoc
class StackInstanceSummary {
  /// \[Self-managed permissions\] The name of the Amazon Web Services account
  /// that the stack instance is associated with.
  final String? account;

  /// Status of the stack instance's actual configuration compared to the expected
  /// template and parameter configuration of the StackSet it belongs to.
  ///
  /// <ul>
  /// <li>
  /// <code>DRIFTED</code>: The stack differs from the expected template and
  /// parameter configuration of the StackSet it belongs to. A stack instance is
  /// considered to have drifted if one or more of the resources in the associated
  /// stack have drifted.
  /// </li>
  /// <li>
  /// <code>NOT_CHECKED</code>: CloudFormation hasn't checked if the stack
  /// instance differs from its expected StackSet configuration.
  /// </li>
  /// <li>
  /// <code>IN_SYNC</code>: The stack instance's actual configuration matches its
  /// expected StackSet configuration.
  /// </li>
  /// <li>
  /// <code>UNKNOWN</code>: This value is reserved for future use.
  /// </li>
  /// </ul>
  final StackDriftStatus? driftStatus;

  /// Most recent time when CloudFormation performed a drift detection operation
  /// on the stack instance. This value will be <code>NULL</code> for any stack
  /// instance that drift detection hasn't yet been performed on.
  final DateTime? lastDriftCheckTimestamp;

  /// The last unique ID of a StackSet operation performed on a stack instance.
  final String? lastOperationId;

  /// \[Service-managed permissions\] The organization root ID or organizational
  /// unit (OU) IDs that you specified for <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_DeploymentTargets.html">DeploymentTargets</a>.
  final String? organizationalUnitId;

  /// The name of the Amazon Web Services Region that the stack instance is
  /// associated with.
  final String? region;

  /// The ID of the stack instance.
  final String? stackId;

  /// The detailed status of the stack instance.
  final StackInstanceComprehensiveStatus? stackInstanceStatus;

  /// The name or unique ID of the StackSet that the stack instance is associated
  /// with.
  final String? stackSetId;

  /// The status of the stack instance, in terms of its synchronization with its
  /// associated stack set.
  ///
  /// <ul>
  /// <li>
  /// <code>INOPERABLE</code>: A <code>DeleteStackInstances</code> operation has
  /// failed and left the stack in an unstable state. Stacks in this state are
  /// excluded from further <code>UpdateStackSet</code> operations. You might need
  /// to perform a <code>DeleteStackInstances</code> operation, with
  /// <code>RetainStacks</code> set to <code>true</code>, to delete the stack
  /// instance, and then delete the stack manually. <code>INOPERABLE</code> can be
  /// returned here when the cause is a failed import. If it's due to a failed
  /// import, the operation can be retried once the failures are fixed. To see if
  /// this is due to a failed import, call the <a>DescribeStackInstance</a> API
  /// operation, look at the <code>DetailedStatus</code> member returned in the
  /// <code>StackInstanceSummary</code> member.
  /// </li>
  /// <li>
  /// <code>OUTDATED</code>: The stack isn't currently up to date with the
  /// StackSet because:
  ///
  /// <ul>
  /// <li>
  /// The associated stack failed during a <code>CreateStackSet</code> or
  /// <code>UpdateStackSet</code> operation.
  /// </li>
  /// <li>
  /// The stack was part of a <code>CreateStackSet</code> or
  /// <code>UpdateStackSet</code> operation that failed or was stopped before the
  /// stack was created or updated.
  /// </li>
  /// </ul> </li>
  /// <li>
  /// <code>CURRENT</code>: The stack is currently up to date with the StackSet.
  /// </li>
  /// </ul>
  final StackInstanceStatus? status;

  /// The explanation for the specific status code assigned to this stack
  /// instance.
  final String? statusReason;

  StackInstanceSummary({
    this.account,
    this.driftStatus,
    this.lastDriftCheckTimestamp,
    this.lastOperationId,
    this.organizationalUnitId,
    this.region,
    this.stackId,
    this.stackInstanceStatus,
    this.stackSetId,
    this.status,
    this.statusReason,
  });
  factory StackInstanceSummary.fromXml(_s.XmlElement elem) {
    return StackInstanceSummary(
      account: _s.extractXmlStringValue(elem, 'Account'),
      driftStatus: _s
          .extractXmlStringValue(elem, 'DriftStatus')
          ?.let(StackDriftStatus.fromString),
      lastDriftCheckTimestamp:
          _s.extractXmlDateTimeValue(elem, 'LastDriftCheckTimestamp'),
      lastOperationId: _s.extractXmlStringValue(elem, 'LastOperationId'),
      organizationalUnitId:
          _s.extractXmlStringValue(elem, 'OrganizationalUnitId'),
      region: _s.extractXmlStringValue(elem, 'Region'),
      stackId: _s.extractXmlStringValue(elem, 'StackId'),
      stackInstanceStatus: _s
          .extractXmlChild(elem, 'StackInstanceStatus')
          ?.let(StackInstanceComprehensiveStatus.fromXml),
      stackSetId: _s.extractXmlStringValue(elem, 'StackSetId'),
      status: _s
          .extractXmlStringValue(elem, 'Status')
          ?.let(StackInstanceStatus.fromString),
      statusReason: _s.extractXmlStringValue(elem, 'StatusReason'),
    );
  }

  Map<String, dynamic> toJson() {
    final account = this.account;
    final driftStatus = this.driftStatus;
    final lastDriftCheckTimestamp = this.lastDriftCheckTimestamp;
    final lastOperationId = this.lastOperationId;
    final organizationalUnitId = this.organizationalUnitId;
    final region = this.region;
    final stackId = this.stackId;
    final stackInstanceStatus = this.stackInstanceStatus;
    final stackSetId = this.stackSetId;
    final status = this.status;
    final statusReason = this.statusReason;
    return {
      if (account != null) 'Account': account,
      if (driftStatus != null) 'DriftStatus': driftStatus.value,
      if (lastDriftCheckTimestamp != null)
        'LastDriftCheckTimestamp': iso8601ToJson(lastDriftCheckTimestamp),
      if (lastOperationId != null) 'LastOperationId': lastOperationId,
      if (organizationalUnitId != null)
        'OrganizationalUnitId': organizationalUnitId,
      if (region != null) 'Region': region,
      if (stackId != null) 'StackId': stackId,
      if (stackInstanceStatus != null)
        'StackInstanceStatus': stackInstanceStatus,
      if (stackSetId != null) 'StackSetId': stackSetId,
      if (status != null) 'Status': status.value,
      if (statusReason != null) 'StatusReason': statusReason,
    };
  }
}

/// @nodoc
class StackInstanceStatus {
  static const current = StackInstanceStatus._('CURRENT');
  static const outdated = StackInstanceStatus._('OUTDATED');
  static const inoperable = StackInstanceStatus._('INOPERABLE');

  final String value;

  const StackInstanceStatus._(this.value);

  static const values = [current, outdated, inoperable];

  static StackInstanceStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StackInstanceStatus._(value));

  @override
  bool operator ==(other) =>
      other is StackInstanceStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The detailed status of the stack instance.
///
/// @nodoc
class StackInstanceComprehensiveStatus {
  /// <ul>
  /// <li>
  /// <code>CANCELLED</code>: The operation in the specified account and Region
  /// has been canceled. This is either because a user has stopped the StackSet
  /// operation, or because the failure tolerance of the StackSet operation has
  /// been exceeded.
  /// </li>
  /// <li>
  /// <code>FAILED</code>: The operation in the specified account and Region
  /// failed. If the StackSet operation fails in enough accounts within a Region,
  /// the failure tolerance for the StackSet operation as a whole might be
  /// exceeded.
  /// </li>
  /// <li>
  /// <code>FAILED_IMPORT</code>: The import of the stack instance in the
  /// specified account and Region failed and left the stack in an unstable state.
  /// Once the issues causing the failure are fixed, the import operation can be
  /// retried. If enough StackSet operations fail in enough accounts within a
  /// Region, the failure tolerance for the StackSet operation as a whole might be
  /// exceeded.
  /// </li>
  /// <li>
  /// <code>INOPERABLE</code>: A <code>DeleteStackInstances</code> operation has
  /// failed and left the stack in an unstable state. Stacks in this state are
  /// excluded from further <code>UpdateStackSet</code> operations. You might need
  /// to perform a <code>DeleteStackInstances</code> operation, with
  /// <code>RetainStacks</code> set to <code>true</code>, to delete the stack
  /// instance, and then delete the stack manually.
  /// </li>
  /// <li>
  /// <code>PENDING</code>: The operation in the specified account and Region has
  /// yet to start.
  /// </li>
  /// <li>
  /// <code>RUNNING</code>: The operation in the specified account and Region is
  /// currently in progress.
  /// </li>
  /// <li>
  /// <code>SKIPPED_SUSPENDED_ACCOUNT</code>: The operation in the specified
  /// account and Region has been skipped because the account was suspended at the
  /// time of the operation.
  /// </li>
  /// <li>
  /// <code>SUCCEEDED</code>: The operation in the specified account and Region
  /// completed successfully.
  /// </li>
  /// </ul>
  final StackInstanceDetailedStatus? detailedStatus;

  StackInstanceComprehensiveStatus({
    this.detailedStatus,
  });
  factory StackInstanceComprehensiveStatus.fromXml(_s.XmlElement elem) {
    return StackInstanceComprehensiveStatus(
      detailedStatus: _s
          .extractXmlStringValue(elem, 'DetailedStatus')
          ?.let(StackInstanceDetailedStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final detailedStatus = this.detailedStatus;
    return {
      if (detailedStatus != null) 'DetailedStatus': detailedStatus.value,
    };
  }
}

/// @nodoc
class StackInstanceDetailedStatus {
  static const pending = StackInstanceDetailedStatus._('PENDING');
  static const running = StackInstanceDetailedStatus._('RUNNING');
  static const succeeded = StackInstanceDetailedStatus._('SUCCEEDED');
  static const failed = StackInstanceDetailedStatus._('FAILED');
  static const cancelled = StackInstanceDetailedStatus._('CANCELLED');
  static const inoperable = StackInstanceDetailedStatus._('INOPERABLE');
  static const skippedSuspendedAccount =
      StackInstanceDetailedStatus._('SKIPPED_SUSPENDED_ACCOUNT');
  static const failedImport = StackInstanceDetailedStatus._('FAILED_IMPORT');

  final String value;

  const StackInstanceDetailedStatus._(this.value);

  static const values = [
    pending,
    running,
    succeeded,
    failed,
    cancelled,
    inoperable,
    skippedSuspendedAccount,
    failedImport
  ];

  static StackInstanceDetailedStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StackInstanceDetailedStatus._(value));

  @override
  bool operator ==(other) =>
      other is StackInstanceDetailedStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The filter to apply to stack instances
///
/// @nodoc
class StackInstanceFilter {
  /// The type of filter to apply.
  final StackInstanceFilterName? name;

  /// The status to filter by.
  final String? values;

  StackInstanceFilter({
    this.name,
    this.values,
  });

  Map<String, dynamic> toJson() {
    final name = this.name;
    final values = this.values;
    return {
      if (name != null) 'Name': name.value,
      if (values != null) 'Values': values,
    };
  }

  Map<String, String> toQueryMap() {
    final name = this.name;
    final values = this.values;
    return {
      if (name != null) 'Name': name.value,
      if (values != null) 'Values': values,
    };
  }
}

/// @nodoc
class StackInstanceFilterName {
  static const detailedStatus = StackInstanceFilterName._('DETAILED_STATUS');
  static const lastOperationId = StackInstanceFilterName._('LAST_OPERATION_ID');
  static const driftStatus = StackInstanceFilterName._('DRIFT_STATUS');

  final String value;

  const StackInstanceFilterName._(this.value);

  static const values = [detailedStatus, lastOperationId, driftStatus];

  static StackInstanceFilterName fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StackInstanceFilterName._(value));

  @override
  bool operator ==(other) =>
      other is StackInstanceFilterName && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The structure containing summary information about resource drifts for a
/// stack instance.
///
/// @nodoc
class StackInstanceResourceDriftsSummary {
  /// The logical name of the resource specified in the template.
  final String logicalResourceId;

  /// Type of resource. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html">Amazon
  /// Web Services resource and property types reference</a> in the
  /// <i>CloudFormation User Guide</i>.
  final String resourceType;

  /// The ID of the stack instance.
  final String stackId;

  /// The drift status of the resource in a stack instance.
  ///
  /// <ul>
  /// <li>
  /// <code>DELETED</code>: The resource differs from its expected template
  /// configuration in that the resource has been deleted.
  /// </li>
  /// <li>
  /// <code>MODIFIED</code>: One or more resource properties differ from their
  /// expected template values.
  /// </li>
  /// <li>
  /// <code>IN_SYNC</code>: The resource's actual configuration matches its
  /// expected template configuration.
  /// </li>
  /// <li>
  /// <code>NOT_CHECKED</code>: CloudFormation doesn't currently return this
  /// value.
  /// </li>
  /// </ul>
  final StackResourceDriftStatus stackResourceDriftStatus;

  /// Time at which the stack instance drift detection operation was initiated.
  final DateTime timestamp;

  /// The name or unique identifier that corresponds to a physical instance ID of
  /// a resource supported by CloudFormation.
  final String? physicalResourceId;

  /// Context information that enables CloudFormation to uniquely identify a
  /// resource. CloudFormation uses context key-value pairs in cases where a
  /// resource's logical and physical IDs aren't enough to uniquely identify that
  /// resource. Each context key-value pair specifies a unique resource that
  /// contains the targeted resource.
  final List<PhysicalResourceIdContextKeyValuePair>? physicalResourceIdContext;

  /// Status of the actual configuration of the resource compared to its expected
  /// configuration. These will be present only for resources whose
  /// <code>StackInstanceResourceDriftStatus</code> is <code>MODIFIED</code>.
  final List<PropertyDifference>? propertyDifferences;

  StackInstanceResourceDriftsSummary({
    required this.logicalResourceId,
    required this.resourceType,
    required this.stackId,
    required this.stackResourceDriftStatus,
    required this.timestamp,
    this.physicalResourceId,
    this.physicalResourceIdContext,
    this.propertyDifferences,
  });
  factory StackInstanceResourceDriftsSummary.fromXml(_s.XmlElement elem) {
    return StackInstanceResourceDriftsSummary(
      logicalResourceId: _s.extractXmlStringValue(elem, 'LogicalResourceId')!,
      resourceType: _s.extractXmlStringValue(elem, 'ResourceType')!,
      stackId: _s.extractXmlStringValue(elem, 'StackId')!,
      stackResourceDriftStatus: _s
          .extractXmlStringValue(elem, 'StackResourceDriftStatus')!
          .let(StackResourceDriftStatus.fromString),
      timestamp: _s.extractXmlDateTimeValue(elem, 'Timestamp')!,
      physicalResourceId: _s.extractXmlStringValue(elem, 'PhysicalResourceId'),
      physicalResourceIdContext: _s
          .extractXmlChild(elem, 'PhysicalResourceIdContext')
          ?.let((elem) => elem
              .findElements('member')
              .map(PhysicalResourceIdContextKeyValuePair.fromXml)
              .toList()),
      propertyDifferences: _s.extractXmlChild(elem, 'PropertyDifferences')?.let(
          (elem) => elem
              .findElements('member')
              .map(PropertyDifference.fromXml)
              .toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final logicalResourceId = this.logicalResourceId;
    final resourceType = this.resourceType;
    final stackId = this.stackId;
    final stackResourceDriftStatus = this.stackResourceDriftStatus;
    final timestamp = this.timestamp;
    final physicalResourceId = this.physicalResourceId;
    final physicalResourceIdContext = this.physicalResourceIdContext;
    final propertyDifferences = this.propertyDifferences;
    return {
      'LogicalResourceId': logicalResourceId,
      'ResourceType': resourceType,
      'StackId': stackId,
      'StackResourceDriftStatus': stackResourceDriftStatus.value,
      'Timestamp': iso8601ToJson(timestamp),
      if (physicalResourceId != null) 'PhysicalResourceId': physicalResourceId,
      if (physicalResourceIdContext != null)
        'PhysicalResourceIdContext': physicalResourceIdContext,
      if (propertyDifferences != null)
        'PropertyDifferences': propertyDifferences,
    };
  }
}

/// Information about a resource property whose actual value differs from its
/// expected value, as defined in the stack template and any values specified as
/// template parameters. These will be present only for resources whose
/// <code>StackResourceDriftStatus</code> is <code>MODIFIED</code>. For more
/// information, see <a
/// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-drift.html">Detect
/// unmanaged configuration changes to stacks and resources with drift
/// detection</a>.
///
/// @nodoc
class PropertyDifference {
  /// The actual property value of the resource property.
  final String actualValue;

  /// The type of property difference.
  ///
  /// <ul>
  /// <li>
  /// <code>ADD</code>: A value has been added to a resource property that's an
  /// array or list data type.
  /// </li>
  /// <li>
  /// <code>REMOVE</code>: The property has been removed from the current resource
  /// configuration.
  /// </li>
  /// <li>
  /// <code>NOT_EQUAL</code>: The current property value differs from its expected
  /// value (as defined in the stack template and any values specified as template
  /// parameters).
  /// </li>
  /// </ul>
  final DifferenceType differenceType;

  /// The expected property value of the resource property, as defined in the
  /// stack template and any values specified as template parameters.
  final String expectedValue;

  /// The fully-qualified path to the resource property.
  final String propertyPath;

  PropertyDifference({
    required this.actualValue,
    required this.differenceType,
    required this.expectedValue,
    required this.propertyPath,
  });
  factory PropertyDifference.fromXml(_s.XmlElement elem) {
    return PropertyDifference(
      actualValue: _s.extractXmlStringValue(elem, 'ActualValue')!,
      differenceType: _s
          .extractXmlStringValue(elem, 'DifferenceType')!
          .let(DifferenceType.fromString),
      expectedValue: _s.extractXmlStringValue(elem, 'ExpectedValue')!,
      propertyPath: _s.extractXmlStringValue(elem, 'PropertyPath')!,
    );
  }

  Map<String, dynamic> toJson() {
    final actualValue = this.actualValue;
    final differenceType = this.differenceType;
    final expectedValue = this.expectedValue;
    final propertyPath = this.propertyPath;
    return {
      'ActualValue': actualValue,
      'DifferenceType': differenceType.value,
      'ExpectedValue': expectedValue,
      'PropertyPath': propertyPath,
    };
  }
}

/// @nodoc
class DifferenceType {
  static const add = DifferenceType._('ADD');
  static const remove = DifferenceType._('REMOVE');
  static const notEqual = DifferenceType._('NOT_EQUAL');

  final String value;

  const DifferenceType._(this.value);

  static const values = [add, remove, notEqual];

  static DifferenceType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DifferenceType._(value));

  @override
  bool operator ==(other) => other is DifferenceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Context information that enables CloudFormation to uniquely identify a
/// resource. CloudFormation uses context key-value pairs in cases where a
/// resource's logical and physical IDs aren't enough to uniquely identify that
/// resource. Each context key-value pair specifies a resource that contains the
/// targeted resource.
///
/// @nodoc
class PhysicalResourceIdContextKeyValuePair {
  /// The resource context key.
  final String key;

  /// The resource context value.
  final String value;

  PhysicalResourceIdContextKeyValuePair({
    required this.key,
    required this.value,
  });
  factory PhysicalResourceIdContextKeyValuePair.fromXml(_s.XmlElement elem) {
    return PhysicalResourceIdContextKeyValuePair(
      key: _s.extractXmlStringValue(elem, 'Key')!,
      value: _s.extractXmlStringValue(elem, 'Value')!,
    );
  }

  Map<String, dynamic> toJson() {
    final key = this.key;
    final value = this.value;
    return {
      'Key': key,
      'Value': value,
    };
  }
}

/// A summary of the resource scan. This is returned by the
/// <code>ListResourceScan</code> API action.
///
/// @nodoc
class ResourceScanSummary {
  /// The time that the resource scan was finished.
  final DateTime? endTime;

  /// The percentage of the resource scan that has been completed.
  final double? percentageCompleted;

  /// The Amazon Resource Name (ARN) of the resource scan.
  final String? resourceScanId;

  /// The scan type that has been completed.
  final ScanType? scanType;

  /// The time that the resource scan was started.
  final DateTime? startTime;

  /// Status of the resource scan.
  /// <dl> <dt> IN_PROGRESS </dt> <dd>
  /// The resource scan is still in progress.
  /// </dd> <dt> COMPLETE </dt> <dd>
  /// The resource scan is complete.
  /// </dd> <dt> EXPIRED </dt> <dd>
  /// The resource scan has expired.
  /// </dd> <dt> FAILED </dt> <dd>
  /// The resource scan has failed.
  /// </dd> </dl>
  final ResourceScanStatus? status;

  /// The reason for the resource scan status, providing more information if a
  /// failure happened.
  final String? statusReason;

  ResourceScanSummary({
    this.endTime,
    this.percentageCompleted,
    this.resourceScanId,
    this.scanType,
    this.startTime,
    this.status,
    this.statusReason,
  });
  factory ResourceScanSummary.fromXml(_s.XmlElement elem) {
    return ResourceScanSummary(
      endTime: _s.extractXmlDateTimeValue(elem, 'EndTime'),
      percentageCompleted:
          _s.extractXmlDoubleValue(elem, 'PercentageCompleted'),
      resourceScanId: _s.extractXmlStringValue(elem, 'ResourceScanId'),
      scanType:
          _s.extractXmlStringValue(elem, 'ScanType')?.let(ScanType.fromString),
      startTime: _s.extractXmlDateTimeValue(elem, 'StartTime'),
      status: _s
          .extractXmlStringValue(elem, 'Status')
          ?.let(ResourceScanStatus.fromString),
      statusReason: _s.extractXmlStringValue(elem, 'StatusReason'),
    );
  }

  Map<String, dynamic> toJson() {
    final endTime = this.endTime;
    final percentageCompleted = this.percentageCompleted;
    final resourceScanId = this.resourceScanId;
    final scanType = this.scanType;
    final startTime = this.startTime;
    final status = this.status;
    final statusReason = this.statusReason;
    return {
      if (endTime != null) 'EndTime': iso8601ToJson(endTime),
      if (percentageCompleted != null)
        'PercentageCompleted': _s.encodeJsonDouble(percentageCompleted),
      if (resourceScanId != null) 'ResourceScanId': resourceScanId,
      if (scanType != null) 'ScanType': scanType.value,
      if (startTime != null) 'StartTime': iso8601ToJson(startTime),
      if (status != null) 'Status': status.value,
      if (statusReason != null) 'StatusReason': statusReason,
    };
  }
}

/// @nodoc
class ResourceScanStatus {
  static const inProgress = ResourceScanStatus._('IN_PROGRESS');
  static const failed = ResourceScanStatus._('FAILED');
  static const complete = ResourceScanStatus._('COMPLETE');
  static const expired = ResourceScanStatus._('EXPIRED');

  final String value;

  const ResourceScanStatus._(this.value);

  static const values = [inProgress, failed, complete, expired];

  static ResourceScanStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResourceScanStatus._(value));

  @override
  bool operator ==(other) =>
      other is ResourceScanStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ScanType {
  static const full = ScanType._('FULL');
  static const partial = ScanType._('PARTIAL');

  final String value;

  const ScanType._(this.value);

  static const values = [full, partial];

  static ScanType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ScanType._(value));

  @override
  bool operator ==(other) => other is ScanType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A scanned resource returned by <code>ListResourceScanResources</code> or
/// <code>ListResourceScanRelatedResources</code>.
///
/// @nodoc
class ScannedResource {
  /// If <code>true</code>, the resource is managed by a CloudFormation stack.
  final bool? managedByStack;

  /// A list of up to 256 key-value pairs that identifies for the scanned
  /// resource. The key is the name of one of the primary identifiers for the
  /// resource. (Primary identifiers are specified in the
  /// <code>primaryIdentifier</code> list in the resource schema.) The value is
  /// the value of that primary identifier. For example, for a
  /// <code>AWS::DynamoDB::Table</code> resource, the primary identifiers is
  /// <code>TableName</code> so the key-value pair could be <code>"TableName":
  /// "MyDDBTable"</code>. For more information, see <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-schema.html#schema-properties-primaryidentifier">primaryIdentifier</a>
  /// in the <i>CloudFormation Command Line Interface (CLI) User Guide</i>.
  final Map<String, String>? resourceIdentifier;

  /// The type of the resource, such as <code>AWS::DynamoDB::Table</code>. For the
  /// list of supported resources, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html">Resource
  /// type support for imports and drift detection</a> In the <i>CloudFormation
  /// User Guide</i>
  final String? resourceType;

  ScannedResource({
    this.managedByStack,
    this.resourceIdentifier,
    this.resourceType,
  });
  factory ScannedResource.fromXml(_s.XmlElement elem) {
    return ScannedResource(
      managedByStack: _s.extractXmlBoolValue(elem, 'ManagedByStack'),
      resourceIdentifier: Map.fromEntries(
        elem.getElement('ResourceIdentifier')?.findElements('entry').map(
                  (c) => MapEntry(
                    _s.extractXmlStringValue(c, 'key')!,
                    _s.extractXmlStringValue(c, 'value')!,
                  ),
                ) ??
            {},
      ),
      resourceType: _s.extractXmlStringValue(elem, 'ResourceType'),
    );
  }

  Map<String, dynamic> toJson() {
    final managedByStack = this.managedByStack;
    final resourceIdentifier = this.resourceIdentifier;
    final resourceType = this.resourceType;
    return {
      if (managedByStack != null) 'ManagedByStack': managedByStack,
      if (resourceIdentifier != null) 'ResourceIdentifier': resourceIdentifier,
      if (resourceType != null) 'ResourceType': resourceType,
    };
  }
}

/// Identifies a scanned resource. This is used with the
/// <code>ListResourceScanRelatedResources</code> API action.
///
/// @nodoc
class ScannedResourceIdentifier {
  /// A list of up to 256 key-value pairs that identifies the scanned resource.
  /// The key is the name of one of the primary identifiers for the resource.
  /// (Primary identifiers are specified in the <code>primaryIdentifier</code>
  /// list in the resource schema.) The value is the value of that primary
  /// identifier. For example, for a <code>AWS::DynamoDB::Table</code> resource,
  /// the primary identifiers is <code>TableName</code> so the key-value pair
  /// could be <code>"TableName": "MyDDBTable"</code>. For more information, see
  /// <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-schema.html#schema-properties-primaryidentifier">primaryIdentifier</a>
  /// in the <i>CloudFormation Command Line Interface (CLI) User Guide</i>.
  final Map<String, String> resourceIdentifier;

  /// The type of the resource, such as <code>AWS::DynamoDB::Table</code>. For the
  /// list of supported resources, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html">Resource
  /// type support for imports and drift detection</a> In the <i>CloudFormation
  /// User Guide</i>.
  final String resourceType;

  ScannedResourceIdentifier({
    required this.resourceIdentifier,
    required this.resourceType,
  });

  Map<String, dynamic> toJson() {
    final resourceIdentifier = this.resourceIdentifier;
    final resourceType = this.resourceType;
    return {
      'ResourceIdentifier': resourceIdentifier,
      'ResourceType': resourceType,
    };
  }

  Map<String, String> toQueryMap() {
    final resourceIdentifier = this.resourceIdentifier;
    final resourceType = this.resourceType;
    return {
      for (var e1 in resourceIdentifier.entries.toList().asMap().entries) ...{
        'ResourceIdentifier.entry.${e1.key + 1}.key': e1.value.key,
        'ResourceIdentifier.entry.${e1.key + 1}.value': e1.value.value,
      },
      'ResourceType': resourceType,
    };
  }
}

/// @nodoc
class ListHookResultsTargetType {
  static const changeSet = ListHookResultsTargetType._('CHANGE_SET');
  static const stack = ListHookResultsTargetType._('STACK');
  static const resource = ListHookResultsTargetType._('RESOURCE');
  static const cloudControl = ListHookResultsTargetType._('CLOUD_CONTROL');

  final String value;

  const ListHookResultsTargetType._(this.value);

  static const values = [changeSet, stack, resource, cloudControl];

  static ListHookResultsTargetType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ListHookResultsTargetType._(value));

  @override
  bool operator ==(other) =>
      other is ListHookResultsTargetType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A <code>ListHookResults</code> call returns a summary of a Hook invocation.
///
/// @nodoc
class HookResultSummary {
  /// The failure mode of the invocation.
  final HookFailureMode? failureMode;

  /// The Amazon Resource Name (ARN) of the target stack or request token of the
  /// Cloud Control API operation.
  ///
  /// Only shown in responses when the request does not specify
  /// <code>TargetType</code> and <code>TargetId</code> filters.
  final String? hookExecutionTarget;

  /// The unique identifier for this Hook invocation result.
  final String? hookResultId;

  /// A description of the Hook results status. For example, if the Hook result is
  /// in a failed state, this may contain additional information for the failed
  /// state.
  final String? hookStatusReason;

  /// The specific point in the provisioning process where the Hook is invoked.
  final HookInvocationPoint? invocationPoint;

  /// The timestamp when the Hook was invoked.
  ///
  /// Only shown in responses when the request does not specify
  /// <code>TargetType</code> and <code>TargetId</code> filters.
  final DateTime? invokedAt;

  /// The status of the Hook invocation. The following statuses are possible:
  ///
  /// <ul>
  /// <li>
  /// <code>HOOK_IN_PROGRESS</code>: The Hook is currently running.
  /// </li>
  /// <li>
  /// <code>HOOK_COMPLETE_SUCCEEDED</code>: The Hook completed successfully.
  /// </li>
  /// <li>
  /// <code>HOOK_COMPLETE_FAILED</code>: The Hook completed but failed validation.
  /// </li>
  /// <li>
  /// <code>HOOK_FAILED</code>: The Hook encountered an error during execution.
  /// </li>
  /// </ul>
  final HookStatus? status;

  /// The unique identifier of the Hook invocation target.
  final String? targetId;

  /// The target type that the Hook was invoked against.
  final ListHookResultsTargetType? targetType;

  /// The ARN of the Hook that was invoked.
  final String? typeArn;

  /// The version of the Hook configuration.
  final String? typeConfigurationVersionId;

  /// The name of the Hook that was invoked.
  final String? typeName;

  /// The version of the Hook that was invoked.
  final String? typeVersionId;

  HookResultSummary({
    this.failureMode,
    this.hookExecutionTarget,
    this.hookResultId,
    this.hookStatusReason,
    this.invocationPoint,
    this.invokedAt,
    this.status,
    this.targetId,
    this.targetType,
    this.typeArn,
    this.typeConfigurationVersionId,
    this.typeName,
    this.typeVersionId,
  });
  factory HookResultSummary.fromXml(_s.XmlElement elem) {
    return HookResultSummary(
      failureMode: _s
          .extractXmlStringValue(elem, 'FailureMode')
          ?.let(HookFailureMode.fromString),
      hookExecutionTarget:
          _s.extractXmlStringValue(elem, 'HookExecutionTarget'),
      hookResultId: _s.extractXmlStringValue(elem, 'HookResultId'),
      hookStatusReason: _s.extractXmlStringValue(elem, 'HookStatusReason'),
      invocationPoint: _s
          .extractXmlStringValue(elem, 'InvocationPoint')
          ?.let(HookInvocationPoint.fromString),
      invokedAt: _s.extractXmlDateTimeValue(elem, 'InvokedAt'),
      status:
          _s.extractXmlStringValue(elem, 'Status')?.let(HookStatus.fromString),
      targetId: _s.extractXmlStringValue(elem, 'TargetId'),
      targetType: _s
          .extractXmlStringValue(elem, 'TargetType')
          ?.let(ListHookResultsTargetType.fromString),
      typeArn: _s.extractXmlStringValue(elem, 'TypeArn'),
      typeConfigurationVersionId:
          _s.extractXmlStringValue(elem, 'TypeConfigurationVersionId'),
      typeName: _s.extractXmlStringValue(elem, 'TypeName'),
      typeVersionId: _s.extractXmlStringValue(elem, 'TypeVersionId'),
    );
  }

  Map<String, dynamic> toJson() {
    final failureMode = this.failureMode;
    final hookExecutionTarget = this.hookExecutionTarget;
    final hookResultId = this.hookResultId;
    final hookStatusReason = this.hookStatusReason;
    final invocationPoint = this.invocationPoint;
    final invokedAt = this.invokedAt;
    final status = this.status;
    final targetId = this.targetId;
    final targetType = this.targetType;
    final typeArn = this.typeArn;
    final typeConfigurationVersionId = this.typeConfigurationVersionId;
    final typeName = this.typeName;
    final typeVersionId = this.typeVersionId;
    return {
      if (failureMode != null) 'FailureMode': failureMode.value,
      if (hookExecutionTarget != null)
        'HookExecutionTarget': hookExecutionTarget,
      if (hookResultId != null) 'HookResultId': hookResultId,
      if (hookStatusReason != null) 'HookStatusReason': hookStatusReason,
      if (invocationPoint != null) 'InvocationPoint': invocationPoint.value,
      if (invokedAt != null) 'InvokedAt': iso8601ToJson(invokedAt),
      if (status != null) 'Status': status.value,
      if (targetId != null) 'TargetId': targetId,
      if (targetType != null) 'TargetType': targetType.value,
      if (typeArn != null) 'TypeArn': typeArn,
      if (typeConfigurationVersionId != null)
        'TypeConfigurationVersionId': typeConfigurationVersionId,
      if (typeName != null) 'TypeName': typeName,
      if (typeVersionId != null) 'TypeVersionId': typeVersionId,
    };
  }
}

/// @nodoc
class HookInvocationPoint {
  static const preProvision = HookInvocationPoint._('PRE_PROVISION');

  final String value;

  const HookInvocationPoint._(this.value);

  static const values = [preProvision];

  static HookInvocationPoint fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => HookInvocationPoint._(value));

  @override
  bool operator ==(other) =>
      other is HookInvocationPoint && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class HookFailureMode {
  static const fail = HookFailureMode._('FAIL');
  static const warn = HookFailureMode._('WARN');

  final String value;

  const HookFailureMode._(this.value);

  static const values = [fail, warn];

  static HookFailureMode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => HookFailureMode._(value));

  @override
  bool operator ==(other) => other is HookFailureMode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class HookStatus {
  static const hookInProgress = HookStatus._('HOOK_IN_PROGRESS');
  static const hookCompleteSucceeded = HookStatus._('HOOK_COMPLETE_SUCCEEDED');
  static const hookCompleteFailed = HookStatus._('HOOK_COMPLETE_FAILED');
  static const hookFailed = HookStatus._('HOOK_FAILED');

  final String value;

  const HookStatus._(this.value);

  static const values = [
    hookInProgress,
    hookCompleteSucceeded,
    hookCompleteFailed,
    hookFailed
  ];

  static HookStatus fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => HookStatus._(value));

  @override
  bool operator ==(other) => other is HookStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The summary of a generated template.
///
/// @nodoc
class TemplateSummary {
  /// The time the generated template was created.
  final DateTime? creationTime;

  /// The Amazon Resource Name (ARN) of the generated template. The format is
  /// <code>arn:${Partition}:cloudformation:${Region}:${Account}:generatedtemplate/${Id}</code>.
  /// For example,
  /// <code>arn:aws:cloudformation:<i>us-east-1</i>:<i>123456789012</i>:generatedtemplate/<i>2e8465c1-9a80-43ea-a3a3-4f2d692fe6dc</i>
  /// </code>.
  final String? generatedTemplateId;

  /// The name of the generated template.
  final String? generatedTemplateName;

  /// The time the generated template was last updated.
  final DateTime? lastUpdatedTime;

  /// The number of resources in the generated template. This is a total of
  /// resources in pending, in-progress, completed, and failed states.
  final int? numberOfResources;

  /// The status of the template generation. Supported values are:
  ///
  /// <ul>
  /// <li>
  /// <code>CreatePending</code> - the creation of the template is pending.
  /// </li>
  /// <li>
  /// <code>CreateInProgress</code> - the creation of the template is in progress.
  /// </li>
  /// <li>
  /// <code>DeletePending</code> - the deletion of the template is pending.
  /// </li>
  /// <li>
  /// <code>DeleteInProgress</code> - the deletion of the template is in progress.
  /// </li>
  /// <li>
  /// <code>UpdatePending</code> - the update of the template is pending.
  /// </li>
  /// <li>
  /// <code>UpdateInProgress</code> - the update of the template is in progress.
  /// </li>
  /// <li>
  /// <code>Failed</code> - the template operation failed.
  /// </li>
  /// <li>
  /// <code>Complete</code> - the template operation is complete.
  /// </li>
  /// </ul>
  final GeneratedTemplateStatus? status;

  /// The reason for the current template generation status. This will provide
  /// more details if a failure happened.
  final String? statusReason;

  TemplateSummary({
    this.creationTime,
    this.generatedTemplateId,
    this.generatedTemplateName,
    this.lastUpdatedTime,
    this.numberOfResources,
    this.status,
    this.statusReason,
  });
  factory TemplateSummary.fromXml(_s.XmlElement elem) {
    return TemplateSummary(
      creationTime: _s.extractXmlDateTimeValue(elem, 'CreationTime'),
      generatedTemplateId:
          _s.extractXmlStringValue(elem, 'GeneratedTemplateId'),
      generatedTemplateName:
          _s.extractXmlStringValue(elem, 'GeneratedTemplateName'),
      lastUpdatedTime: _s.extractXmlDateTimeValue(elem, 'LastUpdatedTime'),
      numberOfResources: _s.extractXmlIntValue(elem, 'NumberOfResources'),
      status: _s
          .extractXmlStringValue(elem, 'Status')
          ?.let(GeneratedTemplateStatus.fromString),
      statusReason: _s.extractXmlStringValue(elem, 'StatusReason'),
    );
  }

  Map<String, dynamic> toJson() {
    final creationTime = this.creationTime;
    final generatedTemplateId = this.generatedTemplateId;
    final generatedTemplateName = this.generatedTemplateName;
    final lastUpdatedTime = this.lastUpdatedTime;
    final numberOfResources = this.numberOfResources;
    final status = this.status;
    final statusReason = this.statusReason;
    return {
      if (creationTime != null) 'CreationTime': iso8601ToJson(creationTime),
      if (generatedTemplateId != null)
        'GeneratedTemplateId': generatedTemplateId,
      if (generatedTemplateName != null)
        'GeneratedTemplateName': generatedTemplateName,
      if (lastUpdatedTime != null)
        'LastUpdatedTime': iso8601ToJson(lastUpdatedTime),
      if (numberOfResources != null) 'NumberOfResources': numberOfResources,
      if (status != null) 'Status': status.value,
      if (statusReason != null) 'StatusReason': statusReason,
    };
  }
}

/// @nodoc
class GeneratedTemplateStatus {
  static const createPending = GeneratedTemplateStatus._('CREATE_PENDING');
  static const updatePending = GeneratedTemplateStatus._('UPDATE_PENDING');
  static const deletePending = GeneratedTemplateStatus._('DELETE_PENDING');
  static const createInProgress =
      GeneratedTemplateStatus._('CREATE_IN_PROGRESS');
  static const updateInProgress =
      GeneratedTemplateStatus._('UPDATE_IN_PROGRESS');
  static const deleteInProgress =
      GeneratedTemplateStatus._('DELETE_IN_PROGRESS');
  static const failed = GeneratedTemplateStatus._('FAILED');
  static const complete = GeneratedTemplateStatus._('COMPLETE');

  final String value;

  const GeneratedTemplateStatus._(this.value);

  static const values = [
    createPending,
    updatePending,
    deletePending,
    createInProgress,
    updateInProgress,
    deleteInProgress,
    failed,
    complete
  ];

  static GeneratedTemplateStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => GeneratedTemplateStatus._(value));

  @override
  bool operator ==(other) =>
      other is GeneratedTemplateStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The <code>Export</code> structure describes the exported output values for a
/// stack.
///
/// For more information, see <a
/// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-exports.html">Get
/// exported outputs from a deployed CloudFormation stack</a>.
///
/// @nodoc
class Export {
  /// The stack that contains the exported output name and value.
  final String? exportingStackId;

  /// The name of exported output value. Use this name and the
  /// <code>Fn::ImportValue</code> function to import the associated value into
  /// other stacks. The name is defined in the <code>Export</code> field in the
  /// associated stack's <code>Outputs</code> section.
  final String? name;

  /// The value of the exported output, such as a resource physical ID. This value
  /// is defined in the <code>Export</code> field in the associated stack's
  /// <code>Outputs</code> section.
  final String? value;

  Export({
    this.exportingStackId,
    this.name,
    this.value,
  });
  factory Export.fromXml(_s.XmlElement elem) {
    return Export(
      exportingStackId: _s.extractXmlStringValue(elem, 'ExportingStackId'),
      name: _s.extractXmlStringValue(elem, 'Name'),
      value: _s.extractXmlStringValue(elem, 'Value'),
    );
  }

  Map<String, dynamic> toJson() {
    final exportingStackId = this.exportingStackId;
    final name = this.name;
    final value = this.value;
    return {
      if (exportingStackId != null) 'ExportingStackId': exportingStackId,
      if (name != null) 'Name': name,
      if (value != null) 'Value': value,
    };
  }
}

/// The <code>ChangeSetSummary</code> structure describes a change set, its
/// status, and the stack with which it's associated.
///
/// @nodoc
class ChangeSetSummary {
  /// The ID of the change set.
  final String? changeSetId;

  /// The name of the change set.
  final String? changeSetName;

  /// The start time when the change set was created, in UTC.
  final DateTime? creationTime;

  /// Descriptive information about the change set.
  final String? description;

  /// If the change set execution status is <code>AVAILABLE</code>, you can
  /// execute the change set. If you can't execute the change set, the status
  /// indicates why. For example, a change set might be in an
  /// <code>UNAVAILABLE</code> state because CloudFormation is still creating it
  /// or in an <code>OBSOLETE</code> state because the stack was already updated.
  final ExecutionStatus? executionStatus;

  /// Indicates if the change set imports resources that already exist.
  final bool? importExistingResources;

  /// Specifies the current setting of <code>IncludeNestedStacks</code> for the
  /// change set.
  final bool? includeNestedStacks;

  /// The parent change set ID.
  final String? parentChangeSetId;

  /// The root change set ID.
  final String? rootChangeSetId;

  /// The ID of the stack with which the change set is associated.
  final String? stackId;

  /// The name of the stack with which the change set is associated.
  final String? stackName;

  /// The state of the change set, such as <code>CREATE_PENDING</code>,
  /// <code>CREATE_COMPLETE</code>, or <code>FAILED</code>.
  final ChangeSetStatus? status;

  /// A description of the change set's status. For example, if your change set is
  /// in the <code>FAILED</code> state, CloudFormation shows the error message.
  final String? statusReason;

  ChangeSetSummary({
    this.changeSetId,
    this.changeSetName,
    this.creationTime,
    this.description,
    this.executionStatus,
    this.importExistingResources,
    this.includeNestedStacks,
    this.parentChangeSetId,
    this.rootChangeSetId,
    this.stackId,
    this.stackName,
    this.status,
    this.statusReason,
  });
  factory ChangeSetSummary.fromXml(_s.XmlElement elem) {
    return ChangeSetSummary(
      changeSetId: _s.extractXmlStringValue(elem, 'ChangeSetId'),
      changeSetName: _s.extractXmlStringValue(elem, 'ChangeSetName'),
      creationTime: _s.extractXmlDateTimeValue(elem, 'CreationTime'),
      description: _s.extractXmlStringValue(elem, 'Description'),
      executionStatus: _s
          .extractXmlStringValue(elem, 'ExecutionStatus')
          ?.let(ExecutionStatus.fromString),
      importExistingResources:
          _s.extractXmlBoolValue(elem, 'ImportExistingResources'),
      includeNestedStacks: _s.extractXmlBoolValue(elem, 'IncludeNestedStacks'),
      parentChangeSetId: _s.extractXmlStringValue(elem, 'ParentChangeSetId'),
      rootChangeSetId: _s.extractXmlStringValue(elem, 'RootChangeSetId'),
      stackId: _s.extractXmlStringValue(elem, 'StackId'),
      stackName: _s.extractXmlStringValue(elem, 'StackName'),
      status: _s
          .extractXmlStringValue(elem, 'Status')
          ?.let(ChangeSetStatus.fromString),
      statusReason: _s.extractXmlStringValue(elem, 'StatusReason'),
    );
  }

  Map<String, dynamic> toJson() {
    final changeSetId = this.changeSetId;
    final changeSetName = this.changeSetName;
    final creationTime = this.creationTime;
    final description = this.description;
    final executionStatus = this.executionStatus;
    final importExistingResources = this.importExistingResources;
    final includeNestedStacks = this.includeNestedStacks;
    final parentChangeSetId = this.parentChangeSetId;
    final rootChangeSetId = this.rootChangeSetId;
    final stackId = this.stackId;
    final stackName = this.stackName;
    final status = this.status;
    final statusReason = this.statusReason;
    return {
      if (changeSetId != null) 'ChangeSetId': changeSetId,
      if (changeSetName != null) 'ChangeSetName': changeSetName,
      if (creationTime != null) 'CreationTime': iso8601ToJson(creationTime),
      if (description != null) 'Description': description,
      if (executionStatus != null) 'ExecutionStatus': executionStatus.value,
      if (importExistingResources != null)
        'ImportExistingResources': importExistingResources,
      if (includeNestedStacks != null)
        'IncludeNestedStacks': includeNestedStacks,
      if (parentChangeSetId != null) 'ParentChangeSetId': parentChangeSetId,
      if (rootChangeSetId != null) 'RootChangeSetId': rootChangeSetId,
      if (stackId != null) 'StackId': stackId,
      if (stackName != null) 'StackName': stackName,
      if (status != null) 'Status': status.value,
      if (statusReason != null) 'StatusReason': statusReason,
    };
  }
}

/// @nodoc
class ExecutionStatus {
  static const unavailable = ExecutionStatus._('UNAVAILABLE');
  static const available = ExecutionStatus._('AVAILABLE');
  static const executeInProgress = ExecutionStatus._('EXECUTE_IN_PROGRESS');
  static const executeComplete = ExecutionStatus._('EXECUTE_COMPLETE');
  static const executeFailed = ExecutionStatus._('EXECUTE_FAILED');
  static const obsolete = ExecutionStatus._('OBSOLETE');

  final String value;

  const ExecutionStatus._(this.value);

  static const values = [
    unavailable,
    available,
    executeInProgress,
    executeComplete,
    executeFailed,
    obsolete
  ];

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

/// @nodoc
class ChangeSetStatus {
  static const createPending = ChangeSetStatus._('CREATE_PENDING');
  static const createInProgress = ChangeSetStatus._('CREATE_IN_PROGRESS');
  static const createComplete = ChangeSetStatus._('CREATE_COMPLETE');
  static const deletePending = ChangeSetStatus._('DELETE_PENDING');
  static const deleteInProgress = ChangeSetStatus._('DELETE_IN_PROGRESS');
  static const deleteComplete = ChangeSetStatus._('DELETE_COMPLETE');
  static const deleteFailed = ChangeSetStatus._('DELETE_FAILED');
  static const failed = ChangeSetStatus._('FAILED');

  final String value;

  const ChangeSetStatus._(this.value);

  static const values = [
    createPending,
    createInProgress,
    createComplete,
    deletePending,
    deleteInProgress,
    deleteComplete,
    deleteFailed,
    failed
  ];

  static ChangeSetStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ChangeSetStatus._(value));

  @override
  bool operator ==(other) => other is ChangeSetStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains any warnings returned by the <code>GetTemplateSummary</code> API
/// action.
///
/// @nodoc
class Warnings {
  /// A list of all of the unrecognized resource types. This is only returned if
  /// the <code>TemplateSummaryConfig</code> parameter has the
  /// <code>TreatUnrecognizedResourceTypesAsWarning</code> configuration set to
  /// <code>True</code>.
  final List<String>? unrecognizedResourceTypes;

  Warnings({
    this.unrecognizedResourceTypes,
  });
  factory Warnings.fromXml(_s.XmlElement elem) {
    return Warnings(
      unrecognizedResourceTypes: _s
          .extractXmlChild(elem, 'UnrecognizedResourceTypes')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
    );
  }

  Map<String, dynamic> toJson() {
    final unrecognizedResourceTypes = this.unrecognizedResourceTypes;
    return {
      if (unrecognizedResourceTypes != null)
        'UnrecognizedResourceTypes': unrecognizedResourceTypes,
    };
  }
}

/// Describes the target resources of a specific type in your import template
/// (for example, all <code>AWS::S3::Bucket</code> resources) and the properties
/// you can provide during the import to identify resources of that type.
///
/// @nodoc
class ResourceIdentifierSummary {
  /// The logical IDs of the target resources of the specified
  /// <code>ResourceType</code>, as defined in the import template.
  final List<String>? logicalResourceIds;

  /// The resource properties you can provide during the import to identify your
  /// target resources. For example, <code>BucketName</code> is a possible
  /// identifier property for <code>AWS::S3::Bucket</code> resources.
  final List<String>? resourceIdentifiers;

  /// The template resource type of the target resources, such as
  /// <code>AWS::S3::Bucket</code>.
  final String? resourceType;

  ResourceIdentifierSummary({
    this.logicalResourceIds,
    this.resourceIdentifiers,
    this.resourceType,
  });
  factory ResourceIdentifierSummary.fromXml(_s.XmlElement elem) {
    return ResourceIdentifierSummary(
      logicalResourceIds: _s
          .extractXmlChild(elem, 'LogicalResourceIds')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
      resourceIdentifiers: _s
          .extractXmlChild(elem, 'ResourceIdentifiers')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
      resourceType: _s.extractXmlStringValue(elem, 'ResourceType'),
    );
  }

  Map<String, dynamic> toJson() {
    final logicalResourceIds = this.logicalResourceIds;
    final resourceIdentifiers = this.resourceIdentifiers;
    final resourceType = this.resourceType;
    return {
      if (logicalResourceIds != null) 'LogicalResourceIds': logicalResourceIds,
      if (resourceIdentifiers != null)
        'ResourceIdentifiers': resourceIdentifiers,
      if (resourceType != null) 'ResourceType': resourceType,
    };
  }
}

/// The <code>ParameterDeclaration</code> data type.
///
/// @nodoc
class ParameterDeclaration {
  /// The default value of the parameter.
  final String? defaultValue;

  /// The description that's associate with the parameter.
  final String? description;

  /// Flag that indicates whether the parameter value is shown as plain text in
  /// logs and in the Amazon Web Services Management Console.
  final bool? noEcho;

  /// The criteria that CloudFormation uses to validate parameter values.
  final ParameterConstraints? parameterConstraints;

  /// The name that's associated with the parameter.
  final String? parameterKey;

  /// The type of parameter.
  final String? parameterType;

  ParameterDeclaration({
    this.defaultValue,
    this.description,
    this.noEcho,
    this.parameterConstraints,
    this.parameterKey,
    this.parameterType,
  });
  factory ParameterDeclaration.fromXml(_s.XmlElement elem) {
    return ParameterDeclaration(
      defaultValue: _s.extractXmlStringValue(elem, 'DefaultValue'),
      description: _s.extractXmlStringValue(elem, 'Description'),
      noEcho: _s.extractXmlBoolValue(elem, 'NoEcho'),
      parameterConstraints: _s
          .extractXmlChild(elem, 'ParameterConstraints')
          ?.let(ParameterConstraints.fromXml),
      parameterKey: _s.extractXmlStringValue(elem, 'ParameterKey'),
      parameterType: _s.extractXmlStringValue(elem, 'ParameterType'),
    );
  }

  Map<String, dynamic> toJson() {
    final defaultValue = this.defaultValue;
    final description = this.description;
    final noEcho = this.noEcho;
    final parameterConstraints = this.parameterConstraints;
    final parameterKey = this.parameterKey;
    final parameterType = this.parameterType;
    return {
      if (defaultValue != null) 'DefaultValue': defaultValue,
      if (description != null) 'Description': description,
      if (noEcho != null) 'NoEcho': noEcho,
      if (parameterConstraints != null)
        'ParameterConstraints': parameterConstraints,
      if (parameterKey != null) 'ParameterKey': parameterKey,
      if (parameterType != null) 'ParameterType': parameterType,
    };
  }
}

/// A set of criteria that CloudFormation uses to validate parameter values.
/// Although other constraints might be defined in the stack template,
/// CloudFormation returns only the <code>AllowedValues</code> property.
///
/// @nodoc
class ParameterConstraints {
  /// A list of values that are permitted for a parameter.
  final List<String>? allowedValues;

  ParameterConstraints({
    this.allowedValues,
  });
  factory ParameterConstraints.fromXml(_s.XmlElement elem) {
    return ParameterConstraints(
      allowedValues: _s
          .extractXmlChild(elem, 'AllowedValues')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
    );
  }

  Map<String, dynamic> toJson() {
    final allowedValues = this.allowedValues;
    return {
      if (allowedValues != null) 'AllowedValues': allowedValues,
    };
  }
}

/// Options for the <code>GetTemplateSummary</code> API action.
///
/// @nodoc
class TemplateSummaryConfig {
  /// If set to <code>True</code>, any unrecognized resource types generate
  /// warnings and not an error. Any unrecognized resource types are returned in
  /// the <code>Warnings</code> output parameter.
  final bool? treatUnrecognizedResourceTypesAsWarnings;

  TemplateSummaryConfig({
    this.treatUnrecognizedResourceTypesAsWarnings,
  });

  Map<String, dynamic> toJson() {
    final treatUnrecognizedResourceTypesAsWarnings =
        this.treatUnrecognizedResourceTypesAsWarnings;
    return {
      if (treatUnrecognizedResourceTypesAsWarnings != null)
        'TreatUnrecognizedResourceTypesAsWarnings':
            treatUnrecognizedResourceTypesAsWarnings,
    };
  }

  Map<String, String> toQueryMap() {
    final treatUnrecognizedResourceTypesAsWarnings =
        this.treatUnrecognizedResourceTypesAsWarnings;
    return {
      if (treatUnrecognizedResourceTypesAsWarnings != null)
        'TreatUnrecognizedResourceTypesAsWarnings':
            treatUnrecognizedResourceTypesAsWarnings.toString(),
    };
  }
}

/// @nodoc
class TemplateStage {
  static const original = TemplateStage._('Original');
  static const processed = TemplateStage._('Processed');

  final String value;

  const TemplateStage._(this.value);

  static const values = [original, processed];

  static TemplateStage fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TemplateStage._(value));

  @override
  bool operator ==(other) => other is TemplateStage && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The <code>HookTarget</code> data type.
///
/// @nodoc
class HookTarget {
  /// The action that invoked the Hook.
  final HookTargetAction action;

  /// The unique identifier of the Hook invocation target.
  final String targetId;

  /// The target type.
  final HookTargetType targetType;

  /// The target name, for example, <code>AWS::S3::Bucket</code>.
  final String targetTypeName;

  HookTarget({
    required this.action,
    required this.targetId,
    required this.targetType,
    required this.targetTypeName,
  });
  factory HookTarget.fromXml(_s.XmlElement elem) {
    return HookTarget(
      action: _s
          .extractXmlStringValue(elem, 'Action')!
          .let(HookTargetAction.fromString),
      targetId: _s.extractXmlStringValue(elem, 'TargetId')!,
      targetType: _s
          .extractXmlStringValue(elem, 'TargetType')!
          .let(HookTargetType.fromString),
      targetTypeName: _s.extractXmlStringValue(elem, 'TargetTypeName')!,
    );
  }

  Map<String, dynamic> toJson() {
    final action = this.action;
    final targetId = this.targetId;
    final targetType = this.targetType;
    final targetTypeName = this.targetTypeName;
    return {
      'Action': action.value,
      'TargetId': targetId,
      'TargetType': targetType.value,
      'TargetTypeName': targetTypeName,
    };
  }
}

/// The <code>Annotation</code> data type.
///
/// A <code>GetHookResult</code> call returns detailed information and
/// remediation guidance from Control Tower, Guard, Lambda, or custom Hooks for
/// a Hook invocation result.
///
/// @nodoc
class Annotation {
  /// An identifier for the evaluation logic that was used when invoking the Hook.
  /// For Control Tower, this is the control ID. For Guard, this is the rule ID.
  /// For Lambda and custom Hooks, this is a user-defined identifier.
  final String? annotationName;

  /// A URL that you can access for additional remediation guidance.
  final String? remediationLink;

  /// Suggests what to change if your Hook returns a <code>FAILED</code> status.
  /// For example, "Block public access to the bucket".
  final String? remediationMessage;

  /// The relative risk associated with any violations of this type.
  final AnnotationSeverityLevel? severityLevel;

  /// The status of the Hook invocation from the downstream service.
  final AnnotationStatus? status;

  /// The explanation for the specific status assigned to this Hook invocation.
  /// For example, "Bucket does not block public access".
  final String? statusMessage;

  Annotation({
    this.annotationName,
    this.remediationLink,
    this.remediationMessage,
    this.severityLevel,
    this.status,
    this.statusMessage,
  });
  factory Annotation.fromXml(_s.XmlElement elem) {
    return Annotation(
      annotationName: _s.extractXmlStringValue(elem, 'AnnotationName'),
      remediationLink: _s.extractXmlStringValue(elem, 'RemediationLink'),
      remediationMessage: _s.extractXmlStringValue(elem, 'RemediationMessage'),
      severityLevel: _s
          .extractXmlStringValue(elem, 'SeverityLevel')
          ?.let(AnnotationSeverityLevel.fromString),
      status: _s
          .extractXmlStringValue(elem, 'Status')
          ?.let(AnnotationStatus.fromString),
      statusMessage: _s.extractXmlStringValue(elem, 'StatusMessage'),
    );
  }

  Map<String, dynamic> toJson() {
    final annotationName = this.annotationName;
    final remediationLink = this.remediationLink;
    final remediationMessage = this.remediationMessage;
    final severityLevel = this.severityLevel;
    final status = this.status;
    final statusMessage = this.statusMessage;
    return {
      if (annotationName != null) 'AnnotationName': annotationName,
      if (remediationLink != null) 'RemediationLink': remediationLink,
      if (remediationMessage != null) 'RemediationMessage': remediationMessage,
      if (severityLevel != null) 'SeverityLevel': severityLevel.value,
      if (status != null) 'Status': status.value,
      if (statusMessage != null) 'StatusMessage': statusMessage,
    };
  }
}

/// @nodoc
class AnnotationStatus {
  static const passed = AnnotationStatus._('PASSED');
  static const failed = AnnotationStatus._('FAILED');
  static const skipped = AnnotationStatus._('SKIPPED');

  final String value;

  const AnnotationStatus._(this.value);

  static const values = [passed, failed, skipped];

  static AnnotationStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AnnotationStatus._(value));

  @override
  bool operator ==(other) => other is AnnotationStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AnnotationSeverityLevel {
  static const informational = AnnotationSeverityLevel._('INFORMATIONAL');
  static const low = AnnotationSeverityLevel._('LOW');
  static const medium = AnnotationSeverityLevel._('MEDIUM');
  static const high = AnnotationSeverityLevel._('HIGH');
  static const critical = AnnotationSeverityLevel._('CRITICAL');

  final String value;

  const AnnotationSeverityLevel._(this.value);

  static const values = [informational, low, medium, high, critical];

  static AnnotationSeverityLevel fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AnnotationSeverityLevel._(value));

  @override
  bool operator ==(other) =>
      other is AnnotationSeverityLevel && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class HookTargetType {
  static const resource = HookTargetType._('RESOURCE');

  final String value;

  const HookTargetType._(this.value);

  static const values = [resource];

  static HookTargetType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => HookTargetType._(value));

  @override
  bool operator ==(other) => other is HookTargetType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class HookTargetAction {
  static const create = HookTargetAction._('CREATE');
  static const update = HookTargetAction._('UPDATE');
  static const delete = HookTargetAction._('DELETE');
  static const import = HookTargetAction._('IMPORT');

  final String value;

  const HookTargetAction._(this.value);

  static const values = [create, update, delete, import];

  static HookTargetAction fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => HookTargetAction._(value));

  @override
  bool operator ==(other) => other is HookTargetAction && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class TemplateFormat {
  static const json = TemplateFormat._('JSON');
  static const yaml = TemplateFormat._('YAML');

  final String value;

  const TemplateFormat._(this.value);

  static const values = [json, yaml];

  static TemplateFormat fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TemplateFormat._(value));

  @override
  bool operator ==(other) => other is TemplateFormat && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains the drift information for a resource that has been checked for
/// drift. This includes actual and expected property values for resources in
/// which CloudFormation has detected drift. Only resource properties explicitly
/// defined in the stack template are checked for drift. For more information,
/// see <a
/// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-drift.html">Detect
/// unmanaged configuration changes to stacks and resources with drift
/// detection</a>.
///
/// Resources that don't currently support drift detection can't be checked. For
/// a list of resources that support drift detection, see <a
/// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html">Resource
/// type support for imports and drift detection</a>.
///
/// Use <a>DetectStackResourceDrift</a> to detect drift on individual resources,
/// or <a>DetectStackDrift</a> to detect drift on all resources in a given stack
/// that support drift detection.
///
/// @nodoc
class StackResourceDrift {
  /// The logical name of the resource specified in the template.
  final String logicalResourceId;

  /// The type of the resource.
  final String resourceType;

  /// The ID of the stack.
  final String stackId;

  /// Status of the resource's actual configuration compared to its expected
  /// configuration.
  ///
  /// <ul>
  /// <li>
  /// <code>DELETED</code>: The resource differs from its expected template
  /// configuration because the resource has been deleted.
  /// </li>
  /// <li>
  /// <code>MODIFIED</code>: One or more resource properties differ from their
  /// expected values (as defined in the stack template and any values specified
  /// as template parameters).
  /// </li>
  /// <li>
  /// <code>IN_SYNC</code>: The resource's actual configuration matches its
  /// expected template configuration.
  /// </li>
  /// <li>
  /// <code>NOT_CHECKED</code>: CloudFormation does not currently return this
  /// value.
  /// </li>
  /// <li>
  /// <code>UNKNOWN</code>: CloudFormation could not run drift detection for the
  /// resource. See the <code>DriftStatusReason</code> for details.
  /// </li>
  /// </ul>
  final StackResourceDriftStatus stackResourceDriftStatus;

  /// Time at which CloudFormation performed drift detection on the stack
  /// resource.
  final DateTime timestamp;

  /// A JSON structure that contains the actual property values of the stack
  /// resource.
  ///
  /// For resources whose <code>StackResourceDriftStatus</code> is
  /// <code>DELETED</code>, this structure will not be present.
  final String? actualProperties;

  /// The reason for the drift status.
  final String? driftStatusReason;

  /// A JSON structure that contains the expected property values of the stack
  /// resource, as defined in the stack template and any values specified as
  /// template parameters.
  ///
  /// For resources whose <code>StackResourceDriftStatus</code> is
  /// <code>DELETED</code>, this structure will not be present.
  final String? expectedProperties;

  /// Contains information about the module from which the resource was created,
  /// if the resource was created from a module included in the stack template.
  final ModuleInfo? moduleInfo;

  /// The name or unique identifier that corresponds to a physical instance ID of
  /// a resource supported by CloudFormation.
  final String? physicalResourceId;

  /// Context information that enables CloudFormation to uniquely identify a
  /// resource. CloudFormation uses context key-value pairs in cases where a
  /// resource's logical and physical IDs aren't enough to uniquely identify that
  /// resource. Each context key-value pair specifies a unique resource that
  /// contains the targeted resource.
  final List<PhysicalResourceIdContextKeyValuePair>? physicalResourceIdContext;

  /// A collection of the resource properties whose actual values differ from
  /// their expected values. These will be present only for resources whose
  /// <code>StackResourceDriftStatus</code> is <code>MODIFIED</code>.
  final List<PropertyDifference>? propertyDifferences;

  StackResourceDrift({
    required this.logicalResourceId,
    required this.resourceType,
    required this.stackId,
    required this.stackResourceDriftStatus,
    required this.timestamp,
    this.actualProperties,
    this.driftStatusReason,
    this.expectedProperties,
    this.moduleInfo,
    this.physicalResourceId,
    this.physicalResourceIdContext,
    this.propertyDifferences,
  });
  factory StackResourceDrift.fromXml(_s.XmlElement elem) {
    return StackResourceDrift(
      logicalResourceId: _s.extractXmlStringValue(elem, 'LogicalResourceId')!,
      resourceType: _s.extractXmlStringValue(elem, 'ResourceType')!,
      stackId: _s.extractXmlStringValue(elem, 'StackId')!,
      stackResourceDriftStatus: _s
          .extractXmlStringValue(elem, 'StackResourceDriftStatus')!
          .let(StackResourceDriftStatus.fromString),
      timestamp: _s.extractXmlDateTimeValue(elem, 'Timestamp')!,
      actualProperties: _s.extractXmlStringValue(elem, 'ActualProperties'),
      driftStatusReason: _s.extractXmlStringValue(elem, 'DriftStatusReason'),
      expectedProperties: _s.extractXmlStringValue(elem, 'ExpectedProperties'),
      moduleInfo:
          _s.extractXmlChild(elem, 'ModuleInfo')?.let(ModuleInfo.fromXml),
      physicalResourceId: _s.extractXmlStringValue(elem, 'PhysicalResourceId'),
      physicalResourceIdContext: _s
          .extractXmlChild(elem, 'PhysicalResourceIdContext')
          ?.let((elem) => elem
              .findElements('member')
              .map(PhysicalResourceIdContextKeyValuePair.fromXml)
              .toList()),
      propertyDifferences: _s.extractXmlChild(elem, 'PropertyDifferences')?.let(
          (elem) => elem
              .findElements('member')
              .map(PropertyDifference.fromXml)
              .toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final logicalResourceId = this.logicalResourceId;
    final resourceType = this.resourceType;
    final stackId = this.stackId;
    final stackResourceDriftStatus = this.stackResourceDriftStatus;
    final timestamp = this.timestamp;
    final actualProperties = this.actualProperties;
    final driftStatusReason = this.driftStatusReason;
    final expectedProperties = this.expectedProperties;
    final moduleInfo = this.moduleInfo;
    final physicalResourceId = this.physicalResourceId;
    final physicalResourceIdContext = this.physicalResourceIdContext;
    final propertyDifferences = this.propertyDifferences;
    return {
      'LogicalResourceId': logicalResourceId,
      'ResourceType': resourceType,
      'StackId': stackId,
      'StackResourceDriftStatus': stackResourceDriftStatus.value,
      'Timestamp': iso8601ToJson(timestamp),
      if (actualProperties != null) 'ActualProperties': actualProperties,
      if (driftStatusReason != null) 'DriftStatusReason': driftStatusReason,
      if (expectedProperties != null) 'ExpectedProperties': expectedProperties,
      if (moduleInfo != null) 'ModuleInfo': moduleInfo,
      if (physicalResourceId != null) 'PhysicalResourceId': physicalResourceId,
      if (physicalResourceIdContext != null)
        'PhysicalResourceIdContext': physicalResourceIdContext,
      if (propertyDifferences != null)
        'PropertyDifferences': propertyDifferences,
    };
  }
}

/// @nodoc
class TypeTestsStatus {
  static const passed = TypeTestsStatus._('PASSED');
  static const failed = TypeTestsStatus._('FAILED');
  static const inProgress = TypeTestsStatus._('IN_PROGRESS');
  static const notTested = TypeTestsStatus._('NOT_TESTED');

  final String value;

  const TypeTestsStatus._(this.value);

  static const values = [passed, failed, inProgress, notTested];

  static TypeTestsStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TypeTestsStatus._(value));

  @override
  bool operator ==(other) => other is TypeTestsStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// For extensions that are modules, a public third-party extension that must be
/// activated in your account in order for the module itself to be activated.
///
/// For more information, see <a
/// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/module-versioning.html#requirements-for-modules">Requirements
/// for activating third-party public modules</a> in the <i>CloudFormation User
/// Guide</i>.
///
/// @nodoc
class RequiredActivatedType {
  /// The type name of the public extension.
  ///
  /// If you specified a <code>TypeNameAlias</code> when enabling the extension in
  /// this account and Region, CloudFormation treats that alias as the extension's
  /// type name within the account and Region, not the type name of the public
  /// extension. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-public.html#registry-public-enable-alias">Use
  /// aliases to refer to extensions</a> in the <i>CloudFormation User Guide</i>.
  final String? originalTypeName;

  /// The publisher ID of the extension publisher.
  final String? publisherId;

  /// A list of the major versions of the extension type that the macro supports.
  final List<int>? supportedMajorVersions;

  /// An alias assigned to the public extension, in this account and Region. If
  /// you specify an alias for the extension, CloudFormation treats the alias as
  /// the extension type name within this account and Region. You must use the
  /// alias to refer to the extension in your templates, API calls, and
  /// CloudFormation console.
  final String? typeNameAlias;

  RequiredActivatedType({
    this.originalTypeName,
    this.publisherId,
    this.supportedMajorVersions,
    this.typeNameAlias,
  });
  factory RequiredActivatedType.fromXml(_s.XmlElement elem) {
    return RequiredActivatedType(
      originalTypeName: _s.extractXmlStringValue(elem, 'OriginalTypeName'),
      publisherId: _s.extractXmlStringValue(elem, 'PublisherId'),
      supportedMajorVersions: _s
          .extractXmlChild(elem, 'SupportedMajorVersions')
          ?.let((elem) => _s.extractXmlIntListValues(elem, 'member')),
      typeNameAlias: _s.extractXmlStringValue(elem, 'TypeNameAlias'),
    );
  }

  Map<String, dynamic> toJson() {
    final originalTypeName = this.originalTypeName;
    final publisherId = this.publisherId;
    final supportedMajorVersions = this.supportedMajorVersions;
    final typeNameAlias = this.typeNameAlias;
    return {
      if (originalTypeName != null) 'OriginalTypeName': originalTypeName,
      if (publisherId != null) 'PublisherId': publisherId,
      if (supportedMajorVersions != null)
        'SupportedMajorVersions': supportedMajorVersions,
      if (typeNameAlias != null) 'TypeNameAlias': typeNameAlias,
    };
  }
}

/// The structure that contains information about a StackSet operation.
///
/// @nodoc
class StackSetOperation {
  /// The type of StackSet operation: <code>CREATE</code>, <code>UPDATE</code>, or
  /// <code>DELETE</code>. Create and delete operations affect only the specified
  /// stack instances that are associated with the specified StackSet. Update
  /// operations affect both the StackSet itself, in addition to <i>all</i>
  /// associated stack instances.
  final StackSetOperationAction? action;

  /// The Amazon Resource Name (ARN) of the IAM role used to perform this StackSet
  /// operation.
  ///
  /// Use customized administrator roles to control which users or groups can
  /// manage specific StackSets within the same administrator account. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-prereqs-self-managed.html">Grant
  /// self-managed permissions</a> in the <i>CloudFormation User Guide</i>.
  final String? administrationRoleARN;

  /// The time at which the operation was initiated. Note that the creation times
  /// for the stack set operation might differ from the creation time of the
  /// individual stacks themselves. This is because CloudFormation needs to
  /// perform preparatory work for the operation, such as dispatching the work to
  /// the requested Regions, before actually creating the first stacks.
  final DateTime? creationTimestamp;

  /// The Organizations accounts affected by the stack operation. Valid only if
  /// the StackSet uses service-managed permissions.
  final DeploymentTargets? deploymentTargets;

  /// The time at which the StackSet operation ended, across all accounts and
  /// Regions specified. Note that this doesn't necessarily mean that the StackSet
  /// operation was successful, or even attempted, in each account or Region.
  final DateTime? endTimestamp;

  /// The name of the IAM execution role used to create or update the StackSet.
  ///
  /// Use customized execution roles to control which stack resources users and
  /// groups can include in their StackSets.
  final String? executionRoleName;

  /// The unique ID of a StackSet operation.
  final String? operationId;

  /// The preferences for how CloudFormation performs this StackSet operation.
  final StackSetOperationPreferences? operationPreferences;

  /// For StackSet operations of action type <code>DELETE</code>, specifies
  /// whether to remove the stack instances from the specified StackSet, but
  /// doesn't delete the stacks. You can't re-associate a retained stack, or add
  /// an existing, saved stack to a new StackSet.
  final bool? retainStacks;

  /// Detailed information about the drift status of the StackSet. This includes
  /// information about drift operations currently being performed on the
  /// StackSet.
  ///
  /// This information will only be present for StackSet operations whose
  /// <code>Action</code> type is <code>DETECT_DRIFT</code>.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-drift.html">Performing
  /// drift detection on CloudFormation StackSets</a> in the <i>CloudFormation
  /// User Guide</i>.
  final StackSetDriftDetectionDetails? stackSetDriftDetectionDetails;

  /// The ID of the StackSet.
  final String? stackSetId;

  /// The status of the operation.
  ///
  /// <ul>
  /// <li>
  /// <code>FAILED</code>: The operation exceeded the specified failure tolerance.
  /// The failure tolerance value that you've set for an operation is applied for
  /// each Region during stack create and update operations. If the number of
  /// failed stacks within a Region exceeds the failure tolerance, the status of
  /// the operation in the Region is set to <code>FAILED</code>. This in turn sets
  /// the status of the operation as a whole to <code>FAILED</code>, and
  /// CloudFormation cancels the operation in any remaining Regions.
  /// </li>
  /// <li>
  /// <code>QUEUED</code>: \[Service-managed permissions\] For automatic
  /// deployments that require a sequence of operations, the operation is queued
  /// to be performed. For more information, see the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-concepts.html#stackset-status-codes">StackSets
  /// status codes</a> in the <i>CloudFormation User Guide</i>.
  /// </li>
  /// <li>
  /// <code>RUNNING</code>: The operation is currently being performed.
  /// </li>
  /// <li>
  /// <code>STOPPED</code>: The user has canceled the operation.
  /// </li>
  /// <li>
  /// <code>STOPPING</code>: The operation is in the process of stopping, at user
  /// request.
  /// </li>
  /// <li>
  /// <code>SUCCEEDED</code>: The operation completed creating or updating all the
  /// specified stacks without exceeding the failure tolerance for the operation.
  /// </li>
  /// </ul>
  final StackSetOperationStatus? status;

  /// Detailed information about the StackSet operation.
  final StackSetOperationStatusDetails? statusDetails;

  /// The status of the operation in details.
  final String? statusReason;

  StackSetOperation({
    this.action,
    this.administrationRoleARN,
    this.creationTimestamp,
    this.deploymentTargets,
    this.endTimestamp,
    this.executionRoleName,
    this.operationId,
    this.operationPreferences,
    this.retainStacks,
    this.stackSetDriftDetectionDetails,
    this.stackSetId,
    this.status,
    this.statusDetails,
    this.statusReason,
  });
  factory StackSetOperation.fromXml(_s.XmlElement elem) {
    return StackSetOperation(
      action: _s
          .extractXmlStringValue(elem, 'Action')
          ?.let(StackSetOperationAction.fromString),
      administrationRoleARN:
          _s.extractXmlStringValue(elem, 'AdministrationRoleARN'),
      creationTimestamp: _s.extractXmlDateTimeValue(elem, 'CreationTimestamp'),
      deploymentTargets: _s
          .extractXmlChild(elem, 'DeploymentTargets')
          ?.let(DeploymentTargets.fromXml),
      endTimestamp: _s.extractXmlDateTimeValue(elem, 'EndTimestamp'),
      executionRoleName: _s.extractXmlStringValue(elem, 'ExecutionRoleName'),
      operationId: _s.extractXmlStringValue(elem, 'OperationId'),
      operationPreferences: _s
          .extractXmlChild(elem, 'OperationPreferences')
          ?.let(StackSetOperationPreferences.fromXml),
      retainStacks: _s.extractXmlBoolValue(elem, 'RetainStacks'),
      stackSetDriftDetectionDetails: _s
          .extractXmlChild(elem, 'StackSetDriftDetectionDetails')
          ?.let(StackSetDriftDetectionDetails.fromXml),
      stackSetId: _s.extractXmlStringValue(elem, 'StackSetId'),
      status: _s
          .extractXmlStringValue(elem, 'Status')
          ?.let(StackSetOperationStatus.fromString),
      statusDetails: _s
          .extractXmlChild(elem, 'StatusDetails')
          ?.let(StackSetOperationStatusDetails.fromXml),
      statusReason: _s.extractXmlStringValue(elem, 'StatusReason'),
    );
  }

  Map<String, dynamic> toJson() {
    final action = this.action;
    final administrationRoleARN = this.administrationRoleARN;
    final creationTimestamp = this.creationTimestamp;
    final deploymentTargets = this.deploymentTargets;
    final endTimestamp = this.endTimestamp;
    final executionRoleName = this.executionRoleName;
    final operationId = this.operationId;
    final operationPreferences = this.operationPreferences;
    final retainStacks = this.retainStacks;
    final stackSetDriftDetectionDetails = this.stackSetDriftDetectionDetails;
    final stackSetId = this.stackSetId;
    final status = this.status;
    final statusDetails = this.statusDetails;
    final statusReason = this.statusReason;
    return {
      if (action != null) 'Action': action.value,
      if (administrationRoleARN != null)
        'AdministrationRoleARN': administrationRoleARN,
      if (creationTimestamp != null)
        'CreationTimestamp': iso8601ToJson(creationTimestamp),
      if (deploymentTargets != null) 'DeploymentTargets': deploymentTargets,
      if (endTimestamp != null) 'EndTimestamp': iso8601ToJson(endTimestamp),
      if (executionRoleName != null) 'ExecutionRoleName': executionRoleName,
      if (operationId != null) 'OperationId': operationId,
      if (operationPreferences != null)
        'OperationPreferences': operationPreferences,
      if (retainStacks != null) 'RetainStacks': retainStacks,
      if (stackSetDriftDetectionDetails != null)
        'StackSetDriftDetectionDetails': stackSetDriftDetectionDetails,
      if (stackSetId != null) 'StackSetId': stackSetId,
      if (status != null) 'Status': status.value,
      if (statusDetails != null) 'StatusDetails': statusDetails,
      if (statusReason != null) 'StatusReason': statusReason,
    };
  }
}

/// Detailed information about the drift status of the StackSet.
///
/// For StackSets, contains information about the last <i>completed</i> drift
/// operation performed on the StackSet. Information about drift operations
/// in-progress isn't included.
///
/// For StackSet operations, includes information about drift operations
/// currently being performed on the StackSet.
///
/// For more information, see <a
/// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-drift.html">Performing
/// drift detection on CloudFormation StackSets</a> in the <i>CloudFormation
/// User Guide</i>.
///
/// @nodoc
class StackSetDriftDetectionDetails {
  /// The status of the StackSet drift detection operation.
  ///
  /// <ul>
  /// <li>
  /// <code>COMPLETED</code>: The drift detection operation completed without
  /// failing on any stack instances.
  /// </li>
  /// <li>
  /// <code>FAILED</code>: The drift detection operation exceeded the specified
  /// failure tolerance.
  /// </li>
  /// <li>
  /// <code>PARTIAL_SUCCESS</code>: The drift detection operation completed
  /// without exceeding the failure tolerance for the operation.
  /// </li>
  /// <li>
  /// <code>IN_PROGRESS</code>: The drift detection operation is currently being
  /// performed.
  /// </li>
  /// <li>
  /// <code>STOPPED</code>: The user has canceled the drift detection operation.
  /// </li>
  /// </ul>
  final StackSetDriftDetectionStatus? driftDetectionStatus;

  /// Status of the StackSet's actual configuration compared to its expected
  /// template and parameter configuration.
  ///
  /// <ul>
  /// <li>
  /// <code>DRIFTED</code>: One or more of the stack instances belonging to the
  /// StackSet differs from the expected template and parameter configuration. A
  /// stack instance is considered to have drifted if one or more of the resources
  /// in the associated stack have drifted.
  /// </li>
  /// <li>
  /// <code>NOT_CHECKED</code>: CloudFormation hasn't checked the StackSet for
  /// drift.
  /// </li>
  /// <li>
  /// <code>IN_SYNC</code>: All of the stack instances belonging to the StackSet
  /// stack match the expected template and parameter configuration.
  /// </li>
  /// </ul>
  final StackSetDriftStatus? driftStatus;

  /// The number of stack instances that have drifted from the expected template
  /// and parameter configuration of the StackSet. A stack instance is considered
  /// to have drifted if one or more of the resources in the associated stack
  /// don't match their expected configuration.
  final int? driftedStackInstancesCount;

  /// The number of stack instances for which the drift detection operation
  /// failed.
  final int? failedStackInstancesCount;

  /// The number of stack instances that are currently being checked for drift.
  final int? inProgressStackInstancesCount;

  /// The number of stack instances which match the expected template and
  /// parameter configuration of the StackSet.
  final int? inSyncStackInstancesCount;

  /// Most recent time when CloudFormation performed a drift detection operation
  /// on the StackSet. This value will be <code>NULL</code> for any StackSet that
  /// drift detection hasn't yet been performed on.
  final DateTime? lastDriftCheckTimestamp;

  /// The total number of stack instances belonging to this StackSet.
  ///
  /// The total number of stack instances is equal to the total of:
  ///
  /// <ul>
  /// <li>
  /// Stack instances that match the StackSet configuration.
  /// </li>
  /// <li>
  /// Stack instances that have drifted from the StackSet configuration.
  /// </li>
  /// <li>
  /// Stack instances where the drift detection operation has failed.
  /// </li>
  /// <li>
  /// Stack instances currently being checked for drift.
  /// </li>
  /// </ul>
  final int? totalStackInstancesCount;

  StackSetDriftDetectionDetails({
    this.driftDetectionStatus,
    this.driftStatus,
    this.driftedStackInstancesCount,
    this.failedStackInstancesCount,
    this.inProgressStackInstancesCount,
    this.inSyncStackInstancesCount,
    this.lastDriftCheckTimestamp,
    this.totalStackInstancesCount,
  });
  factory StackSetDriftDetectionDetails.fromXml(_s.XmlElement elem) {
    return StackSetDriftDetectionDetails(
      driftDetectionStatus: _s
          .extractXmlStringValue(elem, 'DriftDetectionStatus')
          ?.let(StackSetDriftDetectionStatus.fromString),
      driftStatus: _s
          .extractXmlStringValue(elem, 'DriftStatus')
          ?.let(StackSetDriftStatus.fromString),
      driftedStackInstancesCount:
          _s.extractXmlIntValue(elem, 'DriftedStackInstancesCount'),
      failedStackInstancesCount:
          _s.extractXmlIntValue(elem, 'FailedStackInstancesCount'),
      inProgressStackInstancesCount:
          _s.extractXmlIntValue(elem, 'InProgressStackInstancesCount'),
      inSyncStackInstancesCount:
          _s.extractXmlIntValue(elem, 'InSyncStackInstancesCount'),
      lastDriftCheckTimestamp:
          _s.extractXmlDateTimeValue(elem, 'LastDriftCheckTimestamp'),
      totalStackInstancesCount:
          _s.extractXmlIntValue(elem, 'TotalStackInstancesCount'),
    );
  }

  Map<String, dynamic> toJson() {
    final driftDetectionStatus = this.driftDetectionStatus;
    final driftStatus = this.driftStatus;
    final driftedStackInstancesCount = this.driftedStackInstancesCount;
    final failedStackInstancesCount = this.failedStackInstancesCount;
    final inProgressStackInstancesCount = this.inProgressStackInstancesCount;
    final inSyncStackInstancesCount = this.inSyncStackInstancesCount;
    final lastDriftCheckTimestamp = this.lastDriftCheckTimestamp;
    final totalStackInstancesCount = this.totalStackInstancesCount;
    return {
      if (driftDetectionStatus != null)
        'DriftDetectionStatus': driftDetectionStatus.value,
      if (driftStatus != null) 'DriftStatus': driftStatus.value,
      if (driftedStackInstancesCount != null)
        'DriftedStackInstancesCount': driftedStackInstancesCount,
      if (failedStackInstancesCount != null)
        'FailedStackInstancesCount': failedStackInstancesCount,
      if (inProgressStackInstancesCount != null)
        'InProgressStackInstancesCount': inProgressStackInstancesCount,
      if (inSyncStackInstancesCount != null)
        'InSyncStackInstancesCount': inSyncStackInstancesCount,
      if (lastDriftCheckTimestamp != null)
        'LastDriftCheckTimestamp': iso8601ToJson(lastDriftCheckTimestamp),
      if (totalStackInstancesCount != null)
        'TotalStackInstancesCount': totalStackInstancesCount,
    };
  }
}

/// @nodoc
class StackSetDriftStatus {
  static const drifted = StackSetDriftStatus._('DRIFTED');
  static const inSync = StackSetDriftStatus._('IN_SYNC');
  static const notChecked = StackSetDriftStatus._('NOT_CHECKED');

  final String value;

  const StackSetDriftStatus._(this.value);

  static const values = [drifted, inSync, notChecked];

  static StackSetDriftStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StackSetDriftStatus._(value));

  @override
  bool operator ==(other) =>
      other is StackSetDriftStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class StackSetDriftDetectionStatus {
  static const completed = StackSetDriftDetectionStatus._('COMPLETED');
  static const failed = StackSetDriftDetectionStatus._('FAILED');
  static const partialSuccess =
      StackSetDriftDetectionStatus._('PARTIAL_SUCCESS');
  static const inProgress = StackSetDriftDetectionStatus._('IN_PROGRESS');
  static const stopped = StackSetDriftDetectionStatus._('STOPPED');

  final String value;

  const StackSetDriftDetectionStatus._(this.value);

  static const values = [
    completed,
    failed,
    partialSuccess,
    inProgress,
    stopped
  ];

  static StackSetDriftDetectionStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StackSetDriftDetectionStatus._(value));

  @override
  bool operator ==(other) =>
      other is StackSetDriftDetectionStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A structure that contains information about a StackSet. With StackSets, you
/// can provision stacks across Amazon Web Services accounts and Regions from a
/// single CloudFormation template. Each stack is based on the same
/// CloudFormation template, but you can customize individual stacks using
/// parameters.
///
/// @nodoc
class StackSet {
  /// The Amazon Resource Name (ARN) of the IAM role used to create or update the
  /// stack set.
  ///
  /// Use customized administrator roles to control which users or groups can
  /// manage specific StackSets within the same administrator account. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-prereqs.html">Prerequisites
  /// for using CloudFormation StackSets</a> in the <i>CloudFormation User
  /// Guide</i>.
  final String? administrationRoleARN;

  /// Describes whether StackSets automatically deploys to Organizations accounts
  /// that are added to a target organization or organizational unit (OU). Valid
  /// only if the StackSet uses service-managed permissions.
  final AutoDeployment? autoDeployment;

  /// The capabilities that are allowed in the StackSet. Some StackSet templates
  /// might include resources that can affect permissions in your Amazon Web
  /// Services account—for example, by creating new Identity and Access Management
  /// (IAM) users. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/control-access-with-iam.html#using-iam-capabilities">Acknowledging
  /// IAM resources in CloudFormation templates</a>.
  final List<Capability>? capabilities;

  /// A description of the StackSet that you specify when the StackSet is created
  /// or updated.
  final String? description;

  /// The name of the IAM execution role used to create or update the StackSet.
  ///
  /// Use customized execution roles to control which stack resources users and
  /// groups can include in their StackSets.
  final String? executionRoleName;

  /// Describes whether StackSets performs non-conflicting operations concurrently
  /// and queues conflicting operations.
  final ManagedExecution? managedExecution;

  /// \[Service-managed permissions\] The organization root ID or organizational
  /// unit (OU) IDs that you specified for <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_DeploymentTargets.html">DeploymentTargets</a>.
  final List<String>? organizationalUnitIds;

  /// A list of input parameters for a StackSet.
  final List<Parameter>? parameters;

  /// Describes how the IAM roles required for StackSet operations are created.
  ///
  /// <ul>
  /// <li>
  /// With <code>self-managed</code> permissions, you must create the
  /// administrator and execution roles required to deploy to target accounts. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-prereqs-self-managed.html">Grant
  /// self-managed permissions</a>.
  /// </li>
  /// <li>
  /// With <code>service-managed</code> permissions, StackSets automatically
  /// creates the IAM roles required to deploy to accounts managed by
  /// Organizations. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-orgs-activate-trusted-access.html">Activate
  /// trusted access for StackSets with Organizations</a>.
  /// </li>
  /// </ul>
  final PermissionModels? permissionModel;

  /// Returns a list of all Amazon Web Services Regions the given StackSet has
  /// stack instances deployed in. The Amazon Web Services Regions list output is
  /// in no particular order.
  final List<String>? regions;

  /// The Amazon Resource Name (ARN) of the StackSet.
  final String? stackSetARN;

  /// Detailed information about the drift status of the StackSet.
  ///
  /// For StackSets, contains information about the last <i>completed</i> drift
  /// operation performed on the StackSet. Information about drift operations
  /// currently in progress isn't included.
  final StackSetDriftDetectionDetails? stackSetDriftDetectionDetails;

  /// The ID of the StackSet.
  final String? stackSetId;

  /// The name that's associated with the StackSet.
  final String? stackSetName;

  /// The status of the StackSet.
  final StackSetStatus? status;

  /// A list of tags that specify information about the StackSet. A maximum number
  /// of 50 tags can be specified.
  final List<Tag>? tags;

  /// The structure that contains the body of the template that was used to create
  /// or update the StackSet.
  final String? templateBody;

  StackSet({
    this.administrationRoleARN,
    this.autoDeployment,
    this.capabilities,
    this.description,
    this.executionRoleName,
    this.managedExecution,
    this.organizationalUnitIds,
    this.parameters,
    this.permissionModel,
    this.regions,
    this.stackSetARN,
    this.stackSetDriftDetectionDetails,
    this.stackSetId,
    this.stackSetName,
    this.status,
    this.tags,
    this.templateBody,
  });
  factory StackSet.fromXml(_s.XmlElement elem) {
    return StackSet(
      administrationRoleARN:
          _s.extractXmlStringValue(elem, 'AdministrationRoleARN'),
      autoDeployment: _s
          .extractXmlChild(elem, 'AutoDeployment')
          ?.let(AutoDeployment.fromXml),
      capabilities: _s.extractXmlChild(elem, 'Capabilities')?.let((elem) => _s
          .extractXmlStringListValues(elem, 'member')
          .map(Capability.fromString)
          .toList()),
      description: _s.extractXmlStringValue(elem, 'Description'),
      executionRoleName: _s.extractXmlStringValue(elem, 'ExecutionRoleName'),
      managedExecution: _s
          .extractXmlChild(elem, 'ManagedExecution')
          ?.let(ManagedExecution.fromXml),
      organizationalUnitIds: _s
          .extractXmlChild(elem, 'OrganizationalUnitIds')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
      parameters: _s.extractXmlChild(elem, 'Parameters')?.let((elem) =>
          elem.findElements('member').map(Parameter.fromXml).toList()),
      permissionModel: _s
          .extractXmlStringValue(elem, 'PermissionModel')
          ?.let(PermissionModels.fromString),
      regions: _s
          .extractXmlChild(elem, 'Regions')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
      stackSetARN: _s.extractXmlStringValue(elem, 'StackSetARN'),
      stackSetDriftDetectionDetails: _s
          .extractXmlChild(elem, 'StackSetDriftDetectionDetails')
          ?.let(StackSetDriftDetectionDetails.fromXml),
      stackSetId: _s.extractXmlStringValue(elem, 'StackSetId'),
      stackSetName: _s.extractXmlStringValue(elem, 'StackSetName'),
      status: _s
          .extractXmlStringValue(elem, 'Status')
          ?.let(StackSetStatus.fromString),
      tags: _s.extractXmlChild(elem, 'Tags')?.let(
          (elem) => elem.findElements('member').map(Tag.fromXml).toList()),
      templateBody: _s.extractXmlStringValue(elem, 'TemplateBody'),
    );
  }

  Map<String, dynamic> toJson() {
    final administrationRoleARN = this.administrationRoleARN;
    final autoDeployment = this.autoDeployment;
    final capabilities = this.capabilities;
    final description = this.description;
    final executionRoleName = this.executionRoleName;
    final managedExecution = this.managedExecution;
    final organizationalUnitIds = this.organizationalUnitIds;
    final parameters = this.parameters;
    final permissionModel = this.permissionModel;
    final regions = this.regions;
    final stackSetARN = this.stackSetARN;
    final stackSetDriftDetectionDetails = this.stackSetDriftDetectionDetails;
    final stackSetId = this.stackSetId;
    final stackSetName = this.stackSetName;
    final status = this.status;
    final tags = this.tags;
    final templateBody = this.templateBody;
    return {
      if (administrationRoleARN != null)
        'AdministrationRoleARN': administrationRoleARN,
      if (autoDeployment != null) 'AutoDeployment': autoDeployment,
      if (capabilities != null)
        'Capabilities': capabilities.map((e) => e.value).toList(),
      if (description != null) 'Description': description,
      if (executionRoleName != null) 'ExecutionRoleName': executionRoleName,
      if (managedExecution != null) 'ManagedExecution': managedExecution,
      if (organizationalUnitIds != null)
        'OrganizationalUnitIds': organizationalUnitIds,
      if (parameters != null) 'Parameters': parameters,
      if (permissionModel != null) 'PermissionModel': permissionModel.value,
      if (regions != null) 'Regions': regions,
      if (stackSetARN != null) 'StackSetARN': stackSetARN,
      if (stackSetDriftDetectionDetails != null)
        'StackSetDriftDetectionDetails': stackSetDriftDetectionDetails,
      if (stackSetId != null) 'StackSetId': stackSetId,
      if (stackSetName != null) 'StackSetName': stackSetName,
      if (status != null) 'Status': status.value,
      if (tags != null) 'Tags': tags,
      if (templateBody != null) 'TemplateBody': templateBody,
    };
  }
}

/// The <code>Stack</code> data type.
///
/// @nodoc
class Stack {
  /// The time at which the stack was created.
  final DateTime creationTime;

  /// The name associated with the stack.
  final String stackName;

  /// Current status of the stack.
  final StackStatus stackStatus;

  /// The capabilities allowed in the stack.
  final List<Capability>? capabilities;

  /// The unique ID of the change set.
  final String? changeSetId;

  /// Specifies the deletion mode for the stack. Possible values are:
  ///
  /// <ul>
  /// <li>
  /// <code>STANDARD</code> - Use the standard behavior. Specifying this value is
  /// the same as not specifying this parameter.
  /// </li>
  /// <li>
  /// <code>FORCE_DELETE_STACK</code> - Delete the stack if it's stuck in a
  /// <code>DELETE_FAILED</code> state due to resource deletion failure.
  /// </li>
  /// </ul>
  final DeletionMode? deletionMode;

  /// The time the stack was deleted.
  final DateTime? deletionTime;

  /// The deployment configuration for the stack, including the deployment mode
  /// used for stack operations.
  final DeploymentConfig? deploymentConfig;

  /// A user-defined description associated with the stack.
  final String? description;

  /// The detailed status of the resource or stack. If
  /// <code>CONFIGURATION_COMPLETE</code> is present, the resource or resource
  /// configuration phase has completed and the stabilization of the resources is
  /// in progress. The StackSets <code>CONFIGURATION_COMPLETE</code> when all of
  /// the resources in the stack have reached that event. For more information,
  /// see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stack-resource-configuration-complete.html">Understand
  /// CloudFormation stack creation events</a> in the <i>CloudFormation User
  /// Guide</i>.
  final DetailedStatus? detailedStatus;

  /// Boolean to enable or disable rollback on stack creation failures:
  ///
  /// <ul>
  /// <li>
  /// <code>true</code>: disable rollback.
  /// </li>
  /// <li>
  /// <code>false</code>: enable rollback.
  /// </li>
  /// </ul>
  final bool? disableRollback;

  /// Information about whether a stack's actual configuration differs, or has
  /// <i>drifted</i>, from its expected configuration, as defined in the stack
  /// template and any values specified as template parameters. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-drift.html">Detect
  /// unmanaged configuration changes to stacks and resources with drift
  /// detection</a>.
  final StackDriftInformation? driftInformation;

  /// Whether termination protection is enabled for the stack.
  ///
  /// For <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-nested-stacks.html">nested
  /// stacks</a>, termination protection is set on the root stack and can't be
  /// changed directly on the nested stack. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-protect-stacks.html">Protect
  /// a CloudFormation stack from being deleted</a> in the <i>CloudFormation User
  /// Guide</i>.
  final bool? enableTerminationProtection;

  /// Information about the most recent operations performed on this stack.
  final List<OperationEntry>? lastOperations;

  /// The time the stack was last updated. This field will only be returned if the
  /// stack has been updated at least once.
  final DateTime? lastUpdatedTime;

  /// Amazon SNS topic Amazon Resource Names (ARNs) to which stack related events
  /// are published.
  final List<String>? notificationARNs;

  /// A list of output structures.
  final List<Output>? outputs;

  /// A list of <code>Parameter</code> structures.
  final List<Parameter>? parameters;

  /// For nested stacks, the stack ID of the direct parent of this stack. For the
  /// first level of nested stacks, the root stack is also the parent stack.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-nested-stacks.html">Nested
  /// stacks</a> in the <i>CloudFormation User Guide</i>.
  final String? parentId;

  /// When set to <code>true</code>, newly created resources are deleted when the
  /// operation rolls back. This includes newly created resources marked with a
  /// deletion policy of <code>Retain</code>.
  ///
  /// Default: <code>false</code>
  final bool? retainExceptOnCreate;

  /// The Amazon Resource Name (ARN) of an IAM role that's associated with the
  /// stack. During a stack operation, CloudFormation uses this role's credentials
  /// to make calls on your behalf.
  final String? roleARN;

  /// The rollback triggers for CloudFormation to monitor during stack creation
  /// and updating operations, and for the specified monitoring period afterwards.
  final RollbackConfiguration? rollbackConfiguration;

  /// For nested stacks, the stack ID of the top-level stack to which the nested
  /// stack ultimately belongs.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-nested-stacks.html">Nested
  /// stacks</a> in the <i>CloudFormation User Guide</i>.
  final String? rootId;

  /// Unique identifier of the stack.
  final String? stackId;

  /// Success/failure message associated with the stack status.
  final String? stackStatusReason;

  /// A list of <code>Tag</code>s that specify information about the stack.
  final List<Tag>? tags;

  /// The amount of time within which stack creation should complete.
  final int? timeoutInMinutes;

  Stack({
    required this.creationTime,
    required this.stackName,
    required this.stackStatus,
    this.capabilities,
    this.changeSetId,
    this.deletionMode,
    this.deletionTime,
    this.deploymentConfig,
    this.description,
    this.detailedStatus,
    this.disableRollback,
    this.driftInformation,
    this.enableTerminationProtection,
    this.lastOperations,
    this.lastUpdatedTime,
    this.notificationARNs,
    this.outputs,
    this.parameters,
    this.parentId,
    this.retainExceptOnCreate,
    this.roleARN,
    this.rollbackConfiguration,
    this.rootId,
    this.stackId,
    this.stackStatusReason,
    this.tags,
    this.timeoutInMinutes,
  });
  factory Stack.fromXml(_s.XmlElement elem) {
    return Stack(
      creationTime: _s.extractXmlDateTimeValue(elem, 'CreationTime')!,
      stackName: _s.extractXmlStringValue(elem, 'StackName')!,
      stackStatus: _s
          .extractXmlStringValue(elem, 'StackStatus')!
          .let(StackStatus.fromString),
      capabilities: _s.extractXmlChild(elem, 'Capabilities')?.let((elem) => _s
          .extractXmlStringListValues(elem, 'member')
          .map(Capability.fromString)
          .toList()),
      changeSetId: _s.extractXmlStringValue(elem, 'ChangeSetId'),
      deletionMode: _s
          .extractXmlStringValue(elem, 'DeletionMode')
          ?.let(DeletionMode.fromString),
      deletionTime: _s.extractXmlDateTimeValue(elem, 'DeletionTime'),
      deploymentConfig: _s
          .extractXmlChild(elem, 'DeploymentConfig')
          ?.let(DeploymentConfig.fromXml),
      description: _s.extractXmlStringValue(elem, 'Description'),
      detailedStatus: _s
          .extractXmlStringValue(elem, 'DetailedStatus')
          ?.let(DetailedStatus.fromString),
      disableRollback: _s.extractXmlBoolValue(elem, 'DisableRollback'),
      driftInformation: _s
          .extractXmlChild(elem, 'DriftInformation')
          ?.let(StackDriftInformation.fromXml),
      enableTerminationProtection:
          _s.extractXmlBoolValue(elem, 'EnableTerminationProtection'),
      lastOperations: _s.extractXmlChild(elem, 'LastOperations')?.let((elem) =>
          elem.findElements('member').map(OperationEntry.fromXml).toList()),
      lastUpdatedTime: _s.extractXmlDateTimeValue(elem, 'LastUpdatedTime'),
      notificationARNs: _s
          .extractXmlChild(elem, 'NotificationARNs')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
      outputs: _s.extractXmlChild(elem, 'Outputs')?.let(
          (elem) => elem.findElements('member').map(Output.fromXml).toList()),
      parameters: _s.extractXmlChild(elem, 'Parameters')?.let((elem) =>
          elem.findElements('member').map(Parameter.fromXml).toList()),
      parentId: _s.extractXmlStringValue(elem, 'ParentId'),
      retainExceptOnCreate:
          _s.extractXmlBoolValue(elem, 'RetainExceptOnCreate'),
      roleARN: _s.extractXmlStringValue(elem, 'RoleARN'),
      rollbackConfiguration: _s
          .extractXmlChild(elem, 'RollbackConfiguration')
          ?.let(RollbackConfiguration.fromXml),
      rootId: _s.extractXmlStringValue(elem, 'RootId'),
      stackId: _s.extractXmlStringValue(elem, 'StackId'),
      stackStatusReason: _s.extractXmlStringValue(elem, 'StackStatusReason'),
      tags: _s.extractXmlChild(elem, 'Tags')?.let(
          (elem) => elem.findElements('member').map(Tag.fromXml).toList()),
      timeoutInMinutes: _s.extractXmlIntValue(elem, 'TimeoutInMinutes'),
    );
  }

  Map<String, dynamic> toJson() {
    final creationTime = this.creationTime;
    final stackName = this.stackName;
    final stackStatus = this.stackStatus;
    final capabilities = this.capabilities;
    final changeSetId = this.changeSetId;
    final deletionMode = this.deletionMode;
    final deletionTime = this.deletionTime;
    final deploymentConfig = this.deploymentConfig;
    final description = this.description;
    final detailedStatus = this.detailedStatus;
    final disableRollback = this.disableRollback;
    final driftInformation = this.driftInformation;
    final enableTerminationProtection = this.enableTerminationProtection;
    final lastOperations = this.lastOperations;
    final lastUpdatedTime = this.lastUpdatedTime;
    final notificationARNs = this.notificationARNs;
    final outputs = this.outputs;
    final parameters = this.parameters;
    final parentId = this.parentId;
    final retainExceptOnCreate = this.retainExceptOnCreate;
    final roleARN = this.roleARN;
    final rollbackConfiguration = this.rollbackConfiguration;
    final rootId = this.rootId;
    final stackId = this.stackId;
    final stackStatusReason = this.stackStatusReason;
    final tags = this.tags;
    final timeoutInMinutes = this.timeoutInMinutes;
    return {
      'CreationTime': iso8601ToJson(creationTime),
      'StackName': stackName,
      'StackStatus': stackStatus.value,
      if (capabilities != null)
        'Capabilities': capabilities.map((e) => e.value).toList(),
      if (changeSetId != null) 'ChangeSetId': changeSetId,
      if (deletionMode != null) 'DeletionMode': deletionMode.value,
      if (deletionTime != null) 'DeletionTime': iso8601ToJson(deletionTime),
      if (deploymentConfig != null) 'DeploymentConfig': deploymentConfig,
      if (description != null) 'Description': description,
      if (detailedStatus != null) 'DetailedStatus': detailedStatus.value,
      if (disableRollback != null) 'DisableRollback': disableRollback,
      if (driftInformation != null) 'DriftInformation': driftInformation,
      if (enableTerminationProtection != null)
        'EnableTerminationProtection': enableTerminationProtection,
      if (lastOperations != null) 'LastOperations': lastOperations,
      if (lastUpdatedTime != null)
        'LastUpdatedTime': iso8601ToJson(lastUpdatedTime),
      if (notificationARNs != null) 'NotificationARNs': notificationARNs,
      if (outputs != null) 'Outputs': outputs,
      if (parameters != null) 'Parameters': parameters,
      if (parentId != null) 'ParentId': parentId,
      if (retainExceptOnCreate != null)
        'RetainExceptOnCreate': retainExceptOnCreate,
      if (roleARN != null) 'RoleARN': roleARN,
      if (rollbackConfiguration != null)
        'RollbackConfiguration': rollbackConfiguration,
      if (rootId != null) 'RootId': rootId,
      if (stackId != null) 'StackId': stackId,
      if (stackStatusReason != null) 'StackStatusReason': stackStatusReason,
      if (tags != null) 'Tags': tags,
      if (timeoutInMinutes != null) 'TimeoutInMinutes': timeoutInMinutes,
    };
  }
}

/// Contains information about whether the stack's actual configuration differs,
/// or has <i>drifted</i>, from its expected configuration, as defined in the
/// stack template and any values specified as template parameters. A stack is
/// considered to have drifted if one or more of its resources have drifted.
///
/// @nodoc
class StackDriftInformation {
  /// Status of the stack's actual configuration compared to its expected template
  /// configuration.
  ///
  /// <ul>
  /// <li>
  /// <code>DRIFTED</code>: The stack differs from its expected template
  /// configuration. A stack is considered to have drifted if one or more of its
  /// resources have drifted.
  /// </li>
  /// <li>
  /// <code>NOT_CHECKED</code>: CloudFormation hasn't checked if the stack differs
  /// from its expected template configuration.
  /// </li>
  /// <li>
  /// <code>IN_SYNC</code>: The stack's actual configuration matches its expected
  /// template configuration.
  /// </li>
  /// <li>
  /// <code>UNKNOWN</code>: CloudFormation could not run drift detection for a
  /// resource in the stack.
  /// </li>
  /// </ul>
  final StackDriftStatus stackDriftStatus;

  /// Most recent time when a drift detection operation was initiated on the
  /// stack, or any of its individual resources that support drift detection.
  final DateTime? lastCheckTimestamp;

  StackDriftInformation({
    required this.stackDriftStatus,
    this.lastCheckTimestamp,
  });
  factory StackDriftInformation.fromXml(_s.XmlElement elem) {
    return StackDriftInformation(
      stackDriftStatus: _s
          .extractXmlStringValue(elem, 'StackDriftStatus')!
          .let(StackDriftStatus.fromString),
      lastCheckTimestamp:
          _s.extractXmlDateTimeValue(elem, 'LastCheckTimestamp'),
    );
  }

  Map<String, dynamic> toJson() {
    final stackDriftStatus = this.stackDriftStatus;
    final lastCheckTimestamp = this.lastCheckTimestamp;
    return {
      'StackDriftStatus': stackDriftStatus.value,
      if (lastCheckTimestamp != null)
        'LastCheckTimestamp': iso8601ToJson(lastCheckTimestamp),
    };
  }
}

/// @nodoc
class DeletionMode {
  static const standard = DeletionMode._('STANDARD');
  static const forceDeleteStack = DeletionMode._('FORCE_DELETE_STACK');

  final String value;

  const DeletionMode._(this.value);

  static const values = [standard, forceDeleteStack];

  static DeletionMode fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => DeletionMode._(value));

  @override
  bool operator ==(other) => other is DeletionMode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class DetailedStatus {
  static const configurationComplete =
      DetailedStatus._('CONFIGURATION_COMPLETE');
  static const validationFailed = DetailedStatus._('VALIDATION_FAILED');

  final String value;

  const DetailedStatus._(this.value);

  static const values = [configurationComplete, validationFailed];

  static DetailedStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DetailedStatus._(value));

  @override
  bool operator ==(other) => other is DetailedStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The <code>Output</code> data type.
///
/// @nodoc
class Output {
  /// User defined description associated with the output.
  final String? description;

  /// The name of the export associated with the output.
  final String? exportName;

  /// The key associated with the output.
  final String? outputKey;

  /// The value associated with the output.
  final String? outputValue;

  Output({
    this.description,
    this.exportName,
    this.outputKey,
    this.outputValue,
  });
  factory Output.fromXml(_s.XmlElement elem) {
    return Output(
      description: _s.extractXmlStringValue(elem, 'Description'),
      exportName: _s.extractXmlStringValue(elem, 'ExportName'),
      outputKey: _s.extractXmlStringValue(elem, 'OutputKey'),
      outputValue: _s.extractXmlStringValue(elem, 'OutputValue'),
    );
  }

  Map<String, dynamic> toJson() {
    final description = this.description;
    final exportName = this.exportName;
    final outputKey = this.outputKey;
    final outputValue = this.outputValue;
    return {
      if (description != null) 'Description': description,
      if (exportName != null) 'ExportName': exportName,
      if (outputKey != null) 'OutputKey': outputKey,
      if (outputValue != null) 'OutputValue': outputValue,
    };
  }
}

/// The <code>StackResource</code> data type.
///
/// @nodoc
class StackResource {
  /// The logical name of the resource specified in the template.
  final String logicalResourceId;

  /// Current status of the resource.
  final ResourceStatus resourceStatus;

  /// Type of resource. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html">Amazon
  /// Web Services resource and property types reference</a> in the
  /// <i>CloudFormation User Guide</i>.
  final String resourceType;

  /// Time the status was updated.
  final DateTime timestamp;

  /// User defined description associated with the resource.
  final String? description;

  /// Information about whether the resource's actual configuration differs, or
  /// has <i>drifted</i>, from its expected configuration, as defined in the stack
  /// template and any values specified as template parameters. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-drift.html">Detect
  /// unmanaged configuration changes to stacks and resources with drift
  /// detection</a>.
  final StackResourceDriftInformation? driftInformation;

  /// Contains information about the module from which the resource was created,
  /// if the resource was created from a module included in the stack template.
  final ModuleInfo? moduleInfo;

  /// The name or unique identifier that corresponds to a physical instance ID of
  /// a resource supported by CloudFormation.
  final String? physicalResourceId;

  /// Success/failure message associated with the resource.
  final String? resourceStatusReason;

  /// Unique identifier of the stack.
  final String? stackId;

  /// The name associated with the stack.
  final String? stackName;

  StackResource({
    required this.logicalResourceId,
    required this.resourceStatus,
    required this.resourceType,
    required this.timestamp,
    this.description,
    this.driftInformation,
    this.moduleInfo,
    this.physicalResourceId,
    this.resourceStatusReason,
    this.stackId,
    this.stackName,
  });
  factory StackResource.fromXml(_s.XmlElement elem) {
    return StackResource(
      logicalResourceId: _s.extractXmlStringValue(elem, 'LogicalResourceId')!,
      resourceStatus: _s
          .extractXmlStringValue(elem, 'ResourceStatus')!
          .let(ResourceStatus.fromString),
      resourceType: _s.extractXmlStringValue(elem, 'ResourceType')!,
      timestamp: _s.extractXmlDateTimeValue(elem, 'Timestamp')!,
      description: _s.extractXmlStringValue(elem, 'Description'),
      driftInformation: _s
          .extractXmlChild(elem, 'DriftInformation')
          ?.let(StackResourceDriftInformation.fromXml),
      moduleInfo:
          _s.extractXmlChild(elem, 'ModuleInfo')?.let(ModuleInfo.fromXml),
      physicalResourceId: _s.extractXmlStringValue(elem, 'PhysicalResourceId'),
      resourceStatusReason:
          _s.extractXmlStringValue(elem, 'ResourceStatusReason'),
      stackId: _s.extractXmlStringValue(elem, 'StackId'),
      stackName: _s.extractXmlStringValue(elem, 'StackName'),
    );
  }

  Map<String, dynamic> toJson() {
    final logicalResourceId = this.logicalResourceId;
    final resourceStatus = this.resourceStatus;
    final resourceType = this.resourceType;
    final timestamp = this.timestamp;
    final description = this.description;
    final driftInformation = this.driftInformation;
    final moduleInfo = this.moduleInfo;
    final physicalResourceId = this.physicalResourceId;
    final resourceStatusReason = this.resourceStatusReason;
    final stackId = this.stackId;
    final stackName = this.stackName;
    return {
      'LogicalResourceId': logicalResourceId,
      'ResourceStatus': resourceStatus.value,
      'ResourceType': resourceType,
      'Timestamp': iso8601ToJson(timestamp),
      if (description != null) 'Description': description,
      if (driftInformation != null) 'DriftInformation': driftInformation,
      if (moduleInfo != null) 'ModuleInfo': moduleInfo,
      if (physicalResourceId != null) 'PhysicalResourceId': physicalResourceId,
      if (resourceStatusReason != null)
        'ResourceStatusReason': resourceStatusReason,
      if (stackId != null) 'StackId': stackId,
      if (stackName != null) 'StackName': stackName,
    };
  }
}

/// Contains information about whether the resource's actual configuration
/// differs, or has <i>drifted</i>, from its expected configuration.
///
/// @nodoc
class StackResourceDriftInformation {
  /// Status of the resource's actual configuration compared to its expected
  /// configuration
  ///
  /// <ul>
  /// <li>
  /// <code>DELETED</code>: The resource differs from its expected configuration
  /// in that it has been deleted.
  /// </li>
  /// <li>
  /// <code>MODIFIED</code>: The resource differs from its expected configuration.
  /// </li>
  /// <li>
  /// <code>NOT_CHECKED</code>: CloudFormation has not checked if the resource
  /// differs from its expected configuration.
  ///
  /// Any resources that do not currently support drift detection have a status of
  /// <code>NOT_CHECKED</code>. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html">Resource
  /// type support for imports and drift detection</a>.
  /// </li>
  /// <li>
  /// <code>IN_SYNC</code>: The resource's actual configuration matches its
  /// expected configuration.
  /// </li>
  /// </ul>
  final StackResourceDriftStatus stackResourceDriftStatus;

  /// When CloudFormation last checked if the resource had drifted from its
  /// expected configuration.
  final DateTime? lastCheckTimestamp;

  StackResourceDriftInformation({
    required this.stackResourceDriftStatus,
    this.lastCheckTimestamp,
  });
  factory StackResourceDriftInformation.fromXml(_s.XmlElement elem) {
    return StackResourceDriftInformation(
      stackResourceDriftStatus: _s
          .extractXmlStringValue(elem, 'StackResourceDriftStatus')!
          .let(StackResourceDriftStatus.fromString),
      lastCheckTimestamp:
          _s.extractXmlDateTimeValue(elem, 'LastCheckTimestamp'),
    );
  }

  Map<String, dynamic> toJson() {
    final stackResourceDriftStatus = this.stackResourceDriftStatus;
    final lastCheckTimestamp = this.lastCheckTimestamp;
    return {
      'StackResourceDriftStatus': stackResourceDriftStatus.value,
      if (lastCheckTimestamp != null)
        'LastCheckTimestamp': iso8601ToJson(lastCheckTimestamp),
    };
  }
}

/// Contains detailed information about the specified stack resource.
///
/// @nodoc
class StackResourceDetail {
  /// Time the status was updated.
  final DateTime lastUpdatedTimestamp;

  /// The logical name of the resource specified in the template.
  final String logicalResourceId;

  /// Current status of the resource.
  final ResourceStatus resourceStatus;

  /// Type of resource. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html">Amazon
  /// Web Services resource and property types reference</a> in the
  /// <i>CloudFormation User Guide</i>.
  final String resourceType;

  /// User defined description associated with the resource.
  final String? description;

  /// Information about whether the resource's actual configuration differs, or
  /// has <i>drifted</i>, from its expected configuration, as defined in the stack
  /// template and any values specified as template parameters. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/using-cfn-stack-drift.html">Detect
  /// unmanaged configuration changes to stacks and resources with drift
  /// detection</a>.
  final StackResourceDriftInformation? driftInformation;

  /// The content of the <code>Metadata</code> attribute declared for the
  /// resource. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-attribute-metadata.html">Metadata
  /// attribute</a> in the <i>CloudFormation User Guide</i>.
  final String? metadata;

  /// Contains information about the module from which the resource was created,
  /// if the resource was created from a module included in the stack template.
  final ModuleInfo? moduleInfo;

  /// The name or unique identifier that corresponds to a physical instance ID of
  /// a resource supported by CloudFormation.
  final String? physicalResourceId;

  /// Success/failure message associated with the resource.
  final String? resourceStatusReason;

  /// Unique identifier of the stack.
  final String? stackId;

  /// The name associated with the stack.
  final String? stackName;

  StackResourceDetail({
    required this.lastUpdatedTimestamp,
    required this.logicalResourceId,
    required this.resourceStatus,
    required this.resourceType,
    this.description,
    this.driftInformation,
    this.metadata,
    this.moduleInfo,
    this.physicalResourceId,
    this.resourceStatusReason,
    this.stackId,
    this.stackName,
  });
  factory StackResourceDetail.fromXml(_s.XmlElement elem) {
    return StackResourceDetail(
      lastUpdatedTimestamp:
          _s.extractXmlDateTimeValue(elem, 'LastUpdatedTimestamp')!,
      logicalResourceId: _s.extractXmlStringValue(elem, 'LogicalResourceId')!,
      resourceStatus: _s
          .extractXmlStringValue(elem, 'ResourceStatus')!
          .let(ResourceStatus.fromString),
      resourceType: _s.extractXmlStringValue(elem, 'ResourceType')!,
      description: _s.extractXmlStringValue(elem, 'Description'),
      driftInformation: _s
          .extractXmlChild(elem, 'DriftInformation')
          ?.let(StackResourceDriftInformation.fromXml),
      metadata: _s.extractXmlStringValue(elem, 'Metadata'),
      moduleInfo:
          _s.extractXmlChild(elem, 'ModuleInfo')?.let(ModuleInfo.fromXml),
      physicalResourceId: _s.extractXmlStringValue(elem, 'PhysicalResourceId'),
      resourceStatusReason:
          _s.extractXmlStringValue(elem, 'ResourceStatusReason'),
      stackId: _s.extractXmlStringValue(elem, 'StackId'),
      stackName: _s.extractXmlStringValue(elem, 'StackName'),
    );
  }

  Map<String, dynamic> toJson() {
    final lastUpdatedTimestamp = this.lastUpdatedTimestamp;
    final logicalResourceId = this.logicalResourceId;
    final resourceStatus = this.resourceStatus;
    final resourceType = this.resourceType;
    final description = this.description;
    final driftInformation = this.driftInformation;
    final metadata = this.metadata;
    final moduleInfo = this.moduleInfo;
    final physicalResourceId = this.physicalResourceId;
    final resourceStatusReason = this.resourceStatusReason;
    final stackId = this.stackId;
    final stackName = this.stackName;
    return {
      'LastUpdatedTimestamp': iso8601ToJson(lastUpdatedTimestamp),
      'LogicalResourceId': logicalResourceId,
      'ResourceStatus': resourceStatus.value,
      'ResourceType': resourceType,
      if (description != null) 'Description': description,
      if (driftInformation != null) 'DriftInformation': driftInformation,
      if (metadata != null) 'Metadata': metadata,
      if (moduleInfo != null) 'ModuleInfo': moduleInfo,
      if (physicalResourceId != null) 'PhysicalResourceId': physicalResourceId,
      if (resourceStatusReason != null)
        'ResourceStatusReason': resourceStatusReason,
      if (stackId != null) 'StackId': stackId,
      if (stackName != null) 'StackName': stackName,
    };
  }
}

/// A CloudFormation stack, in a specific account and Region, that's part of a
/// StackSet operation. A stack instance is a reference to an attempted or
/// actual stack in a given account within a given Region. A stack instance can
/// exist without a stack—for example, if the stack couldn't be created for some
/// reason. A stack instance is associated with only one StackSet. Each stack
/// instance contains the ID of its associated StackSet, in addition to the ID
/// of the actual stack and the stack status.
///
/// @nodoc
class StackInstance {
  /// \[Self-managed permissions\] The name of the Amazon Web Services account
  /// that the stack instance is associated with.
  final String? account;

  /// Status of the stack instance's actual configuration compared to the expected
  /// template and parameter configuration of the StackSet it belongs to.
  ///
  /// <ul>
  /// <li>
  /// <code>DRIFTED</code>: The stack differs from the expected template and
  /// parameter configuration of the StackSet it belongs to. A stack instance is
  /// considered to have drifted if one or more of the resources in the associated
  /// stack have drifted.
  /// </li>
  /// <li>
  /// <code>NOT_CHECKED</code>: CloudFormation hasn't checked if the stack
  /// instance differs from its expected StackSet configuration.
  /// </li>
  /// <li>
  /// <code>IN_SYNC</code>: The stack instance's actual configuration matches its
  /// expected StackSset configuration.
  /// </li>
  /// <li>
  /// <code>UNKNOWN</code>: This value is reserved for future use.
  /// </li>
  /// </ul>
  final StackDriftStatus? driftStatus;

  /// Most recent time when CloudFormation performed a drift detection operation
  /// on the stack instance. This value will be <code>NULL</code> for any stack
  /// instance that drift detection hasn't yet been performed on.
  final DateTime? lastDriftCheckTimestamp;

  /// The last unique ID of a StackSet operation performed on a stack instance.
  final String? lastOperationId;

  /// \[Service-managed permissions\] The organization root ID or organizational
  /// unit (OU) IDs that you specified for <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_DeploymentTargets.html">DeploymentTargets</a>.
  final String? organizationalUnitId;

  /// A list of parameters from the StackSet template whose values have been
  /// overridden in this stack instance.
  final List<Parameter>? parameterOverrides;

  /// The name of the Amazon Web Services Region that the stack instance is
  /// associated with.
  final String? region;

  /// The ID of the stack instance.
  final String? stackId;

  /// The detailed status of the stack instance.
  final StackInstanceComprehensiveStatus? stackInstanceStatus;

  /// The name or unique ID of the StackSet that the stack instance is associated
  /// with.
  final String? stackSetId;

  /// The status of the stack instance, in terms of its synchronization with its
  /// associated stack set.
  ///
  /// <ul>
  /// <li>
  /// <code>INOPERABLE</code>: A <code>DeleteStackInstances</code> operation has
  /// failed and left the stack in an unstable state. Stacks in this state are
  /// excluded from further <code>UpdateStackSet</code> operations. You might need
  /// to perform a <code>DeleteStackInstances</code> operation, with
  /// <code>RetainStacks</code> set to <code>true</code>, to delete the stack
  /// instance, and then delete the stack manually. <code>INOPERABLE</code> can be
  /// returned here when the cause is a failed import. If it's due to a failed
  /// import, the operation can be retried once the failures are fixed. To see if
  /// this is due to a failed import, look at the <code>DetailedStatus</code>
  /// member in the <code>StackInstanceSummary</code> member that is a peer to
  /// this <code>Status</code> member.
  /// </li>
  /// <li>
  /// <code>OUTDATED</code>: The stack isn't currently up to date with the
  /// StackSet because:
  ///
  /// <ul>
  /// <li>
  /// The associated stack failed during a <code>CreateStackSet</code> or
  /// <code>UpdateStackSet</code> operation.
  /// </li>
  /// <li>
  /// The stack was part of a <code>CreateStackSet</code> or
  /// <code>UpdateStackSet</code> operation that failed or was stopped before the
  /// stack was created or updated.
  /// </li>
  /// </ul> </li>
  /// <li>
  /// <code>CURRENT</code>: The stack is currently up to date with the StackSet.
  /// </li>
  /// </ul>
  final StackInstanceStatus? status;

  /// The explanation for the specific status code that's assigned to this stack
  /// instance.
  final String? statusReason;

  StackInstance({
    this.account,
    this.driftStatus,
    this.lastDriftCheckTimestamp,
    this.lastOperationId,
    this.organizationalUnitId,
    this.parameterOverrides,
    this.region,
    this.stackId,
    this.stackInstanceStatus,
    this.stackSetId,
    this.status,
    this.statusReason,
  });
  factory StackInstance.fromXml(_s.XmlElement elem) {
    return StackInstance(
      account: _s.extractXmlStringValue(elem, 'Account'),
      driftStatus: _s
          .extractXmlStringValue(elem, 'DriftStatus')
          ?.let(StackDriftStatus.fromString),
      lastDriftCheckTimestamp:
          _s.extractXmlDateTimeValue(elem, 'LastDriftCheckTimestamp'),
      lastOperationId: _s.extractXmlStringValue(elem, 'LastOperationId'),
      organizationalUnitId:
          _s.extractXmlStringValue(elem, 'OrganizationalUnitId'),
      parameterOverrides: _s.extractXmlChild(elem, 'ParameterOverrides')?.let(
          (elem) =>
              elem.findElements('member').map(Parameter.fromXml).toList()),
      region: _s.extractXmlStringValue(elem, 'Region'),
      stackId: _s.extractXmlStringValue(elem, 'StackId'),
      stackInstanceStatus: _s
          .extractXmlChild(elem, 'StackInstanceStatus')
          ?.let(StackInstanceComprehensiveStatus.fromXml),
      stackSetId: _s.extractXmlStringValue(elem, 'StackSetId'),
      status: _s
          .extractXmlStringValue(elem, 'Status')
          ?.let(StackInstanceStatus.fromString),
      statusReason: _s.extractXmlStringValue(elem, 'StatusReason'),
    );
  }

  Map<String, dynamic> toJson() {
    final account = this.account;
    final driftStatus = this.driftStatus;
    final lastDriftCheckTimestamp = this.lastDriftCheckTimestamp;
    final lastOperationId = this.lastOperationId;
    final organizationalUnitId = this.organizationalUnitId;
    final parameterOverrides = this.parameterOverrides;
    final region = this.region;
    final stackId = this.stackId;
    final stackInstanceStatus = this.stackInstanceStatus;
    final stackSetId = this.stackSetId;
    final status = this.status;
    final statusReason = this.statusReason;
    return {
      if (account != null) 'Account': account,
      if (driftStatus != null) 'DriftStatus': driftStatus.value,
      if (lastDriftCheckTimestamp != null)
        'LastDriftCheckTimestamp': iso8601ToJson(lastDriftCheckTimestamp),
      if (lastOperationId != null) 'LastOperationId': lastOperationId,
      if (organizationalUnitId != null)
        'OrganizationalUnitId': organizationalUnitId,
      if (parameterOverrides != null) 'ParameterOverrides': parameterOverrides,
      if (region != null) 'Region': region,
      if (stackId != null) 'StackId': stackId,
      if (stackInstanceStatus != null)
        'StackInstanceStatus': stackInstanceStatus,
      if (stackSetId != null) 'StackSetId': stackSetId,
      if (status != null) 'Status': status.value,
      if (statusReason != null) 'StatusReason': statusReason,
    };
  }
}

/// The <code>StackEvent</code> data type.
///
/// @nodoc
class StackEvent {
  /// The unique identifier of this event.
  final String eventId;

  /// The unique ID name of the instance of the stack.
  final String stackId;

  /// The name associated with a stack.
  final String stackName;

  /// Time the status was updated.
  final DateTime timestamp;

  /// The token passed to the operation that generated this event.
  ///
  /// All events triggered by a given stack operation are assigned the same client
  /// request token, which you can use to track operations. For example, if you
  /// execute a <code>CreateStack</code> operation with the token
  /// <code>token1</code>, then all the <code>StackEvents</code> generated by that
  /// operation will have <code>ClientRequestToken</code> set as
  /// <code>token1</code>.
  ///
  /// In the console, stack operations display the client request token on the
  /// Events tab. Stack operations that are initiated from the console use the
  /// token format <i>Console-StackOperation-ID</i>, which helps you easily
  /// identify the stack operation . For example, if you create a stack using the
  /// console, each stack event would be assigned the same token in the following
  /// format:
  /// <code>Console-CreateStack-7f59c3cf-00d2-40c7-b2ff-e75db0987002</code>.
  final String? clientRequestToken;

  /// An optional field that contains information about the detailed status of the
  /// stack event.
  ///
  /// <ul>
  /// <li>
  /// <code>CONFIGURATION_COMPLETE</code> - all of the resources in the stack have
  /// reached that event. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stack-resource-configuration-complete.html">Understand
  /// CloudFormation stack creation events</a> in the <i>CloudFormation User
  /// Guide</i>.
  /// </li>
  /// </ul>
  /// <ul>
  /// <li>
  /// <code>VALIDATION_FAILED</code> - template validation failed because of
  /// invalid properties in the template. The <code>ResourceStatusReason</code>
  /// field shows what properties are defined incorrectly.
  /// </li>
  /// </ul>
  final DetailedStatus? detailedStatus;

  /// Specify the Hook failure mode for non-compliant resources in the followings
  /// ways.
  ///
  /// <ul>
  /// <li>
  /// <code>FAIL</code> Stops provisioning resources.
  /// </li>
  /// <li>
  /// <code>WARN</code> Allows provisioning to continue with a warning message.
  /// </li>
  /// </ul>
  final HookFailureMode? hookFailureMode;

  /// The unique identifier of the Hook invocation.
  final String? hookInvocationId;

  /// The specific point in the provisioning process where the Hook is invoked.
  final HookInvocationPoint? hookInvocationPoint;

  /// Provides the status of the change set Hook.
  final HookStatus? hookStatus;

  /// Provides the reason for the Hook status.
  final String? hookStatusReason;

  /// The name of the Hook.
  final String? hookType;

  /// The logical name of the resource specified in the template.
  final String? logicalResourceId;

  /// The unique identifier of the operation that generated this stack event.
  final String? operationId;

  /// The name or unique identifier associated with the physical instance of the
  /// resource.
  final String? physicalResourceId;

  /// BLOB of the properties used to create the resource.
  final String? resourceProperties;

  /// Current status of the resource.
  final ResourceStatus? resourceStatus;

  /// Success/failure message associated with the resource.
  final String? resourceStatusReason;

  /// Type of resource. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html">Amazon
  /// Web Services resource and property types reference</a> in the
  /// <i>CloudFormation User Guide</i>.
  final String? resourceType;

  StackEvent({
    required this.eventId,
    required this.stackId,
    required this.stackName,
    required this.timestamp,
    this.clientRequestToken,
    this.detailedStatus,
    this.hookFailureMode,
    this.hookInvocationId,
    this.hookInvocationPoint,
    this.hookStatus,
    this.hookStatusReason,
    this.hookType,
    this.logicalResourceId,
    this.operationId,
    this.physicalResourceId,
    this.resourceProperties,
    this.resourceStatus,
    this.resourceStatusReason,
    this.resourceType,
  });
  factory StackEvent.fromXml(_s.XmlElement elem) {
    return StackEvent(
      eventId: _s.extractXmlStringValue(elem, 'EventId')!,
      stackId: _s.extractXmlStringValue(elem, 'StackId')!,
      stackName: _s.extractXmlStringValue(elem, 'StackName')!,
      timestamp: _s.extractXmlDateTimeValue(elem, 'Timestamp')!,
      clientRequestToken: _s.extractXmlStringValue(elem, 'ClientRequestToken'),
      detailedStatus: _s
          .extractXmlStringValue(elem, 'DetailedStatus')
          ?.let(DetailedStatus.fromString),
      hookFailureMode: _s
          .extractXmlStringValue(elem, 'HookFailureMode')
          ?.let(HookFailureMode.fromString),
      hookInvocationId: _s.extractXmlStringValue(elem, 'HookInvocationId'),
      hookInvocationPoint: _s
          .extractXmlStringValue(elem, 'HookInvocationPoint')
          ?.let(HookInvocationPoint.fromString),
      hookStatus: _s
          .extractXmlStringValue(elem, 'HookStatus')
          ?.let(HookStatus.fromString),
      hookStatusReason: _s.extractXmlStringValue(elem, 'HookStatusReason'),
      hookType: _s.extractXmlStringValue(elem, 'HookType'),
      logicalResourceId: _s.extractXmlStringValue(elem, 'LogicalResourceId'),
      operationId: _s.extractXmlStringValue(elem, 'OperationId'),
      physicalResourceId: _s.extractXmlStringValue(elem, 'PhysicalResourceId'),
      resourceProperties: _s.extractXmlStringValue(elem, 'ResourceProperties'),
      resourceStatus: _s
          .extractXmlStringValue(elem, 'ResourceStatus')
          ?.let(ResourceStatus.fromString),
      resourceStatusReason:
          _s.extractXmlStringValue(elem, 'ResourceStatusReason'),
      resourceType: _s.extractXmlStringValue(elem, 'ResourceType'),
    );
  }

  Map<String, dynamic> toJson() {
    final eventId = this.eventId;
    final stackId = this.stackId;
    final stackName = this.stackName;
    final timestamp = this.timestamp;
    final clientRequestToken = this.clientRequestToken;
    final detailedStatus = this.detailedStatus;
    final hookFailureMode = this.hookFailureMode;
    final hookInvocationId = this.hookInvocationId;
    final hookInvocationPoint = this.hookInvocationPoint;
    final hookStatus = this.hookStatus;
    final hookStatusReason = this.hookStatusReason;
    final hookType = this.hookType;
    final logicalResourceId = this.logicalResourceId;
    final operationId = this.operationId;
    final physicalResourceId = this.physicalResourceId;
    final resourceProperties = this.resourceProperties;
    final resourceStatus = this.resourceStatus;
    final resourceStatusReason = this.resourceStatusReason;
    final resourceType = this.resourceType;
    return {
      'EventId': eventId,
      'StackId': stackId,
      'StackName': stackName,
      'Timestamp': iso8601ToJson(timestamp),
      if (clientRequestToken != null) 'ClientRequestToken': clientRequestToken,
      if (detailedStatus != null) 'DetailedStatus': detailedStatus.value,
      if (hookFailureMode != null) 'HookFailureMode': hookFailureMode.value,
      if (hookInvocationId != null) 'HookInvocationId': hookInvocationId,
      if (hookInvocationPoint != null)
        'HookInvocationPoint': hookInvocationPoint.value,
      if (hookStatus != null) 'HookStatus': hookStatus.value,
      if (hookStatusReason != null) 'HookStatusReason': hookStatusReason,
      if (hookType != null) 'HookType': hookType,
      if (logicalResourceId != null) 'LogicalResourceId': logicalResourceId,
      if (operationId != null) 'OperationId': operationId,
      if (physicalResourceId != null) 'PhysicalResourceId': physicalResourceId,
      if (resourceProperties != null) 'ResourceProperties': resourceProperties,
      if (resourceStatus != null) 'ResourceStatus': resourceStatus.value,
      if (resourceStatusReason != null)
        'ResourceStatusReason': resourceStatusReason,
      if (resourceType != null) 'ResourceType': resourceType,
    };
  }
}

/// @nodoc
class StackDriftDetectionStatus {
  static const detectionInProgress =
      StackDriftDetectionStatus._('DETECTION_IN_PROGRESS');
  static const detectionFailed =
      StackDriftDetectionStatus._('DETECTION_FAILED');
  static const detectionComplete =
      StackDriftDetectionStatus._('DETECTION_COMPLETE');

  final String value;

  const StackDriftDetectionStatus._(this.value);

  static const values = [
    detectionInProgress,
    detectionFailed,
    detectionComplete
  ];

  static StackDriftDetectionStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StackDriftDetectionStatus._(value));

  @override
  bool operator ==(other) =>
      other is StackDriftDetectionStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class PublisherStatus {
  static const verified = PublisherStatus._('VERIFIED');
  static const unverified = PublisherStatus._('UNVERIFIED');

  final String value;

  const PublisherStatus._(this.value);

  static const values = [verified, unverified];

  static PublisherStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PublisherStatus._(value));

  @override
  bool operator ==(other) => other is PublisherStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class OrganizationStatus {
  static const enabled = OrganizationStatus._('ENABLED');
  static const disabled = OrganizationStatus._('DISABLED');
  static const disabledPermanently =
      OrganizationStatus._('DISABLED_PERMANENTLY');

  final String value;

  const OrganizationStatus._(this.value);

  static const values = [enabled, disabled, disabledPermanently];

  static OrganizationStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => OrganizationStatus._(value));

  @override
  bool operator ==(other) =>
      other is OrganizationStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A summary of the progress of the template generation.
///
/// @nodoc
class TemplateProgress {
  /// The number of resources that failed the template generation.
  final int? resourcesFailed;

  /// The number of resources that are still pending the template generation.
  final int? resourcesPending;

  /// The number of resources that are in-process for the template generation.
  final int? resourcesProcessing;

  /// The number of resources that succeeded the template generation.
  final int? resourcesSucceeded;

  TemplateProgress({
    this.resourcesFailed,
    this.resourcesPending,
    this.resourcesProcessing,
    this.resourcesSucceeded,
  });
  factory TemplateProgress.fromXml(_s.XmlElement elem) {
    return TemplateProgress(
      resourcesFailed: _s.extractXmlIntValue(elem, 'ResourcesFailed'),
      resourcesPending: _s.extractXmlIntValue(elem, 'ResourcesPending'),
      resourcesProcessing: _s.extractXmlIntValue(elem, 'ResourcesProcessing'),
      resourcesSucceeded: _s.extractXmlIntValue(elem, 'ResourcesSucceeded'),
    );
  }

  Map<String, dynamic> toJson() {
    final resourcesFailed = this.resourcesFailed;
    final resourcesPending = this.resourcesPending;
    final resourcesProcessing = this.resourcesProcessing;
    final resourcesSucceeded = this.resourcesSucceeded;
    return {
      if (resourcesFailed != null) 'ResourcesFailed': resourcesFailed,
      if (resourcesPending != null) 'ResourcesPending': resourcesPending,
      if (resourcesProcessing != null)
        'ResourcesProcessing': resourcesProcessing,
      if (resourcesSucceeded != null) 'ResourcesSucceeded': resourcesSucceeded,
    };
  }
}

/// Details about a resource in a generated template
///
/// @nodoc
class ResourceDetail {
  /// The logical id for this resource in the final generated template.
  final String? logicalResourceId;

  /// A list of up to 256 key-value pairs that identifies the resource in the
  /// generated template. The key is the name of one of the primary identifiers
  /// for the resource. (Primary identifiers are specified in the
  /// <code>primaryIdentifier</code> list in the resource schema.) The value is
  /// the value of that primary identifier. For example, for a
  /// <code>AWS::DynamoDB::Table</code> resource, the primary identifiers is
  /// <code>TableName</code> so the key-value pair could be <code>"TableName":
  /// "MyDDBTable"</code>. For more information, see <a
  /// href="https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-schema.html#schema-properties-primaryidentifier">primaryIdentifier</a>
  /// in the <i>CloudFormation Command Line Interface (CLI) User Guide</i>.
  final Map<String, String>? resourceIdentifier;

  /// Status of the processing of a resource in a generated template.
  /// <dl> <dt> InProgress </dt> <dd>
  /// The resource processing is still in progress.
  /// </dd> <dt> Complete </dt> <dd>
  /// The resource processing is complete.
  /// </dd> <dt> Pending </dt> <dd>
  /// The resource processing is pending.
  /// </dd> <dt> Failed </dt> <dd>
  /// The resource processing has failed.
  /// </dd> </dl>
  final GeneratedTemplateResourceStatus? resourceStatus;

  /// The reason for the resource detail, providing more information if a failure
  /// happened.
  final String? resourceStatusReason;

  /// The type of the resource, such as <code>AWS::DynamoDB::Table</code>. For the
  /// list of supported resources, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html">Resource
  /// type support for imports and drift detection</a> In the <i>CloudFormation
  /// User Guide</i>
  final String? resourceType;

  /// The warnings generated for this resource.
  final List<WarningDetail>? warnings;

  ResourceDetail({
    this.logicalResourceId,
    this.resourceIdentifier,
    this.resourceStatus,
    this.resourceStatusReason,
    this.resourceType,
    this.warnings,
  });
  factory ResourceDetail.fromXml(_s.XmlElement elem) {
    return ResourceDetail(
      logicalResourceId: _s.extractXmlStringValue(elem, 'LogicalResourceId'),
      resourceIdentifier: Map.fromEntries(
        elem.getElement('ResourceIdentifier')?.findElements('entry').map(
                  (c) => MapEntry(
                    _s.extractXmlStringValue(c, 'key')!,
                    _s.extractXmlStringValue(c, 'value')!,
                  ),
                ) ??
            {},
      ),
      resourceStatus: _s
          .extractXmlStringValue(elem, 'ResourceStatus')
          ?.let(GeneratedTemplateResourceStatus.fromString),
      resourceStatusReason:
          _s.extractXmlStringValue(elem, 'ResourceStatusReason'),
      resourceType: _s.extractXmlStringValue(elem, 'ResourceType'),
      warnings: _s.extractXmlChild(elem, 'Warnings')?.let((elem) =>
          elem.findElements('member').map(WarningDetail.fromXml).toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final logicalResourceId = this.logicalResourceId;
    final resourceIdentifier = this.resourceIdentifier;
    final resourceStatus = this.resourceStatus;
    final resourceStatusReason = this.resourceStatusReason;
    final resourceType = this.resourceType;
    final warnings = this.warnings;
    return {
      if (logicalResourceId != null) 'LogicalResourceId': logicalResourceId,
      if (resourceIdentifier != null) 'ResourceIdentifier': resourceIdentifier,
      if (resourceStatus != null) 'ResourceStatus': resourceStatus.value,
      if (resourceStatusReason != null)
        'ResourceStatusReason': resourceStatusReason,
      if (resourceType != null) 'ResourceType': resourceType,
      if (warnings != null) 'Warnings': warnings,
    };
  }
}

/// @nodoc
class GeneratedTemplateResourceStatus {
  static const pending = GeneratedTemplateResourceStatus._('PENDING');
  static const inProgress = GeneratedTemplateResourceStatus._('IN_PROGRESS');
  static const failed = GeneratedTemplateResourceStatus._('FAILED');
  static const complete = GeneratedTemplateResourceStatus._('COMPLETE');

  final String value;

  const GeneratedTemplateResourceStatus._(this.value);

  static const values = [pending, inProgress, failed, complete];

  static GeneratedTemplateResourceStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => GeneratedTemplateResourceStatus._(value));

  @override
  bool operator ==(other) =>
      other is GeneratedTemplateResourceStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The warnings generated for a specific resource for this generated template.
///
/// @nodoc
class WarningDetail {
  /// The properties of the resource that are impacted by this warning.
  final List<WarningProperty>? properties;

  /// The type of this warning. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/generate-IaC-write-only-properties.html">Resolve
  /// write-only properties</a> in the <i>CloudFormation User Guide</i>.
  ///
  /// <ul>
  /// <li>
  /// <code>MUTUALLY_EXCLUSIVE_PROPERTIES</code> - The resource requires
  /// mutually-exclusive write-only properties. The IaC generator selects one set
  /// of mutually exclusive properties and converts the included properties into
  /// parameters. The parameter names have a suffix <code>OneOf</code> and the
  /// parameter descriptions indicate that the corresponding property can be
  /// replaced with other exclusive properties.
  /// </li>
  /// <li>
  /// <code>UNSUPPORTED_PROPERTIES</code> - Unsupported properties are present in
  /// the resource. One example of unsupported properties would be a required
  /// write-only property that is an array, because a parameter cannot be an
  /// array. Another example is an optional write-only property.
  /// </li>
  /// <li>
  /// <code>MUTUALLY_EXCLUSIVE_TYPES</code> - One or more required write-only
  /// properties are found in the resource, and the type of that property can be
  /// any of several types.
  /// </li>
  /// </ul> <note>
  /// Currently the resource and property reference documentation does not
  /// indicate if a property uses a type of <code>oneOf</code> or
  /// <code>anyOf</code>. You need to look at the resource provider schema.
  /// </note>
  final WarningType? type;

  WarningDetail({
    this.properties,
    this.type,
  });
  factory WarningDetail.fromXml(_s.XmlElement elem) {
    return WarningDetail(
      properties: _s.extractXmlChild(elem, 'Properties')?.let((elem) =>
          elem.findElements('member').map(WarningProperty.fromXml).toList()),
      type: _s.extractXmlStringValue(elem, 'Type')?.let(WarningType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final properties = this.properties;
    final type = this.type;
    return {
      if (properties != null) 'Properties': properties,
      if (type != null) 'Type': type.value,
    };
  }
}

/// @nodoc
class WarningType {
  static const mutuallyExclusiveProperties =
      WarningType._('MUTUALLY_EXCLUSIVE_PROPERTIES');
  static const unsupportedProperties = WarningType._('UNSUPPORTED_PROPERTIES');
  static const mutuallyExclusiveTypes =
      WarningType._('MUTUALLY_EXCLUSIVE_TYPES');
  static const excludedProperties = WarningType._('EXCLUDED_PROPERTIES');
  static const excludedResources = WarningType._('EXCLUDED_RESOURCES');

  final String value;

  const WarningType._(this.value);

  static const values = [
    mutuallyExclusiveProperties,
    unsupportedProperties,
    mutuallyExclusiveTypes,
    excludedProperties,
    excludedResources
  ];

  static WarningType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => WarningType._(value));

  @override
  bool operator ==(other) => other is WarningType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A specific property that is impacted by a warning.
///
/// @nodoc
class WarningProperty {
  /// The description of the property from the resource provider schema.
  final String? description;

  /// The path of the property. For example, if this is for the
  /// <code>S3Bucket</code> member of the <code>Code</code> property, the property
  /// path would be <code>Code/S3Bucket</code>.
  final String? propertyPath;

  /// If <code>true</code>, the specified property is required.
  final bool? required;

  WarningProperty({
    this.description,
    this.propertyPath,
    this.required,
  });
  factory WarningProperty.fromXml(_s.XmlElement elem) {
    return WarningProperty(
      description: _s.extractXmlStringValue(elem, 'Description'),
      propertyPath: _s.extractXmlStringValue(elem, 'PropertyPath'),
      required: _s.extractXmlBoolValue(elem, 'Required'),
    );
  }

  Map<String, dynamic> toJson() {
    final description = this.description;
    final propertyPath = this.propertyPath;
    final required = this.required;
    return {
      if (description != null) 'Description': description,
      if (propertyPath != null) 'PropertyPath': propertyPath,
      if (required != null) 'Required': required,
    };
  }
}

/// Contains detailed information about an event that occurred during a
/// CloudFormation operation.
///
/// @nodoc
class OperationEvent {
  /// A unique identifier for the request that initiated this operation.
  final String? clientRequestToken;

  /// Additional status information about the operation.
  final DetailedStatus? detailedStatus;

  /// The time when the event ended.
  final DateTime? endTime;

  /// A unique identifier for this event.
  final String? eventId;

  /// The type of event.
  final EventType? eventType;

  /// Specifies how Hook failures are handled.
  final HookFailureMode? hookFailureMode;

  /// The point in the operation lifecycle when the Hook was invoked.
  final HookInvocationPoint? hookInvocationPoint;

  /// The status of the Hook invocation.
  final HookStatus? hookStatus;

  /// Additional information about the Hook status.
  final String? hookStatusReason;

  /// The type name of the Hook that was invoked.
  final String? hookType;

  /// The logical name of the resource as specified in the template.
  final String? logicalResourceId;

  /// The unique identifier of the operation this event belongs to.
  final String? operationId;

  /// The current status of the operation.
  final BeaconStackOperationStatus? operationStatus;

  /// The type of operation.
  final OperationType? operationType;

  /// The name or unique identifier that corresponds to a physical instance ID of
  /// a resource.
  final String? physicalResourceId;

  /// The properties used to create the resource.
  final String? resourceProperties;

  /// Current status of the resource.
  final ResourceStatus? resourceStatus;

  /// Success or failure message associated with the resource.
  final String? resourceStatusReason;

  /// Type of resource.
  final String? resourceType;

  /// The unique ID name of the instance of the stack.
  final String? stackId;

  /// The time when the event started.
  final DateTime? startTime;

  /// Time the status was updated.
  final DateTime? timestamp;

  /// Specifies how validation failures are handled.
  final HookFailureMode? validationFailureMode;

  /// The name of the validation that was performed.
  final String? validationName;

  /// The path within the resource where the validation was applied.
  final String? validationPath;

  /// The status of the validation.
  final ValidationStatus? validationStatus;

  /// Additional information about the validation status.
  final String? validationStatusReason;

  OperationEvent({
    this.clientRequestToken,
    this.detailedStatus,
    this.endTime,
    this.eventId,
    this.eventType,
    this.hookFailureMode,
    this.hookInvocationPoint,
    this.hookStatus,
    this.hookStatusReason,
    this.hookType,
    this.logicalResourceId,
    this.operationId,
    this.operationStatus,
    this.operationType,
    this.physicalResourceId,
    this.resourceProperties,
    this.resourceStatus,
    this.resourceStatusReason,
    this.resourceType,
    this.stackId,
    this.startTime,
    this.timestamp,
    this.validationFailureMode,
    this.validationName,
    this.validationPath,
    this.validationStatus,
    this.validationStatusReason,
  });
  factory OperationEvent.fromXml(_s.XmlElement elem) {
    return OperationEvent(
      clientRequestToken: _s.extractXmlStringValue(elem, 'ClientRequestToken'),
      detailedStatus: _s
          .extractXmlStringValue(elem, 'DetailedStatus')
          ?.let(DetailedStatus.fromString),
      endTime: _s.extractXmlDateTimeValue(elem, 'EndTime'),
      eventId: _s.extractXmlStringValue(elem, 'EventId'),
      eventType: _s
          .extractXmlStringValue(elem, 'EventType')
          ?.let(EventType.fromString),
      hookFailureMode: _s
          .extractXmlStringValue(elem, 'HookFailureMode')
          ?.let(HookFailureMode.fromString),
      hookInvocationPoint: _s
          .extractXmlStringValue(elem, 'HookInvocationPoint')
          ?.let(HookInvocationPoint.fromString),
      hookStatus: _s
          .extractXmlStringValue(elem, 'HookStatus')
          ?.let(HookStatus.fromString),
      hookStatusReason: _s.extractXmlStringValue(elem, 'HookStatusReason'),
      hookType: _s.extractXmlStringValue(elem, 'HookType'),
      logicalResourceId: _s.extractXmlStringValue(elem, 'LogicalResourceId'),
      operationId: _s.extractXmlStringValue(elem, 'OperationId'),
      operationStatus: _s
          .extractXmlStringValue(elem, 'OperationStatus')
          ?.let(BeaconStackOperationStatus.fromString),
      operationType: _s
          .extractXmlStringValue(elem, 'OperationType')
          ?.let(OperationType.fromString),
      physicalResourceId: _s.extractXmlStringValue(elem, 'PhysicalResourceId'),
      resourceProperties: _s.extractXmlStringValue(elem, 'ResourceProperties'),
      resourceStatus: _s
          .extractXmlStringValue(elem, 'ResourceStatus')
          ?.let(ResourceStatus.fromString),
      resourceStatusReason:
          _s.extractXmlStringValue(elem, 'ResourceStatusReason'),
      resourceType: _s.extractXmlStringValue(elem, 'ResourceType'),
      stackId: _s.extractXmlStringValue(elem, 'StackId'),
      startTime: _s.extractXmlDateTimeValue(elem, 'StartTime'),
      timestamp: _s.extractXmlDateTimeValue(elem, 'Timestamp'),
      validationFailureMode: _s
          .extractXmlStringValue(elem, 'ValidationFailureMode')
          ?.let(HookFailureMode.fromString),
      validationName: _s.extractXmlStringValue(elem, 'ValidationName'),
      validationPath: _s.extractXmlStringValue(elem, 'ValidationPath'),
      validationStatus: _s
          .extractXmlStringValue(elem, 'ValidationStatus')
          ?.let(ValidationStatus.fromString),
      validationStatusReason:
          _s.extractXmlStringValue(elem, 'ValidationStatusReason'),
    );
  }

  Map<String, dynamic> toJson() {
    final clientRequestToken = this.clientRequestToken;
    final detailedStatus = this.detailedStatus;
    final endTime = this.endTime;
    final eventId = this.eventId;
    final eventType = this.eventType;
    final hookFailureMode = this.hookFailureMode;
    final hookInvocationPoint = this.hookInvocationPoint;
    final hookStatus = this.hookStatus;
    final hookStatusReason = this.hookStatusReason;
    final hookType = this.hookType;
    final logicalResourceId = this.logicalResourceId;
    final operationId = this.operationId;
    final operationStatus = this.operationStatus;
    final operationType = this.operationType;
    final physicalResourceId = this.physicalResourceId;
    final resourceProperties = this.resourceProperties;
    final resourceStatus = this.resourceStatus;
    final resourceStatusReason = this.resourceStatusReason;
    final resourceType = this.resourceType;
    final stackId = this.stackId;
    final startTime = this.startTime;
    final timestamp = this.timestamp;
    final validationFailureMode = this.validationFailureMode;
    final validationName = this.validationName;
    final validationPath = this.validationPath;
    final validationStatus = this.validationStatus;
    final validationStatusReason = this.validationStatusReason;
    return {
      if (clientRequestToken != null) 'ClientRequestToken': clientRequestToken,
      if (detailedStatus != null) 'DetailedStatus': detailedStatus.value,
      if (endTime != null) 'EndTime': iso8601ToJson(endTime),
      if (eventId != null) 'EventId': eventId,
      if (eventType != null) 'EventType': eventType.value,
      if (hookFailureMode != null) 'HookFailureMode': hookFailureMode.value,
      if (hookInvocationPoint != null)
        'HookInvocationPoint': hookInvocationPoint.value,
      if (hookStatus != null) 'HookStatus': hookStatus.value,
      if (hookStatusReason != null) 'HookStatusReason': hookStatusReason,
      if (hookType != null) 'HookType': hookType,
      if (logicalResourceId != null) 'LogicalResourceId': logicalResourceId,
      if (operationId != null) 'OperationId': operationId,
      if (operationStatus != null) 'OperationStatus': operationStatus.value,
      if (operationType != null) 'OperationType': operationType.value,
      if (physicalResourceId != null) 'PhysicalResourceId': physicalResourceId,
      if (resourceProperties != null) 'ResourceProperties': resourceProperties,
      if (resourceStatus != null) 'ResourceStatus': resourceStatus.value,
      if (resourceStatusReason != null)
        'ResourceStatusReason': resourceStatusReason,
      if (resourceType != null) 'ResourceType': resourceType,
      if (stackId != null) 'StackId': stackId,
      if (startTime != null) 'StartTime': iso8601ToJson(startTime),
      if (timestamp != null) 'Timestamp': iso8601ToJson(timestamp),
      if (validationFailureMode != null)
        'ValidationFailureMode': validationFailureMode.value,
      if (validationName != null) 'ValidationName': validationName,
      if (validationPath != null) 'ValidationPath': validationPath,
      if (validationStatus != null) 'ValidationStatus': validationStatus.value,
      if (validationStatusReason != null)
        'ValidationStatusReason': validationStatusReason,
    };
  }
}

/// @nodoc
class BeaconStackOperationStatus {
  static const inProgress = BeaconStackOperationStatus._('IN_PROGRESS');
  static const succeeded = BeaconStackOperationStatus._('SUCCEEDED');
  static const failed = BeaconStackOperationStatus._('FAILED');

  final String value;

  const BeaconStackOperationStatus._(this.value);

  static const values = [inProgress, succeeded, failed];

  static BeaconStackOperationStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => BeaconStackOperationStatus._(value));

  @override
  bool operator ==(other) =>
      other is BeaconStackOperationStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class EventType {
  static const stackEvent = EventType._('STACK_EVENT');
  static const progressEvent = EventType._('PROGRESS_EVENT');
  static const validationError = EventType._('VALIDATION_ERROR');
  static const provisioningError = EventType._('PROVISIONING_ERROR');
  static const hookInvocationError = EventType._('HOOK_INVOCATION_ERROR');

  final String value;

  const EventType._(this.value);

  static const values = [
    stackEvent,
    progressEvent,
    validationError,
    provisioningError,
    hookInvocationError
  ];

  static EventType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => EventType._(value));

  @override
  bool operator ==(other) => other is EventType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ValidationStatus {
  static const failed = ValidationStatus._('FAILED');
  static const skipped = ValidationStatus._('SKIPPED');

  final String value;

  const ValidationStatus._(this.value);

  static const values = [failed, skipped];

  static ValidationStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ValidationStatus._(value));

  @override
  bool operator ==(other) => other is ValidationStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Event filter allows you to focus on specific events in an operation.
///
/// @nodoc
class EventFilter {
  /// When set to true, only returns failed events within the operation. This
  /// helps quickly identify root causes for a failed operation.
  final bool? failedEvents;

  EventFilter({
    this.failedEvents,
  });

  Map<String, dynamic> toJson() {
    final failedEvents = this.failedEvents;
    return {
      if (failedEvents != null) 'FailedEvents': failedEvents,
    };
  }

  Map<String, String> toQueryMap() {
    final failedEvents = this.failedEvents;
    return {
      if (failedEvents != null) 'FailedEvents': failedEvents.toString(),
    };
  }
}

/// @nodoc
class ChangeSetHooksStatus {
  static const planning = ChangeSetHooksStatus._('PLANNING');
  static const planned = ChangeSetHooksStatus._('PLANNED');
  static const unavailable = ChangeSetHooksStatus._('UNAVAILABLE');

  final String value;

  const ChangeSetHooksStatus._(this.value);

  static const values = [planning, planned, unavailable];

  static ChangeSetHooksStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ChangeSetHooksStatus._(value));

  @override
  bool operator ==(other) =>
      other is ChangeSetHooksStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Specifies the resource, the Hook, and the Hook version to be invoked.
///
/// @nodoc
class ChangeSetHook {
  /// Specify the Hook failure mode for non-compliant resources in the followings
  /// ways.
  ///
  /// <ul>
  /// <li>
  /// <code>FAIL</code> Stops provisioning resources.
  /// </li>
  /// <li>
  /// <code>WARN</code> Allows provisioning to continue with a warning message.
  /// </li>
  /// </ul>
  final HookFailureMode? failureMode;

  /// The specific point in the provisioning process where the Hook is invoked.
  final HookInvocationPoint? invocationPoint;

  /// Specifies details about the target that the Hook will run against.
  final ChangeSetHookTargetDetails? targetDetails;

  /// The version ID of the type configuration.
  final String? typeConfigurationVersionId;

  /// The unique name for your Hook. Specifies a three-part namespace for your
  /// Hook, with a recommended pattern of
  /// <code>Organization::Service::Hook</code>.
  /// <note>
  /// The following organization namespaces are reserved and can't be used in your
  /// Hook type names:
  ///
  /// <ul>
  /// <li>
  /// <code>Alexa</code>
  /// </li>
  /// <li>
  /// <code>AMZN</code>
  /// </li>
  /// <li>
  /// <code>Amazon</code>
  /// </li>
  /// <li>
  /// <code>ASK</code>
  /// </li>
  /// <li>
  /// <code>AWS</code>
  /// </li>
  /// <li>
  /// <code>Custom</code>
  /// </li>
  /// <li>
  /// <code>Dev</code>
  /// </li>
  /// </ul> </note>
  final String? typeName;

  /// The version ID of the type specified.
  final String? typeVersionId;

  ChangeSetHook({
    this.failureMode,
    this.invocationPoint,
    this.targetDetails,
    this.typeConfigurationVersionId,
    this.typeName,
    this.typeVersionId,
  });
  factory ChangeSetHook.fromXml(_s.XmlElement elem) {
    return ChangeSetHook(
      failureMode: _s
          .extractXmlStringValue(elem, 'FailureMode')
          ?.let(HookFailureMode.fromString),
      invocationPoint: _s
          .extractXmlStringValue(elem, 'InvocationPoint')
          ?.let(HookInvocationPoint.fromString),
      targetDetails: _s
          .extractXmlChild(elem, 'TargetDetails')
          ?.let(ChangeSetHookTargetDetails.fromXml),
      typeConfigurationVersionId:
          _s.extractXmlStringValue(elem, 'TypeConfigurationVersionId'),
      typeName: _s.extractXmlStringValue(elem, 'TypeName'),
      typeVersionId: _s.extractXmlStringValue(elem, 'TypeVersionId'),
    );
  }

  Map<String, dynamic> toJson() {
    final failureMode = this.failureMode;
    final invocationPoint = this.invocationPoint;
    final targetDetails = this.targetDetails;
    final typeConfigurationVersionId = this.typeConfigurationVersionId;
    final typeName = this.typeName;
    final typeVersionId = this.typeVersionId;
    return {
      if (failureMode != null) 'FailureMode': failureMode.value,
      if (invocationPoint != null) 'InvocationPoint': invocationPoint.value,
      if (targetDetails != null) 'TargetDetails': targetDetails,
      if (typeConfigurationVersionId != null)
        'TypeConfigurationVersionId': typeConfigurationVersionId,
      if (typeName != null) 'TypeName': typeName,
      if (typeVersionId != null) 'TypeVersionId': typeVersionId,
    };
  }
}

/// Specifies target details for an activated Hook.
///
/// @nodoc
class ChangeSetHookTargetDetails {
  /// Required if <code>TargetType</code> is <code>RESOURCE</code>.
  final ChangeSetHookResourceTargetDetails? resourceTargetDetails;

  /// The Hook target type.
  final HookTargetType? targetType;

  ChangeSetHookTargetDetails({
    this.resourceTargetDetails,
    this.targetType,
  });
  factory ChangeSetHookTargetDetails.fromXml(_s.XmlElement elem) {
    return ChangeSetHookTargetDetails(
      resourceTargetDetails: _s
          .extractXmlChild(elem, 'ResourceTargetDetails')
          ?.let(ChangeSetHookResourceTargetDetails.fromXml),
      targetType: _s
          .extractXmlStringValue(elem, 'TargetType')
          ?.let(HookTargetType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final resourceTargetDetails = this.resourceTargetDetails;
    final targetType = this.targetType;
    return {
      if (resourceTargetDetails != null)
        'ResourceTargetDetails': resourceTargetDetails,
      if (targetType != null) 'TargetType': targetType.value,
    };
  }
}

/// Specifies <code>RESOURCE</code> type target details for activated Hooks.
///
/// @nodoc
class ChangeSetHookResourceTargetDetails {
  /// The resource's logical ID, which is defined in the stack's template.
  final String? logicalResourceId;

  /// Specifies the action of the resource.
  final ChangeAction? resourceAction;

  /// The type of CloudFormation resource, such as <code>AWS::S3::Bucket</code>.
  final String? resourceType;

  ChangeSetHookResourceTargetDetails({
    this.logicalResourceId,
    this.resourceAction,
    this.resourceType,
  });
  factory ChangeSetHookResourceTargetDetails.fromXml(_s.XmlElement elem) {
    return ChangeSetHookResourceTargetDetails(
      logicalResourceId: _s.extractXmlStringValue(elem, 'LogicalResourceId'),
      resourceAction: _s
          .extractXmlStringValue(elem, 'ResourceAction')
          ?.let(ChangeAction.fromString),
      resourceType: _s.extractXmlStringValue(elem, 'ResourceType'),
    );
  }

  Map<String, dynamic> toJson() {
    final logicalResourceId = this.logicalResourceId;
    final resourceAction = this.resourceAction;
    final resourceType = this.resourceType;
    return {
      if (logicalResourceId != null) 'LogicalResourceId': logicalResourceId,
      if (resourceAction != null) 'ResourceAction': resourceAction.value,
      if (resourceType != null) 'ResourceType': resourceType,
    };
  }
}

/// @nodoc
class ChangeAction {
  static const add = ChangeAction._('Add');
  static const modify = ChangeAction._('Modify');
  static const remove = ChangeAction._('Remove');
  static const import = ChangeAction._('Import');
  static const $dynamic = ChangeAction._('Dynamic');
  static const syncWithActual = ChangeAction._('SyncWithActual');

  final String value;

  const ChangeAction._(this.value);

  static const values = [add, modify, remove, import, $dynamic, syncWithActual];

  static ChangeAction fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ChangeAction._(value));

  @override
  bool operator ==(other) => other is ChangeAction && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class OnStackFailure {
  static const doNothing = OnStackFailure._('DO_NOTHING');
  static const rollback = OnStackFailure._('ROLLBACK');
  static const delete = OnStackFailure._('DELETE');

  final String value;

  const OnStackFailure._(this.value);

  static const values = [doNothing, rollback, delete];

  static OnStackFailure fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => OnStackFailure._(value));

  @override
  bool operator ==(other) => other is OnStackFailure && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class DeploymentMode {
  static const revertDrift = DeploymentMode._('REVERT_DRIFT');

  final String value;

  const DeploymentMode._(this.value);

  static const values = [revertDrift];

  static DeploymentMode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DeploymentMode._(value));

  @override
  bool operator ==(other) => other is DeploymentMode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The <code>Change</code> structure describes the changes CloudFormation will
/// perform if you execute the change set.
///
/// @nodoc
class Change {
  /// Is either <code>null</code>, if no Hooks invoke for the resource, or
  /// contains the number of Hooks that will invoke for the resource.
  final int? hookInvocationCount;

  /// A <code>ResourceChange</code> structure that describes the resource and
  /// action that CloudFormation will perform.
  final ResourceChange? resourceChange;

  /// The type of entity that CloudFormation changes.
  ///
  /// <ul>
  /// <li>
  /// <code>Resource</code> This change is for a resource.
  /// </li>
  /// </ul>
  final ChangeType? type;

  Change({
    this.hookInvocationCount,
    this.resourceChange,
    this.type,
  });
  factory Change.fromXml(_s.XmlElement elem) {
    return Change(
      hookInvocationCount: _s.extractXmlIntValue(elem, 'HookInvocationCount'),
      resourceChange: _s
          .extractXmlChild(elem, 'ResourceChange')
          ?.let(ResourceChange.fromXml),
      type: _s.extractXmlStringValue(elem, 'Type')?.let(ChangeType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final hookInvocationCount = this.hookInvocationCount;
    final resourceChange = this.resourceChange;
    final type = this.type;
    return {
      if (hookInvocationCount != null)
        'HookInvocationCount': hookInvocationCount,
      if (resourceChange != null) 'ResourceChange': resourceChange,
      if (type != null) 'Type': type.value,
    };
  }
}

/// @nodoc
class ChangeType {
  static const resource = ChangeType._('Resource');

  final String value;

  const ChangeType._(this.value);

  static const values = [resource];

  static ChangeType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ChangeType._(value));

  @override
  bool operator ==(other) => other is ChangeType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The <code>ResourceChange</code> structure describes the resource and the
/// action that CloudFormation will perform on it if you execute this change
/// set.
///
/// @nodoc
class ResourceChange {
  /// The action that CloudFormation takes on the resource, such as
  /// <code>Add</code> (adds a new resource), <code>Modify</code> (changes a
  /// resource), <code>Remove</code> (deletes a resource), <code>Import</code>
  /// (imports a resource), <code>Dynamic</code> (exact action for the resource
  /// can't be determined), or <code>SyncWithActual</code> (resource will not be
  /// changed, only CloudFormation metadata will change).
  final ChangeAction? action;

  /// An encoded JSON string that contains the context of the resource after the
  /// change is executed.
  final String? afterContext;

  /// An encoded JSON string that contains the context of the resource before the
  /// change is executed.
  final String? beforeContext;

  /// The change set ID of the nested change set.
  final String? changeSetId;

  /// For the <code>Modify</code> action, a list of
  /// <code>ResourceChangeDetail</code> structures that describes the changes that
  /// CloudFormation will make to the resource.
  final List<ResourceChangeDetail>? details;

  /// The resource's logical ID, which is defined in the stack's template.
  final String? logicalResourceId;

  /// Contains information about the module from which the resource was created,
  /// if the resource was created from a module included in the stack template.
  final ModuleInfo? moduleInfo;

  /// The resource's physical ID (resource name). Resources that you are adding
  /// don't have physical IDs because they haven't been created.
  final String? physicalResourceId;

  /// The action that will be taken on the physical resource when the change set
  /// is executed.
  ///
  /// <ul>
  /// <li>
  /// <code>Delete</code> The resource will be deleted.
  /// </li>
  /// <li>
  /// <code>Retain</code> The resource will be retained.
  /// </li>
  /// <li>
  /// <code>Snapshot</code> The resource will have a snapshot taken.
  /// </li>
  /// <li>
  /// <code>ReplaceAndDelete</code> The resource will be replaced and then
  /// deleted.
  /// </li>
  /// <li>
  /// <code>ReplaceAndRetain</code> The resource will be replaced and then
  /// retained.
  /// </li>
  /// <li>
  /// <code>ReplaceAndSnapshot</code> The resource will be replaced and then have
  /// a snapshot taken.
  /// </li>
  /// </ul>
  final PolicyAction? policyAction;

  /// Information about the resource's state from the previous CloudFormation
  /// deployment.
  final String? previousDeploymentContext;

  /// For the <code>Modify</code> action, indicates whether CloudFormation will
  /// replace the resource by creating a new one and deleting the old one. This
  /// value depends on the value of the <code>RequiresRecreation</code> property
  /// in the <code>ResourceTargetDefinition</code> structure. For example, if the
  /// <code>RequiresRecreation</code> field is <code>Always</code> and the
  /// <code>Evaluation</code> field is <code>Static</code>,
  /// <code>Replacement</code> is <code>True</code>. If the
  /// <code>RequiresRecreation</code> field is <code>Always</code> and the
  /// <code>Evaluation</code> field is <code>Dynamic</code>,
  /// <code>Replacement</code> is <code>Conditional</code>.
  ///
  /// If you have multiple changes with different <code>RequiresRecreation</code>
  /// values, the <code>Replacement</code> value depends on the change with the
  /// most impact. A <code>RequiresRecreation</code> value of <code>Always</code>
  /// has the most impact, followed by <code>Conditional</code>, and then
  /// <code>Never</code>.
  final Replacement? replacement;

  /// List of resource attributes for which drift was ignored.
  final List<ResourceDriftIgnoredAttribute>? resourceDriftIgnoredAttributes;

  /// The drift status of the resource. Valid values:
  ///
  /// <ul>
  /// <li>
  /// <code>IN_SYNC</code> – The resource matches its template definition.
  /// </li>
  /// <li>
  /// <code>MODIFIED</code> – Resource properties were modified outside
  /// CloudFormation.
  /// </li>
  /// <li>
  /// <code>DELETED</code> – The resource was deleted outside CloudFormation.
  /// </li>
  /// <li>
  /// <code>NOT_CHECKED</code> – CloudFormation doesn’t currently return this
  /// value.
  /// </li>
  /// <li>
  /// <code>UNKNOWN</code> – Drift status could not be determined.
  /// </li>
  /// <li>
  /// <code>UNSUPPORTED</code> – Resource type does not support actual state
  /// comparison.
  /// </li>
  /// </ul>
  /// Only present for drift-aware change sets.
  final StackResourceDriftStatus? resourceDriftStatus;

  /// The type of CloudFormation resource, such as <code>AWS::S3::Bucket</code>.
  final String? resourceType;

  /// For the <code>Modify</code> action, indicates which resource attribute is
  /// triggering this update, such as a change in the resource attribute's
  /// <code>Metadata</code>, <code>Properties</code>, or <code>Tags</code>.
  final List<ResourceAttribute>? scope;

  ResourceChange({
    this.action,
    this.afterContext,
    this.beforeContext,
    this.changeSetId,
    this.details,
    this.logicalResourceId,
    this.moduleInfo,
    this.physicalResourceId,
    this.policyAction,
    this.previousDeploymentContext,
    this.replacement,
    this.resourceDriftIgnoredAttributes,
    this.resourceDriftStatus,
    this.resourceType,
    this.scope,
  });
  factory ResourceChange.fromXml(_s.XmlElement elem) {
    return ResourceChange(
      action: _s
          .extractXmlStringValue(elem, 'Action')
          ?.let(ChangeAction.fromString),
      afterContext: _s.extractXmlStringValue(elem, 'AfterContext'),
      beforeContext: _s.extractXmlStringValue(elem, 'BeforeContext'),
      changeSetId: _s.extractXmlStringValue(elem, 'ChangeSetId'),
      details: _s.extractXmlChild(elem, 'Details')?.let((elem) => elem
          .findElements('member')
          .map(ResourceChangeDetail.fromXml)
          .toList()),
      logicalResourceId: _s.extractXmlStringValue(elem, 'LogicalResourceId'),
      moduleInfo:
          _s.extractXmlChild(elem, 'ModuleInfo')?.let(ModuleInfo.fromXml),
      physicalResourceId: _s.extractXmlStringValue(elem, 'PhysicalResourceId'),
      policyAction: _s
          .extractXmlStringValue(elem, 'PolicyAction')
          ?.let(PolicyAction.fromString),
      previousDeploymentContext:
          _s.extractXmlStringValue(elem, 'PreviousDeploymentContext'),
      replacement: _s
          .extractXmlStringValue(elem, 'Replacement')
          ?.let(Replacement.fromString),
      resourceDriftIgnoredAttributes: _s
          .extractXmlChild(elem, 'ResourceDriftIgnoredAttributes')
          ?.let((elem) => elem
              .findElements('member')
              .map(ResourceDriftIgnoredAttribute.fromXml)
              .toList()),
      resourceDriftStatus: _s
          .extractXmlStringValue(elem, 'ResourceDriftStatus')
          ?.let(StackResourceDriftStatus.fromString),
      resourceType: _s.extractXmlStringValue(elem, 'ResourceType'),
      scope: _s.extractXmlChild(elem, 'Scope')?.let((elem) => _s
          .extractXmlStringListValues(elem, 'member')
          .map(ResourceAttribute.fromString)
          .toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final action = this.action;
    final afterContext = this.afterContext;
    final beforeContext = this.beforeContext;
    final changeSetId = this.changeSetId;
    final details = this.details;
    final logicalResourceId = this.logicalResourceId;
    final moduleInfo = this.moduleInfo;
    final physicalResourceId = this.physicalResourceId;
    final policyAction = this.policyAction;
    final previousDeploymentContext = this.previousDeploymentContext;
    final replacement = this.replacement;
    final resourceDriftIgnoredAttributes = this.resourceDriftIgnoredAttributes;
    final resourceDriftStatus = this.resourceDriftStatus;
    final resourceType = this.resourceType;
    final scope = this.scope;
    return {
      if (action != null) 'Action': action.value,
      if (afterContext != null) 'AfterContext': afterContext,
      if (beforeContext != null) 'BeforeContext': beforeContext,
      if (changeSetId != null) 'ChangeSetId': changeSetId,
      if (details != null) 'Details': details,
      if (logicalResourceId != null) 'LogicalResourceId': logicalResourceId,
      if (moduleInfo != null) 'ModuleInfo': moduleInfo,
      if (physicalResourceId != null) 'PhysicalResourceId': physicalResourceId,
      if (policyAction != null) 'PolicyAction': policyAction.value,
      if (previousDeploymentContext != null)
        'PreviousDeploymentContext': previousDeploymentContext,
      if (replacement != null) 'Replacement': replacement.value,
      if (resourceDriftIgnoredAttributes != null)
        'ResourceDriftIgnoredAttributes': resourceDriftIgnoredAttributes,
      if (resourceDriftStatus != null)
        'ResourceDriftStatus': resourceDriftStatus.value,
      if (resourceType != null) 'ResourceType': resourceType,
      if (scope != null) 'Scope': scope.map((e) => e.value).toList(),
    };
  }
}

/// @nodoc
class PolicyAction {
  static const delete = PolicyAction._('Delete');
  static const retain = PolicyAction._('Retain');
  static const snapshot = PolicyAction._('Snapshot');
  static const replaceAndDelete = PolicyAction._('ReplaceAndDelete');
  static const replaceAndRetain = PolicyAction._('ReplaceAndRetain');
  static const replaceAndSnapshot = PolicyAction._('ReplaceAndSnapshot');

  final String value;

  const PolicyAction._(this.value);

  static const values = [
    delete,
    retain,
    snapshot,
    replaceAndDelete,
    replaceAndRetain,
    replaceAndSnapshot
  ];

  static PolicyAction fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => PolicyAction._(value));

  @override
  bool operator ==(other) => other is PolicyAction && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class Replacement {
  static const $true = Replacement._('True');
  static const $false = Replacement._('False');
  static const conditional = Replacement._('Conditional');

  final String value;

  const Replacement._(this.value);

  static const values = [$true, $false, conditional];

  static Replacement fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => Replacement._(value));

  @override
  bool operator ==(other) => other is Replacement && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// For a resource with <code>Modify</code> as the action, the
/// <code>ResourceChange</code> structure describes the changes CloudFormation
/// will make to that resource.
///
/// @nodoc
class ResourceChangeDetail {
  /// The identity of the entity that triggered this change. This entity is a
  /// member of the group that's specified by the <code>ChangeSource</code> field.
  /// For example, if you modified the value of the <code>KeyPairName</code>
  /// parameter, the <code>CausingEntity</code> is the name of the parameter
  /// (<code>KeyPairName</code>).
  ///
  /// If the <code>ChangeSource</code> value is <code>DirectModification</code>,
  /// no value is given for <code>CausingEntity</code>.
  final String? causingEntity;

  /// The group to which the <code>CausingEntity</code> value belongs. There are
  /// five entity groups:
  ///
  /// <ul>
  /// <li>
  /// <code>ResourceReference</code> entities are <code>Ref</code> intrinsic
  /// functions that refer to resources in the template, such as <code>{ "Ref" :
  /// "MyEC2InstanceResource" }</code>.
  /// </li>
  /// <li>
  /// <code>ParameterReference</code> entities are <code>Ref</code> intrinsic
  /// functions that get template parameter values, such as <code>{ "Ref" :
  /// "MyPasswordParameter" }</code>.
  /// </li>
  /// <li>
  /// <code>ResourceAttribute</code> entities are <code>Fn::GetAtt</code>
  /// intrinsic functions that get resource attribute values, such as <code>{
  /// "Fn::GetAtt" : \[ "MyEC2InstanceResource", "PublicDnsName" \] }</code>.
  /// </li>
  /// <li>
  /// <code>DirectModification</code> entities are changes that are made directly
  /// to the template.
  /// </li>
  /// <li>
  /// <code>Automatic</code> entities are <code>AWS::CloudFormation::Stack</code>
  /// resource types, which are also known as nested stacks. If you made no
  /// changes to the <code>AWS::CloudFormation::Stack</code> resource,
  /// CloudFormation sets the <code>ChangeSource</code> to <code>Automatic</code>
  /// because the nested stack's template might have changed. Changes to a nested
  /// stack's template aren't visible to CloudFormation until you run an update on
  /// the parent stack.
  /// </li>
  /// <li>
  /// <code>NoModification</code> entities are changes made to the template that
  /// matches the actual state of the resource.
  /// </li>
  /// </ul>
  final ChangeSource? changeSource;

  /// Indicates whether CloudFormation can determine the target value, and whether
  /// the target value will change before you execute a change set.
  ///
  /// For <code>Static</code> evaluations, CloudFormation can determine that the
  /// target value will change, and its value. For example, if you directly modify
  /// the <code>InstanceType</code> property of an EC2 instance, CloudFormation
  /// knows that this property value will change, and its value, so this is a
  /// <code>Static</code> evaluation.
  ///
  /// For <code>Dynamic</code> evaluations, can't determine the target value
  /// because it depends on the result of an intrinsic function, such as a
  /// <code>Ref</code> or <code>Fn::GetAtt</code> intrinsic function, when the
  /// stack is updated. For example, if your template includes a reference to a
  /// resource that's conditionally recreated, the value of the reference (the
  /// physical ID of the resource) might change, depending on if the resource is
  /// recreated. If the resource is recreated, it will have a new physical ID, so
  /// all references to that resource will also be updated.
  final EvaluationType? evaluation;

  /// A <code>ResourceTargetDefinition</code> structure that describes the field
  /// that CloudFormation will change and whether the resource will be recreated.
  final ResourceTargetDefinition? target;

  ResourceChangeDetail({
    this.causingEntity,
    this.changeSource,
    this.evaluation,
    this.target,
  });
  factory ResourceChangeDetail.fromXml(_s.XmlElement elem) {
    return ResourceChangeDetail(
      causingEntity: _s.extractXmlStringValue(elem, 'CausingEntity'),
      changeSource: _s
          .extractXmlStringValue(elem, 'ChangeSource')
          ?.let(ChangeSource.fromString),
      evaluation: _s
          .extractXmlStringValue(elem, 'Evaluation')
          ?.let(EvaluationType.fromString),
      target: _s
          .extractXmlChild(elem, 'Target')
          ?.let(ResourceTargetDefinition.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final causingEntity = this.causingEntity;
    final changeSource = this.changeSource;
    final evaluation = this.evaluation;
    final target = this.target;
    return {
      if (causingEntity != null) 'CausingEntity': causingEntity,
      if (changeSource != null) 'ChangeSource': changeSource.value,
      if (evaluation != null) 'Evaluation': evaluation.value,
      if (target != null) 'Target': target,
    };
  }
}

/// The field that CloudFormation will change, such as the name of a resource's
/// property, and whether the resource will be recreated.
///
/// @nodoc
class ResourceTargetDefinition {
  /// The value of the property after the change is executed. Large values can be
  /// truncated.
  final String? afterValue;

  /// Indicates the source of the after value. Valid value:
  ///
  /// <ul>
  /// <li>
  /// <code>TEMPLATE</code> – The after value comes from the new template.
  /// </li>
  /// </ul>
  /// Only present for drift-aware change sets.
  final AfterValueFrom? afterValueFrom;

  /// Indicates which resource attribute is triggering this update, such as a
  /// change in the resource attribute's <code>Metadata</code>,
  /// <code>Properties</code>, or <code>Tags</code>.
  final ResourceAttribute? attribute;

  /// The type of change to be made to the property if the change is executed.
  ///
  /// <ul>
  /// <li>
  /// <code>Add</code> The item will be added.
  /// </li>
  /// <li>
  /// <code>Remove</code> The item will be removed.
  /// </li>
  /// <li>
  /// <code>Modify</code> The item will be modified.
  /// </li>
  /// <li>
  /// <code>SyncWithActual</code> The drift status of this item will be reset but
  /// the item will not be modified.
  /// </li>
  /// </ul>
  final AttributeChangeType? attributeChangeType;

  /// The value of the property before the change is executed. Large values can be
  /// truncated.
  final String? beforeValue;

  /// Indicates the source of the before value. Valid values:
  ///
  /// <ul>
  /// <li>
  /// <code>ACTUAL_STATE</code> – The before value represents current actual
  /// state.
  /// </li>
  /// <li>
  /// <code>PREVIOUS_DEPLOYMENT_STATE</code> – The before value represents the
  /// previous CloudFormation deployment state.
  /// </li>
  /// </ul>
  /// Only present for drift-aware change sets.
  final BeforeValueFrom? beforeValueFrom;

  /// Detailed drift information for the resource property, including actual
  /// values, previous deployment values, and drift detection timestamps.
  final LiveResourceDrift? drift;

  /// If the <code>Attribute</code> value is <code>Properties</code>, the name of
  /// the property. For all other attributes, the value is null.
  final String? name;

  /// The property path of the property.
  final String? path;

  /// If the <code>Attribute</code> value is <code>Properties</code>, indicates
  /// whether a change to this property causes the resource to be recreated. The
  /// value can be <code>Never</code>, <code>Always</code>, or
  /// <code>Conditionally</code>. To determine the conditions for a
  /// <code>Conditionally</code> recreation, see the update behavior for that
  /// property in the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html">Amazon
  /// Web Services resource and property types reference</a> in the
  /// <i>CloudFormation User Guide</i>.
  final RequiresRecreation? requiresRecreation;

  ResourceTargetDefinition({
    this.afterValue,
    this.afterValueFrom,
    this.attribute,
    this.attributeChangeType,
    this.beforeValue,
    this.beforeValueFrom,
    this.drift,
    this.name,
    this.path,
    this.requiresRecreation,
  });
  factory ResourceTargetDefinition.fromXml(_s.XmlElement elem) {
    return ResourceTargetDefinition(
      afterValue: _s.extractXmlStringValue(elem, 'AfterValue'),
      afterValueFrom: _s
          .extractXmlStringValue(elem, 'AfterValueFrom')
          ?.let(AfterValueFrom.fromString),
      attribute: _s
          .extractXmlStringValue(elem, 'Attribute')
          ?.let(ResourceAttribute.fromString),
      attributeChangeType: _s
          .extractXmlStringValue(elem, 'AttributeChangeType')
          ?.let(AttributeChangeType.fromString),
      beforeValue: _s.extractXmlStringValue(elem, 'BeforeValue'),
      beforeValueFrom: _s
          .extractXmlStringValue(elem, 'BeforeValueFrom')
          ?.let(BeforeValueFrom.fromString),
      drift: _s.extractXmlChild(elem, 'Drift')?.let(LiveResourceDrift.fromXml),
      name: _s.extractXmlStringValue(elem, 'Name'),
      path: _s.extractXmlStringValue(elem, 'Path'),
      requiresRecreation: _s
          .extractXmlStringValue(elem, 'RequiresRecreation')
          ?.let(RequiresRecreation.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final afterValue = this.afterValue;
    final afterValueFrom = this.afterValueFrom;
    final attribute = this.attribute;
    final attributeChangeType = this.attributeChangeType;
    final beforeValue = this.beforeValue;
    final beforeValueFrom = this.beforeValueFrom;
    final drift = this.drift;
    final name = this.name;
    final path = this.path;
    final requiresRecreation = this.requiresRecreation;
    return {
      if (afterValue != null) 'AfterValue': afterValue,
      if (afterValueFrom != null) 'AfterValueFrom': afterValueFrom.value,
      if (attribute != null) 'Attribute': attribute.value,
      if (attributeChangeType != null)
        'AttributeChangeType': attributeChangeType.value,
      if (beforeValue != null) 'BeforeValue': beforeValue,
      if (beforeValueFrom != null) 'BeforeValueFrom': beforeValueFrom.value,
      if (drift != null) 'Drift': drift,
      if (name != null) 'Name': name,
      if (path != null) 'Path': path,
      if (requiresRecreation != null)
        'RequiresRecreation': requiresRecreation.value,
    };
  }
}

/// @nodoc
class EvaluationType {
  static const static = EvaluationType._('Static');
  static const $dynamic = EvaluationType._('Dynamic');

  final String value;

  const EvaluationType._(this.value);

  static const values = [static, $dynamic];

  static EvaluationType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => EvaluationType._(value));

  @override
  bool operator ==(other) => other is EvaluationType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ChangeSource {
  static const resourceReference = ChangeSource._('ResourceReference');
  static const parameterReference = ChangeSource._('ParameterReference');
  static const resourceAttribute = ChangeSource._('ResourceAttribute');
  static const directModification = ChangeSource._('DirectModification');
  static const automatic = ChangeSource._('Automatic');
  static const noModification = ChangeSource._('NoModification');

  final String value;

  const ChangeSource._(this.value);

  static const values = [
    resourceReference,
    parameterReference,
    resourceAttribute,
    directModification,
    automatic,
    noModification
  ];

  static ChangeSource fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ChangeSource._(value));

  @override
  bool operator ==(other) => other is ChangeSource && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ResourceAttribute {
  static const properties = ResourceAttribute._('Properties');
  static const metadata = ResourceAttribute._('Metadata');
  static const creationPolicy = ResourceAttribute._('CreationPolicy');
  static const updatePolicy = ResourceAttribute._('UpdatePolicy');
  static const deletionPolicy = ResourceAttribute._('DeletionPolicy');
  static const updateReplacePolicy = ResourceAttribute._('UpdateReplacePolicy');
  static const tags = ResourceAttribute._('Tags');

  final String value;

  const ResourceAttribute._(this.value);

  static const values = [
    properties,
    metadata,
    creationPolicy,
    updatePolicy,
    deletionPolicy,
    updateReplacePolicy,
    tags
  ];

  static ResourceAttribute fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResourceAttribute._(value));

  @override
  bool operator ==(other) => other is ResourceAttribute && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class RequiresRecreation {
  static const never = RequiresRecreation._('Never');
  static const conditionally = RequiresRecreation._('Conditionally');
  static const always = RequiresRecreation._('Always');

  final String value;

  const RequiresRecreation._(this.value);

  static const values = [never, conditionally, always];

  static RequiresRecreation fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => RequiresRecreation._(value));

  @override
  bool operator ==(other) =>
      other is RequiresRecreation && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class BeforeValueFrom {
  static const previousDeploymentState =
      BeforeValueFrom._('PREVIOUS_DEPLOYMENT_STATE');
  static const actualState = BeforeValueFrom._('ACTUAL_STATE');

  final String value;

  const BeforeValueFrom._(this.value);

  static const values = [previousDeploymentState, actualState];

  static BeforeValueFrom fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => BeforeValueFrom._(value));

  @override
  bool operator ==(other) => other is BeforeValueFrom && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AfterValueFrom {
  static const template = AfterValueFrom._('TEMPLATE');

  final String value;

  const AfterValueFrom._(this.value);

  static const values = [template];

  static AfterValueFrom fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AfterValueFrom._(value));

  @override
  bool operator ==(other) => other is AfterValueFrom && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains drift information for a resource property, including actual value,
/// previous deployment value, and drift detection timestamp.
///
/// @nodoc
class LiveResourceDrift {
  /// The current live configuration value of the resource property.
  final String? actualValue;

  /// The timestamp when drift was detected for this resource property.
  final DateTime? driftDetectionTimestamp;

  /// The configuration value from the previous CloudFormation deployment.
  final String? previousValue;

  LiveResourceDrift({
    this.actualValue,
    this.driftDetectionTimestamp,
    this.previousValue,
  });
  factory LiveResourceDrift.fromXml(_s.XmlElement elem) {
    return LiveResourceDrift(
      actualValue: _s.extractXmlStringValue(elem, 'ActualValue'),
      driftDetectionTimestamp:
          _s.extractXmlDateTimeValue(elem, 'DriftDetectionTimestamp'),
      previousValue: _s.extractXmlStringValue(elem, 'PreviousValue'),
    );
  }

  Map<String, dynamic> toJson() {
    final actualValue = this.actualValue;
    final driftDetectionTimestamp = this.driftDetectionTimestamp;
    final previousValue = this.previousValue;
    return {
      if (actualValue != null) 'ActualValue': actualValue,
      if (driftDetectionTimestamp != null)
        'DriftDetectionTimestamp': iso8601ToJson(driftDetectionTimestamp),
      if (previousValue != null) 'PreviousValue': previousValue,
    };
  }
}

/// @nodoc
class AttributeChangeType {
  static const add = AttributeChangeType._('Add');
  static const remove = AttributeChangeType._('Remove');
  static const modify = AttributeChangeType._('Modify');
  static const syncWithActual = AttributeChangeType._('SyncWithActual');

  final String value;

  const AttributeChangeType._(this.value);

  static const values = [add, remove, modify, syncWithActual];

  static AttributeChangeType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AttributeChangeType._(value));

  @override
  bool operator ==(other) =>
      other is AttributeChangeType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The <code>ResourceDriftIgnoredAttribute</code> data type.
///
/// @nodoc
class ResourceDriftIgnoredAttribute {
  /// Path of the resource attribute for which drift was ignored.
  final String? path;

  /// Reason why drift was ignored for the attribute, can have 3 possible values:
  ///
  /// <ul>
  /// <li>
  /// <code>WRITE_ONLY_PROPERTY</code> – Property is not included in read response
  /// for the resource’s live state.
  /// </li>
  /// <li>
  /// <code>MANAGED_BY_AWS</code> – Property is managed by an Amazon Web Services
  /// service and is expected to be dynamically modified.
  /// </li>
  /// <li>
  /// <code>SENSITIVE_PROPERTY</code> – Property has a sensitive value, such as an
  /// Amazon Web Services Secrets Manager value.
  /// </li>
  /// </ul>
  final DriftIgnoredReason? reason;

  ResourceDriftIgnoredAttribute({
    this.path,
    this.reason,
  });
  factory ResourceDriftIgnoredAttribute.fromXml(_s.XmlElement elem) {
    return ResourceDriftIgnoredAttribute(
      path: _s.extractXmlStringValue(elem, 'Path'),
      reason: _s
          .extractXmlStringValue(elem, 'Reason')
          ?.let(DriftIgnoredReason.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final path = this.path;
    final reason = this.reason;
    return {
      if (path != null) 'Path': path,
      if (reason != null) 'Reason': reason.value,
    };
  }
}

/// @nodoc
class DriftIgnoredReason {
  static const managedByAws = DriftIgnoredReason._('MANAGED_BY_AWS');
  static const writeOnlyProperty = DriftIgnoredReason._('WRITE_ONLY_PROPERTY');
  static const sensitiveProperty = DriftIgnoredReason._('SENSITIVE_PROPERTY');

  final String value;

  const DriftIgnoredReason._(this.value);

  static const values = [managedByAws, writeOnlyProperty, sensitiveProperty];

  static DriftIgnoredReason fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DriftIgnoredReason._(value));

  @override
  bool operator ==(other) =>
      other is DriftIgnoredReason && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the current CloudFormation limits for your account.
///
/// CloudFormation has the following limits per account:
///
/// <ul>
/// <li>
/// Number of concurrent resources
/// </li>
/// <li>
/// Number of stacks
/// </li>
/// <li>
/// Number of stack outputs
/// </li>
/// </ul>
/// For more information, see <a
/// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/cloudformation-limits.html">Understand
/// CloudFormation quotas</a> in the <i>CloudFormation User Guide</i>.
///
/// @nodoc
class AccountLimit {
  /// The name of the account limit.
  ///
  /// Values: <code>ConcurrentResourcesLimit</code> | <code>StackLimit</code> |
  /// <code>StackOutputsLimit</code>
  final String? name;

  /// The value that's associated with the account limit name.
  final int? value;

  AccountLimit({
    this.name,
    this.value,
  });
  factory AccountLimit.fromXml(_s.XmlElement elem) {
    return AccountLimit(
      name: _s.extractXmlStringValue(elem, 'Name'),
      value: _s.extractXmlIntValue(elem, 'Value'),
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final value = this.value;
    return {
      if (name != null) 'Name': name,
      if (value != null) 'Value': value,
    };
  }
}

/// Describes the stack and the template used by the stack.
///
/// @nodoc
class StackDefinition {
  /// The name associated with the stack.
  final String? stackName;

  /// The file path for the stack template file.
  final String? templateBody;

  /// The desired final state of the stack template.
  final String? templateURL;

  StackDefinition({
    this.stackName,
    this.templateBody,
    this.templateURL,
  });

  Map<String, dynamic> toJson() {
    final stackName = this.stackName;
    final templateBody = this.templateBody;
    final templateURL = this.templateURL;
    return {
      if (stackName != null) 'StackName': stackName,
      if (templateBody != null) 'TemplateBody': templateBody,
      if (templateURL != null) 'TemplateURL': templateURL,
    };
  }

  Map<String, String> toQueryMap() {
    final stackName = this.stackName;
    final templateBody = this.templateBody;
    final templateURL = this.templateURL;
    return {
      if (stackName != null) 'StackName': stackName,
      if (templateBody != null) 'TemplateBody': templateBody,
      if (templateURL != null) 'TemplateURL': templateURL,
    };
  }
}

/// @nodoc
class OnFailure {
  static const doNothing = OnFailure._('DO_NOTHING');
  static const rollback = OnFailure._('ROLLBACK');
  static const delete = OnFailure._('DELETE');

  final String value;

  const OnFailure._(this.value);

  static const values = [doNothing, rollback, delete];

  static OnFailure fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => OnFailure._(value));

  @override
  bool operator ==(other) => other is OnFailure && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ChangeSetType {
  static const create = ChangeSetType._('CREATE');
  static const update = ChangeSetType._('UPDATE');
  static const import = ChangeSetType._('IMPORT');

  final String value;

  const ChangeSetType._(this.value);

  static const values = [create, update, import];

  static ChangeSetType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ChangeSetType._(value));

  @override
  bool operator ==(other) => other is ChangeSetType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the target resource of an import operation.
///
/// @nodoc
class ResourceToImport {
  /// The logical ID of the target resource as specified in the template.
  final String logicalResourceId;

  /// A key-value pair that identifies the target resource. The key is an
  /// identifier property (for example, <code>BucketName</code> for
  /// <code>AWS::S3::Bucket</code> resources) and the value is the actual property
  /// value (for example, <code>MyS3Bucket</code>).
  final Map<String, String> resourceIdentifier;

  /// The type of resource to import into your stack, such as
  /// <code>AWS::S3::Bucket</code>. For a list of supported resource types, see <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/resource-import-supported-resources.html">Resource
  /// type support for imports and drift detection</a> in the <i>CloudFormation
  /// User Guide</i>.
  final String resourceType;

  ResourceToImport({
    required this.logicalResourceId,
    required this.resourceIdentifier,
    required this.resourceType,
  });

  Map<String, dynamic> toJson() {
    final logicalResourceId = this.logicalResourceId;
    final resourceIdentifier = this.resourceIdentifier;
    final resourceType = this.resourceType;
    return {
      'LogicalResourceId': logicalResourceId,
      'ResourceIdentifier': resourceIdentifier,
      'ResourceType': resourceType,
    };
  }

  Map<String, String> toQueryMap() {
    final logicalResourceId = this.logicalResourceId;
    final resourceIdentifier = this.resourceIdentifier;
    final resourceType = this.resourceType;
    return {
      'LogicalResourceId': logicalResourceId,
      for (var e1 in resourceIdentifier.entries.toList().asMap().entries) ...{
        'ResourceIdentifier.entry.${e1.key + 1}.key': e1.value.key,
        'ResourceIdentifier.entry.${e1.key + 1}.value': e1.value.value,
      },
      'ResourceType': resourceType,
    };
  }
}

/// Detailed information concerning the specification of a CloudFormation
/// extension in a given account and Region.
///
/// For more information, see <a
/// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry-set-configuration.html">Edit
/// configuration data for extensions in your account</a> in the
/// <i>CloudFormation User Guide</i>.
///
/// @nodoc
class TypeConfigurationDetails {
  /// The alias specified for this configuration, if one was specified when the
  /// configuration was set.
  final String? alias;

  /// The ARN for the configuration data, in this account and Region.
  final String? arn;

  /// A JSON string specifying the configuration data for the extension, in this
  /// account and Region.
  ///
  /// If a configuration hasn't been set for a specified extension, CloudFormation
  /// returns <code>{}</code>.
  final String? configuration;

  /// Whether this configuration data is the default configuration for the
  /// extension.
  final bool? isDefaultConfiguration;

  /// When the configuration data was last updated for this extension.
  ///
  /// If a configuration hasn't been set for a specified extension, CloudFormation
  /// returns <code>null</code>.
  final DateTime? lastUpdated;

  /// The ARN for the extension, in this account and Region.
  ///
  /// For public extensions, this will be the ARN assigned when you call the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ActivateType.html">ActivateType</a>
  /// API operation in this account and Region. For private extensions, this will
  /// be the ARN assigned when you call the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterType.html">RegisterType</a>
  /// API operation in this account and Region.
  final String? typeArn;

  /// The name of the extension.
  final String? typeName;

  TypeConfigurationDetails({
    this.alias,
    this.arn,
    this.configuration,
    this.isDefaultConfiguration,
    this.lastUpdated,
    this.typeArn,
    this.typeName,
  });
  factory TypeConfigurationDetails.fromXml(_s.XmlElement elem) {
    return TypeConfigurationDetails(
      alias: _s.extractXmlStringValue(elem, 'Alias'),
      arn: _s.extractXmlStringValue(elem, 'Arn'),
      configuration: _s.extractXmlStringValue(elem, 'Configuration'),
      isDefaultConfiguration:
          _s.extractXmlBoolValue(elem, 'IsDefaultConfiguration'),
      lastUpdated: _s.extractXmlDateTimeValue(elem, 'LastUpdated'),
      typeArn: _s.extractXmlStringValue(elem, 'TypeArn'),
      typeName: _s.extractXmlStringValue(elem, 'TypeName'),
    );
  }

  Map<String, dynamic> toJson() {
    final alias = this.alias;
    final arn = this.arn;
    final configuration = this.configuration;
    final isDefaultConfiguration = this.isDefaultConfiguration;
    final lastUpdated = this.lastUpdated;
    final typeArn = this.typeArn;
    final typeName = this.typeName;
    return {
      if (alias != null) 'Alias': alias,
      if (arn != null) 'Arn': arn,
      if (configuration != null) 'Configuration': configuration,
      if (isDefaultConfiguration != null)
        'IsDefaultConfiguration': isDefaultConfiguration,
      if (lastUpdated != null) 'LastUpdated': iso8601ToJson(lastUpdated),
      if (typeArn != null) 'TypeArn': typeArn,
      if (typeName != null) 'TypeName': typeName,
    };
  }
}

/// Identifying information for the configuration of a CloudFormation extension.
///
/// @nodoc
class TypeConfigurationIdentifier {
  /// The type of extension.
  final ThirdPartyType? type;

  /// The ARN for the extension, in this account and Region.
  ///
  /// For public extensions, this will be the ARN assigned when you call the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_ActivateType.html">ActivateType</a>
  /// API operation in this account and Region. For private extensions, this will
  /// be the ARN assigned when you call the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_RegisterType.html">RegisterType</a>
  /// API operation in this account and Region.
  final String? typeArn;

  /// The alias specified for this configuration, if one was specified when the
  /// configuration was set.
  final String? typeConfigurationAlias;

  /// The ARN for the configuration, in this account and Region.
  final String? typeConfigurationArn;

  /// The name of the extension type to which this configuration applies.
  final String? typeName;

  TypeConfigurationIdentifier({
    this.type,
    this.typeArn,
    this.typeConfigurationAlias,
    this.typeConfigurationArn,
    this.typeName,
  });
  factory TypeConfigurationIdentifier.fromXml(_s.XmlElement elem) {
    return TypeConfigurationIdentifier(
      type: _s
          .extractXmlStringValue(elem, 'Type')
          ?.let(ThirdPartyType.fromString),
      typeArn: _s.extractXmlStringValue(elem, 'TypeArn'),
      typeConfigurationAlias:
          _s.extractXmlStringValue(elem, 'TypeConfigurationAlias'),
      typeConfigurationArn:
          _s.extractXmlStringValue(elem, 'TypeConfigurationArn'),
      typeName: _s.extractXmlStringValue(elem, 'TypeName'),
    );
  }

  Map<String, dynamic> toJson() {
    final type = this.type;
    final typeArn = this.typeArn;
    final typeConfigurationAlias = this.typeConfigurationAlias;
    final typeConfigurationArn = this.typeConfigurationArn;
    final typeName = this.typeName;
    return {
      if (type != null) 'Type': type.value,
      if (typeArn != null) 'TypeArn': typeArn,
      if (typeConfigurationAlias != null)
        'TypeConfigurationAlias': typeConfigurationAlias,
      if (typeConfigurationArn != null)
        'TypeConfigurationArn': typeConfigurationArn,
      if (typeName != null) 'TypeName': typeName,
    };
  }

  Map<String, String> toQueryMap() {
    final type = this.type;
    final typeArn = this.typeArn;
    final typeConfigurationAlias = this.typeConfigurationAlias;
    final typeConfigurationArn = this.typeConfigurationArn;
    final typeName = this.typeName;
    return {
      if (type != null) 'Type': type.value,
      if (typeArn != null) 'TypeArn': typeArn,
      if (typeConfigurationAlias != null)
        'TypeConfigurationAlias': typeConfigurationAlias,
      if (typeConfigurationArn != null)
        'TypeConfigurationArn': typeConfigurationArn,
      if (typeName != null) 'TypeName': typeName,
    };
  }
}

/// Detailed information concerning an error generated during the setting of
/// configuration data for a CloudFormation extension.
///
/// @nodoc
class BatchDescribeTypeConfigurationsError {
  /// The error code.
  final String? errorCode;

  /// The error message.
  final String? errorMessage;

  /// Identifying information for the configuration of a CloudFormation extension.
  final TypeConfigurationIdentifier? typeConfigurationIdentifier;

  BatchDescribeTypeConfigurationsError({
    this.errorCode,
    this.errorMessage,
    this.typeConfigurationIdentifier,
  });
  factory BatchDescribeTypeConfigurationsError.fromXml(_s.XmlElement elem) {
    return BatchDescribeTypeConfigurationsError(
      errorCode: _s.extractXmlStringValue(elem, 'ErrorCode'),
      errorMessage: _s.extractXmlStringValue(elem, 'ErrorMessage'),
      typeConfigurationIdentifier: _s
          .extractXmlChild(elem, 'TypeConfigurationIdentifier')
          ?.let(TypeConfigurationIdentifier.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    final typeConfigurationIdentifier = this.typeConfigurationIdentifier;
    return {
      if (errorCode != null) 'ErrorCode': errorCode,
      if (errorMessage != null) 'ErrorMessage': errorMessage,
      if (typeConfigurationIdentifier != null)
        'TypeConfigurationIdentifier': typeConfigurationIdentifier,
    };
  }
}

/// @nodoc
class VersionBump {
  static const major = VersionBump._('MAJOR');
  static const minor = VersionBump._('MINOR');

  final String value;

  const VersionBump._(this.value);

  static const values = [major, minor];

  static VersionBump fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => VersionBump._(value));

  @override
  bool operator ==(other) => other is VersionBump && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AlreadyExistsException extends _s.GenericAwsException {
  AlreadyExistsException({String? type, String? message})
      : super(type: type, code: 'AlreadyExistsException', message: message);
}

/// @nodoc
class CFNRegistryException extends _s.GenericAwsException {
  CFNRegistryException({String? type, String? message})
      : super(type: type, code: 'CFNRegistryException', message: message);
}

/// @nodoc
class ChangeSetNotFoundException extends _s.GenericAwsException {
  ChangeSetNotFoundException({String? type, String? message})
      : super(type: type, code: 'ChangeSetNotFoundException', message: message);
}

/// @nodoc
class ConcurrentResourcesLimitExceededException extends _s.GenericAwsException {
  ConcurrentResourcesLimitExceededException({String? type, String? message})
      : super(
            type: type,
            code: 'ConcurrentResourcesLimitExceededException',
            message: message);
}

/// @nodoc
class CreatedButModifiedException extends _s.GenericAwsException {
  CreatedButModifiedException({String? type, String? message})
      : super(
            type: type, code: 'CreatedButModifiedException', message: message);
}

/// @nodoc
class GeneratedTemplateNotFoundException extends _s.GenericAwsException {
  GeneratedTemplateNotFoundException({String? type, String? message})
      : super(
            type: type,
            code: 'GeneratedTemplateNotFoundException',
            message: message);
}

/// @nodoc
class HookResultNotFoundException extends _s.GenericAwsException {
  HookResultNotFoundException({String? type, String? message})
      : super(
            type: type, code: 'HookResultNotFoundException', message: message);
}

/// @nodoc
class InsufficientCapabilitiesException extends _s.GenericAwsException {
  InsufficientCapabilitiesException({String? type, String? message})
      : super(
            type: type,
            code: 'InsufficientCapabilitiesException',
            message: message);
}

/// @nodoc
class InvalidChangeSetStatusException extends _s.GenericAwsException {
  InvalidChangeSetStatusException({String? type, String? message})
      : super(
            type: type,
            code: 'InvalidChangeSetStatusException',
            message: message);
}

/// @nodoc
class InvalidOperationException extends _s.GenericAwsException {
  InvalidOperationException({String? type, String? message})
      : super(type: type, code: 'InvalidOperationException', message: message);
}

/// @nodoc
class InvalidStateTransitionException extends _s.GenericAwsException {
  InvalidStateTransitionException({String? type, String? message})
      : super(
            type: type,
            code: 'InvalidStateTransitionException',
            message: message);
}

/// @nodoc
class LimitExceededException extends _s.GenericAwsException {
  LimitExceededException({String? type, String? message})
      : super(type: type, code: 'LimitExceededException', message: message);
}

/// @nodoc
class NameAlreadyExistsException extends _s.GenericAwsException {
  NameAlreadyExistsException({String? type, String? message})
      : super(type: type, code: 'NameAlreadyExistsException', message: message);
}

/// @nodoc
class OperationIdAlreadyExistsException extends _s.GenericAwsException {
  OperationIdAlreadyExistsException({String? type, String? message})
      : super(
            type: type,
            code: 'OperationIdAlreadyExistsException',
            message: message);
}

/// @nodoc
class OperationInProgressException extends _s.GenericAwsException {
  OperationInProgressException({String? type, String? message})
      : super(
            type: type, code: 'OperationInProgressException', message: message);
}

/// @nodoc
class OperationNotFoundException extends _s.GenericAwsException {
  OperationNotFoundException({String? type, String? message})
      : super(type: type, code: 'OperationNotFoundException', message: message);
}

/// @nodoc
class OperationStatusCheckFailedException extends _s.GenericAwsException {
  OperationStatusCheckFailedException({String? type, String? message})
      : super(
            type: type,
            code: 'OperationStatusCheckFailedException',
            message: message);
}

/// @nodoc
class ResourceScanInProgressException extends _s.GenericAwsException {
  ResourceScanInProgressException({String? type, String? message})
      : super(
            type: type,
            code: 'ResourceScanInProgressException',
            message: message);
}

/// @nodoc
class ResourceScanLimitExceededException extends _s.GenericAwsException {
  ResourceScanLimitExceededException({String? type, String? message})
      : super(
            type: type,
            code: 'ResourceScanLimitExceededException',
            message: message);
}

/// @nodoc
class ResourceScanNotFoundException extends _s.GenericAwsException {
  ResourceScanNotFoundException({String? type, String? message})
      : super(
            type: type,
            code: 'ResourceScanNotFoundException',
            message: message);
}

/// @nodoc
class StackInstanceNotFoundException extends _s.GenericAwsException {
  StackInstanceNotFoundException({String? type, String? message})
      : super(
            type: type,
            code: 'StackInstanceNotFoundException',
            message: message);
}

/// @nodoc
class StackNotFoundException extends _s.GenericAwsException {
  StackNotFoundException({String? type, String? message})
      : super(type: type, code: 'StackNotFoundException', message: message);
}

/// @nodoc
class StackRefactorNotFoundException extends _s.GenericAwsException {
  StackRefactorNotFoundException({String? type, String? message})
      : super(
            type: type,
            code: 'StackRefactorNotFoundException',
            message: message);
}

/// @nodoc
class StackSetNotEmptyException extends _s.GenericAwsException {
  StackSetNotEmptyException({String? type, String? message})
      : super(type: type, code: 'StackSetNotEmptyException', message: message);
}

/// @nodoc
class StackSetNotFoundException extends _s.GenericAwsException {
  StackSetNotFoundException({String? type, String? message})
      : super(type: type, code: 'StackSetNotFoundException', message: message);
}

/// @nodoc
class StaleRequestException extends _s.GenericAwsException {
  StaleRequestException({String? type, String? message})
      : super(type: type, code: 'StaleRequestException', message: message);
}

/// @nodoc
class TokenAlreadyExistsException extends _s.GenericAwsException {
  TokenAlreadyExistsException({String? type, String? message})
      : super(
            type: type, code: 'TokenAlreadyExistsException', message: message);
}

/// @nodoc
class TypeConfigurationNotFoundException extends _s.GenericAwsException {
  TypeConfigurationNotFoundException({String? type, String? message})
      : super(
            type: type,
            code: 'TypeConfigurationNotFoundException',
            message: message);
}

/// @nodoc
class TypeNotFoundException extends _s.GenericAwsException {
  TypeNotFoundException({String? type, String? message})
      : super(type: type, code: 'TypeNotFoundException', message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'AlreadyExistsException': (type, message) =>
      AlreadyExistsException(type: type, message: message),
  'CFNRegistryException': (type, message) =>
      CFNRegistryException(type: type, message: message),
  'ChangeSetNotFoundException': (type, message) =>
      ChangeSetNotFoundException(type: type, message: message),
  'ConcurrentResourcesLimitExceededException': (type, message) =>
      ConcurrentResourcesLimitExceededException(type: type, message: message),
  'CreatedButModifiedException': (type, message) =>
      CreatedButModifiedException(type: type, message: message),
  'GeneratedTemplateNotFoundException': (type, message) =>
      GeneratedTemplateNotFoundException(type: type, message: message),
  'HookResultNotFoundException': (type, message) =>
      HookResultNotFoundException(type: type, message: message),
  'InsufficientCapabilitiesException': (type, message) =>
      InsufficientCapabilitiesException(type: type, message: message),
  'InvalidChangeSetStatusException': (type, message) =>
      InvalidChangeSetStatusException(type: type, message: message),
  'InvalidOperationException': (type, message) =>
      InvalidOperationException(type: type, message: message),
  'InvalidStateTransitionException': (type, message) =>
      InvalidStateTransitionException(type: type, message: message),
  'LimitExceededException': (type, message) =>
      LimitExceededException(type: type, message: message),
  'NameAlreadyExistsException': (type, message) =>
      NameAlreadyExistsException(type: type, message: message),
  'OperationIdAlreadyExistsException': (type, message) =>
      OperationIdAlreadyExistsException(type: type, message: message),
  'OperationInProgressException': (type, message) =>
      OperationInProgressException(type: type, message: message),
  'OperationNotFoundException': (type, message) =>
      OperationNotFoundException(type: type, message: message),
  'OperationStatusCheckFailedException': (type, message) =>
      OperationStatusCheckFailedException(type: type, message: message),
  'ResourceScanInProgressException': (type, message) =>
      ResourceScanInProgressException(type: type, message: message),
  'ResourceScanLimitExceededException': (type, message) =>
      ResourceScanLimitExceededException(type: type, message: message),
  'ResourceScanNotFoundException': (type, message) =>
      ResourceScanNotFoundException(type: type, message: message),
  'StackInstanceNotFoundException': (type, message) =>
      StackInstanceNotFoundException(type: type, message: message),
  'StackNotFoundException': (type, message) =>
      StackNotFoundException(type: type, message: message),
  'StackRefactorNotFoundException': (type, message) =>
      StackRefactorNotFoundException(type: type, message: message),
  'StackSetNotEmptyException': (type, message) =>
      StackSetNotEmptyException(type: type, message: message),
  'StackSetNotFoundException': (type, message) =>
      StackSetNotFoundException(type: type, message: message),
  'StaleRequestException': (type, message) =>
      StaleRequestException(type: type, message: message),
  'TokenAlreadyExistsException': (type, message) =>
      TokenAlreadyExistsException(type: type, message: message),
  'TypeConfigurationNotFoundException': (type, message) =>
      TypeConfigurationNotFoundException(type: type, message: message),
  'TypeNotFoundException': (type, message) =>
      TypeNotFoundException(type: type, message: message),
};
