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

import 'v2020_04_30.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// Resilience Hub helps you proactively prepare and protect your Amazon Web
/// Services applications from disruptions. It offers continual resiliency
/// assessment and validation that integrates into your software development
/// lifecycle. This enables you to uncover resiliency weaknesses, ensure
/// recovery time objective (RTO) and recovery point objective (RPO) targets for
/// your applications are met, and resolve issues before they are released into
/// production.
class Resiliencehub {
  final _s.RestJsonProtocol _protocol;
  factory Resiliencehub({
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
      endpointPrefix: 'resiliencehub',
    );
    return Resiliencehub._(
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
  Resiliencehub._({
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

  /// Accepts the resource grouping recommendations suggested by Resilience Hub
  /// for your application.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [entries] :
  /// List of resource grouping recommendations you want to include in your
  /// application.
  Future<AcceptResourceGroupingRecommendationsResponse>
      acceptResourceGroupingRecommendations({
    required String appArn,
    required List<AcceptGroupingRecommendationEntry> entries,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'entries': entries,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/accept-resource-grouping-recommendations',
      exceptionFnMap: _exceptionFns,
    );
    return AcceptResourceGroupingRecommendationsResponse.fromJson(response);
  }

  /// Adds the source of resource-maps to the draft version of an application.
  /// During assessment, Resilience Hub will use these resource-maps to resolve
  /// the latest physical ID for each resource in the application template. For
  /// more information about different types of resources supported by
  /// Resilience Hub and how to add them in your application, see <a
  /// href="https://docs.aws.amazon.com/resilience-hub/latest/userguide/how-app-manage.html">Step
  /// 2: How is your application managed?</a> in the Resilience Hub User Guide.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [resourceMappings] :
  /// Mappings used to map logical resources from the template to physical
  /// resources. You can use the mapping type <code>CFN_STACK</code> if the
  /// application template uses a logical stack name. Or you can map individual
  /// resources by using the mapping type <code>RESOURCE</code>. We recommend
  /// using the mapping type <code>CFN_STACK</code> if the application is backed
  /// by a CloudFormation stack.
  Future<AddDraftAppVersionResourceMappingsResponse>
      addDraftAppVersionResourceMappings({
    required String appArn,
    required List<ResourceMapping> resourceMappings,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'resourceMappings': resourceMappings,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/add-draft-app-version-resource-mappings',
      exceptionFnMap: _exceptionFns,
    );
    return AddDraftAppVersionResourceMappingsResponse.fromJson(response);
  }

  /// Enables you to include or exclude one or more operational recommendations.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [requestEntries] :
  /// Defines the list of operational recommendations that need to be included
  /// or excluded.
  Future<BatchUpdateRecommendationStatusResponse>
      batchUpdateRecommendationStatus({
    required String appArn,
    required List<UpdateRecommendationStatusRequestEntry> requestEntries,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'requestEntries': requestEntries,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/batch-update-recommendation-status',
      exceptionFnMap: _exceptionFns,
    );
    return BatchUpdateRecommendationStatusResponse.fromJson(response);
  }

  /// Creates an Resilience Hub application. An Resilience Hub application is a
  /// collection of Amazon Web Services resources structured to prevent and
  /// recover Amazon Web Services application disruptions. To describe a
  /// Resilience Hub application, you provide an application name, resources
  /// from one or more CloudFormation stacks, Resource Groups, Terraform state
  /// files, AppRegistry applications, and an appropriate resiliency policy. In
  /// addition, you can also add resources that are located on Amazon Elastic
  /// Kubernetes Service (Amazon EKS) clusters as optional resources. For more
  /// information about the number of resources supported per application, see
  /// <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/resiliencehub.html#limits_resiliencehub">Service
  /// quotas</a>.
  ///
  /// After you create an Resilience Hub application, you publish it so that you
  /// can run a resiliency assessment on it. You can then use recommendations
  /// from the assessment to improve resiliency by running another assessment,
  /// comparing results, and then iterating the process until you achieve your
  /// goals for recovery time objective (RTO) and recovery point objective
  /// (RPO).
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [name] :
  /// Name of the application.
  ///
  /// Parameter [assessmentSchedule] :
  /// Assessment execution schedule with 'Daily' or 'Disabled' values.
  ///
  /// Parameter [awsApplicationArn] :
  /// Amazon Resource Name (ARN) of Resource Groups group that is integrated
  /// with an AppRegistry application. For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [clientToken] :
  /// Used for an idempotency token. A client token is a unique, case-sensitive
  /// string of up to 64 ASCII characters. You should not reuse the same client
  /// token for other API requests.
  ///
  /// Parameter [description] :
  /// The optional description for an app.
  ///
  /// Parameter [eventSubscriptions] :
  /// The list of events you would like to subscribe and get notification for.
  /// Currently, Resilience Hub supports only <b>Drift detected</b> and
  /// <b>Scheduled assessment failure</b> events notification.
  ///
  /// Parameter [permissionModel] :
  /// Defines the roles and credentials that Resilience Hub would use while
  /// creating the application, importing its resources, and running an
  /// assessment.
  ///
  /// Parameter [policyArn] :
  /// Amazon Resource Name (ARN) of the resiliency policy. The format for this
  /// ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:resiliency-policy/<code>policy-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [tags] :
  /// Tags assigned to the resource. A tag is a label that you assign to an
  /// Amazon Web Services resource. Each tag consists of a key/value pair.
  Future<CreateAppResponse> createApp({
    required String name,
    AppAssessmentScheduleType? assessmentSchedule,
    String? awsApplicationArn,
    String? clientToken,
    String? description,
    List<EventSubscription>? eventSubscriptions,
    PermissionModel? permissionModel,
    String? policyArn,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'name': name,
      if (assessmentSchedule != null)
        'assessmentSchedule': assessmentSchedule.value,
      if (awsApplicationArn != null) 'awsApplicationArn': awsApplicationArn,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (description != null) 'description': description,
      if (eventSubscriptions != null) 'eventSubscriptions': eventSubscriptions,
      if (permissionModel != null) 'permissionModel': permissionModel,
      if (policyArn != null) 'policyArn': policyArn,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/create-app',
      exceptionFnMap: _exceptionFns,
    );
    return CreateAppResponse.fromJson(response);
  }

  /// Creates a new Application Component in the Resilience Hub application.
  /// <note>
  /// This API updates the Resilience Hub application draft version. To use this
  /// Application Component for running assessments, you must publish the
  /// Resilience Hub application using the <code>PublishAppVersion</code> API.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [name] :
  /// Name of the Application Component.
  ///
  /// Parameter [type] :
  /// Type of Application Component. For more information about the types of
  /// Application Component, see <a
  /// href="https://docs.aws.amazon.com/resilience-hub/latest/userguide/AppComponent.grouping.html">Grouping
  /// resources in an AppComponent</a>.
  ///
  /// Parameter [additionalInfo] :
  /// Currently, there is no supported additional information for Application
  /// Components.
  ///
  /// Parameter [clientToken] :
  /// Used for an idempotency token. A client token is a unique, case-sensitive
  /// string of up to 64 ASCII characters. You should not reuse the same client
  /// token for other API requests.
  ///
  /// Parameter [id] :
  /// Identifier of the Application Component.
  Future<CreateAppVersionAppComponentResponse> createAppVersionAppComponent({
    required String appArn,
    required String name,
    required String type,
    Map<String, List<String>>? additionalInfo,
    String? clientToken,
    String? id,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'name': name,
      'type': type,
      if (additionalInfo != null) 'additionalInfo': additionalInfo,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (id != null) 'id': id,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/create-app-version-app-component',
      exceptionFnMap: _exceptionFns,
    );
    return CreateAppVersionAppComponentResponse.fromJson(response);
  }

  /// Adds a resource to the Resilience Hub application and assigns it to the
  /// specified Application Components. If you specify a new Application
  /// Component, Resilience Hub will automatically create the Application
  /// Component.
  /// <note>
  /// <ul>
  /// <li>
  /// This action has no effect outside Resilience Hub.
  /// </li>
  /// <li>
  /// This API updates the Resilience Hub application draft version. To use this
  /// resource for running resiliency assessments, you must publish the
  /// Resilience Hub application using the <code>PublishAppVersion</code> API.
  /// </li>
  /// <li>
  /// To update application version with new <code>physicalResourceID</code>,
  /// you must call <code>ResolveAppVersionResources</code> API.
  /// </li>
  /// </ul> </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [appComponents] :
  /// List of Application Components that this resource belongs to. If an
  /// Application Component is not part of the Resilience Hub application, it
  /// will be added.
  ///
  /// Parameter [logicalResourceId] :
  /// Logical identifier of the resource.
  ///
  /// Parameter [physicalResourceId] :
  /// Physical identifier of the resource.
  ///
  /// Parameter [resourceType] :
  /// Type of resource.
  ///
  /// Parameter [additionalInfo] :
  /// Currently, there is no supported additional information for resources.
  ///
  /// Parameter [awsAccountId] :
  /// Amazon Web Services account that owns the physical resource.
  ///
  /// Parameter [awsRegion] :
  /// Amazon Web Services region that owns the physical resource.
  ///
  /// Parameter [clientToken] :
  /// Used for an idempotency token. A client token is a unique, case-sensitive
  /// string of up to 64 ASCII characters. You should not reuse the same client
  /// token for other API requests.
  ///
  /// Parameter [resourceName] :
  /// Name of the resource.
  Future<CreateAppVersionResourceResponse> createAppVersionResource({
    required String appArn,
    required List<String> appComponents,
    required LogicalResourceId logicalResourceId,
    required String physicalResourceId,
    required String resourceType,
    Map<String, List<String>>? additionalInfo,
    String? awsAccountId,
    String? awsRegion,
    String? clientToken,
    String? resourceName,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'appComponents': appComponents,
      'logicalResourceId': logicalResourceId,
      'physicalResourceId': physicalResourceId,
      'resourceType': resourceType,
      if (additionalInfo != null) 'additionalInfo': additionalInfo,
      if (awsAccountId != null) 'awsAccountId': awsAccountId,
      if (awsRegion != null) 'awsRegion': awsRegion,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (resourceName != null) 'resourceName': resourceName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/create-app-version-resource',
      exceptionFnMap: _exceptionFns,
    );
    return CreateAppVersionResourceResponse.fromJson(response);
  }

  /// Creates a new recommendation template for the Resilience Hub application.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [assessmentArn] :
  /// Amazon Resource Name (ARN) of the assessment. The format for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app-assessment/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [name] :
  /// The name for the recommendation template.
  ///
  /// Parameter [bucketName] :
  /// The name of the Amazon S3 bucket that will contain the recommendation
  /// template.
  ///
  /// Parameter [clientToken] :
  /// Used for an idempotency token. A client token is a unique, case-sensitive
  /// string of up to 64 ASCII characters. You should not reuse the same client
  /// token for other API requests.
  ///
  /// Parameter [format] :
  /// The format for the recommendation template.
  /// <dl> <dt>CfnJson</dt> <dd>
  /// The template is CloudFormation JSON.
  /// </dd> <dt>CfnYaml</dt> <dd>
  /// The template is CloudFormation YAML.
  /// </dd> </dl>
  ///
  /// Parameter [recommendationIds] :
  /// Identifiers for the recommendations used to create a recommendation
  /// template.
  ///
  /// Parameter [recommendationTypes] :
  /// An array of strings that specify the recommendation template type or
  /// types.
  /// <dl> <dt>Alarm</dt> <dd>
  /// The template is an <a>AlarmRecommendation</a> template.
  /// </dd> <dt>Sop</dt> <dd>
  /// The template is a <a>SopRecommendation</a> template.
  /// </dd> <dt>Test</dt> <dd>
  /// The template is a <a>TestRecommendation</a> template.
  /// </dd> </dl>
  ///
  /// Parameter [tags] :
  /// Tags assigned to the resource. A tag is a label that you assign to an
  /// Amazon Web Services resource. Each tag consists of a key/value pair.
  Future<CreateRecommendationTemplateResponse> createRecommendationTemplate({
    required String assessmentArn,
    required String name,
    String? bucketName,
    String? clientToken,
    TemplateFormat? format,
    List<String>? recommendationIds,
    List<RenderRecommendationType>? recommendationTypes,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'assessmentArn': assessmentArn,
      'name': name,
      if (bucketName != null) 'bucketName': bucketName,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (format != null) 'format': format.value,
      if (recommendationIds != null) 'recommendationIds': recommendationIds,
      if (recommendationTypes != null)
        'recommendationTypes': recommendationTypes.map((e) => e.value).toList(),
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/create-recommendation-template',
      exceptionFnMap: _exceptionFns,
    );
    return CreateRecommendationTemplateResponse.fromJson(response);
  }

  /// Creates a resiliency policy for an application.
  /// <note>
  /// Resilience Hub allows you to provide a value of zero for
  /// <code>rtoInSecs</code> and <code>rpoInSecs</code> of your resiliency
  /// policy. But, while assessing your application, the lowest possible
  /// assessment result is near zero. Hence, if you provide value zero for
  /// <code>rtoInSecs</code> and <code>rpoInSecs</code>, the estimated workload
  /// RTO and estimated workload RPO result will be near zero and the
  /// <b>Compliance status</b> for your application will be set to <b>Policy
  /// breached</b>.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [policy] :
  /// The type of resiliency policy to be created, including the recovery time
  /// objective (RTO) and recovery point objective (RPO) in seconds.
  ///
  /// Parameter [policyName] :
  /// Name of the resiliency policy.
  ///
  /// Parameter [tier] :
  /// The tier for this resiliency policy, ranging from the highest severity
  /// (<code>MissionCritical</code>) to lowest (<code>NonCritical</code>).
  ///
  /// Parameter [clientToken] :
  /// Used for an idempotency token. A client token is a unique, case-sensitive
  /// string of up to 64 ASCII characters. You should not reuse the same client
  /// token for other API requests.
  ///
  /// Parameter [dataLocationConstraint] :
  /// Specifies a high-level geographical location constraint for where your
  /// resilience policy data can be stored.
  ///
  /// Parameter [policyDescription] :
  /// Description of the resiliency policy.
  ///
  /// Parameter [tags] :
  /// Tags assigned to the resource. A tag is a label that you assign to an
  /// Amazon Web Services resource. Each tag consists of a key/value pair.
  Future<CreateResiliencyPolicyResponse> createResiliencyPolicy({
    required Map<DisruptionType, FailurePolicy> policy,
    required String policyName,
    required ResiliencyPolicyTier tier,
    String? clientToken,
    DataLocationConstraint? dataLocationConstraint,
    String? policyDescription,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'policy': policy.map((k, e) => MapEntry(k.value, e)),
      'policyName': policyName,
      'tier': tier.value,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (dataLocationConstraint != null)
        'dataLocationConstraint': dataLocationConstraint.value,
      if (policyDescription != null) 'policyDescription': policyDescription,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/create-resiliency-policy',
      exceptionFnMap: _exceptionFns,
    );
    return CreateResiliencyPolicyResponse.fromJson(response);
  }

  /// Deletes an Resilience Hub application. This is a destructive action that
  /// can't be undone.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [clientToken] :
  /// Used for an idempotency token. A client token is a unique, case-sensitive
  /// string of up to 64 ASCII characters. You should not reuse the same client
  /// token for other API requests.
  ///
  /// Parameter [forceDelete] :
  /// A boolean option to force the deletion of an Resilience Hub application.
  Future<DeleteAppResponse> deleteApp({
    required String appArn,
    String? clientToken,
    bool? forceDelete,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (forceDelete != null) 'forceDelete': forceDelete,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/delete-app',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteAppResponse.fromJson(response);
  }

  /// Deletes an Resilience Hub application assessment. This is a destructive
  /// action that can't be undone.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [assessmentArn] :
  /// Amazon Resource Name (ARN) of the assessment. The format for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app-assessment/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [clientToken] :
  /// Used for an idempotency token. A client token is a unique, case-sensitive
  /// string of up to 64 ASCII characters. You should not reuse the same client
  /// token for other API requests.
  Future<DeleteAppAssessmentResponse> deleteAppAssessment({
    required String assessmentArn,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'assessmentArn': assessmentArn,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/delete-app-assessment',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteAppAssessmentResponse.fromJson(response);
  }

  /// Deletes the input source and all of its imported resources from the
  /// Resilience Hub application.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [clientToken] :
  /// Used for an idempotency token. A client token is a unique, case-sensitive
  /// string of up to 64 ASCII characters. You should not reuse the same client
  /// token for other API requests.
  ///
  /// Parameter [eksSourceClusterNamespace] :
  /// The namespace on your Amazon Elastic Kubernetes Service cluster that you
  /// want to delete from the Resilience Hub application.
  ///
  /// Parameter [sourceArn] :
  /// The Amazon Resource Name (ARN) of the imported resource you want to remove
  /// from the Resilience Hub application. For more information about ARNs, see
  /// <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [terraformSource] :
  /// The imported Terraform s3 state ﬁle you want to remove from the Resilience
  /// Hub application.
  Future<DeleteAppInputSourceResponse> deleteAppInputSource({
    required String appArn,
    String? clientToken,
    EksSourceClusterNamespace? eksSourceClusterNamespace,
    String? sourceArn,
    TerraformSource? terraformSource,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (eksSourceClusterNamespace != null)
        'eksSourceClusterNamespace': eksSourceClusterNamespace,
      if (sourceArn != null) 'sourceArn': sourceArn,
      if (terraformSource != null) 'terraformSource': terraformSource,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/delete-app-input-source',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteAppInputSourceResponse.fromJson(response);
  }

  /// Deletes an Application Component from the Resilience Hub application.
  /// <note>
  /// <ul>
  /// <li>
  /// This API updates the Resilience Hub application draft version. To use this
  /// Application Component for running assessments, you must publish the
  /// Resilience Hub application using the <code>PublishAppVersion</code> API.
  /// </li>
  /// <li>
  /// You will not be able to delete an Application Component if it has
  /// resources associated with it.
  /// </li>
  /// </ul> </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [id] :
  /// Identifier of the Application Component.
  ///
  /// Parameter [clientToken] :
  /// Used for an idempotency token. A client token is a unique, case-sensitive
  /// string of up to 64 ASCII characters. You should not reuse the same client
  /// token for other API requests.
  Future<DeleteAppVersionAppComponentResponse> deleteAppVersionAppComponent({
    required String appArn,
    required String id,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'id': id,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/delete-app-version-app-component',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteAppVersionAppComponentResponse.fromJson(response);
  }

  /// Deletes a resource from the Resilience Hub application.
  /// <note>
  /// <ul>
  /// <li>
  /// You can only delete a manually added resource. To exclude non-manually
  /// added resources, use the <code>UpdateAppVersionResource</code> API.
  /// </li>
  /// <li>
  /// This action has no effect outside Resilience Hub.
  /// </li>
  /// <li>
  /// This API updates the Resilience Hub application draft version. To use this
  /// resource for running resiliency assessments, you must publish the
  /// Resilience Hub application using the <code>PublishAppVersion</code> API.
  /// </li>
  /// </ul> </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [awsAccountId] :
  /// Amazon Web Services account that owns the physical resource.
  ///
  /// Parameter [awsRegion] :
  /// Amazon Web Services region that owns the physical resource.
  ///
  /// Parameter [clientToken] :
  /// Used for an idempotency token. A client token is a unique, case-sensitive
  /// string of up to 64 ASCII characters. You should not reuse the same client
  /// token for other API requests.
  ///
  /// Parameter [logicalResourceId] :
  /// Logical identifier of the resource.
  ///
  /// Parameter [physicalResourceId] :
  /// Physical identifier of the resource.
  ///
  /// Parameter [resourceName] :
  /// Name of the resource.
  Future<DeleteAppVersionResourceResponse> deleteAppVersionResource({
    required String appArn,
    String? awsAccountId,
    String? awsRegion,
    String? clientToken,
    LogicalResourceId? logicalResourceId,
    String? physicalResourceId,
    String? resourceName,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      if (awsAccountId != null) 'awsAccountId': awsAccountId,
      if (awsRegion != null) 'awsRegion': awsRegion,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (logicalResourceId != null) 'logicalResourceId': logicalResourceId,
      if (physicalResourceId != null) 'physicalResourceId': physicalResourceId,
      if (resourceName != null) 'resourceName': resourceName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/delete-app-version-resource',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteAppVersionResourceResponse.fromJson(response);
  }

  /// Deletes a recommendation template. This is a destructive action that can't
  /// be undone.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [recommendationTemplateArn] :
  /// The Amazon Resource Name (ARN) for a recommendation template.
  ///
  /// Parameter [clientToken] :
  /// Used for an idempotency token. A client token is a unique, case-sensitive
  /// string of up to 64 ASCII characters. You should not reuse the same client
  /// token for other API requests.
  Future<DeleteRecommendationTemplateResponse> deleteRecommendationTemplate({
    required String recommendationTemplateArn,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'recommendationTemplateArn': recommendationTemplateArn,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/delete-recommendation-template',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteRecommendationTemplateResponse.fromJson(response);
  }

  /// Deletes a resiliency policy. This is a destructive action that can't be
  /// undone.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [policyArn] :
  /// Amazon Resource Name (ARN) of the resiliency policy. The format for this
  /// ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:resiliency-policy/<code>policy-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [clientToken] :
  /// Used for an idempotency token. A client token is a unique, case-sensitive
  /// string of up to 64 ASCII characters. You should not reuse the same client
  /// token for other API requests.
  Future<DeleteResiliencyPolicyResponse> deleteResiliencyPolicy({
    required String policyArn,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'policyArn': policyArn,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/delete-resiliency-policy',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteResiliencyPolicyResponse.fromJson(response);
  }

  /// Describes an Resilience Hub application.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  Future<DescribeAppResponse> describeApp({
    required String appArn,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/describe-app',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeAppResponse.fromJson(response);
  }

  /// Describes an assessment for an Resilience Hub application.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [assessmentArn] :
  /// Amazon Resource Name (ARN) of the assessment. The format for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app-assessment/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  Future<DescribeAppAssessmentResponse> describeAppAssessment({
    required String assessmentArn,
  }) async {
    final $payload = <String, dynamic>{
      'assessmentArn': assessmentArn,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/describe-app-assessment',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeAppAssessmentResponse.fromJson(response);
  }

  /// Describes the Resilience Hub application version.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [appVersion] :
  /// Resilience Hub application version.
  Future<DescribeAppVersionResponse> describeAppVersion({
    required String appArn,
    required String appVersion,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'appVersion': appVersion,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/describe-app-version',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeAppVersionResponse.fromJson(response);
  }

  /// Describes an Application Component in the Resilience Hub application.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [appVersion] :
  /// Resilience Hub application version.
  ///
  /// Parameter [id] :
  /// Identifier of the Application Component.
  Future<DescribeAppVersionAppComponentResponse>
      describeAppVersionAppComponent({
    required String appArn,
    required String appVersion,
    required String id,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'appVersion': appVersion,
      'id': id,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/describe-app-version-app-component',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeAppVersionAppComponentResponse.fromJson(response);
  }

  /// Describes a resource of the Resilience Hub application.
  /// <note>
  /// This API accepts only one of the following parameters to describe the
  /// resource:
  ///
  /// <ul>
  /// <li>
  /// <code>resourceName</code>
  /// </li>
  /// <li>
  /// <code>logicalResourceId</code>
  /// </li>
  /// <li>
  /// <code>physicalResourceId</code> (Along with
  /// <code>physicalResourceId</code>, you can also provide
  /// <code>awsAccountId</code>, and <code>awsRegion</code>)
  /// </li>
  /// </ul> </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [appVersion] :
  /// Resilience Hub application version.
  ///
  /// Parameter [awsAccountId] :
  /// Amazon Web Services account that owns the physical resource.
  ///
  /// Parameter [awsRegion] :
  /// Amazon Web Services region that owns the physical resource.
  ///
  /// Parameter [logicalResourceId] :
  /// Logical identifier of the resource.
  ///
  /// Parameter [physicalResourceId] :
  /// Physical identifier of the resource.
  ///
  /// Parameter [resourceName] :
  /// Name of the resource.
  Future<DescribeAppVersionResourceResponse> describeAppVersionResource({
    required String appArn,
    required String appVersion,
    String? awsAccountId,
    String? awsRegion,
    LogicalResourceId? logicalResourceId,
    String? physicalResourceId,
    String? resourceName,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'appVersion': appVersion,
      if (awsAccountId != null) 'awsAccountId': awsAccountId,
      if (awsRegion != null) 'awsRegion': awsRegion,
      if (logicalResourceId != null) 'logicalResourceId': logicalResourceId,
      if (physicalResourceId != null) 'physicalResourceId': physicalResourceId,
      if (resourceName != null) 'resourceName': resourceName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/describe-app-version-resource',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeAppVersionResourceResponse.fromJson(response);
  }

  /// Returns the resolution status for the specified resolution identifier for
  /// an application version. If <code>resolutionId</code> is not specified, the
  /// current resolution status is returned.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [appVersion] :
  /// The version of the application.
  ///
  /// Parameter [resolutionId] :
  /// The identifier for a specific resolution.
  Future<DescribeAppVersionResourcesResolutionStatusResponse>
      describeAppVersionResourcesResolutionStatus({
    required String appArn,
    required String appVersion,
    String? resolutionId,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'appVersion': appVersion,
      if (resolutionId != null) 'resolutionId': resolutionId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/describe-app-version-resources-resolution-status',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeAppVersionResourcesResolutionStatusResponse.fromJson(
        response);
  }

  /// Describes details about an Resilience Hub application.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [appVersion] :
  /// The version of the application.
  Future<DescribeAppVersionTemplateResponse> describeAppVersionTemplate({
    required String appArn,
    required String appVersion,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'appVersion': appVersion,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/describe-app-version-template',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeAppVersionTemplateResponse.fromJson(response);
  }

  /// Describes the status of importing resources to an application version.
  /// <note>
  /// If you get a 404 error with
  /// <code>ResourceImportStatusNotFoundAppMetadataException</code>, you must
  /// call <code>importResourcesToDraftAppVersion</code> after creating the
  /// application and before calling
  /// <code>describeDraftAppVersionResourcesImportStatus</code> to obtain the
  /// status.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  Future<DescribeDraftAppVersionResourcesImportStatusResponse>
      describeDraftAppVersionResourcesImportStatus({
    required String appArn,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/describe-draft-app-version-resources-import-status',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeDraftAppVersionResourcesImportStatusResponse.fromJson(
        response);
  }

  /// Describes the metrics of the application configuration being exported.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [metricsExportId] :
  /// Identifier of the metrics export task.
  Future<DescribeMetricsExportResponse> describeMetricsExport({
    required String metricsExportId,
  }) async {
    final $payload = <String, dynamic>{
      'metricsExportId': metricsExportId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/describe-metrics-export',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeMetricsExportResponse.fromJson(response);
  }

  /// Describes a specified resiliency policy for an Resilience Hub application.
  /// The returned policy object includes creation time, data location
  /// constraints, the Amazon Resource Name (ARN) for the policy, tags, tier,
  /// and more.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [policyArn] :
  /// Amazon Resource Name (ARN) of the resiliency policy. The format for this
  /// ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:resiliency-policy/<code>policy-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  Future<DescribeResiliencyPolicyResponse> describeResiliencyPolicy({
    required String policyArn,
  }) async {
    final $payload = <String, dynamic>{
      'policyArn': policyArn,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/describe-resiliency-policy',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeResiliencyPolicyResponse.fromJson(response);
  }

  /// Describes the resource grouping recommendation tasks run by Resilience Hub
  /// for your application.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [groupingId] :
  /// Identifier of the grouping recommendation task.
  Future<DescribeResourceGroupingRecommendationTaskResponse>
      describeResourceGroupingRecommendationTask({
    required String appArn,
    String? groupingId,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      if (groupingId != null) 'groupingId': groupingId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/describe-resource-grouping-recommendation-task',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeResourceGroupingRecommendationTaskResponse.fromJson(
        response);
  }

  /// Imports resources to Resilience Hub application draft version from
  /// different input sources. For more information about the input sources
  /// supported by Resilience Hub, see <a
  /// href="https://docs.aws.amazon.com/resilience-hub/latest/userguide/discover-structure.html">Discover
  /// the structure and describe your Resilience Hub application</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [eksSources] :
  /// The input sources of the Amazon Elastic Kubernetes Service resources you
  /// need to import.
  ///
  /// Parameter [importStrategy] :
  /// The import strategy you would like to set to import resources into
  /// Resilience Hub application.
  ///
  /// Parameter [sourceArns] :
  /// The Amazon Resource Names (ARNs) for the resources.
  ///
  /// Parameter [terraformSources] :
  /// A list of terraform file s3 URLs you need to import.
  Future<ImportResourcesToDraftAppVersionResponse>
      importResourcesToDraftAppVersion({
    required String appArn,
    List<EksSource>? eksSources,
    ResourceImportStrategyType? importStrategy,
    List<String>? sourceArns,
    List<TerraformSource>? terraformSources,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      if (eksSources != null) 'eksSources': eksSources,
      if (importStrategy != null) 'importStrategy': importStrategy.value,
      if (sourceArns != null) 'sourceArns': sourceArns,
      if (terraformSources != null) 'terraformSources': terraformSources,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/import-resources-to-draft-app-version',
      exceptionFnMap: _exceptionFns,
    );
    return ImportResourcesToDraftAppVersionResponse.fromJson(response);
  }

  /// Lists the alarm recommendations for an Resilience Hub application.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [assessmentArn] :
  /// Amazon Resource Name (ARN) of the assessment. The format for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app-assessment/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of results to include in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that the remaining results can be retrieved.
  ///
  /// Parameter [nextToken] :
  /// Null, or the token from a previous call to get the next set of results.
  Future<ListAlarmRecommendationsResponse> listAlarmRecommendations({
    required String assessmentArn,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $payload = <String, dynamic>{
      'assessmentArn': assessmentArn,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/list-alarm-recommendations',
      exceptionFnMap: _exceptionFns,
    );
    return ListAlarmRecommendationsResponse.fromJson(response);
  }

  /// List of compliance drifts that were detected while running an assessment.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [assessmentArn] :
  /// Amazon Resource Name (ARN) of the assessment. The format for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app-assessment/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of compliance drifts requested.
  ///
  /// Parameter [nextToken] :
  /// Null, or the token from a previous call to get the next set of results.
  Future<ListAppAssessmentComplianceDriftsResponse>
      listAppAssessmentComplianceDrifts({
    required String assessmentArn,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $payload = <String, dynamic>{
      'assessmentArn': assessmentArn,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/list-app-assessment-compliance-drifts',
      exceptionFnMap: _exceptionFns,
    );
    return ListAppAssessmentComplianceDriftsResponse.fromJson(response);
  }

  /// List of resource drifts that were detected while running an assessment.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [assessmentArn] :
  /// Amazon Resource Name (ARN) of the assessment. The format for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app-assessment/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of drift results to include in the response. If more
  /// results exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that the remaining results can be retrieved.
  ///
  /// Parameter [nextToken] :
  /// Null, or the token from a previous call to get the next set of results.
  Future<ListAppAssessmentResourceDriftsResponse>
      listAppAssessmentResourceDrifts({
    required String assessmentArn,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $payload = <String, dynamic>{
      'assessmentArn': assessmentArn,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/list-app-assessment-resource-drifts',
      exceptionFnMap: _exceptionFns,
    );
    return ListAppAssessmentResourceDriftsResponse.fromJson(response);
  }

  /// Lists the assessments for an Resilience Hub application. You can use
  /// request parameters to refine the results for the response object.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [assessmentName] :
  /// The name for the assessment.
  ///
  /// Parameter [assessmentStatus] :
  /// The current status of the assessment for the resiliency policy.
  ///
  /// Parameter [complianceStatus] :
  /// The current status of compliance for the resiliency policy.
  ///
  /// Parameter [invoker] :
  /// Specifies the entity that invoked a specific assessment, either a
  /// <code>User</code> or the <code>System</code>.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of results to include in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that the remaining results can be retrieved.
  ///
  /// Parameter [nextToken] :
  /// Null, or the token from a previous call to get the next set of results.
  ///
  /// Parameter [reverseOrder] :
  /// The default is to sort by ascending <b>startTime</b>. To sort by
  /// descending <b>startTime</b>, set reverseOrder to <code>true</code>.
  Future<ListAppAssessmentsResponse> listAppAssessments({
    String? appArn,
    String? assessmentName,
    List<AssessmentStatus>? assessmentStatus,
    ComplianceStatus? complianceStatus,
    AssessmentInvoker? invoker,
    int? maxResults,
    String? nextToken,
    bool? reverseOrder,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $query = <String, List<String>>{
      if (appArn != null) 'appArn': [appArn],
      if (assessmentName != null) 'assessmentName': [assessmentName],
      if (assessmentStatus != null)
        'assessmentStatus': assessmentStatus.map((e) => e.value).toList(),
      if (complianceStatus != null)
        'complianceStatus': [complianceStatus.value],
      if (invoker != null) 'invoker': [invoker.value],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
      if (reverseOrder != null) 'reverseOrder': [reverseOrder.toString()],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/list-app-assessments',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListAppAssessmentsResponse.fromJson(response);
  }

  /// Lists the compliances for an Resilience Hub Application Component.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [assessmentArn] :
  /// Amazon Resource Name (ARN) of the assessment. The format for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app-assessment/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of results to include in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that the remaining results can be retrieved.
  ///
  /// Parameter [nextToken] :
  /// Null, or the token from a previous call to get the next set of results.
  Future<ListAppComponentCompliancesResponse> listAppComponentCompliances({
    required String assessmentArn,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $payload = <String, dynamic>{
      'assessmentArn': assessmentArn,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/list-app-component-compliances',
      exceptionFnMap: _exceptionFns,
    );
    return ListAppComponentCompliancesResponse.fromJson(response);
  }

  /// Lists the recommendations for an Resilience Hub Application Component.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [assessmentArn] :
  /// Amazon Resource Name (ARN) of the assessment. The format for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app-assessment/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of results to include in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that the remaining results can be retrieved.
  ///
  /// Parameter [nextToken] :
  /// Null, or the token from a previous call to get the next set of results.
  Future<ListAppComponentRecommendationsResponse>
      listAppComponentRecommendations({
    required String assessmentArn,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $payload = <String, dynamic>{
      'assessmentArn': assessmentArn,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/list-app-component-recommendations',
      exceptionFnMap: _exceptionFns,
    );
    return ListAppComponentRecommendationsResponse.fromJson(response);
  }

  /// Lists all the input sources of the Resilience Hub application. For more
  /// information about the input sources supported by Resilience Hub, see <a
  /// href="https://docs.aws.amazon.com/resilience-hub/latest/userguide/discover-structure.html">Discover
  /// the structure and describe your Resilience Hub application</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [appVersion] :
  /// Resilience Hub application version.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of input sources to be displayed per Resilience Hub
  /// application.
  ///
  /// Parameter [nextToken] :
  /// Null, or the token from a previous call to get the next set of results.
  Future<ListAppInputSourcesResponse> listAppInputSources({
    required String appArn,
    required String appVersion,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'appVersion': appVersion,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/list-app-input-sources',
      exceptionFnMap: _exceptionFns,
    );
    return ListAppInputSourcesResponse.fromJson(response);
  }

  /// Lists your Resilience Hub applications.
  /// <note>
  /// You can filter applications using only one filter at a time or without
  /// using any filter. If you try to filter applications using multiple
  /// filters, you will get the following error:
  ///
  /// <code>An error occurred (ValidationException) when calling the ListApps
  /// operation: Only one filter is supported for this operation.</code>
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [awsApplicationArn] :
  /// Amazon Resource Name (ARN) of Resource Groups group that is integrated
  /// with an AppRegistry application. For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [fromLastAssessmentTime] :
  /// Lower limit of the range that is used to filter applications based on
  /// their last assessment times.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of results to include in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that the remaining results can be retrieved.
  ///
  /// Parameter [name] :
  /// The name for the one of the listed applications.
  ///
  /// Parameter [nextToken] :
  /// Null, or the token from a previous call to get the next set of results.
  ///
  /// Parameter [reverseOrder] :
  /// The application list is sorted based on the values of
  /// <code>lastAppComplianceEvaluationTime</code> field. By default,
  /// application list is sorted in ascending order. To sort the application
  /// list in descending order, set this field to <code>True</code>.
  ///
  /// Parameter [toLastAssessmentTime] :
  /// Upper limit of the range that is used to filter the applications based on
  /// their last assessment times.
  Future<ListAppsResponse> listApps({
    String? appArn,
    String? awsApplicationArn,
    DateTime? fromLastAssessmentTime,
    int? maxResults,
    String? name,
    String? nextToken,
    bool? reverseOrder,
    DateTime? toLastAssessmentTime,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $query = <String, List<String>>{
      if (appArn != null) 'appArn': [appArn],
      if (awsApplicationArn != null) 'awsApplicationArn': [awsApplicationArn],
      if (fromLastAssessmentTime != null)
        'fromLastAssessmentTime': [
          _s.iso8601ToJson(fromLastAssessmentTime).toString()
        ],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (name != null) 'name': [name],
      if (nextToken != null) 'nextToken': [nextToken],
      if (reverseOrder != null) 'reverseOrder': [reverseOrder.toString()],
      if (toLastAssessmentTime != null)
        'toLastAssessmentTime': [
          _s.iso8601ToJson(toLastAssessmentTime).toString()
        ],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/list-apps',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListAppsResponse.fromJson(response);
  }

  /// Lists all the Application Components in the Resilience Hub application.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [appVersion] :
  /// Version of the Application Component.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of Application Components to be displayed per Resilience
  /// Hub application version.
  ///
  /// Parameter [nextToken] :
  /// Null, or the token from a previous call to get the next set of results.
  Future<ListAppVersionAppComponentsResponse> listAppVersionAppComponents({
    required String appArn,
    required String appVersion,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'appVersion': appVersion,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/list-app-version-app-components',
      exceptionFnMap: _exceptionFns,
    );
    return ListAppVersionAppComponentsResponse.fromJson(response);
  }

  /// Lists how the resources in an application version are mapped/sourced from.
  /// Mappings can be physical resource identifiers, CloudFormation stacks,
  /// resource-groups, or an application registry app.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [appVersion] :
  /// The version of the application.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of results to include in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that the remaining results can be retrieved.
  ///
  /// Parameter [nextToken] :
  /// Null, or the token from a previous call to get the next set of results.
  Future<ListAppVersionResourceMappingsResponse>
      listAppVersionResourceMappings({
    required String appArn,
    required String appVersion,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'appVersion': appVersion,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/list-app-version-resource-mappings',
      exceptionFnMap: _exceptionFns,
    );
    return ListAppVersionResourceMappingsResponse.fromJson(response);
  }

  /// Lists all the resources in an Resilience Hub application.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [appVersion] :
  /// The version of the application.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of results to include in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that the remaining results can be retrieved.
  ///
  /// Parameter [nextToken] :
  /// Null, or the token from a previous call to get the next set of results.
  ///
  /// Parameter [resolutionId] :
  /// The identifier for a specific resolution.
  Future<ListAppVersionResourcesResponse> listAppVersionResources({
    required String appArn,
    required String appVersion,
    int? maxResults,
    String? nextToken,
    String? resolutionId,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'appVersion': appVersion,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
      if (resolutionId != null) 'resolutionId': resolutionId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/list-app-version-resources',
      exceptionFnMap: _exceptionFns,
    );
    return ListAppVersionResourcesResponse.fromJson(response);
  }

  /// Lists the different versions for the Resilience Hub applications.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [endTime] :
  /// Upper limit of the time range to filter the application versions.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of results to include in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that the remaining results can be retrieved.
  ///
  /// Parameter [nextToken] :
  /// Null, or the token from a previous call to get the next set of results.
  ///
  /// Parameter [startTime] :
  /// Lower limit of the time range to filter the application versions.
  Future<ListAppVersionsResponse> listAppVersions({
    required String appArn,
    DateTime? endTime,
    int? maxResults,
    String? nextToken,
    DateTime? startTime,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $payload = <String, dynamic>{
      'appArn': appArn,
      if (endTime != null) 'endTime': unixTimestampToJson(endTime),
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
      if (startTime != null) 'startTime': unixTimestampToJson(startTime),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/list-app-versions',
      exceptionFnMap: _exceptionFns,
    );
    return ListAppVersionsResponse.fromJson(response);
  }

  /// Lists the metrics that can be exported.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [conditions] :
  /// Indicates the list of all the conditions that were applied on the metrics.
  ///
  /// Parameter [dataSource] :
  /// Indicates the data source of the metrics.
  ///
  /// Parameter [fields] :
  /// Indicates the list of fields in the data source.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of results to include in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that the remaining results can be retrieved.
  ///
  /// Parameter [nextToken] :
  /// Null, or the token from a previous call to get the next set of results.
  ///
  /// Parameter [sorts] :
  /// (Optional) Indicates the order in which you want to sort the fields in the
  /// metrics. By default, the fields are sorted in the ascending order.
  Future<ListMetricsResponse> listMetrics({
    List<Condition>? conditions,
    String? dataSource,
    List<Field>? fields,
    int? maxResults,
    String? nextToken,
    List<Sort>? sorts,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $payload = <String, dynamic>{
      if (conditions != null) 'conditions': conditions,
      if (dataSource != null) 'dataSource': dataSource,
      if (fields != null) 'fields': fields,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
      if (sorts != null) 'sorts': sorts,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/list-metrics',
      exceptionFnMap: _exceptionFns,
    );
    return ListMetricsResponse.fromJson(response);
  }

  /// Lists the recommendation templates for the Resilience Hub applications.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [assessmentArn] :
  /// Amazon Resource Name (ARN) of the assessment. The format for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app-assessment/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of results to include in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that the remaining results can be retrieved.
  ///
  /// Parameter [name] :
  /// The name for one of the listed recommendation templates.
  ///
  /// Parameter [nextToken] :
  /// Null, or the token from a previous call to get the next set of results.
  ///
  /// Parameter [recommendationTemplateArn] :
  /// The Amazon Resource Name (ARN) for a recommendation template.
  ///
  /// Parameter [reverseOrder] :
  /// The default is to sort by ascending <b>startTime</b>. To sort by
  /// descending <b>startTime</b>, set reverseOrder to <code>true</code>.
  ///
  /// Parameter [status] :
  /// Status of the action.
  Future<ListRecommendationTemplatesResponse> listRecommendationTemplates({
    String? assessmentArn,
    int? maxResults,
    String? name,
    String? nextToken,
    String? recommendationTemplateArn,
    bool? reverseOrder,
    List<RecommendationTemplateStatus>? status,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $query = <String, List<String>>{
      if (assessmentArn != null) 'assessmentArn': [assessmentArn],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (name != null) 'name': [name],
      if (nextToken != null) 'nextToken': [nextToken],
      if (recommendationTemplateArn != null)
        'recommendationTemplateArn': [recommendationTemplateArn],
      if (reverseOrder != null) 'reverseOrder': [reverseOrder.toString()],
      if (status != null) 'status': status.map((e) => e.value).toList(),
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/list-recommendation-templates',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListRecommendationTemplatesResponse.fromJson(response);
  }

  /// Lists the resiliency policies for the Resilience Hub applications.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [maxResults] :
  /// Maximum number of results to include in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that the remaining results can be retrieved.
  ///
  /// Parameter [nextToken] :
  /// Null, or the token from a previous call to get the next set of results.
  ///
  /// Parameter [policyName] :
  /// Name of the resiliency policy.
  Future<ListResiliencyPoliciesResponse> listResiliencyPolicies({
    int? maxResults,
    String? nextToken,
    String? policyName,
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
      if (policyName != null) 'policyName': [policyName],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/list-resiliency-policies',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListResiliencyPoliciesResponse.fromJson(response);
  }

  /// Lists the resource grouping recommendations suggested by Resilience Hub
  /// for your application.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of grouping recommendations to be displayed per Resilience
  /// Hub application.
  ///
  /// Parameter [nextToken] :
  /// Null, or the token from a previous call to get the next set of results.
  Future<ListResourceGroupingRecommendationsResponse>
      listResourceGroupingRecommendations({
    String? appArn,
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
      if (appArn != null) 'appArn': [appArn],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/list-resource-grouping-recommendations',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListResourceGroupingRecommendationsResponse.fromJson(response);
  }

  /// Lists the standard operating procedure (SOP) recommendations for the
  /// Resilience Hub applications.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [assessmentArn] :
  /// Amazon Resource Name (ARN) of the assessment. The format for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app-assessment/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of results to include in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that the remaining results can be retrieved.
  ///
  /// Parameter [nextToken] :
  /// Null, or the token from a previous call to get the next set of results.
  Future<ListSopRecommendationsResponse> listSopRecommendations({
    required String assessmentArn,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $payload = <String, dynamic>{
      'assessmentArn': assessmentArn,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/list-sop-recommendations',
      exceptionFnMap: _exceptionFns,
    );
    return ListSopRecommendationsResponse.fromJson(response);
  }

  /// Lists the suggested resiliency policies for the Resilience Hub
  /// applications.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [maxResults] :
  /// Maximum number of results to include in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that the remaining results can be retrieved.
  ///
  /// Parameter [nextToken] :
  /// Null, or the token from a previous call to get the next set of results.
  Future<ListSuggestedResiliencyPoliciesResponse>
      listSuggestedResiliencyPolicies({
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
      requestUri: '/list-suggested-resiliency-policies',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListSuggestedResiliencyPoliciesResponse.fromJson(response);
  }

  /// Lists the tags for your resources in your Resilience Hub applications.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) for a specific resource in your Resilience
  /// Hub application.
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

  /// Lists the test recommendations for the Resilience Hub application.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [assessmentArn] :
  /// Amazon Resource Name (ARN) of the assessment. The format for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app-assessment/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of results to include in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that the remaining results can be retrieved.
  ///
  /// Parameter [nextToken] :
  /// Null, or the token from a previous call to get the next set of results.
  Future<ListTestRecommendationsResponse> listTestRecommendations({
    required String assessmentArn,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $payload = <String, dynamic>{
      'assessmentArn': assessmentArn,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/list-test-recommendations',
      exceptionFnMap: _exceptionFns,
    );
    return ListTestRecommendationsResponse.fromJson(response);
  }

  /// Lists the resources that are not currently supported in Resilience Hub. An
  /// unsupported resource is a resource that exists in the object that was used
  /// to create an app, but is not supported by Resilience Hub.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [appVersion] :
  /// The version of the application.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of results to include in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that the remaining results can be retrieved.
  ///
  /// Parameter [nextToken] :
  /// Null, or the token from a previous call to get the next set of results.
  ///
  /// Parameter [resolutionId] :
  /// The identifier for a specific resolution.
  Future<ListUnsupportedAppVersionResourcesResponse>
      listUnsupportedAppVersionResources({
    required String appArn,
    required String appVersion,
    int? maxResults,
    String? nextToken,
    String? resolutionId,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'appVersion': appVersion,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
      if (resolutionId != null) 'resolutionId': resolutionId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/list-unsupported-app-version-resources',
      exceptionFnMap: _exceptionFns,
    );
    return ListUnsupportedAppVersionResourcesResponse.fromJson(response);
  }

  /// Publishes a new version of a specific Resilience Hub application.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [versionName] :
  /// Name of the application version.
  Future<PublishAppVersionResponse> publishAppVersion({
    required String appArn,
    String? versionName,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      if (versionName != null) 'versionName': versionName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/publish-app-version',
      exceptionFnMap: _exceptionFns,
    );
    return PublishAppVersionResponse.fromJson(response);
  }

  /// Adds or updates the app template for an Resilience Hub application draft
  /// version.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [appTemplateBody] :
  /// A JSON string that provides information about your application structure.
  /// To learn more about the <code>appTemplateBody</code> template, see the
  /// sample template provided in the <i>Examples</i> section.
  ///
  /// The <code>appTemplateBody</code> JSON string has the following structure:
  ///
  /// <ul>
  /// <li>
  /// <b> <code>resources</code> </b>
  ///
  /// The list of logical resources that must be included in the Resilience Hub
  /// application.
  ///
  /// Type: Array
  /// <note>
  /// Don't add the resources that you want to exclude.
  /// </note>
  /// Each <code>resources</code> array item includes the following fields:
  ///
  /// <ul>
  /// <li>
  /// <i> <code>logicalResourceId</code> </i>
  ///
  /// Logical identifier of the resource.
  ///
  /// Type: Object
  ///
  /// Each <code>logicalResourceId</code> object includes the following fields:
  ///
  /// <ul>
  /// <li>
  /// <code>identifier</code>
  ///
  /// Identifier of the resource.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>logicalStackName</code>
  ///
  /// The name of the CloudFormation stack this resource belongs to.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>resourceGroupName</code>
  ///
  /// The name of the resource group this resource belongs to.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>terraformSourceName</code>
  ///
  /// The name of the Terraform S3 state file this resource belongs to.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>eksSourceName</code>
  ///
  /// Name of the Amazon Elastic Kubernetes Service cluster and namespace this
  /// resource belongs to.
  /// <note>
  /// This parameter accepts values in "eks-cluster/namespace" format.
  /// </note>
  /// Type: String
  /// </li>
  /// </ul> </li>
  /// <li>
  /// <i> <code>type</code> </i>
  ///
  /// The type of resource.
  ///
  /// Type: string
  /// </li>
  /// <li>
  /// <i> <code>name</code> </i>
  ///
  /// The name of the resource.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>additionalInfo</code>
  ///
  /// Additional configuration parameters for an Resilience Hub application. If
  /// you want to implement <code>additionalInfo</code> through the Resilience
  /// Hub console rather than using an API call, see <a
  /// href="https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html">Configure
  /// the application configuration parameters</a>.
  /// <note>
  /// Currently, this parameter accepts a key-value mapping (in a string format)
  /// of only one failover region and one associated account.
  ///
  /// Key: <code>"failover-regions"</code>
  ///
  /// Value: <code>"\[{"region":"&lt;REGION&gt;",
  /// "accounts":\[{"id":"&lt;ACCOUNT_ID&gt;"}\]}\]"</code>
  /// </note> </li>
  /// </ul> </li>
  /// <li>
  /// <b> <code>appComponents</code> </b>
  ///
  /// List of Application Components that this resource belongs to. If an
  /// Application Component is not part of the Resilience Hub application, it
  /// will be added.
  ///
  /// Type: Array
  ///
  /// Each <code>appComponents</code> array item includes the following fields:
  ///
  /// <ul>
  /// <li>
  /// <code>name</code>
  ///
  /// Name of the Application Component.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>type</code>
  ///
  /// Type of Application Component. For more information about the types of
  /// Application Component, see <a
  /// href="https://docs.aws.amazon.com/resilience-hub/latest/userguide/AppComponent.grouping.html">Grouping
  /// resources in an AppComponent</a>.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>resourceNames</code>
  ///
  /// The list of included resources that are assigned to the Application
  /// Component.
  ///
  /// Type: Array of strings
  /// </li>
  /// <li>
  /// <code>additionalInfo</code>
  ///
  /// Additional configuration parameters for an Resilience Hub application. If
  /// you want to implement <code>additionalInfo</code> through the Resilience
  /// Hub console rather than using an API call, see <a
  /// href="https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html">Configure
  /// the application configuration parameters</a>.
  /// <note>
  /// Currently, this parameter accepts a key-value mapping (in a string format)
  /// of only one failover region and one associated account.
  ///
  /// Key: <code>"failover-regions"</code>
  ///
  /// Value: <code>"\[{"region":"&lt;REGION&gt;",
  /// "accounts":\[{"id":"&lt;ACCOUNT_ID&gt;"}\]}\]"</code>
  /// </note> </li>
  /// </ul> </li>
  /// <li>
  /// <b> <code>excludedResources</code> </b>
  ///
  /// The list of logical resource identifiers to be excluded from the
  /// application.
  ///
  /// Type: Array
  /// <note>
  /// Don't add the resources that you want to include.
  /// </note>
  /// Each <code>excludedResources</code> array item includes the following
  /// fields:
  ///
  /// <ul>
  /// <li>
  /// <i> <code>logicalResourceIds</code> </i>
  ///
  /// Logical identifier of the resource.
  ///
  /// Type: Object
  /// <note>
  /// You can configure only one of the following fields:
  ///
  /// <ul>
  /// <li>
  /// <code>logicalStackName</code>
  /// </li>
  /// <li>
  /// <code>resourceGroupName</code>
  /// </li>
  /// <li>
  /// <code>terraformSourceName</code>
  /// </li>
  /// <li>
  /// <code>eksSourceName</code>
  /// </li>
  /// </ul> </note>
  /// Each <code>logicalResourceIds</code> object includes the following fields:
  ///
  /// <ul>
  /// <li>
  /// <code>identifier</code>
  ///
  /// Identifier of the resource.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>logicalStackName</code>
  ///
  /// The name of the CloudFormation stack this resource belongs to.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>resourceGroupName</code>
  ///
  /// The name of the resource group this resource belongs to.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>terraformSourceName</code>
  ///
  /// The name of the Terraform S3 state file this resource belongs to.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>eksSourceName</code>
  ///
  /// Name of the Amazon Elastic Kubernetes Service cluster and namespace this
  /// resource belongs to.
  /// <note>
  /// This parameter accepts values in "eks-cluster/namespace" format.
  /// </note>
  /// Type: String
  /// </li>
  /// </ul> </li>
  /// </ul> </li>
  /// <li>
  /// <b> <code>version</code> </b>
  ///
  /// Resilience Hub application version.
  /// </li>
  /// <li>
  /// <code>additionalInfo</code>
  ///
  /// Additional configuration parameters for an Resilience Hub application. If
  /// you want to implement <code>additionalInfo</code> through the Resilience
  /// Hub console rather than using an API call, see <a
  /// href="https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html">Configure
  /// the application configuration parameters</a>.
  /// <note>
  /// Currently, this parameter accepts a key-value mapping (in a string format)
  /// of only one failover region and one associated account.
  ///
  /// Key: <code>"failover-regions"</code>
  ///
  /// Value: <code>"\[{"region":"&lt;REGION&gt;",
  /// "accounts":\[{"id":"&lt;ACCOUNT_ID&gt;"}\]}\]"</code>
  /// </note> </li>
  /// </ul>
  Future<PutDraftAppVersionTemplateResponse> putDraftAppVersionTemplate({
    required String appArn,
    required String appTemplateBody,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'appTemplateBody': appTemplateBody,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/put-draft-app-version-template',
      exceptionFnMap: _exceptionFns,
    );
    return PutDraftAppVersionTemplateResponse.fromJson(response);
  }

  /// Rejects resource grouping recommendations.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [entries] :
  /// List of resource grouping recommendations you have selected to exclude
  /// from your application.
  Future<RejectResourceGroupingRecommendationsResponse>
      rejectResourceGroupingRecommendations({
    required String appArn,
    required List<RejectGroupingRecommendationEntry> entries,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'entries': entries,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/reject-resource-grouping-recommendations',
      exceptionFnMap: _exceptionFns,
    );
    return RejectResourceGroupingRecommendationsResponse.fromJson(response);
  }

  /// Removes resource mappings from a draft application version.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [appRegistryAppNames] :
  /// The names of the registered applications you want to remove from the
  /// resource mappings.
  ///
  /// Parameter [eksSourceNames] :
  /// The names of the Amazon Elastic Kubernetes Service clusters and namespaces
  /// you want to remove from the resource mappings.
  /// <note>
  /// This parameter accepts values in "eks-cluster/namespace" format.
  /// </note>
  ///
  /// Parameter [logicalStackNames] :
  /// The names of the CloudFormation stacks you want to remove from the
  /// resource mappings.
  ///
  /// Parameter [resourceGroupNames] :
  /// The names of the resource groups you want to remove from the resource
  /// mappings.
  ///
  /// Parameter [resourceNames] :
  /// The names of the resources you want to remove from the resource mappings.
  ///
  /// Parameter [terraformSourceNames] :
  /// The names of the Terraform sources you want to remove from the resource
  /// mappings.
  Future<RemoveDraftAppVersionResourceMappingsResponse>
      removeDraftAppVersionResourceMappings({
    required String appArn,
    List<String>? appRegistryAppNames,
    List<String>? eksSourceNames,
    List<String>? logicalStackNames,
    List<String>? resourceGroupNames,
    List<String>? resourceNames,
    List<String>? terraformSourceNames,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      if (appRegistryAppNames != null)
        'appRegistryAppNames': appRegistryAppNames,
      if (eksSourceNames != null) 'eksSourceNames': eksSourceNames,
      if (logicalStackNames != null) 'logicalStackNames': logicalStackNames,
      if (resourceGroupNames != null) 'resourceGroupNames': resourceGroupNames,
      if (resourceNames != null) 'resourceNames': resourceNames,
      if (terraformSourceNames != null)
        'terraformSourceNames': terraformSourceNames,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/remove-draft-app-version-resource-mappings',
      exceptionFnMap: _exceptionFns,
    );
    return RemoveDraftAppVersionResourceMappingsResponse.fromJson(response);
  }

  /// Resolves the resources for an application version.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [appVersion] :
  /// The version of the application.
  Future<ResolveAppVersionResourcesResponse> resolveAppVersionResources({
    required String appArn,
    required String appVersion,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'appVersion': appVersion,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/resolve-app-version-resources',
      exceptionFnMap: _exceptionFns,
    );
    return ResolveAppVersionResourcesResponse.fromJson(response);
  }

  /// Creates a new application assessment for an application.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [appVersion] :
  /// The version of the application.
  ///
  /// Parameter [assessmentName] :
  /// The name for the assessment.
  ///
  /// Parameter [clientToken] :
  /// Used for an idempotency token. A client token is a unique, case-sensitive
  /// string of up to 64 ASCII characters. You should not reuse the same client
  /// token for other API requests.
  ///
  /// Parameter [tags] :
  /// Tags assigned to the resource. A tag is a label that you assign to an
  /// Amazon Web Services resource. Each tag consists of a key/value pair.
  Future<StartAppAssessmentResponse> startAppAssessment({
    required String appArn,
    required String appVersion,
    required String assessmentName,
    String? clientToken,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'appVersion': appVersion,
      'assessmentName': assessmentName,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/start-app-assessment',
      exceptionFnMap: _exceptionFns,
    );
    return StartAppAssessmentResponse.fromJson(response);
  }

  /// Initiates the export task of metrics.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [bucketName] :
  /// (Optional) Specifies the name of the Amazon Simple Storage Service bucket
  /// where the exported metrics will be stored.
  ///
  /// Parameter [clientToken] :
  /// Used for an idempotency token. A client token is a unique, case-sensitive
  /// string of up to 64 ASCII characters. You should not reuse the same client
  /// token for other API requests.
  Future<StartMetricsExportResponse> startMetricsExport({
    String? bucketName,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      if (bucketName != null) 'bucketName': bucketName,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/start-metrics-export',
      exceptionFnMap: _exceptionFns,
    );
    return StartMetricsExportResponse.fromJson(response);
  }

  /// Starts grouping recommendation task.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  Future<StartResourceGroupingRecommendationTaskResponse>
      startResourceGroupingRecommendationTask({
    required String appArn,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/start-resource-grouping-recommendation-task',
      exceptionFnMap: _exceptionFns,
    );
    return StartResourceGroupingRecommendationTaskResponse.fromJson(response);
  }

  /// Applies one or more tags to a resource.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [resourceArn] :
  /// Amazon Resource Name (ARN) of the resource.
  ///
  /// Parameter [tags] :
  /// The tags to assign to the resource. Each tag consists of a key/value pair.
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

  /// Removes one or more tags from a resource.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [resourceArn] :
  /// Amazon Resource Name (ARN) of the resource.
  ///
  /// Parameter [tagKeys] :
  /// The keys of the tags you want to remove.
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

  /// Updates an application.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [assessmentSchedule] :
  /// Assessment execution schedule with 'Daily' or 'Disabled' values.
  ///
  /// Parameter [clearResiliencyPolicyArn] :
  /// Specifies if the resiliency policy ARN should be cleared.
  ///
  /// Parameter [description] :
  /// The optional description for an app.
  ///
  /// Parameter [eventSubscriptions] :
  /// The list of events you would like to subscribe and get notification for.
  /// Currently, Resilience Hub supports notifications only for <b>Drift
  /// detected</b> and <b>Scheduled assessment failure</b> events.
  ///
  /// Parameter [permissionModel] :
  /// Defines the roles and credentials that Resilience Hub would use while
  /// creating an application, importing its resources, and running an
  /// assessment.
  ///
  /// Parameter [policyArn] :
  /// Amazon Resource Name (ARN) of the resiliency policy. The format for this
  /// ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:resiliency-policy/<code>policy-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  Future<UpdateAppResponse> updateApp({
    required String appArn,
    AppAssessmentScheduleType? assessmentSchedule,
    bool? clearResiliencyPolicyArn,
    String? description,
    List<EventSubscription>? eventSubscriptions,
    PermissionModel? permissionModel,
    String? policyArn,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      if (assessmentSchedule != null)
        'assessmentSchedule': assessmentSchedule.value,
      if (clearResiliencyPolicyArn != null)
        'clearResiliencyPolicyArn': clearResiliencyPolicyArn,
      if (description != null) 'description': description,
      if (eventSubscriptions != null) 'eventSubscriptions': eventSubscriptions,
      if (permissionModel != null) 'permissionModel': permissionModel,
      if (policyArn != null) 'policyArn': policyArn,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/update-app',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateAppResponse.fromJson(response);
  }

  /// Updates the Resilience Hub application version.
  /// <note>
  /// This API updates the Resilience Hub application draft version. To use this
  /// information for running resiliency assessments, you must publish the
  /// Resilience Hub application using the <code>PublishAppVersion</code> API.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [additionalInfo] :
  /// Additional configuration parameters for an Resilience Hub application. If
  /// you want to implement <code>additionalInfo</code> through the Resilience
  /// Hub console rather than using an API call, see <a
  /// href="https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html">Configure
  /// the application configuration parameters</a>.
  /// <note>
  /// Currently, this parameter accepts a key-value mapping (in a string format)
  /// of only one failover region and one associated account.
  ///
  /// Key: <code>"failover-regions"</code>
  ///
  /// Value: <code>"\[{"region":"&lt;REGION&gt;",
  /// "accounts":\[{"id":"&lt;ACCOUNT_ID&gt;"}\]}\]"</code>
  /// </note>
  Future<UpdateAppVersionResponse> updateAppVersion({
    required String appArn,
    Map<String, List<String>>? additionalInfo,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      if (additionalInfo != null) 'additionalInfo': additionalInfo,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/update-app-version',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateAppVersionResponse.fromJson(response);
  }

  /// Updates an existing Application Component in the Resilience Hub
  /// application.
  /// <note>
  /// This API updates the Resilience Hub application draft version. To use this
  /// Application Component for running assessments, you must publish the
  /// Resilience Hub application using the <code>PublishAppVersion</code> API.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [id] :
  /// Identifier of the Application Component.
  ///
  /// Parameter [additionalInfo] :
  /// Currently, there is no supported additional information for Application
  /// Components.
  ///
  /// Parameter [name] :
  /// Name of the Application Component.
  ///
  /// Parameter [type] :
  /// Type of Application Component. For more information about the types of
  /// Application Component, see <a
  /// href="https://docs.aws.amazon.com/resilience-hub/latest/userguide/AppComponent.grouping.html">Grouping
  /// resources in an AppComponent</a>.
  Future<UpdateAppVersionAppComponentResponse> updateAppVersionAppComponent({
    required String appArn,
    required String id,
    Map<String, List<String>>? additionalInfo,
    String? name,
    String? type,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      'id': id,
      if (additionalInfo != null) 'additionalInfo': additionalInfo,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/update-app-version-app-component',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateAppVersionAppComponentResponse.fromJson(response);
  }

  /// Updates the resource details in the Resilience Hub application.
  /// <note>
  /// <ul>
  /// <li>
  /// This action has no effect outside Resilience Hub.
  /// </li>
  /// <li>
  /// This API updates the Resilience Hub application draft version. To use this
  /// resource for running resiliency assessments, you must publish the
  /// Resilience Hub application using the <code>PublishAppVersion</code> API.
  /// </li>
  /// <li>
  /// To update application version with new <code>physicalResourceID</code>,
  /// you must call <code>ResolveAppVersionResources</code> API.
  /// </li>
  /// </ul> </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [appArn] :
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format
  /// for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [additionalInfo] :
  /// Currently, there is no supported additional information for resources.
  ///
  /// Parameter [appComponents] :
  /// List of Application Components that this resource belongs to. If an
  /// Application Component is not part of the Resilience Hub application, it
  /// will be added.
  ///
  /// Parameter [awsAccountId] :
  /// Amazon Web Services account that owns the physical resource.
  ///
  /// Parameter [awsRegion] :
  /// Amazon Web Services region that owns the physical resource.
  ///
  /// Parameter [excluded] :
  /// Indicates if a resource is excluded from an Resilience Hub application.
  /// <note>
  /// You can exclude only imported resources from an Resilience Hub
  /// application.
  /// </note>
  ///
  /// Parameter [logicalResourceId] :
  /// Logical identifier of the resource.
  ///
  /// Parameter [physicalResourceId] :
  /// Physical identifier of the resource.
  ///
  /// Parameter [resourceName] :
  /// Name of the resource.
  ///
  /// Parameter [resourceType] :
  /// Type of resource.
  Future<UpdateAppVersionResourceResponse> updateAppVersionResource({
    required String appArn,
    Map<String, List<String>>? additionalInfo,
    List<String>? appComponents,
    String? awsAccountId,
    String? awsRegion,
    bool? excluded,
    LogicalResourceId? logicalResourceId,
    String? physicalResourceId,
    String? resourceName,
    String? resourceType,
  }) async {
    final $payload = <String, dynamic>{
      'appArn': appArn,
      if (additionalInfo != null) 'additionalInfo': additionalInfo,
      if (appComponents != null) 'appComponents': appComponents,
      if (awsAccountId != null) 'awsAccountId': awsAccountId,
      if (awsRegion != null) 'awsRegion': awsRegion,
      if (excluded != null) 'excluded': excluded,
      if (logicalResourceId != null) 'logicalResourceId': logicalResourceId,
      if (physicalResourceId != null) 'physicalResourceId': physicalResourceId,
      if (resourceName != null) 'resourceName': resourceName,
      if (resourceType != null) 'resourceType': resourceType,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/update-app-version-resource',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateAppVersionResourceResponse.fromJson(response);
  }

  /// Updates a resiliency policy.
  /// <note>
  /// Resilience Hub allows you to provide a value of zero for
  /// <code>rtoInSecs</code> and <code>rpoInSecs</code> of your resiliency
  /// policy. But, while assessing your application, the lowest possible
  /// assessment result is near zero. Hence, if you provide value zero for
  /// <code>rtoInSecs</code> and <code>rpoInSecs</code>, the estimated workload
  /// RTO and estimated workload RPO result will be near zero and the
  /// <b>Compliance status</b> for your application will be set to <b>Policy
  /// breached</b>.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [policyArn] :
  /// Amazon Resource Name (ARN) of the resiliency policy. The format for this
  /// ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:resiliency-policy/<code>policy-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  ///
  /// Parameter [dataLocationConstraint] :
  /// Specifies a high-level geographical location constraint for where your
  /// resilience policy data can be stored.
  ///
  /// Parameter [policy] :
  /// Resiliency policy to be created, including the recovery time objective
  /// (RTO) and recovery point objective (RPO) in seconds.
  ///
  /// Parameter [policyDescription] :
  /// Description of the resiliency policy.
  ///
  /// Parameter [policyName] :
  /// Name of the resiliency policy.
  ///
  /// Parameter [tier] :
  /// The tier for this resiliency policy, ranging from the highest severity
  /// (<code>MissionCritical</code>) to lowest (<code>NonCritical</code>).
  Future<UpdateResiliencyPolicyResponse> updateResiliencyPolicy({
    required String policyArn,
    DataLocationConstraint? dataLocationConstraint,
    Map<DisruptionType, FailurePolicy>? policy,
    String? policyDescription,
    String? policyName,
    ResiliencyPolicyTier? tier,
  }) async {
    final $payload = <String, dynamic>{
      'policyArn': policyArn,
      if (dataLocationConstraint != null)
        'dataLocationConstraint': dataLocationConstraint.value,
      if (policy != null) 'policy': policy.map((k, e) => MapEntry(k.value, e)),
      if (policyDescription != null) 'policyDescription': policyDescription,
      if (policyName != null) 'policyName': policyName,
      if (tier != null) 'tier': tier.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/update-resiliency-policy',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateResiliencyPolicyResponse.fromJson(response);
  }
}

/// @nodoc
class AcceptResourceGroupingRecommendationsResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// List of resource grouping recommendations that could not be included in your
  /// application.
  final List<FailedGroupingRecommendationEntry> failedEntries;

  AcceptResourceGroupingRecommendationsResponse({
    required this.appArn,
    required this.failedEntries,
  });

  factory AcceptResourceGroupingRecommendationsResponse.fromJson(
      Map<String, dynamic> json) {
    return AcceptResourceGroupingRecommendationsResponse(
      appArn: (json['appArn'] as String?) ?? '',
      failedEntries: ((json['failedEntries'] as List?) ?? const [])
          .nonNulls
          .map((e) => FailedGroupingRecommendationEntry.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final failedEntries = this.failedEntries;
    return {
      'appArn': appArn,
      'failedEntries': failedEntries,
    };
  }
}

/// @nodoc
class AddDraftAppVersionResourceMappingsResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// The version of the application.
  final String appVersion;

  /// List of sources that are used to map a logical resource from the template to
  /// a physical resource. You can use sources such as CloudFormation, Terraform
  /// state files, AppRegistry applications, or Amazon EKS.
  final List<ResourceMapping> resourceMappings;

  AddDraftAppVersionResourceMappingsResponse({
    required this.appArn,
    required this.appVersion,
    required this.resourceMappings,
  });

  factory AddDraftAppVersionResourceMappingsResponse.fromJson(
      Map<String, dynamic> json) {
    return AddDraftAppVersionResourceMappingsResponse(
      appArn: (json['appArn'] as String?) ?? '',
      appVersion: (json['appVersion'] as String?) ?? '',
      resourceMappings: ((json['resourceMappings'] as List?) ?? const [])
          .nonNulls
          .map((e) => ResourceMapping.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    final resourceMappings = this.resourceMappings;
    return {
      'appArn': appArn,
      'appVersion': appVersion,
      'resourceMappings': resourceMappings,
    };
  }
}

/// @nodoc
class BatchUpdateRecommendationStatusResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// A list of items with error details about each item, which could not be
  /// included or excluded.
  final List<BatchUpdateRecommendationStatusFailedEntry> failedEntries;

  /// A list of items that were included or excluded.
  final List<BatchUpdateRecommendationStatusSuccessfulEntry> successfulEntries;

  BatchUpdateRecommendationStatusResponse({
    required this.appArn,
    required this.failedEntries,
    required this.successfulEntries,
  });

  factory BatchUpdateRecommendationStatusResponse.fromJson(
      Map<String, dynamic> json) {
    return BatchUpdateRecommendationStatusResponse(
      appArn: (json['appArn'] as String?) ?? '',
      failedEntries: ((json['failedEntries'] as List?) ?? const [])
          .nonNulls
          .map((e) => BatchUpdateRecommendationStatusFailedEntry.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      successfulEntries: ((json['successfulEntries'] as List?) ?? const [])
          .nonNulls
          .map((e) => BatchUpdateRecommendationStatusSuccessfulEntry.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final failedEntries = this.failedEntries;
    final successfulEntries = this.successfulEntries;
    return {
      'appArn': appArn,
      'failedEntries': failedEntries,
      'successfulEntries': successfulEntries,
    };
  }
}

/// @nodoc
class CreateAppResponse {
  /// The created application returned as an object with details including
  /// compliance status, creation time, description, resiliency score, and more.
  final App app;

  CreateAppResponse({
    required this.app,
  });

  factory CreateAppResponse.fromJson(Map<String, dynamic> json) {
    return CreateAppResponse(
      app: App.fromJson(
          (json['app'] as Map<String, dynamic>?) ?? const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final app = this.app;
    return {
      'app': app,
    };
  }
}

/// @nodoc
class CreateAppVersionAppComponentResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// Resilience Hub application version.
  final String appVersion;

  /// List of Application Components that belong to this resource.
  final AppComponent? appComponent;

  CreateAppVersionAppComponentResponse({
    required this.appArn,
    required this.appVersion,
    this.appComponent,
  });

  factory CreateAppVersionAppComponentResponse.fromJson(
      Map<String, dynamic> json) {
    return CreateAppVersionAppComponentResponse(
      appArn: (json['appArn'] as String?) ?? '',
      appVersion: (json['appVersion'] as String?) ?? '',
      appComponent: json['appComponent'] != null
          ? AppComponent.fromJson(json['appComponent'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    final appComponent = this.appComponent;
    return {
      'appArn': appArn,
      'appVersion': appVersion,
      if (appComponent != null) 'appComponent': appComponent,
    };
  }
}

/// @nodoc
class CreateAppVersionResourceResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// Resilience Hub application version.
  final String appVersion;

  /// Defines a physical resource. A physical resource is a resource that exists
  /// in your account. It can be identified using an Amazon Resource Name (ARN) or
  /// a Resilience Hub-native identifier.
  final PhysicalResource? physicalResource;

  CreateAppVersionResourceResponse({
    required this.appArn,
    required this.appVersion,
    this.physicalResource,
  });

  factory CreateAppVersionResourceResponse.fromJson(Map<String, dynamic> json) {
    return CreateAppVersionResourceResponse(
      appArn: (json['appArn'] as String?) ?? '',
      appVersion: (json['appVersion'] as String?) ?? '',
      physicalResource: json['physicalResource'] != null
          ? PhysicalResource.fromJson(
              json['physicalResource'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    final physicalResource = this.physicalResource;
    return {
      'appArn': appArn,
      'appVersion': appVersion,
      if (physicalResource != null) 'physicalResource': physicalResource,
    };
  }
}

/// @nodoc
class CreateRecommendationTemplateResponse {
  /// The newly created recommendation template, returned as an object. This
  /// object includes the template's name, format, status, tags, Amazon S3 bucket
  /// location, and more.
  final RecommendationTemplate? recommendationTemplate;

  CreateRecommendationTemplateResponse({
    this.recommendationTemplate,
  });

  factory CreateRecommendationTemplateResponse.fromJson(
      Map<String, dynamic> json) {
    return CreateRecommendationTemplateResponse(
      recommendationTemplate: json['recommendationTemplate'] != null
          ? RecommendationTemplate.fromJson(
              json['recommendationTemplate'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final recommendationTemplate = this.recommendationTemplate;
    return {
      if (recommendationTemplate != null)
        'recommendationTemplate': recommendationTemplate,
    };
  }
}

/// @nodoc
class CreateResiliencyPolicyResponse {
  /// The type of resiliency policy that was created, including the recovery time
  /// objective (RTO) and recovery point objective (RPO) in seconds.
  final ResiliencyPolicy policy;

  CreateResiliencyPolicyResponse({
    required this.policy,
  });

  factory CreateResiliencyPolicyResponse.fromJson(Map<String, dynamic> json) {
    return CreateResiliencyPolicyResponse(
      policy: ResiliencyPolicy.fromJson(
          (json['policy'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final policy = this.policy;
    return {
      'policy': policy,
    };
  }
}

/// @nodoc
class DeleteAppResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  DeleteAppResponse({
    required this.appArn,
  });

  factory DeleteAppResponse.fromJson(Map<String, dynamic> json) {
    return DeleteAppResponse(
      appArn: (json['appArn'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    return {
      'appArn': appArn,
    };
  }
}

/// @nodoc
class DeleteAppAssessmentResponse {
  /// Amazon Resource Name (ARN) of the assessment. The format for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app-assessment/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String assessmentArn;

  /// The current status of the assessment for the resiliency policy.
  final AssessmentStatus assessmentStatus;

  DeleteAppAssessmentResponse({
    required this.assessmentArn,
    required this.assessmentStatus,
  });

  factory DeleteAppAssessmentResponse.fromJson(Map<String, dynamic> json) {
    return DeleteAppAssessmentResponse(
      assessmentArn: (json['assessmentArn'] as String?) ?? '',
      assessmentStatus: AssessmentStatus.fromString(
          (json['assessmentStatus'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final assessmentArn = this.assessmentArn;
    final assessmentStatus = this.assessmentStatus;
    return {
      'assessmentArn': assessmentArn,
      'assessmentStatus': assessmentStatus.value,
    };
  }
}

/// @nodoc
class DeleteAppInputSourceResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String? appArn;

  /// Name of the input source from where the application resource is imported
  /// from.
  final AppInputSource? appInputSource;

  DeleteAppInputSourceResponse({
    this.appArn,
    this.appInputSource,
  });

  factory DeleteAppInputSourceResponse.fromJson(Map<String, dynamic> json) {
    return DeleteAppInputSourceResponse(
      appArn: json['appArn'] as String?,
      appInputSource: json['appInputSource'] != null
          ? AppInputSource.fromJson(
              json['appInputSource'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appInputSource = this.appInputSource;
    return {
      if (appArn != null) 'appArn': appArn,
      if (appInputSource != null) 'appInputSource': appInputSource,
    };
  }
}

/// @nodoc
class DeleteAppVersionAppComponentResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// Resilience Hub application version.
  final String appVersion;

  /// List of Application Components that belong to this resource.
  final AppComponent? appComponent;

  DeleteAppVersionAppComponentResponse({
    required this.appArn,
    required this.appVersion,
    this.appComponent,
  });

  factory DeleteAppVersionAppComponentResponse.fromJson(
      Map<String, dynamic> json) {
    return DeleteAppVersionAppComponentResponse(
      appArn: (json['appArn'] as String?) ?? '',
      appVersion: (json['appVersion'] as String?) ?? '',
      appComponent: json['appComponent'] != null
          ? AppComponent.fromJson(json['appComponent'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    final appComponent = this.appComponent;
    return {
      'appArn': appArn,
      'appVersion': appVersion,
      if (appComponent != null) 'appComponent': appComponent,
    };
  }
}

/// @nodoc
class DeleteAppVersionResourceResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// Resilience Hub application version.
  final String appVersion;

  /// Defines a physical resource. A physical resource is a resource that exists
  /// in your account. It can be identified using an Amazon Resource Name (ARN) or
  /// a Resilience Hub-native identifier.
  final PhysicalResource? physicalResource;

  DeleteAppVersionResourceResponse({
    required this.appArn,
    required this.appVersion,
    this.physicalResource,
  });

  factory DeleteAppVersionResourceResponse.fromJson(Map<String, dynamic> json) {
    return DeleteAppVersionResourceResponse(
      appArn: (json['appArn'] as String?) ?? '',
      appVersion: (json['appVersion'] as String?) ?? '',
      physicalResource: json['physicalResource'] != null
          ? PhysicalResource.fromJson(
              json['physicalResource'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    final physicalResource = this.physicalResource;
    return {
      'appArn': appArn,
      'appVersion': appVersion,
      if (physicalResource != null) 'physicalResource': physicalResource,
    };
  }
}

/// @nodoc
class DeleteRecommendationTemplateResponse {
  /// The Amazon Resource Name (ARN) for a recommendation template.
  final String recommendationTemplateArn;

  /// Status of the action.
  final RecommendationTemplateStatus status;

  DeleteRecommendationTemplateResponse({
    required this.recommendationTemplateArn,
    required this.status,
  });

  factory DeleteRecommendationTemplateResponse.fromJson(
      Map<String, dynamic> json) {
    return DeleteRecommendationTemplateResponse(
      recommendationTemplateArn:
          (json['recommendationTemplateArn'] as String?) ?? '',
      status: RecommendationTemplateStatus.fromString(
          (json['status'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final recommendationTemplateArn = this.recommendationTemplateArn;
    final status = this.status;
    return {
      'recommendationTemplateArn': recommendationTemplateArn,
      'status': status.value,
    };
  }
}

/// @nodoc
class DeleteResiliencyPolicyResponse {
  /// Amazon Resource Name (ARN) of the resiliency policy. The format for this ARN
  /// is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:resiliency-policy/<code>policy-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String policyArn;

  DeleteResiliencyPolicyResponse({
    required this.policyArn,
  });

  factory DeleteResiliencyPolicyResponse.fromJson(Map<String, dynamic> json) {
    return DeleteResiliencyPolicyResponse(
      policyArn: (json['policyArn'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final policyArn = this.policyArn;
    return {
      'policyArn': policyArn,
    };
  }
}

/// @nodoc
class DescribeAppResponse {
  /// The specified application, returned as an object with details including
  /// compliance status, creation time, description, resiliency score, and more.
  final App app;

  DescribeAppResponse({
    required this.app,
  });

  factory DescribeAppResponse.fromJson(Map<String, dynamic> json) {
    return DescribeAppResponse(
      app: App.fromJson(
          (json['app'] as Map<String, dynamic>?) ?? const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final app = this.app;
    return {
      'app': app,
    };
  }
}

/// @nodoc
class DescribeAppAssessmentResponse {
  /// The assessment for an Resilience Hub application, returned as an object.
  /// This object includes Amazon Resource Names (ARNs), compliance information,
  /// compliance status, cost, messages, resiliency scores, and more.
  final AppAssessment assessment;

  DescribeAppAssessmentResponse({
    required this.assessment,
  });

  factory DescribeAppAssessmentResponse.fromJson(Map<String, dynamic> json) {
    return DescribeAppAssessmentResponse(
      assessment: AppAssessment.fromJson(
          (json['assessment'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final assessment = this.assessment;
    return {
      'assessment': assessment,
    };
  }
}

/// @nodoc
class DescribeAppVersionResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// Resilience Hub application version.
  final String appVersion;

  /// Additional configuration parameters for an Resilience Hub application. If
  /// you want to implement <code>additionalInfo</code> through the Resilience Hub
  /// console rather than using an API call, see <a
  /// href="https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html">Configure
  /// the application configuration parameters</a>.
  /// <note>
  /// Currently, this parameter supports only failover region and account.
  /// </note>
  final Map<String, List<String>>? additionalInfo;

  DescribeAppVersionResponse({
    required this.appArn,
    required this.appVersion,
    this.additionalInfo,
  });

  factory DescribeAppVersionResponse.fromJson(Map<String, dynamic> json) {
    return DescribeAppVersionResponse(
      appArn: (json['appArn'] as String?) ?? '',
      appVersion: (json['appVersion'] as String?) ?? '',
      additionalInfo: (json['additionalInfo'] as Map<String, dynamic>?)?.map((k,
              e) =>
          MapEntry(k, (e as List).nonNulls.map((e) => e as String).toList())),
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    final additionalInfo = this.additionalInfo;
    return {
      'appArn': appArn,
      'appVersion': appVersion,
      if (additionalInfo != null) 'additionalInfo': additionalInfo,
    };
  }
}

/// @nodoc
class DescribeAppVersionAppComponentResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// Resilience Hub application version.
  final String appVersion;

  /// List of Application Components that belong to this resource.
  final AppComponent? appComponent;

  DescribeAppVersionAppComponentResponse({
    required this.appArn,
    required this.appVersion,
    this.appComponent,
  });

  factory DescribeAppVersionAppComponentResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeAppVersionAppComponentResponse(
      appArn: (json['appArn'] as String?) ?? '',
      appVersion: (json['appVersion'] as String?) ?? '',
      appComponent: json['appComponent'] != null
          ? AppComponent.fromJson(json['appComponent'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    final appComponent = this.appComponent;
    return {
      'appArn': appArn,
      'appVersion': appVersion,
      if (appComponent != null) 'appComponent': appComponent,
    };
  }
}

/// @nodoc
class DescribeAppVersionResourceResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// Resilience Hub application version.
  final String appVersion;

  /// Defines a physical resource. A physical resource is a resource that exists
  /// in your account. It can be identified using an Amazon Resource Name (ARN) or
  /// a Resilience Hub-native identifier.
  final PhysicalResource? physicalResource;

  DescribeAppVersionResourceResponse({
    required this.appArn,
    required this.appVersion,
    this.physicalResource,
  });

  factory DescribeAppVersionResourceResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeAppVersionResourceResponse(
      appArn: (json['appArn'] as String?) ?? '',
      appVersion: (json['appVersion'] as String?) ?? '',
      physicalResource: json['physicalResource'] != null
          ? PhysicalResource.fromJson(
              json['physicalResource'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    final physicalResource = this.physicalResource;
    return {
      'appArn': appArn,
      'appVersion': appVersion,
      if (physicalResource != null) 'physicalResource': physicalResource,
    };
  }
}

/// @nodoc
class DescribeAppVersionResourcesResolutionStatusResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// The version of the application.
  final String appVersion;

  /// The identifier for a specific resolution.
  final String resolutionId;

  /// Status of the action.
  final ResourceResolutionStatusType status;

  /// The returned error message for the request.
  final String? errorMessage;

  DescribeAppVersionResourcesResolutionStatusResponse({
    required this.appArn,
    required this.appVersion,
    required this.resolutionId,
    required this.status,
    this.errorMessage,
  });

  factory DescribeAppVersionResourcesResolutionStatusResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeAppVersionResourcesResolutionStatusResponse(
      appArn: (json['appArn'] as String?) ?? '',
      appVersion: (json['appVersion'] as String?) ?? '',
      resolutionId: (json['resolutionId'] as String?) ?? '',
      status: ResourceResolutionStatusType.fromString(
          (json['status'] as String?) ?? ''),
      errorMessage: json['errorMessage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    final resolutionId = this.resolutionId;
    final status = this.status;
    final errorMessage = this.errorMessage;
    return {
      'appArn': appArn,
      'appVersion': appVersion,
      'resolutionId': resolutionId,
      'status': status.value,
      if (errorMessage != null) 'errorMessage': errorMessage,
    };
  }
}

/// @nodoc
class DescribeAppVersionTemplateResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// A JSON string that provides information about your application structure. To
  /// learn more about the <code>appTemplateBody</code> template, see the sample
  /// template provided in the <i>Examples</i> section.
  ///
  /// The <code>appTemplateBody</code> JSON string has the following structure:
  ///
  /// <ul>
  /// <li>
  /// <b> <code>resources</code> </b>
  ///
  /// The list of logical resources that must be included in the Resilience Hub
  /// application.
  ///
  /// Type: Array
  /// <note>
  /// Don't add the resources that you want to exclude.
  /// </note>
  /// Each <code>resources</code> array item includes the following fields:
  ///
  /// <ul>
  /// <li>
  /// <i> <code>logicalResourceId</code> </i>
  ///
  /// Logical identifier of the resource.
  ///
  /// Type: Object
  ///
  /// Each <code>logicalResourceId</code> object includes the following fields:
  ///
  /// <ul>
  /// <li>
  /// <code>identifier</code>
  ///
  /// Identifier of the resource.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>logicalStackName</code>
  ///
  /// The name of the CloudFormation stack this resource belongs to.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>resourceGroupName</code>
  ///
  /// The name of the resource group this resource belongs to.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>terraformSourceName</code>
  ///
  /// The name of the Terraform S3 state file this resource belongs to.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>eksSourceName</code>
  ///
  /// Name of the Amazon Elastic Kubernetes Service cluster and namespace this
  /// resource belongs to.
  /// <note>
  /// This parameter accepts values in "eks-cluster/namespace" format.
  /// </note>
  /// Type: String
  /// </li>
  /// </ul> </li>
  /// <li>
  /// <i> <code>type</code> </i>
  ///
  /// The type of resource.
  ///
  /// Type: string
  /// </li>
  /// <li>
  /// <i> <code>name</code> </i>
  ///
  /// The name of the resource.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>additionalInfo</code>
  ///
  /// Additional configuration parameters for an Resilience Hub application. If
  /// you want to implement <code>additionalInfo</code> through the Resilience Hub
  /// console rather than using an API call, see <a
  /// href="https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html">Configure
  /// the application configuration parameters</a>.
  /// <note>
  /// Currently, this parameter accepts a key-value mapping (in a string format)
  /// of only one failover region and one associated account.
  ///
  /// Key: <code>"failover-regions"</code>
  ///
  /// Value: <code>"\[{"region":"&lt;REGION&gt;",
  /// "accounts":\[{"id":"&lt;ACCOUNT_ID&gt;"}\]}\]"</code>
  /// </note> </li>
  /// </ul> </li>
  /// <li>
  /// <b> <code>appComponents</code> </b>
  ///
  /// List of Application Components that this resource belongs to. If an
  /// Application Component is not part of the Resilience Hub application, it will
  /// be added.
  ///
  /// Type: Array
  ///
  /// Each <code>appComponents</code> array item includes the following fields:
  ///
  /// <ul>
  /// <li>
  /// <code>name</code>
  ///
  /// Name of the Application Component.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>type</code>
  ///
  /// Type of Application Component. For more information about the types of
  /// Application Component, see <a
  /// href="https://docs.aws.amazon.com/resilience-hub/latest/userguide/AppComponent.grouping.html">Grouping
  /// resources in an AppComponent</a>.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>resourceNames</code>
  ///
  /// The list of included resources that are assigned to the Application
  /// Component.
  ///
  /// Type: Array of strings
  /// </li>
  /// <li>
  /// <code>additionalInfo</code>
  ///
  /// Additional configuration parameters for an Resilience Hub application. If
  /// you want to implement <code>additionalInfo</code> through the Resilience Hub
  /// console rather than using an API call, see <a
  /// href="https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html">Configure
  /// the application configuration parameters</a>.
  /// <note>
  /// Currently, this parameter accepts a key-value mapping (in a string format)
  /// of only one failover region and one associated account.
  ///
  /// Key: <code>"failover-regions"</code>
  ///
  /// Value: <code>"\[{"region":"&lt;REGION&gt;",
  /// "accounts":\[{"id":"&lt;ACCOUNT_ID&gt;"}\]}\]"</code>
  /// </note> </li>
  /// </ul> </li>
  /// <li>
  /// <b> <code>excludedResources</code> </b>
  ///
  /// The list of logical resource identifiers to be excluded from the
  /// application.
  ///
  /// Type: Array
  /// <note>
  /// Don't add the resources that you want to include.
  /// </note>
  /// Each <code>excludedResources</code> array item includes the following
  /// fields:
  ///
  /// <ul>
  /// <li>
  /// <i> <code>logicalResourceIds</code> </i>
  ///
  /// Logical identifier of the resource.
  ///
  /// Type: Object
  /// <note>
  /// You can configure only one of the following fields:
  ///
  /// <ul>
  /// <li>
  /// <code>logicalStackName</code>
  /// </li>
  /// <li>
  /// <code>resourceGroupName</code>
  /// </li>
  /// <li>
  /// <code>terraformSourceName</code>
  /// </li>
  /// <li>
  /// <code>eksSourceName</code>
  /// </li>
  /// </ul> </note>
  /// Each <code>logicalResourceIds</code> object includes the following fields:
  ///
  /// <ul>
  /// <li>
  /// <code>identifier</code>
  ///
  /// Identifier of the resource.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>logicalStackName</code>
  ///
  /// The name of the CloudFormation stack this resource belongs to.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>resourceGroupName</code>
  ///
  /// The name of the resource group this resource belongs to.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>terraformSourceName</code>
  ///
  /// The name of the Terraform S3 state file this resource belongs to.
  ///
  /// Type: String
  /// </li>
  /// <li>
  /// <code>eksSourceName</code>
  ///
  /// Name of the Amazon Elastic Kubernetes Service cluster and namespace this
  /// resource belongs to.
  /// <note>
  /// This parameter accepts values in "eks-cluster/namespace" format.
  /// </note>
  /// Type: String
  /// </li>
  /// </ul> </li>
  /// </ul> </li>
  /// <li>
  /// <b> <code>version</code> </b>
  ///
  /// Resilience Hub application version.
  /// </li>
  /// <li>
  /// <code>additionalInfo</code>
  ///
  /// Additional configuration parameters for an Resilience Hub application. If
  /// you want to implement <code>additionalInfo</code> through the Resilience Hub
  /// console rather than using an API call, see <a
  /// href="https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html">Configure
  /// the application configuration parameters</a>.
  /// <note>
  /// Currently, this parameter accepts a key-value mapping (in a string format)
  /// of only one failover region and one associated account.
  ///
  /// Key: <code>"failover-regions"</code>
  ///
  /// Value: <code>"\[{"region":"&lt;REGION&gt;",
  /// "accounts":\[{"id":"&lt;ACCOUNT_ID&gt;"}\]}\]"</code>
  /// </note> </li>
  /// </ul>
  final String appTemplateBody;

  /// The version of the application.
  final String appVersion;

  DescribeAppVersionTemplateResponse({
    required this.appArn,
    required this.appTemplateBody,
    required this.appVersion,
  });

  factory DescribeAppVersionTemplateResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeAppVersionTemplateResponse(
      appArn: (json['appArn'] as String?) ?? '',
      appTemplateBody: (json['appTemplateBody'] as String?) ?? '',
      appVersion: (json['appVersion'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appTemplateBody = this.appTemplateBody;
    final appVersion = this.appVersion;
    return {
      'appArn': appArn,
      'appTemplateBody': appTemplateBody,
      'appVersion': appVersion,
    };
  }
}

/// @nodoc
class DescribeDraftAppVersionResourcesImportStatusResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// The version of the application.
  final String appVersion;

  /// Status of the action.
  final ResourceImportStatusType status;

  /// The time when the status last changed.
  final DateTime statusChangeTime;

  /// List of errors that were encountered while importing resources.
  final List<ErrorDetail>? errorDetails;

  /// The error message returned for the resource request.
  final String? errorMessage;

  DescribeDraftAppVersionResourcesImportStatusResponse({
    required this.appArn,
    required this.appVersion,
    required this.status,
    required this.statusChangeTime,
    this.errorDetails,
    this.errorMessage,
  });

  factory DescribeDraftAppVersionResourcesImportStatusResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeDraftAppVersionResourcesImportStatusResponse(
      appArn: (json['appArn'] as String?) ?? '',
      appVersion: (json['appVersion'] as String?) ?? '',
      status: ResourceImportStatusType.fromString(
          (json['status'] as String?) ?? ''),
      statusChangeTime:
          nonNullableTimeStampFromJson(json['statusChangeTime'] ?? 0),
      errorDetails: (json['errorDetails'] as List?)
          ?.nonNulls
          .map((e) => ErrorDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorMessage: json['errorMessage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    final status = this.status;
    final statusChangeTime = this.statusChangeTime;
    final errorDetails = this.errorDetails;
    final errorMessage = this.errorMessage;
    return {
      'appArn': appArn,
      'appVersion': appVersion,
      'status': status.value,
      'statusChangeTime': unixTimestampToJson(statusChangeTime),
      if (errorDetails != null) 'errorDetails': errorDetails,
      if (errorMessage != null) 'errorMessage': errorMessage,
    };
  }
}

/// @nodoc
class DescribeMetricsExportResponse {
  /// Identifier for the metrics export task.
  final String metricsExportId;

  /// Indicates the status of the metrics export task.
  final MetricsExportStatusType status;

  /// Explains the error that occurred while exporting the metrics.
  final String? errorMessage;

  /// Specifies the name of the Amazon S3 bucket where the exported metrics is
  /// stored.
  final S3Location? exportLocation;

  DescribeMetricsExportResponse({
    required this.metricsExportId,
    required this.status,
    this.errorMessage,
    this.exportLocation,
  });

  factory DescribeMetricsExportResponse.fromJson(Map<String, dynamic> json) {
    return DescribeMetricsExportResponse(
      metricsExportId: (json['metricsExportId'] as String?) ?? '',
      status:
          MetricsExportStatusType.fromString((json['status'] as String?) ?? ''),
      errorMessage: json['errorMessage'] as String?,
      exportLocation: json['exportLocation'] != null
          ? S3Location.fromJson(json['exportLocation'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final metricsExportId = this.metricsExportId;
    final status = this.status;
    final errorMessage = this.errorMessage;
    final exportLocation = this.exportLocation;
    return {
      'metricsExportId': metricsExportId,
      'status': status.value,
      if (errorMessage != null) 'errorMessage': errorMessage,
      if (exportLocation != null) 'exportLocation': exportLocation,
    };
  }
}

/// @nodoc
class DescribeResiliencyPolicyResponse {
  /// Information about the specific resiliency policy, returned as an object.
  /// This object includes creation time, data location constraints, its name,
  /// description, tags, the recovery time objective (RTO) and recovery point
  /// objective (RPO) in seconds, and more.
  final ResiliencyPolicy policy;

  DescribeResiliencyPolicyResponse({
    required this.policy,
  });

  factory DescribeResiliencyPolicyResponse.fromJson(Map<String, dynamic> json) {
    return DescribeResiliencyPolicyResponse(
      policy: ResiliencyPolicy.fromJson(
          (json['policy'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final policy = this.policy;
    return {
      'policy': policy,
    };
  }
}

/// @nodoc
class DescribeResourceGroupingRecommendationTaskResponse {
  /// Identifier of the grouping recommendation task.
  final String groupingId;

  /// Status of the action.
  final ResourcesGroupingRecGenStatusType status;

  /// Error that occurred while generating a grouping recommendation.
  final String? errorMessage;

  DescribeResourceGroupingRecommendationTaskResponse({
    required this.groupingId,
    required this.status,
    this.errorMessage,
  });

  factory DescribeResourceGroupingRecommendationTaskResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeResourceGroupingRecommendationTaskResponse(
      groupingId: (json['groupingId'] as String?) ?? '',
      status: ResourcesGroupingRecGenStatusType.fromString(
          (json['status'] as String?) ?? ''),
      errorMessage: json['errorMessage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final groupingId = this.groupingId;
    final status = this.status;
    final errorMessage = this.errorMessage;
    return {
      'groupingId': groupingId,
      'status': status.value,
      if (errorMessage != null) 'errorMessage': errorMessage,
    };
  }
}

/// @nodoc
class ImportResourcesToDraftAppVersionResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// The version of the application.
  final String appVersion;

  /// Status of the action.
  final ResourceImportStatusType status;

  /// The input sources of the Amazon Elastic Kubernetes Service resources you
  /// have imported.
  final List<EksSource>? eksSources;

  /// The Amazon Resource Names (ARNs) for the resources you have imported.
  final List<String>? sourceArns;

  /// A list of terraform file s3 URLs you have imported.
  final List<TerraformSource>? terraformSources;

  ImportResourcesToDraftAppVersionResponse({
    required this.appArn,
    required this.appVersion,
    required this.status,
    this.eksSources,
    this.sourceArns,
    this.terraformSources,
  });

  factory ImportResourcesToDraftAppVersionResponse.fromJson(
      Map<String, dynamic> json) {
    return ImportResourcesToDraftAppVersionResponse(
      appArn: (json['appArn'] as String?) ?? '',
      appVersion: (json['appVersion'] as String?) ?? '',
      status: ResourceImportStatusType.fromString(
          (json['status'] as String?) ?? ''),
      eksSources: (json['eksSources'] as List?)
          ?.nonNulls
          .map((e) => EksSource.fromJson(e as Map<String, dynamic>))
          .toList(),
      sourceArns: (json['sourceArns'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      terraformSources: (json['terraformSources'] as List?)
          ?.nonNulls
          .map((e) => TerraformSource.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    final status = this.status;
    final eksSources = this.eksSources;
    final sourceArns = this.sourceArns;
    final terraformSources = this.terraformSources;
    return {
      'appArn': appArn,
      'appVersion': appVersion,
      'status': status.value,
      if (eksSources != null) 'eksSources': eksSources,
      if (sourceArns != null) 'sourceArns': sourceArns,
      if (terraformSources != null) 'terraformSources': terraformSources,
    };
  }
}

/// @nodoc
class ListAlarmRecommendationsResponse {
  /// The alarm recommendations for an Resilience Hub application, returned as an
  /// object. This object includes Application Component names, descriptions,
  /// information about whether a recommendation has already been implemented or
  /// not, prerequisites, and more.
  final List<AlarmRecommendation> alarmRecommendations;

  /// Token for the next set of results, or null if there are no more results.
  final String? nextToken;

  ListAlarmRecommendationsResponse({
    required this.alarmRecommendations,
    this.nextToken,
  });

  factory ListAlarmRecommendationsResponse.fromJson(Map<String, dynamic> json) {
    return ListAlarmRecommendationsResponse(
      alarmRecommendations: ((json['alarmRecommendations'] as List?) ??
              const [])
          .nonNulls
          .map((e) => AlarmRecommendation.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final alarmRecommendations = this.alarmRecommendations;
    final nextToken = this.nextToken;
    return {
      'alarmRecommendations': alarmRecommendations,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAppAssessmentComplianceDriftsResponse {
  /// Indicates compliance drifts (recovery time objective (RTO) and recovery
  /// point objective (RPO)) detected for an assessed entity.
  final List<ComplianceDrift> complianceDrifts;

  /// Null, or the token from a previous call to get the next set of results.
  final String? nextToken;

  ListAppAssessmentComplianceDriftsResponse({
    required this.complianceDrifts,
    this.nextToken,
  });

  factory ListAppAssessmentComplianceDriftsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListAppAssessmentComplianceDriftsResponse(
      complianceDrifts: ((json['complianceDrifts'] as List?) ?? const [])
          .nonNulls
          .map((e) => ComplianceDrift.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final complianceDrifts = this.complianceDrifts;
    final nextToken = this.nextToken;
    return {
      'complianceDrifts': complianceDrifts,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAppAssessmentResourceDriftsResponse {
  /// Indicates all the resource drifts detected for an assessed entity.
  final List<ResourceDrift> resourceDrifts;

  /// Null, or the token from a previous call to get the next set of results.
  final String? nextToken;

  ListAppAssessmentResourceDriftsResponse({
    required this.resourceDrifts,
    this.nextToken,
  });

  factory ListAppAssessmentResourceDriftsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListAppAssessmentResourceDriftsResponse(
      resourceDrifts: ((json['resourceDrifts'] as List?) ?? const [])
          .nonNulls
          .map((e) => ResourceDrift.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final resourceDrifts = this.resourceDrifts;
    final nextToken = this.nextToken;
    return {
      'resourceDrifts': resourceDrifts,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAppAssessmentsResponse {
  /// The summaries for the specified assessments, returned as an object. This
  /// object includes application versions, associated Amazon Resource Numbers
  /// (ARNs), cost, messages, resiliency scores, and more.
  final List<AppAssessmentSummary> assessmentSummaries;

  /// Token for the next set of results, or null if there are no more results.
  final String? nextToken;

  ListAppAssessmentsResponse({
    required this.assessmentSummaries,
    this.nextToken,
  });

  factory ListAppAssessmentsResponse.fromJson(Map<String, dynamic> json) {
    return ListAppAssessmentsResponse(
      assessmentSummaries: ((json['assessmentSummaries'] as List?) ?? const [])
          .nonNulls
          .map((e) => AppAssessmentSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assessmentSummaries = this.assessmentSummaries;
    final nextToken = this.nextToken;
    return {
      'assessmentSummaries': assessmentSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAppComponentCompliancesResponse {
  /// The compliances for an Resilience Hub Application Component, returned as an
  /// object. This object contains the names of the Application Components,
  /// compliances, costs, resiliency scores, outage scores, and more.
  final List<AppComponentCompliance> componentCompliances;

  /// Token for the next set of results, or null if there are no more results.
  final String? nextToken;

  ListAppComponentCompliancesResponse({
    required this.componentCompliances,
    this.nextToken,
  });

  factory ListAppComponentCompliancesResponse.fromJson(
      Map<String, dynamic> json) {
    return ListAppComponentCompliancesResponse(
      componentCompliances: ((json['componentCompliances'] as List?) ??
              const [])
          .nonNulls
          .map(
              (e) => AppComponentCompliance.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final componentCompliances = this.componentCompliances;
    final nextToken = this.nextToken;
    return {
      'componentCompliances': componentCompliances,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAppComponentRecommendationsResponse {
  /// The recommendations for an Resilience Hub Application Component, returned as
  /// an object. This object contains the names of the Application Components,
  /// configuration recommendations, and recommendation statuses.
  final List<ComponentRecommendation> componentRecommendations;

  /// Token for the next set of results, or null if there are no more results.
  final String? nextToken;

  ListAppComponentRecommendationsResponse({
    required this.componentRecommendations,
    this.nextToken,
  });

  factory ListAppComponentRecommendationsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListAppComponentRecommendationsResponse(
      componentRecommendations:
          ((json['componentRecommendations'] as List?) ?? const [])
              .nonNulls
              .map((e) =>
                  ComponentRecommendation.fromJson(e as Map<String, dynamic>))
              .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final componentRecommendations = this.componentRecommendations;
    final nextToken = this.nextToken;
    return {
      'componentRecommendations': componentRecommendations,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAppInputSourcesResponse {
  /// The list of Resilience Hub application input sources.
  final List<AppInputSource> appInputSources;

  /// Token for the next set of results, or null if there are no more results.
  final String? nextToken;

  ListAppInputSourcesResponse({
    required this.appInputSources,
    this.nextToken,
  });

  factory ListAppInputSourcesResponse.fromJson(Map<String, dynamic> json) {
    return ListAppInputSourcesResponse(
      appInputSources: ((json['appInputSources'] as List?) ?? const [])
          .nonNulls
          .map((e) => AppInputSource.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appInputSources = this.appInputSources;
    final nextToken = this.nextToken;
    return {
      'appInputSources': appInputSources,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAppsResponse {
  /// Summaries for the Resilience Hub application.
  final List<AppSummary> appSummaries;

  /// Token for the next set of results, or null if there are no more results.
  final String? nextToken;

  ListAppsResponse({
    required this.appSummaries,
    this.nextToken,
  });

  factory ListAppsResponse.fromJson(Map<String, dynamic> json) {
    return ListAppsResponse(
      appSummaries: ((json['appSummaries'] as List?) ?? const [])
          .nonNulls
          .map((e) => AppSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appSummaries = this.appSummaries;
    final nextToken = this.nextToken;
    return {
      'appSummaries': appSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAppVersionAppComponentsResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// Resilience Hub application version.
  final String appVersion;

  /// Defines an Application Component.
  final List<AppComponent>? appComponents;

  /// Token for the next set of results, or null if there are no more results.
  final String? nextToken;

  ListAppVersionAppComponentsResponse({
    required this.appArn,
    required this.appVersion,
    this.appComponents,
    this.nextToken,
  });

  factory ListAppVersionAppComponentsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListAppVersionAppComponentsResponse(
      appArn: (json['appArn'] as String?) ?? '',
      appVersion: (json['appVersion'] as String?) ?? '',
      appComponents: (json['appComponents'] as List?)
          ?.nonNulls
          .map((e) => AppComponent.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    final appComponents = this.appComponents;
    final nextToken = this.nextToken;
    return {
      'appArn': appArn,
      'appVersion': appVersion,
      if (appComponents != null) 'appComponents': appComponents,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAppVersionResourceMappingsResponse {
  /// Mappings used to map logical resources from the template to physical
  /// resources. You can use the mapping type <code>CFN_STACK</code> if the
  /// application template uses a logical stack name. Or you can map individual
  /// resources by using the mapping type <code>RESOURCE</code>. We recommend
  /// using the mapping type <code>CFN_STACK</code> if the application is backed
  /// by a CloudFormation stack.
  final List<ResourceMapping> resourceMappings;

  /// Token for the next set of results, or null if there are no more results.
  final String? nextToken;

  ListAppVersionResourceMappingsResponse({
    required this.resourceMappings,
    this.nextToken,
  });

  factory ListAppVersionResourceMappingsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListAppVersionResourceMappingsResponse(
      resourceMappings: ((json['resourceMappings'] as List?) ?? const [])
          .nonNulls
          .map((e) => ResourceMapping.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final resourceMappings = this.resourceMappings;
    final nextToken = this.nextToken;
    return {
      'resourceMappings': resourceMappings,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAppVersionResourcesResponse {
  /// The physical resources in the application version.
  final List<PhysicalResource> physicalResources;

  /// The ID for a specific resolution.
  final String resolutionId;

  /// Token for the next set of results, or null if there are no more results.
  final String? nextToken;

  ListAppVersionResourcesResponse({
    required this.physicalResources,
    required this.resolutionId,
    this.nextToken,
  });

  factory ListAppVersionResourcesResponse.fromJson(Map<String, dynamic> json) {
    return ListAppVersionResourcesResponse(
      physicalResources: ((json['physicalResources'] as List?) ?? const [])
          .nonNulls
          .map((e) => PhysicalResource.fromJson(e as Map<String, dynamic>))
          .toList(),
      resolutionId: (json['resolutionId'] as String?) ?? '',
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final physicalResources = this.physicalResources;
    final resolutionId = this.resolutionId;
    final nextToken = this.nextToken;
    return {
      'physicalResources': physicalResources,
      'resolutionId': resolutionId,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAppVersionsResponse {
  /// The version of the application.
  final List<AppVersionSummary> appVersions;

  /// Token for the next set of results, or null if there are no more results.
  final String? nextToken;

  ListAppVersionsResponse({
    required this.appVersions,
    this.nextToken,
  });

  factory ListAppVersionsResponse.fromJson(Map<String, dynamic> json) {
    return ListAppVersionsResponse(
      appVersions: ((json['appVersions'] as List?) ?? const [])
          .nonNulls
          .map((e) => AppVersionSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appVersions = this.appVersions;
    final nextToken = this.nextToken;
    return {
      'appVersions': appVersions,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListMetricsResponse {
  /// Specifies all the list of metric values for each row of metrics.
  final List<List<String>> rows;

  /// Token for the next set of results, or null if there are no more results.
  final String? nextToken;

  ListMetricsResponse({
    required this.rows,
    this.nextToken,
  });

  factory ListMetricsResponse.fromJson(Map<String, dynamic> json) {
    return ListMetricsResponse(
      rows: ((json['rows'] as List?) ?? const [])
          .nonNulls
          .map((e) => (e as List).nonNulls.map((e) => e as String).toList())
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final rows = this.rows;
    final nextToken = this.nextToken;
    return {
      'rows': rows,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListRecommendationTemplatesResponse {
  /// Token for the next set of results, or null if there are no more results.
  final String? nextToken;

  /// The recommendation templates for the Resilience Hub applications.
  final List<RecommendationTemplate>? recommendationTemplates;

  ListRecommendationTemplatesResponse({
    this.nextToken,
    this.recommendationTemplates,
  });

  factory ListRecommendationTemplatesResponse.fromJson(
      Map<String, dynamic> json) {
    return ListRecommendationTemplatesResponse(
      nextToken: json['nextToken'] as String?,
      recommendationTemplates: (json['recommendationTemplates'] as List?)
          ?.nonNulls
          .map(
              (e) => RecommendationTemplate.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final recommendationTemplates = this.recommendationTemplates;
    return {
      if (nextToken != null) 'nextToken': nextToken,
      if (recommendationTemplates != null)
        'recommendationTemplates': recommendationTemplates,
    };
  }
}

/// @nodoc
class ListResiliencyPoliciesResponse {
  /// The resiliency policies for the Resilience Hub applications.
  final List<ResiliencyPolicy> resiliencyPolicies;

  /// Token for the next set of results, or null if there are no more results.
  final String? nextToken;

  ListResiliencyPoliciesResponse({
    required this.resiliencyPolicies,
    this.nextToken,
  });

  factory ListResiliencyPoliciesResponse.fromJson(Map<String, dynamic> json) {
    return ListResiliencyPoliciesResponse(
      resiliencyPolicies: ((json['resiliencyPolicies'] as List?) ?? const [])
          .nonNulls
          .map((e) => ResiliencyPolicy.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final resiliencyPolicies = this.resiliencyPolicies;
    final nextToken = this.nextToken;
    return {
      'resiliencyPolicies': resiliencyPolicies,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListResourceGroupingRecommendationsResponse {
  /// List of resource grouping recommendations generated by Resilience Hub.
  final List<GroupingRecommendation> groupingRecommendations;

  /// Null, or the token from a previous call to get the next set of results.
  final String? nextToken;

  ListResourceGroupingRecommendationsResponse({
    required this.groupingRecommendations,
    this.nextToken,
  });

  factory ListResourceGroupingRecommendationsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListResourceGroupingRecommendationsResponse(
      groupingRecommendations: ((json['groupingRecommendations'] as List?) ??
              const [])
          .nonNulls
          .map(
              (e) => GroupingRecommendation.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final groupingRecommendations = this.groupingRecommendations;
    final nextToken = this.nextToken;
    return {
      'groupingRecommendations': groupingRecommendations,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListSopRecommendationsResponse {
  /// The standard operating procedure (SOP) recommendations for the Resilience
  /// Hub applications.
  final List<SopRecommendation> sopRecommendations;

  /// Token for the next set of results, or null if there are no more results.
  final String? nextToken;

  ListSopRecommendationsResponse({
    required this.sopRecommendations,
    this.nextToken,
  });

  factory ListSopRecommendationsResponse.fromJson(Map<String, dynamic> json) {
    return ListSopRecommendationsResponse(
      sopRecommendations: ((json['sopRecommendations'] as List?) ?? const [])
          .nonNulls
          .map((e) => SopRecommendation.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final sopRecommendations = this.sopRecommendations;
    final nextToken = this.nextToken;
    return {
      'sopRecommendations': sopRecommendations,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListSuggestedResiliencyPoliciesResponse {
  /// The suggested resiliency policies for the Resilience Hub applications.
  final List<ResiliencyPolicy> resiliencyPolicies;

  /// Token for the next set of results, or null if there are no more results.
  final String? nextToken;

  ListSuggestedResiliencyPoliciesResponse({
    required this.resiliencyPolicies,
    this.nextToken,
  });

  factory ListSuggestedResiliencyPoliciesResponse.fromJson(
      Map<String, dynamic> json) {
    return ListSuggestedResiliencyPoliciesResponse(
      resiliencyPolicies: ((json['resiliencyPolicies'] as List?) ?? const [])
          .nonNulls
          .map((e) => ResiliencyPolicy.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final resiliencyPolicies = this.resiliencyPolicies;
    final nextToken = this.nextToken;
    return {
      'resiliencyPolicies': resiliencyPolicies,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListTagsForResourceResponse {
  /// Tags assigned to the resource. A tag is a label that you assign to an Amazon
  /// Web Services resource. Each tag consists of a key/value pair.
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
class ListTestRecommendationsResponse {
  /// The test recommendations for the Resilience Hub application.
  final List<TestRecommendation> testRecommendations;

  /// Token for the next set of results, or null if there are no more results.
  final String? nextToken;

  ListTestRecommendationsResponse({
    required this.testRecommendations,
    this.nextToken,
  });

  factory ListTestRecommendationsResponse.fromJson(Map<String, dynamic> json) {
    return ListTestRecommendationsResponse(
      testRecommendations: ((json['testRecommendations'] as List?) ?? const [])
          .nonNulls
          .map((e) => TestRecommendation.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final testRecommendations = this.testRecommendations;
    final nextToken = this.nextToken;
    return {
      'testRecommendations': testRecommendations,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListUnsupportedAppVersionResourcesResponse {
  /// The identifier for a specific resolution.
  final String resolutionId;

  /// The unsupported resources for the application.
  final List<UnsupportedResource> unsupportedResources;

  /// Token for the next set of results, or null if there are no more results.
  final String? nextToken;

  ListUnsupportedAppVersionResourcesResponse({
    required this.resolutionId,
    required this.unsupportedResources,
    this.nextToken,
  });

  factory ListUnsupportedAppVersionResourcesResponse.fromJson(
      Map<String, dynamic> json) {
    return ListUnsupportedAppVersionResourcesResponse(
      resolutionId: (json['resolutionId'] as String?) ?? '',
      unsupportedResources: ((json['unsupportedResources'] as List?) ??
              const [])
          .nonNulls
          .map((e) => UnsupportedResource.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final resolutionId = this.resolutionId;
    final unsupportedResources = this.unsupportedResources;
    final nextToken = this.nextToken;
    return {
      'resolutionId': resolutionId,
      'unsupportedResources': unsupportedResources,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class PublishAppVersionResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// The version of the application.
  final String? appVersion;

  /// Identifier of the application version.
  final int? identifier;

  /// Name of the application version.
  final String? versionName;

  PublishAppVersionResponse({
    required this.appArn,
    this.appVersion,
    this.identifier,
    this.versionName,
  });

  factory PublishAppVersionResponse.fromJson(Map<String, dynamic> json) {
    return PublishAppVersionResponse(
      appArn: (json['appArn'] as String?) ?? '',
      appVersion: json['appVersion'] as String?,
      identifier: json['identifier'] as int?,
      versionName: json['versionName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    final identifier = this.identifier;
    final versionName = this.versionName;
    return {
      'appArn': appArn,
      if (appVersion != null) 'appVersion': appVersion,
      if (identifier != null) 'identifier': identifier,
      if (versionName != null) 'versionName': versionName,
    };
  }
}

/// @nodoc
class PutDraftAppVersionTemplateResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String? appArn;

  /// The version of the application.
  final String? appVersion;

  PutDraftAppVersionTemplateResponse({
    this.appArn,
    this.appVersion,
  });

  factory PutDraftAppVersionTemplateResponse.fromJson(
      Map<String, dynamic> json) {
    return PutDraftAppVersionTemplateResponse(
      appArn: json['appArn'] as String?,
      appVersion: json['appVersion'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    return {
      if (appArn != null) 'appArn': appArn,
      if (appVersion != null) 'appVersion': appVersion,
    };
  }
}

/// @nodoc
class RejectResourceGroupingRecommendationsResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// List of resource grouping recommendations that failed to get excluded in
  /// your application.
  final List<FailedGroupingRecommendationEntry> failedEntries;

  RejectResourceGroupingRecommendationsResponse({
    required this.appArn,
    required this.failedEntries,
  });

  factory RejectResourceGroupingRecommendationsResponse.fromJson(
      Map<String, dynamic> json) {
    return RejectResourceGroupingRecommendationsResponse(
      appArn: (json['appArn'] as String?) ?? '',
      failedEntries: ((json['failedEntries'] as List?) ?? const [])
          .nonNulls
          .map((e) => FailedGroupingRecommendationEntry.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final failedEntries = this.failedEntries;
    return {
      'appArn': appArn,
      'failedEntries': failedEntries,
    };
  }
}

/// @nodoc
class RemoveDraftAppVersionResourceMappingsResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String? appArn;

  /// The version of the application.
  final String? appVersion;

  RemoveDraftAppVersionResourceMappingsResponse({
    this.appArn,
    this.appVersion,
  });

  factory RemoveDraftAppVersionResourceMappingsResponse.fromJson(
      Map<String, dynamic> json) {
    return RemoveDraftAppVersionResourceMappingsResponse(
      appArn: json['appArn'] as String?,
      appVersion: json['appVersion'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    return {
      if (appArn != null) 'appArn': appArn,
      if (appVersion != null) 'appVersion': appVersion,
    };
  }
}

/// @nodoc
class ResolveAppVersionResourcesResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// The version of the application.
  final String appVersion;

  /// The identifier for a specific resolution.
  final String resolutionId;

  /// Status of the action.
  final ResourceResolutionStatusType status;

  ResolveAppVersionResourcesResponse({
    required this.appArn,
    required this.appVersion,
    required this.resolutionId,
    required this.status,
  });

  factory ResolveAppVersionResourcesResponse.fromJson(
      Map<String, dynamic> json) {
    return ResolveAppVersionResourcesResponse(
      appArn: (json['appArn'] as String?) ?? '',
      appVersion: (json['appVersion'] as String?) ?? '',
      resolutionId: (json['resolutionId'] as String?) ?? '',
      status: ResourceResolutionStatusType.fromString(
          (json['status'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    final resolutionId = this.resolutionId;
    final status = this.status;
    return {
      'appArn': appArn,
      'appVersion': appVersion,
      'resolutionId': resolutionId,
      'status': status.value,
    };
  }
}

/// @nodoc
class StartAppAssessmentResponse {
  /// The assessment created.
  final AppAssessment assessment;

  StartAppAssessmentResponse({
    required this.assessment,
  });

  factory StartAppAssessmentResponse.fromJson(Map<String, dynamic> json) {
    return StartAppAssessmentResponse(
      assessment: AppAssessment.fromJson(
          (json['assessment'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final assessment = this.assessment;
    return {
      'assessment': assessment,
    };
  }
}

/// @nodoc
class StartMetricsExportResponse {
  /// Identifier of the metrics export task.
  final String metricsExportId;

  /// Indicates the status of the metrics export task.
  final MetricsExportStatusType status;

  StartMetricsExportResponse({
    required this.metricsExportId,
    required this.status,
  });

  factory StartMetricsExportResponse.fromJson(Map<String, dynamic> json) {
    return StartMetricsExportResponse(
      metricsExportId: (json['metricsExportId'] as String?) ?? '',
      status:
          MetricsExportStatusType.fromString((json['status'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final metricsExportId = this.metricsExportId;
    final status = this.status;
    return {
      'metricsExportId': metricsExportId,
      'status': status.value,
    };
  }
}

/// @nodoc
class StartResourceGroupingRecommendationTaskResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// Identifier of the grouping recommendation task.
  final String groupingId;

  /// Status of the action.
  final ResourcesGroupingRecGenStatusType status;

  /// Error that occurred while executing a grouping recommendation task.
  final String? errorMessage;

  StartResourceGroupingRecommendationTaskResponse({
    required this.appArn,
    required this.groupingId,
    required this.status,
    this.errorMessage,
  });

  factory StartResourceGroupingRecommendationTaskResponse.fromJson(
      Map<String, dynamic> json) {
    return StartResourceGroupingRecommendationTaskResponse(
      appArn: (json['appArn'] as String?) ?? '',
      groupingId: (json['groupingId'] as String?) ?? '',
      status: ResourcesGroupingRecGenStatusType.fromString(
          (json['status'] as String?) ?? ''),
      errorMessage: json['errorMessage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final groupingId = this.groupingId;
    final status = this.status;
    final errorMessage = this.errorMessage;
    return {
      'appArn': appArn,
      'groupingId': groupingId,
      'status': status.value,
      if (errorMessage != null) 'errorMessage': errorMessage,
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
class UpdateAppResponse {
  /// The specified application, returned as an object with details including
  /// compliance status, creation time, description, resiliency score, and more.
  final App app;

  UpdateAppResponse({
    required this.app,
  });

  factory UpdateAppResponse.fromJson(Map<String, dynamic> json) {
    return UpdateAppResponse(
      app: App.fromJson(
          (json['app'] as Map<String, dynamic>?) ?? const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final app = this.app;
    return {
      'app': app,
    };
  }
}

/// @nodoc
class UpdateAppVersionResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// Resilience Hub application version.
  final String appVersion;

  /// Additional configuration parameters for an Resilience Hub application. If
  /// you want to implement <code>additionalInfo</code> through the Resilience Hub
  /// console rather than using an API call, see <a
  /// href="https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html">Configure
  /// the application configuration parameters</a>.
  /// <note>
  /// Currently, this parameter supports only failover region and account.
  /// </note>
  final Map<String, List<String>>? additionalInfo;

  UpdateAppVersionResponse({
    required this.appArn,
    required this.appVersion,
    this.additionalInfo,
  });

  factory UpdateAppVersionResponse.fromJson(Map<String, dynamic> json) {
    return UpdateAppVersionResponse(
      appArn: (json['appArn'] as String?) ?? '',
      appVersion: (json['appVersion'] as String?) ?? '',
      additionalInfo: (json['additionalInfo'] as Map<String, dynamic>?)?.map((k,
              e) =>
          MapEntry(k, (e as List).nonNulls.map((e) => e as String).toList())),
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    final additionalInfo = this.additionalInfo;
    return {
      'appArn': appArn,
      'appVersion': appVersion,
      if (additionalInfo != null) 'additionalInfo': additionalInfo,
    };
  }
}

/// @nodoc
class UpdateAppVersionAppComponentResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// Resilience Hub application version.
  final String appVersion;

  /// List of Application Components that belong to this resource.
  final AppComponent? appComponent;

  UpdateAppVersionAppComponentResponse({
    required this.appArn,
    required this.appVersion,
    this.appComponent,
  });

  factory UpdateAppVersionAppComponentResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdateAppVersionAppComponentResponse(
      appArn: (json['appArn'] as String?) ?? '',
      appVersion: (json['appVersion'] as String?) ?? '',
      appComponent: json['appComponent'] != null
          ? AppComponent.fromJson(json['appComponent'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    final appComponent = this.appComponent;
    return {
      'appArn': appArn,
      'appVersion': appVersion,
      if (appComponent != null) 'appComponent': appComponent,
    };
  }
}

/// @nodoc
class UpdateAppVersionResourceResponse {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// Resilience Hub application version.
  final String appVersion;

  /// Defines a physical resource. A physical resource is a resource that exists
  /// in your account. It can be identified using an Amazon Resource Name (ARN) or
  /// a Resilience Hub-native identifier.
  final PhysicalResource? physicalResource;

  UpdateAppVersionResourceResponse({
    required this.appArn,
    required this.appVersion,
    this.physicalResource,
  });

  factory UpdateAppVersionResourceResponse.fromJson(Map<String, dynamic> json) {
    return UpdateAppVersionResourceResponse(
      appArn: (json['appArn'] as String?) ?? '',
      appVersion: (json['appVersion'] as String?) ?? '',
      physicalResource: json['physicalResource'] != null
          ? PhysicalResource.fromJson(
              json['physicalResource'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    final physicalResource = this.physicalResource;
    return {
      'appArn': appArn,
      'appVersion': appVersion,
      if (physicalResource != null) 'physicalResource': physicalResource,
    };
  }
}

/// @nodoc
class UpdateResiliencyPolicyResponse {
  /// The resiliency policy that was updated, including the recovery time
  /// objective (RTO) and recovery point objective (RPO) in seconds.
  final ResiliencyPolicy policy;

  UpdateResiliencyPolicyResponse({
    required this.policy,
  });

  factory UpdateResiliencyPolicyResponse.fromJson(Map<String, dynamic> json) {
    return UpdateResiliencyPolicyResponse(
      policy: ResiliencyPolicy.fromJson(
          (json['policy'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final policy = this.policy;
    return {
      'policy': policy,
    };
  }
}

/// Defines a resiliency policy.
/// <note>
/// Resilience Hub allows you to provide a value of zero for
/// <code>rtoInSecs</code> and <code>rpoInSecs</code> of your resiliency policy.
/// But, while assessing your application, the lowest possible assessment result
/// is near zero. Hence, if you provide value zero for <code>rtoInSecs</code>
/// and <code>rpoInSecs</code>, the estimated workload RTO and estimated
/// workload RPO result will be near zero and the <b>Compliance status</b> for
/// your application will be set to <b>Policy breached</b>.
/// </note>
///
/// @nodoc
class ResiliencyPolicy {
  /// Date and time when the resiliency policy was created.
  final DateTime? creationTime;

  /// Specifies a high-level geographical location constraint for where your
  /// resilience policy data can be stored.
  final DataLocationConstraint? dataLocationConstraint;

  /// Specifies the estimated cost tier of the resiliency policy.
  final EstimatedCostTier? estimatedCostTier;

  /// The resiliency policy.
  final Map<DisruptionType, FailurePolicy>? policy;

  /// Amazon Resource Name (ARN) of the resiliency policy. The format for this ARN
  /// is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:resiliency-policy/<code>policy-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String? policyArn;

  /// Description of the resiliency policy.
  final String? policyDescription;

  /// The name of the policy
  final String? policyName;

  /// Tags assigned to the resource. A tag is a label that you assign to an Amazon
  /// Web Services resource. Each tag consists of a key/value pair.
  final Map<String, String>? tags;

  /// The tier for this resiliency policy, ranging from the highest severity
  /// (<code>MissionCritical</code>) to lowest (<code>NonCritical</code>).
  final ResiliencyPolicyTier? tier;

  ResiliencyPolicy({
    this.creationTime,
    this.dataLocationConstraint,
    this.estimatedCostTier,
    this.policy,
    this.policyArn,
    this.policyDescription,
    this.policyName,
    this.tags,
    this.tier,
  });

  factory ResiliencyPolicy.fromJson(Map<String, dynamic> json) {
    return ResiliencyPolicy(
      creationTime: timeStampFromJson(json['creationTime']),
      dataLocationConstraint: (json['dataLocationConstraint'] as String?)
          ?.let(DataLocationConstraint.fromString),
      estimatedCostTier: (json['estimatedCostTier'] as String?)
          ?.let(EstimatedCostTier.fromString),
      policy: (json['policy'] as Map<String, dynamic>?)?.map((k, e) => MapEntry(
          DisruptionType.fromString(k),
          FailurePolicy.fromJson(e as Map<String, dynamic>))),
      policyArn: json['policyArn'] as String?,
      policyDescription: json['policyDescription'] as String?,
      policyName: json['policyName'] as String?,
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      tier: (json['tier'] as String?)?.let(ResiliencyPolicyTier.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final creationTime = this.creationTime;
    final dataLocationConstraint = this.dataLocationConstraint;
    final estimatedCostTier = this.estimatedCostTier;
    final policy = this.policy;
    final policyArn = this.policyArn;
    final policyDescription = this.policyDescription;
    final policyName = this.policyName;
    final tags = this.tags;
    final tier = this.tier;
    return {
      if (creationTime != null)
        'creationTime': unixTimestampToJson(creationTime),
      if (dataLocationConstraint != null)
        'dataLocationConstraint': dataLocationConstraint.value,
      if (estimatedCostTier != null)
        'estimatedCostTier': estimatedCostTier.value,
      if (policy != null) 'policy': policy.map((k, e) => MapEntry(k.value, e)),
      if (policyArn != null) 'policyArn': policyArn,
      if (policyDescription != null) 'policyDescription': policyDescription,
      if (policyName != null) 'policyName': policyName,
      if (tags != null) 'tags': tags,
      if (tier != null) 'tier': tier.value,
    };
  }
}

/// @nodoc
class DataLocationConstraint {
  static const anyLocation = DataLocationConstraint._('AnyLocation');
  static const sameContinent = DataLocationConstraint._('SameContinent');
  static const sameCountry = DataLocationConstraint._('SameCountry');

  final String value;

  const DataLocationConstraint._(this.value);

  static const values = [anyLocation, sameContinent, sameCountry];

  static DataLocationConstraint fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DataLocationConstraint._(value));

  @override
  bool operator ==(other) =>
      other is DataLocationConstraint && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ResiliencyPolicyTier {
  static const missionCritical = ResiliencyPolicyTier._('MissionCritical');
  static const critical = ResiliencyPolicyTier._('Critical');
  static const important = ResiliencyPolicyTier._('Important');
  static const coreServices = ResiliencyPolicyTier._('CoreServices');
  static const nonCritical = ResiliencyPolicyTier._('NonCritical');
  static const notApplicable = ResiliencyPolicyTier._('NotApplicable');

  final String value;

  const ResiliencyPolicyTier._(this.value);

  static const values = [
    missionCritical,
    critical,
    important,
    coreServices,
    nonCritical,
    notApplicable
  ];

  static ResiliencyPolicyTier fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResiliencyPolicyTier._(value));

  @override
  bool operator ==(other) =>
      other is ResiliencyPolicyTier && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class EstimatedCostTier {
  static const l1 = EstimatedCostTier._('L1');
  static const l2 = EstimatedCostTier._('L2');
  static const l3 = EstimatedCostTier._('L3');
  static const l4 = EstimatedCostTier._('L4');

  final String value;

  const EstimatedCostTier._(this.value);

  static const values = [l1, l2, l3, l4];

  static EstimatedCostTier fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => EstimatedCostTier._(value));

  @override
  bool operator ==(other) => other is EstimatedCostTier && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class DisruptionType {
  static const software = DisruptionType._('Software');
  static const hardware = DisruptionType._('Hardware');
  static const az = DisruptionType._('AZ');
  static const region = DisruptionType._('Region');

  final String value;

  const DisruptionType._(this.value);

  static const values = [software, hardware, az, region];

  static DisruptionType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DisruptionType._(value));

  @override
  bool operator ==(other) => other is DisruptionType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Defines a failure policy.
///
/// @nodoc
class FailurePolicy {
  /// Recovery Point Objective (RPO) in seconds.
  final int rpoInSecs;

  /// Recovery Time Objective (RTO) in seconds.
  final int rtoInSecs;

  FailurePolicy({
    required this.rpoInSecs,
    required this.rtoInSecs,
  });

  factory FailurePolicy.fromJson(Map<String, dynamic> json) {
    return FailurePolicy(
      rpoInSecs: (json['rpoInSecs'] as int?) ?? 0,
      rtoInSecs: (json['rtoInSecs'] as int?) ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    final rpoInSecs = this.rpoInSecs;
    final rtoInSecs = this.rtoInSecs;
    return {
      'rpoInSecs': rpoInSecs,
      'rtoInSecs': rtoInSecs,
    };
  }
}

/// Defines a physical resource. A physical resource is a resource that exists
/// in your account. It can be identified using an Amazon Resource Name (ARN) or
/// an Resilience Hub-native identifier.
///
/// @nodoc
class PhysicalResource {
  /// Logical identifier of the resource.
  final LogicalResourceId logicalResourceId;

  /// Identifier of the physical resource.
  final PhysicalResourceId physicalResourceId;

  /// Type of resource.
  final String resourceType;

  /// Additional configuration parameters for an Resilience Hub application. If
  /// you want to implement <code>additionalInfo</code> through the Resilience Hub
  /// console rather than using an API call, see <a
  /// href="https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html">Configure
  /// the application configuration parameters</a>.
  /// <note>
  /// Currently, this parameter accepts a key-value mapping (in a string format)
  /// of only one failover region and one associated account.
  ///
  /// Key: <code>"failover-regions"</code>
  ///
  /// Value: <code>"\[{"region":"&lt;REGION&gt;",
  /// "accounts":\[{"id":"&lt;ACCOUNT_ID&gt;"}\]}\]"</code>
  /// </note>
  final Map<String, List<String>>? additionalInfo;

  /// The application components that belong to this resource.
  final List<AppComponent>? appComponents;

  /// Indicates if a resource is included or excluded from the assessment.
  final bool? excluded;

  /// Name of the parent resource.
  final String? parentResourceName;

  /// The name of the resource.
  final String? resourceName;

  /// Type of input source.
  final ResourceSourceType? sourceType;

  PhysicalResource({
    required this.logicalResourceId,
    required this.physicalResourceId,
    required this.resourceType,
    this.additionalInfo,
    this.appComponents,
    this.excluded,
    this.parentResourceName,
    this.resourceName,
    this.sourceType,
  });

  factory PhysicalResource.fromJson(Map<String, dynamic> json) {
    return PhysicalResource(
      logicalResourceId: LogicalResourceId.fromJson(
          (json['logicalResourceId'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      physicalResourceId: PhysicalResourceId.fromJson(
          (json['physicalResourceId'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      resourceType: (json['resourceType'] as String?) ?? '',
      additionalInfo: (json['additionalInfo'] as Map<String, dynamic>?)?.map((k,
              e) =>
          MapEntry(k, (e as List).nonNulls.map((e) => e as String).toList())),
      appComponents: (json['appComponents'] as List?)
          ?.nonNulls
          .map((e) => AppComponent.fromJson(e as Map<String, dynamic>))
          .toList(),
      excluded: json['excluded'] as bool?,
      parentResourceName: json['parentResourceName'] as String?,
      resourceName: json['resourceName'] as String?,
      sourceType:
          (json['sourceType'] as String?)?.let(ResourceSourceType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final logicalResourceId = this.logicalResourceId;
    final physicalResourceId = this.physicalResourceId;
    final resourceType = this.resourceType;
    final additionalInfo = this.additionalInfo;
    final appComponents = this.appComponents;
    final excluded = this.excluded;
    final parentResourceName = this.parentResourceName;
    final resourceName = this.resourceName;
    final sourceType = this.sourceType;
    return {
      'logicalResourceId': logicalResourceId,
      'physicalResourceId': physicalResourceId,
      'resourceType': resourceType,
      if (additionalInfo != null) 'additionalInfo': additionalInfo,
      if (appComponents != null) 'appComponents': appComponents,
      if (excluded != null) 'excluded': excluded,
      if (parentResourceName != null) 'parentResourceName': parentResourceName,
      if (resourceName != null) 'resourceName': resourceName,
      if (sourceType != null) 'sourceType': sourceType.value,
    };
  }
}

/// Defines a logical resource identifier.
///
/// @nodoc
class LogicalResourceId {
  /// Identifier of the resource.
  final String identifier;

  /// Name of the Amazon Elastic Kubernetes Service cluster and namespace this
  /// resource belongs to.
  /// <note>
  /// This parameter accepts values in "eks-cluster/namespace" format.
  /// </note>
  final String? eksSourceName;

  /// The name of the CloudFormation stack this resource belongs to.
  final String? logicalStackName;

  /// The name of the resource group that this resource belongs to.
  final String? resourceGroupName;

  /// The name of the Terraform S3 state file this resource belongs to.
  final String? terraformSourceName;

  LogicalResourceId({
    required this.identifier,
    this.eksSourceName,
    this.logicalStackName,
    this.resourceGroupName,
    this.terraformSourceName,
  });

  factory LogicalResourceId.fromJson(Map<String, dynamic> json) {
    return LogicalResourceId(
      identifier: (json['identifier'] as String?) ?? '',
      eksSourceName: json['eksSourceName'] as String?,
      logicalStackName: json['logicalStackName'] as String?,
      resourceGroupName: json['resourceGroupName'] as String?,
      terraformSourceName: json['terraformSourceName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final identifier = this.identifier;
    final eksSourceName = this.eksSourceName;
    final logicalStackName = this.logicalStackName;
    final resourceGroupName = this.resourceGroupName;
    final terraformSourceName = this.terraformSourceName;
    return {
      'identifier': identifier,
      if (eksSourceName != null) 'eksSourceName': eksSourceName,
      if (logicalStackName != null) 'logicalStackName': logicalStackName,
      if (resourceGroupName != null) 'resourceGroupName': resourceGroupName,
      if (terraformSourceName != null)
        'terraformSourceName': terraformSourceName,
    };
  }
}

/// Defines a physical resource identifier.
///
/// @nodoc
class PhysicalResourceId {
  /// Identifier of the physical resource.
  final String identifier;

  /// Specifies the type of physical resource identifier.
  /// <dl> <dt>Arn</dt> <dd>
  /// The resource identifier is an Amazon Resource Name (ARN) and it can identify
  /// the following list of resources:
  ///
  /// <ul>
  /// <li>
  /// <code>AWS::ECS::Service</code>
  /// </li>
  /// <li>
  /// <code>AWS::EFS::FileSystem</code>
  /// </li>
  /// <li>
  /// <code>AWS::ElasticLoadBalancingV2::LoadBalancer</code>
  /// </li>
  /// <li>
  /// <code>AWS::Lambda::Function</code>
  /// </li>
  /// <li>
  /// <code>AWS::SNS::Topic</code>
  /// </li>
  /// </ul> </dd> <dt>Native</dt> <dd>
  /// The resource identifier is an Resilience Hub-native identifier and it can
  /// identify the following list of resources:
  ///
  /// <ul>
  /// <li>
  /// <code>AWS::ApiGateway::RestApi</code>
  /// </li>
  /// <li>
  /// <code>AWS::ApiGatewayV2::Api</code>
  /// </li>
  /// <li>
  /// <code>AWS::AutoScaling::AutoScalingGroup</code>
  /// </li>
  /// <li>
  /// <code>AWS::DocDB::DBCluster</code>
  /// </li>
  /// <li>
  /// <code>AWS::DocDB::DBGlobalCluster</code>
  /// </li>
  /// <li>
  /// <code>AWS::DocDB::DBInstance</code>
  /// </li>
  /// <li>
  /// <code>AWS::DynamoDB::GlobalTable</code>
  /// </li>
  /// <li>
  /// <code>AWS::DynamoDB::Table</code>
  /// </li>
  /// <li>
  /// <code>AWS::EC2::EC2Fleet</code>
  /// </li>
  /// <li>
  /// <code>AWS::EC2::Instance</code>
  /// </li>
  /// <li>
  /// <code>AWS::EC2::NatGateway</code>
  /// </li>
  /// <li>
  /// <code>AWS::EC2::Volume</code>
  /// </li>
  /// <li>
  /// <code>AWS::ElasticLoadBalancing::LoadBalancer</code>
  /// </li>
  /// <li>
  /// <code>AWS::RDS::DBCluster</code>
  /// </li>
  /// <li>
  /// <code>AWS::RDS::DBInstance</code>
  /// </li>
  /// <li>
  /// <code>AWS::RDS::GlobalCluster</code>
  /// </li>
  /// <li>
  /// <code>AWS::Route53::RecordSet</code>
  /// </li>
  /// <li>
  /// <code>AWS::S3::Bucket</code>
  /// </li>
  /// <li>
  /// <code>AWS::SQS::Queue</code>
  /// </li>
  /// </ul> </dd> </dl>
  final PhysicalIdentifierType type;

  /// The Amazon Web Services account that owns the physical resource.
  final String? awsAccountId;

  /// The Amazon Web Services Region that the physical resource is located in.
  final String? awsRegion;

  PhysicalResourceId({
    required this.identifier,
    required this.type,
    this.awsAccountId,
    this.awsRegion,
  });

  factory PhysicalResourceId.fromJson(Map<String, dynamic> json) {
    return PhysicalResourceId(
      identifier: (json['identifier'] as String?) ?? '',
      type: PhysicalIdentifierType.fromString((json['type'] as String?) ?? ''),
      awsAccountId: json['awsAccountId'] as String?,
      awsRegion: json['awsRegion'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final identifier = this.identifier;
    final type = this.type;
    final awsAccountId = this.awsAccountId;
    final awsRegion = this.awsRegion;
    return {
      'identifier': identifier,
      'type': type.value,
      if (awsAccountId != null) 'awsAccountId': awsAccountId,
      if (awsRegion != null) 'awsRegion': awsRegion,
    };
  }
}

/// @nodoc
class ResourceSourceType {
  static const appTemplate = ResourceSourceType._('AppTemplate');
  static const discovered = ResourceSourceType._('Discovered');

  final String value;

  const ResourceSourceType._(this.value);

  static const values = [appTemplate, discovered];

  static ResourceSourceType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResourceSourceType._(value));

  @override
  bool operator ==(other) =>
      other is ResourceSourceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Defines an Application Component.
///
/// @nodoc
class AppComponent {
  /// Name of the Application Component.
  final String name;

  /// The type of Application Component.
  final String type;

  /// Additional configuration parameters for an Resilience Hub application. If
  /// you want to implement <code>additionalInfo</code> through the Resilience Hub
  /// console rather than using an API call, see <a
  /// href="https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html">Configure
  /// the application configuration parameters</a>.
  /// <note>
  /// Currently, this parameter accepts a key-value mapping (in a string format)
  /// of only one failover region and one associated account.
  ///
  /// Key: <code>"failover-regions"</code>
  ///
  /// Value: <code>"\[{"region":"&lt;REGION&gt;",
  /// "accounts":\[{"id":"&lt;ACCOUNT_ID&gt;"}\]}\]"</code>
  /// </note>
  final Map<String, List<String>>? additionalInfo;

  /// Identifier of the Application Component.
  final String? id;

  AppComponent({
    required this.name,
    required this.type,
    this.additionalInfo,
    this.id,
  });

  factory AppComponent.fromJson(Map<String, dynamic> json) {
    return AppComponent(
      name: (json['name'] as String?) ?? '',
      type: (json['type'] as String?) ?? '',
      additionalInfo: (json['additionalInfo'] as Map<String, dynamic>?)?.map((k,
              e) =>
          MapEntry(k, (e as List).nonNulls.map((e) => e as String).toList())),
      id: json['id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final type = this.type;
    final additionalInfo = this.additionalInfo;
    final id = this.id;
    return {
      'name': name,
      'type': type,
      if (additionalInfo != null) 'additionalInfo': additionalInfo,
      if (id != null) 'id': id,
    };
  }
}

/// @nodoc
class PhysicalIdentifierType {
  static const arn = PhysicalIdentifierType._('Arn');
  static const native = PhysicalIdentifierType._('Native');

  final String value;

  const PhysicalIdentifierType._(this.value);

  static const values = [arn, native];

  static PhysicalIdentifierType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PhysicalIdentifierType._(value));

  @override
  bool operator ==(other) =>
      other is PhysicalIdentifierType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Defines an Resilience Hub application.
///
/// @nodoc
class App {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// Date and time when the application was created.
  final DateTime creationTime;

  /// Name for the application.
  final String name;

  /// Assessment execution schedule with 'Daily' or 'Disabled' values.
  final AppAssessmentScheduleType? assessmentSchedule;

  /// Amazon Resource Name (ARN) of Resource Groups group that is integrated with
  /// an AppRegistry application. For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String? awsApplicationArn;

  /// Current status of compliance for the resiliency policy.
  final AppComplianceStatusType? complianceStatus;

  /// Optional description for an application.
  final String? description;

  /// Indicates if compliance drifts (deviations) were detected while running an
  /// assessment for your application.
  final AppDriftStatusType? driftStatus;

  /// The list of events you would like to subscribe and get notification for.
  /// Currently, Resilience Hub supports notifications only for <b>Drift
  /// detected</b> and <b>Scheduled assessment failure</b> events.
  final List<EventSubscription>? eventSubscriptions;

  /// Date and time the most recent compliance evaluation.
  final DateTime? lastAppComplianceEvaluationTime;

  /// Indicates the last time that a drift was evaluated.
  final DateTime? lastDriftEvaluationTime;

  /// Date and time the most recent resiliency score evaluation.
  final DateTime? lastResiliencyScoreEvaluationTime;

  /// Defines the roles and credentials that Resilience Hub would use while
  /// creating the application, importing its resources, and running an
  /// assessment.
  final PermissionModel? permissionModel;

  /// Amazon Resource Name (ARN) of the resiliency policy. The format for this ARN
  /// is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:resiliency-policy/<code>policy-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String? policyArn;

  /// Current resiliency score for the application.
  final double? resiliencyScore;

  /// Recovery Point Objective (RPO) in seconds.
  final int? rpoInSecs;

  /// Recovery Time Objective (RTO) in seconds.
  final int? rtoInSecs;

  /// Status of the application.
  final AppStatusType? status;

  /// Tags assigned to the resource. A tag is a label that you assign to an Amazon
  /// Web Services resource. Each tag consists of a key/value pair.
  final Map<String, String>? tags;

  App({
    required this.appArn,
    required this.creationTime,
    required this.name,
    this.assessmentSchedule,
    this.awsApplicationArn,
    this.complianceStatus,
    this.description,
    this.driftStatus,
    this.eventSubscriptions,
    this.lastAppComplianceEvaluationTime,
    this.lastDriftEvaluationTime,
    this.lastResiliencyScoreEvaluationTime,
    this.permissionModel,
    this.policyArn,
    this.resiliencyScore,
    this.rpoInSecs,
    this.rtoInSecs,
    this.status,
    this.tags,
  });

  factory App.fromJson(Map<String, dynamic> json) {
    return App(
      appArn: (json['appArn'] as String?) ?? '',
      creationTime: nonNullableTimeStampFromJson(json['creationTime'] ?? 0),
      name: (json['name'] as String?) ?? '',
      assessmentSchedule: (json['assessmentSchedule'] as String?)
          ?.let(AppAssessmentScheduleType.fromString),
      awsApplicationArn: json['awsApplicationArn'] as String?,
      complianceStatus: (json['complianceStatus'] as String?)
          ?.let(AppComplianceStatusType.fromString),
      description: json['description'] as String?,
      driftStatus:
          (json['driftStatus'] as String?)?.let(AppDriftStatusType.fromString),
      eventSubscriptions: (json['eventSubscriptions'] as List?)
          ?.nonNulls
          .map((e) => EventSubscription.fromJson(e as Map<String, dynamic>))
          .toList(),
      lastAppComplianceEvaluationTime:
          timeStampFromJson(json['lastAppComplianceEvaluationTime']),
      lastDriftEvaluationTime:
          timeStampFromJson(json['lastDriftEvaluationTime']),
      lastResiliencyScoreEvaluationTime:
          timeStampFromJson(json['lastResiliencyScoreEvaluationTime']),
      permissionModel: json['permissionModel'] != null
          ? PermissionModel.fromJson(
              json['permissionModel'] as Map<String, dynamic>)
          : null,
      policyArn: json['policyArn'] as String?,
      resiliencyScore: _s.parseJsonDouble(json['resiliencyScore']),
      rpoInSecs: json['rpoInSecs'] as int?,
      rtoInSecs: json['rtoInSecs'] as int?,
      status: (json['status'] as String?)?.let(AppStatusType.fromString),
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final creationTime = this.creationTime;
    final name = this.name;
    final assessmentSchedule = this.assessmentSchedule;
    final awsApplicationArn = this.awsApplicationArn;
    final complianceStatus = this.complianceStatus;
    final description = this.description;
    final driftStatus = this.driftStatus;
    final eventSubscriptions = this.eventSubscriptions;
    final lastAppComplianceEvaluationTime =
        this.lastAppComplianceEvaluationTime;
    final lastDriftEvaluationTime = this.lastDriftEvaluationTime;
    final lastResiliencyScoreEvaluationTime =
        this.lastResiliencyScoreEvaluationTime;
    final permissionModel = this.permissionModel;
    final policyArn = this.policyArn;
    final resiliencyScore = this.resiliencyScore;
    final rpoInSecs = this.rpoInSecs;
    final rtoInSecs = this.rtoInSecs;
    final status = this.status;
    final tags = this.tags;
    return {
      'appArn': appArn,
      'creationTime': unixTimestampToJson(creationTime),
      'name': name,
      if (assessmentSchedule != null)
        'assessmentSchedule': assessmentSchedule.value,
      if (awsApplicationArn != null) 'awsApplicationArn': awsApplicationArn,
      if (complianceStatus != null) 'complianceStatus': complianceStatus.value,
      if (description != null) 'description': description,
      if (driftStatus != null) 'driftStatus': driftStatus.value,
      if (eventSubscriptions != null) 'eventSubscriptions': eventSubscriptions,
      if (lastAppComplianceEvaluationTime != null)
        'lastAppComplianceEvaluationTime':
            unixTimestampToJson(lastAppComplianceEvaluationTime),
      if (lastDriftEvaluationTime != null)
        'lastDriftEvaluationTime': unixTimestampToJson(lastDriftEvaluationTime),
      if (lastResiliencyScoreEvaluationTime != null)
        'lastResiliencyScoreEvaluationTime':
            unixTimestampToJson(lastResiliencyScoreEvaluationTime),
      if (permissionModel != null) 'permissionModel': permissionModel,
      if (policyArn != null) 'policyArn': policyArn,
      if (resiliencyScore != null)
        'resiliencyScore': _s.encodeJsonDouble(resiliencyScore),
      if (rpoInSecs != null) 'rpoInSecs': rpoInSecs,
      if (rtoInSecs != null) 'rtoInSecs': rtoInSecs,
      if (status != null) 'status': status.value,
      if (tags != null) 'tags': tags,
    };
  }
}

/// @nodoc
class AppStatusType {
  static const active = AppStatusType._('Active');
  static const deleting = AppStatusType._('Deleting');

  final String value;

  const AppStatusType._(this.value);

  static const values = [active, deleting];

  static AppStatusType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AppStatusType._(value));

  @override
  bool operator ==(other) => other is AppStatusType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AppComplianceStatusType {
  static const policyBreached = AppComplianceStatusType._('PolicyBreached');
  static const policyMet = AppComplianceStatusType._('PolicyMet');
  static const notAssessed = AppComplianceStatusType._('NotAssessed');
  static const changesDetected = AppComplianceStatusType._('ChangesDetected');
  static const notApplicable = AppComplianceStatusType._('NotApplicable');
  static const missingPolicy = AppComplianceStatusType._('MissingPolicy');

  final String value;

  const AppComplianceStatusType._(this.value);

  static const values = [
    policyBreached,
    policyMet,
    notAssessed,
    changesDetected,
    notApplicable,
    missingPolicy
  ];

  static AppComplianceStatusType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AppComplianceStatusType._(value));

  @override
  bool operator ==(other) =>
      other is AppComplianceStatusType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AppAssessmentScheduleType {
  static const disabled = AppAssessmentScheduleType._('Disabled');
  static const daily = AppAssessmentScheduleType._('Daily');

  final String value;

  const AppAssessmentScheduleType._(this.value);

  static const values = [disabled, daily];

  static AppAssessmentScheduleType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AppAssessmentScheduleType._(value));

  @override
  bool operator ==(other) =>
      other is AppAssessmentScheduleType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Defines the roles and credentials that Resilience Hub would use while
/// creating the application, importing its resources, and running an
/// assessment.
///
/// @nodoc
class PermissionModel {
  /// Defines how Resilience Hub scans your resources. It can scan for the
  /// resources by using a pre-existing role in your Amazon Web Services account,
  /// or by using the credentials of the current IAM user.
  final PermissionModelType type;

  /// Defines a list of role Amazon Resource Names (ARNs) to be used in other
  /// accounts. These ARNs are used for querying purposes while importing
  /// resources and assessing your application.
  /// <note>
  /// <ul>
  /// <li>
  /// These ARNs are required only when your resources are in other accounts and
  /// you have different role name in these accounts. Else, the invoker role name
  /// will be used in the other accounts.
  /// </li>
  /// <li>
  /// These roles must have a trust policy with <code>iam:AssumeRole</code>
  /// permission to the invoker role in the primary account.
  /// </li>
  /// </ul> </note>
  final List<String>? crossAccountRoleArns;

  /// Existing Amazon Web Services IAM role name in the primary Amazon Web
  /// Services account that will be assumed by Resilience Hub Service Principle to
  /// obtain a read-only access to your application resources while running an
  /// assessment.
  ///
  /// If your IAM role includes a path, you must include the path in the
  /// <code>invokerRoleName</code> parameter. For example, if your IAM role's ARN
  /// is <code>arn:aws:iam:123456789012:role/my-path/role-name</code>, you should
  /// pass <code>my-path/role-name</code>.
  /// <note>
  /// <ul>
  /// <li>
  /// You must have <code>iam:passRole</code> permission for this role while
  /// creating or updating the application.
  /// </li>
  /// <li>
  /// Currently, <code>invokerRoleName</code> accepts only
  /// <code>\[A-Za-z0-9_+=,.@-\]</code> characters.
  /// </li>
  /// </ul> </note>
  final String? invokerRoleName;

  PermissionModel({
    required this.type,
    this.crossAccountRoleArns,
    this.invokerRoleName,
  });

  factory PermissionModel.fromJson(Map<String, dynamic> json) {
    return PermissionModel(
      type: PermissionModelType.fromString((json['type'] as String?) ?? ''),
      crossAccountRoleArns: (json['crossAccountRoleArns'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      invokerRoleName: json['invokerRoleName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final type = this.type;
    final crossAccountRoleArns = this.crossAccountRoleArns;
    final invokerRoleName = this.invokerRoleName;
    return {
      'type': type.value,
      if (crossAccountRoleArns != null)
        'crossAccountRoleArns': crossAccountRoleArns,
      if (invokerRoleName != null) 'invokerRoleName': invokerRoleName,
    };
  }
}

/// @nodoc
class AppDriftStatusType {
  static const notChecked = AppDriftStatusType._('NotChecked');
  static const notDetected = AppDriftStatusType._('NotDetected');
  static const detected = AppDriftStatusType._('Detected');

  final String value;

  const AppDriftStatusType._(this.value);

  static const values = [notChecked, notDetected, detected];

  static AppDriftStatusType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AppDriftStatusType._(value));

  @override
  bool operator ==(other) =>
      other is AppDriftStatusType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Indicates an event you would like to subscribe and get notification for.
/// Currently, Resilience Hub supports notifications only for <b>Drift
/// detected</b> and <b>Scheduled assessment failure</b> events.
///
/// @nodoc
class EventSubscription {
  /// The type of event you would like to subscribe and get notification for.
  /// Currently, Resilience Hub supports notifications only for <b>Drift
  /// detected</b> (<code>DriftDetected</code>) and <b>Scheduled assessment
  /// failure</b> (<code>ScheduledAssessmentFailure</code>) events.
  final EventType eventType;

  /// Unique name to identify an event subscription.
  final String name;

  /// Amazon Resource Name (ARN) of the Amazon Simple Notification Service topic.
  /// The format for this ARN is:
  /// <code>arn:partition:sns:region:account:topic-name</code>. For more
  /// information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String? snsTopicArn;

  EventSubscription({
    required this.eventType,
    required this.name,
    this.snsTopicArn,
  });

  factory EventSubscription.fromJson(Map<String, dynamic> json) {
    return EventSubscription(
      eventType: EventType.fromString((json['eventType'] as String?) ?? ''),
      name: (json['name'] as String?) ?? '',
      snsTopicArn: json['snsTopicArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final eventType = this.eventType;
    final name = this.name;
    final snsTopicArn = this.snsTopicArn;
    return {
      'eventType': eventType.value,
      'name': name,
      if (snsTopicArn != null) 'snsTopicArn': snsTopicArn,
    };
  }
}

/// @nodoc
class EventType {
  static const scheduledAssessmentFailure =
      EventType._('ScheduledAssessmentFailure');
  static const driftDetected = EventType._('DriftDetected');

  final String value;

  const EventType._(this.value);

  static const values = [scheduledAssessmentFailure, driftDetected];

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
class PermissionModelType {
  static const legacyIAMUser = PermissionModelType._('LegacyIAMUser');
  static const roleBased = PermissionModelType._('RoleBased');

  final String value;

  const PermissionModelType._(this.value);

  static const values = [legacyIAMUser, roleBased];

  static PermissionModelType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PermissionModelType._(value));

  @override
  bool operator ==(other) =>
      other is PermissionModelType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ResourcesGroupingRecGenStatusType {
  static const pending = ResourcesGroupingRecGenStatusType._('Pending');
  static const inProgress = ResourcesGroupingRecGenStatusType._('InProgress');
  static const failed = ResourcesGroupingRecGenStatusType._('Failed');
  static const success = ResourcesGroupingRecGenStatusType._('Success');

  final String value;

  const ResourcesGroupingRecGenStatusType._(this.value);

  static const values = [pending, inProgress, failed, success];

  static ResourcesGroupingRecGenStatusType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResourcesGroupingRecGenStatusType._(value));

  @override
  bool operator ==(other) =>
      other is ResourcesGroupingRecGenStatusType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class MetricsExportStatusType {
  static const pending = MetricsExportStatusType._('Pending');
  static const inProgress = MetricsExportStatusType._('InProgress');
  static const failed = MetricsExportStatusType._('Failed');
  static const success = MetricsExportStatusType._('Success');

  final String value;

  const MetricsExportStatusType._(this.value);

  static const values = [pending, inProgress, failed, success];

  static MetricsExportStatusType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => MetricsExportStatusType._(value));

  @override
  bool operator ==(other) =>
      other is MetricsExportStatusType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Defines an application assessment.
///
/// @nodoc
class AppAssessment {
  /// Amazon Resource Name (ARN) of the assessment. The format for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app-assessment/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String assessmentArn;

  /// Current status of the assessment for the resiliency policy.
  final AssessmentStatus assessmentStatus;

  /// The entity that invoked the assessment.
  final AssessmentInvoker invoker;

  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String? appArn;

  /// Version of an application.
  final String? appVersion;

  /// Name of the assessment.
  final String? assessmentName;

  /// Application compliance against the resiliency policy.
  final Map<DisruptionType, DisruptionCompliance>? compliance;

  /// Current status of the compliance for the resiliency policy.
  final ComplianceStatus? complianceStatus;

  /// Cost for the application.
  final Cost? cost;

  /// Indicates if compliance drifts (deviations) were detected while running an
  /// assessment for your application.
  final DriftStatus? driftStatus;

  /// End time for the action.
  final DateTime? endTime;

  /// Error or warning message from the assessment execution
  final String? message;

  /// Resiliency policy of an application.
  final ResiliencyPolicy? policy;

  /// Current resiliency score for an application.
  final ResiliencyScore? resiliencyScore;

  /// A resource error object containing a list of errors retrieving an
  /// application's resources.
  final ResourceErrorsDetails? resourceErrorsDetails;

  /// Starting time for the action.
  final DateTime? startTime;

  /// Indicates the AI-generated summary for the Resilience Hub assessment,
  /// providing a concise overview that highlights the top risks and
  /// recommendations.
  /// <note>
  /// This property is available only in the US East (N. Virginia) Region.
  /// </note>
  final AssessmentSummary? summary;

  /// Tags assigned to the resource. A tag is a label that you assign to an Amazon
  /// Web Services resource. Each tag consists of a key/value pair.
  final Map<String, String>? tags;

  /// Version name of the published application.
  final String? versionName;

  AppAssessment({
    required this.assessmentArn,
    required this.assessmentStatus,
    required this.invoker,
    this.appArn,
    this.appVersion,
    this.assessmentName,
    this.compliance,
    this.complianceStatus,
    this.cost,
    this.driftStatus,
    this.endTime,
    this.message,
    this.policy,
    this.resiliencyScore,
    this.resourceErrorsDetails,
    this.startTime,
    this.summary,
    this.tags,
    this.versionName,
  });

  factory AppAssessment.fromJson(Map<String, dynamic> json) {
    return AppAssessment(
      assessmentArn: (json['assessmentArn'] as String?) ?? '',
      assessmentStatus: AssessmentStatus.fromString(
          (json['assessmentStatus'] as String?) ?? ''),
      invoker: AssessmentInvoker.fromString((json['invoker'] as String?) ?? ''),
      appArn: json['appArn'] as String?,
      appVersion: json['appVersion'] as String?,
      assessmentName: json['assessmentName'] as String?,
      compliance: (json['compliance'] as Map<String, dynamic>?)?.map((k, e) =>
          MapEntry(DisruptionType.fromString(k),
              DisruptionCompliance.fromJson(e as Map<String, dynamic>))),
      complianceStatus: (json['complianceStatus'] as String?)
          ?.let(ComplianceStatus.fromString),
      cost: json['cost'] != null
          ? Cost.fromJson(json['cost'] as Map<String, dynamic>)
          : null,
      driftStatus:
          (json['driftStatus'] as String?)?.let(DriftStatus.fromString),
      endTime: timeStampFromJson(json['endTime']),
      message: json['message'] as String?,
      policy: json['policy'] != null
          ? ResiliencyPolicy.fromJson(json['policy'] as Map<String, dynamic>)
          : null,
      resiliencyScore: json['resiliencyScore'] != null
          ? ResiliencyScore.fromJson(
              json['resiliencyScore'] as Map<String, dynamic>)
          : null,
      resourceErrorsDetails: json['resourceErrorsDetails'] != null
          ? ResourceErrorsDetails.fromJson(
              json['resourceErrorsDetails'] as Map<String, dynamic>)
          : null,
      startTime: timeStampFromJson(json['startTime']),
      summary: json['summary'] != null
          ? AssessmentSummary.fromJson(json['summary'] as Map<String, dynamic>)
          : null,
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      versionName: json['versionName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assessmentArn = this.assessmentArn;
    final assessmentStatus = this.assessmentStatus;
    final invoker = this.invoker;
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    final assessmentName = this.assessmentName;
    final compliance = this.compliance;
    final complianceStatus = this.complianceStatus;
    final cost = this.cost;
    final driftStatus = this.driftStatus;
    final endTime = this.endTime;
    final message = this.message;
    final policy = this.policy;
    final resiliencyScore = this.resiliencyScore;
    final resourceErrorsDetails = this.resourceErrorsDetails;
    final startTime = this.startTime;
    final summary = this.summary;
    final tags = this.tags;
    final versionName = this.versionName;
    return {
      'assessmentArn': assessmentArn,
      'assessmentStatus': assessmentStatus.value,
      'invoker': invoker.value,
      if (appArn != null) 'appArn': appArn,
      if (appVersion != null) 'appVersion': appVersion,
      if (assessmentName != null) 'assessmentName': assessmentName,
      if (compliance != null)
        'compliance': compliance.map((k, e) => MapEntry(k.value, e)),
      if (complianceStatus != null) 'complianceStatus': complianceStatus.value,
      if (cost != null) 'cost': cost,
      if (driftStatus != null) 'driftStatus': driftStatus.value,
      if (endTime != null) 'endTime': unixTimestampToJson(endTime),
      if (message != null) 'message': message,
      if (policy != null) 'policy': policy,
      if (resiliencyScore != null) 'resiliencyScore': resiliencyScore,
      if (resourceErrorsDetails != null)
        'resourceErrorsDetails': resourceErrorsDetails,
      if (startTime != null) 'startTime': unixTimestampToJson(startTime),
      if (summary != null) 'summary': summary,
      if (tags != null) 'tags': tags,
      if (versionName != null) 'versionName': versionName,
    };
  }
}

/// @nodoc
class AssessmentInvoker {
  static const user = AssessmentInvoker._('User');
  static const system = AssessmentInvoker._('System');

  final String value;

  const AssessmentInvoker._(this.value);

  static const values = [user, system];

  static AssessmentInvoker fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AssessmentInvoker._(value));

  @override
  bool operator ==(other) => other is AssessmentInvoker && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Defines a cost object.
///
/// @nodoc
class Cost {
  /// The cost amount.
  final double amount;

  /// The cost currency, for example <code>USD</code>.
  final String currency;

  /// The cost frequency.
  final CostFrequency frequency;

  Cost({
    required this.amount,
    required this.currency,
    required this.frequency,
  });

  factory Cost.fromJson(Map<String, dynamic> json) {
    return Cost(
      amount: _s.parseJsonDouble(json['amount']) ?? 0,
      currency: (json['currency'] as String?) ?? '',
      frequency: CostFrequency.fromString((json['frequency'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final amount = this.amount;
    final currency = this.currency;
    final frequency = this.frequency;
    return {
      'amount': _s.encodeJsonDouble(amount),
      'currency': currency,
      'frequency': frequency.value,
    };
  }
}

/// The overall resiliency score, returned as an object that includes the
/// disruption score and outage score.
///
/// @nodoc
class ResiliencyScore {
  /// The disruption score for a valid key.
  final Map<DisruptionType, double> disruptionScore;

  /// The outage score for a valid key.
  final double score;

  /// The score generated by Resilience Hub for the scoring component after
  /// running an assessment.
  ///
  /// For example, if the <code>score</code> is 25 points, it indicates the
  /// overall score of your application generated by Resilience Hub after running
  /// an assessment.
  final Map<ResiliencyScoreType, ScoringComponentResiliencyScore>?
      componentScore;

  ResiliencyScore({
    required this.disruptionScore,
    required this.score,
    this.componentScore,
  });

  factory ResiliencyScore.fromJson(Map<String, dynamic> json) {
    return ResiliencyScore(
      disruptionScore: ((json['disruptionScore'] as Map<String, dynamic>?) ??
              const <String, dynamic>{})
          .map((k, e) =>
              MapEntry(DisruptionType.fromString(k), _s.parseJsonDouble(e)!)),
      score: _s.parseJsonDouble(json['score']) ?? 0,
      componentScore: (json['componentScore'] as Map<String, dynamic>?)?.map(
          (k, e) => MapEntry(
              ResiliencyScoreType.fromString(k),
              ScoringComponentResiliencyScore.fromJson(
                  e as Map<String, dynamic>))),
    );
  }

  Map<String, dynamic> toJson() {
    final disruptionScore = this.disruptionScore;
    final score = this.score;
    final componentScore = this.componentScore;
    return {
      'disruptionScore': disruptionScore
          .map((k, e) => MapEntry(k.value, _s.encodeJsonDouble(e))),
      'score': _s.encodeJsonDouble(score),
      if (componentScore != null)
        'componentScore': componentScore.map((k, e) => MapEntry(k.value, e)),
    };
  }
}

/// @nodoc
class ComplianceStatus {
  static const policyBreached = ComplianceStatus._('PolicyBreached');
  static const policyMet = ComplianceStatus._('PolicyMet');
  static const notApplicable = ComplianceStatus._('NotApplicable');
  static const missingPolicy = ComplianceStatus._('MissingPolicy');

  final String value;

  const ComplianceStatus._(this.value);

  static const values = [
    policyBreached,
    policyMet,
    notApplicable,
    missingPolicy
  ];

  static ComplianceStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ComplianceStatus._(value));

  @override
  bool operator ==(other) => other is ComplianceStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AssessmentStatus {
  static const pending = AssessmentStatus._('Pending');
  static const inProgress = AssessmentStatus._('InProgress');
  static const failed = AssessmentStatus._('Failed');
  static const success = AssessmentStatus._('Success');

  final String value;

  const AssessmentStatus._(this.value);

  static const values = [pending, inProgress, failed, success];

  static AssessmentStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AssessmentStatus._(value));

  @override
  bool operator ==(other) => other is AssessmentStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A list of errors retrieving an application's resources.
///
/// @nodoc
class ResourceErrorsDetails {
  /// This indicates if there are more errors not listed in the
  /// <code>resourceErrors</code> list.
  final bool? hasMoreErrors;

  /// A list of errors retrieving an application's resources.
  final List<ResourceError>? resourceErrors;

  ResourceErrorsDetails({
    this.hasMoreErrors,
    this.resourceErrors,
  });

  factory ResourceErrorsDetails.fromJson(Map<String, dynamic> json) {
    return ResourceErrorsDetails(
      hasMoreErrors: json['hasMoreErrors'] as bool?,
      resourceErrors: (json['resourceErrors'] as List?)
          ?.nonNulls
          .map((e) => ResourceError.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final hasMoreErrors = this.hasMoreErrors;
    final resourceErrors = this.resourceErrors;
    return {
      if (hasMoreErrors != null) 'hasMoreErrors': hasMoreErrors,
      if (resourceErrors != null) 'resourceErrors': resourceErrors,
    };
  }
}

/// @nodoc
class DriftStatus {
  static const notChecked = DriftStatus._('NotChecked');
  static const notDetected = DriftStatus._('NotDetected');
  static const detected = DriftStatus._('Detected');

  final String value;

  const DriftStatus._(this.value);

  static const values = [notChecked, notDetected, detected];

  static DriftStatus fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => DriftStatus._(value));

  @override
  bool operator ==(other) => other is DriftStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Indicates the AI-generated summary for the Resilience Hub assessment,
/// providing a concise overview that highlights the top risks and
/// recommendations.
/// <note>
/// This property is available only in the US East (N. Virginia) Region.
/// </note>
///
/// @nodoc
class AssessmentSummary {
  /// Indicates the top risks and recommendations identified by the Resilience Hub
  /// assessment, each representing a specific risk and the corresponding
  /// recommendation to address it.
  /// <note>
  /// This property is available only in the US East (N. Virginia) Region.
  /// </note>
  final List<AssessmentRiskRecommendation>? riskRecommendations;

  /// Indicates a concise summary that provides an overview of the Resilience Hub
  /// assessment.
  /// <note>
  /// This property is available only in the US East (N. Virginia) Region.
  /// </note>
  final String? summary;

  AssessmentSummary({
    this.riskRecommendations,
    this.summary,
  });

  factory AssessmentSummary.fromJson(Map<String, dynamic> json) {
    return AssessmentSummary(
      riskRecommendations: (json['riskRecommendations'] as List?)
          ?.nonNulls
          .map((e) =>
              AssessmentRiskRecommendation.fromJson(e as Map<String, dynamic>))
          .toList(),
      summary: json['summary'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final riskRecommendations = this.riskRecommendations;
    final summary = this.summary;
    return {
      if (riskRecommendations != null)
        'riskRecommendations': riskRecommendations,
      if (summary != null) 'summary': summary,
    };
  }
}

/// Indicates a specific risk identified in the Resilience Hub assessment and
/// the corresponding recommendation provided to address that risk.
/// <note>
/// The assessment summary generated by large language models (LLMs) on Amazon
/// Bedrock are only suggestions. The current level of generative AI technology
/// is not perfect and LLMs are not infallible. Bias and incorrect answers,
/// although rare, should be expected. Review each recommendation in the
/// assessment summary before you use the output from an LLM.
/// </note> <note>
/// This property is available only in the US East (N. Virginia) Region.
/// </note>
///
/// @nodoc
class AssessmentRiskRecommendation {
  /// Indicates the Application Components (AppComponents) that were assessed as
  /// part of the assessment and are associated with the identified risk and
  /// recommendation.
  /// <note>
  /// This property is available only in the US East (N. Virginia) Region.
  /// </note>
  final List<String>? appComponents;

  /// Indicates the recommendation provided by the Resilience Hub to address the
  /// identified risks in the application.
  /// <note>
  /// This property is available only in the US East (N. Virginia) Region.
  /// </note>
  final String? recommendation;

  /// Indicates the description of the potential risk identified in the
  /// application as part of the Resilience Hub assessment.
  /// <note>
  /// This property is available only in the US East (N. Virginia) Region.
  /// </note>
  final String? risk;

  AssessmentRiskRecommendation({
    this.appComponents,
    this.recommendation,
    this.risk,
  });

  factory AssessmentRiskRecommendation.fromJson(Map<String, dynamic> json) {
    return AssessmentRiskRecommendation(
      appComponents: (json['appComponents'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      recommendation: json['recommendation'] as String?,
      risk: json['risk'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appComponents = this.appComponents;
    final recommendation = this.recommendation;
    final risk = this.risk;
    return {
      if (appComponents != null) 'appComponents': appComponents,
      if (recommendation != null) 'recommendation': recommendation,
      if (risk != null) 'risk': risk,
    };
  }
}

/// Defines application resource errors.
///
/// @nodoc
class ResourceError {
  /// Identifier of the logical resource.
  final String? logicalResourceId;

  /// Identifier of the physical resource.
  final String? physicalResourceId;

  /// This is the error message.
  final String? reason;

  ResourceError({
    this.logicalResourceId,
    this.physicalResourceId,
    this.reason,
  });

  factory ResourceError.fromJson(Map<String, dynamic> json) {
    return ResourceError(
      logicalResourceId: json['logicalResourceId'] as String?,
      physicalResourceId: json['physicalResourceId'] as String?,
      reason: json['reason'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final logicalResourceId = this.logicalResourceId;
    final physicalResourceId = this.physicalResourceId;
    final reason = this.reason;
    return {
      if (logicalResourceId != null) 'logicalResourceId': logicalResourceId,
      if (physicalResourceId != null) 'physicalResourceId': physicalResourceId,
      if (reason != null) 'reason': reason,
    };
  }
}

/// Defines the compliance against the resiliency policy for a disruption.
///
/// @nodoc
class DisruptionCompliance {
  /// The current status of compliance for the resiliency policy.
  final ComplianceStatus complianceStatus;

  /// The Recovery Point Objective (RPO) that is achievable, in seconds.
  final int? achievableRpoInSecs;

  /// The Recovery Time Objective (RTO) that is achievable, in seconds
  final int? achievableRtoInSecs;

  /// The current RPO, in seconds.
  final int? currentRpoInSecs;

  /// The current RTO, in seconds.
  final int? currentRtoInSecs;

  /// The disruption compliance message.
  final String? message;

  /// The RPO description.
  final String? rpoDescription;

  /// Reference identifier of the RPO .
  final String? rpoReferenceId;

  /// The RTO description.
  final String? rtoDescription;

  /// Reference identifier of the RTO.
  final String? rtoReferenceId;

  DisruptionCompliance({
    required this.complianceStatus,
    this.achievableRpoInSecs,
    this.achievableRtoInSecs,
    this.currentRpoInSecs,
    this.currentRtoInSecs,
    this.message,
    this.rpoDescription,
    this.rpoReferenceId,
    this.rtoDescription,
    this.rtoReferenceId,
  });

  factory DisruptionCompliance.fromJson(Map<String, dynamic> json) {
    return DisruptionCompliance(
      complianceStatus: ComplianceStatus.fromString(
          (json['complianceStatus'] as String?) ?? ''),
      achievableRpoInSecs: json['achievableRpoInSecs'] as int?,
      achievableRtoInSecs: json['achievableRtoInSecs'] as int?,
      currentRpoInSecs: json['currentRpoInSecs'] as int?,
      currentRtoInSecs: json['currentRtoInSecs'] as int?,
      message: json['message'] as String?,
      rpoDescription: json['rpoDescription'] as String?,
      rpoReferenceId: json['rpoReferenceId'] as String?,
      rtoDescription: json['rtoDescription'] as String?,
      rtoReferenceId: json['rtoReferenceId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final complianceStatus = this.complianceStatus;
    final achievableRpoInSecs = this.achievableRpoInSecs;
    final achievableRtoInSecs = this.achievableRtoInSecs;
    final currentRpoInSecs = this.currentRpoInSecs;
    final currentRtoInSecs = this.currentRtoInSecs;
    final message = this.message;
    final rpoDescription = this.rpoDescription;
    final rpoReferenceId = this.rpoReferenceId;
    final rtoDescription = this.rtoDescription;
    final rtoReferenceId = this.rtoReferenceId;
    return {
      'complianceStatus': complianceStatus.value,
      if (achievableRpoInSecs != null)
        'achievableRpoInSecs': achievableRpoInSecs,
      if (achievableRtoInSecs != null)
        'achievableRtoInSecs': achievableRtoInSecs,
      if (currentRpoInSecs != null) 'currentRpoInSecs': currentRpoInSecs,
      if (currentRtoInSecs != null) 'currentRtoInSecs': currentRtoInSecs,
      if (message != null) 'message': message,
      if (rpoDescription != null) 'rpoDescription': rpoDescription,
      if (rpoReferenceId != null) 'rpoReferenceId': rpoReferenceId,
      if (rtoDescription != null) 'rtoDescription': rtoDescription,
      if (rtoReferenceId != null) 'rtoReferenceId': rtoReferenceId,
    };
  }
}

/// @nodoc
class ResiliencyScoreType {
  static const compliance = ResiliencyScoreType._('Compliance');
  static const test = ResiliencyScoreType._('Test');
  static const alarm = ResiliencyScoreType._('Alarm');
  static const sop = ResiliencyScoreType._('Sop');

  final String value;

  const ResiliencyScoreType._(this.value);

  static const values = [compliance, test, alarm, sop];

  static ResiliencyScoreType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResiliencyScoreType._(value));

  @override
  bool operator ==(other) =>
      other is ResiliencyScoreType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Resiliency score of each scoring component. For more information about
/// scoring component, see <a
/// href="https://docs.aws.amazon.com/resilience-hub/latest/userguide/calculate-score.html">Calculating
/// resiliency score</a>.
///
/// @nodoc
class ScoringComponentResiliencyScore {
  /// Number of recommendations that were excluded from the assessment.
  ///
  /// For example, if the <code>excludedCount</code> for Alarms coverage scoring
  /// component is 7, it indicates that 7 Amazon CloudWatch alarms are excluded
  /// from the assessment.
  final int? excludedCount;

  /// Number of recommendations that must be implemented to obtain the maximum
  /// possible score for the scoring component. For SOPs, alarms, and tests, these
  /// are the number of recommendations that must be implemented. For compliance,
  /// these are the number of Application Components that have breached the
  /// resiliency policy.
  ///
  /// For example, if the <code>outstandingCount</code> for Alarms coverage
  /// scoring component is 5, it indicates that 5 Amazon CloudWatch alarms need to
  /// be implemented to achieve the maximum possible score.
  final int? outstandingCount;

  /// Maximum possible score that can be obtained for the scoring component.
  ///
  /// For example, if the <code>possibleScore</code> is 20 points, it indicates
  /// the maximum possible score you can achieve for the scoring component when
  /// you run a new assessment after implementing all the Resilience Hub
  /// recommendations.
  final double? possibleScore;

  /// Resiliency score points given for the scoring component. The score is always
  /// less than or equal to the <code>possibleScore</code>.
  final double? score;

  ScoringComponentResiliencyScore({
    this.excludedCount,
    this.outstandingCount,
    this.possibleScore,
    this.score,
  });

  factory ScoringComponentResiliencyScore.fromJson(Map<String, dynamic> json) {
    return ScoringComponentResiliencyScore(
      excludedCount: json['excludedCount'] as int?,
      outstandingCount: json['outstandingCount'] as int?,
      possibleScore: _s.parseJsonDouble(json['possibleScore']),
      score: _s.parseJsonDouble(json['score']),
    );
  }

  Map<String, dynamic> toJson() {
    final excludedCount = this.excludedCount;
    final outstandingCount = this.outstandingCount;
    final possibleScore = this.possibleScore;
    final score = this.score;
    return {
      if (excludedCount != null) 'excludedCount': excludedCount,
      if (outstandingCount != null) 'outstandingCount': outstandingCount,
      if (possibleScore != null)
        'possibleScore': _s.encodeJsonDouble(possibleScore),
      if (score != null) 'score': _s.encodeJsonDouble(score),
    };
  }
}

/// @nodoc
class CostFrequency {
  static const hourly = CostFrequency._('Hourly');
  static const daily = CostFrequency._('Daily');
  static const monthly = CostFrequency._('Monthly');
  static const yearly = CostFrequency._('Yearly');

  final String value;

  const CostFrequency._(this.value);

  static const values = [hourly, daily, monthly, yearly];

  static CostFrequency fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => CostFrequency._(value));

  @override
  bool operator ==(other) => other is CostFrequency && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ResourceResolutionStatusType {
  static const pending = ResourceResolutionStatusType._('Pending');
  static const inProgress = ResourceResolutionStatusType._('InProgress');
  static const failed = ResourceResolutionStatusType._('Failed');
  static const success = ResourceResolutionStatusType._('Success');

  final String value;

  const ResourceResolutionStatusType._(this.value);

  static const values = [pending, inProgress, failed, success];

  static ResourceResolutionStatusType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResourceResolutionStatusType._(value));

  @override
  bool operator ==(other) =>
      other is ResourceResolutionStatusType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Indicates the accepted grouping recommendation whose implementation failed.
///
/// @nodoc
class FailedGroupingRecommendationEntry {
  /// Indicates the error that occurred while implementing a grouping
  /// recommendation.
  final String errorMessage;

  /// Indicates the identifier of the grouping recommendation.
  final String groupingRecommendationId;

  FailedGroupingRecommendationEntry({
    required this.errorMessage,
    required this.groupingRecommendationId,
  });

  factory FailedGroupingRecommendationEntry.fromJson(
      Map<String, dynamic> json) {
    return FailedGroupingRecommendationEntry(
      errorMessage: (json['errorMessage'] as String?) ?? '',
      groupingRecommendationId:
          (json['groupingRecommendationId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final errorMessage = this.errorMessage;
    final groupingRecommendationId = this.groupingRecommendationId;
    return {
      'errorMessage': errorMessage,
      'groupingRecommendationId': groupingRecommendationId,
    };
  }
}

/// Indicates the rejected grouping recommendation.
///
/// @nodoc
class RejectGroupingRecommendationEntry {
  /// Indicates the identifier of the grouping recommendation.
  final String groupingRecommendationId;

  /// Indicates the reason you had selected while rejecting a grouping
  /// recommendation.
  final GroupingRecommendationRejectionReason? rejectionReason;

  RejectGroupingRecommendationEntry({
    required this.groupingRecommendationId,
    this.rejectionReason,
  });

  Map<String, dynamic> toJson() {
    final groupingRecommendationId = this.groupingRecommendationId;
    final rejectionReason = this.rejectionReason;
    return {
      'groupingRecommendationId': groupingRecommendationId,
      if (rejectionReason != null) 'rejectionReason': rejectionReason.value,
    };
  }
}

/// @nodoc
class GroupingRecommendationRejectionReason {
  static const distinctBusinessPurpose =
      GroupingRecommendationRejectionReason._('DistinctBusinessPurpose');
  static const separateDataConcern =
      GroupingRecommendationRejectionReason._('SeparateDataConcern');
  static const distinctUserGroupHandling =
      GroupingRecommendationRejectionReason._('DistinctUserGroupHandling');
  static const other = GroupingRecommendationRejectionReason._('Other');

  final String value;

  const GroupingRecommendationRejectionReason._(this.value);

  static const values = [
    distinctBusinessPurpose,
    separateDataConcern,
    distinctUserGroupHandling,
    other
  ];

  static GroupingRecommendationRejectionReason fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => GroupingRecommendationRejectionReason._(value));

  @override
  bool operator ==(other) =>
      other is GroupingRecommendationRejectionReason && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Defines a resource that is not supported by Resilience Hub.
///
/// @nodoc
class UnsupportedResource {
  /// Logical resource identifier for the unsupported resource.
  final LogicalResourceId logicalResourceId;

  /// Physical resource identifier for the unsupported resource.
  final PhysicalResourceId physicalResourceId;

  /// The type of resource.
  final String resourceType;

  /// The status of the unsupported resource.
  final String? unsupportedResourceStatus;

  UnsupportedResource({
    required this.logicalResourceId,
    required this.physicalResourceId,
    required this.resourceType,
    this.unsupportedResourceStatus,
  });

  factory UnsupportedResource.fromJson(Map<String, dynamic> json) {
    return UnsupportedResource(
      logicalResourceId: LogicalResourceId.fromJson(
          (json['logicalResourceId'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      physicalResourceId: PhysicalResourceId.fromJson(
          (json['physicalResourceId'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      resourceType: (json['resourceType'] as String?) ?? '',
      unsupportedResourceStatus: json['unsupportedResourceStatus'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final logicalResourceId = this.logicalResourceId;
    final physicalResourceId = this.physicalResourceId;
    final resourceType = this.resourceType;
    final unsupportedResourceStatus = this.unsupportedResourceStatus;
    return {
      'logicalResourceId': logicalResourceId,
      'physicalResourceId': physicalResourceId,
      'resourceType': resourceType,
      if (unsupportedResourceStatus != null)
        'unsupportedResourceStatus': unsupportedResourceStatus,
    };
  }
}

/// Defines a test recommendation.
///
/// @nodoc
class TestRecommendation {
  /// Reference identifier for the test recommendation.
  final String referenceId;

  /// Indicates the identifier of the AppComponent.
  final String? appComponentId;

  /// Name of the Application Component.
  final String? appComponentName;

  /// A list of recommended alarms that are used in the test and must be exported
  /// before or with the test.
  final List<String>? dependsOnAlarms;

  /// Description for the test recommendation.
  final String? description;

  /// Intent of the test recommendation.
  final String? intent;

  /// The test recommendation items.
  final List<RecommendationItem>? items;

  /// Name of the test recommendation.
  final String? name;

  /// Prerequisite of the test recommendation.
  final String? prerequisite;

  /// Identifier for the test recommendation.
  final String? recommendationId;

  /// Status of the recommended test.
  final RecommendationStatus? recommendationStatus;

  /// Level of risk for this test recommendation.
  final TestRisk? risk;

  /// Type of test recommendation.
  final TestType? type;

  TestRecommendation({
    required this.referenceId,
    this.appComponentId,
    this.appComponentName,
    this.dependsOnAlarms,
    this.description,
    this.intent,
    this.items,
    this.name,
    this.prerequisite,
    this.recommendationId,
    this.recommendationStatus,
    this.risk,
    this.type,
  });

  factory TestRecommendation.fromJson(Map<String, dynamic> json) {
    return TestRecommendation(
      referenceId: (json['referenceId'] as String?) ?? '',
      appComponentId: json['appComponentId'] as String?,
      appComponentName: json['appComponentName'] as String?,
      dependsOnAlarms: (json['dependsOnAlarms'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      description: json['description'] as String?,
      intent: json['intent'] as String?,
      items: (json['items'] as List?)
          ?.nonNulls
          .map((e) => RecommendationItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      name: json['name'] as String?,
      prerequisite: json['prerequisite'] as String?,
      recommendationId: json['recommendationId'] as String?,
      recommendationStatus: (json['recommendationStatus'] as String?)
          ?.let(RecommendationStatus.fromString),
      risk: (json['risk'] as String?)?.let(TestRisk.fromString),
      type: (json['type'] as String?)?.let(TestType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final referenceId = this.referenceId;
    final appComponentId = this.appComponentId;
    final appComponentName = this.appComponentName;
    final dependsOnAlarms = this.dependsOnAlarms;
    final description = this.description;
    final intent = this.intent;
    final items = this.items;
    final name = this.name;
    final prerequisite = this.prerequisite;
    final recommendationId = this.recommendationId;
    final recommendationStatus = this.recommendationStatus;
    final risk = this.risk;
    final type = this.type;
    return {
      'referenceId': referenceId,
      if (appComponentId != null) 'appComponentId': appComponentId,
      if (appComponentName != null) 'appComponentName': appComponentName,
      if (dependsOnAlarms != null) 'dependsOnAlarms': dependsOnAlarms,
      if (description != null) 'description': description,
      if (intent != null) 'intent': intent,
      if (items != null) 'items': items,
      if (name != null) 'name': name,
      if (prerequisite != null) 'prerequisite': prerequisite,
      if (recommendationId != null) 'recommendationId': recommendationId,
      if (recommendationStatus != null)
        'recommendationStatus': recommendationStatus.value,
      if (risk != null) 'risk': risk.value,
      if (type != null) 'type': type.value,
    };
  }
}

/// @nodoc
class TestRisk {
  static const small = TestRisk._('Small');
  static const medium = TestRisk._('Medium');
  static const high = TestRisk._('High');

  final String value;

  const TestRisk._(this.value);

  static const values = [small, medium, high];

  static TestRisk fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => TestRisk._(value));

  @override
  bool operator ==(other) => other is TestRisk && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class TestType {
  static const software = TestType._('Software');
  static const hardware = TestType._('Hardware');
  static const az = TestType._('AZ');
  static const region = TestType._('Region');

  final String value;

  const TestType._(this.value);

  static const values = [software, hardware, az, region];

  static TestType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => TestType._(value));

  @override
  bool operator ==(other) => other is TestType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class RecommendationStatus {
  static const implemented = RecommendationStatus._('Implemented');
  static const inactive = RecommendationStatus._('Inactive');
  static const notImplemented = RecommendationStatus._('NotImplemented');
  static const excluded = RecommendationStatus._('Excluded');

  final String value;

  const RecommendationStatus._(this.value);

  static const values = [implemented, inactive, notImplemented, excluded];

  static RecommendationStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => RecommendationStatus._(value));

  @override
  bool operator ==(other) =>
      other is RecommendationStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Defines a recommendation.
///
/// @nodoc
class RecommendationItem {
  /// Specifies if the recommendation has already been implemented.
  final bool? alreadyImplemented;

  /// Indicates the previously implemented Amazon CloudWatch alarm discovered by
  /// Resilience Hub.
  final Alarm? discoveredAlarm;

  /// Indicates the reason for excluding an operational recommendation.
  final ExcludeRecommendationReason? excludeReason;

  /// Indicates if an operational recommendation item is excluded.
  final bool? excluded;

  /// Indicates the experiment created in FIS that was discovered by Resilience
  /// Hub, which matches the recommendation.
  final Experiment? latestDiscoveredExperiment;

  /// Identifier of the resource.
  final String? resourceId;

  /// Identifier of the target account.
  final String? targetAccountId;

  /// The target region.
  final String? targetRegion;

  RecommendationItem({
    this.alreadyImplemented,
    this.discoveredAlarm,
    this.excludeReason,
    this.excluded,
    this.latestDiscoveredExperiment,
    this.resourceId,
    this.targetAccountId,
    this.targetRegion,
  });

  factory RecommendationItem.fromJson(Map<String, dynamic> json) {
    return RecommendationItem(
      alreadyImplemented: json['alreadyImplemented'] as bool?,
      discoveredAlarm: json['discoveredAlarm'] != null
          ? Alarm.fromJson(json['discoveredAlarm'] as Map<String, dynamic>)
          : null,
      excludeReason: (json['excludeReason'] as String?)
          ?.let(ExcludeRecommendationReason.fromString),
      excluded: json['excluded'] as bool?,
      latestDiscoveredExperiment: json['latestDiscoveredExperiment'] != null
          ? Experiment.fromJson(
              json['latestDiscoveredExperiment'] as Map<String, dynamic>)
          : null,
      resourceId: json['resourceId'] as String?,
      targetAccountId: json['targetAccountId'] as String?,
      targetRegion: json['targetRegion'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final alreadyImplemented = this.alreadyImplemented;
    final discoveredAlarm = this.discoveredAlarm;
    final excludeReason = this.excludeReason;
    final excluded = this.excluded;
    final latestDiscoveredExperiment = this.latestDiscoveredExperiment;
    final resourceId = this.resourceId;
    final targetAccountId = this.targetAccountId;
    final targetRegion = this.targetRegion;
    return {
      if (alreadyImplemented != null) 'alreadyImplemented': alreadyImplemented,
      if (discoveredAlarm != null) 'discoveredAlarm': discoveredAlarm,
      if (excludeReason != null) 'excludeReason': excludeReason.value,
      if (excluded != null) 'excluded': excluded,
      if (latestDiscoveredExperiment != null)
        'latestDiscoveredExperiment': latestDiscoveredExperiment,
      if (resourceId != null) 'resourceId': resourceId,
      if (targetAccountId != null) 'targetAccountId': targetAccountId,
      if (targetRegion != null) 'targetRegion': targetRegion,
    };
  }
}

/// @nodoc
class ExcludeRecommendationReason {
  static const alreadyImplemented =
      ExcludeRecommendationReason._('AlreadyImplemented');
  static const notRelevant = ExcludeRecommendationReason._('NotRelevant');
  static const complexityOfImplementation =
      ExcludeRecommendationReason._('ComplexityOfImplementation');

  final String value;

  const ExcludeRecommendationReason._(this.value);

  static const values = [
    alreadyImplemented,
    notRelevant,
    complexityOfImplementation
  ];

  static ExcludeRecommendationReason fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ExcludeRecommendationReason._(value));

  @override
  bool operator ==(other) =>
      other is ExcludeRecommendationReason && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Indicates the FIS experiment detected while running an assessment.
///
/// @nodoc
class Experiment {
  /// Amazon Resource Name (ARN) of the FIS experiment.
  final String? experimentArn;

  /// Identifier of the FIS experiment template.
  final String? experimentTemplateId;

  Experiment({
    this.experimentArn,
    this.experimentTemplateId,
  });

  factory Experiment.fromJson(Map<String, dynamic> json) {
    return Experiment(
      experimentArn: json['experimentArn'] as String?,
      experimentTemplateId: json['experimentTemplateId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final experimentArn = this.experimentArn;
    final experimentTemplateId = this.experimentTemplateId;
    return {
      if (experimentArn != null) 'experimentArn': experimentArn,
      if (experimentTemplateId != null)
        'experimentTemplateId': experimentTemplateId,
    };
  }
}

/// Indicates the Amazon CloudWatch alarm detected while running an assessment.
///
/// @nodoc
class Alarm {
  /// Amazon Resource Name (ARN) of the Amazon CloudWatch alarm.
  final String? alarmArn;

  /// Indicates the source of the Amazon CloudWatch alarm. That is, it indicates
  /// if the alarm was created using Resilience Hub recommendation
  /// (<code>AwsResilienceHub</code>), or if you had created the alarm in Amazon
  /// CloudWatch (<code>Customer</code>).
  final String? source;

  Alarm({
    this.alarmArn,
    this.source,
  });

  factory Alarm.fromJson(Map<String, dynamic> json) {
    return Alarm(
      alarmArn: json['alarmArn'] as String?,
      source: json['source'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final alarmArn = this.alarmArn;
    final source = this.source;
    return {
      if (alarmArn != null) 'alarmArn': alarmArn,
      if (source != null) 'source': source,
    };
  }
}

/// Defines a standard operating procedure (SOP) recommendation.
///
/// @nodoc
class SopRecommendation {
  /// Identifier for the SOP recommendation.
  final String recommendationId;

  /// Reference identifier for the SOP recommendation.
  final String referenceId;

  /// The service type.
  final SopServiceType serviceType;

  /// Name of the Application Component.
  final String? appComponentName;

  /// Description of the SOP recommendation.
  final String? description;

  /// The recommendation items.
  final List<RecommendationItem>? items;

  /// Name of the SOP recommendation.
  final String? name;

  /// Prerequisite for the SOP recommendation.
  final String? prerequisite;

  /// Status of the recommended standard operating procedure.
  final RecommendationStatus? recommendationStatus;

  SopRecommendation({
    required this.recommendationId,
    required this.referenceId,
    required this.serviceType,
    this.appComponentName,
    this.description,
    this.items,
    this.name,
    this.prerequisite,
    this.recommendationStatus,
  });

  factory SopRecommendation.fromJson(Map<String, dynamic> json) {
    return SopRecommendation(
      recommendationId: (json['recommendationId'] as String?) ?? '',
      referenceId: (json['referenceId'] as String?) ?? '',
      serviceType:
          SopServiceType.fromString((json['serviceType'] as String?) ?? ''),
      appComponentName: json['appComponentName'] as String?,
      description: json['description'] as String?,
      items: (json['items'] as List?)
          ?.nonNulls
          .map((e) => RecommendationItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      name: json['name'] as String?,
      prerequisite: json['prerequisite'] as String?,
      recommendationStatus: (json['recommendationStatus'] as String?)
          ?.let(RecommendationStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final recommendationId = this.recommendationId;
    final referenceId = this.referenceId;
    final serviceType = this.serviceType;
    final appComponentName = this.appComponentName;
    final description = this.description;
    final items = this.items;
    final name = this.name;
    final prerequisite = this.prerequisite;
    final recommendationStatus = this.recommendationStatus;
    return {
      'recommendationId': recommendationId,
      'referenceId': referenceId,
      'serviceType': serviceType.value,
      if (appComponentName != null) 'appComponentName': appComponentName,
      if (description != null) 'description': description,
      if (items != null) 'items': items,
      if (name != null) 'name': name,
      if (prerequisite != null) 'prerequisite': prerequisite,
      if (recommendationStatus != null)
        'recommendationStatus': recommendationStatus.value,
    };
  }
}

/// @nodoc
class SopServiceType {
  static const ssm = SopServiceType._('SSM');

  final String value;

  const SopServiceType._(this.value);

  static const values = [ssm];

  static SopServiceType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => SopServiceType._(value));

  @override
  bool operator ==(other) => other is SopServiceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Creates a new grouping recommendation.
///
/// @nodoc
class GroupingRecommendation {
  /// Indicates the confidence level of Resilience Hub on the grouping
  /// recommendation.
  final GroupingRecommendationConfidenceLevel confidenceLevel;

  /// Indicates the creation time of the grouping recommendation.
  final DateTime creationTime;

  /// Indicates the name of the recommended Application Component (AppComponent).
  final GroupingAppComponent groupingAppComponent;

  /// Indicates all the reasons available for rejecting a grouping recommendation.
  final String groupingRecommendationId;

  /// Indicates all the reasons available for rejecting a grouping recommendation.
  final List<String> recommendationReasons;

  /// Indicates the resources that are grouped in a recommended AppComponent.
  final List<GroupingResource> resources;

  /// Indicates the confidence level of the grouping recommendation.
  final double score;

  /// Indicates the status of grouping resources into AppComponents.
  final GroupingRecommendationStatusType status;

  /// Indicates the reason you had selected while rejecting a grouping
  /// recommendation.
  final GroupingRecommendationRejectionReason? rejectionReason;

  GroupingRecommendation({
    required this.confidenceLevel,
    required this.creationTime,
    required this.groupingAppComponent,
    required this.groupingRecommendationId,
    required this.recommendationReasons,
    required this.resources,
    required this.score,
    required this.status,
    this.rejectionReason,
  });

  factory GroupingRecommendation.fromJson(Map<String, dynamic> json) {
    return GroupingRecommendation(
      confidenceLevel: GroupingRecommendationConfidenceLevel.fromString(
          (json['confidenceLevel'] as String?) ?? ''),
      creationTime: nonNullableTimeStampFromJson(json['creationTime'] ?? 0),
      groupingAppComponent: GroupingAppComponent.fromJson(
          (json['groupingAppComponent'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      groupingRecommendationId:
          (json['groupingRecommendationId'] as String?) ?? '',
      recommendationReasons:
          ((json['recommendationReasons'] as List?) ?? const [])
              .nonNulls
              .map((e) => e as String)
              .toList(),
      resources: ((json['resources'] as List?) ?? const [])
          .nonNulls
          .map((e) => GroupingResource.fromJson(e as Map<String, dynamic>))
          .toList(),
      score: _s.parseJsonDouble(json['score']) ?? 0,
      status: GroupingRecommendationStatusType.fromString(
          (json['status'] as String?) ?? ''),
      rejectionReason: (json['rejectionReason'] as String?)
          ?.let(GroupingRecommendationRejectionReason.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final confidenceLevel = this.confidenceLevel;
    final creationTime = this.creationTime;
    final groupingAppComponent = this.groupingAppComponent;
    final groupingRecommendationId = this.groupingRecommendationId;
    final recommendationReasons = this.recommendationReasons;
    final resources = this.resources;
    final score = this.score;
    final status = this.status;
    final rejectionReason = this.rejectionReason;
    return {
      'confidenceLevel': confidenceLevel.value,
      'creationTime': unixTimestampToJson(creationTime),
      'groupingAppComponent': groupingAppComponent,
      'groupingRecommendationId': groupingRecommendationId,
      'recommendationReasons': recommendationReasons,
      'resources': resources,
      'score': _s.encodeJsonDouble(score),
      'status': status.value,
      if (rejectionReason != null) 'rejectionReason': rejectionReason.value,
    };
  }
}

/// Creates a new recommended Application Component (AppComponent).
///
/// @nodoc
class GroupingAppComponent {
  /// Indicates the identifier of an AppComponent.
  final String appComponentId;

  /// Indicates the name of an AppComponent.
  final String appComponentName;

  /// Indicates the type of an AppComponent.
  final String appComponentType;

  GroupingAppComponent({
    required this.appComponentId,
    required this.appComponentName,
    required this.appComponentType,
  });

  factory GroupingAppComponent.fromJson(Map<String, dynamic> json) {
    return GroupingAppComponent(
      appComponentId: (json['appComponentId'] as String?) ?? '',
      appComponentName: (json['appComponentName'] as String?) ?? '',
      appComponentType: (json['appComponentType'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final appComponentId = this.appComponentId;
    final appComponentName = this.appComponentName;
    final appComponentType = this.appComponentType;
    return {
      'appComponentId': appComponentId,
      'appComponentName': appComponentName,
      'appComponentType': appComponentType,
    };
  }
}

/// @nodoc
class GroupingRecommendationStatusType {
  static const accepted = GroupingRecommendationStatusType._('Accepted');
  static const rejected = GroupingRecommendationStatusType._('Rejected');
  static const pendingDecision =
      GroupingRecommendationStatusType._('PendingDecision');

  final String value;

  const GroupingRecommendationStatusType._(this.value);

  static const values = [accepted, rejected, pendingDecision];

  static GroupingRecommendationStatusType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => GroupingRecommendationStatusType._(value));

  @override
  bool operator ==(other) =>
      other is GroupingRecommendationStatusType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class GroupingRecommendationConfidenceLevel {
  static const high = GroupingRecommendationConfidenceLevel._('High');
  static const medium = GroupingRecommendationConfidenceLevel._('Medium');

  final String value;

  const GroupingRecommendationConfidenceLevel._(this.value);

  static const values = [high, medium];

  static GroupingRecommendationConfidenceLevel fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => GroupingRecommendationConfidenceLevel._(value));

  @override
  bool operator ==(other) =>
      other is GroupingRecommendationConfidenceLevel && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Indicates the resource that will be grouped in the recommended Application
/// Component (AppComponent).
///
/// @nodoc
class GroupingResource {
  /// Indicates the logical identifier of the resource.
  final LogicalResourceId logicalResourceId;

  /// Indicates the physical identifier of the resource.
  final PhysicalResourceId physicalResourceId;

  /// Indicates the resource name.
  final String resourceName;

  /// Indicates the resource type.
  final String resourceType;

  /// Indicates the identifier of the source AppComponents in which the resources
  /// were previously grouped into.
  final List<String> sourceAppComponentIds;

  GroupingResource({
    required this.logicalResourceId,
    required this.physicalResourceId,
    required this.resourceName,
    required this.resourceType,
    required this.sourceAppComponentIds,
  });

  factory GroupingResource.fromJson(Map<String, dynamic> json) {
    return GroupingResource(
      logicalResourceId: LogicalResourceId.fromJson(
          (json['logicalResourceId'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      physicalResourceId: PhysicalResourceId.fromJson(
          (json['physicalResourceId'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      resourceName: (json['resourceName'] as String?) ?? '',
      resourceType: (json['resourceType'] as String?) ?? '',
      sourceAppComponentIds:
          ((json['sourceAppComponentIds'] as List?) ?? const [])
              .nonNulls
              .map((e) => e as String)
              .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final logicalResourceId = this.logicalResourceId;
    final physicalResourceId = this.physicalResourceId;
    final resourceName = this.resourceName;
    final resourceType = this.resourceType;
    final sourceAppComponentIds = this.sourceAppComponentIds;
    return {
      'logicalResourceId': logicalResourceId,
      'physicalResourceId': physicalResourceId,
      'resourceName': resourceName,
      'resourceType': resourceType,
      'sourceAppComponentIds': sourceAppComponentIds,
    };
  }
}

/// Defines a recommendation template created with the
/// <a>CreateRecommendationTemplate</a> action.
///
/// @nodoc
class RecommendationTemplate {
  /// Amazon Resource Name (ARN) of the assessment. The format for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app-assessment/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String assessmentArn;

  /// Format of the recommendation template.
  /// <dl> <dt>CfnJson</dt> <dd>
  /// The template is CloudFormation JSON.
  /// </dd> <dt>CfnYaml</dt> <dd>
  /// The template is CloudFormation YAML.
  /// </dd> </dl>
  final TemplateFormat format;

  /// Name for the recommendation template.
  final String name;

  /// Amazon Resource Name (ARN) for the recommendation template.
  final String recommendationTemplateArn;

  /// An array of strings that specify the recommendation template type or types.
  /// <dl> <dt>Alarm</dt> <dd>
  /// The template is an <a>AlarmRecommendation</a> template.
  /// </dd> <dt>Sop</dt> <dd>
  /// The template is a <a>SopRecommendation</a> template.
  /// </dd> <dt>Test</dt> <dd>
  /// The template is a <a>TestRecommendation</a> template.
  /// </dd> </dl>
  final List<RenderRecommendationType> recommendationTypes;

  /// Status of the action.
  final RecommendationTemplateStatus status;

  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String? appArn;

  /// The end time for the action.
  final DateTime? endTime;

  /// Message for the recommendation template.
  final String? message;

  /// Indicates if replacements are needed.
  final bool? needsReplacements;

  /// Identifiers for the recommendations used in the recommendation template.
  final List<String>? recommendationIds;

  /// The start time for the action.
  final DateTime? startTime;

  /// Tags assigned to the resource. A tag is a label that you assign to an Amazon
  /// Web Services resource. Each tag consists of a key/value pair.
  final Map<String, String>? tags;

  /// The file location of the template.
  final S3Location? templatesLocation;

  RecommendationTemplate({
    required this.assessmentArn,
    required this.format,
    required this.name,
    required this.recommendationTemplateArn,
    required this.recommendationTypes,
    required this.status,
    this.appArn,
    this.endTime,
    this.message,
    this.needsReplacements,
    this.recommendationIds,
    this.startTime,
    this.tags,
    this.templatesLocation,
  });

  factory RecommendationTemplate.fromJson(Map<String, dynamic> json) {
    return RecommendationTemplate(
      assessmentArn: (json['assessmentArn'] as String?) ?? '',
      format: TemplateFormat.fromString((json['format'] as String?) ?? ''),
      name: (json['name'] as String?) ?? '',
      recommendationTemplateArn:
          (json['recommendationTemplateArn'] as String?) ?? '',
      recommendationTypes: ((json['recommendationTypes'] as List?) ?? const [])
          .nonNulls
          .map((e) => RenderRecommendationType.fromString((e as String)))
          .toList(),
      status: RecommendationTemplateStatus.fromString(
          (json['status'] as String?) ?? ''),
      appArn: json['appArn'] as String?,
      endTime: timeStampFromJson(json['endTime']),
      message: json['message'] as String?,
      needsReplacements: json['needsReplacements'] as bool?,
      recommendationIds: (json['recommendationIds'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      startTime: timeStampFromJson(json['startTime']),
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      templatesLocation: json['templatesLocation'] != null
          ? S3Location.fromJson(
              json['templatesLocation'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final assessmentArn = this.assessmentArn;
    final format = this.format;
    final name = this.name;
    final recommendationTemplateArn = this.recommendationTemplateArn;
    final recommendationTypes = this.recommendationTypes;
    final status = this.status;
    final appArn = this.appArn;
    final endTime = this.endTime;
    final message = this.message;
    final needsReplacements = this.needsReplacements;
    final recommendationIds = this.recommendationIds;
    final startTime = this.startTime;
    final tags = this.tags;
    final templatesLocation = this.templatesLocation;
    return {
      'assessmentArn': assessmentArn,
      'format': format.value,
      'name': name,
      'recommendationTemplateArn': recommendationTemplateArn,
      'recommendationTypes': recommendationTypes.map((e) => e.value).toList(),
      'status': status.value,
      if (appArn != null) 'appArn': appArn,
      if (endTime != null) 'endTime': unixTimestampToJson(endTime),
      if (message != null) 'message': message,
      if (needsReplacements != null) 'needsReplacements': needsReplacements,
      if (recommendationIds != null) 'recommendationIds': recommendationIds,
      if (startTime != null) 'startTime': unixTimestampToJson(startTime),
      if (tags != null) 'tags': tags,
      if (templatesLocation != null) 'templatesLocation': templatesLocation,
    };
  }
}

/// The location of the Amazon S3 bucket.
///
/// @nodoc
class S3Location {
  /// The name of the Amazon S3 bucket.
  final String? bucket;

  /// The prefix for the Amazon S3 bucket.
  final String? prefix;

  S3Location({
    this.bucket,
    this.prefix,
  });

  factory S3Location.fromJson(Map<String, dynamic> json) {
    return S3Location(
      bucket: json['bucket'] as String?,
      prefix: json['prefix'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final bucket = this.bucket;
    final prefix = this.prefix;
    return {
      if (bucket != null) 'bucket': bucket,
      if (prefix != null) 'prefix': prefix,
    };
  }
}

/// @nodoc
class TemplateFormat {
  static const cfnYaml = TemplateFormat._('CfnYaml');
  static const cfnJson = TemplateFormat._('CfnJson');

  final String value;

  const TemplateFormat._(this.value);

  static const values = [cfnYaml, cfnJson];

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

/// @nodoc
class RecommendationTemplateStatus {
  static const pending = RecommendationTemplateStatus._('Pending');
  static const inProgress = RecommendationTemplateStatus._('InProgress');
  static const failed = RecommendationTemplateStatus._('Failed');
  static const success = RecommendationTemplateStatus._('Success');

  final String value;

  const RecommendationTemplateStatus._(this.value);

  static const values = [pending, inProgress, failed, success];

  static RecommendationTemplateStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => RecommendationTemplateStatus._(value));

  @override
  bool operator ==(other) =>
      other is RecommendationTemplateStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class RenderRecommendationType {
  static const alarm = RenderRecommendationType._('Alarm');
  static const sop = RenderRecommendationType._('Sop');
  static const test = RenderRecommendationType._('Test');

  final String value;

  const RenderRecommendationType._(this.value);

  static const values = [alarm, sop, test];

  static RenderRecommendationType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => RenderRecommendationType._(value));

  @override
  bool operator ==(other) =>
      other is RenderRecommendationType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Indicates the sorting order of the fields in the metrics.
///
/// @nodoc
class Sort {
  /// Indicates the order in which you want to sort the metrics. By default, the
  /// list is sorted in ascending order. To sort the list in descending order, set
  /// this field to False.
  final String field;

  /// Indicates the name or identifier of the field or attribute that should be
  /// used as the basis for sorting the metrics.
  final bool? ascending;

  Sort({
    required this.field,
    this.ascending,
  });

  Map<String, dynamic> toJson() {
    final field = this.field;
    final ascending = this.ascending;
    return {
      'field': field,
      if (ascending != null) 'ascending': ascending,
    };
  }
}

/// Indicates the condition based on which you want to filter the metrics.
///
/// @nodoc
class Condition {
  /// Indicates the field in the metric.
  final String field;

  /// Indicates the type of operator or comparison to be used when evaluating a
  /// condition against the specified field.
  final ConditionOperatorType operator;

  /// Indicates the value or data against which a condition is evaluated.
  final String? value;

  Condition({
    required this.field,
    required this.operator,
    this.value,
  });

  Map<String, dynamic> toJson() {
    final field = this.field;
    final operator = this.operator;
    final value = this.value;
    return {
      'field': field,
      'operator': operator.value,
      if (value != null) 'value': value,
    };
  }
}

/// @nodoc
class ConditionOperatorType {
  static const equals = ConditionOperatorType._('Equals');
  static const notEquals = ConditionOperatorType._('NotEquals');
  static const greaterThen = ConditionOperatorType._('GreaterThen');
  static const greaterOrEquals = ConditionOperatorType._('GreaterOrEquals');
  static const lessThen = ConditionOperatorType._('LessThen');
  static const lessOrEquals = ConditionOperatorType._('LessOrEquals');

  final String value;

  const ConditionOperatorType._(this.value);

  static const values = [
    equals,
    notEquals,
    greaterThen,
    greaterOrEquals,
    lessThen,
    lessOrEquals
  ];

  static ConditionOperatorType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ConditionOperatorType._(value));

  @override
  bool operator ==(other) =>
      other is ConditionOperatorType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Indicates the field or attribute of a resource or data structure on which a
/// condition is being applied or evaluated.
///
/// @nodoc
class Field {
  /// Name of the field.
  final String name;

  /// (Optional) Indicates the type of aggregation or summary operation (such as
  /// Sum, Average, and so on) to be performed on a particular field or set of
  /// data.
  final FieldAggregationType? aggregation;

  Field({
    required this.name,
    this.aggregation,
  });

  Map<String, dynamic> toJson() {
    final name = this.name;
    final aggregation = this.aggregation;
    return {
      'name': name,
      if (aggregation != null) 'aggregation': aggregation.value,
    };
  }
}

/// @nodoc
class FieldAggregationType {
  static const min = FieldAggregationType._('Min');
  static const max = FieldAggregationType._('Max');
  static const sum = FieldAggregationType._('Sum');
  static const avg = FieldAggregationType._('Avg');
  static const count = FieldAggregationType._('Count');

  final String value;

  const FieldAggregationType._(this.value);

  static const values = [min, max, sum, avg, count];

  static FieldAggregationType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => FieldAggregationType._(value));

  @override
  bool operator ==(other) =>
      other is FieldAggregationType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Version of an application.
///
/// @nodoc
class AppVersionSummary {
  /// Version of an application.
  final String appVersion;

  /// Creation time of the application version.
  final DateTime? creationTime;

  /// Identifier of the application version.
  final int? identifier;

  /// Name of the application version.
  final String? versionName;

  AppVersionSummary({
    required this.appVersion,
    this.creationTime,
    this.identifier,
    this.versionName,
  });

  factory AppVersionSummary.fromJson(Map<String, dynamic> json) {
    return AppVersionSummary(
      appVersion: (json['appVersion'] as String?) ?? '',
      creationTime: timeStampFromJson(json['creationTime']),
      identifier: json['identifier'] as int?,
      versionName: json['versionName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final appVersion = this.appVersion;
    final creationTime = this.creationTime;
    final identifier = this.identifier;
    final versionName = this.versionName;
    return {
      'appVersion': appVersion,
      if (creationTime != null)
        'creationTime': unixTimestampToJson(creationTime),
      if (identifier != null) 'identifier': identifier,
      if (versionName != null) 'versionName': versionName,
    };
  }
}

/// Defines a resource mapping.
///
/// @nodoc
class ResourceMapping {
  /// Specifies the type of resource mapping.
  final ResourceMappingType mappingType;

  /// Identifier of the physical resource.
  final PhysicalResourceId physicalResourceId;

  /// Name of the application this resource is mapped to when the
  /// <code>mappingType</code> is <code>AppRegistryApp</code>.
  final String? appRegistryAppName;

  /// Name of the Amazon Elastic Kubernetes Service cluster and namespace that
  /// this resource is mapped to when the <code>mappingType</code> is
  /// <code>EKS</code>.
  /// <note>
  /// This parameter accepts values in "eks-cluster/namespace" format.
  /// </note>
  final String? eksSourceName;

  /// Name of the CloudFormation stack this resource is mapped to when the
  /// <code>mappingType</code> is <code>CfnStack</code>.
  final String? logicalStackName;

  /// Name of the Resource Groups that this resource is mapped to when the
  /// <code>mappingType</code> is <code>ResourceGroup</code>.
  final String? resourceGroupName;

  /// Name of the resource that this resource is mapped to when the
  /// <code>mappingType</code> is <code>Resource</code>.
  final String? resourceName;

  /// Name of the Terraform source that this resource is mapped to when the
  /// <code>mappingType</code> is <code>Terraform</code>.
  final String? terraformSourceName;

  ResourceMapping({
    required this.mappingType,
    required this.physicalResourceId,
    this.appRegistryAppName,
    this.eksSourceName,
    this.logicalStackName,
    this.resourceGroupName,
    this.resourceName,
    this.terraformSourceName,
  });

  factory ResourceMapping.fromJson(Map<String, dynamic> json) {
    return ResourceMapping(
      mappingType: ResourceMappingType.fromString(
          (json['mappingType'] as String?) ?? ''),
      physicalResourceId: PhysicalResourceId.fromJson(
          (json['physicalResourceId'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      appRegistryAppName: json['appRegistryAppName'] as String?,
      eksSourceName: json['eksSourceName'] as String?,
      logicalStackName: json['logicalStackName'] as String?,
      resourceGroupName: json['resourceGroupName'] as String?,
      resourceName: json['resourceName'] as String?,
      terraformSourceName: json['terraformSourceName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final mappingType = this.mappingType;
    final physicalResourceId = this.physicalResourceId;
    final appRegistryAppName = this.appRegistryAppName;
    final eksSourceName = this.eksSourceName;
    final logicalStackName = this.logicalStackName;
    final resourceGroupName = this.resourceGroupName;
    final resourceName = this.resourceName;
    final terraformSourceName = this.terraformSourceName;
    return {
      'mappingType': mappingType.value,
      'physicalResourceId': physicalResourceId,
      if (appRegistryAppName != null) 'appRegistryAppName': appRegistryAppName,
      if (eksSourceName != null) 'eksSourceName': eksSourceName,
      if (logicalStackName != null) 'logicalStackName': logicalStackName,
      if (resourceGroupName != null) 'resourceGroupName': resourceGroupName,
      if (resourceName != null) 'resourceName': resourceName,
      if (terraformSourceName != null)
        'terraformSourceName': terraformSourceName,
    };
  }
}

/// @nodoc
class ResourceMappingType {
  static const cfnStack = ResourceMappingType._('CfnStack');
  static const resource = ResourceMappingType._('Resource');
  static const appRegistryApp = ResourceMappingType._('AppRegistryApp');
  static const resourceGroup = ResourceMappingType._('ResourceGroup');
  static const terraform = ResourceMappingType._('Terraform');
  static const eks = ResourceMappingType._('EKS');

  final String value;

  const ResourceMappingType._(this.value);

  static const values = [
    cfnStack,
    resource,
    appRegistryApp,
    resourceGroup,
    terraform,
    eks
  ];

  static ResourceMappingType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResourceMappingType._(value));

  @override
  bool operator ==(other) =>
      other is ResourceMappingType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Defines an application summary.
///
/// @nodoc
class AppSummary {
  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String appArn;

  /// Date and time when the app was created.
  final DateTime creationTime;

  /// The name of the application.
  final String name;

  /// Assessment execution schedule with 'Daily' or 'Disabled' values.
  final AppAssessmentScheduleType? assessmentSchedule;

  /// Amazon Resource Name (ARN) of Resource Groups group that is integrated with
  /// an AppRegistry application. For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String? awsApplicationArn;

  /// The current status of compliance for the resiliency policy.
  final AppComplianceStatusType? complianceStatus;

  /// The optional description for an app.
  final String? description;

  /// Indicates if compliance drifts (deviations) were detected while running an
  /// assessment for your application.
  final AppDriftStatusType? driftStatus;

  /// Date and time of the most recent compliance evaluation.
  final DateTime? lastAppComplianceEvaluationTime;

  /// The current resiliency score for the application.
  final double? resiliencyScore;

  /// Recovery Point Objective (RPO) in seconds.
  final int? rpoInSecs;

  /// Recovery Time Objective (RTO) in seconds.
  final int? rtoInSecs;

  /// Status of the application.
  final AppStatusType? status;

  AppSummary({
    required this.appArn,
    required this.creationTime,
    required this.name,
    this.assessmentSchedule,
    this.awsApplicationArn,
    this.complianceStatus,
    this.description,
    this.driftStatus,
    this.lastAppComplianceEvaluationTime,
    this.resiliencyScore,
    this.rpoInSecs,
    this.rtoInSecs,
    this.status,
  });

  factory AppSummary.fromJson(Map<String, dynamic> json) {
    return AppSummary(
      appArn: (json['appArn'] as String?) ?? '',
      creationTime: nonNullableTimeStampFromJson(json['creationTime'] ?? 0),
      name: (json['name'] as String?) ?? '',
      assessmentSchedule: (json['assessmentSchedule'] as String?)
          ?.let(AppAssessmentScheduleType.fromString),
      awsApplicationArn: json['awsApplicationArn'] as String?,
      complianceStatus: (json['complianceStatus'] as String?)
          ?.let(AppComplianceStatusType.fromString),
      description: json['description'] as String?,
      driftStatus:
          (json['driftStatus'] as String?)?.let(AppDriftStatusType.fromString),
      lastAppComplianceEvaluationTime:
          timeStampFromJson(json['lastAppComplianceEvaluationTime']),
      resiliencyScore: _s.parseJsonDouble(json['resiliencyScore']),
      rpoInSecs: json['rpoInSecs'] as int?,
      rtoInSecs: json['rtoInSecs'] as int?,
      status: (json['status'] as String?)?.let(AppStatusType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final creationTime = this.creationTime;
    final name = this.name;
    final assessmentSchedule = this.assessmentSchedule;
    final awsApplicationArn = this.awsApplicationArn;
    final complianceStatus = this.complianceStatus;
    final description = this.description;
    final driftStatus = this.driftStatus;
    final lastAppComplianceEvaluationTime =
        this.lastAppComplianceEvaluationTime;
    final resiliencyScore = this.resiliencyScore;
    final rpoInSecs = this.rpoInSecs;
    final rtoInSecs = this.rtoInSecs;
    final status = this.status;
    return {
      'appArn': appArn,
      'creationTime': unixTimestampToJson(creationTime),
      'name': name,
      if (assessmentSchedule != null)
        'assessmentSchedule': assessmentSchedule.value,
      if (awsApplicationArn != null) 'awsApplicationArn': awsApplicationArn,
      if (complianceStatus != null) 'complianceStatus': complianceStatus.value,
      if (description != null) 'description': description,
      if (driftStatus != null) 'driftStatus': driftStatus.value,
      if (lastAppComplianceEvaluationTime != null)
        'lastAppComplianceEvaluationTime':
            unixTimestampToJson(lastAppComplianceEvaluationTime),
      if (resiliencyScore != null)
        'resiliencyScore': _s.encodeJsonDouble(resiliencyScore),
      if (rpoInSecs != null) 'rpoInSecs': rpoInSecs,
      if (rtoInSecs != null) 'rtoInSecs': rtoInSecs,
      if (status != null) 'status': status.value,
    };
  }
}

/// The list of Resilience Hub application input sources.
///
/// @nodoc
class AppInputSource {
  /// The resource type of the input source.
  final ResourceMappingType importType;

  /// The namespace on your Amazon Elastic Kubernetes Service cluster.
  final EksSourceClusterNamespace? eksSourceClusterNamespace;

  /// The number of resources.
  final int? resourceCount;

  /// The Amazon Resource Name (ARN) of the input source. For more information
  /// about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String? sourceArn;

  /// The name of the input source.
  final String? sourceName;

  /// The name of the Terraform s3 state ﬁle.
  final TerraformSource? terraformSource;

  AppInputSource({
    required this.importType,
    this.eksSourceClusterNamespace,
    this.resourceCount,
    this.sourceArn,
    this.sourceName,
    this.terraformSource,
  });

  factory AppInputSource.fromJson(Map<String, dynamic> json) {
    return AppInputSource(
      importType:
          ResourceMappingType.fromString((json['importType'] as String?) ?? ''),
      eksSourceClusterNamespace: json['eksSourceClusterNamespace'] != null
          ? EksSourceClusterNamespace.fromJson(
              json['eksSourceClusterNamespace'] as Map<String, dynamic>)
          : null,
      resourceCount: json['resourceCount'] as int?,
      sourceArn: json['sourceArn'] as String?,
      sourceName: json['sourceName'] as String?,
      terraformSource: json['terraformSource'] != null
          ? TerraformSource.fromJson(
              json['terraformSource'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final importType = this.importType;
    final eksSourceClusterNamespace = this.eksSourceClusterNamespace;
    final resourceCount = this.resourceCount;
    final sourceArn = this.sourceArn;
    final sourceName = this.sourceName;
    final terraformSource = this.terraformSource;
    return {
      'importType': importType.value,
      if (eksSourceClusterNamespace != null)
        'eksSourceClusterNamespace': eksSourceClusterNamespace,
      if (resourceCount != null) 'resourceCount': resourceCount,
      if (sourceArn != null) 'sourceArn': sourceArn,
      if (sourceName != null) 'sourceName': sourceName,
      if (terraformSource != null) 'terraformSource': terraformSource,
    };
  }
}

/// The Terraform s3 state file you need to import.
///
/// @nodoc
class TerraformSource {
  /// The URL of the Terraform s3 state file you need to import.
  final String s3StateFileUrl;

  TerraformSource({
    required this.s3StateFileUrl,
  });

  factory TerraformSource.fromJson(Map<String, dynamic> json) {
    return TerraformSource(
      s3StateFileUrl: (json['s3StateFileUrl'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final s3StateFileUrl = this.s3StateFileUrl;
    return {
      's3StateFileUrl': s3StateFileUrl,
    };
  }
}

/// The input source of the namespace that is located on your Amazon Elastic
/// Kubernetes Service cluster.
///
/// @nodoc
class EksSourceClusterNamespace {
  /// Amazon Resource Name (ARN) of the Amazon Elastic Kubernetes Service cluster.
  /// The format for this ARN is:
  /// arn:<code>aws</code>:eks:<code>region</code>:<code>account-id</code>:cluster/<code>cluster-name</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String eksClusterArn;

  /// Name of the namespace that is located on your Amazon Elastic Kubernetes
  /// Service cluster.
  final String namespace;

  EksSourceClusterNamespace({
    required this.eksClusterArn,
    required this.namespace,
  });

  factory EksSourceClusterNamespace.fromJson(Map<String, dynamic> json) {
    return EksSourceClusterNamespace(
      eksClusterArn: (json['eksClusterArn'] as String?) ?? '',
      namespace: (json['namespace'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final eksClusterArn = this.eksClusterArn;
    final namespace = this.namespace;
    return {
      'eksClusterArn': eksClusterArn,
      'namespace': namespace,
    };
  }
}

/// Defines recommendations for an Resilience Hub Application Component,
/// returned as an object. This object contains component names, configuration
/// recommendations, and recommendation statuses.
///
/// @nodoc
class ComponentRecommendation {
  /// Name of the Application Component.
  final String appComponentName;

  /// List of recommendations.
  final List<ConfigRecommendation> configRecommendations;

  /// Status of the recommendation.
  final RecommendationComplianceStatus recommendationStatus;

  ComponentRecommendation({
    required this.appComponentName,
    required this.configRecommendations,
    required this.recommendationStatus,
  });

  factory ComponentRecommendation.fromJson(Map<String, dynamic> json) {
    return ComponentRecommendation(
      appComponentName: (json['appComponentName'] as String?) ?? '',
      configRecommendations: ((json['configRecommendations'] as List?) ??
              const [])
          .nonNulls
          .map((e) => ConfigRecommendation.fromJson(e as Map<String, dynamic>))
          .toList(),
      recommendationStatus: RecommendationComplianceStatus.fromString(
          (json['recommendationStatus'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final appComponentName = this.appComponentName;
    final configRecommendations = this.configRecommendations;
    final recommendationStatus = this.recommendationStatus;
    return {
      'appComponentName': appComponentName,
      'configRecommendations': configRecommendations,
      'recommendationStatus': recommendationStatus.value,
    };
  }
}

/// @nodoc
class RecommendationComplianceStatus {
  static const breachedUnattainable =
      RecommendationComplianceStatus._('BreachedUnattainable');
  static const breachedCanMeet =
      RecommendationComplianceStatus._('BreachedCanMeet');
  static const metCanImprove =
      RecommendationComplianceStatus._('MetCanImprove');
  static const missingPolicy =
      RecommendationComplianceStatus._('MissingPolicy');

  final String value;

  const RecommendationComplianceStatus._(this.value);

  static const values = [
    breachedUnattainable,
    breachedCanMeet,
    metCanImprove,
    missingPolicy
  ];

  static RecommendationComplianceStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => RecommendationComplianceStatus._(value));

  @override
  bool operator ==(other) =>
      other is RecommendationComplianceStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Defines a recommendation configuration.
///
/// @nodoc
class ConfigRecommendation {
  /// The name of the recommendation configuration.
  final String name;

  /// The type of optimization.
  final ConfigRecommendationOptimizationType optimizationType;

  /// Reference identifier for the recommendation configuration.
  final String referenceId;

  /// Name of the Application Component.
  final String? appComponentName;

  /// The current compliance against the resiliency policy before applying the
  /// configuration change.
  final Map<DisruptionType, DisruptionCompliance>? compliance;

  /// The cost for the application.
  final Cost? cost;

  /// The optional description for an app.
  final String? description;

  /// The architecture type.
  final HaArchitecture? haArchitecture;

  /// The expected compliance against the resiliency policy after applying the
  /// configuration change.
  final Map<DisruptionType, RecommendationDisruptionCompliance>?
      recommendationCompliance;

  /// List of the suggested configuration changes.
  final List<String>? suggestedChanges;

  ConfigRecommendation({
    required this.name,
    required this.optimizationType,
    required this.referenceId,
    this.appComponentName,
    this.compliance,
    this.cost,
    this.description,
    this.haArchitecture,
    this.recommendationCompliance,
    this.suggestedChanges,
  });

  factory ConfigRecommendation.fromJson(Map<String, dynamic> json) {
    return ConfigRecommendation(
      name: (json['name'] as String?) ?? '',
      optimizationType: ConfigRecommendationOptimizationType.fromString(
          (json['optimizationType'] as String?) ?? ''),
      referenceId: (json['referenceId'] as String?) ?? '',
      appComponentName: json['appComponentName'] as String?,
      compliance: (json['compliance'] as Map<String, dynamic>?)?.map((k, e) =>
          MapEntry(DisruptionType.fromString(k),
              DisruptionCompliance.fromJson(e as Map<String, dynamic>))),
      cost: json['cost'] != null
          ? Cost.fromJson(json['cost'] as Map<String, dynamic>)
          : null,
      description: json['description'] as String?,
      haArchitecture:
          (json['haArchitecture'] as String?)?.let(HaArchitecture.fromString),
      recommendationCompliance:
          (json['recommendationCompliance'] as Map<String, dynamic>?)?.map(
              (k, e) => MapEntry(
                  DisruptionType.fromString(k),
                  RecommendationDisruptionCompliance.fromJson(
                      e as Map<String, dynamic>))),
      suggestedChanges: (json['suggestedChanges'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final optimizationType = this.optimizationType;
    final referenceId = this.referenceId;
    final appComponentName = this.appComponentName;
    final compliance = this.compliance;
    final cost = this.cost;
    final description = this.description;
    final haArchitecture = this.haArchitecture;
    final recommendationCompliance = this.recommendationCompliance;
    final suggestedChanges = this.suggestedChanges;
    return {
      'name': name,
      'optimizationType': optimizationType.value,
      'referenceId': referenceId,
      if (appComponentName != null) 'appComponentName': appComponentName,
      if (compliance != null)
        'compliance': compliance.map((k, e) => MapEntry(k.value, e)),
      if (cost != null) 'cost': cost,
      if (description != null) 'description': description,
      if (haArchitecture != null) 'haArchitecture': haArchitecture.value,
      if (recommendationCompliance != null)
        'recommendationCompliance':
            recommendationCompliance.map((k, e) => MapEntry(k.value, e)),
      if (suggestedChanges != null) 'suggestedChanges': suggestedChanges,
    };
  }
}

/// @nodoc
class ConfigRecommendationOptimizationType {
  static const leastCost = ConfigRecommendationOptimizationType._('LeastCost');
  static const leastChange =
      ConfigRecommendationOptimizationType._('LeastChange');
  static const bestAZRecovery =
      ConfigRecommendationOptimizationType._('BestAZRecovery');
  static const leastErrors =
      ConfigRecommendationOptimizationType._('LeastErrors');
  static const bestAttainable =
      ConfigRecommendationOptimizationType._('BestAttainable');
  static const bestRegionRecovery =
      ConfigRecommendationOptimizationType._('BestRegionRecovery');

  final String value;

  const ConfigRecommendationOptimizationType._(this.value);

  static const values = [
    leastCost,
    leastChange,
    bestAZRecovery,
    leastErrors,
    bestAttainable,
    bestRegionRecovery
  ];

  static ConfigRecommendationOptimizationType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ConfigRecommendationOptimizationType._(value));

  @override
  bool operator ==(other) =>
      other is ConfigRecommendationOptimizationType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class HaArchitecture {
  static const multiSite = HaArchitecture._('MultiSite');
  static const warmStandby = HaArchitecture._('WarmStandby');
  static const pilotLight = HaArchitecture._('PilotLight');
  static const backupAndRestore = HaArchitecture._('BackupAndRestore');
  static const noRecoveryPlan = HaArchitecture._('NoRecoveryPlan');

  final String value;

  const HaArchitecture._(this.value);

  static const values = [
    multiSite,
    warmStandby,
    pilotLight,
    backupAndRestore,
    noRecoveryPlan
  ];

  static HaArchitecture fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => HaArchitecture._(value));

  @override
  bool operator ==(other) => other is HaArchitecture && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Defines a disruption compliance recommendation.
///
/// @nodoc
class RecommendationDisruptionCompliance {
  /// The expected compliance status after applying the recommended configuration
  /// change.
  final ComplianceStatus expectedComplianceStatus;

  /// The expected Recovery Point Objective (RPO) description after applying the
  /// recommended configuration change.
  final String? expectedRpoDescription;

  /// The expected RPO after applying the recommended configuration change.
  final int? expectedRpoInSecs;

  /// The expected Recovery Time Objective (RTO) description after applying the
  /// recommended configuration change.
  final String? expectedRtoDescription;

  /// The expected RTO after applying the recommended configuration change.
  final int? expectedRtoInSecs;

  RecommendationDisruptionCompliance({
    required this.expectedComplianceStatus,
    this.expectedRpoDescription,
    this.expectedRpoInSecs,
    this.expectedRtoDescription,
    this.expectedRtoInSecs,
  });

  factory RecommendationDisruptionCompliance.fromJson(
      Map<String, dynamic> json) {
    return RecommendationDisruptionCompliance(
      expectedComplianceStatus: ComplianceStatus.fromString(
          (json['expectedComplianceStatus'] as String?) ?? ''),
      expectedRpoDescription: json['expectedRpoDescription'] as String?,
      expectedRpoInSecs: json['expectedRpoInSecs'] as int?,
      expectedRtoDescription: json['expectedRtoDescription'] as String?,
      expectedRtoInSecs: json['expectedRtoInSecs'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final expectedComplianceStatus = this.expectedComplianceStatus;
    final expectedRpoDescription = this.expectedRpoDescription;
    final expectedRpoInSecs = this.expectedRpoInSecs;
    final expectedRtoDescription = this.expectedRtoDescription;
    final expectedRtoInSecs = this.expectedRtoInSecs;
    return {
      'expectedComplianceStatus': expectedComplianceStatus.value,
      if (expectedRpoDescription != null)
        'expectedRpoDescription': expectedRpoDescription,
      if (expectedRpoInSecs != null) 'expectedRpoInSecs': expectedRpoInSecs,
      if (expectedRtoDescription != null)
        'expectedRtoDescription': expectedRtoDescription,
      if (expectedRtoInSecs != null) 'expectedRtoInSecs': expectedRtoInSecs,
    };
  }
}

/// Defines the compliance of an Application Component against the resiliency
/// policy.
///
/// @nodoc
class AppComponentCompliance {
  /// Name of the Application Component.
  final String? appComponentName;

  /// The compliance of the Application Component against the resiliency policy.
  final Map<DisruptionType, DisruptionCompliance>? compliance;

  /// The cost for the application.
  final Cost? cost;

  /// The compliance message.
  final String? message;

  /// The current resiliency score for the application.
  final ResiliencyScore? resiliencyScore;

  /// Status of the action.
  final ComplianceStatus? status;

  AppComponentCompliance({
    this.appComponentName,
    this.compliance,
    this.cost,
    this.message,
    this.resiliencyScore,
    this.status,
  });

  factory AppComponentCompliance.fromJson(Map<String, dynamic> json) {
    return AppComponentCompliance(
      appComponentName: json['appComponentName'] as String?,
      compliance: (json['compliance'] as Map<String, dynamic>?)?.map((k, e) =>
          MapEntry(DisruptionType.fromString(k),
              DisruptionCompliance.fromJson(e as Map<String, dynamic>))),
      cost: json['cost'] != null
          ? Cost.fromJson(json['cost'] as Map<String, dynamic>)
          : null,
      message: json['message'] as String?,
      resiliencyScore: json['resiliencyScore'] != null
          ? ResiliencyScore.fromJson(
              json['resiliencyScore'] as Map<String, dynamic>)
          : null,
      status: (json['status'] as String?)?.let(ComplianceStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final appComponentName = this.appComponentName;
    final compliance = this.compliance;
    final cost = this.cost;
    final message = this.message;
    final resiliencyScore = this.resiliencyScore;
    final status = this.status;
    return {
      if (appComponentName != null) 'appComponentName': appComponentName,
      if (compliance != null)
        'compliance': compliance.map((k, e) => MapEntry(k.value, e)),
      if (cost != null) 'cost': cost,
      if (message != null) 'message': message,
      if (resiliencyScore != null) 'resiliencyScore': resiliencyScore,
      if (status != null) 'status': status.value,
    };
  }
}

/// Defines an application assessment summary.
///
/// @nodoc
class AppAssessmentSummary {
  /// Amazon Resource Name (ARN) of the assessment. The format for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app-assessment/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String assessmentArn;

  /// Current status of the assessment for the resiliency policy.
  final AssessmentStatus assessmentStatus;

  /// Amazon Resource Name (ARN) of the Resilience Hub application. The format for
  /// this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String? appArn;

  /// Version of an application.
  final String? appVersion;

  /// Name of the assessment.
  final String? assessmentName;

  /// Current status of compliance for the resiliency policy.
  final ComplianceStatus? complianceStatus;

  /// Cost for an application.
  final Cost? cost;

  /// Indicates if compliance drifts (deviations) were detected while running an
  /// assessment for your application.
  final DriftStatus? driftStatus;

  /// End time for the action.
  final DateTime? endTime;

  /// Entity that invoked the assessment.
  final AssessmentInvoker? invoker;

  /// Message from the assessment run.
  final String? message;

  /// Current resiliency score for the application.
  final double? resiliencyScore;

  /// Starting time for the action.
  final DateTime? startTime;

  /// Name of an application version.
  final String? versionName;

  AppAssessmentSummary({
    required this.assessmentArn,
    required this.assessmentStatus,
    this.appArn,
    this.appVersion,
    this.assessmentName,
    this.complianceStatus,
    this.cost,
    this.driftStatus,
    this.endTime,
    this.invoker,
    this.message,
    this.resiliencyScore,
    this.startTime,
    this.versionName,
  });

  factory AppAssessmentSummary.fromJson(Map<String, dynamic> json) {
    return AppAssessmentSummary(
      assessmentArn: (json['assessmentArn'] as String?) ?? '',
      assessmentStatus: AssessmentStatus.fromString(
          (json['assessmentStatus'] as String?) ?? ''),
      appArn: json['appArn'] as String?,
      appVersion: json['appVersion'] as String?,
      assessmentName: json['assessmentName'] as String?,
      complianceStatus: (json['complianceStatus'] as String?)
          ?.let(ComplianceStatus.fromString),
      cost: json['cost'] != null
          ? Cost.fromJson(json['cost'] as Map<String, dynamic>)
          : null,
      driftStatus:
          (json['driftStatus'] as String?)?.let(DriftStatus.fromString),
      endTime: timeStampFromJson(json['endTime']),
      invoker: (json['invoker'] as String?)?.let(AssessmentInvoker.fromString),
      message: json['message'] as String?,
      resiliencyScore: _s.parseJsonDouble(json['resiliencyScore']),
      startTime: timeStampFromJson(json['startTime']),
      versionName: json['versionName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assessmentArn = this.assessmentArn;
    final assessmentStatus = this.assessmentStatus;
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    final assessmentName = this.assessmentName;
    final complianceStatus = this.complianceStatus;
    final cost = this.cost;
    final driftStatus = this.driftStatus;
    final endTime = this.endTime;
    final invoker = this.invoker;
    final message = this.message;
    final resiliencyScore = this.resiliencyScore;
    final startTime = this.startTime;
    final versionName = this.versionName;
    return {
      'assessmentArn': assessmentArn,
      'assessmentStatus': assessmentStatus.value,
      if (appArn != null) 'appArn': appArn,
      if (appVersion != null) 'appVersion': appVersion,
      if (assessmentName != null) 'assessmentName': assessmentName,
      if (complianceStatus != null) 'complianceStatus': complianceStatus.value,
      if (cost != null) 'cost': cost,
      if (driftStatus != null) 'driftStatus': driftStatus.value,
      if (endTime != null) 'endTime': unixTimestampToJson(endTime),
      if (invoker != null) 'invoker': invoker.value,
      if (message != null) 'message': message,
      if (resiliencyScore != null)
        'resiliencyScore': _s.encodeJsonDouble(resiliencyScore),
      if (startTime != null) 'startTime': unixTimestampToJson(startTime),
      if (versionName != null) 'versionName': versionName,
    };
  }
}

/// Indicates the resources that have drifted in the current application
/// version.
///
/// @nodoc
class ResourceDrift {
  /// Amazon Resource Name (ARN) of the application whose resources have drifted.
  /// The format for this ARN is:
  /// arn:<code>partition</code>:resiliencehub:<code>region</code>:<code>account</code>:app-assessment/<code>app-id</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String? appArn;

  /// Version of the application whose resources have drifted.
  final String? appVersion;

  /// Indicates if the resource was added or removed.
  final DifferenceType? diffType;

  /// Reference identifier of the resource drift.
  final String? referenceId;

  /// Identifier of the drifted resource.
  final ResourceIdentifier? resourceIdentifier;

  ResourceDrift({
    this.appArn,
    this.appVersion,
    this.diffType,
    this.referenceId,
    this.resourceIdentifier,
  });

  factory ResourceDrift.fromJson(Map<String, dynamic> json) {
    return ResourceDrift(
      appArn: json['appArn'] as String?,
      appVersion: json['appVersion'] as String?,
      diffType: (json['diffType'] as String?)?.let(DifferenceType.fromString),
      referenceId: json['referenceId'] as String?,
      resourceIdentifier: json['resourceIdentifier'] != null
          ? ResourceIdentifier.fromJson(
              json['resourceIdentifier'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final appArn = this.appArn;
    final appVersion = this.appVersion;
    final diffType = this.diffType;
    final referenceId = this.referenceId;
    final resourceIdentifier = this.resourceIdentifier;
    return {
      if (appArn != null) 'appArn': appArn,
      if (appVersion != null) 'appVersion': appVersion,
      if (diffType != null) 'diffType': diffType.value,
      if (referenceId != null) 'referenceId': referenceId,
      if (resourceIdentifier != null) 'resourceIdentifier': resourceIdentifier,
    };
  }
}

/// Defines a resource identifier for the drifted resource.
///
/// @nodoc
class ResourceIdentifier {
  /// Logical identifier of the drifted resource.
  final LogicalResourceId? logicalResourceId;

  /// Type of the drifted resource.
  final String? resourceType;

  ResourceIdentifier({
    this.logicalResourceId,
    this.resourceType,
  });

  factory ResourceIdentifier.fromJson(Map<String, dynamic> json) {
    return ResourceIdentifier(
      logicalResourceId: json['logicalResourceId'] != null
          ? LogicalResourceId.fromJson(
              json['logicalResourceId'] as Map<String, dynamic>)
          : null,
      resourceType: json['resourceType'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final logicalResourceId = this.logicalResourceId;
    final resourceType = this.resourceType;
    return {
      if (logicalResourceId != null) 'logicalResourceId': logicalResourceId,
      if (resourceType != null) 'resourceType': resourceType,
    };
  }
}

/// @nodoc
class DifferenceType {
  static const notEqual = DifferenceType._('NotEqual');
  static const added = DifferenceType._('Added');
  static const removed = DifferenceType._('Removed');

  final String value;

  const DifferenceType._(this.value);

  static const values = [notEqual, added, removed];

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

/// Indicates the compliance drifts (recovery time objective (RTO) and recovery
/// point objective (RPO)) that were detected for an assessed entity.
///
/// @nodoc
class ComplianceDrift {
  /// Assessment identifier that is associated with this drift item.
  final String? actualReferenceId;

  /// Actual compliance value of the entity.
  final Map<DisruptionType, DisruptionCompliance>? actualValue;

  /// Identifier of your application.
  final String? appId;

  /// Published version of your application on which drift was detected.
  final String? appVersion;

  /// Difference type between actual and expected recovery point objective (RPO)
  /// and recovery time objective (RTO) values. Currently, Resilience Hub supports
  /// only <code>NotEqual</code> difference type.
  final DifferenceType? diffType;

  /// The type of drift detected. Currently, Resilience Hub supports only
  /// <b>ApplicationCompliance</b> drift type.
  final DriftType? driftType;

  /// Identifier of an entity in which drift was detected. For compliance drift,
  /// the entity ID can be either application ID or the AppComponent ID.
  final String? entityId;

  /// The type of entity in which drift was detected. For compliance drifts,
  /// Resilience Hub supports <code>AWS::ResilienceHub::AppComponent</code> and
  /// <code>AWS::ResilienceHub::Application</code>.
  final String? entityType;

  /// Assessment identifier of a previous assessment of the same application
  /// version. Resilience Hub uses the previous assessment (associated with the
  /// reference identifier) to compare the compliance with the current assessment
  /// to identify drifts.
  final String? expectedReferenceId;

  /// The expected compliance value of an entity.
  final Map<DisruptionType, DisruptionCompliance>? expectedValue;

  ComplianceDrift({
    this.actualReferenceId,
    this.actualValue,
    this.appId,
    this.appVersion,
    this.diffType,
    this.driftType,
    this.entityId,
    this.entityType,
    this.expectedReferenceId,
    this.expectedValue,
  });

  factory ComplianceDrift.fromJson(Map<String, dynamic> json) {
    return ComplianceDrift(
      actualReferenceId: json['actualReferenceId'] as String?,
      actualValue: (json['actualValue'] as Map<String, dynamic>?)?.map((k, e) =>
          MapEntry(DisruptionType.fromString(k),
              DisruptionCompliance.fromJson(e as Map<String, dynamic>))),
      appId: json['appId'] as String?,
      appVersion: json['appVersion'] as String?,
      diffType: (json['diffType'] as String?)?.let(DifferenceType.fromString),
      driftType: (json['driftType'] as String?)?.let(DriftType.fromString),
      entityId: json['entityId'] as String?,
      entityType: json['entityType'] as String?,
      expectedReferenceId: json['expectedReferenceId'] as String?,
      expectedValue: (json['expectedValue'] as Map<String, dynamic>?)?.map(
          (k, e) => MapEntry(DisruptionType.fromString(k),
              DisruptionCompliance.fromJson(e as Map<String, dynamic>))),
    );
  }

  Map<String, dynamic> toJson() {
    final actualReferenceId = this.actualReferenceId;
    final actualValue = this.actualValue;
    final appId = this.appId;
    final appVersion = this.appVersion;
    final diffType = this.diffType;
    final driftType = this.driftType;
    final entityId = this.entityId;
    final entityType = this.entityType;
    final expectedReferenceId = this.expectedReferenceId;
    final expectedValue = this.expectedValue;
    return {
      if (actualReferenceId != null) 'actualReferenceId': actualReferenceId,
      if (actualValue != null)
        'actualValue': actualValue.map((k, e) => MapEntry(k.value, e)),
      if (appId != null) 'appId': appId,
      if (appVersion != null) 'appVersion': appVersion,
      if (diffType != null) 'diffType': diffType.value,
      if (driftType != null) 'driftType': driftType.value,
      if (entityId != null) 'entityId': entityId,
      if (entityType != null) 'entityType': entityType,
      if (expectedReferenceId != null)
        'expectedReferenceId': expectedReferenceId,
      if (expectedValue != null)
        'expectedValue': expectedValue.map((k, e) => MapEntry(k.value, e)),
    };
  }
}

/// @nodoc
class DriftType {
  static const applicationCompliance = DriftType._('ApplicationCompliance');
  static const appComponentResiliencyComplianceStatus =
      DriftType._('AppComponentResiliencyComplianceStatus');

  final String value;

  const DriftType._(this.value);

  static const values = [
    applicationCompliance,
    appComponentResiliencyComplianceStatus
  ];

  static DriftType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => DriftType._(value));

  @override
  bool operator ==(other) => other is DriftType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Defines a recommendation for a CloudWatch alarm.
///
/// @nodoc
class AlarmRecommendation {
  /// Name of the alarm recommendation.
  final String name;

  /// Identifier of the alarm recommendation.
  final String recommendationId;

  /// Reference identifier of the alarm recommendation.
  final String referenceId;

  /// Type of alarm recommendation.
  final AlarmType type;

  /// Application Component name for the CloudWatch alarm recommendation. This
  /// name is saved as the first item in the <code>appComponentNames</code> list.
  final String? appComponentName;

  /// List of Application Component names for the CloudWatch alarm recommendation.
  final List<String>? appComponentNames;

  /// Description of the alarm recommendation.
  final String? description;

  /// List of CloudWatch alarm recommendations.
  final List<RecommendationItem>? items;

  /// The prerequisite for the alarm recommendation.
  final String? prerequisite;

  /// Status of the recommended Amazon CloudWatch alarm.
  final RecommendationStatus? recommendationStatus;

  AlarmRecommendation({
    required this.name,
    required this.recommendationId,
    required this.referenceId,
    required this.type,
    this.appComponentName,
    this.appComponentNames,
    this.description,
    this.items,
    this.prerequisite,
    this.recommendationStatus,
  });

  factory AlarmRecommendation.fromJson(Map<String, dynamic> json) {
    return AlarmRecommendation(
      name: (json['name'] as String?) ?? '',
      recommendationId: (json['recommendationId'] as String?) ?? '',
      referenceId: (json['referenceId'] as String?) ?? '',
      type: AlarmType.fromString((json['type'] as String?) ?? ''),
      appComponentName: json['appComponentName'] as String?,
      appComponentNames: (json['appComponentNames'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      description: json['description'] as String?,
      items: (json['items'] as List?)
          ?.nonNulls
          .map((e) => RecommendationItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      prerequisite: json['prerequisite'] as String?,
      recommendationStatus: (json['recommendationStatus'] as String?)
          ?.let(RecommendationStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final recommendationId = this.recommendationId;
    final referenceId = this.referenceId;
    final type = this.type;
    final appComponentName = this.appComponentName;
    final appComponentNames = this.appComponentNames;
    final description = this.description;
    final items = this.items;
    final prerequisite = this.prerequisite;
    final recommendationStatus = this.recommendationStatus;
    return {
      'name': name,
      'recommendationId': recommendationId,
      'referenceId': referenceId,
      'type': type.value,
      if (appComponentName != null) 'appComponentName': appComponentName,
      if (appComponentNames != null) 'appComponentNames': appComponentNames,
      if (description != null) 'description': description,
      if (items != null) 'items': items,
      if (prerequisite != null) 'prerequisite': prerequisite,
      if (recommendationStatus != null)
        'recommendationStatus': recommendationStatus.value,
    };
  }
}

/// @nodoc
class AlarmType {
  static const metric = AlarmType._('Metric');
  static const composite = AlarmType._('Composite');
  static const canary = AlarmType._('Canary');
  static const logs = AlarmType._('Logs');
  static const event = AlarmType._('Event');

  final String value;

  const AlarmType._(this.value);

  static const values = [metric, composite, canary, logs, event];

  static AlarmType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => AlarmType._(value));

  @override
  bool operator ==(other) => other is AlarmType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ResourceImportStatusType {
  static const pending = ResourceImportStatusType._('Pending');
  static const inProgress = ResourceImportStatusType._('InProgress');
  static const failed = ResourceImportStatusType._('Failed');
  static const success = ResourceImportStatusType._('Success');

  final String value;

  const ResourceImportStatusType._(this.value);

  static const values = [pending, inProgress, failed, success];

  static ResourceImportStatusType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResourceImportStatusType._(value));

  @override
  bool operator ==(other) =>
      other is ResourceImportStatusType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The input source of the Amazon Elastic Kubernetes Service cluster.
///
/// @nodoc
class EksSource {
  /// Amazon Resource Name (ARN) of the Amazon Elastic Kubernetes Service cluster.
  /// The format for this ARN is:
  /// arn:<code>aws</code>:eks:<code>region</code>:<code>account-id</code>:cluster/<code>cluster-name</code>.
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i> guide.
  final String eksClusterArn;

  /// The list of namespaces located on your Amazon Elastic Kubernetes Service
  /// cluster.
  final List<String> namespaces;

  EksSource({
    required this.eksClusterArn,
    required this.namespaces,
  });

  factory EksSource.fromJson(Map<String, dynamic> json) {
    return EksSource(
      eksClusterArn: (json['eksClusterArn'] as String?) ?? '',
      namespaces: ((json['namespaces'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final eksClusterArn = this.eksClusterArn;
    final namespaces = this.namespaces;
    return {
      'eksClusterArn': eksClusterArn,
      'namespaces': namespaces,
    };
  }
}

/// @nodoc
class ResourceImportStrategyType {
  static const addOnly = ResourceImportStrategyType._('AddOnly');
  static const replaceAll = ResourceImportStrategyType._('ReplaceAll');

  final String value;

  const ResourceImportStrategyType._(this.value);

  static const values = [addOnly, replaceAll];

  static ResourceImportStrategyType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResourceImportStrategyType._(value));

  @override
  bool operator ==(other) =>
      other is ResourceImportStrategyType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Indicates the error that was encountered while importing a resource.
///
/// @nodoc
class ErrorDetail {
  /// Provides additional information about the error.
  final String? errorMessage;

  ErrorDetail({
    this.errorMessage,
  });

  factory ErrorDetail.fromJson(Map<String, dynamic> json) {
    return ErrorDetail(
      errorMessage: json['errorMessage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final errorMessage = this.errorMessage;
    return {
      if (errorMessage != null) 'errorMessage': errorMessage,
    };
  }
}

/// List of operational recommendations that did not get included or excluded.
///
/// @nodoc
class BatchUpdateRecommendationStatusFailedEntry {
  /// An identifier of an entry in this batch that is used to communicate the
  /// result.
  /// <note>
  /// The <code>entryId</code>s of a batch request need to be unique within a
  /// request.
  /// </note>
  final String entryId;

  /// Indicates the error that occurred while excluding an operational
  /// recommendation.
  final String errorMessage;

  BatchUpdateRecommendationStatusFailedEntry({
    required this.entryId,
    required this.errorMessage,
  });

  factory BatchUpdateRecommendationStatusFailedEntry.fromJson(
      Map<String, dynamic> json) {
    return BatchUpdateRecommendationStatusFailedEntry(
      entryId: (json['entryId'] as String?) ?? '',
      errorMessage: (json['errorMessage'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final entryId = this.entryId;
    final errorMessage = this.errorMessage;
    return {
      'entryId': entryId,
      'errorMessage': errorMessage,
    };
  }
}

/// List of operational recommendations that were successfully included or
/// excluded.
///
/// @nodoc
class BatchUpdateRecommendationStatusSuccessfulEntry {
  /// An identifier for an entry in this batch that is used to communicate the
  /// result.
  /// <note>
  /// The <code>entryId</code>s of a batch request need to be unique within a
  /// request.
  /// </note>
  final String entryId;

  /// Indicates if the operational recommendation was successfully excluded.
  final bool excluded;

  /// Reference identifier of the operational recommendation.
  final String referenceId;

  /// Indicates the identifier of an AppComponent.
  final String? appComponentId;

  /// Indicates the reason for excluding an operational recommendation.
  final ExcludeRecommendationReason? excludeReason;

  /// The operational recommendation item.
  final UpdateRecommendationStatusItem? item;

  BatchUpdateRecommendationStatusSuccessfulEntry({
    required this.entryId,
    required this.excluded,
    required this.referenceId,
    this.appComponentId,
    this.excludeReason,
    this.item,
  });

  factory BatchUpdateRecommendationStatusSuccessfulEntry.fromJson(
      Map<String, dynamic> json) {
    return BatchUpdateRecommendationStatusSuccessfulEntry(
      entryId: (json['entryId'] as String?) ?? '',
      excluded: (json['excluded'] as bool?) ?? false,
      referenceId: (json['referenceId'] as String?) ?? '',
      appComponentId: json['appComponentId'] as String?,
      excludeReason: (json['excludeReason'] as String?)
          ?.let(ExcludeRecommendationReason.fromString),
      item: json['item'] != null
          ? UpdateRecommendationStatusItem.fromJson(
              json['item'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final entryId = this.entryId;
    final excluded = this.excluded;
    final referenceId = this.referenceId;
    final appComponentId = this.appComponentId;
    final excludeReason = this.excludeReason;
    final item = this.item;
    return {
      'entryId': entryId,
      'excluded': excluded,
      'referenceId': referenceId,
      if (appComponentId != null) 'appComponentId': appComponentId,
      if (excludeReason != null) 'excludeReason': excludeReason.value,
      if (item != null) 'item': item,
    };
  }
}

/// Defines the operational recommendation item that needs a status update.
///
/// @nodoc
class UpdateRecommendationStatusItem {
  /// Resource identifier of the operational recommendation item.
  final String? resourceId;

  /// Identifier of the target Amazon Web Services account.
  final String? targetAccountId;

  /// Identifier of the target Amazon Web Services Region.
  final String? targetRegion;

  UpdateRecommendationStatusItem({
    this.resourceId,
    this.targetAccountId,
    this.targetRegion,
  });

  factory UpdateRecommendationStatusItem.fromJson(Map<String, dynamic> json) {
    return UpdateRecommendationStatusItem(
      resourceId: json['resourceId'] as String?,
      targetAccountId: json['targetAccountId'] as String?,
      targetRegion: json['targetRegion'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final resourceId = this.resourceId;
    final targetAccountId = this.targetAccountId;
    final targetRegion = this.targetRegion;
    return {
      if (resourceId != null) 'resourceId': resourceId,
      if (targetAccountId != null) 'targetAccountId': targetAccountId,
      if (targetRegion != null) 'targetRegion': targetRegion,
    };
  }
}

/// Defines the operational recommendation item that is to be included or
/// excluded.
///
/// @nodoc
class UpdateRecommendationStatusRequestEntry {
  /// An identifier for an entry in this batch that is used to communicate the
  /// result.
  /// <note>
  /// The <code>entryId</code>s of a batch request need to be unique within a
  /// request.
  /// </note>
  final String entryId;

  /// Indicates if the operational recommendation needs to be excluded. If set to
  /// True, the operational recommendation will be excluded.
  final bool excluded;

  /// Reference identifier of the operational recommendation item.
  final String referenceId;

  /// Indicates the identifier of the AppComponent.
  final String? appComponentId;

  /// Indicates the reason for excluding an operational recommendation.
  final ExcludeRecommendationReason? excludeReason;

  /// The operational recommendation item.
  final UpdateRecommendationStatusItem? item;

  UpdateRecommendationStatusRequestEntry({
    required this.entryId,
    required this.excluded,
    required this.referenceId,
    this.appComponentId,
    this.excludeReason,
    this.item,
  });

  Map<String, dynamic> toJson() {
    final entryId = this.entryId;
    final excluded = this.excluded;
    final referenceId = this.referenceId;
    final appComponentId = this.appComponentId;
    final excludeReason = this.excludeReason;
    final item = this.item;
    return {
      'entryId': entryId,
      'excluded': excluded,
      'referenceId': referenceId,
      if (appComponentId != null) 'appComponentId': appComponentId,
      if (excludeReason != null) 'excludeReason': excludeReason.value,
      if (item != null) 'item': item,
    };
  }
}

/// Indicates the grouping recommendation you have accepted to include in your
/// application.
///
/// @nodoc
class AcceptGroupingRecommendationEntry {
  /// Indicates the identifier of the grouping recommendation.
  final String groupingRecommendationId;

  AcceptGroupingRecommendationEntry({
    required this.groupingRecommendationId,
  });

  Map<String, dynamic> toJson() {
    final groupingRecommendationId = this.groupingRecommendationId;
    return {
      'groupingRecommendationId': groupingRecommendationId,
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
  'ValidationException': (type, message) =>
      ValidationException(type: type, message: message),
};
