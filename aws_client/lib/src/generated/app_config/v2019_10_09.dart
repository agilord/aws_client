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

import 'v2019_10_09.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// AppConfig helps you safely change application behavior in production without
/// redeploying code. Using feature flags and dynamic free-form configurations,
/// you can control how your application runs in real time. This approach
/// reduces risk, accelerates releases, and enables faster responses to issues.
/// You can gradually roll out new features to specific users, monitor their
/// impact, and expand availability with confidence. You can also update block
/// lists, allow lists, throttling limits, and logging levels instantly,
/// allowing you to mitigate issues and fine-tune performance without a
/// deployment.
///
/// AppConfig supports a broad spectrum of use cases:
///
/// <ul>
/// <li>
/// <b>Feature flags and toggles</b> – Gradually release new capabilities to
/// targeted users, monitor impact, and instantly roll back changes if issues
/// occur.
/// </li>
/// <li>
/// <b>Application tuning</b> – Introduce changes safely in production, measure
/// their effects, and refine behavior without redeploying code.
/// </li>
/// <li>
/// <b>Allow list or block list</b> – Control access to features or restrict
/// specific users in real time, without modifying application code.
/// </li>
/// <li>
/// <b>Centralized configuration storage</b> – Manage configuration data
/// consistently across workloads. AppConfig can deploy configuration from the
/// AppConfig hosted configuration store, Secrets Manager, Systems Manager,
/// Systems Manager Parameter Store, or Amazon S3.
/// </li>
/// </ul>
/// <b>How AppConfig works</b>
///
/// This section provides a high-level description of how AppConfig works and
/// how you get started.
/// <dl> <dt>1. Identify configuration data to manage in AppConfig</dt> <dd>
/// Before creating a configuration profile, identify the configuration data in
/// your code that you want to manage dynamically using AppConfig. Common
/// examples include feature flags, allow and block lists, logging levels,
/// service limits, and throttling rules. These values tend to change frequently
/// and can cause issues if misconfigured.
///
/// If your configuration data already exists in cloud services such as Systems
/// Manager Parameter Store or Amazon S3, you can use AppConfig to validate,
/// deploy, and manage that data more effectively.
/// </dd> <dt>2. Create a configuration profile in AppConfig</dt> <dd>
/// A configuration profile defines how AppConfig locates and manages your
/// configuration data. It includes a URI that points to the data source and a
/// profile type.
///
/// AppConfig supports two profile types
///
/// <ul>
/// <li>
/// <b>Feature flags</b> – Enable controlled feature releases, gradual rollouts,
/// and testing in production.
/// </li>
/// <li>
/// <b>Free-form configurations</b> – Store and retrieve configuration data from
/// external sources and update it without redeploying code.
/// </li>
/// </ul>
/// Both profile types help decouple configuration from code, support continuous
/// delivery, and reduce deployment risk.
///
/// You can also add optional validators to ensure that configuration data is
/// syntactically and semantically correct. During deployment, AppConfig
/// evaluates these validators and automatically rolls back changes if
/// validation fails.
///
/// Each configuration profile is associated with an application, which acts as
/// a logical container for your configuration resources. For more information
/// about creating a configuration profile, see <a
/// href="http://docs.aws.amazon.com/appconfig/latest/userguide/appconfig-creating-configuration-profile.html">Creating
/// a configuration profile in AppConfig</a> in the the <i>AppConfig User
/// Guide</i>.
/// </dd> <dt>3. Deploy configuration data</dt> <dd>
/// When you start a deployment, AppConfig:
/// <ol>
/// <li>
/// Retrieves configuration data from the source defined in the configuration
/// profile
/// </li>
/// <li>
/// Validates the data using the configured validators
/// </li>
/// <li>
/// Delivers the validated configuration to AppConfig Agent
/// </li> </ol>
/// The delivered configuration becomes the deployed version used by your
/// application. For more information about deploying a configuration, see <a
/// href="http://docs.aws.amazon.com/appconfig/latest/userguide/deploying-feature-flags.html">Deploying
/// feature flags and configuration data in AppConfig</a>.
/// </dd> <dt>4. Retrieve configuration data</dt> <dd>
/// Your application retrieves configuration data by calling a local endpoint
/// exposed by AppConfig Agent, which caches the deployed configuration.
/// Retrieving data is a metered event. AppConfig Agent supports a variety of
/// use cases, as described in <a
/// href="http://docs.aws.amazon.com/appconfig/latest/userguide/appconfig-agent-how-to-use.html">How
/// to use AppConfig Agent to retrieve configuration data</a>.
///
/// If the agent is not suitable for your use case, your application can
/// retrieve configuration data directly from AppConfig by calling the <a
/// href="https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_StartConfigurationSession.html">StartConfigurationSession</a>
/// and <a
/// href="https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_GetLatestConfiguration.html">GetLatestConfiguration</a>
/// API actions.
///
/// For more information about retrieving a configuration, see <a
/// href="http://docs.aws.amazon.com/appconfig/latest/userguide/retrieving-feature-flags.html">Retrieving
/// feature flags and configuration data in AppConfig</a>.
/// </dd> </dl>
/// This reference is intended to be used with the <a
/// href="http://docs.aws.amazon.com/appconfig/latest/userguide/what-is-appconfig.html">AppConfig
/// User Guide</a>.
class AppConfig {
  final _s.RestJsonProtocol _protocol;
  factory AppConfig({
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
      endpointPrefix: 'appconfig',
    );
    return AppConfig._(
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
  AppConfig._({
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

  /// Creates an application. In AppConfig, an application is simply an
  /// organizational construct like a folder. This organizational construct has
  /// a relationship with some unit of executable code. For example, you could
  /// create an application called MyMobileApp to organize and manage
  /// configuration data for a mobile application installed by your users.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ServiceQuotaExceededException].
  ///
  /// Parameter [name] :
  /// A name for the application.
  ///
  /// Parameter [description] :
  /// A description of the application.
  ///
  /// Parameter [tags] :
  /// Metadata to assign to the application. Tags help organize and categorize
  /// your AppConfig resources. Each tag consists of a key and an optional
  /// value, both of which you define.
  Future<Application> createApplication({
    required String name,
    String? description,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'Name': name,
      if (description != null) 'Description': description,
      if (tags != null) 'Tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/applications',
      exceptionFnMap: _exceptionFns,
    );
    return Application.fromJson(response);
  }

  /// Creates a configuration profile, which is information that enables
  /// AppConfig to access the configuration source. Valid configuration sources
  /// include the following:
  ///
  /// <ul>
  /// <li>
  /// Configuration data in YAML, JSON, and other formats stored in the
  /// AppConfig hosted configuration store
  /// </li>
  /// <li>
  /// Configuration data stored as objects in an Amazon Simple Storage Service
  /// (Amazon S3) bucket
  /// </li>
  /// <li>
  /// Pipelines stored in CodePipeline
  /// </li>
  /// <li>
  /// Secrets stored in Secrets Manager
  /// </li>
  /// <li>
  /// Standard and secure string parameters stored in Amazon Web Services
  /// Systems Manager Parameter Store
  /// </li>
  /// <li>
  /// Configuration data in SSM documents stored in the Systems Manager document
  /// store
  /// </li>
  /// </ul>
  /// A configuration profile includes the following information:
  ///
  /// <ul>
  /// <li>
  /// The URI location of the configuration data.
  /// </li>
  /// <li>
  /// The Identity and Access Management (IAM) role that provides access to the
  /// configuration data.
  /// </li>
  /// <li>
  /// A validator for the configuration data. Available validators include
  /// either a JSON Schema or an Amazon Web Services Lambda function.
  /// </li>
  /// </ul>
  /// For more information, see <a
  /// href="http://docs.aws.amazon.com/appconfig/latest/userguide/appconfig-creating-configuration-and-profile.html">Create
  /// a Configuration and a Configuration Profile</a> in the <i>AppConfig User
  /// Guide</i>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  ///
  /// Parameter [applicationId] :
  /// The application ID.
  ///
  /// Parameter [locationUri] :
  /// A URI to locate the configuration. You can specify the following:
  ///
  /// <ul>
  /// <li>
  /// For the AppConfig hosted configuration store and for feature flags,
  /// specify <code>hosted</code>.
  /// </li>
  /// <li>
  /// For an Amazon Web Services Systems Manager Parameter Store parameter,
  /// specify either the parameter name in the format
  /// <code>ssm-parameter://<parameter name></code> or the ARN.
  /// </li>
  /// <li>
  /// For an Amazon Web Services CodePipeline pipeline, specify the URI in the
  /// following format: <code>codepipeline</code>://<pipeline name>.
  /// </li>
  /// <li>
  /// For an Secrets Manager secret, specify the URI in the following format:
  /// <code>secretsmanager</code>://<secret name>.
  /// </li>
  /// <li>
  /// For an Amazon S3 object, specify the URI in the following format:
  /// <code>s3://<bucket>/<objectKey> </code>. Here is an example:
  /// <code>s3://amzn-s3-demo-bucket/my-app/us-east-1/my-config.json</code>
  /// </li>
  /// <li>
  /// For an SSM document, specify either the document name in the format
  /// <code>ssm-document://<document name></code> or the Amazon Resource Name
  /// (ARN).
  /// </li>
  /// </ul>
  ///
  /// Parameter [name] :
  /// A name for the configuration profile.
  ///
  /// Parameter [description] :
  /// A description of the configuration profile.
  ///
  /// Parameter [kmsKeyIdentifier] :
  /// The identifier for an Key Management Service key to encrypt new
  /// configuration data versions in the AppConfig hosted configuration store.
  /// This attribute is only used for <code>hosted</code> configuration types.
  /// The identifier can be an KMS key ID, alias, or the Amazon Resource Name
  /// (ARN) of the key ID or alias. To encrypt data managed in other
  /// configuration stores, see the documentation for how to specify an KMS key
  /// for that particular service.
  ///
  /// Parameter [retrievalRoleArn] :
  /// The ARN of an IAM role with permission to access the configuration at the
  /// specified <code>LocationUri</code>.
  /// <important>
  /// A retrieval role ARN is not required for configurations stored in
  /// CodePipeline or the AppConfig hosted configuration store. It is required
  /// for all other sources that store your configuration.
  /// </important>
  ///
  /// Parameter [tags] :
  /// Metadata to assign to the configuration profile. Tags help organize and
  /// categorize your AppConfig resources. Each tag consists of a key and an
  /// optional value, both of which you define.
  ///
  /// Parameter [type] :
  /// The type of configurations contained in the profile. AppConfig supports
  /// <code>feature flags</code> and <code>freeform</code> configurations. We
  /// recommend you create feature flag configurations to enable or disable new
  /// features and freeform configurations to distribute configurations to an
  /// application. When calling this API, enter one of the following values for
  /// <code>Type</code>:
  ///
  /// <code>AWS.AppConfig.FeatureFlags</code>
  ///
  /// <code>AWS.Freeform</code>
  ///
  /// Parameter [validators] :
  /// A list of methods for validating the configuration.
  Future<ConfigurationProfile> createConfigurationProfile({
    required String applicationId,
    required String locationUri,
    required String name,
    String? description,
    String? kmsKeyIdentifier,
    String? retrievalRoleArn,
    Map<String, String>? tags,
    String? type,
    List<Validator>? validators,
  }) async {
    final $payload = <String, dynamic>{
      'LocationUri': locationUri,
      'Name': name,
      if (description != null) 'Description': description,
      if (kmsKeyIdentifier != null) 'KmsKeyIdentifier': kmsKeyIdentifier,
      if (retrievalRoleArn != null) 'RetrievalRoleArn': retrievalRoleArn,
      if (tags != null) 'Tags': tags,
      if (type != null) 'Type': type,
      if (validators != null) 'Validators': validators,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationId)}/configurationprofiles',
      exceptionFnMap: _exceptionFns,
    );
    return ConfigurationProfile.fromJson(response);
  }

  /// Creates a deployment strategy that defines important criteria for rolling
  /// out your configuration to the designated targets. A deployment strategy
  /// includes the overall duration required, a percentage of targets to receive
  /// the deployment during each interval, an algorithm that defines how
  /// percentage grows, and bake time.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ServiceQuotaExceededException].
  ///
  /// Parameter [deploymentDurationInMinutes] :
  /// Total amount of time for a deployment to last.
  /// <note>
  /// AppConfig Agent supports deploying feature flag or free-form configuration
  /// data to specific segments or individual users during a gradual rollout.
  /// Entity-based gradual deployments ensure that once a user or segment
  /// receives a configuration version, they continue to receive that same
  /// version throughout the deployment period, regardless of which compute
  /// resource serves their requests. For more information, see <a
  /// href="https://docs.aws.amazon.com/appconfig/latest/userguide/appconfig-agent-how-to-use.html#appconfig-entity-based-gradual-deployments">Using
  /// AppConfig Agent for user-based or entity-based gradual deployments</a>
  /// </note>
  ///
  /// Parameter [growthFactor] :
  /// The percentage of targets to receive a deployed configuration during each
  /// interval.
  ///
  /// Parameter [name] :
  /// A name for the deployment strategy.
  ///
  /// Parameter [description] :
  /// A description of the deployment strategy.
  ///
  /// Parameter [finalBakeTimeInMinutes] :
  /// Specifies the amount of time AppConfig monitors for Amazon CloudWatch
  /// alarms after the configuration has been deployed to 100% of its targets,
  /// before considering the deployment to be complete. If an alarm is triggered
  /// during this time, AppConfig rolls back the deployment. You must configure
  /// permissions for AppConfig to roll back based on CloudWatch alarms. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/appconfig/latest/userguide/getting-started-with-appconfig-cloudwatch-alarms-permissions.html">Configuring
  /// permissions for rollback based on Amazon CloudWatch alarms</a> in the
  /// <i>AppConfig User Guide</i>.
  ///
  /// Parameter [growthType] :
  /// The algorithm used to define how percentage grows over time. AppConfig
  /// supports the following growth types:
  ///
  /// <b>Linear</b>: For this type, AppConfig processes the deployment by
  /// dividing the total number of targets by the value specified for <code>Step
  /// percentage</code>. For example, a linear deployment that uses a <code>Step
  /// percentage</code> of 10 deploys the configuration to 10 percent of the
  /// hosts. After those deployments are complete, the system deploys the
  /// configuration to the next 10 percent. This continues until 100% of the
  /// targets have successfully received the configuration.
  ///
  /// <b>Exponential</b>: For this type, AppConfig processes the deployment
  /// exponentially using the following formula: <code>G*(2^N)</code>. In this
  /// formula, <code>G</code> is the growth factor specified by the user and
  /// <code>N</code> is the number of steps until the configuration is deployed
  /// to all targets. For example, if you specify a growth factor of 2, then the
  /// system rolls out the configuration as follows:
  ///
  /// <code>2*(2^0)</code>
  ///
  /// <code>2*(2^1)</code>
  ///
  /// <code>2*(2^2)</code>
  ///
  /// Expressed numerically, the deployment rolls out as follows: 2% of the
  /// targets, 4% of the targets, 8% of the targets, and continues until the
  /// configuration has been deployed to all targets.
  ///
  /// Parameter [replicateTo] :
  /// Save the deployment strategy to a Systems Manager (SSM) document.
  ///
  /// Parameter [tags] :
  /// Metadata to assign to the deployment strategy. Tags help organize and
  /// categorize your AppConfig resources. Each tag consists of a key and an
  /// optional value, both of which you define.
  Future<DeploymentStrategy> createDeploymentStrategy({
    required int deploymentDurationInMinutes,
    required double growthFactor,
    required String name,
    String? description,
    int? finalBakeTimeInMinutes,
    GrowthType? growthType,
    ReplicateTo? replicateTo,
    Map<String, String>? tags,
  }) async {
    _s.validateNumRange(
      'deploymentDurationInMinutes',
      deploymentDurationInMinutes,
      0,
      1440,
      isRequired: true,
    );
    _s.validateNumRange(
      'growthFactor',
      growthFactor,
      1.0,
      100.0,
      isRequired: true,
    );
    _s.validateNumRange(
      'finalBakeTimeInMinutes',
      finalBakeTimeInMinutes,
      0,
      1440,
    );
    final $payload = <String, dynamic>{
      'DeploymentDurationInMinutes': deploymentDurationInMinutes,
      'GrowthFactor': _s.encodeJsonDouble(growthFactor),
      'Name': name,
      if (description != null) 'Description': description,
      if (finalBakeTimeInMinutes != null)
        'FinalBakeTimeInMinutes': finalBakeTimeInMinutes,
      if (growthType != null) 'GrowthType': growthType.value,
      if (replicateTo != null) 'ReplicateTo': replicateTo.value,
      if (tags != null) 'Tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/deploymentstrategies',
      exceptionFnMap: _exceptionFns,
    );
    return DeploymentStrategy.fromJson(response);
  }

  /// Creates an environment. For each application, you define one or more
  /// environments. An environment is a deployment group of AppConfig targets,
  /// such as applications in a <code>Beta</code> or <code>Production</code>
  /// environment. You can also define environments for application
  /// subcomponents such as the <code>Web</code>, <code>Mobile</code> and
  /// <code>Back-end</code> components for your application. You can configure
  /// Amazon CloudWatch alarms for each environment. The system monitors alarms
  /// during a configuration deployment. If an alarm is triggered, the system
  /// rolls back the configuration.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  ///
  /// Parameter [applicationId] :
  /// The application ID.
  ///
  /// Parameter [name] :
  /// A name for the environment.
  ///
  /// Parameter [description] :
  /// A description of the environment.
  ///
  /// Parameter [monitors] :
  /// Amazon CloudWatch alarms to monitor during the deployment process.
  ///
  /// Parameter [tags] :
  /// Metadata to assign to the environment. Tags help organize and categorize
  /// your AppConfig resources. Each tag consists of a key and an optional
  /// value, both of which you define.
  Future<Environment> createEnvironment({
    required String applicationId,
    required String name,
    String? description,
    List<Monitor>? monitors,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'Name': name,
      if (description != null) 'Description': description,
      if (monitors != null) 'Monitors': monitors,
      if (tags != null) 'Tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationId)}/environments',
      exceptionFnMap: _exceptionFns,
    );
    return Environment.fromJson(response);
  }

  /// Creates an experiment definition in AppConfig. An experiment definition
  /// describes the purpose, scope, and operational configuration of an
  /// experiment, including the target audience, feature flag, and treatment
  /// configurations.
  ///
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  ///
  /// Parameter [applicationIdentifier] :
  /// The application ID or name.
  ///
  /// Parameter [audienceRule] :
  /// A rule that defines which users are eligible to be assigned to treatments
  /// during the experiment.
  ///
  /// Parameter [configurationProfileIdentifier] :
  /// The configuration profile ID or name that stores the feature flag.
  ///
  /// Parameter [control] :
  /// The control treatment that represents the baseline experience for
  /// comparison.
  ///
  /// Parameter [environmentIdentifier] :
  /// The environment ID or name where the experiment will run.
  ///
  /// Parameter [flagKey] :
  /// The key of the existing feature flag to use with the experiment.
  ///
  /// Parameter [name] :
  /// A name for the experiment definition.
  ///
  /// Parameter [treatments] :
  /// A list of treatments to evaluate during the experiment. Each treatment
  /// defines a distinct variation compared to the control.
  ///
  /// Parameter [audienceDescription] :
  /// A description of the intended audience for the experiment.
  ///
  /// Parameter [hypothesis] :
  /// A description of the goal or hypothesis the experiment is designed to
  /// validate.
  ///
  /// Parameter [launchCriteria] :
  /// Information about the conditions under which you would launch the winning
  /// treatment.
  ///
  /// Parameter [tags] :
  /// The tags to assign to the experiment definition. Tags help organize and
  /// categorize your AppConfig resources.
  Future<ExperimentDefinition> createExperimentDefinition({
    required String applicationIdentifier,
    required String audienceRule,
    required String configurationProfileIdentifier,
    required TreatmentInput control,
    required String environmentIdentifier,
    required String flagKey,
    required String name,
    required List<TreatmentInput> treatments,
    String? audienceDescription,
    String? hypothesis,
    String? launchCriteria,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'AudienceRule': audienceRule,
      'ConfigurationProfileIdentifier': configurationProfileIdentifier,
      'Control': control,
      'EnvironmentIdentifier': environmentIdentifier,
      'FlagKey': flagKey,
      'Name': name,
      'Treatments': treatments,
      if (audienceDescription != null)
        'AudienceDescription': audienceDescription,
      if (hypothesis != null) 'Hypothesis': hypothesis,
      if (launchCriteria != null) 'LaunchCriteria': launchCriteria,
      if (tags != null) 'Tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationIdentifier)}/experimentdefinitions',
      exceptionFnMap: _exceptionFns,
    );
    return ExperimentDefinition.fromJson(response);
  }

  /// Creates an AppConfig extension. An extension augments your ability to
  /// inject logic or behavior at different points during the AppConfig workflow
  /// of creating or deploying a configuration.
  ///
  /// You can create your own extensions or use the Amazon Web Services authored
  /// extensions provided by AppConfig. For an AppConfig extension that uses
  /// Lambda, you must create a Lambda function to perform any computation and
  /// processing defined in the extension. If you plan to create custom versions
  /// of the Amazon Web Services authored notification extensions, you only need
  /// to specify an Amazon Resource Name (ARN) in the <code>Uri</code> field for
  /// the new extension version.
  ///
  /// <ul>
  /// <li>
  /// For a custom EventBridge notification extension, enter the ARN of the
  /// EventBridge default events in the <code>Uri</code> field.
  /// </li>
  /// <li>
  /// For a custom Amazon SNS notification extension, enter the ARN of an Amazon
  /// SNS topic in the <code>Uri</code> field.
  /// </li>
  /// <li>
  /// For a custom Amazon SQS notification extension, enter the ARN of an Amazon
  /// SQS message queue in the <code>Uri</code> field.
  /// </li>
  /// </ul>
  /// For more information about extensions, see <a
  /// href="https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html">Extending
  /// workflows</a> in the <i>AppConfig User Guide</i>.
  ///
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ServiceQuotaExceededException].
  ///
  /// Parameter [actions] :
  /// The actions defined in the extension.
  ///
  /// Parameter [name] :
  /// A name for the extension. Each extension name in your account must be
  /// unique. Extension versions use the same name.
  ///
  /// Parameter [description] :
  /// Information about the extension.
  ///
  /// Parameter [latestVersionNumber] :
  /// You can omit this field when you create an extension. When you create a
  /// new version, specify the most recent current version number. For example,
  /// you create version 3, enter 2 for this field.
  ///
  /// Parameter [parameters] :
  /// The parameters accepted by the extension. You specify parameter values
  /// when you associate the extension to an AppConfig resource by using the
  /// <code>CreateExtensionAssociation</code> API action. For Lambda extension
  /// actions, these parameters are included in the Lambda request object.
  ///
  /// Parameter [tags] :
  /// Adds one or more tags for the specified extension. Tags are metadata that
  /// help you categorize resources in different ways, for example, by purpose,
  /// owner, or environment. Each tag consists of a key and an optional value,
  /// both of which you define.
  Future<Extension> createExtension({
    required Map<ActionPoint, List<Action>> actions,
    required String name,
    String? description,
    int? latestVersionNumber,
    Map<String, Parameter>? parameters,
    Map<String, String>? tags,
  }) async {
    final headers = <String, String>{
      if (latestVersionNumber != null)
        'Latest-Version-Number': latestVersionNumber.toString(),
    };
    final $payload = <String, dynamic>{
      'Actions': actions.map((k, e) => MapEntry(k.value, e)),
      'Name': name,
      if (description != null) 'Description': description,
      if (parameters != null) 'Parameters': parameters,
      if (tags != null) 'Tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/extensions',
      headers: headers,
      exceptionFnMap: _exceptionFns,
    );
    return Extension.fromJson(response);
  }

  /// When you create an extension or configure an Amazon Web Services authored
  /// extension, you associate the extension with an AppConfig application,
  /// environment, or configuration profile. For example, you can choose to run
  /// the <code>AppConfig deployment events to Amazon SNS</code> Amazon Web
  /// Services authored extension and receive notifications on an Amazon SNS
  /// topic anytime a configuration deployment is started for a specific
  /// application. Defining which extension to associate with an AppConfig
  /// resource is called an <i>extension association</i>. An extension
  /// association is a specified relationship between an extension and an
  /// AppConfig resource, such as an application or a configuration profile. For
  /// more information about extensions and associations, see <a
  /// href="https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html">Extending
  /// workflows</a> in the <i>AppConfig User Guide</i>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  ///
  /// Parameter [extensionIdentifier] :
  /// The name, the ID, or the Amazon Resource Name (ARN) of the extension.
  ///
  /// Parameter [resourceIdentifier] :
  /// The ARN of an application, configuration profile, or environment.
  ///
  /// Parameter [extensionVersionNumber] :
  /// The version number of the extension. If not specified, AppConfig uses the
  /// maximum version of the extension.
  ///
  /// Parameter [parameters] :
  /// The parameter names and values defined in the extensions. Extension
  /// parameters marked <code>Required</code> must be entered for this field.
  ///
  /// Parameter [tags] :
  /// Adds one or more tags for the specified extension association. Tags are
  /// metadata that help you categorize resources in different ways, for
  /// example, by purpose, owner, or environment. Each tag consists of a key and
  /// an optional value, both of which you define.
  Future<ExtensionAssociation> createExtensionAssociation({
    required String extensionIdentifier,
    required String resourceIdentifier,
    int? extensionVersionNumber,
    Map<String, String>? parameters,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'ExtensionIdentifier': extensionIdentifier,
      'ResourceIdentifier': resourceIdentifier,
      if (extensionVersionNumber != null)
        'ExtensionVersionNumber': extensionVersionNumber,
      if (parameters != null) 'Parameters': parameters,
      if (tags != null) 'Tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/extensionassociations',
      exceptionFnMap: _exceptionFns,
    );
    return ExtensionAssociation.fromJson(response);
  }

  /// Creates a new configuration in the AppConfig hosted configuration store.
  /// If you're creating a feature flag, we recommend you familiarize yourself
  /// with the JSON schema for feature flag data. For more information, see <a
  /// href="https://docs.aws.amazon.com/appconfig/latest/userguide/appconfig-type-reference-feature-flags.html">Type
  /// reference for AWS.AppConfig.FeatureFlags</a> in the <i>AppConfig User
  /// Guide</i>.
  ///
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [PayloadTooLargeException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  ///
  /// Parameter [applicationId] :
  /// The application ID.
  ///
  /// Parameter [configurationProfileId] :
  /// The configuration profile ID.
  ///
  /// Parameter [content] :
  /// The configuration data, as bytes.
  /// <note>
  /// AppConfig accepts any type of data, including text formats like JSON or
  /// TOML, or binary formats like protocol buffers or compressed data.
  /// </note>
  ///
  /// Parameter [contentType] :
  /// A standard MIME type describing the format of the configuration content.
  /// For more information, see <a
  /// href="https://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.17">Content-Type</a>.
  ///
  /// Parameter [description] :
  /// A description of the configuration.
  /// <note>
  /// Due to HTTP limitations, this field only supports ASCII characters.
  /// </note>
  ///
  /// Parameter [latestVersionNumber] :
  /// An optional locking token used to prevent race conditions from overwriting
  /// configuration updates when creating a new version. To ensure your data is
  /// not overwritten when creating multiple hosted configuration versions in
  /// rapid succession, specify the version number of the latest hosted
  /// configuration version.
  ///
  /// Parameter [versionLabel] :
  /// An optional, user-defined label for the AppConfig hosted configuration
  /// version. This value must contain at least one non-numeric character. For
  /// example, "v2.2.0".
  Future<HostedConfigurationVersion> createHostedConfigurationVersion({
    required String applicationId,
    required String configurationProfileId,
    required Uint8List content,
    required String contentType,
    String? description,
    int? latestVersionNumber,
    String? versionLabel,
  }) async {
    final headers = <String, String>{
      'Content-Type': contentType.toString(),
      if (description != null) 'Description': description.toString(),
      if (latestVersionNumber != null)
        'Latest-Version-Number': latestVersionNumber.toString(),
      if (versionLabel != null) 'VersionLabel': versionLabel.toString(),
    };
    final response = await _protocol.sendRaw(
      payload: content,
      method: 'POST',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationId)}/configurationprofiles/${Uri.encodeComponent(configurationProfileId)}/hostedconfigurationversions',
      headers: headers,
      exceptionFnMap: _exceptionFns,
    );
    return HostedConfigurationVersion(
      content: await response.stream.toBytes(),
      applicationId:
          _s.extractHeaderStringValue(response.headers, 'Application-Id'),
      configurationProfileId: _s.extractHeaderStringValue(
          response.headers, 'Configuration-Profile-Id'),
      contentType:
          _s.extractHeaderStringValue(response.headers, 'Content-Type'),
      description: _s.extractHeaderStringValue(response.headers, 'Description'),
      kmsKeyArn: _s.extractHeaderStringValue(response.headers, 'KmsKeyArn'),
      versionLabel:
          _s.extractHeaderStringValue(response.headers, 'VersionLabel'),
      versionNumber:
          _s.extractHeaderIntValue(response.headers, 'Version-Number'),
    );
  }

  /// Deletes an application.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The ID of the application to delete.
  Future<void> deleteApplication({
    required String applicationId,
  }) async {
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/applications/${Uri.encodeComponent(applicationId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes a configuration profile.
  ///
  /// To prevent users from unintentionally deleting actively-used configuration
  /// profiles, enable <a
  /// href="https://docs.aws.amazon.com/appconfig/latest/userguide/deletion-protection.html">deletion
  /// protection</a>.
  ///
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The application ID that includes the configuration profile you want to
  /// delete.
  ///
  /// Parameter [configurationProfileId] :
  /// The ID of the configuration profile you want to delete.
  ///
  /// Parameter [deletionProtectionCheck] :
  /// A parameter to configure deletion protection. Deletion protection prevents
  /// a user from deleting a configuration profile if your application has
  /// called either <a
  /// href="https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_GetLatestConfiguration.html">GetLatestConfiguration</a>
  /// or for the configuration profile during the specified interval.
  ///
  /// This parameter supports the following values:
  ///
  /// <ul>
  /// <li>
  /// <code>BYPASS</code>: Instructs AppConfig to bypass the deletion protection
  /// check and delete a configuration profile even if deletion protection would
  /// have otherwise prevented it.
  /// </li>
  /// <li>
  /// <code>APPLY</code>: Instructs the deletion protection check to run, even
  /// if deletion protection is disabled at the account level.
  /// <code>APPLY</code> also forces the deletion protection check to run
  /// against resources created in the past hour, which are normally excluded
  /// from deletion protection checks.
  /// </li>
  /// <li>
  /// <code>ACCOUNT_DEFAULT</code>: The default setting, which instructs
  /// AppConfig to implement the deletion protection value specified in the
  /// <code>UpdateAccountSettings</code> API.
  /// </li>
  /// </ul>
  Future<void> deleteConfigurationProfile({
    required String applicationId,
    required String configurationProfileId,
    DeletionProtectionCheck? deletionProtectionCheck,
  }) async {
    final headers = <String, String>{
      if (deletionProtectionCheck != null)
        'x-amzn-deletion-protection-check': deletionProtectionCheck.value,
    };
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationId)}/configurationprofiles/${Uri.encodeComponent(configurationProfileId)}',
      headers: headers,
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes a deployment strategy.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [deploymentStrategyId] :
  /// The ID of the deployment strategy you want to delete.
  Future<void> deleteDeploymentStrategy({
    required String deploymentStrategyId,
  }) async {
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/deployementstrategies/${Uri.encodeComponent(deploymentStrategyId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes an environment.
  ///
  /// To prevent users from unintentionally deleting actively-used environments,
  /// enable <a
  /// href="https://docs.aws.amazon.com/appconfig/latest/userguide/deletion-protection.html">deletion
  /// protection</a>.
  ///
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The application ID that includes the environment that you want to delete.
  ///
  /// Parameter [environmentId] :
  /// The ID of the environment that you want to delete.
  ///
  /// Parameter [deletionProtectionCheck] :
  /// A parameter to configure deletion protection. Deletion protection prevents
  /// a user from deleting an environment if your application called either <a
  /// href="https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_GetLatestConfiguration.html">GetLatestConfiguration</a>
  /// or in the environment during the specified interval.
  ///
  /// This parameter supports the following values:
  ///
  /// <ul>
  /// <li>
  /// <code>BYPASS</code>: Instructs AppConfig to bypass the deletion protection
  /// check and delete a configuration profile even if deletion protection would
  /// have otherwise prevented it.
  /// </li>
  /// <li>
  /// <code>APPLY</code>: Instructs the deletion protection check to run, even
  /// if deletion protection is disabled at the account level.
  /// <code>APPLY</code> also forces the deletion protection check to run
  /// against resources created in the past hour, which are normally excluded
  /// from deletion protection checks.
  /// </li>
  /// <li>
  /// <code>ACCOUNT_DEFAULT</code>: The default setting, which instructs
  /// AppConfig to implement the deletion protection value specified in the
  /// <code>UpdateAccountSettings</code> API.
  /// </li>
  /// </ul>
  Future<void> deleteEnvironment({
    required String applicationId,
    required String environmentId,
    DeletionProtectionCheck? deletionProtectionCheck,
  }) async {
    final headers = <String, String>{
      if (deletionProtectionCheck != null)
        'x-amzn-deletion-protection-check': deletionProtectionCheck.value,
    };
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationId)}/environments/${Uri.encodeComponent(environmentId)}',
      headers: headers,
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes an experiment definition. You can archive the definition to hide
  /// it from the active list while preserving it for future reference, or
  /// permanently delete it along with all associated run history.
  ///
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationIdentifier] :
  /// The application ID or name.
  ///
  /// Parameter [experimentDefinitionIdentifier] :
  /// The experiment definition ID or name.
  ///
  /// Parameter [deleteType] :
  /// The type of deletion to perform. Valid values include archive (hide but
  /// preserve) and permanent (delete permanently).
  Future<void> deleteExperimentDefinition({
    required String applicationIdentifier,
    required String experimentDefinitionIdentifier,
    DeleteType? deleteType,
  }) async {
    final $query = <String, List<String>>{
      if (deleteType != null) 'delete_type': [deleteType.value],
    };
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationIdentifier)}/experimentdefinitions/${Uri.encodeComponent(experimentDefinitionIdentifier)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes an AppConfig extension. You must delete all associations to an
  /// extension before you delete the extension.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [extensionIdentifier] :
  /// The name, ID, or Amazon Resource Name (ARN) of the extension you want to
  /// delete.
  ///
  /// Parameter [versionNumber] :
  /// A specific version of an extension to delete. If omitted, the highest
  /// version is deleted.
  Future<void> deleteExtension({
    required String extensionIdentifier,
    int? versionNumber,
  }) async {
    final $query = <String, List<String>>{
      if (versionNumber != null) 'version': [versionNumber.toString()],
    };
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/extensions/${Uri.encodeComponent(extensionIdentifier)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes an extension association. This action doesn't delete extensions
  /// defined in the association.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [extensionAssociationId] :
  /// The ID of the extension association to delete.
  Future<void> deleteExtensionAssociation({
    required String extensionAssociationId,
  }) async {
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/extensionassociations/${Uri.encodeComponent(extensionAssociationId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes a version of a configuration from the AppConfig hosted
  /// configuration store.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The application ID.
  ///
  /// Parameter [configurationProfileId] :
  /// The configuration profile ID.
  ///
  /// Parameter [versionNumber] :
  /// The versions number to delete.
  Future<void> deleteHostedConfigurationVersion({
    required String applicationId,
    required String configurationProfileId,
    required int versionNumber,
  }) async {
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationId)}/configurationprofiles/${Uri.encodeComponent(configurationProfileId)}/hostedconfigurationversions/${Uri.encodeComponent(versionNumber.toString())}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Returns information about the status of the
  /// <code>DeletionProtection</code> parameter.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  Future<AccountSettings> getAccountSettings() async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/settings',
      exceptionFnMap: _exceptionFns,
    );
    return AccountSettings.fromJson(response);
  }

  /// Retrieves information about an application.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The ID of the application you want to get.
  Future<Application> getApplication({
    required String applicationId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/applications/${Uri.encodeComponent(applicationId)}',
      exceptionFnMap: _exceptionFns,
    );
    return Application.fromJson(response);
  }

  /// (Deprecated) Retrieves the latest deployed configuration.
  /// <important>
  /// Note the following important information.
  ///
  /// <ul>
  /// <li>
  /// This API action is deprecated. Calls to receive configuration data should
  /// use the <a
  /// href="https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_StartConfigurationSession.html">StartConfigurationSession</a>
  /// and <a
  /// href="https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_GetLatestConfiguration.html">GetLatestConfiguration</a>
  /// APIs instead.
  /// </li>
  /// <li>
  /// <a>GetConfiguration</a> is a priced call. For more information, see <a
  /// href="https://aws.amazon.com/systems-manager/pricing/">Pricing</a>.
  /// </li>
  /// </ul> </important>
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [application] :
  /// The application to get. Specify either the application name or the
  /// application ID.
  ///
  /// Parameter [clientId] :
  /// The clientId parameter in the following command is a unique,
  /// user-specified ID to identify the client for the configuration. This ID
  /// enables AppConfig to deploy the configuration in intervals, as defined in
  /// the deployment strategy.
  ///
  /// Parameter [configuration] :
  /// The configuration to get. Specify either the configuration name or the
  /// configuration ID.
  ///
  /// Parameter [environment] :
  /// The environment to get. Specify either the environment name or the
  /// environment ID.
  ///
  /// Parameter [clientConfigurationVersion] :
  /// The configuration version returned in the most recent
  /// <a>GetConfiguration</a> response.
  /// <important>
  /// AppConfig uses the value of the <code>ClientConfigurationVersion</code>
  /// parameter to identify the configuration version on your clients. If you
  /// don’t send <code>ClientConfigurationVersion</code> with each call to
  /// <a>GetConfiguration</a>, your clients receive the current configuration.
  /// You are charged each time your clients receive a configuration.
  ///
  /// To avoid excess charges, we recommend you use the <a
  /// href="https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/StartConfigurationSession.html">StartConfigurationSession</a>
  /// and <a
  /// href="https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/GetLatestConfiguration.html">GetLatestConfiguration</a>
  /// APIs, which track the client configuration version on your behalf. If you
  /// choose to continue using <a>GetConfiguration</a>, we recommend that you
  /// include the <code>ClientConfigurationVersion</code> value with every call
  /// to <a>GetConfiguration</a>. The value to use for
  /// <code>ClientConfigurationVersion</code> comes from the
  /// <code>ConfigurationVersion</code> attribute returned by
  /// <a>GetConfiguration</a> when there is new or updated data, and should be
  /// saved for subsequent calls to <a>GetConfiguration</a>.
  /// </important>
  /// For more information about working with configurations, see <a
  /// href="http://docs.aws.amazon.com/appconfig/latest/userguide/retrieving-feature-flags.html">Retrieving
  /// feature flags and configuration data in AppConfig</a> in the <i>AppConfig
  /// User Guide</i>.
  Future<Configuration> getConfiguration({
    required String application,
    required String clientId,
    required String configuration,
    required String environment,
    String? clientConfigurationVersion,
  }) async {
    final $query = <String, List<String>>{
      'client_id': [clientId],
      if (clientConfigurationVersion != null)
        'client_configuration_version': [clientConfigurationVersion],
    };
    final response = await _protocol.sendRaw(
      payload: null,
      method: 'GET',
      requestUri:
          '/applications/${Uri.encodeComponent(application)}/environments/${Uri.encodeComponent(environment)}/configurations/${Uri.encodeComponent(configuration)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return Configuration(
      content: await response.stream.toBytes(),
      configurationVersion: _s.extractHeaderStringValue(
          response.headers, 'Configuration-Version'),
      contentType:
          _s.extractHeaderStringValue(response.headers, 'Content-Type'),
    );
  }

  /// Retrieves information about a configuration profile.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The ID of the application that includes the configuration profile you want
  /// to get.
  ///
  /// Parameter [configurationProfileId] :
  /// The ID of the configuration profile that you want to get.
  Future<ConfigurationProfile> getConfigurationProfile({
    required String applicationId,
    required String configurationProfileId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationId)}/configurationprofiles/${Uri.encodeComponent(configurationProfileId)}',
      exceptionFnMap: _exceptionFns,
    );
    return ConfigurationProfile.fromJson(response);
  }

  /// Retrieves information about a configuration deployment.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The ID of the application that includes the deployment you want to get.
  ///
  /// Parameter [deploymentNumber] :
  /// The sequence number of the deployment.
  ///
  /// Parameter [environmentId] :
  /// The ID of the environment that includes the deployment you want to get.
  Future<Deployment> getDeployment({
    required String applicationId,
    required int deploymentNumber,
    required String environmentId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationId)}/environments/${Uri.encodeComponent(environmentId)}/deployments/${Uri.encodeComponent(deploymentNumber.toString())}',
      exceptionFnMap: _exceptionFns,
    );
    return Deployment.fromJson(response);
  }

  /// Retrieves information about a deployment strategy. A deployment strategy
  /// defines important criteria for rolling out your configuration to the
  /// designated targets. A deployment strategy includes the overall duration
  /// required, a percentage of targets to receive the deployment during each
  /// interval, an algorithm that defines how percentage grows, and bake time.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [deploymentStrategyId] :
  /// The ID of the deployment strategy to get.
  Future<DeploymentStrategy> getDeploymentStrategy({
    required String deploymentStrategyId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/deploymentstrategies/${Uri.encodeComponent(deploymentStrategyId)}',
      exceptionFnMap: _exceptionFns,
    );
    return DeploymentStrategy.fromJson(response);
  }

  /// Retrieves information about an environment. An environment is a deployment
  /// group of AppConfig applications, such as applications in a
  /// <code>Production</code> environment or in an <code>EU_Region</code>
  /// environment. Each configuration deployment targets an environment. You can
  /// enable one or more Amazon CloudWatch alarms for an environment. If an
  /// alarm is triggered during a deployment, AppConfig roles back the
  /// configuration.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The ID of the application that includes the environment you want to get.
  ///
  /// Parameter [environmentId] :
  /// The ID of the environment that you want to get.
  Future<Environment> getEnvironment({
    required String applicationId,
    required String environmentId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationId)}/environments/${Uri.encodeComponent(environmentId)}',
      exceptionFnMap: _exceptionFns,
    );
    return Environment.fromJson(response);
  }

  /// Retrieves information about an experiment definition.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationIdentifier] :
  /// The application ID or name.
  ///
  /// Parameter [experimentDefinitionIdentifier] :
  /// The experiment definition ID or name.
  Future<ExperimentDefinition> getExperimentDefinition({
    required String applicationIdentifier,
    required String experimentDefinitionIdentifier,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationIdentifier)}/experimentdefinitions/${Uri.encodeComponent(experimentDefinitionIdentifier)}',
      exceptionFnMap: _exceptionFns,
    );
    return ExperimentDefinition.fromJson(response);
  }

  /// Retrieves information about an experiment run, including its status, start
  /// time, and exposure settings.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationIdentifier] :
  /// The application ID or name.
  ///
  /// Parameter [experimentDefinitionIdentifier] :
  /// The experiment definition ID or name.
  ///
  /// Parameter [run] :
  /// The run number to retrieve.
  Future<ExperimentRun> getExperimentRun({
    required String applicationIdentifier,
    required String experimentDefinitionIdentifier,
    required int run,
  }) async {
    _s.validateNumRange(
      'run',
      run,
      1,
      1152921504606846976,
      isRequired: true,
    );
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationIdentifier)}/experimentdefinitions/${Uri.encodeComponent(experimentDefinitionIdentifier)}/experimentruns/${Uri.encodeComponent(run.toString())}',
      exceptionFnMap: _exceptionFns,
    );
    return ExperimentRun.fromJson(response);
  }

  /// Returns information about an AppConfig extension.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [extensionIdentifier] :
  /// The name, the ID, or the Amazon Resource Name (ARN) of the extension.
  ///
  /// Parameter [versionNumber] :
  /// The extension version number. If no version number was defined, AppConfig
  /// uses the highest version.
  Future<Extension> getExtension({
    required String extensionIdentifier,
    int? versionNumber,
  }) async {
    final $query = <String, List<String>>{
      if (versionNumber != null) 'version_number': [versionNumber.toString()],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/extensions/${Uri.encodeComponent(extensionIdentifier)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return Extension.fromJson(response);
  }

  /// Returns information about an AppConfig extension association. For more
  /// information about extensions and associations, see <a
  /// href="https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html">Extending
  /// workflows</a> in the <i>AppConfig User Guide</i>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [extensionAssociationId] :
  /// The extension association ID to get.
  Future<ExtensionAssociation> getExtensionAssociation({
    required String extensionAssociationId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/extensionassociations/${Uri.encodeComponent(extensionAssociationId)}',
      exceptionFnMap: _exceptionFns,
    );
    return ExtensionAssociation.fromJson(response);
  }

  /// Retrieves information about a specific configuration version.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The application ID.
  ///
  /// Parameter [configurationProfileId] :
  /// The configuration profile ID.
  ///
  /// Parameter [versionNumber] :
  /// The version.
  Future<HostedConfigurationVersion> getHostedConfigurationVersion({
    required String applicationId,
    required String configurationProfileId,
    required int versionNumber,
  }) async {
    final response = await _protocol.sendRaw(
      payload: null,
      method: 'GET',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationId)}/configurationprofiles/${Uri.encodeComponent(configurationProfileId)}/hostedconfigurationversions/${Uri.encodeComponent(versionNumber.toString())}',
      exceptionFnMap: _exceptionFns,
    );
    return HostedConfigurationVersion(
      content: await response.stream.toBytes(),
      applicationId:
          _s.extractHeaderStringValue(response.headers, 'Application-Id'),
      configurationProfileId: _s.extractHeaderStringValue(
          response.headers, 'Configuration-Profile-Id'),
      contentType:
          _s.extractHeaderStringValue(response.headers, 'Content-Type'),
      description: _s.extractHeaderStringValue(response.headers, 'Description'),
      kmsKeyArn: _s.extractHeaderStringValue(response.headers, 'KmsKeyArn'),
      versionLabel:
          _s.extractHeaderStringValue(response.headers, 'VersionLabel'),
      versionNumber:
          _s.extractHeaderIntValue(response.headers, 'Version-Number'),
    );
  }

  /// Lists all applications in your Amazon Web Services account.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return for this call. The call also returns
  /// a token that you can specify in a subsequent call to get the next set of
  /// results.
  ///
  /// Parameter [nextToken] :
  /// A token to start the list. Next token is a pagination token generated by
  /// AppConfig to describe what page the previous List call ended on. For the
  /// first List request, the nextToken should not be set. On subsequent calls,
  /// the nextToken parameter should be set to the previous responses nextToken
  /// value. Use this token to get the next set of results.
  Future<Applications> listApplications({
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
      if (maxResults != null) 'max_results': [maxResults.toString()],
      if (nextToken != null) 'next_token': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/applications',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return Applications.fromJson(response);
  }

  /// Lists the configuration profiles for an application.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The application ID.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return for this call. The call also returns
  /// a token that you can specify in a subsequent call to get the next set of
  /// results.
  ///
  /// Parameter [nextToken] :
  /// A token to start the list. Use this token to get the next set of results.
  ///
  /// Parameter [type] :
  /// A filter based on the type of configurations that the configuration
  /// profile contains. A configuration can be a feature flag or a freeform
  /// configuration.
  Future<ConfigurationProfiles> listConfigurationProfiles({
    required String applicationId,
    int? maxResults,
    String? nextToken,
    String? type,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      50,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'max_results': [maxResults.toString()],
      if (nextToken != null) 'next_token': [nextToken],
      if (type != null) 'type': [type],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationId)}/configurationprofiles',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ConfigurationProfiles.fromJson(response);
  }

  /// Lists the deployments for an environment in descending deployment number
  /// order.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The application ID.
  ///
  /// Parameter [environmentId] :
  /// The environment ID.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items that may be returned for this call. If there
  /// are items that have not yet been returned, the response will include a
  /// non-null <code>NextToken</code> that you can provide in a subsequent call
  /// to get the next set of results.
  ///
  /// Parameter [nextToken] :
  /// The token returned by a prior call to this operation indicating the next
  /// set of results to be returned. If not specified, the operation will return
  /// the first set of results.
  Future<Deployments> listDeployments({
    required String applicationId,
    required String environmentId,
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
      if (maxResults != null) 'max_results': [maxResults.toString()],
      if (nextToken != null) 'next_token': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationId)}/environments/${Uri.encodeComponent(environmentId)}/deployments',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return Deployments.fromJson(response);
  }

  /// Lists deployment strategies.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return for this call. The call also returns
  /// a token that you can specify in a subsequent call to get the next set of
  /// results.
  ///
  /// Parameter [nextToken] :
  /// A token to start the list. Use this token to get the next set of results.
  Future<DeploymentStrategies> listDeploymentStrategies({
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
      if (maxResults != null) 'max_results': [maxResults.toString()],
      if (nextToken != null) 'next_token': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/deploymentstrategies',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return DeploymentStrategies.fromJson(response);
  }

  /// Lists the environments for an application.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The application ID.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return for this call. The call also returns
  /// a token that you can specify in a subsequent call to get the next set of
  /// results.
  ///
  /// Parameter [nextToken] :
  /// A token to start the list. Use this token to get the next set of results.
  Future<Environments> listEnvironments({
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
      if (maxResults != null) 'max_results': [maxResults.toString()],
      if (nextToken != null) 'next_token': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationId)}/environments',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return Environments.fromJson(response);
  }

  /// Lists the experiment definitions for an account. You can filter results by
  /// application, configuration profile, environment, or status.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationIdentifier] :
  /// The application ID or name to filter results.
  ///
  /// Parameter [configurationProfileIdentifier] :
  /// The configuration profile ID or name to filter results.
  ///
  /// Parameter [environmentIdentifier] :
  /// The environment ID or name to filter results.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return for this call.
  ///
  /// Parameter [nextToken] :
  /// A token to start the list from a previously truncated response.
  ///
  /// Parameter [status] :
  /// A filter for the experiment definition status.
  Future<ExperimentDefinitions> listExperimentDefinitions({
    String? applicationIdentifier,
    String? configurationProfileIdentifier,
    String? environmentIdentifier,
    int? maxResults,
    String? nextToken,
    ExperimentDefinitionStatus? status,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      50,
    );
    final $query = <String, List<String>>{
      if (applicationIdentifier != null)
        'application_identifier': [applicationIdentifier],
      if (configurationProfileIdentifier != null)
        'configuration_profile_identifier': [configurationProfileIdentifier],
      if (environmentIdentifier != null)
        'environment_identifier': [environmentIdentifier],
      if (maxResults != null) 'max_results': [maxResults.toString()],
      if (nextToken != null) 'next_token': [nextToken],
      if (status != null) 'status': [status.value],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/experimentdefinitions',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ExperimentDefinitions.fromJson(response);
  }

  /// Lists the events for a specified experiment run. Events provide a timeline
  /// of actions and state changes that occurred during the run.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationIdentifier] :
  /// The application ID or name.
  ///
  /// Parameter [experimentDefinitionIdentifier] :
  /// The experiment definition ID or name.
  ///
  /// Parameter [run] :
  /// The run number.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return.
  ///
  /// Parameter [nextToken] :
  /// A token to start the list from a previously truncated response.
  Future<ExperimentRunEvents> listExperimentRunEvents({
    required String applicationIdentifier,
    required String experimentDefinitionIdentifier,
    required int run,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'run',
      run,
      1,
      1152921504606846976,
      isRequired: true,
    );
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      50,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'max_results': [maxResults.toString()],
      if (nextToken != null) 'next_token': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationIdentifier)}/experimentdefinitions/${Uri.encodeComponent(experimentDefinitionIdentifier)}/experimentruns/${Uri.encodeComponent(run.toString())}/events',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ExperimentRunEvents.fromJson(response);
  }

  /// Lists the experiment runs for a specified experiment definition. You can
  /// filter by status.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationIdentifier] :
  /// The application ID or name.
  ///
  /// Parameter [experimentDefinitionIdentifier] :
  /// The experiment definition ID or name.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return.
  ///
  /// Parameter [nextToken] :
  /// A token to start the list from a previously truncated response.
  ///
  /// Parameter [status] :
  /// A filter for the experiment run status.
  Future<ExperimentRuns> listExperimentRuns({
    required String applicationIdentifier,
    required String experimentDefinitionIdentifier,
    int? maxResults,
    String? nextToken,
    ExperimentRunStatus? status,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      50,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'max_results': [maxResults.toString()],
      if (nextToken != null) 'next_token': [nextToken],
      if (status != null) 'status': [status.value],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationIdentifier)}/experimentdefinitions/${Uri.encodeComponent(experimentDefinitionIdentifier)}/experimentruns',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ExperimentRuns.fromJson(response);
  }

  /// Lists all AppConfig extension associations in the account. For more
  /// information about extensions and associations, see <a
  /// href="https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html">Extending
  /// workflows</a> in the <i>AppConfig User Guide</i>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  ///
  /// Parameter [extensionIdentifier] :
  /// The name, the ID, or the Amazon Resource Name (ARN) of the extension.
  ///
  /// Parameter [extensionVersionNumber] :
  /// The version number for the extension defined in the association.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return for this call. The call also returns
  /// a token that you can specify in a subsequent call to get the next set of
  /// results.
  ///
  /// Parameter [nextToken] :
  /// A token to start the list. Use this token to get the next set of results
  /// or pass null to get the first set of results.
  ///
  /// Parameter [resourceIdentifier] :
  /// The ARN of an application, configuration profile, or environment.
  Future<ExtensionAssociations> listExtensionAssociations({
    String? extensionIdentifier,
    int? extensionVersionNumber,
    int? maxResults,
    String? nextToken,
    String? resourceIdentifier,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      50,
    );
    final $query = <String, List<String>>{
      if (extensionIdentifier != null)
        'extension_identifier': [extensionIdentifier],
      if (extensionVersionNumber != null)
        'extension_version_number': [extensionVersionNumber.toString()],
      if (maxResults != null) 'max_results': [maxResults.toString()],
      if (nextToken != null) 'next_token': [nextToken],
      if (resourceIdentifier != null)
        'resource_identifier': [resourceIdentifier],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/extensionassociations',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ExtensionAssociations.fromJson(response);
  }

  /// Lists all custom and Amazon Web Services authored AppConfig extensions in
  /// the account. For more information about extensions, see <a
  /// href="https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html">Extending
  /// workflows</a> in the <i>AppConfig User Guide</i>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return for this call. The call also returns
  /// a token that you can specify in a subsequent call to get the next set of
  /// results.
  ///
  /// Parameter [name] :
  /// The extension name.
  ///
  /// Parameter [nextToken] :
  /// A token to start the list. Use this token to get the next set of results.
  Future<Extensions> listExtensions({
    int? maxResults,
    String? name,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      50,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'max_results': [maxResults.toString()],
      if (name != null) 'name': [name],
      if (nextToken != null) 'next_token': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/extensions',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return Extensions.fromJson(response);
  }

  /// Lists configurations stored in the AppConfig hosted configuration store by
  /// version.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The application ID.
  ///
  /// Parameter [configurationProfileId] :
  /// The configuration profile ID.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return for this call. If
  /// <code>MaxResults</code> is not provided in the call, AppConfig returns the
  /// maximum of 50. The call also returns a token that you can specify in a
  /// subsequent call to get the next set of results.
  ///
  /// Parameter [nextToken] :
  /// A token to start the list. Use this token to get the next set of results.
  ///
  /// Parameter [versionLabel] :
  /// An optional filter that can be used to specify the version label of an
  /// AppConfig hosted configuration version. This parameter supports filtering
  /// by prefix using a wildcard, for example "v2*". If you don't specify an
  /// asterisk at the end of the value, only an exact match is returned.
  Future<HostedConfigurationVersions> listHostedConfigurationVersions({
    required String applicationId,
    required String configurationProfileId,
    int? maxResults,
    String? nextToken,
    String? versionLabel,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      50,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'max_results': [maxResults.toString()],
      if (nextToken != null) 'next_token': [nextToken],
      if (versionLabel != null) 'version_label': [versionLabel],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationId)}/configurationprofiles/${Uri.encodeComponent(configurationProfileId)}/hostedconfigurationversions',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return HostedConfigurationVersions.fromJson(response);
  }

  /// Retrieves the list of key-value tags assigned to the resource.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceArn] :
  /// The resource ARN.
  Future<ResourceTags> listTagsForResource({
    required String resourceArn,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/tags/${Uri.encodeComponent(resourceArn)}',
      exceptionFnMap: _exceptionFns,
    );
    return ResourceTags.fromJson(response);
  }

  /// Starts a deployment.
  /// <note>
  /// AppConfig Agent supports deploying feature flag or free-form configuration
  /// data to specific segments or individual users during a gradual rollout.
  /// Entity-based gradual deployments ensure that once a user or segment
  /// receives a configuration version, they continue to receive that same
  /// version throughout the deployment period, regardless of which compute
  /// resource serves their requests. For more information, see <a
  /// href="https://docs.aws.amazon.com/appconfig/latest/userguide/appconfig-agent-how-to-use.html#appconfig-entity-based-gradual-deployments">Using
  /// AppConfig Agent for user-based or entity-based gradual deployments</a>
  /// </note>
  ///
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The application ID.
  ///
  /// Parameter [configurationProfileId] :
  /// The configuration profile ID.
  ///
  /// Parameter [configurationVersion] :
  /// The configuration version to deploy. If deploying an AppConfig hosted
  /// configuration version, you can specify either the version number or
  /// version label. For all other configurations, you must specify the version
  /// number.
  ///
  /// Parameter [deploymentStrategyId] :
  /// The deployment strategy ID.
  ///
  /// Parameter [environmentId] :
  /// The environment ID.
  ///
  /// Parameter [description] :
  /// A description of the deployment.
  ///
  /// Parameter [dynamicExtensionParameters] :
  /// A map of dynamic extension parameter names to values to pass to associated
  /// extensions with <code>PRE_START_DEPLOYMENT</code> actions.
  ///
  /// Parameter [kmsKeyIdentifier] :
  /// The KMS key identifier (key ID, key alias, or key ARN). AppConfig uses
  /// this ID to encrypt the configuration data using a customer managed key.
  ///
  /// Parameter [latestDeploymentNumber] :
  /// The number of the latest deployment. Use this value to ensure that the
  /// deployment starts from the expected state and to prevent conflicting
  /// updates.
  ///
  /// Parameter [tags] :
  /// Metadata to assign to the deployment. Tags help organize and categorize
  /// your AppConfig resources. Each tag consists of a key and an optional
  /// value, both of which you define.
  Future<Deployment> startDeployment({
    required String applicationId,
    required String configurationProfileId,
    required String configurationVersion,
    required String deploymentStrategyId,
    required String environmentId,
    String? description,
    Map<String, String>? dynamicExtensionParameters,
    String? kmsKeyIdentifier,
    int? latestDeploymentNumber,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'ConfigurationProfileId': configurationProfileId,
      'ConfigurationVersion': configurationVersion,
      'DeploymentStrategyId': deploymentStrategyId,
      if (description != null) 'Description': description,
      if (dynamicExtensionParameters != null)
        'DynamicExtensionParameters': dynamicExtensionParameters,
      if (kmsKeyIdentifier != null) 'KmsKeyIdentifier': kmsKeyIdentifier,
      if (latestDeploymentNumber != null)
        'LatestDeploymentNumber': latestDeploymentNumber,
      if (tags != null) 'Tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationId)}/environments/${Uri.encodeComponent(environmentId)}/deployments',
      exceptionFnMap: _exceptionFns,
    );
    return Deployment.fromJson(response);
  }

  /// Starts an experiment run for the specified experiment definition. An
  /// experiment run delivers treatments to the target audience and collects
  /// metrics. You can start multiple experiment runs from the same experiment
  /// definition.
  /// <note>
  /// Billing for this experiment begins when you call this operation and
  /// continues until the experiment is stopped. For pricing details, see <a
  /// href="https://aws.amazon.com/systems-manager/pricing/">AppConfig
  /// pricing</a>.
  /// </note>
  ///
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationIdentifier] :
  /// The application ID or name.
  ///
  /// Parameter [experimentDefinitionIdentifier] :
  /// The experiment definition ID or name.
  ///
  /// Parameter [deploymentParameters] :
  /// The deployment parameters for the experiment run, including a KMS key
  /// identifier for encryption.
  ///
  /// Parameter [description] :
  /// A description of this experiment run.
  ///
  /// Parameter [exposurePercentage] :
  /// The percentage of the target audience to expose to treatments. Set to 0 to
  /// validate the experiment before exposing production users.
  ///
  /// Parameter [tags] :
  /// The tags to assign to the experiment run.
  ///
  /// Parameter [treatmentOverrides] :
  /// Treatment assignment overrides that assign specific entity IDs to
  /// treatments directly, bypassing random assignment.
  Future<ExperimentRun> startExperimentRun({
    required String applicationIdentifier,
    required String experimentDefinitionIdentifier,
    DeploymentParameters? deploymentParameters,
    String? description,
    double? exposurePercentage,
    Map<String, String>? tags,
    TreatmentOverrides? treatmentOverrides,
  }) async {
    _s.validateNumRange(
      'exposurePercentage',
      exposurePercentage,
      0.0,
      100.0,
    );
    final $payload = <String, dynamic>{
      if (deploymentParameters != null)
        'DeploymentParameters': deploymentParameters,
      if (description != null) 'Description': description,
      if (exposurePercentage != null)
        'ExposurePercentage': _s.encodeJsonDouble(exposurePercentage),
      if (tags != null) 'Tags': tags,
      if (treatmentOverrides != null) 'TreatmentOverrides': treatmentOverrides,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationIdentifier)}/experimentdefinitions/${Uri.encodeComponent(experimentDefinitionIdentifier)}/experimentruns',
      exceptionFnMap: _exceptionFns,
    );
    return ExperimentRun.fromJson(response);
  }

  /// Stops a deployment. This API action works only on deployments that have a
  /// status of <code>DEPLOYING</code>, unless an <code>AllowRevert</code>
  /// parameter is supplied. If the <code>AllowRevert</code> parameter is
  /// supplied, the status of an in-progress deployment will be
  /// <code>ROLLED_BACK</code>. The status of a completed deployment will be
  /// <code>REVERTED</code>. AppConfig only allows a revert within 72 hours of
  /// deployment completion.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The application ID.
  ///
  /// Parameter [deploymentNumber] :
  /// The sequence number of the deployment.
  ///
  /// Parameter [environmentId] :
  /// The environment ID.
  ///
  /// Parameter [allowRevert] :
  /// A Boolean that enables AppConfig to rollback a <code>COMPLETED</code>
  /// deployment to the previous configuration version. This action moves the
  /// deployment to a status of <code>REVERTED</code>.
  Future<Deployment> stopDeployment({
    required String applicationId,
    required int deploymentNumber,
    required String environmentId,
    bool? allowRevert,
  }) async {
    final headers = <String, String>{
      if (allowRevert != null) 'Allow-Revert': allowRevert.toString(),
    };
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationId)}/environments/${Uri.encodeComponent(environmentId)}/deployments/${Uri.encodeComponent(deploymentNumber.toString())}',
      headers: headers,
      exceptionFnMap: _exceptionFns,
    );
    return Deployment.fromJson(response);
  }

  /// Stops a running experiment. Stopping an experiment run ends audience
  /// exposure and returns users to the currently deployed feature flag
  /// configuration.
  ///
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationIdentifier] :
  /// The application ID or name.
  ///
  /// Parameter [experimentDefinitionIdentifier] :
  /// The experiment definition ID or name.
  ///
  /// Parameter [run] :
  /// The run number to stop.
  ///
  /// Parameter [deploymentParameters] :
  /// The deployment parameters for the stop operation.
  ///
  /// Parameter [result] :
  /// The result of the experiment run, including an executive summary and
  /// reasons for or against launching.
  Future<ExperimentRun> stopExperimentRun({
    required String applicationIdentifier,
    required String experimentDefinitionIdentifier,
    required int run,
    DeploymentParameters? deploymentParameters,
    ExperimentRunResult? result,
  }) async {
    _s.validateNumRange(
      'run',
      run,
      1,
      1152921504606846976,
      isRequired: true,
    );
    final $payload = <String, dynamic>{
      if (deploymentParameters != null)
        'DeploymentParameters': deploymentParameters,
      if (result != null) 'Result': result,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PATCH',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationIdentifier)}/experimentdefinitions/${Uri.encodeComponent(experimentDefinitionIdentifier)}/experimentruns/${Uri.encodeComponent(run.toString())}/stop',
      exceptionFnMap: _exceptionFns,
    );
    return ExperimentRun.fromJson(response);
  }

  /// Assigns metadata to an AppConfig resource. Tags help organize and
  /// categorize your AppConfig resources. Each tag consists of a key and an
  /// optional value, both of which you define. You can specify a maximum of 50
  /// tags for a resource.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceArn] :
  /// The ARN of the resource for which to retrieve tags.
  ///
  /// Parameter [tags] :
  /// The key-value string map. The valid character set is \[a-zA-Z+-=._:/\].
  /// The tag key can be up to 128 characters and must not start with
  /// <code>aws:</code>. The tag value can be up to 256 characters.
  Future<void> tagResource({
    required String resourceArn,
    required Map<String, String> tags,
  }) async {
    final $payload = <String, dynamic>{
      'Tags': tags,
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/tags/${Uri.encodeComponent(resourceArn)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes a tag key and value from an AppConfig resource.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceArn] :
  /// The ARN of the resource for which to remove tags.
  ///
  /// Parameter [tagKeys] :
  /// The tag keys to delete.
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

  /// Updates the value of the <code>DeletionProtection</code> parameter.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  ///
  /// Parameter [deletionProtection] :
  /// A parameter to configure deletion protection. Deletion protection prevents
  /// a user from deleting a configuration profile or an environment if
  /// AppConfig has called either <a
  /// href="https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_GetLatestConfiguration.html">GetLatestConfiguration</a>
  /// or for the configuration profile or from the environment during the
  /// specified interval. The default interval for
  /// <code>ProtectionPeriodInMinutes</code> is 60.
  ///
  /// Parameter [vendedMetrics] :
  /// The configuration for vended metrics in the account.
  Future<AccountSettings> updateAccountSettings({
    DeletionProtectionSettings? deletionProtection,
    VendedMetricsSettings? vendedMetrics,
  }) async {
    final $payload = <String, dynamic>{
      if (deletionProtection != null) 'DeletionProtection': deletionProtection,
      if (vendedMetrics != null) 'VendedMetrics': vendedMetrics,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PATCH',
      requestUri: '/settings',
      exceptionFnMap: _exceptionFns,
    );
    return AccountSettings.fromJson(response);
  }

  /// Updates an application.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The application ID.
  ///
  /// Parameter [description] :
  /// A description of the application.
  ///
  /// Parameter [name] :
  /// The name of the application.
  Future<Application> updateApplication({
    required String applicationId,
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
      requestUri: '/applications/${Uri.encodeComponent(applicationId)}',
      exceptionFnMap: _exceptionFns,
    );
    return Application.fromJson(response);
  }

  /// Updates a configuration profile.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The application ID.
  ///
  /// Parameter [configurationProfileId] :
  /// The ID of the configuration profile.
  ///
  /// Parameter [description] :
  /// A description of the configuration profile.
  ///
  /// Parameter [kmsKeyIdentifier] :
  /// The identifier for a Key Management Service key to encrypt new
  /// configuration data versions in the AppConfig hosted configuration store.
  /// This attribute is only used for <code>hosted</code> configuration types.
  /// The identifier can be an KMS key ID, alias, or the Amazon Resource Name
  /// (ARN) of the key ID or alias. To encrypt data managed in other
  /// configuration stores, see the documentation for how to specify an KMS key
  /// for that particular service.
  ///
  /// Parameter [name] :
  /// The name of the configuration profile.
  ///
  /// Parameter [retrievalRoleArn] :
  /// The ARN of an IAM role with permission to access the configuration at the
  /// specified <code>LocationUri</code>.
  /// <important>
  /// A retrieval role ARN is not required for configurations stored in
  /// CodePipeline or the AppConfig hosted configuration store. It is required
  /// for all other sources that store your configuration.
  /// </important>
  ///
  /// Parameter [validators] :
  /// A list of methods for validating the configuration.
  Future<ConfigurationProfile> updateConfigurationProfile({
    required String applicationId,
    required String configurationProfileId,
    String? description,
    String? kmsKeyIdentifier,
    String? name,
    String? retrievalRoleArn,
    List<Validator>? validators,
  }) async {
    final $payload = <String, dynamic>{
      if (description != null) 'Description': description,
      if (kmsKeyIdentifier != null) 'KmsKeyIdentifier': kmsKeyIdentifier,
      if (name != null) 'Name': name,
      if (retrievalRoleArn != null) 'RetrievalRoleArn': retrievalRoleArn,
      if (validators != null) 'Validators': validators,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PATCH',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationId)}/configurationprofiles/${Uri.encodeComponent(configurationProfileId)}',
      exceptionFnMap: _exceptionFns,
    );
    return ConfigurationProfile.fromJson(response);
  }

  /// Updates a deployment strategy.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [deploymentStrategyId] :
  /// The deployment strategy ID.
  ///
  /// Parameter [deploymentDurationInMinutes] :
  /// Total amount of time for a deployment to last.
  ///
  /// Parameter [description] :
  /// A description of the deployment strategy.
  ///
  /// Parameter [finalBakeTimeInMinutes] :
  /// The amount of time that AppConfig monitors for alarms before considering
  /// the deployment to be complete and no longer eligible for automatic
  /// rollback.
  ///
  /// Parameter [growthFactor] :
  /// The percentage of targets to receive a deployed configuration during each
  /// interval.
  ///
  /// Parameter [growthType] :
  /// The algorithm used to define how percentage grows over time. AppConfig
  /// supports the following growth types:
  ///
  /// <b>Linear</b>: For this type, AppConfig processes the deployment by
  /// increments of the growth factor evenly distributed over the deployment
  /// time. For example, a linear deployment that uses a growth factor of 20
  /// initially makes the configuration available to 20 percent of the targets.
  /// After 1/5th of the deployment time has passed, the system updates the
  /// percentage to 40 percent. This continues until 100% of the targets are set
  /// to receive the deployed configuration.
  ///
  /// <b>Exponential</b>: For this type, AppConfig processes the deployment
  /// exponentially using the following formula: <code>G*(2^N)</code>. In this
  /// formula, <code>G</code> is the growth factor specified by the user and
  /// <code>N</code> is the number of steps until the configuration is deployed
  /// to all targets. For example, if you specify a growth factor of 2, then the
  /// system rolls out the configuration as follows:
  ///
  /// <code>2*(2^0)</code>
  ///
  /// <code>2*(2^1)</code>
  ///
  /// <code>2*(2^2)</code>
  ///
  /// Expressed numerically, the deployment rolls out as follows: 2% of the
  /// targets, 4% of the targets, 8% of the targets, and continues until the
  /// configuration has been deployed to all targets.
  Future<DeploymentStrategy> updateDeploymentStrategy({
    required String deploymentStrategyId,
    int? deploymentDurationInMinutes,
    String? description,
    int? finalBakeTimeInMinutes,
    double? growthFactor,
    GrowthType? growthType,
  }) async {
    _s.validateNumRange(
      'deploymentDurationInMinutes',
      deploymentDurationInMinutes,
      0,
      1440,
    );
    _s.validateNumRange(
      'finalBakeTimeInMinutes',
      finalBakeTimeInMinutes,
      0,
      1440,
    );
    _s.validateNumRange(
      'growthFactor',
      growthFactor,
      1.0,
      100.0,
    );
    final $payload = <String, dynamic>{
      if (deploymentDurationInMinutes != null)
        'DeploymentDurationInMinutes': deploymentDurationInMinutes,
      if (description != null) 'Description': description,
      if (finalBakeTimeInMinutes != null)
        'FinalBakeTimeInMinutes': finalBakeTimeInMinutes,
      if (growthFactor != null)
        'GrowthFactor': _s.encodeJsonDouble(growthFactor),
      if (growthType != null) 'GrowthType': growthType.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PATCH',
      requestUri:
          '/deploymentstrategies/${Uri.encodeComponent(deploymentStrategyId)}',
      exceptionFnMap: _exceptionFns,
    );
    return DeploymentStrategy.fromJson(response);
  }

  /// Updates an environment.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The application ID.
  ///
  /// Parameter [environmentId] :
  /// The environment ID.
  ///
  /// Parameter [description] :
  /// A description of the environment.
  ///
  /// Parameter [monitors] :
  /// Amazon CloudWatch alarms to monitor during the deployment process.
  ///
  /// Parameter [name] :
  /// The name of the environment.
  Future<Environment> updateEnvironment({
    required String applicationId,
    required String environmentId,
    String? description,
    List<Monitor>? monitors,
    String? name,
  }) async {
    final $payload = <String, dynamic>{
      if (description != null) 'Description': description,
      if (monitors != null) 'Monitors': monitors,
      if (name != null) 'Name': name,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PATCH',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationId)}/environments/${Uri.encodeComponent(environmentId)}',
      exceptionFnMap: _exceptionFns,
    );
    return Environment.fromJson(response);
  }

  /// Updates an experiment definition. You can update treatments, the control,
  /// audience rules, and other properties. You cannot update an experiment
  /// definition while an experiment run is active.
  ///
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationIdentifier] :
  /// The application ID or name.
  ///
  /// Parameter [experimentDefinitionIdentifier] :
  /// The experiment definition ID or name.
  ///
  /// Parameter [audienceDescription] :
  /// An updated audience description.
  ///
  /// Parameter [audienceRule] :
  /// An updated audience rule.
  ///
  /// Parameter [control] :
  /// An updated control treatment.
  ///
  /// Parameter [hypothesis] :
  /// An updated hypothesis.
  ///
  /// Parameter [launchCriteria] :
  /// Updated launch criteria.
  ///
  /// Parameter [treatments] :
  /// The updated list of treatments to evaluate during the experiment. Each
  /// treatment defines a distinct variation compared to the control.
  Future<ExperimentDefinition> updateExperimentDefinition({
    required String applicationIdentifier,
    required String experimentDefinitionIdentifier,
    String? audienceDescription,
    String? audienceRule,
    TreatmentInput? control,
    String? hypothesis,
    String? launchCriteria,
    List<TreatmentInput>? treatments,
  }) async {
    final $payload = <String, dynamic>{
      if (audienceDescription != null)
        'AudienceDescription': audienceDescription,
      if (audienceRule != null) 'AudienceRule': audienceRule,
      if (control != null) 'Control': control,
      if (hypothesis != null) 'Hypothesis': hypothesis,
      if (launchCriteria != null) 'LaunchCriteria': launchCriteria,
      if (treatments != null) 'Treatments': treatments,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PATCH',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationIdentifier)}/experimentdefinitions/${Uri.encodeComponent(experimentDefinitionIdentifier)}',
      exceptionFnMap: _exceptionFns,
    );
    return ExperimentDefinition.fromJson(response);
  }

  /// Updates a running experiment. Use this operation to increase audience
  /// exposure, modify treatment assignment overrides, or update the description
  /// of an active experiment run. Audience exposure can only be increased, not
  /// decreased.
  ///
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationIdentifier] :
  /// The application ID or name.
  ///
  /// Parameter [experimentDefinitionIdentifier] :
  /// The experiment definition ID or name.
  ///
  /// Parameter [run] :
  /// The run number to update.
  ///
  /// Parameter [deploymentParameters] :
  /// The updated deployment parameters for the experiment run.
  ///
  /// Parameter [description] :
  /// An updated description for the experiment run.
  ///
  /// Parameter [exposurePercentage] :
  /// The new exposure percentage. This value can only be increased from the
  /// current setting.
  ///
  /// Parameter [treatmentOverrides] :
  /// The updated treatment assignment overrides that assign specific entity IDs
  /// to treatments, bypassing random assignment.
  Future<ExperimentRun> updateExperimentRun({
    required String applicationIdentifier,
    required String experimentDefinitionIdentifier,
    required int run,
    DeploymentParameters? deploymentParameters,
    String? description,
    double? exposurePercentage,
    TreatmentOverrides? treatmentOverrides,
  }) async {
    _s.validateNumRange(
      'run',
      run,
      1,
      1152921504606846976,
      isRequired: true,
    );
    _s.validateNumRange(
      'exposurePercentage',
      exposurePercentage,
      0.0,
      100.0,
    );
    final $payload = <String, dynamic>{
      if (deploymentParameters != null)
        'DeploymentParameters': deploymentParameters,
      if (description != null) 'Description': description,
      if (exposurePercentage != null)
        'ExposurePercentage': _s.encodeJsonDouble(exposurePercentage),
      if (treatmentOverrides != null) 'TreatmentOverrides': treatmentOverrides,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PATCH',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationIdentifier)}/experimentdefinitions/${Uri.encodeComponent(experimentDefinitionIdentifier)}/experimentruns/${Uri.encodeComponent(run.toString())}/update',
      exceptionFnMap: _exceptionFns,
    );
    return ExperimentRun.fromJson(response);
  }

  /// Updates an AppConfig extension. For more information about extensions, see
  /// <a
  /// href="https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html">Extending
  /// workflows</a> in the <i>AppConfig User Guide</i>.
  ///
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [extensionIdentifier] :
  /// The name, the ID, or the Amazon Resource Name (ARN) of the extension.
  ///
  /// Parameter [actions] :
  /// The actions defined in the extension.
  ///
  /// Parameter [description] :
  /// Information about the extension.
  ///
  /// Parameter [parameters] :
  /// One or more parameters for the actions called by the extension.
  ///
  /// Parameter [versionNumber] :
  /// The extension version number.
  Future<Extension> updateExtension({
    required String extensionIdentifier,
    Map<ActionPoint, List<Action>>? actions,
    String? description,
    Map<String, Parameter>? parameters,
    int? versionNumber,
  }) async {
    final $payload = <String, dynamic>{
      if (actions != null)
        'Actions': actions.map((k, e) => MapEntry(k.value, e)),
      if (description != null) 'Description': description,
      if (parameters != null) 'Parameters': parameters,
      if (versionNumber != null) 'VersionNumber': versionNumber,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PATCH',
      requestUri: '/extensions/${Uri.encodeComponent(extensionIdentifier)}',
      exceptionFnMap: _exceptionFns,
    );
    return Extension.fromJson(response);
  }

  /// Updates an association. For more information about extensions and
  /// associations, see <a
  /// href="https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html">Extending
  /// workflows</a> in the <i>AppConfig User Guide</i>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [extensionAssociationId] :
  /// The system-generated ID for the association.
  ///
  /// Parameter [parameters] :
  /// The parameter names and values defined in the extension.
  Future<ExtensionAssociation> updateExtensionAssociation({
    required String extensionAssociationId,
    Map<String, String>? parameters,
  }) async {
    final $payload = <String, dynamic>{
      if (parameters != null) 'Parameters': parameters,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PATCH',
      requestUri:
          '/extensionassociations/${Uri.encodeComponent(extensionAssociationId)}',
      exceptionFnMap: _exceptionFns,
    );
    return ExtensionAssociation.fromJson(response);
  }

  /// Uses the validators in a configuration profile to validate a
  /// configuration.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [applicationId] :
  /// The application ID.
  ///
  /// Parameter [configurationProfileId] :
  /// The configuration profile ID.
  ///
  /// Parameter [configurationVersion] :
  /// The version of the configuration to validate.
  Future<void> validateConfiguration({
    required String applicationId,
    required String configurationProfileId,
    required String configurationVersion,
  }) async {
    final $query = <String, List<String>>{
      'configuration_version': [configurationVersion],
    };
    await _protocol.send(
      payload: null,
      method: 'POST',
      requestUri:
          '/applications/${Uri.encodeComponent(applicationId)}/configurationprofiles/${Uri.encodeComponent(configurationProfileId)}/validators',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
  }
}

/// @nodoc
class Application {
  /// The description of the application.
  final String? description;

  /// The application ID.
  final String? id;

  /// The application name.
  final String? name;

  Application({
    this.description,
    this.id,
    this.name,
  });

  factory Application.fromJson(Map<String, dynamic> json) {
    return Application(
      description: json['Description'] as String?,
      id: json['Id'] as String?,
      name: json['Name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final description = this.description;
    final id = this.id;
    final name = this.name;
    return {
      if (description != null) 'Description': description,
      if (id != null) 'Id': id,
      if (name != null) 'Name': name,
    };
  }
}

/// @nodoc
class ConfigurationProfile {
  /// The application ID.
  final String? applicationId;

  /// The configuration profile description.
  final String? description;

  /// The configuration profile ID.
  final String? id;

  /// The Amazon Resource Name of the Key Management Service key to encrypt new
  /// configuration data versions in the AppConfig hosted configuration store.
  /// This attribute is only used for <code>hosted</code> configuration types. To
  /// encrypt data managed in other configuration stores, see the documentation
  /// for how to specify an KMS key for that particular service.
  final String? kmsKeyArn;

  /// The Key Management Service key identifier (key ID, key alias, or key ARN)
  /// provided when the resource was created or updated.
  final String? kmsKeyIdentifier;

  /// The URI location of the configuration.
  final String? locationUri;

  /// The name of the configuration profile.
  final String? name;

  /// The ARN of an IAM role with permission to access the configuration at the
  /// specified <code>LocationUri</code>.
  final String? retrievalRoleArn;

  /// The type of configurations contained in the profile. AppConfig supports
  /// <code>feature flags</code> and <code>freeform</code> configurations. We
  /// recommend you create feature flag configurations to enable or disable new
  /// features and freeform configurations to distribute configurations to an
  /// application. When calling this API, enter one of the following values for
  /// <code>Type</code>:
  ///
  /// <code>AWS.AppConfig.FeatureFlags</code>
  ///
  /// <code>AWS.Freeform</code>
  final String? type;

  /// A list of methods for validating the configuration.
  final List<Validator>? validators;

  ConfigurationProfile({
    this.applicationId,
    this.description,
    this.id,
    this.kmsKeyArn,
    this.kmsKeyIdentifier,
    this.locationUri,
    this.name,
    this.retrievalRoleArn,
    this.type,
    this.validators,
  });

  factory ConfigurationProfile.fromJson(Map<String, dynamic> json) {
    return ConfigurationProfile(
      applicationId: json['ApplicationId'] as String?,
      description: json['Description'] as String?,
      id: json['Id'] as String?,
      kmsKeyArn: json['KmsKeyArn'] as String?,
      kmsKeyIdentifier: json['KmsKeyIdentifier'] as String?,
      locationUri: json['LocationUri'] as String?,
      name: json['Name'] as String?,
      retrievalRoleArn: json['RetrievalRoleArn'] as String?,
      type: json['Type'] as String?,
      validators: (json['Validators'] as List?)
          ?.nonNulls
          .map((e) => Validator.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final applicationId = this.applicationId;
    final description = this.description;
    final id = this.id;
    final kmsKeyArn = this.kmsKeyArn;
    final kmsKeyIdentifier = this.kmsKeyIdentifier;
    final locationUri = this.locationUri;
    final name = this.name;
    final retrievalRoleArn = this.retrievalRoleArn;
    final type = this.type;
    final validators = this.validators;
    return {
      if (applicationId != null) 'ApplicationId': applicationId,
      if (description != null) 'Description': description,
      if (id != null) 'Id': id,
      if (kmsKeyArn != null) 'KmsKeyArn': kmsKeyArn,
      if (kmsKeyIdentifier != null) 'KmsKeyIdentifier': kmsKeyIdentifier,
      if (locationUri != null) 'LocationUri': locationUri,
      if (name != null) 'Name': name,
      if (retrievalRoleArn != null) 'RetrievalRoleArn': retrievalRoleArn,
      if (type != null) 'Type': type,
      if (validators != null) 'Validators': validators,
    };
  }
}

/// @nodoc
class DeploymentStrategy {
  /// Total amount of time the deployment lasted.
  final int? deploymentDurationInMinutes;

  /// The description of the deployment strategy.
  final String? description;

  /// The amount of time that AppConfig monitored for alarms before considering
  /// the deployment to be complete and no longer eligible for automatic rollback.
  final int? finalBakeTimeInMinutes;

  /// The percentage of targets that received a deployed configuration during each
  /// interval.
  final double? growthFactor;

  /// The algorithm used to define how percentage grew over time.
  final GrowthType? growthType;

  /// The deployment strategy ID.
  final String? id;

  /// The name of the deployment strategy.
  final String? name;

  /// Save the deployment strategy to a Systems Manager (SSM) document.
  final ReplicateTo? replicateTo;

  DeploymentStrategy({
    this.deploymentDurationInMinutes,
    this.description,
    this.finalBakeTimeInMinutes,
    this.growthFactor,
    this.growthType,
    this.id,
    this.name,
    this.replicateTo,
  });

  factory DeploymentStrategy.fromJson(Map<String, dynamic> json) {
    return DeploymentStrategy(
      deploymentDurationInMinutes: json['DeploymentDurationInMinutes'] as int?,
      description: json['Description'] as String?,
      finalBakeTimeInMinutes: json['FinalBakeTimeInMinutes'] as int?,
      growthFactor: _s.parseJsonDouble(json['GrowthFactor']),
      growthType: (json['GrowthType'] as String?)?.let(GrowthType.fromString),
      id: json['Id'] as String?,
      name: json['Name'] as String?,
      replicateTo:
          (json['ReplicateTo'] as String?)?.let(ReplicateTo.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final deploymentDurationInMinutes = this.deploymentDurationInMinutes;
    final description = this.description;
    final finalBakeTimeInMinutes = this.finalBakeTimeInMinutes;
    final growthFactor = this.growthFactor;
    final growthType = this.growthType;
    final id = this.id;
    final name = this.name;
    final replicateTo = this.replicateTo;
    return {
      if (deploymentDurationInMinutes != null)
        'DeploymentDurationInMinutes': deploymentDurationInMinutes,
      if (description != null) 'Description': description,
      if (finalBakeTimeInMinutes != null)
        'FinalBakeTimeInMinutes': finalBakeTimeInMinutes,
      if (growthFactor != null)
        'GrowthFactor': _s.encodeJsonDouble(growthFactor),
      if (growthType != null) 'GrowthType': growthType.value,
      if (id != null) 'Id': id,
      if (name != null) 'Name': name,
      if (replicateTo != null) 'ReplicateTo': replicateTo.value,
    };
  }
}

/// @nodoc
class Environment {
  /// The application ID.
  final String? applicationId;

  /// The description of the environment.
  final String? description;

  /// The environment ID.
  final String? id;

  /// Amazon CloudWatch alarms monitored during the deployment.
  final List<Monitor>? monitors;

  /// The name of the environment.
  final String? name;

  /// The state of the environment. An environment can be in one of the following
  /// states: <code>READY_FOR_DEPLOYMENT</code>, <code>DEPLOYING</code>,
  /// <code>ROLLING_BACK</code>, or <code>ROLLED_BACK</code>
  final EnvironmentState? state;

  Environment({
    this.applicationId,
    this.description,
    this.id,
    this.monitors,
    this.name,
    this.state,
  });

  factory Environment.fromJson(Map<String, dynamic> json) {
    return Environment(
      applicationId: json['ApplicationId'] as String?,
      description: json['Description'] as String?,
      id: json['Id'] as String?,
      monitors: (json['Monitors'] as List?)
          ?.nonNulls
          .map((e) => Monitor.fromJson(e as Map<String, dynamic>))
          .toList(),
      name: json['Name'] as String?,
      state: (json['State'] as String?)?.let(EnvironmentState.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final applicationId = this.applicationId;
    final description = this.description;
    final id = this.id;
    final monitors = this.monitors;
    final name = this.name;
    final state = this.state;
    return {
      if (applicationId != null) 'ApplicationId': applicationId,
      if (description != null) 'Description': description,
      if (id != null) 'Id': id,
      if (monitors != null) 'Monitors': monitors,
      if (name != null) 'Name': name,
      if (state != null) 'State': state.value,
    };
  }
}

/// Describes an experiment definition, including the target audience, feature
/// flag, treatments, and current status.
///
/// @nodoc
class ExperimentDefinition {
  /// The application ID.
  final String? applicationId;

  /// A description of the intended audience for the experiment.
  final String? audienceDescription;

  /// The rule that defines which users are eligible to be assigned to treatments.
  final String? audienceRule;

  /// The configuration profile ID associated with the experiment.
  final String? configurationProfileId;

  /// The control treatment used as the baseline for comparison.
  final Treatment? control;

  /// The date and time the experiment definition was created, in ISO 8601 format.
  final DateTime? createdAt;

  /// The environment ID where the experiment runs.
  final String? environmentId;

  /// The key of the feature flag used by the experiment.
  final String? flagKey;

  /// The hypothesis that the experiment is designed to validate.
  final String? hypothesis;

  /// The experiment definition ID.
  final String? id;

  /// The Amazon Resource Name (ARN) of the KMS key used to encrypt experiment
  /// data.
  final String? kmsKeyIdentifier;

  /// The conditions under which the winning treatment should be launched.
  final String? launchCriteria;

  /// The name of the experiment definition.
  final String? name;

  /// The current status of the experiment definition. Valid values:
  /// <code>ACTIVE</code>, <code>IDLE</code>, <code>ARCHIVED</code>.
  final ExperimentDefinitionStatus? status;

  /// The list of treatments defined for the experiment.
  final List<Treatment>? treatments;

  /// The date and time the experiment definition was last updated, in ISO 8601
  /// format.
  final DateTime? updatedAt;

  ExperimentDefinition({
    this.applicationId,
    this.audienceDescription,
    this.audienceRule,
    this.configurationProfileId,
    this.control,
    this.createdAt,
    this.environmentId,
    this.flagKey,
    this.hypothesis,
    this.id,
    this.kmsKeyIdentifier,
    this.launchCriteria,
    this.name,
    this.status,
    this.treatments,
    this.updatedAt,
  });

  factory ExperimentDefinition.fromJson(Map<String, dynamic> json) {
    return ExperimentDefinition(
      applicationId: json['ApplicationId'] as String?,
      audienceDescription: json['AudienceDescription'] as String?,
      audienceRule: json['AudienceRule'] as String?,
      configurationProfileId: json['ConfigurationProfileId'] as String?,
      control: json['Control'] != null
          ? Treatment.fromJson(json['Control'] as Map<String, dynamic>)
          : null,
      createdAt: timeStampFromJson(json['CreatedAt']),
      environmentId: json['EnvironmentId'] as String?,
      flagKey: json['FlagKey'] as String?,
      hypothesis: json['Hypothesis'] as String?,
      id: json['Id'] as String?,
      kmsKeyIdentifier: json['KmsKeyIdentifier'] as String?,
      launchCriteria: json['LaunchCriteria'] as String?,
      name: json['Name'] as String?,
      status: (json['Status'] as String?)
          ?.let(ExperimentDefinitionStatus.fromString),
      treatments: (json['Treatments'] as List?)
          ?.nonNulls
          .map((e) => Treatment.fromJson(e as Map<String, dynamic>))
          .toList(),
      updatedAt: timeStampFromJson(json['UpdatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final applicationId = this.applicationId;
    final audienceDescription = this.audienceDescription;
    final audienceRule = this.audienceRule;
    final configurationProfileId = this.configurationProfileId;
    final control = this.control;
    final createdAt = this.createdAt;
    final environmentId = this.environmentId;
    final flagKey = this.flagKey;
    final hypothesis = this.hypothesis;
    final id = this.id;
    final kmsKeyIdentifier = this.kmsKeyIdentifier;
    final launchCriteria = this.launchCriteria;
    final name = this.name;
    final status = this.status;
    final treatments = this.treatments;
    final updatedAt = this.updatedAt;
    return {
      if (applicationId != null) 'ApplicationId': applicationId,
      if (audienceDescription != null)
        'AudienceDescription': audienceDescription,
      if (audienceRule != null) 'AudienceRule': audienceRule,
      if (configurationProfileId != null)
        'ConfigurationProfileId': configurationProfileId,
      if (control != null) 'Control': control,
      if (createdAt != null) 'CreatedAt': iso8601ToJson(createdAt),
      if (environmentId != null) 'EnvironmentId': environmentId,
      if (flagKey != null) 'FlagKey': flagKey,
      if (hypothesis != null) 'Hypothesis': hypothesis,
      if (id != null) 'Id': id,
      if (kmsKeyIdentifier != null) 'KmsKeyIdentifier': kmsKeyIdentifier,
      if (launchCriteria != null) 'LaunchCriteria': launchCriteria,
      if (name != null) 'Name': name,
      if (status != null) 'Status': status.value,
      if (treatments != null) 'Treatments': treatments,
      if (updatedAt != null) 'UpdatedAt': iso8601ToJson(updatedAt),
    };
  }
}

/// @nodoc
class Extension {
  /// The actions defined in the extension.
  final Map<ActionPoint, List<Action>>? actions;

  /// The system-generated Amazon Resource Name (ARN) for the extension.
  final String? arn;

  /// Information about the extension.
  final String? description;

  /// The system-generated ID of the extension.
  final String? id;

  /// The extension name.
  final String? name;

  /// The parameters accepted by the extension. You specify parameter values when
  /// you associate the extension to an AppConfig resource by using the
  /// <code>CreateExtensionAssociation</code> API action. For Lambda extension
  /// actions, these parameters are included in the Lambda request object.
  final Map<String, Parameter>? parameters;

  /// The extension version number.
  final int? versionNumber;

  Extension({
    this.actions,
    this.arn,
    this.description,
    this.id,
    this.name,
    this.parameters,
    this.versionNumber,
  });

  factory Extension.fromJson(Map<String, dynamic> json) {
    return Extension(
      actions: (json['Actions'] as Map<String, dynamic>?)?.map((k, e) =>
          MapEntry(
              ActionPoint.fromString(k),
              (e as List)
                  .nonNulls
                  .map((e) => Action.fromJson(e as Map<String, dynamic>))
                  .toList())),
      arn: json['Arn'] as String?,
      description: json['Description'] as String?,
      id: json['Id'] as String?,
      name: json['Name'] as String?,
      parameters: (json['Parameters'] as Map<String, dynamic>?)?.map(
          (k, e) => MapEntry(k, Parameter.fromJson(e as Map<String, dynamic>))),
      versionNumber: json['VersionNumber'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final actions = this.actions;
    final arn = this.arn;
    final description = this.description;
    final id = this.id;
    final name = this.name;
    final parameters = this.parameters;
    final versionNumber = this.versionNumber;
    return {
      if (actions != null)
        'Actions': actions.map((k, e) => MapEntry(k.value, e)),
      if (arn != null) 'Arn': arn,
      if (description != null) 'Description': description,
      if (id != null) 'Id': id,
      if (name != null) 'Name': name,
      if (parameters != null) 'Parameters': parameters,
      if (versionNumber != null) 'VersionNumber': versionNumber,
    };
  }
}

/// @nodoc
class ExtensionAssociation {
  /// The system-generated Amazon Resource Name (ARN) for the extension.
  final String? arn;

  /// The ARN of the extension defined in the association.
  final String? extensionArn;

  /// The version number for the extension defined in the association.
  final int? extensionVersionNumber;

  /// The system-generated ID for the association.
  final String? id;

  /// The parameter names and values defined in the association.
  final Map<String, String>? parameters;

  /// The ARNs of applications, configuration profiles, or environments defined in
  /// the association.
  final String? resourceArn;

  ExtensionAssociation({
    this.arn,
    this.extensionArn,
    this.extensionVersionNumber,
    this.id,
    this.parameters,
    this.resourceArn,
  });

  factory ExtensionAssociation.fromJson(Map<String, dynamic> json) {
    return ExtensionAssociation(
      arn: json['Arn'] as String?,
      extensionArn: json['ExtensionArn'] as String?,
      extensionVersionNumber: json['ExtensionVersionNumber'] as int?,
      id: json['Id'] as String?,
      parameters: (json['Parameters'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      resourceArn: json['ResourceArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final extensionArn = this.extensionArn;
    final extensionVersionNumber = this.extensionVersionNumber;
    final id = this.id;
    final parameters = this.parameters;
    final resourceArn = this.resourceArn;
    return {
      if (arn != null) 'Arn': arn,
      if (extensionArn != null) 'ExtensionArn': extensionArn,
      if (extensionVersionNumber != null)
        'ExtensionVersionNumber': extensionVersionNumber,
      if (id != null) 'Id': id,
      if (parameters != null) 'Parameters': parameters,
      if (resourceArn != null) 'ResourceArn': resourceArn,
    };
  }
}

/// @nodoc
class HostedConfigurationVersion {
  /// The application ID.
  final String? applicationId;

  /// The configuration profile ID.
  final String? configurationProfileId;

  /// The content of the configuration or the configuration data.
  final Uint8List? content;

  /// A standard MIME type describing the format of the configuration content. For
  /// more information, see <a
  /// href="https://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.17">Content-Type</a>.
  final String? contentType;

  /// A description of the configuration.
  final String? description;

  /// The Amazon Resource Name of the Key Management Service key that was used to
  /// encrypt this specific version of the configuration data in the AppConfig
  /// hosted configuration store.
  final String? kmsKeyArn;

  /// A user-defined label for an AppConfig hosted configuration version.
  final String? versionLabel;

  /// The configuration version.
  final int? versionNumber;

  HostedConfigurationVersion({
    this.applicationId,
    this.configurationProfileId,
    this.content,
    this.contentType,
    this.description,
    this.kmsKeyArn,
    this.versionLabel,
    this.versionNumber,
  });

  Map<String, dynamic> toJson() {
    final applicationId = this.applicationId;
    final configurationProfileId = this.configurationProfileId;
    final content = this.content;
    final contentType = this.contentType;
    final description = this.description;
    final kmsKeyArn = this.kmsKeyArn;
    final versionLabel = this.versionLabel;
    final versionNumber = this.versionNumber;
    return {
      if (content != null) 'Content': base64Encode(content),
    };
  }
}

/// @nodoc
class AccountSettings {
  /// A parameter to configure deletion protection. Deletion protection prevents a
  /// user from deleting a configuration profile or an environment if AppConfig
  /// has called either <a
  /// href="https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_GetLatestConfiguration.html">GetLatestConfiguration</a>
  /// or for the configuration profile or from the environment during the
  /// specified interval. The default interval for
  /// <code>ProtectionPeriodInMinutes</code> is 60.
  final DeletionProtectionSettings? deletionProtection;

  /// The configuration for vended metrics in the account.
  final VendedMetricsSettings? vendedMetrics;

  AccountSettings({
    this.deletionProtection,
    this.vendedMetrics,
  });

  factory AccountSettings.fromJson(Map<String, dynamic> json) {
    return AccountSettings(
      deletionProtection: json['DeletionProtection'] != null
          ? DeletionProtectionSettings.fromJson(
              json['DeletionProtection'] as Map<String, dynamic>)
          : null,
      vendedMetrics: json['VendedMetrics'] != null
          ? VendedMetricsSettings.fromJson(
              json['VendedMetrics'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final deletionProtection = this.deletionProtection;
    final vendedMetrics = this.vendedMetrics;
    return {
      if (deletionProtection != null) 'DeletionProtection': deletionProtection,
      if (vendedMetrics != null) 'VendedMetrics': vendedMetrics,
    };
  }
}

/// @nodoc
class Configuration {
  /// The configuration version.
  final String? configurationVersion;

  /// The content of the configuration or the configuration data.
  /// <important>
  /// The <code>Content</code> attribute only contains data if the system finds
  /// new or updated configuration data. If there is no new or updated data and
  /// <code>ClientConfigurationVersion</code> matches the version of the current
  /// configuration, AppConfig returns a <code>204 No Content</code> HTTP response
  /// code and the <code>Content</code> value will be empty.
  /// </important>
  final Uint8List? content;

  /// A standard MIME type describing the format of the configuration content. For
  /// more information, see <a
  /// href="http://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.17">Content-Type</a>.
  final String? contentType;

  Configuration({
    this.configurationVersion,
    this.content,
    this.contentType,
  });

  Map<String, dynamic> toJson() {
    final configurationVersion = this.configurationVersion;
    final content = this.content;
    final contentType = this.contentType;
    return {
      if (content != null) 'Content': base64Encode(content),
    };
  }
}

/// @nodoc
class Deployment {
  /// The ID of the application that was deployed.
  final String? applicationId;

  /// A list of extensions that were processed as part of the deployment. The
  /// extensions that were previously associated to the configuration profile,
  /// environment, or the application when <code>StartDeployment</code> was
  /// called.
  final List<AppliedExtension>? appliedExtensions;

  /// The time the deployment completed.
  final DateTime? completedAt;

  /// Information about the source location of the configuration.
  final String? configurationLocationUri;

  /// The name of the configuration.
  final String? configurationName;

  /// The ID of the configuration profile that was deployed.
  final String? configurationProfileId;

  /// The configuration version that was deployed.
  final String? configurationVersion;

  /// Total amount of time the deployment lasted.
  final int? deploymentDurationInMinutes;

  /// The sequence number of the deployment.
  final int? deploymentNumber;

  /// The ID of the deployment strategy that was deployed.
  final String? deploymentStrategyId;

  /// The description of the deployment.
  final String? description;

  /// The ID of the environment that was deployed.
  final String? environmentId;

  /// A list containing all events related to a deployment. The most recent events
  /// are displayed first.
  final List<DeploymentEvent>? eventLog;

  /// The amount of time that AppConfig monitored for alarms before considering
  /// the deployment to be complete and no longer eligible for automatic rollback.
  final int? finalBakeTimeInMinutes;

  /// The percentage of targets to receive a deployed configuration during each
  /// interval.
  final double? growthFactor;

  /// The algorithm used to define how percentage grew over time.
  final GrowthType? growthType;

  /// The Amazon Resource Name of the Key Management Service key used to encrypt
  /// configuration data. You can encrypt secrets stored in Secrets Manager,
  /// Amazon Simple Storage Service (Amazon S3) objects encrypted with SSE-KMS, or
  /// secure string parameters stored in Amazon Web Services Systems Manager
  /// Parameter Store.
  final String? kmsKeyArn;

  /// The Key Management Service key identifier (key ID, key alias, or key ARN)
  /// provided when the resource was created or updated.
  final String? kmsKeyIdentifier;

  /// The percentage of targets for which the deployment is available.
  final double? percentageComplete;

  /// The time the deployment started.
  final DateTime? startedAt;

  /// The state of the deployment.
  final DeploymentState? state;

  /// A user-defined label for an AppConfig hosted configuration version.
  final String? versionLabel;

  Deployment({
    this.applicationId,
    this.appliedExtensions,
    this.completedAt,
    this.configurationLocationUri,
    this.configurationName,
    this.configurationProfileId,
    this.configurationVersion,
    this.deploymentDurationInMinutes,
    this.deploymentNumber,
    this.deploymentStrategyId,
    this.description,
    this.environmentId,
    this.eventLog,
    this.finalBakeTimeInMinutes,
    this.growthFactor,
    this.growthType,
    this.kmsKeyArn,
    this.kmsKeyIdentifier,
    this.percentageComplete,
    this.startedAt,
    this.state,
    this.versionLabel,
  });

  factory Deployment.fromJson(Map<String, dynamic> json) {
    return Deployment(
      applicationId: json['ApplicationId'] as String?,
      appliedExtensions: (json['AppliedExtensions'] as List?)
          ?.nonNulls
          .map((e) => AppliedExtension.fromJson(e as Map<String, dynamic>))
          .toList(),
      completedAt: timeStampFromJson(json['CompletedAt']),
      configurationLocationUri: json['ConfigurationLocationUri'] as String?,
      configurationName: json['ConfigurationName'] as String?,
      configurationProfileId: json['ConfigurationProfileId'] as String?,
      configurationVersion: json['ConfigurationVersion'] as String?,
      deploymentDurationInMinutes: json['DeploymentDurationInMinutes'] as int?,
      deploymentNumber: json['DeploymentNumber'] as int?,
      deploymentStrategyId: json['DeploymentStrategyId'] as String?,
      description: json['Description'] as String?,
      environmentId: json['EnvironmentId'] as String?,
      eventLog: (json['EventLog'] as List?)
          ?.nonNulls
          .map((e) => DeploymentEvent.fromJson(e as Map<String, dynamic>))
          .toList(),
      finalBakeTimeInMinutes: json['FinalBakeTimeInMinutes'] as int?,
      growthFactor: _s.parseJsonDouble(json['GrowthFactor']),
      growthType: (json['GrowthType'] as String?)?.let(GrowthType.fromString),
      kmsKeyArn: json['KmsKeyArn'] as String?,
      kmsKeyIdentifier: json['KmsKeyIdentifier'] as String?,
      percentageComplete: _s.parseJsonDouble(json['PercentageComplete']),
      startedAt: timeStampFromJson(json['StartedAt']),
      state: (json['State'] as String?)?.let(DeploymentState.fromString),
      versionLabel: json['VersionLabel'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final applicationId = this.applicationId;
    final appliedExtensions = this.appliedExtensions;
    final completedAt = this.completedAt;
    final configurationLocationUri = this.configurationLocationUri;
    final configurationName = this.configurationName;
    final configurationProfileId = this.configurationProfileId;
    final configurationVersion = this.configurationVersion;
    final deploymentDurationInMinutes = this.deploymentDurationInMinutes;
    final deploymentNumber = this.deploymentNumber;
    final deploymentStrategyId = this.deploymentStrategyId;
    final description = this.description;
    final environmentId = this.environmentId;
    final eventLog = this.eventLog;
    final finalBakeTimeInMinutes = this.finalBakeTimeInMinutes;
    final growthFactor = this.growthFactor;
    final growthType = this.growthType;
    final kmsKeyArn = this.kmsKeyArn;
    final kmsKeyIdentifier = this.kmsKeyIdentifier;
    final percentageComplete = this.percentageComplete;
    final startedAt = this.startedAt;
    final state = this.state;
    final versionLabel = this.versionLabel;
    return {
      if (applicationId != null) 'ApplicationId': applicationId,
      if (appliedExtensions != null) 'AppliedExtensions': appliedExtensions,
      if (completedAt != null) 'CompletedAt': iso8601ToJson(completedAt),
      if (configurationLocationUri != null)
        'ConfigurationLocationUri': configurationLocationUri,
      if (configurationName != null) 'ConfigurationName': configurationName,
      if (configurationProfileId != null)
        'ConfigurationProfileId': configurationProfileId,
      if (configurationVersion != null)
        'ConfigurationVersion': configurationVersion,
      if (deploymentDurationInMinutes != null)
        'DeploymentDurationInMinutes': deploymentDurationInMinutes,
      if (deploymentNumber != null) 'DeploymentNumber': deploymentNumber,
      if (deploymentStrategyId != null)
        'DeploymentStrategyId': deploymentStrategyId,
      if (description != null) 'Description': description,
      if (environmentId != null) 'EnvironmentId': environmentId,
      if (eventLog != null) 'EventLog': eventLog,
      if (finalBakeTimeInMinutes != null)
        'FinalBakeTimeInMinutes': finalBakeTimeInMinutes,
      if (growthFactor != null)
        'GrowthFactor': _s.encodeJsonDouble(growthFactor),
      if (growthType != null) 'GrowthType': growthType.value,
      if (kmsKeyArn != null) 'KmsKeyArn': kmsKeyArn,
      if (kmsKeyIdentifier != null) 'KmsKeyIdentifier': kmsKeyIdentifier,
      if (percentageComplete != null)
        'PercentageComplete': _s.encodeJsonDouble(percentageComplete),
      if (startedAt != null) 'StartedAt': iso8601ToJson(startedAt),
      if (state != null) 'State': state.value,
      if (versionLabel != null) 'VersionLabel': versionLabel,
    };
  }
}

/// Describes an experiment run, including its status, exposure settings, and
/// treatment overrides.
///
/// @nodoc
class ExperimentRun {
  /// The application ID.
  final String? applicationId;

  /// A description of the experiment run.
  final String? description;

  /// The date and time the experiment run ended, in ISO 8601 format.
  final DateTime? endedAt;

  /// The experiment definition ID.
  final String? experimentDefinitionId;

  /// A snapshot of the experiment definition at the time the run was started.
  final ExperimentDefinitionSnapshot? experimentDefinitionSnapshot;

  /// The percentage of the target audience exposed to treatments.
  final double? exposurePercentage;

  /// The result of the experiment run, including the executive summary and launch
  /// decision rationale.
  final ExperimentRunResult? result;

  /// The experiment run number.
  final int? run;

  /// The date and time the experiment run started, in ISO 8601 format.
  final DateTime? startedAt;

  /// The current status of the experiment run. Valid values:
  /// <code>RUNNING</code>, <code>DONE</code>.
  final ExperimentRunStatus? status;

  /// Treatment assignment overrides that assign specific entity IDs to
  /// treatments.
  final TreatmentOverrides? treatmentOverrides;

  /// The date and time the experiment run was last updated, in ISO 8601 format.
  final DateTime? updatedAt;

  ExperimentRun({
    this.applicationId,
    this.description,
    this.endedAt,
    this.experimentDefinitionId,
    this.experimentDefinitionSnapshot,
    this.exposurePercentage,
    this.result,
    this.run,
    this.startedAt,
    this.status,
    this.treatmentOverrides,
    this.updatedAt,
  });

  factory ExperimentRun.fromJson(Map<String, dynamic> json) {
    return ExperimentRun(
      applicationId: json['ApplicationId'] as String?,
      description: json['Description'] as String?,
      endedAt: timeStampFromJson(json['EndedAt']),
      experimentDefinitionId: json['ExperimentDefinitionId'] as String?,
      experimentDefinitionSnapshot: json['ExperimentDefinitionSnapshot'] != null
          ? ExperimentDefinitionSnapshot.fromJson(
              json['ExperimentDefinitionSnapshot'] as Map<String, dynamic>)
          : null,
      exposurePercentage: _s.parseJsonDouble(json['ExposurePercentage']),
      result: json['Result'] != null
          ? ExperimentRunResult.fromJson(json['Result'] as Map<String, dynamic>)
          : null,
      run: json['Run'] as int?,
      startedAt: timeStampFromJson(json['StartedAt']),
      status: (json['Status'] as String?)?.let(ExperimentRunStatus.fromString),
      treatmentOverrides: json['TreatmentOverrides'] != null
          ? TreatmentOverrides.fromJson(
              json['TreatmentOverrides'] as Map<String, dynamic>)
          : null,
      updatedAt: timeStampFromJson(json['UpdatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final applicationId = this.applicationId;
    final description = this.description;
    final endedAt = this.endedAt;
    final experimentDefinitionId = this.experimentDefinitionId;
    final experimentDefinitionSnapshot = this.experimentDefinitionSnapshot;
    final exposurePercentage = this.exposurePercentage;
    final result = this.result;
    final run = this.run;
    final startedAt = this.startedAt;
    final status = this.status;
    final treatmentOverrides = this.treatmentOverrides;
    final updatedAt = this.updatedAt;
    return {
      if (applicationId != null) 'ApplicationId': applicationId,
      if (description != null) 'Description': description,
      if (endedAt != null) 'EndedAt': iso8601ToJson(endedAt),
      if (experimentDefinitionId != null)
        'ExperimentDefinitionId': experimentDefinitionId,
      if (experimentDefinitionSnapshot != null)
        'ExperimentDefinitionSnapshot': experimentDefinitionSnapshot,
      if (exposurePercentage != null)
        'ExposurePercentage': _s.encodeJsonDouble(exposurePercentage),
      if (result != null) 'Result': result,
      if (run != null) 'Run': run,
      if (startedAt != null) 'StartedAt': iso8601ToJson(startedAt),
      if (status != null) 'Status': status.value,
      if (treatmentOverrides != null) 'TreatmentOverrides': treatmentOverrides,
      if (updatedAt != null) 'UpdatedAt': iso8601ToJson(updatedAt),
    };
  }
}

/// @nodoc
class Applications {
  /// The elements from this collection.
  final List<Application>? items;

  /// The token for the next set of items to return. Use this token to get the
  /// next set of results.
  final String? nextToken;

  Applications({
    this.items,
    this.nextToken,
  });

  factory Applications.fromJson(Map<String, dynamic> json) {
    return Applications(
      items: (json['Items'] as List?)
          ?.nonNulls
          .map((e) => Application.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'Items': items,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ConfigurationProfiles {
  /// The elements from this collection.
  final List<ConfigurationProfileSummary>? items;

  /// The token for the next set of items to return. Use this token to get the
  /// next set of results.
  final String? nextToken;

  ConfigurationProfiles({
    this.items,
    this.nextToken,
  });

  factory ConfigurationProfiles.fromJson(Map<String, dynamic> json) {
    return ConfigurationProfiles(
      items: (json['Items'] as List?)
          ?.nonNulls
          .map((e) =>
              ConfigurationProfileSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'Items': items,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class Deployments {
  /// The elements from this collection.
  final List<DeploymentSummary>? items;

  /// The token for the next set of items to return. Use this token to get the
  /// next set of results.
  final String? nextToken;

  Deployments({
    this.items,
    this.nextToken,
  });

  factory Deployments.fromJson(Map<String, dynamic> json) {
    return Deployments(
      items: (json['Items'] as List?)
          ?.nonNulls
          .map((e) => DeploymentSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'Items': items,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DeploymentStrategies {
  /// The elements from this collection.
  final List<DeploymentStrategy>? items;

  /// The token for the next set of items to return. Use this token to get the
  /// next set of results.
  final String? nextToken;

  DeploymentStrategies({
    this.items,
    this.nextToken,
  });

  factory DeploymentStrategies.fromJson(Map<String, dynamic> json) {
    return DeploymentStrategies(
      items: (json['Items'] as List?)
          ?.nonNulls
          .map((e) => DeploymentStrategy.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'Items': items,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class Environments {
  /// The elements from this collection.
  final List<Environment>? items;

  /// The token for the next set of items to return. Use this token to get the
  /// next set of results.
  final String? nextToken;

  Environments({
    this.items,
    this.nextToken,
  });

  factory Environments.fromJson(Map<String, dynamic> json) {
    return Environments(
      items: (json['Items'] as List?)
          ?.nonNulls
          .map((e) => Environment.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'Items': items,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// The response for a list experiment definitions request.
///
/// @nodoc
class ExperimentDefinitions {
  /// The list of experiment definitions.
  final List<ExperimentDefinitionSummary>? items;

  /// A token to use for the next set of results.
  final String? nextToken;

  ExperimentDefinitions({
    this.items,
    this.nextToken,
  });

  factory ExperimentDefinitions.fromJson(Map<String, dynamic> json) {
    return ExperimentDefinitions(
      items: (json['Items'] as List?)
          ?.nonNulls
          .map((e) =>
              ExperimentDefinitionSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'Items': items,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// The response for a list experiment run events request.
///
/// @nodoc
class ExperimentRunEvents {
  /// The list of experiment run events.
  final List<ExperimentRunEvent>? items;

  /// A token to use for the next set of results.
  final String? nextToken;

  ExperimentRunEvents({
    this.items,
    this.nextToken,
  });

  factory ExperimentRunEvents.fromJson(Map<String, dynamic> json) {
    return ExperimentRunEvents(
      items: (json['Items'] as List?)
          ?.nonNulls
          .map((e) => ExperimentRunEvent.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'Items': items,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// The response for a list experiment runs request.
///
/// @nodoc
class ExperimentRuns {
  /// The list of experiment runs.
  final List<ExperimentRunSummary>? items;

  /// A token to use for the next set of results.
  final String? nextToken;

  ExperimentRuns({
    this.items,
    this.nextToken,
  });

  factory ExperimentRuns.fromJson(Map<String, dynamic> json) {
    return ExperimentRuns(
      items: (json['Items'] as List?)
          ?.nonNulls
          .map((e) => ExperimentRunSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'Items': items,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ExtensionAssociations {
  /// The list of extension associations. Each item represents an extension
  /// association to an application, environment, or configuration profile.
  final List<ExtensionAssociationSummary>? items;

  /// The token for the next set of items to return. Use this token to get the
  /// next set of results.
  final String? nextToken;

  ExtensionAssociations({
    this.items,
    this.nextToken,
  });

  factory ExtensionAssociations.fromJson(Map<String, dynamic> json) {
    return ExtensionAssociations(
      items: (json['Items'] as List?)
          ?.nonNulls
          .map((e) =>
              ExtensionAssociationSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'Items': items,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class Extensions {
  /// The list of available extensions. The list includes Amazon Web Services
  /// authored and user-created extensions.
  final List<ExtensionSummary>? items;

  /// The token for the next set of items to return. Use this token to get the
  /// next set of results.
  final String? nextToken;

  Extensions({
    this.items,
    this.nextToken,
  });

  factory Extensions.fromJson(Map<String, dynamic> json) {
    return Extensions(
      items: (json['Items'] as List?)
          ?.nonNulls
          .map((e) => ExtensionSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'Items': items,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class HostedConfigurationVersions {
  /// The elements from this collection.
  final List<HostedConfigurationVersionSummary>? items;

  /// The token for the next set of items to return. Use this token to get the
  /// next set of results.
  final String? nextToken;

  HostedConfigurationVersions({
    this.items,
    this.nextToken,
  });

  factory HostedConfigurationVersions.fromJson(Map<String, dynamic> json) {
    return HostedConfigurationVersions(
      items: (json['Items'] as List?)
          ?.nonNulls
          .map((e) => HostedConfigurationVersionSummary.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'Items': items,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ResourceTags {
  /// Metadata to assign to AppConfig resources. Tags help organize and categorize
  /// your AppConfig resources. Each tag consists of a key and an optional value,
  /// both of which you define.
  final Map<String, String>? tags;

  ResourceTags({
    this.tags,
  });

  factory ResourceTags.fromJson(Map<String, dynamic> json) {
    return ResourceTags(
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

/// A value such as an Amazon Resource Name (ARN) or an Amazon Simple
/// Notification Service topic entered in an extension when invoked. Parameter
/// values are specified in an extension association. For more information about
/// extensions, see <a
/// href="https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html">Extending
/// workflows</a> in the <i>AppConfig User Guide</i>.
///
/// @nodoc
class Parameter {
  /// Information about the parameter.
  final String? description;

  /// Indicates whether this parameter's value can be supplied at the extension's
  /// action point instead of during extension association. Dynamic parameters
  /// can't be marked <code>Required</code>.
  final bool? dynamicValue;

  /// A parameter value must be specified in the extension association.
  final bool? required;

  Parameter({
    this.description,
    this.dynamicValue,
    this.required,
  });

  factory Parameter.fromJson(Map<String, dynamic> json) {
    return Parameter(
      description: json['Description'] as String?,
      dynamicValue: json['Dynamic'] as bool?,
      required: json['Required'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final description = this.description;
    final dynamicValue = this.dynamicValue;
    final required = this.required;
    return {
      if (description != null) 'Description': description,
      if (dynamicValue != null) 'Dynamic': dynamicValue,
      if (required != null) 'Required': required,
    };
  }
}

/// @nodoc
class ActionPoint {
  static const preCreateHostedConfigurationVersion =
      ActionPoint._('PRE_CREATE_HOSTED_CONFIGURATION_VERSION');
  static const preStartDeployment = ActionPoint._('PRE_START_DEPLOYMENT');
  static const atDeploymentTick = ActionPoint._('AT_DEPLOYMENT_TICK');
  static const onDeploymentStart = ActionPoint._('ON_DEPLOYMENT_START');
  static const onDeploymentStep = ActionPoint._('ON_DEPLOYMENT_STEP');
  static const onDeploymentBaking = ActionPoint._('ON_DEPLOYMENT_BAKING');
  static const onDeploymentComplete = ActionPoint._('ON_DEPLOYMENT_COMPLETE');
  static const onDeploymentRolledBack =
      ActionPoint._('ON_DEPLOYMENT_ROLLED_BACK');

  final String value;

  const ActionPoint._(this.value);

  static const values = [
    preCreateHostedConfigurationVersion,
    preStartDeployment,
    atDeploymentTick,
    onDeploymentStart,
    onDeploymentStep,
    onDeploymentBaking,
    onDeploymentComplete,
    onDeploymentRolledBack
  ];

  static ActionPoint fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ActionPoint._(value));

  @override
  bool operator ==(other) => other is ActionPoint && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// An action defines the tasks that the extension performs during the AppConfig
/// workflow. Each action includes an action point, as shown in the following
/// list:
///
/// <ul>
/// <li>
/// <code>PRE_CREATE_HOSTED_CONFIGURATION_VERSION</code>
/// </li>
/// <li>
/// <code>PRE_START_DEPLOYMENT</code>
/// </li>
/// <li>
/// <code>AT_DEPLOYMENT_TICK</code>
/// </li>
/// <li>
/// <code>ON_DEPLOYMENT_START</code>
/// </li>
/// <li>
/// <code>ON_DEPLOYMENT_STEP</code>
/// </li>
/// <li>
/// <code>ON_DEPLOYMENT_BAKING</code>
/// </li>
/// <li>
/// <code>ON_DEPLOYMENT_COMPLETE</code>
/// </li>
/// <li>
/// <code>ON_DEPLOYMENT_ROLLED_BACK</code>
/// </li>
/// </ul>
/// Each action also includes a name, a URI to an Lambda function, and an Amazon
/// Resource Name (ARN) for an Identity and Access Management assume role. You
/// specify the name, URI, and ARN for each <i>action point</i> defined in the
/// extension.
///
/// @nodoc
class Action {
  /// Information about the action.
  final String? description;

  /// The action name.
  final String? name;

  /// An Amazon Resource Name (ARN) for an Identity and Access Management assume
  /// role.
  final String? roleArn;

  /// The extension URI associated to the action point in the extension
  /// definition. The URI can be an Amazon Resource Name (ARN) for one of the
  /// following: an Lambda function, an Amazon Simple Queue Service queue, an
  /// Amazon Simple Notification Service topic, or the Amazon EventBridge default
  /// event bus.
  final String? uri;

  Action({
    this.description,
    this.name,
    this.roleArn,
    this.uri,
  });

  factory Action.fromJson(Map<String, dynamic> json) {
    return Action(
      description: json['Description'] as String?,
      name: json['Name'] as String?,
      roleArn: json['RoleArn'] as String?,
      uri: json['Uri'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final description = this.description;
    final name = this.name;
    final roleArn = this.roleArn;
    final uri = this.uri;
    return {
      if (description != null) 'Description': description,
      if (name != null) 'Name': name,
      if (roleArn != null) 'RoleArn': roleArn,
      if (uri != null) 'Uri': uri,
    };
  }
}

/// Treatment assignment overrides that assign specific entity IDs to
/// treatments, bypassing random assignment.
///
/// @nodoc
class TreatmentOverrides {
  /// A map of entity IDs to treatment keys. Each entry assigns the specified
  /// entity to the specified treatment, bypassing random assignment.
  final Map<String, String>? inline;

  TreatmentOverrides({
    this.inline,
  });

  factory TreatmentOverrides.fromJson(Map<String, dynamic> json) {
    return TreatmentOverrides(
      inline: (json['Inline'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final inline = this.inline;
    return {
      if (inline != null) 'Inline': inline,
    };
  }
}

/// The deployment parameters for an experiment run, including dynamic extension
/// parameters and tags.
///
/// @nodoc
class DeploymentParameters {
  /// A map of extension parameters for the deployment.
  final Map<String, String>? dynamicExtensionParameters;

  /// The tags to assign to the deployment.
  final Map<String, String>? tags;

  DeploymentParameters({
    this.dynamicExtensionParameters,
    this.tags,
  });

  Map<String, dynamic> toJson() {
    final dynamicExtensionParameters = this.dynamicExtensionParameters;
    final tags = this.tags;
    return {
      if (dynamicExtensionParameters != null)
        'DynamicExtensionParameters': dynamicExtensionParameters,
      if (tags != null) 'Tags': tags,
    };
  }
}

/// Input structure for defining a treatment when creating or updating an
/// experiment definition.
///
/// @nodoc
class TreatmentInput {
  /// The feature flag value to serve to users assigned to this treatment.
  final FlagValue flagValue;

  /// The traffic allocation weight for this treatment.
  final double weight;

  /// A description of the treatment.
  final String? description;

  TreatmentInput({
    required this.flagValue,
    required this.weight,
    this.description,
  });

  Map<String, dynamic> toJson() {
    final flagValue = this.flagValue;
    final weight = this.weight;
    final description = this.description;
    return {
      'FlagValue': flagValue,
      'Weight': _s.encodeJsonDouble(weight),
      if (description != null) 'Description': description,
    };
  }
}

/// The feature flag value configuration for a treatment, including the enabled
/// state and attribute values.
///
/// @nodoc
class FlagValue {
  /// Specifies whether the feature flag is enabled for this treatment.
  final bool enabled;

  /// The attribute values associated with this flag value.
  final Map<String, AttributeValue>? attributeValues;

  FlagValue({
    required this.enabled,
    this.attributeValues,
  });

  factory FlagValue.fromJson(Map<String, dynamic> json) {
    return FlagValue(
      enabled: (json['Enabled'] as bool?) ?? false,
      attributeValues: (json['AttributeValues'] as Map<String, dynamic>?)?.map(
          (k, e) =>
              MapEntry(k, AttributeValue.fromJson(e as Map<String, dynamic>))),
    );
  }

  Map<String, dynamic> toJson() {
    final enabled = this.enabled;
    final attributeValues = this.attributeValues;
    return {
      'Enabled': enabled,
      if (attributeValues != null) 'AttributeValues': attributeValues,
    };
  }
}

/// A value for a feature flag attribute. Only one of the members can be set.
///
/// @nodoc
class AttributeValue {
  /// A Boolean value for the attribute.
  final bool? booleanValue;

  /// An array of numeric values for the attribute.
  final List<double>? numberArray;

  /// A numeric value for the attribute.
  final double? numberValue;

  /// An array of string values for the attribute.
  final List<String>? stringArray;

  /// A string value for the attribute.
  final String? stringValue;

  AttributeValue({
    this.booleanValue,
    this.numberArray,
    this.numberValue,
    this.stringArray,
    this.stringValue,
  });

  factory AttributeValue.fromJson(Map<String, dynamic> json) {
    return AttributeValue(
      booleanValue: json['BooleanValue'] as bool?,
      numberArray: (json['NumberArray'] as List?)
          ?.nonNulls
          .map((e) => _s.parseJsonDouble(e)!)
          .toList(),
      numberValue: _s.parseJsonDouble(json['NumberValue']),
      stringArray: (json['StringArray'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      stringValue: json['StringValue'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final booleanValue = this.booleanValue;
    final numberArray = this.numberArray;
    final numberValue = this.numberValue;
    final stringArray = this.stringArray;
    final stringValue = this.stringValue;
    return {
      if (booleanValue != null) 'BooleanValue': booleanValue,
      if (numberArray != null)
        'NumberArray': numberArray.map(_s.encodeJsonDouble).toList(),
      if (numberValue != null) 'NumberValue': _s.encodeJsonDouble(numberValue),
      if (stringArray != null) 'StringArray': stringArray,
      if (stringValue != null) 'StringValue': stringValue,
    };
  }
}

/// Amazon CloudWatch alarms to monitor during the deployment process.
///
/// @nodoc
class Monitor {
  /// Amazon Resource Name (ARN) of the Amazon CloudWatch alarm.
  final String alarmArn;

  /// ARN of an Identity and Access Management (IAM) role for AppConfig to monitor
  /// <code>AlarmArn</code>.
  final String? alarmRoleArn;

  Monitor({
    required this.alarmArn,
    this.alarmRoleArn,
  });

  factory Monitor.fromJson(Map<String, dynamic> json) {
    return Monitor(
      alarmArn: (json['AlarmArn'] as String?) ?? '',
      alarmRoleArn: json['AlarmRoleArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final alarmArn = this.alarmArn;
    final alarmRoleArn = this.alarmRoleArn;
    return {
      'AlarmArn': alarmArn,
      if (alarmRoleArn != null) 'AlarmRoleArn': alarmRoleArn,
    };
  }
}

/// @nodoc
class GrowthType {
  static const linear = GrowthType._('LINEAR');
  static const exponential = GrowthType._('EXPONENTIAL');

  final String value;

  const GrowthType._(this.value);

  static const values = [linear, exponential];

  static GrowthType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => GrowthType._(value));

  @override
  bool operator ==(other) => other is GrowthType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A validator provides a syntactic or semantic check to ensure the
/// configuration that you want to deploy functions as intended. To validate
/// your application configuration data, you provide a schema or an Amazon Web
/// Services Lambda function that runs against the configuration. The
/// configuration deployment or update can only proceed when the configuration
/// data is valid. For more information, see <a
/// href="https://docs.aws.amazon.com/appconfig/latest/userguide/appconfig-creating-configuration-profile.html#appconfig-creating-configuration-and-profile-validators">About
/// validators</a> in the <i>AppConfig User Guide</i>.
///
/// @nodoc
class Validator {
  /// Either the JSON Schema content or the Amazon Resource Name (ARN) of an
  /// Lambda function.
  final String content;

  /// AppConfig supports validators of type <code>JSON_SCHEMA</code> and
  /// <code>LAMBDA</code>
  final ValidatorType type;

  Validator({
    required this.content,
    required this.type,
  });

  factory Validator.fromJson(Map<String, dynamic> json) {
    return Validator(
      content: (json['Content'] as String?) ?? '',
      type: ValidatorType.fromString((json['Type'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final content = this.content;
    final type = this.type;
    return {
      'Content': content,
      'Type': type.value,
    };
  }
}

/// @nodoc
class ValidatorType {
  static const jsonSchema = ValidatorType._('JSON_SCHEMA');
  static const lambda = ValidatorType._('LAMBDA');

  final String value;

  const ValidatorType._(this.value);

  static const values = [jsonSchema, lambda];

  static ValidatorType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ValidatorType._(value));

  @override
  bool operator ==(other) => other is ValidatorType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A parameter to configure deletion protection. Deletion protection prevents a
/// user from deleting a configuration profile or an environment if AppConfig
/// has called either <a
/// href="https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_GetLatestConfiguration.html">GetLatestConfiguration</a>
/// or for the configuration profile or from the environment during the
/// specified interval.
///
/// The default interval specified by <code>ProtectionPeriodInMinutes</code> is
/// 60. <code>DeletionProtectionCheck</code> skips configuration profiles and
/// environments that were created in the past hour.
///
/// @nodoc
class DeletionProtectionSettings {
  /// A parameter that indicates if deletion protection is enabled or not.
  final bool? enabled;

  /// The time interval during which AppConfig monitors for calls to <a
  /// href="https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_GetLatestConfiguration.html">GetLatestConfiguration</a>
  /// or for a configuration profile or from an environment. AppConfig returns an
  /// error if a user calls or for the designated configuration profile or
  /// environment. To bypass the error and delete a configuration profile or an
  /// environment, specify <code>BYPASS</code> for the
  /// <code>DeletionProtectionCheck</code> parameter for either or .
  final int? protectionPeriodInMinutes;

  DeletionProtectionSettings({
    this.enabled,
    this.protectionPeriodInMinutes,
  });

  factory DeletionProtectionSettings.fromJson(Map<String, dynamic> json) {
    return DeletionProtectionSettings(
      enabled: json['Enabled'] as bool?,
      protectionPeriodInMinutes: json['ProtectionPeriodInMinutes'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final enabled = this.enabled;
    final protectionPeriodInMinutes = this.protectionPeriodInMinutes;
    return {
      if (enabled != null) 'Enabled': enabled,
      if (protectionPeriodInMinutes != null)
        'ProtectionPeriodInMinutes': protectionPeriodInMinutes,
    };
  }
}

/// The configuration settings for vended metrics in your AppConfig account.
///
/// @nodoc
class VendedMetricsSettings {
  /// Specifies whether vended metrics are enabled for the account.
  final bool? enabled;

  VendedMetricsSettings({
    this.enabled,
  });

  factory VendedMetricsSettings.fromJson(Map<String, dynamic> json) {
    return VendedMetricsSettings(
      enabled: json['Enabled'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final enabled = this.enabled;
    return {
      if (enabled != null) 'Enabled': enabled,
    };
  }
}

/// The result of an experiment run, including the executive summary and launch
/// decision rationale.
///
/// @nodoc
class ExperimentRunResult {
  /// A summary of the experiment outcome and key findings.
  final String? executiveSummary;

  /// Evidence against launching the treatment.
  final String? reasonsNotToLaunch;

  /// Evidence in favor of launching the winning treatment.
  final String? reasonsToLaunch;

  ExperimentRunResult({
    this.executiveSummary,
    this.reasonsNotToLaunch,
    this.reasonsToLaunch,
  });

  factory ExperimentRunResult.fromJson(Map<String, dynamic> json) {
    return ExperimentRunResult(
      executiveSummary: json['ExecutiveSummary'] as String?,
      reasonsNotToLaunch: json['ReasonsNotToLaunch'] as String?,
      reasonsToLaunch: json['ReasonsToLaunch'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final executiveSummary = this.executiveSummary;
    final reasonsNotToLaunch = this.reasonsNotToLaunch;
    final reasonsToLaunch = this.reasonsToLaunch;
    return {
      if (executiveSummary != null) 'ExecutiveSummary': executiveSummary,
      if (reasonsNotToLaunch != null) 'ReasonsNotToLaunch': reasonsNotToLaunch,
      if (reasonsToLaunch != null) 'ReasonsToLaunch': reasonsToLaunch,
    };
  }
}

/// Information about the configuration.
///
/// @nodoc
class HostedConfigurationVersionSummary {
  /// The application ID.
  final String? applicationId;

  /// The configuration profile ID.
  final String? configurationProfileId;

  /// A standard MIME type describing the format of the configuration content. For
  /// more information, see <a
  /// href="https://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.17">Content-Type</a>.
  final String? contentType;

  /// A description of the configuration.
  final String? description;

  /// The Amazon Resource Name of the Key Management Service key that was used to
  /// encrypt this specific version of the configuration data in the AppConfig
  /// hosted configuration store.
  final String? kmsKeyArn;

  /// A user-defined label for an AppConfig hosted configuration version.
  final String? versionLabel;

  /// The configuration version.
  final int? versionNumber;

  HostedConfigurationVersionSummary({
    this.applicationId,
    this.configurationProfileId,
    this.contentType,
    this.description,
    this.kmsKeyArn,
    this.versionLabel,
    this.versionNumber,
  });

  factory HostedConfigurationVersionSummary.fromJson(
      Map<String, dynamic> json) {
    return HostedConfigurationVersionSummary(
      applicationId: json['ApplicationId'] as String?,
      configurationProfileId: json['ConfigurationProfileId'] as String?,
      contentType: json['ContentType'] as String?,
      description: json['Description'] as String?,
      kmsKeyArn: json['KmsKeyArn'] as String?,
      versionLabel: json['VersionLabel'] as String?,
      versionNumber: json['VersionNumber'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final applicationId = this.applicationId;
    final configurationProfileId = this.configurationProfileId;
    final contentType = this.contentType;
    final description = this.description;
    final kmsKeyArn = this.kmsKeyArn;
    final versionLabel = this.versionLabel;
    final versionNumber = this.versionNumber;
    return {
      if (applicationId != null) 'ApplicationId': applicationId,
      if (configurationProfileId != null)
        'ConfigurationProfileId': configurationProfileId,
      if (contentType != null) 'ContentType': contentType,
      if (description != null) 'Description': description,
      if (kmsKeyArn != null) 'KmsKeyArn': kmsKeyArn,
      if (versionLabel != null) 'VersionLabel': versionLabel,
      if (versionNumber != null) 'VersionNumber': versionNumber,
    };
  }
}

/// Information about an extension. Call <code>GetExtension</code> to get more
/// information about an extension.
///
/// @nodoc
class ExtensionSummary {
  /// The system-generated Amazon Resource Name (ARN) for the extension.
  final String? arn;

  /// Information about the extension.
  final String? description;

  /// The system-generated ID of the extension.
  final String? id;

  /// The extension name.
  final String? name;

  /// The extension version number.
  final int? versionNumber;

  ExtensionSummary({
    this.arn,
    this.description,
    this.id,
    this.name,
    this.versionNumber,
  });

  factory ExtensionSummary.fromJson(Map<String, dynamic> json) {
    return ExtensionSummary(
      arn: json['Arn'] as String?,
      description: json['Description'] as String?,
      id: json['Id'] as String?,
      name: json['Name'] as String?,
      versionNumber: json['VersionNumber'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final description = this.description;
    final id = this.id;
    final name = this.name;
    final versionNumber = this.versionNumber;
    return {
      if (arn != null) 'Arn': arn,
      if (description != null) 'Description': description,
      if (id != null) 'Id': id,
      if (name != null) 'Name': name,
      if (versionNumber != null) 'VersionNumber': versionNumber,
    };
  }
}

/// Information about an association between an extension and an AppConfig
/// resource such as an application, environment, or configuration profile. Call
/// <code>GetExtensionAssociation</code> to get more information about an
/// association.
///
/// @nodoc
class ExtensionAssociationSummary {
  /// The system-generated Amazon Resource Name (ARN) for the extension.
  final String? extensionArn;

  /// The extension association ID. This ID is used to call other
  /// <code>ExtensionAssociation</code> API actions such as
  /// <code>GetExtensionAssociation</code> or
  /// <code>DeleteExtensionAssociation</code>.
  final String? id;

  /// The ARNs of applications, configuration profiles, or environments defined in
  /// the association.
  final String? resourceArn;

  ExtensionAssociationSummary({
    this.extensionArn,
    this.id,
    this.resourceArn,
  });

  factory ExtensionAssociationSummary.fromJson(Map<String, dynamic> json) {
    return ExtensionAssociationSummary(
      extensionArn: json['ExtensionArn'] as String?,
      id: json['Id'] as String?,
      resourceArn: json['ResourceArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final extensionArn = this.extensionArn;
    final id = this.id;
    final resourceArn = this.resourceArn;
    return {
      if (extensionArn != null) 'ExtensionArn': extensionArn,
      if (id != null) 'Id': id,
      if (resourceArn != null) 'ResourceArn': resourceArn,
    };
  }
}

/// Summary information about an experiment run.
///
/// @nodoc
class ExperimentRunSummary {
  /// A description of the experiment run.
  final String? description;

  /// The date and time the experiment run ended, in ISO 8601 format.
  final DateTime? endedAt;

  /// The experiment definition ID.
  final String? experimentDefinitionId;

  /// The experiment run number.
  final int? run;

  /// The date and time the experiment run started, in ISO 8601 format.
  final DateTime? startedAt;

  /// The current status of the experiment run.
  final ExperimentRunStatus? status;

  /// The date and time the experiment run was last updated, in ISO 8601 format.
  final DateTime? updatedAt;

  ExperimentRunSummary({
    this.description,
    this.endedAt,
    this.experimentDefinitionId,
    this.run,
    this.startedAt,
    this.status,
    this.updatedAt,
  });

  factory ExperimentRunSummary.fromJson(Map<String, dynamic> json) {
    return ExperimentRunSummary(
      description: json['Description'] as String?,
      endedAt: timeStampFromJson(json['EndedAt']),
      experimentDefinitionId: json['ExperimentDefinitionId'] as String?,
      run: json['Run'] as int?,
      startedAt: timeStampFromJson(json['StartedAt']),
      status: (json['Status'] as String?)?.let(ExperimentRunStatus.fromString),
      updatedAt: timeStampFromJson(json['UpdatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final description = this.description;
    final endedAt = this.endedAt;
    final experimentDefinitionId = this.experimentDefinitionId;
    final run = this.run;
    final startedAt = this.startedAt;
    final status = this.status;
    final updatedAt = this.updatedAt;
    return {
      if (description != null) 'Description': description,
      if (endedAt != null) 'EndedAt': iso8601ToJson(endedAt),
      if (experimentDefinitionId != null)
        'ExperimentDefinitionId': experimentDefinitionId,
      if (run != null) 'Run': run,
      if (startedAt != null) 'StartedAt': iso8601ToJson(startedAt),
      if (status != null) 'Status': status.value,
      if (updatedAt != null) 'UpdatedAt': iso8601ToJson(updatedAt),
    };
  }
}

/// @nodoc
class ExperimentRunStatus {
  static const running = ExperimentRunStatus._('RUNNING');
  static const done = ExperimentRunStatus._('DONE');

  final String value;

  const ExperimentRunStatus._(this.value);

  static const values = [running, done];

  static ExperimentRunStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ExperimentRunStatus._(value));

  @override
  bool operator ==(other) =>
      other is ExperimentRunStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes an event that occurred during an experiment run.
///
/// @nodoc
class ExperimentRunEvent {
  /// The Amazon Resource Name (ARN) of the deployment associated with this event.
  final String? associatedDeployment;

  /// A description of the event.
  final String? description;

  /// The type of event. Valid values: <code>RUN_STARTED</code>,
  /// <code>EXPOSURE_UPDATED</code>, <code>OVERRIDES_UPDATED</code>,
  /// <code>RUN_STOPPED</code>.
  final ExperimentRunEventType? eventType;

  /// The exposure percentage at the time of the event.
  final double? exposurePercentage;

  /// The date and time the event occurred, in ISO 8601 format.
  final DateTime? occurredAt;

  /// The treatment overrides at the time of the event.
  final TreatmentOverrides? treatmentOverrides;

  /// The principal that triggered the event.
  final TriggeredBy? triggeredBy;

  ExperimentRunEvent({
    this.associatedDeployment,
    this.description,
    this.eventType,
    this.exposurePercentage,
    this.occurredAt,
    this.treatmentOverrides,
    this.triggeredBy,
  });

  factory ExperimentRunEvent.fromJson(Map<String, dynamic> json) {
    return ExperimentRunEvent(
      associatedDeployment: json['AssociatedDeployment'] as String?,
      description: json['Description'] as String?,
      eventType: (json['EventType'] as String?)
          ?.let(ExperimentRunEventType.fromString),
      exposurePercentage: _s.parseJsonDouble(json['ExposurePercentage']),
      occurredAt: timeStampFromJson(json['OccurredAt']),
      treatmentOverrides: json['TreatmentOverrides'] != null
          ? TreatmentOverrides.fromJson(
              json['TreatmentOverrides'] as Map<String, dynamic>)
          : null,
      triggeredBy:
          (json['TriggeredBy'] as String?)?.let(TriggeredBy.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final associatedDeployment = this.associatedDeployment;
    final description = this.description;
    final eventType = this.eventType;
    final exposurePercentage = this.exposurePercentage;
    final occurredAt = this.occurredAt;
    final treatmentOverrides = this.treatmentOverrides;
    final triggeredBy = this.triggeredBy;
    return {
      if (associatedDeployment != null)
        'AssociatedDeployment': associatedDeployment,
      if (description != null) 'Description': description,
      if (eventType != null) 'EventType': eventType.value,
      if (exposurePercentage != null)
        'ExposurePercentage': _s.encodeJsonDouble(exposurePercentage),
      if (occurredAt != null) 'OccurredAt': iso8601ToJson(occurredAt),
      if (treatmentOverrides != null) 'TreatmentOverrides': treatmentOverrides,
      if (triggeredBy != null) 'TriggeredBy': triggeredBy.value,
    };
  }
}

/// @nodoc
class ExperimentRunEventType {
  static const runStarted = ExperimentRunEventType._('RUN_STARTED');
  static const exposureUpdated = ExperimentRunEventType._('EXPOSURE_UPDATED');
  static const overridesUpdated = ExperimentRunEventType._('OVERRIDES_UPDATED');
  static const runStopped = ExperimentRunEventType._('RUN_STOPPED');

  final String value;

  const ExperimentRunEventType._(this.value);

  static const values = [
    runStarted,
    exposureUpdated,
    overridesUpdated,
    runStopped
  ];

  static ExperimentRunEventType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ExperimentRunEventType._(value));

  @override
  bool operator ==(other) =>
      other is ExperimentRunEventType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class TriggeredBy {
  static const user = TriggeredBy._('USER');
  static const appconfig = TriggeredBy._('APPCONFIG');
  static const cloudwatchAlarm = TriggeredBy._('CLOUDWATCH_ALARM');
  static const internalError = TriggeredBy._('INTERNAL_ERROR');

  final String value;

  const TriggeredBy._(this.value);

  static const values = [user, appconfig, cloudwatchAlarm, internalError];

  static TriggeredBy fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => TriggeredBy._(value));

  @override
  bool operator ==(other) => other is TriggeredBy && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Summary information about an experiment definition.
///
/// @nodoc
class ExperimentDefinitionSummary {
  /// The application ID.
  final String? applicationId;

  /// The configuration profile ID associated with the experiment.
  final String? configurationProfileId;

  /// The date and time the experiment definition was created, in ISO 8601 format.
  final DateTime? createdAt;

  /// The environment ID where the experiment runs.
  final String? environmentId;

  /// The key of the feature flag used by the experiment.
  final String? flagKey;

  /// The hypothesis that the experiment is designed to validate.
  final String? hypothesis;

  /// The experiment definition ID.
  final String? id;

  /// The name of the experiment definition.
  final String? name;

  /// The current status of the experiment definition.
  final ExperimentDefinitionStatus? status;

  /// The date and time the experiment definition was last updated, in ISO 8601
  /// format.
  final DateTime? updatedAt;

  ExperimentDefinitionSummary({
    this.applicationId,
    this.configurationProfileId,
    this.createdAt,
    this.environmentId,
    this.flagKey,
    this.hypothesis,
    this.id,
    this.name,
    this.status,
    this.updatedAt,
  });

  factory ExperimentDefinitionSummary.fromJson(Map<String, dynamic> json) {
    return ExperimentDefinitionSummary(
      applicationId: json['ApplicationId'] as String?,
      configurationProfileId: json['ConfigurationProfileId'] as String?,
      createdAt: timeStampFromJson(json['CreatedAt']),
      environmentId: json['EnvironmentId'] as String?,
      flagKey: json['FlagKey'] as String?,
      hypothesis: json['Hypothesis'] as String?,
      id: json['Id'] as String?,
      name: json['Name'] as String?,
      status: (json['Status'] as String?)
          ?.let(ExperimentDefinitionStatus.fromString),
      updatedAt: timeStampFromJson(json['UpdatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final applicationId = this.applicationId;
    final configurationProfileId = this.configurationProfileId;
    final createdAt = this.createdAt;
    final environmentId = this.environmentId;
    final flagKey = this.flagKey;
    final hypothesis = this.hypothesis;
    final id = this.id;
    final name = this.name;
    final status = this.status;
    final updatedAt = this.updatedAt;
    return {
      if (applicationId != null) 'ApplicationId': applicationId,
      if (configurationProfileId != null)
        'ConfigurationProfileId': configurationProfileId,
      if (createdAt != null) 'CreatedAt': iso8601ToJson(createdAt),
      if (environmentId != null) 'EnvironmentId': environmentId,
      if (flagKey != null) 'FlagKey': flagKey,
      if (hypothesis != null) 'Hypothesis': hypothesis,
      if (id != null) 'Id': id,
      if (name != null) 'Name': name,
      if (status != null) 'Status': status.value,
      if (updatedAt != null) 'UpdatedAt': iso8601ToJson(updatedAt),
    };
  }
}

/// @nodoc
class ExperimentDefinitionStatus {
  static const active = ExperimentDefinitionStatus._('ACTIVE');
  static const idle = ExperimentDefinitionStatus._('IDLE');
  static const archived = ExperimentDefinitionStatus._('ARCHIVED');

  final String value;

  const ExperimentDefinitionStatus._(this.value);

  static const values = [active, idle, archived];

  static ExperimentDefinitionStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ExperimentDefinitionStatus._(value));

  @override
  bool operator ==(other) =>
      other is ExperimentDefinitionStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information about the deployment.
///
/// @nodoc
class DeploymentSummary {
  /// Time the deployment completed.
  final DateTime? completedAt;

  /// The name of the configuration.
  final String? configurationName;

  /// The ID of the configuration profile that was deployed.
  final String? configurationProfileId;

  /// The version of the configuration.
  final String? configurationVersion;

  /// Total amount of time the deployment lasted.
  final int? deploymentDurationInMinutes;

  /// The sequence number of the deployment.
  final int? deploymentNumber;

  /// The amount of time that AppConfig monitors for alarms before considering the
  /// deployment to be complete and no longer eligible for automatic rollback.
  final int? finalBakeTimeInMinutes;

  /// The percentage of targets to receive a deployed configuration during each
  /// interval.
  final double? growthFactor;

  /// The algorithm used to define how percentage grows over time.
  final GrowthType? growthType;

  /// The percentage of targets for which the deployment is available.
  final double? percentageComplete;

  /// Time the deployment started.
  final DateTime? startedAt;

  /// The state of the deployment.
  final DeploymentState? state;

  /// The type of deployment.
  final DeploymentType? type;

  /// A user-defined label for an AppConfig hosted configuration version.
  final String? versionLabel;

  DeploymentSummary({
    this.completedAt,
    this.configurationName,
    this.configurationProfileId,
    this.configurationVersion,
    this.deploymentDurationInMinutes,
    this.deploymentNumber,
    this.finalBakeTimeInMinutes,
    this.growthFactor,
    this.growthType,
    this.percentageComplete,
    this.startedAt,
    this.state,
    this.type,
    this.versionLabel,
  });

  factory DeploymentSummary.fromJson(Map<String, dynamic> json) {
    return DeploymentSummary(
      completedAt: timeStampFromJson(json['CompletedAt']),
      configurationName: json['ConfigurationName'] as String?,
      configurationProfileId: json['ConfigurationProfileId'] as String?,
      configurationVersion: json['ConfigurationVersion'] as String?,
      deploymentDurationInMinutes: json['DeploymentDurationInMinutes'] as int?,
      deploymentNumber: json['DeploymentNumber'] as int?,
      finalBakeTimeInMinutes: json['FinalBakeTimeInMinutes'] as int?,
      growthFactor: _s.parseJsonDouble(json['GrowthFactor']),
      growthType: (json['GrowthType'] as String?)?.let(GrowthType.fromString),
      percentageComplete: _s.parseJsonDouble(json['PercentageComplete']),
      startedAt: timeStampFromJson(json['StartedAt']),
      state: (json['State'] as String?)?.let(DeploymentState.fromString),
      type: (json['Type'] as String?)?.let(DeploymentType.fromString),
      versionLabel: json['VersionLabel'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final completedAt = this.completedAt;
    final configurationName = this.configurationName;
    final configurationProfileId = this.configurationProfileId;
    final configurationVersion = this.configurationVersion;
    final deploymentDurationInMinutes = this.deploymentDurationInMinutes;
    final deploymentNumber = this.deploymentNumber;
    final finalBakeTimeInMinutes = this.finalBakeTimeInMinutes;
    final growthFactor = this.growthFactor;
    final growthType = this.growthType;
    final percentageComplete = this.percentageComplete;
    final startedAt = this.startedAt;
    final state = this.state;
    final type = this.type;
    final versionLabel = this.versionLabel;
    return {
      if (completedAt != null) 'CompletedAt': iso8601ToJson(completedAt),
      if (configurationName != null) 'ConfigurationName': configurationName,
      if (configurationProfileId != null)
        'ConfigurationProfileId': configurationProfileId,
      if (configurationVersion != null)
        'ConfigurationVersion': configurationVersion,
      if (deploymentDurationInMinutes != null)
        'DeploymentDurationInMinutes': deploymentDurationInMinutes,
      if (deploymentNumber != null) 'DeploymentNumber': deploymentNumber,
      if (finalBakeTimeInMinutes != null)
        'FinalBakeTimeInMinutes': finalBakeTimeInMinutes,
      if (growthFactor != null)
        'GrowthFactor': _s.encodeJsonDouble(growthFactor),
      if (growthType != null) 'GrowthType': growthType.value,
      if (percentageComplete != null)
        'PercentageComplete': _s.encodeJsonDouble(percentageComplete),
      if (startedAt != null) 'StartedAt': iso8601ToJson(startedAt),
      if (state != null) 'State': state.value,
      if (type != null) 'Type': type.value,
      if (versionLabel != null) 'VersionLabel': versionLabel,
    };
  }
}

/// @nodoc
class DeploymentState {
  static const baking = DeploymentState._('BAKING');
  static const validating = DeploymentState._('VALIDATING');
  static const deploying = DeploymentState._('DEPLOYING');
  static const complete = DeploymentState._('COMPLETE');
  static const rollingBack = DeploymentState._('ROLLING_BACK');
  static const rolledBack = DeploymentState._('ROLLED_BACK');
  static const reverted = DeploymentState._('REVERTED');

  final String value;

  const DeploymentState._(this.value);

  static const values = [
    baking,
    validating,
    deploying,
    complete,
    rollingBack,
    rolledBack,
    reverted
  ];

  static DeploymentState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DeploymentState._(value));

  @override
  bool operator ==(other) => other is DeploymentState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class DeploymentType {
  static const user = DeploymentType._('USER');
  static const managed = DeploymentType._('MANAGED');

  final String value;

  const DeploymentType._(this.value);

  static const values = [user, managed];

  static DeploymentType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DeploymentType._(value));

  @override
  bool operator ==(other) => other is DeploymentType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A summary of a configuration profile.
///
/// @nodoc
class ConfigurationProfileSummary {
  /// The application ID.
  final String? applicationId;

  /// The ID of the configuration profile.
  final String? id;

  /// The URI location of the configuration.
  final String? locationUri;

  /// The name of the configuration profile.
  final String? name;

  /// The type of configurations contained in the profile. AppConfig supports
  /// <code>feature flags</code> and <code>freeform</code> configurations. We
  /// recommend you create feature flag configurations to enable or disable new
  /// features and freeform configurations to distribute configurations to an
  /// application. When calling this API, enter one of the following values for
  /// <code>Type</code>:
  ///
  /// <code>AWS.AppConfig.FeatureFlags</code>
  ///
  /// <code>AWS.Freeform</code>
  final String? type;

  /// The types of validators in the configuration profile.
  final List<ValidatorType>? validatorTypes;

  ConfigurationProfileSummary({
    this.applicationId,
    this.id,
    this.locationUri,
    this.name,
    this.type,
    this.validatorTypes,
  });

  factory ConfigurationProfileSummary.fromJson(Map<String, dynamic> json) {
    return ConfigurationProfileSummary(
      applicationId: json['ApplicationId'] as String?,
      id: json['Id'] as String?,
      locationUri: json['LocationUri'] as String?,
      name: json['Name'] as String?,
      type: json['Type'] as String?,
      validatorTypes: (json['ValidatorTypes'] as List?)
          ?.nonNulls
          .map((e) => ValidatorType.fromString((e as String)))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final applicationId = this.applicationId;
    final id = this.id;
    final locationUri = this.locationUri;
    final name = this.name;
    final type = this.type;
    final validatorTypes = this.validatorTypes;
    return {
      if (applicationId != null) 'ApplicationId': applicationId,
      if (id != null) 'Id': id,
      if (locationUri != null) 'LocationUri': locationUri,
      if (name != null) 'Name': name,
      if (type != null) 'Type': type,
      if (validatorTypes != null)
        'ValidatorTypes': validatorTypes.map((e) => e.value).toList(),
    };
  }
}

/// A snapshot of the experiment definition captured at the time an experiment
/// run was started. This preserves the configuration that was active during the
/// run.
///
/// @nodoc
class ExperimentDefinitionSnapshot {
  /// The application ID at the time the run was started.
  final String? applicationId;

  /// The audience description at the time the run was started.
  final String? audienceDescription;

  /// The audience rule at the time the run was started.
  final String? audienceRule;

  /// The configuration profile ID at the time the run was started.
  final String? configurationProfileId;

  /// The control treatment at the time the run was started.
  final Treatment? control;

  /// The environment ID at the time the run was started.
  final String? environmentId;

  /// The feature flag key at the time the run was started.
  final String? flagKey;

  /// The hypothesis at the time the run was started.
  final String? hypothesis;

  /// The experiment definition ID.
  final String? id;

  /// The launch criteria at the time the run was started.
  final String? launchCriteria;

  /// The name of the experiment definition at the time the run was started.
  final String? name;

  /// The treatments at the time the run was started.
  final List<Treatment>? treatments;

  ExperimentDefinitionSnapshot({
    this.applicationId,
    this.audienceDescription,
    this.audienceRule,
    this.configurationProfileId,
    this.control,
    this.environmentId,
    this.flagKey,
    this.hypothesis,
    this.id,
    this.launchCriteria,
    this.name,
    this.treatments,
  });

  factory ExperimentDefinitionSnapshot.fromJson(Map<String, dynamic> json) {
    return ExperimentDefinitionSnapshot(
      applicationId: json['ApplicationId'] as String?,
      audienceDescription: json['AudienceDescription'] as String?,
      audienceRule: json['AudienceRule'] as String?,
      configurationProfileId: json['ConfigurationProfileId'] as String?,
      control: json['Control'] != null
          ? Treatment.fromJson(json['Control'] as Map<String, dynamic>)
          : null,
      environmentId: json['EnvironmentId'] as String?,
      flagKey: json['FlagKey'] as String?,
      hypothesis: json['Hypothesis'] as String?,
      id: json['Id'] as String?,
      launchCriteria: json['LaunchCriteria'] as String?,
      name: json['Name'] as String?,
      treatments: (json['Treatments'] as List?)
          ?.nonNulls
          .map((e) => Treatment.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final applicationId = this.applicationId;
    final audienceDescription = this.audienceDescription;
    final audienceRule = this.audienceRule;
    final configurationProfileId = this.configurationProfileId;
    final control = this.control;
    final environmentId = this.environmentId;
    final flagKey = this.flagKey;
    final hypothesis = this.hypothesis;
    final id = this.id;
    final launchCriteria = this.launchCriteria;
    final name = this.name;
    final treatments = this.treatments;
    return {
      if (applicationId != null) 'ApplicationId': applicationId,
      if (audienceDescription != null)
        'AudienceDescription': audienceDescription,
      if (audienceRule != null) 'AudienceRule': audienceRule,
      if (configurationProfileId != null)
        'ConfigurationProfileId': configurationProfileId,
      if (control != null) 'Control': control,
      if (environmentId != null) 'EnvironmentId': environmentId,
      if (flagKey != null) 'FlagKey': flagKey,
      if (hypothesis != null) 'Hypothesis': hypothesis,
      if (id != null) 'Id': id,
      if (launchCriteria != null) 'LaunchCriteria': launchCriteria,
      if (name != null) 'Name': name,
      if (treatments != null) 'Treatments': treatments,
    };
  }
}

/// Describes a treatment in an experiment, including its traffic allocation
/// weight and feature flag value.
///
/// @nodoc
class Treatment {
  /// The feature flag value served to users assigned to this treatment.
  final FlagValue flagValue;

  /// The traffic allocation weight for this treatment.
  final double weight;

  /// A description of the treatment.
  final String? description;

  /// The unique key that identifies this treatment.
  final String? key;

  Treatment({
    required this.flagValue,
    required this.weight,
    this.description,
    this.key,
  });

  factory Treatment.fromJson(Map<String, dynamic> json) {
    return Treatment(
      flagValue: FlagValue.fromJson(
          (json['FlagValue'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      weight: _s.parseJsonDouble(json['Weight']) ?? 0,
      description: json['Description'] as String?,
      key: json['Key'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final flagValue = this.flagValue;
    final weight = this.weight;
    final description = this.description;
    final key = this.key;
    return {
      'FlagValue': flagValue,
      'Weight': _s.encodeJsonDouble(weight),
      if (description != null) 'Description': description,
      if (key != null) 'Key': key,
    };
  }
}

/// An extension that was invoked during a deployment.
///
/// @nodoc
class AppliedExtension {
  /// The system-generated ID for the association.
  final String? extensionAssociationId;

  /// The system-generated ID of the extension.
  final String? extensionId;

  /// One or more parameters for the actions called by the extension.
  final Map<String, String>? parameters;

  /// The extension version number.
  final int? versionNumber;

  AppliedExtension({
    this.extensionAssociationId,
    this.extensionId,
    this.parameters,
    this.versionNumber,
  });

  factory AppliedExtension.fromJson(Map<String, dynamic> json) {
    return AppliedExtension(
      extensionAssociationId: json['ExtensionAssociationId'] as String?,
      extensionId: json['ExtensionId'] as String?,
      parameters: (json['Parameters'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      versionNumber: json['VersionNumber'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final extensionAssociationId = this.extensionAssociationId;
    final extensionId = this.extensionId;
    final parameters = this.parameters;
    final versionNumber = this.versionNumber;
    return {
      if (extensionAssociationId != null)
        'ExtensionAssociationId': extensionAssociationId,
      if (extensionId != null) 'ExtensionId': extensionId,
      if (parameters != null) 'Parameters': parameters,
      if (versionNumber != null) 'VersionNumber': versionNumber,
    };
  }
}

/// An object that describes a deployment event.
///
/// @nodoc
class DeploymentEvent {
  /// The list of extensions that were invoked as part of the deployment.
  final List<ActionInvocation>? actionInvocations;

  /// A description of the deployment event. Descriptions include, but are not
  /// limited to, the following:
  ///
  /// <ul>
  /// <li>
  /// The Amazon Web Services account or the Amazon CloudWatch alarm ARN that
  /// initiated a rollback.
  /// </li>
  /// <li>
  /// The percentage of hosts that received the deployment.
  /// </li>
  /// <li>
  /// A recommendation to attempt a new deployment (in the case of an internal
  /// error).
  /// </li>
  /// </ul>
  final String? description;

  /// The type of deployment event. Deployment event types include the start,
  /// stop, or completion of a deployment; a percentage update; the start or stop
  /// of a bake period; and the start or completion of a rollback.
  final DeploymentEventType? eventType;

  /// The date and time the event occurred.
  final DateTime? occurredAt;

  /// The entity that triggered the deployment event. Events can be triggered by a
  /// user, AppConfig, an Amazon CloudWatch alarm, or an internal error.
  final TriggeredBy? triggeredBy;

  DeploymentEvent({
    this.actionInvocations,
    this.description,
    this.eventType,
    this.occurredAt,
    this.triggeredBy,
  });

  factory DeploymentEvent.fromJson(Map<String, dynamic> json) {
    return DeploymentEvent(
      actionInvocations: (json['ActionInvocations'] as List?)
          ?.nonNulls
          .map((e) => ActionInvocation.fromJson(e as Map<String, dynamic>))
          .toList(),
      description: json['Description'] as String?,
      eventType:
          (json['EventType'] as String?)?.let(DeploymentEventType.fromString),
      occurredAt: timeStampFromJson(json['OccurredAt']),
      triggeredBy:
          (json['TriggeredBy'] as String?)?.let(TriggeredBy.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final actionInvocations = this.actionInvocations;
    final description = this.description;
    final eventType = this.eventType;
    final occurredAt = this.occurredAt;
    final triggeredBy = this.triggeredBy;
    return {
      if (actionInvocations != null) 'ActionInvocations': actionInvocations,
      if (description != null) 'Description': description,
      if (eventType != null) 'EventType': eventType.value,
      if (occurredAt != null) 'OccurredAt': iso8601ToJson(occurredAt),
      if (triggeredBy != null) 'TriggeredBy': triggeredBy.value,
    };
  }
}

/// @nodoc
class DeploymentEventType {
  static const percentageUpdated = DeploymentEventType._('PERCENTAGE_UPDATED');
  static const rollbackStarted = DeploymentEventType._('ROLLBACK_STARTED');
  static const rollbackCompleted = DeploymentEventType._('ROLLBACK_COMPLETED');
  static const bakeTimeStarted = DeploymentEventType._('BAKE_TIME_STARTED');
  static const deploymentStarted = DeploymentEventType._('DEPLOYMENT_STARTED');
  static const deploymentCompleted =
      DeploymentEventType._('DEPLOYMENT_COMPLETED');
  static const revertCompleted = DeploymentEventType._('REVERT_COMPLETED');

  final String value;

  const DeploymentEventType._(this.value);

  static const values = [
    percentageUpdated,
    rollbackStarted,
    rollbackCompleted,
    bakeTimeStarted,
    deploymentStarted,
    deploymentCompleted,
    revertCompleted
  ];

  static DeploymentEventType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DeploymentEventType._(value));

  @override
  bool operator ==(other) =>
      other is DeploymentEventType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// An extension that was invoked as part of a deployment event.
///
/// @nodoc
class ActionInvocation {
  /// The name of the action.
  final String? actionName;

  /// The error code when an extension invocation fails.
  final String? errorCode;

  /// The error message when an extension invocation fails.
  final String? errorMessage;

  /// The name, the ID, or the Amazon Resource Name (ARN) of the extension.
  final String? extensionIdentifier;

  /// A system-generated ID for this invocation.
  final String? invocationId;

  /// An Amazon Resource Name (ARN) for an Identity and Access Management assume
  /// role.
  final String? roleArn;

  /// The extension URI associated to the action point in the extension
  /// definition. The URI can be an Amazon Resource Name (ARN) for one of the
  /// following: an Lambda function, an Amazon Simple Queue Service queue, an
  /// Amazon Simple Notification Service topic, or the Amazon EventBridge default
  /// event bus.
  final String? uri;

  ActionInvocation({
    this.actionName,
    this.errorCode,
    this.errorMessage,
    this.extensionIdentifier,
    this.invocationId,
    this.roleArn,
    this.uri,
  });

  factory ActionInvocation.fromJson(Map<String, dynamic> json) {
    return ActionInvocation(
      actionName: json['ActionName'] as String?,
      errorCode: json['ErrorCode'] as String?,
      errorMessage: json['ErrorMessage'] as String?,
      extensionIdentifier: json['ExtensionIdentifier'] as String?,
      invocationId: json['InvocationId'] as String?,
      roleArn: json['RoleArn'] as String?,
      uri: json['Uri'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final actionName = this.actionName;
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    final extensionIdentifier = this.extensionIdentifier;
    final invocationId = this.invocationId;
    final roleArn = this.roleArn;
    final uri = this.uri;
    return {
      if (actionName != null) 'ActionName': actionName,
      if (errorCode != null) 'ErrorCode': errorCode,
      if (errorMessage != null) 'ErrorMessage': errorMessage,
      if (extensionIdentifier != null)
        'ExtensionIdentifier': extensionIdentifier,
      if (invocationId != null) 'InvocationId': invocationId,
      if (roleArn != null) 'RoleArn': roleArn,
      if (uri != null) 'Uri': uri,
    };
  }
}

/// @nodoc
class DeleteType {
  static const archive = DeleteType._('ARCHIVE');
  static const destroy = DeleteType._('DESTROY');

  final String value;

  const DeleteType._(this.value);

  static const values = [archive, destroy];

  static DeleteType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => DeleteType._(value));

  @override
  bool operator ==(other) => other is DeleteType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class DeletionProtectionCheck {
  static const accountDefault = DeletionProtectionCheck._('ACCOUNT_DEFAULT');
  static const apply = DeletionProtectionCheck._('APPLY');
  static const bypass = DeletionProtectionCheck._('BYPASS');

  final String value;

  const DeletionProtectionCheck._(this.value);

  static const values = [accountDefault, apply, bypass];

  static DeletionProtectionCheck fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DeletionProtectionCheck._(value));

  @override
  bool operator ==(other) =>
      other is DeletionProtectionCheck && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class EnvironmentState {
  static const readyForDeployment = EnvironmentState._('READY_FOR_DEPLOYMENT');
  static const deploying = EnvironmentState._('DEPLOYING');
  static const rollingBack = EnvironmentState._('ROLLING_BACK');
  static const rolledBack = EnvironmentState._('ROLLED_BACK');
  static const reverted = EnvironmentState._('REVERTED');

  final String value;

  const EnvironmentState._(this.value);

  static const values = [
    readyForDeployment,
    deploying,
    rollingBack,
    rolledBack,
    reverted
  ];

  static EnvironmentState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => EnvironmentState._(value));

  @override
  bool operator ==(other) => other is EnvironmentState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ReplicateTo {
  static const none = ReplicateTo._('NONE');
  static const ssmDocument = ReplicateTo._('SSM_DOCUMENT');

  final String value;

  const ReplicateTo._(this.value);

  static const values = [none, ssmDocument];

  static ReplicateTo fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ReplicateTo._(value));

  @override
  bool operator ==(other) => other is ReplicateTo && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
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
class InternalServerException extends _s.GenericAwsException {
  InternalServerException({String? type, String? message})
      : super(type: type, code: 'InternalServerException', message: message);
}

/// @nodoc
class PayloadTooLargeException extends _s.GenericAwsException {
  PayloadTooLargeException({String? type, String? message})
      : super(type: type, code: 'PayloadTooLargeException', message: message);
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

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'BadRequestException': (type, message) =>
      BadRequestException(type: type, message: message),
  'ConflictException': (type, message) =>
      ConflictException(type: type, message: message),
  'InternalServerException': (type, message) =>
      InternalServerException(type: type, message: message),
  'PayloadTooLargeException': (type, message) =>
      PayloadTooLargeException(type: type, message: message),
  'ResourceNotFoundException': (type, message) =>
      ResourceNotFoundException(type: type, message: message),
  'ServiceQuotaExceededException': (type, message) =>
      ServiceQuotaExceededException(type: type, message: message),
};
