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

import 'v2019_11_01.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// Identity and Access Management Access Analyzer helps you to set, verify, and
/// refine your IAM policies by providing a suite of capabilities. Its features
/// include findings for external, internal, and unused access, basic and custom
/// policy checks for validating policies, and policy generation to generate
/// fine-grained policies. To start using IAM Access Analyzer to identify
/// external, internal, or unused access, you first need to create an analyzer.
///
/// <b>External access analyzers</b> help you identify potential risks of
/// accessing resources by enabling you to identify any resource policies that
/// grant access to an external principal. It does this by using logic-based
/// reasoning to analyze resource-based policies in your Amazon Web Services
/// environment. An external principal can be another Amazon Web Services
/// account, a root user, an IAM user or role, a federated user, an Amazon Web
/// Services service, or an anonymous user. You can also use IAM Access Analyzer
/// to preview public and cross-account access to your resources before
/// deploying permissions changes.
///
/// <b>Internal access analyzers</b> help you identify which principals within
/// your organization or account have access to selected resources. This
/// analysis supports implementing the principle of least privilege by ensuring
/// that your specified resources can only be accessed by the intended
/// principals within your organization.
///
/// <b>Unused access analyzers</b> help you identify potential identity access
/// risks by enabling you to identify unused IAM roles, unused access keys,
/// unused console passwords, and IAM principals with unused service and
/// action-level permissions.
///
/// Beyond findings, IAM Access Analyzer provides basic and custom policy checks
/// to validate IAM policies before deploying permissions changes. You can use
/// policy generation to refine permissions by attaching a policy generated
/// using access activity logged in CloudTrail logs.
///
/// This guide describes the IAM Access Analyzer operations that you can call
/// programmatically. For general information about IAM Access Analyzer, see <a
/// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/what-is-access-analyzer.html">Using
/// Identity and Access Management Access Analyzer</a> in the <b>IAM User
/// Guide</b>.
class AccessAnalyzer {
  final _s.RestJsonProtocol _protocol;
  factory AccessAnalyzer({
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
      endpointPrefix: 'access-analyzer',
    );
    return AccessAnalyzer._(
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
  AccessAnalyzer._({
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

  /// Retroactively applies the archive rule to existing findings that meet the
  /// archive rule criteria.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerArn] :
  /// The Amazon resource name (ARN) of the analyzer.
  ///
  /// Parameter [ruleName] :
  /// The name of the rule to apply.
  ///
  /// Parameter [clientToken] :
  /// A client token.
  Future<void> applyArchiveRule({
    required String analyzerArn,
    required String ruleName,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'analyzerArn': analyzerArn,
      'ruleName': ruleName,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/archive-rule',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Cancels the requested policy generation.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [jobId] :
  /// The <code>JobId</code> that is returned by the
  /// <code>StartPolicyGeneration</code> operation. The <code>JobId</code> can
  /// be used with <code>GetGeneratedPolicy</code> to retrieve the generated
  /// policies or used with <code>CancelPolicyGeneration</code> to cancel the
  /// policy generation request.
  Future<void> cancelPolicyGeneration({
    required String jobId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'PUT',
      requestUri: '/policy/generation/${Uri.encodeComponent(jobId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Checks whether the specified access isn't allowed by a policy.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [InvalidParameterException].
  /// May throw [ThrottlingException].
  /// May throw [UnprocessableEntityException].
  /// May throw [ValidationException].
  ///
  /// Parameter [access] :
  /// An access object containing the permissions that shouldn't be granted by
  /// the specified policy. If only actions are specified, IAM Access Analyzer
  /// checks for access to peform at least one of the actions on any resource in
  /// the policy. If only resources are specified, then IAM Access Analyzer
  /// checks for access to perform any action on at least one of the resources.
  /// If both actions and resources are specified, IAM Access Analyzer checks
  /// for access to perform at least one of the specified actions on at least
  /// one of the specified resources.
  ///
  /// Parameter [policyDocument] :
  /// The JSON policy document to use as the content for the policy.
  ///
  /// Parameter [policyType] :
  /// The type of policy. Identity policies grant permissions to IAM principals.
  /// Identity policies include managed and inline policies for IAM roles,
  /// users, and groups.
  ///
  /// Resource policies grant permissions on Amazon Web Services resources.
  /// Resource policies include trust policies for IAM roles and bucket policies
  /// for Amazon S3 buckets.
  Future<CheckAccessNotGrantedResponse> checkAccessNotGranted({
    required List<Access> access,
    required String policyDocument,
    required AccessCheckPolicyType policyType,
  }) async {
    final $payload = <String, dynamic>{
      'access': access,
      'policyDocument': policyDocument,
      'policyType': policyType.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/policy/check-access-not-granted',
      exceptionFnMap: _exceptionFns,
    );
    return CheckAccessNotGrantedResponse.fromJson(response);
  }

  /// Checks whether new access is allowed for an updated policy when compared
  /// to the existing policy.
  ///
  /// You can find examples for reference policies and learn how to set up and
  /// run a custom policy check for new access in the <a
  /// href="https://github.com/aws-samples/iam-access-analyzer-custom-policy-check-samples">IAM
  /// Access Analyzer custom policy checks samples</a> repository on GitHub. The
  /// reference policies in this repository are meant to be passed to the
  /// <code>existingPolicyDocument</code> request parameter.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [InvalidParameterException].
  /// May throw [ThrottlingException].
  /// May throw [UnprocessableEntityException].
  /// May throw [ValidationException].
  ///
  /// Parameter [existingPolicyDocument] :
  /// The JSON policy document to use as the content for the existing policy.
  ///
  /// Parameter [newPolicyDocument] :
  /// The JSON policy document to use as the content for the updated policy.
  ///
  /// Parameter [policyType] :
  /// The type of policy to compare. Identity policies grant permissions to IAM
  /// principals. Identity policies include managed and inline policies for IAM
  /// roles, users, and groups.
  ///
  /// Resource policies grant permissions on Amazon Web Services resources.
  /// Resource policies include trust policies for IAM roles and bucket policies
  /// for Amazon S3 buckets. You can provide a generic input such as identity
  /// policy or resource policy or a specific input such as managed policy or
  /// Amazon S3 bucket policy.
  Future<CheckNoNewAccessResponse> checkNoNewAccess({
    required String existingPolicyDocument,
    required String newPolicyDocument,
    required AccessCheckPolicyType policyType,
  }) async {
    final $payload = <String, dynamic>{
      'existingPolicyDocument': existingPolicyDocument,
      'newPolicyDocument': newPolicyDocument,
      'policyType': policyType.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/policy/check-no-new-access',
      exceptionFnMap: _exceptionFns,
    );
    return CheckNoNewAccessResponse.fromJson(response);
  }

  /// Checks whether a resource policy can grant public access to the specified
  /// resource type.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [InvalidParameterException].
  /// May throw [ThrottlingException].
  /// May throw [UnprocessableEntityException].
  /// May throw [ValidationException].
  ///
  /// Parameter [policyDocument] :
  /// The JSON policy document to evaluate for public access.
  ///
  /// Parameter [resourceType] :
  /// The type of resource to evaluate for public access. For example, to check
  /// for public access to Amazon S3 buckets, you can choose
  /// <code>AWS::S3::Bucket</code> for the resource type.
  ///
  /// For resource types not supported as valid values, IAM Access Analyzer will
  /// return an error.
  Future<CheckNoPublicAccessResponse> checkNoPublicAccess({
    required String policyDocument,
    required AccessCheckResourceType resourceType,
  }) async {
    final $payload = <String, dynamic>{
      'policyDocument': policyDocument,
      'resourceType': resourceType.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/policy/check-no-public-access',
      exceptionFnMap: _exceptionFns,
    );
    return CheckNoPublicAccessResponse.fromJson(response);
  }

  /// Creates an access preview that allows you to preview IAM Access Analyzer
  /// findings for your resource before deploying resource permissions.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerArn] :
  /// The <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-getting-started.html#permission-resources">ARN
  /// of the account analyzer</a> used to generate the access preview. You can
  /// only create an access preview for analyzers with an <code>Account</code>
  /// type and <code>Active</code> status.
  ///
  /// Parameter [configurations] :
  /// Access control configuration for your resource that is used to generate
  /// the access preview. The access preview includes findings for external
  /// access allowed to the resource with the proposed access control
  /// configuration. The configuration must contain exactly one element.
  ///
  /// Parameter [clientToken] :
  /// A client token.
  Future<CreateAccessPreviewResponse> createAccessPreview({
    required String analyzerArn,
    required Map<String, Configuration> configurations,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'analyzerArn': analyzerArn,
      'configurations': configurations,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/access-preview',
      exceptionFnMap: _exceptionFns,
    );
    return CreateAccessPreviewResponse.fromJson(response);
  }

  /// Creates a service-linked analyzer managed by an Amazon Web Services
  /// service. This operation can only be invoked by authorized Amazon Web
  /// Services services. Direct customer invocation returns
  /// <code>AccessDeniedException</code>.
  ///
  /// Service-linked analyzers enable Amazon Web Services services to create and
  /// manage analyzers on behalf of customers. The lifecycle of these analyzers
  /// is managed by the calling service.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [type] :
  /// The type of analyzer to create. Valid values are
  /// <code>ACCOUNT_UNUSED_ACCESS</code> and
  /// <code>ORGANIZATION_UNUSED_ACCESS</code>.
  ///
  /// Parameter [archiveRules] :
  /// Specifies the archive rules to add for the analyzer. Archive rules
  /// automatically archive findings that meet the criteria you define for the
  /// rule.
  ///
  /// Parameter [clientToken] :
  /// A client token.
  ///
  /// Parameter [configuration] :
  /// Specifies the configuration of the analyzer. The specified scope of unused
  /// access is used for the configuration.
  Future<CreateServiceLinkedAnalyzerResponse> createServiceLinkedAnalyzer({
    required Type type,
    List<InlineArchiveRule>? archiveRules,
    String? clientToken,
    AnalyzerConfiguration? configuration,
  }) async {
    final $payload = <String, dynamic>{
      'type': type.value,
      if (archiveRules != null) 'archiveRules': archiveRules,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (configuration != null) 'configuration': configuration,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/service-linked-analyzer',
      exceptionFnMap: _exceptionFns,
    );
    return CreateServiceLinkedAnalyzerResponse.fromJson(response);
  }

  /// Creates a recommendation for an unused permissions finding.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerArn] :
  /// The <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-getting-started.html#permission-resources">ARN
  /// of the analyzer</a> used to generate the finding recommendation.
  ///
  /// Parameter [id] :
  /// The unique ID for the finding recommendation.
  Future<void> generateFindingRecommendation({
    required String analyzerArn,
    required String id,
  }) async {
    final $query = <String, List<String>>{
      'analyzerArn': [analyzerArn],
    };
    await _protocol.send(
      payload: null,
      method: 'POST',
      requestUri: '/recommendation/${Uri.encodeComponent(id)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Retrieves information about an access preview for the specified analyzer.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [accessPreviewId] :
  /// The unique ID for the access preview.
  ///
  /// Parameter [analyzerArn] :
  /// The <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-getting-started.html#permission-resources">ARN
  /// of the analyzer</a> used to generate the access preview.
  Future<GetAccessPreviewResponse> getAccessPreview({
    required String accessPreviewId,
    required String analyzerArn,
  }) async {
    final $query = <String, List<String>>{
      'analyzerArn': [analyzerArn],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/access-preview/${Uri.encodeComponent(accessPreviewId)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return GetAccessPreviewResponse.fromJson(response);
  }

  /// Retrieves information about a resource that was analyzed.
  /// <note>
  /// This action is supported only for external access analyzers.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerArn] :
  /// The <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-getting-started.html#permission-resources">ARN
  /// of the analyzer</a> to retrieve information from.
  ///
  /// Parameter [resourceArn] :
  /// The ARN of the resource to retrieve information about.
  Future<GetAnalyzedResourceResponse> getAnalyzedResource({
    required String analyzerArn,
    required String resourceArn,
  }) async {
    final $query = <String, List<String>>{
      'analyzerArn': [analyzerArn],
      'resourceArn': [resourceArn],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/analyzed-resource',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return GetAnalyzedResourceResponse.fromJson(response);
  }

  /// Retrieves information about the specified finding. GetFinding and
  /// GetFindingV2 both use <code>access-analyzer:GetFinding</code> in the
  /// <code>Action</code> element of an IAM policy statement. You must have
  /// permission to perform the <code>access-analyzer:GetFinding</code> action.
  /// <note>
  /// GetFinding is supported only for external access analyzers. You must use
  /// GetFindingV2 for internal and unused access analyzers.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerArn] :
  /// The <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-getting-started.html#permission-resources">ARN
  /// of the analyzer</a> that generated the finding.
  ///
  /// Parameter [id] :
  /// The ID of the finding to retrieve.
  Future<GetFindingResponse> getFinding({
    required String analyzerArn,
    required String id,
  }) async {
    final $query = <String, List<String>>{
      'analyzerArn': [analyzerArn],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/finding/${Uri.encodeComponent(id)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return GetFindingResponse.fromJson(response);
  }

  /// Retrieves information about a finding recommendation for the specified
  /// analyzer.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerArn] :
  /// The <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-getting-started.html#permission-resources">ARN
  /// of the analyzer</a> used to generate the finding recommendation.
  ///
  /// Parameter [id] :
  /// The unique ID for the finding recommendation.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return in the response.
  ///
  /// Parameter [nextToken] :
  /// A token used for pagination of results returned.
  Future<GetFindingRecommendationResponse> getFindingRecommendation({
    required String analyzerArn,
    required String id,
    int? maxResults,
    String? nextToken,
  }) async {
    final $query = <String, List<String>>{
      'analyzerArn': [analyzerArn],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/recommendation/${Uri.encodeComponent(id)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return GetFindingRecommendationResponse.fromJson(response);
  }

  /// Retrieves a list of aggregated finding statistics for an external access
  /// or unused access analyzer.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerArn] :
  /// The <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-getting-started.html#permission-resources">ARN
  /// of the analyzer</a> used to generate the statistics.
  Future<GetFindingsStatisticsResponse> getFindingsStatistics({
    required String analyzerArn,
  }) async {
    final $payload = <String, dynamic>{
      'analyzerArn': analyzerArn,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/analyzer/findings/statistics',
      exceptionFnMap: _exceptionFns,
    );
    return GetFindingsStatisticsResponse.fromJson(response);
  }

  /// Retrieves information about the specified finding. GetFinding and
  /// GetFindingV2 both use <code>access-analyzer:GetFinding</code> in the
  /// <code>Action</code> element of an IAM policy statement. You must have
  /// permission to perform the <code>access-analyzer:GetFinding</code> action.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerArn] :
  /// The <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-getting-started.html#permission-resources">ARN
  /// of the analyzer</a> that generated the finding.
  ///
  /// Parameter [id] :
  /// The ID of the finding to retrieve.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return in the response.
  ///
  /// Parameter [nextToken] :
  /// A token used for pagination of results returned.
  Future<GetFindingV2Response> getFindingV2({
    required String analyzerArn,
    required String id,
    int? maxResults,
    String? nextToken,
  }) async {
    final $query = <String, List<String>>{
      'analyzerArn': [analyzerArn],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/findingv2/${Uri.encodeComponent(id)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return GetFindingV2Response.fromJson(response);
  }

  /// Retrieves the policy that was generated using
  /// <code>StartPolicyGeneration</code>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [jobId] :
  /// The <code>JobId</code> that is returned by the
  /// <code>StartPolicyGeneration</code> operation. The <code>JobId</code> can
  /// be used with <code>GetGeneratedPolicy</code> to retrieve the generated
  /// policies or used with <code>CancelPolicyGeneration</code> to cancel the
  /// policy generation request.
  ///
  /// Parameter [includeResourcePlaceholders] :
  /// The level of detail that you want to generate. You can specify whether to
  /// generate policies with placeholders for resource ARNs for actions that
  /// support resource level granularity in policies.
  ///
  /// For example, in the resource section of a policy, you can receive a
  /// placeholder such as <code>"Resource":"arn:aws:s3:::${BucketName}"</code>
  /// instead of <code>"*"</code>.
  ///
  /// Parameter [includeServiceLevelTemplate] :
  /// The level of detail that you want to generate. You can specify whether to
  /// generate service-level policies.
  ///
  /// IAM Access Analyzer uses <code>iam:servicelastaccessed</code> to identify
  /// services that have been used recently to create this service-level
  /// template.
  Future<GetGeneratedPolicyResponse> getGeneratedPolicy({
    required String jobId,
    bool? includeResourcePlaceholders,
    bool? includeServiceLevelTemplate,
  }) async {
    final $query = <String, List<String>>{
      if (includeResourcePlaceholders != null)
        'includeResourcePlaceholders': [includeResourcePlaceholders.toString()],
      if (includeServiceLevelTemplate != null)
        'includeServiceLevelTemplate': [includeServiceLevelTemplate.toString()],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/policy/generation/${Uri.encodeComponent(jobId)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return GetGeneratedPolicyResponse.fromJson(response);
  }

  /// Retrieves a list of access preview findings generated by the specified
  /// access preview.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [accessPreviewId] :
  /// The unique ID for the access preview.
  ///
  /// Parameter [analyzerArn] :
  /// The <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-getting-started.html#permission-resources">ARN
  /// of the analyzer</a> used to generate the access.
  ///
  /// Parameter [filter] :
  /// Criteria to filter the returned findings.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return in the response.
  ///
  /// Parameter [nextToken] :
  /// A token used for pagination of results returned.
  Future<ListAccessPreviewFindingsResponse> listAccessPreviewFindings({
    required String accessPreviewId,
    required String analyzerArn,
    Map<String, Criterion>? filter,
    int? maxResults,
    String? nextToken,
  }) async {
    final $payload = <String, dynamic>{
      'analyzerArn': analyzerArn,
      if (filter != null) 'filter': filter,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/access-preview/${Uri.encodeComponent(accessPreviewId)}',
      exceptionFnMap: _exceptionFns,
    );
    return ListAccessPreviewFindingsResponse.fromJson(response);
  }

  /// Retrieves a list of access previews for the specified analyzer.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerArn] :
  /// The <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-getting-started.html#permission-resources">ARN
  /// of the analyzer</a> used to generate the access preview.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return in the response.
  ///
  /// Parameter [nextToken] :
  /// A token used for pagination of results returned.
  Future<ListAccessPreviewsResponse> listAccessPreviews({
    required String analyzerArn,
    int? maxResults,
    String? nextToken,
  }) async {
    final $query = <String, List<String>>{
      'analyzerArn': [analyzerArn],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/access-preview',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListAccessPreviewsResponse.fromJson(response);
  }

  /// Retrieves a list of resources of the specified type that have been
  /// analyzed by the specified analyzer.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerArn] :
  /// The <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-getting-started.html#permission-resources">ARN
  /// of the analyzer</a> to retrieve a list of analyzed resources from.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return in the response.
  ///
  /// Parameter [nextToken] :
  /// A token used for pagination of results returned.
  ///
  /// Parameter [resourceType] :
  /// The type of resource.
  Future<ListAnalyzedResourcesResponse> listAnalyzedResources({
    required String analyzerArn,
    int? maxResults,
    String? nextToken,
    ResourceType? resourceType,
  }) async {
    final $payload = <String, dynamic>{
      'analyzerArn': analyzerArn,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
      if (resourceType != null) 'resourceType': resourceType.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/analyzed-resource',
      exceptionFnMap: _exceptionFns,
    );
    return ListAnalyzedResourcesResponse.fromJson(response);
  }

  /// Retrieves a list of findings generated by the specified analyzer.
  /// ListFindings and ListFindingsV2 both use
  /// <code>access-analyzer:ListFindings</code> in the <code>Action</code>
  /// element of an IAM policy statement. You must have permission to perform
  /// the <code>access-analyzer:ListFindings</code> action.
  ///
  /// To learn about filter keys that you can use to retrieve a list of
  /// findings, see <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-reference-filter-keys.html">IAM
  /// Access Analyzer filter keys</a> in the <b>IAM User Guide</b>.
  /// <note>
  /// ListFindings is supported only for external access analyzers. You must use
  /// ListFindingsV2 for internal and unused access analyzers.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerArn] :
  /// The <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-getting-started.html#permission-resources">ARN
  /// of the analyzer</a> to retrieve findings from.
  ///
  /// Parameter [filter] :
  /// A filter to match for the findings to return.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return in the response.
  ///
  /// Parameter [nextToken] :
  /// A token used for pagination of results returned.
  ///
  /// Parameter [sort] :
  /// The sort order for the findings returned.
  Future<ListFindingsResponse> listFindings({
    required String analyzerArn,
    Map<String, Criterion>? filter,
    int? maxResults,
    String? nextToken,
    SortCriteria? sort,
  }) async {
    final $payload = <String, dynamic>{
      'analyzerArn': analyzerArn,
      if (filter != null) 'filter': filter,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
      if (sort != null) 'sort': sort,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/finding',
      exceptionFnMap: _exceptionFns,
    );
    return ListFindingsResponse.fromJson(response);
  }

  /// Retrieves a list of findings generated by the specified analyzer.
  /// ListFindings and ListFindingsV2 both use
  /// <code>access-analyzer:ListFindings</code> in the <code>Action</code>
  /// element of an IAM policy statement. You must have permission to perform
  /// the <code>access-analyzer:ListFindings</code> action.
  ///
  /// To learn about filter keys that you can use to retrieve a list of
  /// findings, see <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-reference-filter-keys.html">IAM
  /// Access Analyzer filter keys</a> in the <b>IAM User Guide</b>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerArn] :
  /// The <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-getting-started.html#permission-resources">ARN
  /// of the analyzer</a> to retrieve findings from.
  ///
  /// Parameter [filter] :
  /// A filter to match for the findings to return.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return in the response.
  ///
  /// Parameter [nextToken] :
  /// A token used for pagination of results returned.
  Future<ListFindingsV2Response> listFindingsV2({
    required String analyzerArn,
    Map<String, Criterion>? filter,
    int? maxResults,
    String? nextToken,
    SortCriteria? sort,
  }) async {
    final $payload = <String, dynamic>{
      'analyzerArn': analyzerArn,
      if (filter != null) 'filter': filter,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
      if (sort != null) 'sort': sort,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/findingv2',
      exceptionFnMap: _exceptionFns,
    );
    return ListFindingsV2Response.fromJson(response);
  }

  /// Lists all of the policy generations requested in the last seven days.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return in the response.
  ///
  /// Parameter [nextToken] :
  /// A token used for pagination of results returned.
  ///
  /// Parameter [principalArn] :
  /// The ARN of the IAM entity (user or role) for which you are generating a
  /// policy. Use this with <code>ListGeneratedPolicies</code> to filter the
  /// results to only include results for a specific principal.
  Future<ListPolicyGenerationsResponse> listPolicyGenerations({
    int? maxResults,
    String? nextToken,
    String? principalArn,
  }) async {
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
      if (principalArn != null) 'principalArn': [principalArn],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/policy/generation',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListPolicyGenerationsResponse.fromJson(response);
  }

  /// Retrieves a list of tags applied to the specified resource.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [resourceArn] :
  /// The ARN of the resource to retrieve tags from.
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

  /// Starts the policy generation request.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [policyGenerationDetails] :
  /// Contains the ARN of the IAM entity (user or role) for which you are
  /// generating a policy.
  ///
  /// Parameter [clientToken] :
  /// A unique, case-sensitive identifier that you provide to ensure the
  /// idempotency of the request. Idempotency ensures that an API request
  /// completes only once. With an idempotent request, if the original request
  /// completes successfully, the subsequent retries with the same client token
  /// return the result from the original successful request and they have no
  /// additional effect.
  ///
  /// If you do not specify a client token, one is automatically generated by
  /// the Amazon Web Services SDK.
  ///
  /// Parameter [cloudTrailDetails] :
  /// A <code>CloudTrailDetails</code> object that contains details about a
  /// <code>Trail</code> that you want to analyze to generate policies.
  Future<StartPolicyGenerationResponse> startPolicyGeneration({
    required PolicyGenerationDetails policyGenerationDetails,
    String? clientToken,
    CloudTrailDetails? cloudTrailDetails,
  }) async {
    final $payload = <String, dynamic>{
      'policyGenerationDetails': policyGenerationDetails,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (cloudTrailDetails != null) 'cloudTrailDetails': cloudTrailDetails,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/policy/generation',
      exceptionFnMap: _exceptionFns,
    );
    return StartPolicyGenerationResponse.fromJson(response);
  }

  /// Immediately starts a scan of the policies applied to the specified
  /// resource.
  /// <note>
  /// This action is supported only for external access analyzers.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerArn] :
  /// The <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-getting-started.html#permission-resources">ARN
  /// of the analyzer</a> to use to scan the policies applied to the specified
  /// resource.
  ///
  /// Parameter [resourceArn] :
  /// The ARN of the resource to scan.
  ///
  /// Parameter [resourceOwnerAccount] :
  /// The Amazon Web Services account ID that owns the resource. For most Amazon
  /// Web Services resources, the owning account is the account in which the
  /// resource was created.
  Future<void> startResourceScan({
    required String analyzerArn,
    required String resourceArn,
    String? resourceOwnerAccount,
  }) async {
    final $payload = <String, dynamic>{
      'analyzerArn': analyzerArn,
      'resourceArn': resourceArn,
      if (resourceOwnerAccount != null)
        'resourceOwnerAccount': resourceOwnerAccount,
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/resource/scan',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Adds a tag to the specified resource.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [resourceArn] :
  /// The ARN of the resource to add the tag to.
  ///
  /// Parameter [tags] :
  /// The tags to add to the resource.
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

  /// Removes a tag from the specified resource.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [resourceArn] :
  /// The ARN of the resource to remove the tag from.
  ///
  /// Parameter [tagKeys] :
  /// The key for the tag to add.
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

  /// Updates the status for the specified findings.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerArn] :
  /// The <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-getting-started.html#permission-resources">ARN
  /// of the analyzer</a> that generated the findings to update.
  ///
  /// Parameter [status] :
  /// The state represents the action to take to update the finding Status. Use
  /// <code>ARCHIVE</code> to change an Active finding to an Archived finding.
  /// Use <code>ACTIVE</code> to change an Archived finding to an Active
  /// finding.
  ///
  /// Parameter [clientToken] :
  /// A client token.
  ///
  /// Parameter [ids] :
  /// The IDs of the findings to update.
  ///
  /// Parameter [resourceArn] :
  /// The ARN of the resource identified in the finding.
  Future<void> updateFindings({
    required String analyzerArn,
    required FindingStatusUpdate status,
    String? clientToken,
    List<String>? ids,
    String? resourceArn,
  }) async {
    final $payload = <String, dynamic>{
      'analyzerArn': analyzerArn,
      'status': status.value,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (ids != null) 'ids': ids,
      if (resourceArn != null) 'resourceArn': resourceArn,
    };
    await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/finding',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Requests the validation of a policy and returns a list of findings. The
  /// findings help you identify issues and provide actionable recommendations
  /// to resolve the issue and enable you to author functional policies that
  /// meet security best practices.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [policyDocument] :
  /// The JSON policy document to use as the content for the policy.
  ///
  /// Parameter [policyType] :
  /// The type of policy to validate. Identity policies grant permissions to IAM
  /// principals. Identity policies include managed and inline policies for IAM
  /// roles, users, and groups.
  ///
  /// Resource policies grant permissions on Amazon Web Services resources.
  /// Resource policies include trust policies for IAM roles and bucket policies
  /// for Amazon S3 buckets. You can provide a generic input such as identity
  /// policy or resource policy or a specific input such as managed policy or
  /// Amazon S3 bucket policy.
  ///
  /// Service control policies (SCPs) are a type of organization policy attached
  /// to an Amazon Web Services organization, organizational unit (OU), or an
  /// account.
  ///
  /// Parameter [locale] :
  /// The locale to use for localizing the findings.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return in the response.
  ///
  /// Parameter [nextToken] :
  /// A token used for pagination of results returned.
  ///
  /// Parameter [validatePolicyResourceType] :
  /// The type of resource to attach to your resource policy. Specify a value
  /// for the policy validation resource type only if the policy type is
  /// <code>RESOURCE_POLICY</code>. For example, to validate a resource policy
  /// to attach to an Amazon S3 bucket, you can choose
  /// <code>AWS::S3::Bucket</code> for the policy validation resource type.
  ///
  /// For resource types not supported as valid values, IAM Access Analyzer runs
  /// policy checks that apply to all resource policies. For example, to
  /// validate a resource policy to attach to a KMS key, do not specify a value
  /// for the policy validation resource type and IAM Access Analyzer will run
  /// policy checks that apply to all resource policies.
  Future<ValidatePolicyResponse> validatePolicy({
    required String policyDocument,
    required PolicyType policyType,
    Locale? locale,
    int? maxResults,
    String? nextToken,
    ValidatePolicyResourceType? validatePolicyResourceType,
  }) async {
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final $payload = <String, dynamic>{
      'policyDocument': policyDocument,
      'policyType': policyType.value,
      if (locale != null) 'locale': locale.value,
      if (validatePolicyResourceType != null)
        'validatePolicyResourceType': validatePolicyResourceType.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/policy/validation',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ValidatePolicyResponse.fromJson(response);
  }

  /// Creates an analyzer for your account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerName] :
  /// The name of the analyzer to create.
  ///
  /// Parameter [type] :
  /// The type of analyzer to create. You can create only one analyzer per
  /// account per Region. You can create up to 5 analyzers per organization per
  /// Region.
  ///
  /// Parameter [archiveRules] :
  /// Specifies the archive rules to add for the analyzer. Archive rules
  /// automatically archive findings that meet the criteria you define for the
  /// rule.
  ///
  /// Parameter [clientToken] :
  /// A client token.
  ///
  /// Parameter [configuration] :
  /// Specifies the configuration of the analyzer. If the analyzer is an unused
  /// access analyzer, the specified scope of unused access is used for the
  /// configuration. If the analyzer is an internal access analyzer, the
  /// specified internal access analysis rules are used for the configuration.
  ///
  /// Parameter [tags] :
  /// An array of key-value pairs to apply to the analyzer. You can use the set
  /// of Unicode letters, digits, whitespace, <code>_</code>, <code>.</code>,
  /// <code>/</code>, <code>=</code>, <code>+</code>, and <code>-</code>.
  ///
  /// For the tag key, you can specify a value that is 1 to 128 characters in
  /// length and cannot be prefixed with <code>aws:</code>.
  ///
  /// For the tag value, you can specify a value that is 0 to 256 characters in
  /// length.
  Future<CreateAnalyzerResponse> createAnalyzer({
    required String analyzerName,
    required Type type,
    List<InlineArchiveRule>? archiveRules,
    String? clientToken,
    AnalyzerConfiguration? configuration,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'analyzerName': analyzerName,
      'type': type.value,
      if (archiveRules != null) 'archiveRules': archiveRules,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (configuration != null) 'configuration': configuration,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/analyzer',
      exceptionFnMap: _exceptionFns,
    );
    return CreateAnalyzerResponse.fromJson(response);
  }

  /// Retrieves information about the specified analyzer.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerName] :
  /// The name of the analyzer retrieved.
  Future<GetAnalyzerResponse> getAnalyzer({
    required String analyzerName,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/analyzer/${Uri.encodeComponent(analyzerName)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetAnalyzerResponse.fromJson(response);
  }

  /// Modifies the configuration of an existing analyzer.
  /// <note>
  /// This action is not supported for external access analyzers.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerName] :
  /// The name of the analyzer to modify.
  Future<UpdateAnalyzerResponse> updateAnalyzer({
    required String analyzerName,
    AnalyzerConfiguration? configuration,
  }) async {
    final $payload = <String, dynamic>{
      if (configuration != null) 'configuration': configuration,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/analyzer/${Uri.encodeComponent(analyzerName)}',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateAnalyzerResponse.fromJson(response);
  }

  /// Deletes the specified analyzer. When you delete an analyzer, IAM Access
  /// Analyzer is disabled for the account or organization in the current or
  /// specific Region. All findings that were generated by the analyzer are
  /// deleted. You cannot undo this action.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerName] :
  /// The name of the analyzer to delete.
  ///
  /// Parameter [clientToken] :
  /// A client token.
  Future<void> deleteAnalyzer({
    required String analyzerName,
    String? clientToken,
  }) async {
    final $query = <String, List<String>>{
      if (clientToken != null) 'clientToken': [clientToken],
    };
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/analyzer/${Uri.encodeComponent(analyzerName)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Retrieves a list of analyzers.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return in the response.
  ///
  /// Parameter [nextToken] :
  /// A token used for pagination of results returned.
  ///
  /// Parameter [type] :
  /// The type of analyzer.
  Future<ListAnalyzersResponse> listAnalyzers({
    int? maxResults,
    String? nextToken,
    Type? type,
  }) async {
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
      if (type != null) 'type': [type.value],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/analyzer',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListAnalyzersResponse.fromJson(response);
  }

  /// Deletes a service-linked analyzer. This operation can be invoked by both
  /// authorized Amazon Web Services services and customers.
  ///
  /// When invoked by a customer, IAM Access Analyzer performs a callback to the
  /// managing service to verify whether the analyzer is still in use and can be
  /// deleted. If the service indicates the analyzer is still in use, the
  /// deletion is rejected with <code>ConflictException</code>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerName] :
  /// The name of the service-linked analyzer to delete. Service-linked analyzer
  /// names follow the format <code>_AccessAnalyzerFor{ServiceName}-{Id}</code>.
  ///
  /// Parameter [clientToken] :
  /// A client token.
  Future<void> deleteServiceLinkedAnalyzer({
    required String analyzerName,
    String? clientToken,
  }) async {
    final $query = <String, List<String>>{
      if (clientToken != null) 'clientToken': [clientToken],
    };
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/service-linked-analyzer/${Uri.encodeComponent(analyzerName)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Creates an archive rule for the specified analyzer. Archive rules
  /// automatically archive new findings that meet the criteria you define when
  /// you create the rule.
  ///
  /// To learn about filter keys that you can use to create an archive rule, see
  /// <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-reference-filter-keys.html">IAM
  /// Access Analyzer filter keys</a> in the <b>IAM User Guide</b>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerName] :
  /// The name of the created analyzer.
  ///
  /// Parameter [filter] :
  /// The criteria for the rule.
  ///
  /// Parameter [ruleName] :
  /// The name of the rule to create.
  ///
  /// Parameter [clientToken] :
  /// A client token.
  Future<void> createArchiveRule({
    required String analyzerName,
    required Map<String, Criterion> filter,
    required String ruleName,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'filter': filter,
      'ruleName': ruleName,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/analyzer/${Uri.encodeComponent(analyzerName)}/archive-rule',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Retrieves information about an archive rule.
  ///
  /// To learn about filter keys that you can use to create an archive rule, see
  /// <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-reference-filter-keys.html">IAM
  /// Access Analyzer filter keys</a> in the <b>IAM User Guide</b>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerName] :
  /// The name of the analyzer to retrieve rules from.
  ///
  /// Parameter [ruleName] :
  /// The name of the rule to retrieve.
  Future<GetArchiveRuleResponse> getArchiveRule({
    required String analyzerName,
    required String ruleName,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/analyzer/${Uri.encodeComponent(analyzerName)}/archive-rule/${Uri.encodeComponent(ruleName)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetArchiveRuleResponse.fromJson(response);
  }

  /// Updates the criteria and values for the specified archive rule.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerName] :
  /// The name of the analyzer to update the archive rules for.
  ///
  /// Parameter [filter] :
  /// A filter to match for the rules to update. Only rules that match the
  /// filter are updated.
  ///
  /// Parameter [ruleName] :
  /// The name of the rule to update.
  ///
  /// Parameter [clientToken] :
  /// A client token.
  Future<void> updateArchiveRule({
    required String analyzerName,
    required Map<String, Criterion> filter,
    required String ruleName,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'filter': filter,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri:
          '/analyzer/${Uri.encodeComponent(analyzerName)}/archive-rule/${Uri.encodeComponent(ruleName)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes the specified archive rule.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerName] :
  /// The name of the analyzer that associated with the archive rule to delete.
  ///
  /// Parameter [ruleName] :
  /// The name of the rule to delete.
  ///
  /// Parameter [clientToken] :
  /// A client token.
  Future<void> deleteArchiveRule({
    required String analyzerName,
    required String ruleName,
    String? clientToken,
  }) async {
    final $query = <String, List<String>>{
      if (clientToken != null) 'clientToken': [clientToken],
    };
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/analyzer/${Uri.encodeComponent(analyzerName)}/archive-rule/${Uri.encodeComponent(ruleName)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Retrieves a list of archive rules created for the specified analyzer.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [analyzerName] :
  /// The name of the analyzer to retrieve rules from.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return in the request.
  ///
  /// Parameter [nextToken] :
  /// A token used for pagination of results returned.
  Future<ListArchiveRulesResponse> listArchiveRules({
    required String analyzerName,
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
      requestUri: '/analyzer/${Uri.encodeComponent(analyzerName)}/archive-rule',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListArchiveRulesResponse.fromJson(response);
  }
}

/// @nodoc
class CancelPolicyGenerationResponse {
  CancelPolicyGenerationResponse();

  factory CancelPolicyGenerationResponse.fromJson(Map<String, dynamic> _) {
    return CancelPolicyGenerationResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class CheckAccessNotGrantedResponse {
  /// The message indicating whether the specified access is allowed.
  final String? message;

  /// A description of the reasoning of the result.
  final List<ReasonSummary>? reasons;

  /// The result of the check for whether the access is allowed. If the result is
  /// <code>PASS</code>, the specified policy doesn't allow any of the specified
  /// permissions in the access object. If the result is <code>FAIL</code>, the
  /// specified policy might allow some or all of the permissions in the access
  /// object.
  final CheckAccessNotGrantedResult? result;

  CheckAccessNotGrantedResponse({
    this.message,
    this.reasons,
    this.result,
  });

  factory CheckAccessNotGrantedResponse.fromJson(Map<String, dynamic> json) {
    return CheckAccessNotGrantedResponse(
      message: json['message'] as String?,
      reasons: (json['reasons'] as List?)
          ?.nonNulls
          .map((e) => ReasonSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      result: (json['result'] as String?)
          ?.let(CheckAccessNotGrantedResult.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final message = this.message;
    final reasons = this.reasons;
    final result = this.result;
    return {
      if (message != null) 'message': message,
      if (reasons != null) 'reasons': reasons,
      if (result != null) 'result': result.value,
    };
  }
}

/// @nodoc
class CheckNoNewAccessResponse {
  /// The message indicating whether the updated policy allows new access.
  final String? message;

  /// A description of the reasoning of the result.
  final List<ReasonSummary>? reasons;

  /// The result of the check for new access. If the result is <code>PASS</code>,
  /// no new access is allowed by the updated policy. If the result is
  /// <code>FAIL</code>, the updated policy might allow new access.
  final CheckNoNewAccessResult? result;

  CheckNoNewAccessResponse({
    this.message,
    this.reasons,
    this.result,
  });

  factory CheckNoNewAccessResponse.fromJson(Map<String, dynamic> json) {
    return CheckNoNewAccessResponse(
      message: json['message'] as String?,
      reasons: (json['reasons'] as List?)
          ?.nonNulls
          .map((e) => ReasonSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      result:
          (json['result'] as String?)?.let(CheckNoNewAccessResult.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final message = this.message;
    final reasons = this.reasons;
    final result = this.result;
    return {
      if (message != null) 'message': message,
      if (reasons != null) 'reasons': reasons,
      if (result != null) 'result': result.value,
    };
  }
}

/// @nodoc
class CheckNoPublicAccessResponse {
  /// The message indicating whether the specified policy allows public access to
  /// resources.
  final String? message;

  /// A list of reasons why the specified resource policy grants public access for
  /// the resource type.
  final List<ReasonSummary>? reasons;

  /// The result of the check for public access to the specified resource type. If
  /// the result is <code>PASS</code>, the policy doesn't allow public access to
  /// the specified resource type. If the result is <code>FAIL</code>, the policy
  /// might allow public access to the specified resource type.
  final CheckNoPublicAccessResult? result;

  CheckNoPublicAccessResponse({
    this.message,
    this.reasons,
    this.result,
  });

  factory CheckNoPublicAccessResponse.fromJson(Map<String, dynamic> json) {
    return CheckNoPublicAccessResponse(
      message: json['message'] as String?,
      reasons: (json['reasons'] as List?)
          ?.nonNulls
          .map((e) => ReasonSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      result: (json['result'] as String?)
          ?.let(CheckNoPublicAccessResult.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final message = this.message;
    final reasons = this.reasons;
    final result = this.result;
    return {
      if (message != null) 'message': message,
      if (reasons != null) 'reasons': reasons,
      if (result != null) 'result': result.value,
    };
  }
}

/// @nodoc
class CreateAccessPreviewResponse {
  /// The unique ID for the access preview.
  final String id;

  CreateAccessPreviewResponse({
    required this.id,
  });

  factory CreateAccessPreviewResponse.fromJson(Map<String, dynamic> json) {
    return CreateAccessPreviewResponse(
      id: (json['id'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    return {
      'id': id,
    };
  }
}

/// The response to the request to create a service-linked analyzer.
///
/// @nodoc
class CreateServiceLinkedAnalyzerResponse {
  /// The ARN of the service-linked analyzer that was created by the request. The
  /// analyzer name follows the format
  /// <code>_AccessAnalyzerFor{ServiceName}-{Id}</code> where <code>Id</code> is a
  /// randomly generated identifier.
  final String? arn;

  CreateServiceLinkedAnalyzerResponse({
    this.arn,
  });

  factory CreateServiceLinkedAnalyzerResponse.fromJson(
      Map<String, dynamic> json) {
    return CreateServiceLinkedAnalyzerResponse(
      arn: json['arn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    return {
      if (arn != null) 'arn': arn,
    };
  }
}

/// @nodoc
class GetAccessPreviewResponse {
  /// An object that contains information about the access preview.
  final AccessPreview accessPreview;

  GetAccessPreviewResponse({
    required this.accessPreview,
  });

  factory GetAccessPreviewResponse.fromJson(Map<String, dynamic> json) {
    return GetAccessPreviewResponse(
      accessPreview: AccessPreview.fromJson(
          (json['accessPreview'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final accessPreview = this.accessPreview;
    return {
      'accessPreview': accessPreview,
    };
  }
}

/// The response to the request.
///
/// @nodoc
class GetAnalyzedResourceResponse {
  /// An <code>AnalyzedResource</code> object that contains information that IAM
  /// Access Analyzer found when it analyzed the resource.
  final AnalyzedResource? resource;

  GetAnalyzedResourceResponse({
    this.resource,
  });

  factory GetAnalyzedResourceResponse.fromJson(Map<String, dynamic> json) {
    return GetAnalyzedResourceResponse(
      resource: json['resource'] != null
          ? AnalyzedResource.fromJson(json['resource'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final resource = this.resource;
    return {
      if (resource != null) 'resource': resource,
    };
  }
}

/// The response to the request.
///
/// @nodoc
class GetFindingResponse {
  /// A <code>finding</code> object that contains finding details.
  final Finding? finding;

  GetFindingResponse({
    this.finding,
  });

  factory GetFindingResponse.fromJson(Map<String, dynamic> json) {
    return GetFindingResponse(
      finding: json['finding'] != null
          ? Finding.fromJson(json['finding'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final finding = this.finding;
    return {
      if (finding != null) 'finding': finding,
    };
  }
}

/// @nodoc
class GetFindingRecommendationResponse {
  /// The type of recommendation for the finding.
  final RecommendationType recommendationType;

  /// The ARN of the resource of the finding.
  final String resourceArn;

  /// The time at which the retrieval of the finding recommendation was started.
  final DateTime startedAt;

  /// The status of the retrieval of the finding recommendation.
  final Status status;

  /// The time at which the retrieval of the finding recommendation was completed.
  final DateTime? completedAt;

  /// Detailed information about the reason that the retrieval of a recommendation
  /// for the finding failed.
  final RecommendationError? error;

  /// A token used for pagination of results returned.
  final String? nextToken;

  /// A group of recommended steps for the finding.
  final List<RecommendedStep>? recommendedSteps;

  GetFindingRecommendationResponse({
    required this.recommendationType,
    required this.resourceArn,
    required this.startedAt,
    required this.status,
    this.completedAt,
    this.error,
    this.nextToken,
    this.recommendedSteps,
  });

  factory GetFindingRecommendationResponse.fromJson(Map<String, dynamic> json) {
    return GetFindingRecommendationResponse(
      recommendationType: RecommendationType.fromString(
          (json['recommendationType'] as String?) ?? ''),
      resourceArn: (json['resourceArn'] as String?) ?? '',
      startedAt: nonNullableTimeStampFromJson(json['startedAt'] ?? 0),
      status: Status.fromString((json['status'] as String?) ?? ''),
      completedAt: timeStampFromJson(json['completedAt']),
      error: json['error'] != null
          ? RecommendationError.fromJson(json['error'] as Map<String, dynamic>)
          : null,
      nextToken: json['nextToken'] as String?,
      recommendedSteps: (json['recommendedSteps'] as List?)
          ?.nonNulls
          .map((e) => RecommendedStep.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final recommendationType = this.recommendationType;
    final resourceArn = this.resourceArn;
    final startedAt = this.startedAt;
    final status = this.status;
    final completedAt = this.completedAt;
    final error = this.error;
    final nextToken = this.nextToken;
    final recommendedSteps = this.recommendedSteps;
    return {
      'recommendationType': recommendationType.value,
      'resourceArn': resourceArn,
      'startedAt': iso8601ToJson(startedAt),
      'status': status.value,
      if (completedAt != null) 'completedAt': iso8601ToJson(completedAt),
      if (error != null) 'error': error,
      if (nextToken != null) 'nextToken': nextToken,
      if (recommendedSteps != null) 'recommendedSteps': recommendedSteps,
    };
  }
}

/// @nodoc
class GetFindingsStatisticsResponse {
  /// A group of external access or unused access findings statistics.
  final List<FindingsStatistics>? findingsStatistics;

  /// The time at which the retrieval of the findings statistics was last updated.
  /// If the findings statistics have not been previously retrieved for the
  /// specified analyzer, this field will not be populated.
  final DateTime? lastUpdatedAt;

  GetFindingsStatisticsResponse({
    this.findingsStatistics,
    this.lastUpdatedAt,
  });

  factory GetFindingsStatisticsResponse.fromJson(Map<String, dynamic> json) {
    return GetFindingsStatisticsResponse(
      findingsStatistics: (json['findingsStatistics'] as List?)
          ?.nonNulls
          .map((e) => FindingsStatistics.fromJson(e as Map<String, dynamic>))
          .toList(),
      lastUpdatedAt: timeStampFromJson(json['lastUpdatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final findingsStatistics = this.findingsStatistics;
    final lastUpdatedAt = this.lastUpdatedAt;
    return {
      if (findingsStatistics != null) 'findingsStatistics': findingsStatistics,
      if (lastUpdatedAt != null) 'lastUpdatedAt': iso8601ToJson(lastUpdatedAt),
    };
  }
}

/// @nodoc
class GetFindingV2Response {
  /// The time at which the resource-based policy or IAM entity that generated the
  /// finding was analyzed.
  final DateTime analyzedAt;

  /// The time at which the finding was created.
  final DateTime createdAt;

  /// A localized message that explains the finding and provides guidance on how
  /// to address it.
  final List<FindingDetails> findingDetails;

  /// The ID of the finding to retrieve.
  final String id;

  /// Tye Amazon Web Services account ID that owns the resource.
  final String resourceOwnerAccount;

  /// The type of the resource identified in the finding.
  final ResourceType resourceType;

  /// The status of the finding.
  final FindingStatus status;

  /// The time at which the finding was updated.
  final DateTime updatedAt;

  /// An error.
  final String? error;

  /// The type of the finding. For external access analyzers, the type is
  /// <code>ExternalAccess</code>. For unused access analyzers, the type can be
  /// <code>UnusedIAMRole</code>, <code>UnusedIAMUserAccessKey</code>,
  /// <code>UnusedIAMUserPassword</code>, or <code>UnusedPermission</code>. For
  /// internal access analyzers, the type is <code>InternalAccess</code>.
  final FindingType? findingType;

  /// A token used for pagination of results returned.
  final String? nextToken;

  /// The resource that generated the finding.
  final String? resource;

  GetFindingV2Response({
    required this.analyzedAt,
    required this.createdAt,
    required this.findingDetails,
    required this.id,
    required this.resourceOwnerAccount,
    required this.resourceType,
    required this.status,
    required this.updatedAt,
    this.error,
    this.findingType,
    this.nextToken,
    this.resource,
  });

  factory GetFindingV2Response.fromJson(Map<String, dynamic> json) {
    return GetFindingV2Response(
      analyzedAt: nonNullableTimeStampFromJson(json['analyzedAt'] ?? 0),
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      findingDetails: ((json['findingDetails'] as List?) ?? const [])
          .nonNulls
          .map((e) => FindingDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: (json['id'] as String?) ?? '',
      resourceOwnerAccount: (json['resourceOwnerAccount'] as String?) ?? '',
      resourceType:
          ResourceType.fromString((json['resourceType'] as String?) ?? ''),
      status: FindingStatus.fromString((json['status'] as String?) ?? ''),
      updatedAt: nonNullableTimeStampFromJson(json['updatedAt'] ?? 0),
      error: json['error'] as String?,
      findingType:
          (json['findingType'] as String?)?.let(FindingType.fromString),
      nextToken: json['nextToken'] as String?,
      resource: json['resource'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final analyzedAt = this.analyzedAt;
    final createdAt = this.createdAt;
    final findingDetails = this.findingDetails;
    final id = this.id;
    final resourceOwnerAccount = this.resourceOwnerAccount;
    final resourceType = this.resourceType;
    final status = this.status;
    final updatedAt = this.updatedAt;
    final error = this.error;
    final findingType = this.findingType;
    final nextToken = this.nextToken;
    final resource = this.resource;
    return {
      'analyzedAt': iso8601ToJson(analyzedAt),
      'createdAt': iso8601ToJson(createdAt),
      'findingDetails': findingDetails,
      'id': id,
      'resourceOwnerAccount': resourceOwnerAccount,
      'resourceType': resourceType.value,
      'status': status.value,
      'updatedAt': iso8601ToJson(updatedAt),
      if (error != null) 'error': error,
      if (findingType != null) 'findingType': findingType.value,
      if (nextToken != null) 'nextToken': nextToken,
      if (resource != null) 'resource': resource,
    };
  }
}

/// @nodoc
class GetGeneratedPolicyResponse {
  /// A <code>GeneratedPolicyResult</code> object that contains the generated
  /// policies and associated details.
  final GeneratedPolicyResult generatedPolicyResult;

  /// A <code>GeneratedPolicyDetails</code> object that contains details about the
  /// generated policy.
  final JobDetails jobDetails;

  GetGeneratedPolicyResponse({
    required this.generatedPolicyResult,
    required this.jobDetails,
  });

  factory GetGeneratedPolicyResponse.fromJson(Map<String, dynamic> json) {
    return GetGeneratedPolicyResponse(
      generatedPolicyResult: GeneratedPolicyResult.fromJson(
          (json['generatedPolicyResult'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      jobDetails: JobDetails.fromJson(
          (json['jobDetails'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final generatedPolicyResult = this.generatedPolicyResult;
    final jobDetails = this.jobDetails;
    return {
      'generatedPolicyResult': generatedPolicyResult,
      'jobDetails': jobDetails,
    };
  }
}

/// @nodoc
class ListAccessPreviewFindingsResponse {
  /// A list of access preview findings that match the specified filter criteria.
  final List<AccessPreviewFinding> findings;

  /// A token used for pagination of results returned.
  final String? nextToken;

  ListAccessPreviewFindingsResponse({
    required this.findings,
    this.nextToken,
  });

  factory ListAccessPreviewFindingsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListAccessPreviewFindingsResponse(
      findings: ((json['findings'] as List?) ?? const [])
          .nonNulls
          .map((e) => AccessPreviewFinding.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final findings = this.findings;
    final nextToken = this.nextToken;
    return {
      'findings': findings,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAccessPreviewsResponse {
  /// A list of access previews retrieved for the analyzer.
  final List<AccessPreviewSummary> accessPreviews;

  /// A token used for pagination of results returned.
  final String? nextToken;

  ListAccessPreviewsResponse({
    required this.accessPreviews,
    this.nextToken,
  });

  factory ListAccessPreviewsResponse.fromJson(Map<String, dynamic> json) {
    return ListAccessPreviewsResponse(
      accessPreviews: ((json['accessPreviews'] as List?) ?? const [])
          .nonNulls
          .map((e) => AccessPreviewSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accessPreviews = this.accessPreviews;
    final nextToken = this.nextToken;
    return {
      'accessPreviews': accessPreviews,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// The response to the request.
///
/// @nodoc
class ListAnalyzedResourcesResponse {
  /// A list of resources that were analyzed.
  final List<AnalyzedResourceSummary> analyzedResources;

  /// A token used for pagination of results returned.
  final String? nextToken;

  ListAnalyzedResourcesResponse({
    required this.analyzedResources,
    this.nextToken,
  });

  factory ListAnalyzedResourcesResponse.fromJson(Map<String, dynamic> json) {
    return ListAnalyzedResourcesResponse(
      analyzedResources: ((json['analyzedResources'] as List?) ?? const [])
          .nonNulls
          .map((e) =>
              AnalyzedResourceSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final analyzedResources = this.analyzedResources;
    final nextToken = this.nextToken;
    return {
      'analyzedResources': analyzedResources,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// The response to the request.
///
/// @nodoc
class ListFindingsResponse {
  /// A list of findings retrieved from the analyzer that match the filter
  /// criteria specified, if any.
  final List<FindingSummary> findings;

  /// A token used for pagination of results returned.
  final String? nextToken;

  ListFindingsResponse({
    required this.findings,
    this.nextToken,
  });

  factory ListFindingsResponse.fromJson(Map<String, dynamic> json) {
    return ListFindingsResponse(
      findings: ((json['findings'] as List?) ?? const [])
          .nonNulls
          .map((e) => FindingSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final findings = this.findings;
    final nextToken = this.nextToken;
    return {
      'findings': findings,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListFindingsV2Response {
  /// A list of findings retrieved from the analyzer that match the filter
  /// criteria specified, if any.
  final List<FindingSummaryV2> findings;

  /// A token used for pagination of results returned.
  final String? nextToken;

  ListFindingsV2Response({
    required this.findings,
    this.nextToken,
  });

  factory ListFindingsV2Response.fromJson(Map<String, dynamic> json) {
    return ListFindingsV2Response(
      findings: ((json['findings'] as List?) ?? const [])
          .nonNulls
          .map((e) => FindingSummaryV2.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final findings = this.findings;
    final nextToken = this.nextToken;
    return {
      'findings': findings,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListPolicyGenerationsResponse {
  /// A <code>PolicyGeneration</code> object that contains details about the
  /// generated policy.
  final List<PolicyGeneration> policyGenerations;

  /// A token used for pagination of results returned.
  final String? nextToken;

  ListPolicyGenerationsResponse({
    required this.policyGenerations,
    this.nextToken,
  });

  factory ListPolicyGenerationsResponse.fromJson(Map<String, dynamic> json) {
    return ListPolicyGenerationsResponse(
      policyGenerations: ((json['policyGenerations'] as List?) ?? const [])
          .nonNulls
          .map((e) => PolicyGeneration.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final policyGenerations = this.policyGenerations;
    final nextToken = this.nextToken;
    return {
      'policyGenerations': policyGenerations,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// The response to the request.
///
/// @nodoc
class ListTagsForResourceResponse {
  /// The tags that are applied to the specified resource.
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
class StartPolicyGenerationResponse {
  /// The <code>JobId</code> that is returned by the
  /// <code>StartPolicyGeneration</code> operation. The <code>JobId</code> can be
  /// used with <code>GetGeneratedPolicy</code> to retrieve the generated policies
  /// or used with <code>CancelPolicyGeneration</code> to cancel the policy
  /// generation request.
  final String jobId;

  StartPolicyGenerationResponse({
    required this.jobId,
  });

  factory StartPolicyGenerationResponse.fromJson(Map<String, dynamic> json) {
    return StartPolicyGenerationResponse(
      jobId: (json['jobId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final jobId = this.jobId;
    return {
      'jobId': jobId,
    };
  }
}

/// The response to the request.
///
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

/// The response to the request.
///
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
class ValidatePolicyResponse {
  /// The list of findings in a policy returned by IAM Access Analyzer based on
  /// its suite of policy checks.
  final List<ValidatePolicyFinding> findings;

  /// A token used for pagination of results returned.
  final String? nextToken;

  ValidatePolicyResponse({
    required this.findings,
    this.nextToken,
  });

  factory ValidatePolicyResponse.fromJson(Map<String, dynamic> json) {
    return ValidatePolicyResponse(
      findings: ((json['findings'] as List?) ?? const [])
          .nonNulls
          .map((e) => ValidatePolicyFinding.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final findings = this.findings;
    final nextToken = this.nextToken;
    return {
      'findings': findings,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// The response to the request to create an analyzer.
///
/// @nodoc
class CreateAnalyzerResponse {
  /// The ARN of the analyzer that was created by the request.
  final String? arn;

  CreateAnalyzerResponse({
    this.arn,
  });

  factory CreateAnalyzerResponse.fromJson(Map<String, dynamic> json) {
    return CreateAnalyzerResponse(
      arn: json['arn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    return {
      if (arn != null) 'arn': arn,
    };
  }
}

/// The response to the request.
///
/// @nodoc
class GetAnalyzerResponse {
  /// An <code>AnalyzerSummary</code> object that contains information about the
  /// analyzer.
  final AnalyzerSummary analyzer;

  GetAnalyzerResponse({
    required this.analyzer,
  });

  factory GetAnalyzerResponse.fromJson(Map<String, dynamic> json) {
    return GetAnalyzerResponse(
      analyzer: AnalyzerSummary.fromJson(
          (json['analyzer'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final analyzer = this.analyzer;
    return {
      'analyzer': analyzer,
    };
  }
}

/// @nodoc
class UpdateAnalyzerResponse {
  final AnalyzerConfiguration? configuration;

  UpdateAnalyzerResponse({
    this.configuration,
  });

  factory UpdateAnalyzerResponse.fromJson(Map<String, dynamic> json) {
    return UpdateAnalyzerResponse(
      configuration: json['configuration'] != null
          ? AnalyzerConfiguration.fromJson(
              json['configuration'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final configuration = this.configuration;
    return {
      if (configuration != null) 'configuration': configuration,
    };
  }
}

/// The response to the request.
///
/// @nodoc
class ListAnalyzersResponse {
  /// The analyzers retrieved.
  final List<AnalyzerSummary> analyzers;

  /// A token used for pagination of results returned.
  final String? nextToken;

  ListAnalyzersResponse({
    required this.analyzers,
    this.nextToken,
  });

  factory ListAnalyzersResponse.fromJson(Map<String, dynamic> json) {
    return ListAnalyzersResponse(
      analyzers: ((json['analyzers'] as List?) ?? const [])
          .nonNulls
          .map((e) => AnalyzerSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final analyzers = this.analyzers;
    final nextToken = this.nextToken;
    return {
      'analyzers': analyzers,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// The response to the request.
///
/// @nodoc
class GetArchiveRuleResponse {
  final ArchiveRuleSummary archiveRule;

  GetArchiveRuleResponse({
    required this.archiveRule,
  });

  factory GetArchiveRuleResponse.fromJson(Map<String, dynamic> json) {
    return GetArchiveRuleResponse(
      archiveRule: ArchiveRuleSummary.fromJson(
          (json['archiveRule'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final archiveRule = this.archiveRule;
    return {
      'archiveRule': archiveRule,
    };
  }
}

/// The response to the request.
///
/// @nodoc
class ListArchiveRulesResponse {
  /// A list of archive rules created for the specified analyzer.
  final List<ArchiveRuleSummary> archiveRules;

  /// A token used for pagination of results returned.
  final String? nextToken;

  ListArchiveRulesResponse({
    required this.archiveRules,
    this.nextToken,
  });

  factory ListArchiveRulesResponse.fromJson(Map<String, dynamic> json) {
    return ListArchiveRulesResponse(
      archiveRules: ((json['archiveRules'] as List?) ?? const [])
          .nonNulls
          .map((e) => ArchiveRuleSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final archiveRules = this.archiveRules;
    final nextToken = this.nextToken;
    return {
      'archiveRules': archiveRules,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// Contains information about an archive rule. Archive rules automatically
/// archive new findings that meet the criteria you define when you create the
/// rule.
///
/// @nodoc
class ArchiveRuleSummary {
  /// The time at which the archive rule was created.
  final DateTime createdAt;

  /// A filter used to define the archive rule.
  final Map<String, Criterion> filter;

  /// The name of the archive rule.
  final String ruleName;

  /// The time at which the archive rule was last updated.
  final DateTime updatedAt;

  ArchiveRuleSummary({
    required this.createdAt,
    required this.filter,
    required this.ruleName,
    required this.updatedAt,
  });

  factory ArchiveRuleSummary.fromJson(Map<String, dynamic> json) {
    return ArchiveRuleSummary(
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      filter: ((json['filter'] as Map<String, dynamic>?) ??
              const <String, dynamic>{})
          .map((k, e) =>
              MapEntry(k, Criterion.fromJson(e as Map<String, dynamic>))),
      ruleName: (json['ruleName'] as String?) ?? '',
      updatedAt: nonNullableTimeStampFromJson(json['updatedAt'] ?? 0),
    );
  }

  Map<String, dynamic> toJson() {
    final createdAt = this.createdAt;
    final filter = this.filter;
    final ruleName = this.ruleName;
    final updatedAt = this.updatedAt;
    return {
      'createdAt': iso8601ToJson(createdAt),
      'filter': filter,
      'ruleName': ruleName,
      'updatedAt': iso8601ToJson(updatedAt),
    };
  }
}

/// The criteria to use in the filter that defines the archive rule. For more
/// information on available filter keys, see <a
/// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-reference-filter-keys.html">IAM
/// Access Analyzer filter keys</a>.
///
/// @nodoc
class Criterion {
  /// A "contains" operator to match for the filter used to create the rule.
  final List<String>? contains;

  /// An "equals" operator to match for the filter used to create the rule.
  final List<String>? eq;

  /// An "exists" operator to match for the filter used to create the rule.
  final bool? exists;

  /// A "not equals" operator to match for the filter used to create the rule.
  final List<String>? neq;

  Criterion({
    this.contains,
    this.eq,
    this.exists,
    this.neq,
  });

  factory Criterion.fromJson(Map<String, dynamic> json) {
    return Criterion(
      contains: (json['contains'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      eq: (json['eq'] as List?)?.nonNulls.map((e) => e as String).toList(),
      exists: json['exists'] as bool?,
      neq: (json['neq'] as List?)?.nonNulls.map((e) => e as String).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final contains = this.contains;
    final eq = this.eq;
    final exists = this.exists;
    final neq = this.neq;
    return {
      if (contains != null) 'contains': contains,
      if (eq != null) 'eq': eq,
      if (exists != null) 'exists': exists,
      if (neq != null) 'neq': neq,
    };
  }
}

/// Contains information about the analyzer.
///
/// @nodoc
class AnalyzerSummary {
  /// The ARN of the analyzer.
  final String arn;

  /// A timestamp for the time at which the analyzer was created.
  final DateTime createdAt;

  /// The name of the analyzer.
  final String name;

  /// The status of the analyzer. An <code>Active</code> analyzer successfully
  /// monitors supported resources and generates new findings. The analyzer is
  /// <code>Disabled</code> when a user action, such as removing trusted access
  /// for Identity and Access Management Access Analyzer from Organizations,
  /// causes the analyzer to stop generating new findings. The status is
  /// <code>Creating</code> when the analyzer creation is in progress and
  /// <code>Failed</code> when the analyzer creation has failed.
  final AnalyzerStatus status;

  /// The type represents the zone of trust or scope for the analyzer.
  final Type type;

  /// Specifies if the analyzer is an external access, unused access, or internal
  /// access analyzer. The <a
  /// href="https://docs.aws.amazon.com/access-analyzer/latest/APIReference/API_GetAnalyzer.html">GetAnalyzer</a>
  /// action includes this property in its response if a configuration is
  /// specified, while the <a
  /// href="https://docs.aws.amazon.com/access-analyzer/latest/APIReference/API_ListAnalyzers.html">ListAnalyzers</a>
  /// action omits it.
  final AnalyzerConfiguration? configuration;

  /// The resource that was most recently analyzed by the analyzer.
  final String? lastResourceAnalyzed;

  /// The time at which the most recently analyzed resource was analyzed.
  final DateTime? lastResourceAnalyzedAt;

  /// The service principal that manages this analyzer (for example,
  /// <code>securityhubv2.amazonaws.com</code>). This field is only present for
  /// service-linked analyzers and is not included for customer-managed analyzers.
  final String? managedBy;

  /// The <code>statusReason</code> provides more details about the current status
  /// of the analyzer. For example, if the creation for the analyzer fails, a
  /// <code>Failed</code> status is returned. For an analyzer with organization as
  /// the type, this failure can be due to an issue with creating the
  /// service-linked roles required in the member accounts of the Amazon Web
  /// Services organization.
  final StatusReason? statusReason;

  /// An array of key-value pairs applied to the analyzer. The key-value pairs
  /// consist of the set of Unicode letters, digits, whitespace, <code>_</code>,
  /// <code>.</code>, <code>/</code>, <code>=</code>, <code>+</code>, and
  /// <code>-</code>.
  ///
  /// The tag key is a value that is 1 to 128 characters in length and cannot be
  /// prefixed with <code>aws:</code>.
  ///
  /// The tag value is a value that is 0 to 256 characters in length.
  final Map<String, String>? tags;

  AnalyzerSummary({
    required this.arn,
    required this.createdAt,
    required this.name,
    required this.status,
    required this.type,
    this.configuration,
    this.lastResourceAnalyzed,
    this.lastResourceAnalyzedAt,
    this.managedBy,
    this.statusReason,
    this.tags,
  });

  factory AnalyzerSummary.fromJson(Map<String, dynamic> json) {
    return AnalyzerSummary(
      arn: (json['arn'] as String?) ?? '',
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      name: (json['name'] as String?) ?? '',
      status: AnalyzerStatus.fromString((json['status'] as String?) ?? ''),
      type: Type.fromString((json['type'] as String?) ?? ''),
      configuration: json['configuration'] != null
          ? AnalyzerConfiguration.fromJson(
              json['configuration'] as Map<String, dynamic>)
          : null,
      lastResourceAnalyzed: json['lastResourceAnalyzed'] as String?,
      lastResourceAnalyzedAt: timeStampFromJson(json['lastResourceAnalyzedAt']),
      managedBy: json['managedBy'] as String?,
      statusReason: json['statusReason'] != null
          ? StatusReason.fromJson(json['statusReason'] as Map<String, dynamic>)
          : null,
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final createdAt = this.createdAt;
    final name = this.name;
    final status = this.status;
    final type = this.type;
    final configuration = this.configuration;
    final lastResourceAnalyzed = this.lastResourceAnalyzed;
    final lastResourceAnalyzedAt = this.lastResourceAnalyzedAt;
    final managedBy = this.managedBy;
    final statusReason = this.statusReason;
    final tags = this.tags;
    return {
      'arn': arn,
      'createdAt': iso8601ToJson(createdAt),
      'name': name,
      'status': status.value,
      'type': type.value,
      if (configuration != null) 'configuration': configuration,
      if (lastResourceAnalyzed != null)
        'lastResourceAnalyzed': lastResourceAnalyzed,
      if (lastResourceAnalyzedAt != null)
        'lastResourceAnalyzedAt': iso8601ToJson(lastResourceAnalyzedAt),
      if (managedBy != null) 'managedBy': managedBy,
      if (statusReason != null) 'statusReason': statusReason,
      if (tags != null) 'tags': tags,
    };
  }
}

/// @nodoc
class Type {
  static const account = Type._('ACCOUNT');
  static const organization = Type._('ORGANIZATION');
  static const accountUnusedAccess = Type._('ACCOUNT_UNUSED_ACCESS');
  static const organizationUnusedAccess = Type._('ORGANIZATION_UNUSED_ACCESS');
  static const accountInternalAccess = Type._('ACCOUNT_INTERNAL_ACCESS');
  static const organizationInternalAccess =
      Type._('ORGANIZATION_INTERNAL_ACCESS');

  final String value;

  const Type._(this.value);

  static const values = [
    account,
    organization,
    accountUnusedAccess,
    organizationUnusedAccess,
    accountInternalAccess,
    organizationInternalAccess
  ];

  static Type fromString(String value) =>
      values.firstWhere((e) => e.value == value, orElse: () => Type._(value));

  @override
  bool operator ==(other) => other is Type && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AnalyzerStatus {
  static const active = AnalyzerStatus._('ACTIVE');
  static const creating = AnalyzerStatus._('CREATING');
  static const disabled = AnalyzerStatus._('DISABLED');
  static const failed = AnalyzerStatus._('FAILED');

  final String value;

  const AnalyzerStatus._(this.value);

  static const values = [active, creating, disabled, failed];

  static AnalyzerStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AnalyzerStatus._(value));

  @override
  bool operator ==(other) => other is AnalyzerStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Provides more details about the current status of the analyzer. For example,
/// if the creation for the analyzer fails, a <code>Failed</code> status is
/// returned. For an analyzer with organization as the type, this failure can be
/// due to an issue with creating the service-linked roles required in the
/// member accounts of the Amazon Web Services organization.
///
/// @nodoc
class StatusReason {
  /// The reason code for the current status of the analyzer.
  final ReasonCode code;

  StatusReason({
    required this.code,
  });

  factory StatusReason.fromJson(Map<String, dynamic> json) {
    return StatusReason(
      code: ReasonCode.fromString((json['code'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final code = this.code;
    return {
      'code': code.value,
    };
  }
}

/// Contains information about the configuration of an analyzer for an Amazon
/// Web Services organization or account.
///
/// @nodoc
class AnalyzerConfiguration {
  /// Specifies the configuration of an internal access analyzer for an Amazon Web
  /// Services organization or account. This configuration determines how the
  /// analyzer evaluates access within your Amazon Web Services environment.
  final InternalAccessConfiguration? internalAccess;

  /// Specifies the configuration of an unused access analyzer for an Amazon Web
  /// Services organization or account.
  final UnusedAccessConfiguration? unusedAccess;

  AnalyzerConfiguration({
    this.internalAccess,
    this.unusedAccess,
  });

  factory AnalyzerConfiguration.fromJson(Map<String, dynamic> json) {
    return AnalyzerConfiguration(
      internalAccess: json['internalAccess'] != null
          ? InternalAccessConfiguration.fromJson(
              json['internalAccess'] as Map<String, dynamic>)
          : null,
      unusedAccess: json['unusedAccess'] != null
          ? UnusedAccessConfiguration.fromJson(
              json['unusedAccess'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final internalAccess = this.internalAccess;
    final unusedAccess = this.unusedAccess;
    return {
      if (internalAccess != null) 'internalAccess': internalAccess,
      if (unusedAccess != null) 'unusedAccess': unusedAccess,
    };
  }
}

/// Contains information about an unused access analyzer.
///
/// @nodoc
class UnusedAccessConfiguration {
  final AnalysisRule? analysisRule;

  /// The specified access age in days for which to generate findings for unused
  /// access. For example, if you specify 90 days, the analyzer will generate
  /// findings for IAM entities within the accounts of the selected organization
  /// for any access that hasn't been used in 90 or more days since the analyzer's
  /// last scan. You can choose a value between 1 and 365 days.
  final int? unusedAccessAge;

  UnusedAccessConfiguration({
    this.analysisRule,
    this.unusedAccessAge,
  });

  factory UnusedAccessConfiguration.fromJson(Map<String, dynamic> json) {
    return UnusedAccessConfiguration(
      analysisRule: json['analysisRule'] != null
          ? AnalysisRule.fromJson(json['analysisRule'] as Map<String, dynamic>)
          : null,
      unusedAccessAge: json['unusedAccessAge'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final analysisRule = this.analysisRule;
    final unusedAccessAge = this.unusedAccessAge;
    return {
      if (analysisRule != null) 'analysisRule': analysisRule,
      if (unusedAccessAge != null) 'unusedAccessAge': unusedAccessAge,
    };
  }
}

/// Specifies the configuration of an internal access analyzer for an Amazon Web
/// Services organization or account. This configuration determines how the
/// analyzer evaluates internal access within your Amazon Web Services
/// environment.
///
/// @nodoc
class InternalAccessConfiguration {
  /// Contains information about analysis rules for the internal access analyzer.
  /// These rules determine which resources and access patterns will be analyzed.
  final InternalAccessAnalysisRule? analysisRule;

  InternalAccessConfiguration({
    this.analysisRule,
  });

  factory InternalAccessConfiguration.fromJson(Map<String, dynamic> json) {
    return InternalAccessConfiguration(
      analysisRule: json['analysisRule'] != null
          ? InternalAccessAnalysisRule.fromJson(
              json['analysisRule'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final analysisRule = this.analysisRule;
    return {
      if (analysisRule != null) 'analysisRule': analysisRule,
    };
  }
}

/// Contains information about analysis rules for the internal access analyzer.
/// Analysis rules determine which entities will generate findings based on the
/// criteria you define when you create the rule.
///
/// @nodoc
class InternalAccessAnalysisRule {
  /// A list of rules for the internal access analyzer containing criteria to
  /// include in analysis. Only resources that meet the rule criteria will
  /// generate findings.
  final List<InternalAccessAnalysisRuleCriteria>? inclusions;

  InternalAccessAnalysisRule({
    this.inclusions,
  });

  factory InternalAccessAnalysisRule.fromJson(Map<String, dynamic> json) {
    return InternalAccessAnalysisRule(
      inclusions: (json['inclusions'] as List?)
          ?.nonNulls
          .map((e) => InternalAccessAnalysisRuleCriteria.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final inclusions = this.inclusions;
    return {
      if (inclusions != null) 'inclusions': inclusions,
    };
  }
}

/// The criteria for an analysis rule for an internal access analyzer.
///
/// @nodoc
class InternalAccessAnalysisRuleCriteria {
  /// A list of Amazon Web Services account IDs to apply to the internal access
  /// analysis rule criteria. Account IDs can only be applied to the analysis rule
  /// criteria for organization-level analyzers.
  final List<String>? accountIds;

  /// A list of resource ARNs to apply to the internal access analysis rule
  /// criteria. The analyzer will only generate findings for resources that match
  /// these ARNs.
  final List<String>? resourceArns;

  /// A list of resource types to apply to the internal access analysis rule
  /// criteria. The analyzer will only generate findings for resources of these
  /// types. These resource types are currently supported for internal access
  /// analyzers:
  ///
  /// <ul>
  /// <li>
  /// <code>AWS::S3::Bucket</code>
  /// </li>
  /// <li>
  /// <code>AWS::RDS::DBSnapshot</code>
  /// </li>
  /// <li>
  /// <code>AWS::RDS::DBClusterSnapshot</code>
  /// </li>
  /// <li>
  /// <code>AWS::S3Express::DirectoryBucket</code>
  /// </li>
  /// <li>
  /// <code>AWS::DynamoDB::Table</code>
  /// </li>
  /// <li>
  /// <code>AWS::DynamoDB::Stream</code>
  /// </li>
  /// </ul>
  final List<ResourceType>? resourceTypes;

  InternalAccessAnalysisRuleCriteria({
    this.accountIds,
    this.resourceArns,
    this.resourceTypes,
  });

  factory InternalAccessAnalysisRuleCriteria.fromJson(
      Map<String, dynamic> json) {
    return InternalAccessAnalysisRuleCriteria(
      accountIds: (json['accountIds'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      resourceArns: (json['resourceArns'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      resourceTypes: (json['resourceTypes'] as List?)
          ?.nonNulls
          .map((e) => ResourceType.fromString((e as String)))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final accountIds = this.accountIds;
    final resourceArns = this.resourceArns;
    final resourceTypes = this.resourceTypes;
    return {
      if (accountIds != null) 'accountIds': accountIds,
      if (resourceArns != null) 'resourceArns': resourceArns,
      if (resourceTypes != null)
        'resourceTypes': resourceTypes.map((e) => e.value).toList(),
    };
  }
}

/// @nodoc
class ResourceType {
  static const awsS3Bucket = ResourceType._('AWS::S3::Bucket');
  static const awsIamRole = ResourceType._('AWS::IAM::Role');
  static const awsSqsQueue = ResourceType._('AWS::SQS::Queue');
  static const awsLambdaFunction = ResourceType._('AWS::Lambda::Function');
  static const awsLambdaLayerVersion =
      ResourceType._('AWS::Lambda::LayerVersion');
  static const awsKmsKey = ResourceType._('AWS::KMS::Key');
  static const awsSecretsManagerSecret =
      ResourceType._('AWS::SecretsManager::Secret');
  static const awsEfsFileSystem = ResourceType._('AWS::EFS::FileSystem');
  static const awsEc2Snapshot = ResourceType._('AWS::EC2::Snapshot');
  static const awsEcrRepository = ResourceType._('AWS::ECR::Repository');
  static const awsRdsDBSnapshot = ResourceType._('AWS::RDS::DBSnapshot');
  static const awsRdsDBClusterSnapshot =
      ResourceType._('AWS::RDS::DBClusterSnapshot');
  static const awsSnsTopic = ResourceType._('AWS::SNS::Topic');
  static const awsS3ExpressDirectoryBucket =
      ResourceType._('AWS::S3Express::DirectoryBucket');
  static const awsDynamoDBTable = ResourceType._('AWS::DynamoDB::Table');
  static const awsDynamoDBStream = ResourceType._('AWS::DynamoDB::Stream');
  static const awsIamUser = ResourceType._('AWS::IAM::User');

  final String value;

  const ResourceType._(this.value);

  static const values = [
    awsS3Bucket,
    awsIamRole,
    awsSqsQueue,
    awsLambdaFunction,
    awsLambdaLayerVersion,
    awsKmsKey,
    awsSecretsManagerSecret,
    awsEfsFileSystem,
    awsEc2Snapshot,
    awsEcrRepository,
    awsRdsDBSnapshot,
    awsRdsDBClusterSnapshot,
    awsSnsTopic,
    awsS3ExpressDirectoryBucket,
    awsDynamoDBTable,
    awsDynamoDBStream,
    awsIamUser
  ];

  static ResourceType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ResourceType._(value));

  @override
  bool operator ==(other) => other is ResourceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about analysis rules for the analyzer. Analysis rules
/// determine which entities will generate findings based on the criteria you
/// define when you create the rule.
///
/// @nodoc
class AnalysisRule {
  /// A list of rules for the analyzer containing criteria to exclude from
  /// analysis. Entities that meet the rule criteria will not generate findings.
  final List<AnalysisRuleCriteria>? exclusions;

  AnalysisRule({
    this.exclusions,
  });

  factory AnalysisRule.fromJson(Map<String, dynamic> json) {
    return AnalysisRule(
      exclusions: (json['exclusions'] as List?)
          ?.nonNulls
          .map((e) => AnalysisRuleCriteria.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final exclusions = this.exclusions;
    return {
      if (exclusions != null) 'exclusions': exclusions,
    };
  }
}

/// The criteria for an analysis rule for an analyzer. The criteria determine
/// which entities will generate findings.
///
/// @nodoc
class AnalysisRuleCriteria {
  /// A list of Amazon Web Services account IDs to apply to the analysis rule
  /// criteria. The accounts cannot include the organization analyzer owner
  /// account. Account IDs can only be applied to the analysis rule criteria for
  /// organization-level analyzers. The list cannot include more than 2,000
  /// account IDs.
  final List<String>? accountIds;

  /// An array of key-value pairs to match for your resources. You can use the set
  /// of Unicode letters, digits, whitespace, <code>_</code>, <code>.</code>,
  /// <code>/</code>, <code>=</code>, <code>+</code>, and <code>-</code>.
  ///
  /// For the tag key, you can specify a value that is 1 to 128 characters in
  /// length and cannot be prefixed with <code>aws:</code>.
  ///
  /// For the tag value, you can specify a value that is 0 to 256 characters in
  /// length. If the specified tag value is 0 characters, the rule is applied to
  /// all principals with the specified tag key.
  final List<Map<String, String>>? resourceTags;

  AnalysisRuleCriteria({
    this.accountIds,
    this.resourceTags,
  });

  factory AnalysisRuleCriteria.fromJson(Map<String, dynamic> json) {
    return AnalysisRuleCriteria(
      accountIds: (json['accountIds'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      resourceTags: (json['resourceTags'] as List?)
          ?.nonNulls
          .map((e) => (e as Map<String, dynamic>)
              .map((k, e) => MapEntry(k, e as String)))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final accountIds = this.accountIds;
    final resourceTags = this.resourceTags;
    return {
      if (accountIds != null) 'accountIds': accountIds,
      if (resourceTags != null) 'resourceTags': resourceTags,
    };
  }
}

/// @nodoc
class ReasonCode {
  static const awsServiceAccessDisabled =
      ReasonCode._('AWS_SERVICE_ACCESS_DISABLED');
  static const delegatedAdministratorDeregistered =
      ReasonCode._('DELEGATED_ADMINISTRATOR_DEREGISTERED');
  static const organizationDeleted = ReasonCode._('ORGANIZATION_DELETED');
  static const serviceLinkedRoleCreationFailed =
      ReasonCode._('SERVICE_LINKED_ROLE_CREATION_FAILED');

  final String value;

  const ReasonCode._(this.value);

  static const values = [
    awsServiceAccessDisabled,
    delegatedAdministratorDeregistered,
    organizationDeleted,
    serviceLinkedRoleCreationFailed
  ];

  static ReasonCode fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ReasonCode._(value));

  @override
  bool operator ==(other) => other is ReasonCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// An criterion statement in an archive rule. Each archive rule may have
/// multiple criteria.
///
/// @nodoc
class InlineArchiveRule {
  /// The condition and values for a criterion.
  final Map<String, Criterion> filter;

  /// The name of the rule.
  final String ruleName;

  InlineArchiveRule({
    required this.filter,
    required this.ruleName,
  });

  Map<String, dynamic> toJson() {
    final filter = this.filter;
    final ruleName = this.ruleName;
    return {
      'filter': filter,
      'ruleName': ruleName,
    };
  }
}

/// A finding in a policy. Each finding is an actionable recommendation that can
/// be used to improve the policy.
///
/// @nodoc
class ValidatePolicyFinding {
  /// A localized message that explains the finding and provides guidance on how
  /// to address it.
  final String findingDetails;

  /// The impact of the finding.
  ///
  /// Security warnings report when the policy allows access that we consider
  /// overly permissive.
  ///
  /// Errors report when a part of the policy is not functional.
  ///
  /// Warnings report non-security issues when a policy does not conform to policy
  /// writing best practices.
  ///
  /// Suggestions recommend stylistic improvements in the policy that do not
  /// impact access.
  final ValidatePolicyFindingType findingType;

  /// The issue code provides an identifier of the issue associated with this
  /// finding.
  final String issueCode;

  /// A link to additional documentation about the type of finding.
  final String learnMoreLink;

  /// The list of locations in the policy document that are related to the
  /// finding. The issue code provides a summary of an issue identified by the
  /// finding.
  final List<Location> locations;

  ValidatePolicyFinding({
    required this.findingDetails,
    required this.findingType,
    required this.issueCode,
    required this.learnMoreLink,
    required this.locations,
  });

  factory ValidatePolicyFinding.fromJson(Map<String, dynamic> json) {
    return ValidatePolicyFinding(
      findingDetails: (json['findingDetails'] as String?) ?? '',
      findingType: ValidatePolicyFindingType.fromString(
          (json['findingType'] as String?) ?? ''),
      issueCode: (json['issueCode'] as String?) ?? '',
      learnMoreLink: (json['learnMoreLink'] as String?) ?? '',
      locations: ((json['locations'] as List?) ?? const [])
          .nonNulls
          .map((e) => Location.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final findingDetails = this.findingDetails;
    final findingType = this.findingType;
    final issueCode = this.issueCode;
    final learnMoreLink = this.learnMoreLink;
    final locations = this.locations;
    return {
      'findingDetails': findingDetails,
      'findingType': findingType.value,
      'issueCode': issueCode,
      'learnMoreLink': learnMoreLink,
      'locations': locations,
    };
  }
}

/// @nodoc
class ValidatePolicyFindingType {
  static const error = ValidatePolicyFindingType._('ERROR');
  static const securityWarning =
      ValidatePolicyFindingType._('SECURITY_WARNING');
  static const suggestion = ValidatePolicyFindingType._('SUGGESTION');
  static const warning = ValidatePolicyFindingType._('WARNING');

  final String value;

  const ValidatePolicyFindingType._(this.value);

  static const values = [error, securityWarning, suggestion, warning];

  static ValidatePolicyFindingType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ValidatePolicyFindingType._(value));

  @override
  bool operator ==(other) =>
      other is ValidatePolicyFindingType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A location in a policy that is represented as a path through the JSON
/// representation and a corresponding span.
///
/// @nodoc
class Location {
  /// A path in a policy, represented as a sequence of path elements.
  final List<PathElement> path;

  /// A span in a policy.
  final Span span;

  Location({
    required this.path,
    required this.span,
  });

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      path: ((json['path'] as List?) ?? const [])
          .nonNulls
          .map((e) => PathElement.fromJson(e as Map<String, dynamic>))
          .toList(),
      span: Span.fromJson(
          (json['span'] as Map<String, dynamic>?) ?? const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final path = this.path;
    final span = this.span;
    return {
      'path': path,
      'span': span,
    };
  }
}

/// A span in a policy. The span consists of a start position (inclusive) and
/// end position (exclusive).
///
/// @nodoc
class Span {
  /// The end position of the span (exclusive).
  final Position end;

  /// The start position of the span (inclusive).
  final Position start;

  Span({
    required this.end,
    required this.start,
  });

  factory Span.fromJson(Map<String, dynamic> json) {
    return Span(
      end: Position.fromJson(
          (json['end'] as Map<String, dynamic>?) ?? const <String, dynamic>{}),
      start: Position.fromJson((json['start'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final end = this.end;
    final start = this.start;
    return {
      'end': end,
      'start': start,
    };
  }
}

/// A position in a policy.
///
/// @nodoc
class Position {
  /// The column of the position, starting from 0.
  final int column;

  /// The line of the position, starting from 1.
  final int line;

  /// The offset within the policy that corresponds to the position, starting from
  /// 0.
  final int offset;

  Position({
    required this.column,
    required this.line,
    required this.offset,
  });

  factory Position.fromJson(Map<String, dynamic> json) {
    return Position(
      column: (json['column'] as int?) ?? 0,
      line: (json['line'] as int?) ?? 0,
      offset: (json['offset'] as int?) ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    final column = this.column;
    final line = this.line;
    final offset = this.offset;
    return {
      'column': column,
      'line': line,
      'offset': offset,
    };
  }
}

/// A single element in a path through the JSON representation of a policy.
///
/// @nodoc
class PathElement {
  /// Refers to an index in a JSON array.
  final int? index;

  /// Refers to a key in a JSON object.
  final String? key;

  /// Refers to a substring of a literal string in a JSON object.
  final Substring? substring;

  /// Refers to the value associated with a given key in a JSON object.
  final String? value;

  PathElement({
    this.index,
    this.key,
    this.substring,
    this.value,
  });

  factory PathElement.fromJson(Map<String, dynamic> json) {
    return PathElement(
      index: json['index'] as int?,
      key: json['key'] as String?,
      substring: json['substring'] != null
          ? Substring.fromJson(json['substring'] as Map<String, dynamic>)
          : null,
      value: json['value'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final index = this.index;
    final key = this.key;
    final substring = this.substring;
    final value = this.value;
    return {
      if (index != null) 'index': index,
      if (key != null) 'key': key,
      if (substring != null) 'substring': substring,
      if (value != null) 'value': value,
    };
  }
}

/// A reference to a substring of a literal string in a JSON document.
///
/// @nodoc
class Substring {
  /// The length of the substring.
  final int length;

  /// The start index of the substring, starting from 0.
  final int start;

  Substring({
    required this.length,
    required this.start,
  });

  factory Substring.fromJson(Map<String, dynamic> json) {
    return Substring(
      length: (json['length'] as int?) ?? 0,
      start: (json['start'] as int?) ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    final length = this.length;
    final start = this.start;
    return {
      'length': length,
      'start': start,
    };
  }
}

/// @nodoc
class Locale {
  static const de = Locale._('DE');
  static const en = Locale._('EN');
  static const es = Locale._('ES');
  static const fr = Locale._('FR');
  static const it = Locale._('IT');
  static const ja = Locale._('JA');
  static const ko = Locale._('KO');
  static const ptBr = Locale._('PT_BR');
  static const zhCn = Locale._('ZH_CN');
  static const zhTw = Locale._('ZH_TW');

  final String value;

  const Locale._(this.value);

  static const values = [de, en, es, fr, it, ja, ko, ptBr, zhCn, zhTw];

  static Locale fromString(String value) =>
      values.firstWhere((e) => e.value == value, orElse: () => Locale._(value));

  @override
  bool operator ==(other) => other is Locale && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class PolicyType {
  static const identityPolicy = PolicyType._('IDENTITY_POLICY');
  static const resourcePolicy = PolicyType._('RESOURCE_POLICY');
  static const serviceControlPolicy = PolicyType._('SERVICE_CONTROL_POLICY');
  static const resourceControlPolicy = PolicyType._('RESOURCE_CONTROL_POLICY');

  final String value;

  const PolicyType._(this.value);

  static const values = [
    identityPolicy,
    resourcePolicy,
    serviceControlPolicy,
    resourceControlPolicy
  ];

  static PolicyType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => PolicyType._(value));

  @override
  bool operator ==(other) => other is PolicyType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ValidatePolicyResourceType {
  static const awsS3Bucket = ValidatePolicyResourceType._('AWS::S3::Bucket');
  static const awsS3AccessPoint =
      ValidatePolicyResourceType._('AWS::S3::AccessPoint');
  static const awsS3MultiRegionAccessPoint =
      ValidatePolicyResourceType._('AWS::S3::MultiRegionAccessPoint');
  static const awsS3ObjectLambdaAccessPoint =
      ValidatePolicyResourceType._('AWS::S3ObjectLambda::AccessPoint');
  static const awsIamAssumeRolePolicyDocument =
      ValidatePolicyResourceType._('AWS::IAM::AssumeRolePolicyDocument');
  static const awsDynamoDBTable =
      ValidatePolicyResourceType._('AWS::DynamoDB::Table');

  final String value;

  const ValidatePolicyResourceType._(this.value);

  static const values = [
    awsS3Bucket,
    awsS3AccessPoint,
    awsS3MultiRegionAccessPoint,
    awsS3ObjectLambdaAccessPoint,
    awsIamAssumeRolePolicyDocument,
    awsDynamoDBTable
  ];

  static ValidatePolicyResourceType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ValidatePolicyResourceType._(value));

  @override
  bool operator ==(other) =>
      other is ValidatePolicyResourceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class FindingStatusUpdate {
  static const active = FindingStatusUpdate._('ACTIVE');
  static const archived = FindingStatusUpdate._('ARCHIVED');

  final String value;

  const FindingStatusUpdate._(this.value);

  static const values = [active, archived];

  static FindingStatusUpdate fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => FindingStatusUpdate._(value));

  @override
  bool operator ==(other) =>
      other is FindingStatusUpdate && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains the ARN details about the IAM entity for which the policy is
/// generated.
///
/// @nodoc
class PolicyGenerationDetails {
  /// The ARN of the IAM entity (user or role) for which you are generating a
  /// policy.
  final String principalArn;

  PolicyGenerationDetails({
    required this.principalArn,
  });

  Map<String, dynamic> toJson() {
    final principalArn = this.principalArn;
    return {
      'principalArn': principalArn,
    };
  }
}

/// Contains information about CloudTrail access.
///
/// @nodoc
class CloudTrailDetails {
  /// The ARN of the service role that IAM Access Analyzer uses to access your
  /// CloudTrail trail and service last accessed information.
  final String accessRole;

  /// The start of the time range for which IAM Access Analyzer reviews your
  /// CloudTrail events. Events with a timestamp before this time are not
  /// considered to generate a policy.
  final DateTime startTime;

  /// A <code>Trail</code> object that contains settings for a trail.
  final List<Trail> trails;

  /// The end of the time range for which IAM Access Analyzer reviews your
  /// CloudTrail events. Events with a timestamp after this time are not
  /// considered to generate a policy. If this is not included in the request, the
  /// default value is the current time.
  final DateTime? endTime;

  CloudTrailDetails({
    required this.accessRole,
    required this.startTime,
    required this.trails,
    this.endTime,
  });

  Map<String, dynamic> toJson() {
    final accessRole = this.accessRole;
    final startTime = this.startTime;
    final trails = this.trails;
    final endTime = this.endTime;
    return {
      'accessRole': accessRole,
      'startTime': iso8601ToJson(startTime),
      'trails': trails,
      if (endTime != null) 'endTime': iso8601ToJson(endTime),
    };
  }
}

/// Contains details about the CloudTrail trail being analyzed to generate a
/// policy.
///
/// @nodoc
class Trail {
  /// Specifies the ARN of the trail. The format of a trail ARN is
  /// <code>arn:aws:cloudtrail:us-east-2:123456789012:trail/MyTrail</code>.
  final String cloudTrailArn;

  /// Possible values are <code>true</code> or <code>false</code>. If set to
  /// <code>true</code>, IAM Access Analyzer retrieves CloudTrail data from all
  /// regions to analyze and generate a policy.
  final bool? allRegions;

  /// A list of regions to get CloudTrail data from and analyze to generate a
  /// policy.
  final List<String>? regions;

  Trail({
    required this.cloudTrailArn,
    this.allRegions,
    this.regions,
  });

  Map<String, dynamic> toJson() {
    final cloudTrailArn = this.cloudTrailArn;
    final allRegions = this.allRegions;
    final regions = this.regions;
    return {
      'cloudTrailArn': cloudTrailArn,
      if (allRegions != null) 'allRegions': allRegions,
      if (regions != null) 'regions': regions,
    };
  }
}

/// Contains details about the policy generation status and properties.
///
/// @nodoc
class PolicyGeneration {
  /// The <code>JobId</code> that is returned by the
  /// <code>StartPolicyGeneration</code> operation. The <code>JobId</code> can be
  /// used with <code>GetGeneratedPolicy</code> to retrieve the generated policies
  /// or used with <code>CancelPolicyGeneration</code> to cancel the policy
  /// generation request.
  final String jobId;

  /// The ARN of the IAM entity (user or role) for which you are generating a
  /// policy.
  final String principalArn;

  /// A timestamp of when the policy generation started.
  final DateTime startedOn;

  /// The status of the policy generation request.
  final JobStatus status;

  /// A timestamp of when the policy generation was completed.
  final DateTime? completedOn;

  PolicyGeneration({
    required this.jobId,
    required this.principalArn,
    required this.startedOn,
    required this.status,
    this.completedOn,
  });

  factory PolicyGeneration.fromJson(Map<String, dynamic> json) {
    return PolicyGeneration(
      jobId: (json['jobId'] as String?) ?? '',
      principalArn: (json['principalArn'] as String?) ?? '',
      startedOn: nonNullableTimeStampFromJson(json['startedOn'] ?? 0),
      status: JobStatus.fromString((json['status'] as String?) ?? ''),
      completedOn: timeStampFromJson(json['completedOn']),
    );
  }

  Map<String, dynamic> toJson() {
    final jobId = this.jobId;
    final principalArn = this.principalArn;
    final startedOn = this.startedOn;
    final status = this.status;
    final completedOn = this.completedOn;
    return {
      'jobId': jobId,
      'principalArn': principalArn,
      'startedOn': iso8601ToJson(startedOn),
      'status': status.value,
      if (completedOn != null) 'completedOn': iso8601ToJson(completedOn),
    };
  }
}

/// @nodoc
class JobStatus {
  static const inProgress = JobStatus._('IN_PROGRESS');
  static const succeeded = JobStatus._('SUCCEEDED');
  static const failed = JobStatus._('FAILED');
  static const canceled = JobStatus._('CANCELED');

  final String value;

  const JobStatus._(this.value);

  static const values = [inProgress, succeeded, failed, canceled];

  static JobStatus fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => JobStatus._(value));

  @override
  bool operator ==(other) => other is JobStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about a finding.
///
/// @nodoc
class FindingSummaryV2 {
  /// The time at which the resource-based policy or IAM entity that generated the
  /// finding was analyzed.
  final DateTime analyzedAt;

  /// The time at which the finding was created.
  final DateTime createdAt;

  /// The ID of the finding.
  final String id;

  /// The Amazon Web Services account ID that owns the resource.
  final String resourceOwnerAccount;

  /// The type of the resource that the external principal has access to.
  final ResourceType resourceType;

  /// The status of the finding.
  final FindingStatus status;

  /// The time at which the finding was most recently updated.
  final DateTime updatedAt;

  /// The error that resulted in an Error finding.
  final String? error;

  /// The type of the access finding. For external access analyzers, the type is
  /// <code>ExternalAccess</code>. For unused access analyzers, the type can be
  /// <code>UnusedIAMRole</code>, <code>UnusedIAMUserAccessKey</code>,
  /// <code>UnusedIAMUserPassword</code>, or <code>UnusedPermission</code>. For
  /// internal access analyzers, the type is <code>InternalAccess</code>.
  final FindingType? findingType;

  /// The resource that the external principal has access to.
  final String? resource;

  FindingSummaryV2({
    required this.analyzedAt,
    required this.createdAt,
    required this.id,
    required this.resourceOwnerAccount,
    required this.resourceType,
    required this.status,
    required this.updatedAt,
    this.error,
    this.findingType,
    this.resource,
  });

  factory FindingSummaryV2.fromJson(Map<String, dynamic> json) {
    return FindingSummaryV2(
      analyzedAt: nonNullableTimeStampFromJson(json['analyzedAt'] ?? 0),
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      id: (json['id'] as String?) ?? '',
      resourceOwnerAccount: (json['resourceOwnerAccount'] as String?) ?? '',
      resourceType:
          ResourceType.fromString((json['resourceType'] as String?) ?? ''),
      status: FindingStatus.fromString((json['status'] as String?) ?? ''),
      updatedAt: nonNullableTimeStampFromJson(json['updatedAt'] ?? 0),
      error: json['error'] as String?,
      findingType:
          (json['findingType'] as String?)?.let(FindingType.fromString),
      resource: json['resource'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final analyzedAt = this.analyzedAt;
    final createdAt = this.createdAt;
    final id = this.id;
    final resourceOwnerAccount = this.resourceOwnerAccount;
    final resourceType = this.resourceType;
    final status = this.status;
    final updatedAt = this.updatedAt;
    final error = this.error;
    final findingType = this.findingType;
    final resource = this.resource;
    return {
      'analyzedAt': iso8601ToJson(analyzedAt),
      'createdAt': iso8601ToJson(createdAt),
      'id': id,
      'resourceOwnerAccount': resourceOwnerAccount,
      'resourceType': resourceType.value,
      'status': status.value,
      'updatedAt': iso8601ToJson(updatedAt),
      if (error != null) 'error': error,
      if (findingType != null) 'findingType': findingType.value,
      if (resource != null) 'resource': resource,
    };
  }
}

/// @nodoc
class FindingStatus {
  static const active = FindingStatus._('ACTIVE');
  static const archived = FindingStatus._('ARCHIVED');
  static const resolved = FindingStatus._('RESOLVED');

  final String value;

  const FindingStatus._(this.value);

  static const values = [active, archived, resolved];

  static FindingStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => FindingStatus._(value));

  @override
  bool operator ==(other) => other is FindingStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class FindingType {
  static const externalAccess = FindingType._('ExternalAccess');
  static const unusedIAMRole = FindingType._('UnusedIAMRole');
  static const unusedIAMUserAccessKey = FindingType._('UnusedIAMUserAccessKey');
  static const unusedIAMUserPassword = FindingType._('UnusedIAMUserPassword');
  static const unusedPermission = FindingType._('UnusedPermission');
  static const internalAccess = FindingType._('InternalAccess');

  final String value;

  const FindingType._(this.value);

  static const values = [
    externalAccess,
    unusedIAMRole,
    unusedIAMUserAccessKey,
    unusedIAMUserPassword,
    unusedPermission,
    internalAccess
  ];

  static FindingType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => FindingType._(value));

  @override
  bool operator ==(other) => other is FindingType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The criteria used to sort.
///
/// @nodoc
class SortCriteria {
  /// The name of the attribute to sort on.
  final String? attributeName;

  /// The sort order, ascending or descending.
  final OrderBy? orderBy;

  SortCriteria({
    this.attributeName,
    this.orderBy,
  });

  Map<String, dynamic> toJson() {
    final attributeName = this.attributeName;
    final orderBy = this.orderBy;
    return {
      if (attributeName != null) 'attributeName': attributeName,
      if (orderBy != null) 'orderBy': orderBy.value,
    };
  }
}

/// @nodoc
class OrderBy {
  static const asc = OrderBy._('ASC');
  static const desc = OrderBy._('DESC');

  final String value;

  const OrderBy._(this.value);

  static const values = [asc, desc];

  static OrderBy fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => OrderBy._(value));

  @override
  bool operator ==(other) => other is OrderBy && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about a finding.
///
/// @nodoc
class FindingSummary {
  /// The time at which the resource-based policy that generated the finding was
  /// analyzed.
  final DateTime analyzedAt;

  /// The condition in the analyzed policy statement that resulted in a finding.
  final Map<String, String> condition;

  /// The time at which the finding was created.
  final DateTime createdAt;

  /// The ID of the finding.
  final String id;

  /// The Amazon Web Services account ID that owns the resource.
  final String resourceOwnerAccount;

  /// The type of the resource that the external principal has access to.
  final ResourceType resourceType;

  /// The status of the finding.
  final FindingStatus status;

  /// The time at which the finding was most recently updated.
  final DateTime updatedAt;

  /// The action in the analyzed policy statement that an external principal has
  /// permission to use.
  final List<String>? action;

  /// The error that resulted in an Error finding.
  final String? error;

  /// Indicates whether the finding reports a resource that has a policy that
  /// allows public access.
  final bool? isPublic;

  /// The external principal that has access to a resource within the zone of
  /// trust.
  final Map<String, String>? principal;

  /// The resource that the external principal has access to.
  final String? resource;

  /// The type of restriction applied to the finding by the resource owner with an
  /// Organizations resource control policy (RCP).
  final ResourceControlPolicyRestriction? resourceControlPolicyRestriction;

  /// The sources of the finding. This indicates how the access that generated the
  /// finding is granted. It is populated for Amazon S3 bucket findings.
  final List<FindingSource>? sources;

  FindingSummary({
    required this.analyzedAt,
    required this.condition,
    required this.createdAt,
    required this.id,
    required this.resourceOwnerAccount,
    required this.resourceType,
    required this.status,
    required this.updatedAt,
    this.action,
    this.error,
    this.isPublic,
    this.principal,
    this.resource,
    this.resourceControlPolicyRestriction,
    this.sources,
  });

  factory FindingSummary.fromJson(Map<String, dynamic> json) {
    return FindingSummary(
      analyzedAt: nonNullableTimeStampFromJson(json['analyzedAt'] ?? 0),
      condition: ((json['condition'] as Map<String, dynamic>?) ??
              const <String, dynamic>{})
          .map((k, e) => MapEntry(k, e as String)),
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      id: (json['id'] as String?) ?? '',
      resourceOwnerAccount: (json['resourceOwnerAccount'] as String?) ?? '',
      resourceType:
          ResourceType.fromString((json['resourceType'] as String?) ?? ''),
      status: FindingStatus.fromString((json['status'] as String?) ?? ''),
      updatedAt: nonNullableTimeStampFromJson(json['updatedAt'] ?? 0),
      action:
          (json['action'] as List?)?.nonNulls.map((e) => e as String).toList(),
      error: json['error'] as String?,
      isPublic: json['isPublic'] as bool?,
      principal: (json['principal'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      resource: json['resource'] as String?,
      resourceControlPolicyRestriction:
          (json['resourceControlPolicyRestriction'] as String?)
              ?.let(ResourceControlPolicyRestriction.fromString),
      sources: (json['sources'] as List?)
          ?.nonNulls
          .map((e) => FindingSource.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final analyzedAt = this.analyzedAt;
    final condition = this.condition;
    final createdAt = this.createdAt;
    final id = this.id;
    final resourceOwnerAccount = this.resourceOwnerAccount;
    final resourceType = this.resourceType;
    final status = this.status;
    final updatedAt = this.updatedAt;
    final action = this.action;
    final error = this.error;
    final isPublic = this.isPublic;
    final principal = this.principal;
    final resource = this.resource;
    final resourceControlPolicyRestriction =
        this.resourceControlPolicyRestriction;
    final sources = this.sources;
    return {
      'analyzedAt': iso8601ToJson(analyzedAt),
      'condition': condition,
      'createdAt': iso8601ToJson(createdAt),
      'id': id,
      'resourceOwnerAccount': resourceOwnerAccount,
      'resourceType': resourceType.value,
      'status': status.value,
      'updatedAt': iso8601ToJson(updatedAt),
      if (action != null) 'action': action,
      if (error != null) 'error': error,
      if (isPublic != null) 'isPublic': isPublic,
      if (principal != null) 'principal': principal,
      if (resource != null) 'resource': resource,
      if (resourceControlPolicyRestriction != null)
        'resourceControlPolicyRestriction':
            resourceControlPolicyRestriction.value,
      if (sources != null) 'sources': sources,
    };
  }
}

/// @nodoc
class ResourceControlPolicyRestriction {
  static const applicable = ResourceControlPolicyRestriction._('APPLICABLE');
  static const failedToEvaluateRcp =
      ResourceControlPolicyRestriction._('FAILED_TO_EVALUATE_RCP');
  static const notApplicable =
      ResourceControlPolicyRestriction._('NOT_APPLICABLE');
  static const applied = ResourceControlPolicyRestriction._('APPLIED');

  final String value;

  const ResourceControlPolicyRestriction._(this.value);

  static const values = [
    applicable,
    failedToEvaluateRcp,
    notApplicable,
    applied
  ];

  static ResourceControlPolicyRestriction fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResourceControlPolicyRestriction._(value));

  @override
  bool operator ==(other) =>
      other is ResourceControlPolicyRestriction && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The source of the finding. This indicates how the access that generated the
/// finding is granted. It is populated for Amazon S3 bucket findings.
///
/// @nodoc
class FindingSource {
  /// Indicates the type of access that generated the finding.
  final FindingSourceType type;

  /// Includes details about how the access that generated the finding is granted.
  /// This is populated for Amazon S3 bucket findings.
  final FindingSourceDetail? detail;

  FindingSource({
    required this.type,
    this.detail,
  });

  factory FindingSource.fromJson(Map<String, dynamic> json) {
    return FindingSource(
      type: FindingSourceType.fromString((json['type'] as String?) ?? ''),
      detail: json['detail'] != null
          ? FindingSourceDetail.fromJson(json['detail'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final type = this.type;
    final detail = this.detail;
    return {
      'type': type.value,
      if (detail != null) 'detail': detail,
    };
  }
}

/// @nodoc
class FindingSourceType {
  static const policy = FindingSourceType._('POLICY');
  static const bucketAcl = FindingSourceType._('BUCKET_ACL');
  static const s3AccessPoint = FindingSourceType._('S3_ACCESS_POINT');
  static const s3AccessPointAccount =
      FindingSourceType._('S3_ACCESS_POINT_ACCOUNT');

  final String value;

  const FindingSourceType._(this.value);

  static const values = [
    policy,
    bucketAcl,
    s3AccessPoint,
    s3AccessPointAccount
  ];

  static FindingSourceType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => FindingSourceType._(value));

  @override
  bool operator ==(other) => other is FindingSourceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Includes details about how the access that generated the finding is granted.
/// This is populated for Amazon S3 bucket findings.
///
/// @nodoc
class FindingSourceDetail {
  /// The account of the cross-account access point that generated the finding.
  final String? accessPointAccount;

  /// The ARN of the access point that generated the finding. The ARN format
  /// depends on whether the ARN represents an access point or a multi-region
  /// access point.
  final String? accessPointArn;

  FindingSourceDetail({
    this.accessPointAccount,
    this.accessPointArn,
  });

  factory FindingSourceDetail.fromJson(Map<String, dynamic> json) {
    return FindingSourceDetail(
      accessPointAccount: json['accessPointAccount'] as String?,
      accessPointArn: json['accessPointArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accessPointAccount = this.accessPointAccount;
    final accessPointArn = this.accessPointArn;
    return {
      if (accessPointAccount != null) 'accessPointAccount': accessPointAccount,
      if (accessPointArn != null) 'accessPointArn': accessPointArn,
    };
  }
}

/// Contains the ARN of the analyzed resource.
///
/// @nodoc
class AnalyzedResourceSummary {
  /// The ARN of the analyzed resource.
  final String resourceArn;

  /// The Amazon Web Services account ID that owns the resource.
  final String resourceOwnerAccount;

  /// The type of resource that was analyzed.
  final ResourceType resourceType;

  AnalyzedResourceSummary({
    required this.resourceArn,
    required this.resourceOwnerAccount,
    required this.resourceType,
  });

  factory AnalyzedResourceSummary.fromJson(Map<String, dynamic> json) {
    return AnalyzedResourceSummary(
      resourceArn: (json['resourceArn'] as String?) ?? '',
      resourceOwnerAccount: (json['resourceOwnerAccount'] as String?) ?? '',
      resourceType:
          ResourceType.fromString((json['resourceType'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final resourceArn = this.resourceArn;
    final resourceOwnerAccount = this.resourceOwnerAccount;
    final resourceType = this.resourceType;
    return {
      'resourceArn': resourceArn,
      'resourceOwnerAccount': resourceOwnerAccount,
      'resourceType': resourceType.value,
    };
  }
}

/// Contains a summary of information about an access preview.
///
/// @nodoc
class AccessPreviewSummary {
  /// The ARN of the analyzer used to generate the access preview.
  final String analyzerArn;

  /// The time at which the access preview was created.
  final DateTime createdAt;

  /// The unique ID for the access preview.
  final String id;

  /// The status of the access preview.
  ///
  /// <ul>
  /// <li>
  /// <code>Creating</code> - The access preview creation is in progress.
  /// </li>
  /// <li>
  /// <code>Completed</code> - The access preview is complete and previews the
  /// findings for external access to the resource.
  /// </li>
  /// <li>
  /// <code>Failed</code> - The access preview creation has failed.
  /// </li>
  /// </ul>
  final AccessPreviewStatus status;
  final AccessPreviewStatusReason? statusReason;

  AccessPreviewSummary({
    required this.analyzerArn,
    required this.createdAt,
    required this.id,
    required this.status,
    this.statusReason,
  });

  factory AccessPreviewSummary.fromJson(Map<String, dynamic> json) {
    return AccessPreviewSummary(
      analyzerArn: (json['analyzerArn'] as String?) ?? '',
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      id: (json['id'] as String?) ?? '',
      status: AccessPreviewStatus.fromString((json['status'] as String?) ?? ''),
      statusReason: json['statusReason'] != null
          ? AccessPreviewStatusReason.fromJson(
              json['statusReason'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final analyzerArn = this.analyzerArn;
    final createdAt = this.createdAt;
    final id = this.id;
    final status = this.status;
    final statusReason = this.statusReason;
    return {
      'analyzerArn': analyzerArn,
      'createdAt': iso8601ToJson(createdAt),
      'id': id,
      'status': status.value,
      if (statusReason != null) 'statusReason': statusReason,
    };
  }
}

/// @nodoc
class AccessPreviewStatus {
  static const completed = AccessPreviewStatus._('COMPLETED');
  static const creating = AccessPreviewStatus._('CREATING');
  static const failed = AccessPreviewStatus._('FAILED');

  final String value;

  const AccessPreviewStatus._(this.value);

  static const values = [completed, creating, failed];

  static AccessPreviewStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AccessPreviewStatus._(value));

  @override
  bool operator ==(other) =>
      other is AccessPreviewStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Provides more details about the current status of the access preview. For
/// example, if the creation of the access preview fails, a <code>Failed</code>
/// status is returned. This failure can be due to an internal issue with the
/// analysis or due to an invalid proposed resource configuration.
///
/// @nodoc
class AccessPreviewStatusReason {
  /// The reason code for the current status of the access preview.
  final AccessPreviewStatusReasonCode code;

  AccessPreviewStatusReason({
    required this.code,
  });

  factory AccessPreviewStatusReason.fromJson(Map<String, dynamic> json) {
    return AccessPreviewStatusReason(
      code: AccessPreviewStatusReasonCode.fromString(
          (json['code'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final code = this.code;
    return {
      'code': code.value,
    };
  }
}

/// @nodoc
class AccessPreviewStatusReasonCode {
  static const internalError =
      AccessPreviewStatusReasonCode._('INTERNAL_ERROR');
  static const invalidConfiguration =
      AccessPreviewStatusReasonCode._('INVALID_CONFIGURATION');

  final String value;

  const AccessPreviewStatusReasonCode._(this.value);

  static const values = [internalError, invalidConfiguration];

  static AccessPreviewStatusReasonCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AccessPreviewStatusReasonCode._(value));

  @override
  bool operator ==(other) =>
      other is AccessPreviewStatusReasonCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// An access preview finding generated by the access preview.
///
/// @nodoc
class AccessPreviewFinding {
  /// Provides context on how the access preview finding compares to existing
  /// access identified in IAM Access Analyzer.
  ///
  /// <ul>
  /// <li>
  /// <code>New</code> - The finding is for newly-introduced access.
  /// </li>
  /// <li>
  /// <code>Unchanged</code> - The preview finding is an existing finding that
  /// would remain unchanged.
  /// </li>
  /// <li>
  /// <code>Changed</code> - The preview finding is an existing finding with a
  /// change in status.
  /// </li>
  /// </ul>
  /// For example, a <code>Changed</code> finding with preview status
  /// <code>Resolved</code> and existing status <code>Active</code> indicates the
  /// existing <code>Active</code> finding would become <code>Resolved</code> as a
  /// result of the proposed permissions change.
  final FindingChangeType changeType;

  /// The time at which the access preview finding was created.
  final DateTime createdAt;

  /// The ID of the access preview finding. This ID uniquely identifies the
  /// element in the list of access preview findings and is not related to the
  /// finding ID in Access Analyzer.
  final String id;

  /// The Amazon Web Services account ID that owns the resource. For most Amazon
  /// Web Services resources, the owning account is the account in which the
  /// resource was created.
  final String resourceOwnerAccount;

  /// The type of the resource that can be accessed in the finding.
  final ResourceType resourceType;

  /// The preview status of the finding. This is what the status of the finding
  /// would be after permissions deployment. For example, a <code>Changed</code>
  /// finding with preview status <code>Resolved</code> and existing status
  /// <code>Active</code> indicates the existing <code>Active</code> finding would
  /// become <code>Resolved</code> as a result of the proposed permissions change.
  final FindingStatus status;

  /// The action in the analyzed policy statement that an external principal has
  /// permission to perform.
  final List<String>? action;

  /// The condition in the analyzed policy statement that resulted in a finding.
  final Map<String, String>? condition;

  /// An error.
  final String? error;

  /// The existing ID of the finding in IAM Access Analyzer, provided only for
  /// existing findings.
  final String? existingFindingId;

  /// The existing status of the finding, provided only for existing findings.
  final FindingStatus? existingFindingStatus;

  /// Indicates whether the policy that generated the finding allows public access
  /// to the resource.
  final bool? isPublic;

  /// The external principal that has access to a resource within the zone of
  /// trust.
  final Map<String, String>? principal;

  /// The resource that an external principal has access to. This is the resource
  /// associated with the access preview.
  final String? resource;

  /// The type of restriction applied to the finding by the resource owner with an
  /// Organizations resource control policy (RCP).
  final ResourceControlPolicyRestriction? resourceControlPolicyRestriction;

  /// The sources of the finding. This indicates how the access that generated the
  /// finding is granted. It is populated for Amazon S3 bucket findings.
  final List<FindingSource>? sources;

  AccessPreviewFinding({
    required this.changeType,
    required this.createdAt,
    required this.id,
    required this.resourceOwnerAccount,
    required this.resourceType,
    required this.status,
    this.action,
    this.condition,
    this.error,
    this.existingFindingId,
    this.existingFindingStatus,
    this.isPublic,
    this.principal,
    this.resource,
    this.resourceControlPolicyRestriction,
    this.sources,
  });

  factory AccessPreviewFinding.fromJson(Map<String, dynamic> json) {
    return AccessPreviewFinding(
      changeType:
          FindingChangeType.fromString((json['changeType'] as String?) ?? ''),
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      id: (json['id'] as String?) ?? '',
      resourceOwnerAccount: (json['resourceOwnerAccount'] as String?) ?? '',
      resourceType:
          ResourceType.fromString((json['resourceType'] as String?) ?? ''),
      status: FindingStatus.fromString((json['status'] as String?) ?? ''),
      action:
          (json['action'] as List?)?.nonNulls.map((e) => e as String).toList(),
      condition: (json['condition'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      error: json['error'] as String?,
      existingFindingId: json['existingFindingId'] as String?,
      existingFindingStatus: (json['existingFindingStatus'] as String?)
          ?.let(FindingStatus.fromString),
      isPublic: json['isPublic'] as bool?,
      principal: (json['principal'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      resource: json['resource'] as String?,
      resourceControlPolicyRestriction:
          (json['resourceControlPolicyRestriction'] as String?)
              ?.let(ResourceControlPolicyRestriction.fromString),
      sources: (json['sources'] as List?)
          ?.nonNulls
          .map((e) => FindingSource.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final changeType = this.changeType;
    final createdAt = this.createdAt;
    final id = this.id;
    final resourceOwnerAccount = this.resourceOwnerAccount;
    final resourceType = this.resourceType;
    final status = this.status;
    final action = this.action;
    final condition = this.condition;
    final error = this.error;
    final existingFindingId = this.existingFindingId;
    final existingFindingStatus = this.existingFindingStatus;
    final isPublic = this.isPublic;
    final principal = this.principal;
    final resource = this.resource;
    final resourceControlPolicyRestriction =
        this.resourceControlPolicyRestriction;
    final sources = this.sources;
    return {
      'changeType': changeType.value,
      'createdAt': iso8601ToJson(createdAt),
      'id': id,
      'resourceOwnerAccount': resourceOwnerAccount,
      'resourceType': resourceType.value,
      'status': status.value,
      if (action != null) 'action': action,
      if (condition != null) 'condition': condition,
      if (error != null) 'error': error,
      if (existingFindingId != null) 'existingFindingId': existingFindingId,
      if (existingFindingStatus != null)
        'existingFindingStatus': existingFindingStatus.value,
      if (isPublic != null) 'isPublic': isPublic,
      if (principal != null) 'principal': principal,
      if (resource != null) 'resource': resource,
      if (resourceControlPolicyRestriction != null)
        'resourceControlPolicyRestriction':
            resourceControlPolicyRestriction.value,
      if (sources != null) 'sources': sources,
    };
  }
}

/// @nodoc
class FindingChangeType {
  static const changed = FindingChangeType._('CHANGED');
  static const $new = FindingChangeType._('NEW');
  static const unchanged = FindingChangeType._('UNCHANGED');

  final String value;

  const FindingChangeType._(this.value);

  static const values = [changed, $new, unchanged];

  static FindingChangeType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => FindingChangeType._(value));

  @override
  bool operator ==(other) => other is FindingChangeType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains details about the policy generation request.
///
/// @nodoc
class JobDetails {
  /// The <code>JobId</code> that is returned by the
  /// <code>StartPolicyGeneration</code> operation. The <code>JobId</code> can be
  /// used with <code>GetGeneratedPolicy</code> to retrieve the generated policies
  /// or used with <code>CancelPolicyGeneration</code> to cancel the policy
  /// generation request.
  final String jobId;

  /// A timestamp of when the job was started.
  final DateTime startedOn;

  /// The status of the job request.
  final JobStatus status;

  /// A timestamp of when the job was completed.
  final DateTime? completedOn;

  /// The job error for the policy generation request.
  final JobError? jobError;

  JobDetails({
    required this.jobId,
    required this.startedOn,
    required this.status,
    this.completedOn,
    this.jobError,
  });

  factory JobDetails.fromJson(Map<String, dynamic> json) {
    return JobDetails(
      jobId: (json['jobId'] as String?) ?? '',
      startedOn: nonNullableTimeStampFromJson(json['startedOn'] ?? 0),
      status: JobStatus.fromString((json['status'] as String?) ?? ''),
      completedOn: timeStampFromJson(json['completedOn']),
      jobError: json['jobError'] != null
          ? JobError.fromJson(json['jobError'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final jobId = this.jobId;
    final startedOn = this.startedOn;
    final status = this.status;
    final completedOn = this.completedOn;
    final jobError = this.jobError;
    return {
      'jobId': jobId,
      'startedOn': iso8601ToJson(startedOn),
      'status': status.value,
      if (completedOn != null) 'completedOn': iso8601ToJson(completedOn),
      if (jobError != null) 'jobError': jobError,
    };
  }
}

/// Contains the text for the generated policy and its details.
///
/// @nodoc
class GeneratedPolicyResult {
  /// A <code>GeneratedPolicyProperties</code> object that contains properties of
  /// the generated policy.
  final GeneratedPolicyProperties properties;

  /// The text to use as the content for the new policy. The policy is created
  /// using the <a
  /// href="https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreatePolicy.html">CreatePolicy</a>
  /// action.
  final List<GeneratedPolicy>? generatedPolicies;

  GeneratedPolicyResult({
    required this.properties,
    this.generatedPolicies,
  });

  factory GeneratedPolicyResult.fromJson(Map<String, dynamic> json) {
    return GeneratedPolicyResult(
      properties: GeneratedPolicyProperties.fromJson(
          (json['properties'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      generatedPolicies: (json['generatedPolicies'] as List?)
          ?.nonNulls
          .map((e) => GeneratedPolicy.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final properties = this.properties;
    final generatedPolicies = this.generatedPolicies;
    return {
      'properties': properties,
      if (generatedPolicies != null) 'generatedPolicies': generatedPolicies,
    };
  }
}

/// Contains the generated policy details.
///
/// @nodoc
class GeneratedPolicyProperties {
  /// The ARN of the IAM entity (user or role) for which you are generating a
  /// policy.
  final String principalArn;

  /// Lists details about the <code>Trail</code> used to generated policy.
  final CloudTrailProperties? cloudTrailProperties;

  /// This value is set to <code>true</code> if the generated policy contains all
  /// possible actions for a service that IAM Access Analyzer identified from the
  /// CloudTrail trail that you specified, and <code>false</code> otherwise.
  final bool? isComplete;

  GeneratedPolicyProperties({
    required this.principalArn,
    this.cloudTrailProperties,
    this.isComplete,
  });

  factory GeneratedPolicyProperties.fromJson(Map<String, dynamic> json) {
    return GeneratedPolicyProperties(
      principalArn: (json['principalArn'] as String?) ?? '',
      cloudTrailProperties: json['cloudTrailProperties'] != null
          ? CloudTrailProperties.fromJson(
              json['cloudTrailProperties'] as Map<String, dynamic>)
          : null,
      isComplete: json['isComplete'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final principalArn = this.principalArn;
    final cloudTrailProperties = this.cloudTrailProperties;
    final isComplete = this.isComplete;
    return {
      'principalArn': principalArn,
      if (cloudTrailProperties != null)
        'cloudTrailProperties': cloudTrailProperties,
      if (isComplete != null) 'isComplete': isComplete,
    };
  }
}

/// Contains the text for the generated policy.
///
/// @nodoc
class GeneratedPolicy {
  /// The text to use as the content for the new policy. The policy is created
  /// using the <a
  /// href="https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreatePolicy.html">CreatePolicy</a>
  /// action.
  final String policy;

  GeneratedPolicy({
    required this.policy,
  });

  factory GeneratedPolicy.fromJson(Map<String, dynamic> json) {
    return GeneratedPolicy(
      policy: (json['policy'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final policy = this.policy;
    return {
      'policy': policy,
    };
  }
}

/// Contains information about CloudTrail access.
///
/// @nodoc
class CloudTrailProperties {
  /// The end of the time range for which IAM Access Analyzer reviews your
  /// CloudTrail events. Events with a timestamp after this time are not
  /// considered to generate a policy. If this is not included in the request, the
  /// default value is the current time.
  final DateTime endTime;

  /// The start of the time range for which IAM Access Analyzer reviews your
  /// CloudTrail events. Events with a timestamp before this time are not
  /// considered to generate a policy.
  final DateTime startTime;

  /// A <code>TrailProperties</code> object that contains settings for trail
  /// properties.
  final List<TrailProperties> trailProperties;

  CloudTrailProperties({
    required this.endTime,
    required this.startTime,
    required this.trailProperties,
  });

  factory CloudTrailProperties.fromJson(Map<String, dynamic> json) {
    return CloudTrailProperties(
      endTime: nonNullableTimeStampFromJson(json['endTime'] ?? 0),
      startTime: nonNullableTimeStampFromJson(json['startTime'] ?? 0),
      trailProperties: ((json['trailProperties'] as List?) ?? const [])
          .nonNulls
          .map((e) => TrailProperties.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final endTime = this.endTime;
    final startTime = this.startTime;
    final trailProperties = this.trailProperties;
    return {
      'endTime': iso8601ToJson(endTime),
      'startTime': iso8601ToJson(startTime),
      'trailProperties': trailProperties,
    };
  }
}

/// Contains details about the CloudTrail trail being analyzed to generate a
/// policy.
///
/// @nodoc
class TrailProperties {
  /// Specifies the ARN of the trail. The format of a trail ARN is
  /// <code>arn:aws:cloudtrail:us-east-2:123456789012:trail/MyTrail</code>.
  final String cloudTrailArn;

  /// Possible values are <code>true</code> or <code>false</code>. If set to
  /// <code>true</code>, IAM Access Analyzer retrieves CloudTrail data from all
  /// regions to analyze and generate a policy.
  final bool? allRegions;

  /// A list of regions to get CloudTrail data from and analyze to generate a
  /// policy.
  final List<String>? regions;

  TrailProperties({
    required this.cloudTrailArn,
    this.allRegions,
    this.regions,
  });

  factory TrailProperties.fromJson(Map<String, dynamic> json) {
    return TrailProperties(
      cloudTrailArn: (json['cloudTrailArn'] as String?) ?? '',
      allRegions: json['allRegions'] as bool?,
      regions:
          (json['regions'] as List?)?.nonNulls.map((e) => e as String).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final cloudTrailArn = this.cloudTrailArn;
    final allRegions = this.allRegions;
    final regions = this.regions;
    return {
      'cloudTrailArn': cloudTrailArn,
      if (allRegions != null) 'allRegions': allRegions,
      if (regions != null) 'regions': regions,
    };
  }
}

/// Contains the details about the policy generation error.
///
/// @nodoc
class JobError {
  /// The job error code.
  final JobErrorCode code;

  /// Specific information about the error. For example, which service quota was
  /// exceeded or which resource was not found.
  final String message;

  JobError({
    required this.code,
    required this.message,
  });

  factory JobError.fromJson(Map<String, dynamic> json) {
    return JobError(
      code: JobErrorCode.fromString((json['code'] as String?) ?? ''),
      message: (json['message'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final code = this.code;
    final message = this.message;
    return {
      'code': code.value,
      'message': message,
    };
  }
}

/// @nodoc
class JobErrorCode {
  static const authorizationError = JobErrorCode._('AUTHORIZATION_ERROR');
  static const resourceNotFoundError =
      JobErrorCode._('RESOURCE_NOT_FOUND_ERROR');
  static const serviceQuotaExceededError =
      JobErrorCode._('SERVICE_QUOTA_EXCEEDED_ERROR');
  static const serviceError = JobErrorCode._('SERVICE_ERROR');

  final String value;

  const JobErrorCode._(this.value);

  static const values = [
    authorizationError,
    resourceNotFoundError,
    serviceQuotaExceededError,
    serviceError
  ];

  static JobErrorCode fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => JobErrorCode._(value));

  @override
  bool operator ==(other) => other is JobErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about an external access or unused access finding. Only
/// one parameter can be used in a <code>FindingDetails</code> object.
///
/// @nodoc
class FindingDetails {
  /// The details for an external access analyzer finding.
  final ExternalAccessDetails? externalAccessDetails;

  /// The details for an internal access analyzer finding. This contains
  /// information about access patterns identified within your Amazon Web Services
  /// organization or account.
  final InternalAccessDetails? internalAccessDetails;

  /// The details for an unused access analyzer finding with an unused IAM role
  /// finding type.
  final UnusedIamRoleDetails? unusedIamRoleDetails;

  /// The details for an unused access analyzer finding with an unused IAM user
  /// access key finding type.
  final UnusedIamUserAccessKeyDetails? unusedIamUserAccessKeyDetails;

  /// The details for an unused access analyzer finding with an unused IAM user
  /// password finding type.
  final UnusedIamUserPasswordDetails? unusedIamUserPasswordDetails;

  /// The details for an unused access analyzer finding with an unused permission
  /// finding type.
  final UnusedPermissionDetails? unusedPermissionDetails;

  FindingDetails({
    this.externalAccessDetails,
    this.internalAccessDetails,
    this.unusedIamRoleDetails,
    this.unusedIamUserAccessKeyDetails,
    this.unusedIamUserPasswordDetails,
    this.unusedPermissionDetails,
  });

  factory FindingDetails.fromJson(Map<String, dynamic> json) {
    return FindingDetails(
      externalAccessDetails: json['externalAccessDetails'] != null
          ? ExternalAccessDetails.fromJson(
              json['externalAccessDetails'] as Map<String, dynamic>)
          : null,
      internalAccessDetails: json['internalAccessDetails'] != null
          ? InternalAccessDetails.fromJson(
              json['internalAccessDetails'] as Map<String, dynamic>)
          : null,
      unusedIamRoleDetails: json['unusedIamRoleDetails'] != null
          ? UnusedIamRoleDetails.fromJson(
              json['unusedIamRoleDetails'] as Map<String, dynamic>)
          : null,
      unusedIamUserAccessKeyDetails:
          json['unusedIamUserAccessKeyDetails'] != null
              ? UnusedIamUserAccessKeyDetails.fromJson(
                  json['unusedIamUserAccessKeyDetails'] as Map<String, dynamic>)
              : null,
      unusedIamUserPasswordDetails: json['unusedIamUserPasswordDetails'] != null
          ? UnusedIamUserPasswordDetails.fromJson(
              json['unusedIamUserPasswordDetails'] as Map<String, dynamic>)
          : null,
      unusedPermissionDetails: json['unusedPermissionDetails'] != null
          ? UnusedPermissionDetails.fromJson(
              json['unusedPermissionDetails'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final externalAccessDetails = this.externalAccessDetails;
    final internalAccessDetails = this.internalAccessDetails;
    final unusedIamRoleDetails = this.unusedIamRoleDetails;
    final unusedIamUserAccessKeyDetails = this.unusedIamUserAccessKeyDetails;
    final unusedIamUserPasswordDetails = this.unusedIamUserPasswordDetails;
    final unusedPermissionDetails = this.unusedPermissionDetails;
    return {
      if (externalAccessDetails != null)
        'externalAccessDetails': externalAccessDetails,
      if (internalAccessDetails != null)
        'internalAccessDetails': internalAccessDetails,
      if (unusedIamRoleDetails != null)
        'unusedIamRoleDetails': unusedIamRoleDetails,
      if (unusedIamUserAccessKeyDetails != null)
        'unusedIamUserAccessKeyDetails': unusedIamUserAccessKeyDetails,
      if (unusedIamUserPasswordDetails != null)
        'unusedIamUserPasswordDetails': unusedIamUserPasswordDetails,
      if (unusedPermissionDetails != null)
        'unusedPermissionDetails': unusedPermissionDetails,
    };
  }
}

/// Contains information about an internal access finding. This includes details
/// about the access that was identified within your Amazon Web Services
/// organization or account.
///
/// @nodoc
class InternalAccessDetails {
  /// The type of internal access identified in the finding. This indicates how
  /// the access is granted within your Amazon Web Services environment.
  final InternalAccessType? accessType;

  /// The action in the analyzed policy statement that has internal access
  /// permission to use.
  final List<String>? action;

  /// The condition in the analyzed policy statement that resulted in an internal
  /// access finding.
  final Map<String, String>? condition;

  /// The principal that has access to a resource within the internal environment.
  final Map<String, String>? principal;

  /// The Amazon Web Services account ID that owns the principal identified in the
  /// internal access finding.
  final String? principalOwnerAccount;

  /// The type of principal identified in the internal access finding, such as IAM
  /// role or IAM user.
  final PrincipalType? principalType;

  /// The type of restriction applied to the finding by the resource owner with an
  /// Organizations resource control policy (RCP).
  ///
  /// <ul>
  /// <li>
  /// <code>APPLICABLE</code>: There is an RCP present in the organization but IAM
  /// Access Analyzer does not include it in the evaluation of effective
  /// permissions. For example, if <code>s3:DeleteObject</code> is blocked by the
  /// RCP and the restriction is <code>APPLICABLE</code>, then
  /// <code>s3:DeleteObject</code> would still be included in the list of actions
  /// for the finding. Only applicable to internal access findings with the
  /// account as the zone of trust.
  /// </li>
  /// <li>
  /// <code>FAILED_TO_EVALUATE_RCP</code>: There was an error evaluating the RCP.
  /// </li>
  /// <li>
  /// <code>NOT_APPLICABLE</code>: There was no RCP present in the organization.
  /// For internal access findings with the account as the zone of trust,
  /// <code>NOT_APPLICABLE</code> could also indicate that there was no RCP
  /// applicable to the resource.
  /// </li>
  /// <li>
  /// <code>APPLIED</code>: An RCP is present in the organization and IAM Access
  /// Analyzer included it in the evaluation of effective permissions. For
  /// example, if <code>s3:DeleteObject</code> is blocked by the RCP and the
  /// restriction is <code>APPLIED</code>, then <code>s3:DeleteObject</code> would
  /// not be included in the list of actions for the finding. Only applicable to
  /// internal access findings with the organization as the zone of trust.
  /// </li>
  /// </ul>
  final ResourceControlPolicyRestriction? resourceControlPolicyRestriction;

  /// The type of restriction applied to the finding by an Organizations service
  /// control policy (SCP).
  ///
  /// <ul>
  /// <li>
  /// <code>APPLICABLE</code>: There is an SCP present in the organization but IAM
  /// Access Analyzer does not include it in the evaluation of effective
  /// permissions. Only applicable to internal access findings with the account as
  /// the zone of trust.
  /// </li>
  /// <li>
  /// <code>FAILED_TO_EVALUATE_SCP</code>: There was an error evaluating the SCP.
  /// </li>
  /// <li>
  /// <code>NOT_APPLICABLE</code>: There was no SCP present in the organization.
  /// For internal access findings with the account as the zone of trust,
  /// <code>NOT_APPLICABLE</code> could also indicate that there was no SCP
  /// applicable to the principal.
  /// </li>
  /// <li>
  /// <code>APPLIED</code>: An SCP is present in the organization and IAM Access
  /// Analyzer included it in the evaluation of effective permissions. Only
  /// applicable to internal access findings with the organization as the zone of
  /// trust.
  /// </li>
  /// </ul>
  final ServiceControlPolicyRestriction? serviceControlPolicyRestriction;

  /// The sources of the internal access finding. This indicates how the access
  /// that generated the finding is granted within your Amazon Web Services
  /// environment.
  final List<FindingSource>? sources;

  InternalAccessDetails({
    this.accessType,
    this.action,
    this.condition,
    this.principal,
    this.principalOwnerAccount,
    this.principalType,
    this.resourceControlPolicyRestriction,
    this.serviceControlPolicyRestriction,
    this.sources,
  });

  factory InternalAccessDetails.fromJson(Map<String, dynamic> json) {
    return InternalAccessDetails(
      accessType:
          (json['accessType'] as String?)?.let(InternalAccessType.fromString),
      action:
          (json['action'] as List?)?.nonNulls.map((e) => e as String).toList(),
      condition: (json['condition'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      principal: (json['principal'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      principalOwnerAccount: json['principalOwnerAccount'] as String?,
      principalType:
          (json['principalType'] as String?)?.let(PrincipalType.fromString),
      resourceControlPolicyRestriction:
          (json['resourceControlPolicyRestriction'] as String?)
              ?.let(ResourceControlPolicyRestriction.fromString),
      serviceControlPolicyRestriction:
          (json['serviceControlPolicyRestriction'] as String?)
              ?.let(ServiceControlPolicyRestriction.fromString),
      sources: (json['sources'] as List?)
          ?.nonNulls
          .map((e) => FindingSource.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final accessType = this.accessType;
    final action = this.action;
    final condition = this.condition;
    final principal = this.principal;
    final principalOwnerAccount = this.principalOwnerAccount;
    final principalType = this.principalType;
    final resourceControlPolicyRestriction =
        this.resourceControlPolicyRestriction;
    final serviceControlPolicyRestriction =
        this.serviceControlPolicyRestriction;
    final sources = this.sources;
    return {
      if (accessType != null) 'accessType': accessType.value,
      if (action != null) 'action': action,
      if (condition != null) 'condition': condition,
      if (principal != null) 'principal': principal,
      if (principalOwnerAccount != null)
        'principalOwnerAccount': principalOwnerAccount,
      if (principalType != null) 'principalType': principalType.value,
      if (resourceControlPolicyRestriction != null)
        'resourceControlPolicyRestriction':
            resourceControlPolicyRestriction.value,
      if (serviceControlPolicyRestriction != null)
        'serviceControlPolicyRestriction':
            serviceControlPolicyRestriction.value,
      if (sources != null) 'sources': sources,
    };
  }
}

/// Contains information about an external access finding.
///
/// @nodoc
class ExternalAccessDetails {
  /// The condition in the analyzed policy statement that resulted in an external
  /// access finding.
  final Map<String, String> condition;

  /// The action in the analyzed policy statement that an external principal has
  /// permission to use.
  final List<String>? action;

  /// Specifies whether the external access finding is public.
  final bool? isPublic;

  /// The external principal that has access to a resource within the zone of
  /// trust.
  final Map<String, String>? principal;

  /// The type of restriction applied to the finding by the resource owner with an
  /// Organizations resource control policy (RCP).
  ///
  /// <ul>
  /// <li>
  /// <code>APPLICABLE</code>: There is an RCP present in the organization but IAM
  /// Access Analyzer does not include it in the evaluation of effective
  /// permissions. For example, if <code>s3:DeleteObject</code> is blocked by the
  /// RCP and the restriction is <code>APPLICABLE</code>, then
  /// <code>s3:DeleteObject</code> would still be included in the list of actions
  /// for the finding.
  /// </li>
  /// <li>
  /// <code>FAILED_TO_EVALUATE_RCP</code>: There was an error evaluating the RCP.
  /// </li>
  /// <li>
  /// <code>NOT_APPLICABLE</code>: There was no RCP present in the organization,
  /// or there was no RCP applicable to the resource. For example, the resource
  /// being analyzed is an Amazon RDS snapshot and there is an RCP in the
  /// organization, but the RCP only impacts Amazon S3 buckets.
  /// </li>
  /// <li>
  /// <code>APPLIED</code>: This restriction is not currently available for
  /// external access findings.
  /// </li>
  /// </ul>
  final ResourceControlPolicyRestriction? resourceControlPolicyRestriction;

  /// The sources of the external access finding. This indicates how the access
  /// that generated the finding is granted. It is populated for Amazon S3 bucket
  /// findings.
  final List<FindingSource>? sources;

  ExternalAccessDetails({
    required this.condition,
    this.action,
    this.isPublic,
    this.principal,
    this.resourceControlPolicyRestriction,
    this.sources,
  });

  factory ExternalAccessDetails.fromJson(Map<String, dynamic> json) {
    return ExternalAccessDetails(
      condition: ((json['condition'] as Map<String, dynamic>?) ??
              const <String, dynamic>{})
          .map((k, e) => MapEntry(k, e as String)),
      action:
          (json['action'] as List?)?.nonNulls.map((e) => e as String).toList(),
      isPublic: json['isPublic'] as bool?,
      principal: (json['principal'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      resourceControlPolicyRestriction:
          (json['resourceControlPolicyRestriction'] as String?)
              ?.let(ResourceControlPolicyRestriction.fromString),
      sources: (json['sources'] as List?)
          ?.nonNulls
          .map((e) => FindingSource.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final condition = this.condition;
    final action = this.action;
    final isPublic = this.isPublic;
    final principal = this.principal;
    final resourceControlPolicyRestriction =
        this.resourceControlPolicyRestriction;
    final sources = this.sources;
    return {
      'condition': condition,
      if (action != null) 'action': action,
      if (isPublic != null) 'isPublic': isPublic,
      if (principal != null) 'principal': principal,
      if (resourceControlPolicyRestriction != null)
        'resourceControlPolicyRestriction':
            resourceControlPolicyRestriction.value,
      if (sources != null) 'sources': sources,
    };
  }
}

/// Contains information about an unused access finding for a permission. IAM
/// Access Analyzer charges for unused access analysis based on the number of
/// IAM roles and users analyzed per month. For more details on pricing, see <a
/// href="https://aws.amazon.com/iam/access-analyzer/pricing">IAM Access
/// Analyzer pricing</a>.
///
/// @nodoc
class UnusedPermissionDetails {
  /// The namespace of the Amazon Web Services service that contains the unused
  /// actions.
  final String serviceNamespace;

  /// A list of unused actions for which the unused access finding was generated.
  final List<UnusedAction>? actions;

  /// The time at which the permission was last accessed.
  final DateTime? lastAccessed;

  UnusedPermissionDetails({
    required this.serviceNamespace,
    this.actions,
    this.lastAccessed,
  });

  factory UnusedPermissionDetails.fromJson(Map<String, dynamic> json) {
    return UnusedPermissionDetails(
      serviceNamespace: (json['serviceNamespace'] as String?) ?? '',
      actions: (json['actions'] as List?)
          ?.nonNulls
          .map((e) => UnusedAction.fromJson(e as Map<String, dynamic>))
          .toList(),
      lastAccessed: timeStampFromJson(json['lastAccessed']),
    );
  }

  Map<String, dynamic> toJson() {
    final serviceNamespace = this.serviceNamespace;
    final actions = this.actions;
    final lastAccessed = this.lastAccessed;
    return {
      'serviceNamespace': serviceNamespace,
      if (actions != null) 'actions': actions,
      if (lastAccessed != null) 'lastAccessed': iso8601ToJson(lastAccessed),
    };
  }
}

/// Contains information about an unused access finding for an IAM user access
/// key. IAM Access Analyzer charges for unused access analysis based on the
/// number of IAM roles and users analyzed per month. For more details on
/// pricing, see <a
/// href="https://aws.amazon.com/iam/access-analyzer/pricing">IAM Access
/// Analyzer pricing</a>.
///
/// @nodoc
class UnusedIamUserAccessKeyDetails {
  /// The ID of the access key for which the unused access finding was generated.
  final String accessKeyId;

  /// The time at which the access key was last accessed.
  final DateTime? lastAccessed;

  UnusedIamUserAccessKeyDetails({
    required this.accessKeyId,
    this.lastAccessed,
  });

  factory UnusedIamUserAccessKeyDetails.fromJson(Map<String, dynamic> json) {
    return UnusedIamUserAccessKeyDetails(
      accessKeyId: (json['accessKeyId'] as String?) ?? '',
      lastAccessed: timeStampFromJson(json['lastAccessed']),
    );
  }

  Map<String, dynamic> toJson() {
    final accessKeyId = this.accessKeyId;
    final lastAccessed = this.lastAccessed;
    return {
      'accessKeyId': accessKeyId,
      if (lastAccessed != null) 'lastAccessed': iso8601ToJson(lastAccessed),
    };
  }
}

/// Contains information about an unused access finding for an IAM role. IAM
/// Access Analyzer charges for unused access analysis based on the number of
/// IAM roles and users analyzed per month. For more details on pricing, see <a
/// href="https://aws.amazon.com/iam/access-analyzer/pricing">IAM Access
/// Analyzer pricing</a>.
///
/// @nodoc
class UnusedIamRoleDetails {
  /// The time at which the role was last accessed.
  final DateTime? lastAccessed;

  UnusedIamRoleDetails({
    this.lastAccessed,
  });

  factory UnusedIamRoleDetails.fromJson(Map<String, dynamic> json) {
    return UnusedIamRoleDetails(
      lastAccessed: timeStampFromJson(json['lastAccessed']),
    );
  }

  Map<String, dynamic> toJson() {
    final lastAccessed = this.lastAccessed;
    return {
      if (lastAccessed != null) 'lastAccessed': iso8601ToJson(lastAccessed),
    };
  }
}

/// Contains information about an unused access finding for an IAM user
/// password. IAM Access Analyzer charges for unused access analysis based on
/// the number of IAM roles and users analyzed per month. For more details on
/// pricing, see <a
/// href="https://aws.amazon.com/iam/access-analyzer/pricing">IAM Access
/// Analyzer pricing</a>.
///
/// @nodoc
class UnusedIamUserPasswordDetails {
  /// The time at which the password was last accessed.
  final DateTime? lastAccessed;

  UnusedIamUserPasswordDetails({
    this.lastAccessed,
  });

  factory UnusedIamUserPasswordDetails.fromJson(Map<String, dynamic> json) {
    return UnusedIamUserPasswordDetails(
      lastAccessed: timeStampFromJson(json['lastAccessed']),
    );
  }

  Map<String, dynamic> toJson() {
    final lastAccessed = this.lastAccessed;
    return {
      if (lastAccessed != null) 'lastAccessed': iso8601ToJson(lastAccessed),
    };
  }
}

/// Contains information about an unused access finding for an action. IAM
/// Access Analyzer charges for unused access analysis based on the number of
/// IAM roles and users analyzed per month. For more details on pricing, see <a
/// href="https://aws.amazon.com/iam/access-analyzer/pricing">IAM Access
/// Analyzer pricing</a>.
///
/// @nodoc
class UnusedAction {
  /// The action for which the unused access finding was generated.
  final String action;

  /// The time at which the action was last accessed.
  final DateTime? lastAccessed;

  UnusedAction({
    required this.action,
    this.lastAccessed,
  });

  factory UnusedAction.fromJson(Map<String, dynamic> json) {
    return UnusedAction(
      action: (json['action'] as String?) ?? '',
      lastAccessed: timeStampFromJson(json['lastAccessed']),
    );
  }

  Map<String, dynamic> toJson() {
    final action = this.action;
    final lastAccessed = this.lastAccessed;
    return {
      'action': action,
      if (lastAccessed != null) 'lastAccessed': iso8601ToJson(lastAccessed),
    };
  }
}

/// @nodoc
class InternalAccessType {
  static const intraAccount = InternalAccessType._('INTRA_ACCOUNT');
  static const intraOrg = InternalAccessType._('INTRA_ORG');

  final String value;

  const InternalAccessType._(this.value);

  static const values = [intraAccount, intraOrg];

  static InternalAccessType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => InternalAccessType._(value));

  @override
  bool operator ==(other) =>
      other is InternalAccessType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class PrincipalType {
  static const iamRole = PrincipalType._('IAM_ROLE');
  static const iamUser = PrincipalType._('IAM_USER');

  final String value;

  const PrincipalType._(this.value);

  static const values = [iamRole, iamUser];

  static PrincipalType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PrincipalType._(value));

  @override
  bool operator ==(other) => other is PrincipalType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ServiceControlPolicyRestriction {
  static const applicable = ServiceControlPolicyRestriction._('APPLICABLE');
  static const failedToEvaluateScp =
      ServiceControlPolicyRestriction._('FAILED_TO_EVALUATE_SCP');
  static const notApplicable =
      ServiceControlPolicyRestriction._('NOT_APPLICABLE');
  static const applied = ServiceControlPolicyRestriction._('APPLIED');

  final String value;

  const ServiceControlPolicyRestriction._(this.value);

  static const values = [
    applicable,
    failedToEvaluateScp,
    notApplicable,
    applied
  ];

  static ServiceControlPolicyRestriction fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ServiceControlPolicyRestriction._(value));

  @override
  bool operator ==(other) =>
      other is ServiceControlPolicyRestriction && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the aggregate statistics for an external or
/// unused access analyzer. Only one parameter can be used in a
/// <code>FindingsStatistics</code> object.
///
/// @nodoc
class FindingsStatistics {
  /// The aggregate statistics for an external access analyzer.
  final ExternalAccessFindingsStatistics? externalAccessFindingsStatistics;

  /// The aggregate statistics for an internal access analyzer. This includes
  /// information about active, archived, and resolved findings related to
  /// internal access within your Amazon Web Services organization or account.
  final InternalAccessFindingsStatistics? internalAccessFindingsStatistics;

  /// The aggregate statistics for an unused access analyzer.
  final UnusedAccessFindingsStatistics? unusedAccessFindingsStatistics;

  FindingsStatistics({
    this.externalAccessFindingsStatistics,
    this.internalAccessFindingsStatistics,
    this.unusedAccessFindingsStatistics,
  });

  factory FindingsStatistics.fromJson(Map<String, dynamic> json) {
    return FindingsStatistics(
      externalAccessFindingsStatistics:
          json['externalAccessFindingsStatistics'] != null
              ? ExternalAccessFindingsStatistics.fromJson(
                  json['externalAccessFindingsStatistics']
                      as Map<String, dynamic>)
              : null,
      internalAccessFindingsStatistics:
          json['internalAccessFindingsStatistics'] != null
              ? InternalAccessFindingsStatistics.fromJson(
                  json['internalAccessFindingsStatistics']
                      as Map<String, dynamic>)
              : null,
      unusedAccessFindingsStatistics: json['unusedAccessFindingsStatistics'] !=
              null
          ? UnusedAccessFindingsStatistics.fromJson(
              json['unusedAccessFindingsStatistics'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final externalAccessFindingsStatistics =
        this.externalAccessFindingsStatistics;
    final internalAccessFindingsStatistics =
        this.internalAccessFindingsStatistics;
    final unusedAccessFindingsStatistics = this.unusedAccessFindingsStatistics;
    return {
      if (externalAccessFindingsStatistics != null)
        'externalAccessFindingsStatistics': externalAccessFindingsStatistics,
      if (internalAccessFindingsStatistics != null)
        'internalAccessFindingsStatistics': internalAccessFindingsStatistics,
      if (unusedAccessFindingsStatistics != null)
        'unusedAccessFindingsStatistics': unusedAccessFindingsStatistics,
    };
  }
}

/// Provides aggregate statistics about the findings for the specified external
/// access analyzer.
///
/// @nodoc
class ExternalAccessFindingsStatistics {
  /// The total number of active cross-account and public findings for each
  /// resource type of the specified external access analyzer.
  final Map<ResourceType, ResourceTypeDetails>? resourceTypeStatistics;

  /// The number of active findings for the specified external access analyzer.
  final int? totalActiveFindings;

  /// The number of archived findings for the specified external access analyzer.
  final int? totalArchivedFindings;

  /// The number of resolved findings for the specified external access analyzer.
  final int? totalResolvedFindings;

  ExternalAccessFindingsStatistics({
    this.resourceTypeStatistics,
    this.totalActiveFindings,
    this.totalArchivedFindings,
    this.totalResolvedFindings,
  });

  factory ExternalAccessFindingsStatistics.fromJson(Map<String, dynamic> json) {
    return ExternalAccessFindingsStatistics(
      resourceTypeStatistics:
          (json['resourceTypeStatistics'] as Map<String, dynamic>?)?.map(
              (k, e) => MapEntry(ResourceType.fromString(k),
                  ResourceTypeDetails.fromJson(e as Map<String, dynamic>))),
      totalActiveFindings: json['totalActiveFindings'] as int?,
      totalArchivedFindings: json['totalArchivedFindings'] as int?,
      totalResolvedFindings: json['totalResolvedFindings'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final resourceTypeStatistics = this.resourceTypeStatistics;
    final totalActiveFindings = this.totalActiveFindings;
    final totalArchivedFindings = this.totalArchivedFindings;
    final totalResolvedFindings = this.totalResolvedFindings;
    return {
      if (resourceTypeStatistics != null)
        'resourceTypeStatistics':
            resourceTypeStatistics.map((k, e) => MapEntry(k.value, e)),
      if (totalActiveFindings != null)
        'totalActiveFindings': totalActiveFindings,
      if (totalArchivedFindings != null)
        'totalArchivedFindings': totalArchivedFindings,
      if (totalResolvedFindings != null)
        'totalResolvedFindings': totalResolvedFindings,
    };
  }
}

/// Provides aggregate statistics about the findings for the specified internal
/// access analyzer. This includes counts of active, archived, and resolved
/// findings.
///
/// @nodoc
class InternalAccessFindingsStatistics {
  /// The total number of active findings for each resource type of the specified
  /// internal access analyzer.
  final Map<ResourceType, InternalAccessResourceTypeDetails>?
      resourceTypeStatistics;

  /// The number of active findings for the specified internal access analyzer.
  final int? totalActiveFindings;

  /// The number of archived findings for the specified internal access analyzer.
  final int? totalArchivedFindings;

  /// The number of resolved findings for the specified internal access analyzer.
  final int? totalResolvedFindings;

  InternalAccessFindingsStatistics({
    this.resourceTypeStatistics,
    this.totalActiveFindings,
    this.totalArchivedFindings,
    this.totalResolvedFindings,
  });

  factory InternalAccessFindingsStatistics.fromJson(Map<String, dynamic> json) {
    return InternalAccessFindingsStatistics(
      resourceTypeStatistics:
          (json['resourceTypeStatistics'] as Map<String, dynamic>?)?.map(
              (k, e) => MapEntry(
                  ResourceType.fromString(k),
                  InternalAccessResourceTypeDetails.fromJson(
                      e as Map<String, dynamic>))),
      totalActiveFindings: json['totalActiveFindings'] as int?,
      totalArchivedFindings: json['totalArchivedFindings'] as int?,
      totalResolvedFindings: json['totalResolvedFindings'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final resourceTypeStatistics = this.resourceTypeStatistics;
    final totalActiveFindings = this.totalActiveFindings;
    final totalArchivedFindings = this.totalArchivedFindings;
    final totalResolvedFindings = this.totalResolvedFindings;
    return {
      if (resourceTypeStatistics != null)
        'resourceTypeStatistics':
            resourceTypeStatistics.map((k, e) => MapEntry(k.value, e)),
      if (totalActiveFindings != null)
        'totalActiveFindings': totalActiveFindings,
      if (totalArchivedFindings != null)
        'totalArchivedFindings': totalArchivedFindings,
      if (totalResolvedFindings != null)
        'totalResolvedFindings': totalResolvedFindings,
    };
  }
}

/// Provides aggregate statistics about the findings for the specified unused
/// access analyzer.
///
/// @nodoc
class UnusedAccessFindingsStatistics {
  /// A list of one to ten Amazon Web Services accounts that have the most active
  /// findings for the unused access analyzer.
  final List<FindingAggregationAccountDetails>? topAccounts;

  /// The total number of active findings for the unused access analyzer.
  final int? totalActiveFindings;

  /// The total number of archived findings for the unused access analyzer.
  final int? totalArchivedFindings;

  /// The total number of resolved findings for the unused access analyzer.
  final int? totalResolvedFindings;

  /// A list of details about the total number of findings for each type of unused
  /// access for the analyzer.
  final List<UnusedAccessTypeStatistics>? unusedAccessTypeStatistics;

  UnusedAccessFindingsStatistics({
    this.topAccounts,
    this.totalActiveFindings,
    this.totalArchivedFindings,
    this.totalResolvedFindings,
    this.unusedAccessTypeStatistics,
  });

  factory UnusedAccessFindingsStatistics.fromJson(Map<String, dynamic> json) {
    return UnusedAccessFindingsStatistics(
      topAccounts: (json['topAccounts'] as List?)
          ?.nonNulls
          .map((e) => FindingAggregationAccountDetails.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      totalActiveFindings: json['totalActiveFindings'] as int?,
      totalArchivedFindings: json['totalArchivedFindings'] as int?,
      totalResolvedFindings: json['totalResolvedFindings'] as int?,
      unusedAccessTypeStatistics: (json['unusedAccessTypeStatistics'] as List?)
          ?.nonNulls
          .map((e) =>
              UnusedAccessTypeStatistics.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final topAccounts = this.topAccounts;
    final totalActiveFindings = this.totalActiveFindings;
    final totalArchivedFindings = this.totalArchivedFindings;
    final totalResolvedFindings = this.totalResolvedFindings;
    final unusedAccessTypeStatistics = this.unusedAccessTypeStatistics;
    return {
      if (topAccounts != null) 'topAccounts': topAccounts,
      if (totalActiveFindings != null)
        'totalActiveFindings': totalActiveFindings,
      if (totalArchivedFindings != null)
        'totalArchivedFindings': totalArchivedFindings,
      if (totalResolvedFindings != null)
        'totalResolvedFindings': totalResolvedFindings,
      if (unusedAccessTypeStatistics != null)
        'unusedAccessTypeStatistics': unusedAccessTypeStatistics,
    };
  }
}

/// Contains information about the findings for an Amazon Web Services account
/// in an organization unused access analyzer.
///
/// @nodoc
class FindingAggregationAccountDetails {
  /// The ID of the Amazon Web Services account for which unused access finding
  /// details are provided.
  final String? account;

  /// Provides the number of active findings for each type of unused access for
  /// the specified Amazon Web Services account.
  final Map<String, int>? details;

  /// The number of active unused access findings for the specified Amazon Web
  /// Services account.
  final int? numberOfActiveFindings;

  FindingAggregationAccountDetails({
    this.account,
    this.details,
    this.numberOfActiveFindings,
  });

  factory FindingAggregationAccountDetails.fromJson(Map<String, dynamic> json) {
    return FindingAggregationAccountDetails(
      account: json['account'] as String?,
      details: (json['details'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as int)),
      numberOfActiveFindings: json['numberOfActiveFindings'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final account = this.account;
    final details = this.details;
    final numberOfActiveFindings = this.numberOfActiveFindings;
    return {
      if (account != null) 'account': account,
      if (details != null) 'details': details,
      if (numberOfActiveFindings != null)
        'numberOfActiveFindings': numberOfActiveFindings,
    };
  }
}

/// Contains information about the total number of findings for a type of unused
/// access.
///
/// @nodoc
class UnusedAccessTypeStatistics {
  /// The total number of findings for the specified unused access type.
  final int? total;

  /// The type of unused access.
  final String? unusedAccessType;

  UnusedAccessTypeStatistics({
    this.total,
    this.unusedAccessType,
  });

  factory UnusedAccessTypeStatistics.fromJson(Map<String, dynamic> json) {
    return UnusedAccessTypeStatistics(
      total: json['total'] as int?,
      unusedAccessType: json['unusedAccessType'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final total = this.total;
    final unusedAccessType = this.unusedAccessType;
    return {
      if (total != null) 'total': total,
      if (unusedAccessType != null) 'unusedAccessType': unusedAccessType,
    };
  }
}

/// Contains information about the total number of active, archived, and
/// resolved findings for a resource type of an internal access analyzer.
///
/// @nodoc
class InternalAccessResourceTypeDetails {
  /// The total number of active findings for the resource type in the internal
  /// access analyzer.
  final int? totalActiveFindings;

  /// The total number of archived findings for the resource type in the internal
  /// access analyzer.
  final int? totalArchivedFindings;

  /// The total number of resolved findings for the resource type in the internal
  /// access analyzer.
  final int? totalResolvedFindings;

  InternalAccessResourceTypeDetails({
    this.totalActiveFindings,
    this.totalArchivedFindings,
    this.totalResolvedFindings,
  });

  factory InternalAccessResourceTypeDetails.fromJson(
      Map<String, dynamic> json) {
    return InternalAccessResourceTypeDetails(
      totalActiveFindings: json['totalActiveFindings'] as int?,
      totalArchivedFindings: json['totalArchivedFindings'] as int?,
      totalResolvedFindings: json['totalResolvedFindings'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final totalActiveFindings = this.totalActiveFindings;
    final totalArchivedFindings = this.totalArchivedFindings;
    final totalResolvedFindings = this.totalResolvedFindings;
    return {
      if (totalActiveFindings != null)
        'totalActiveFindings': totalActiveFindings,
      if (totalArchivedFindings != null)
        'totalArchivedFindings': totalArchivedFindings,
      if (totalResolvedFindings != null)
        'totalResolvedFindings': totalResolvedFindings,
    };
  }
}

/// Contains information about the total number of active cross-account and
/// public findings for a resource type of an external access analyzer.
///
/// @nodoc
class ResourceTypeDetails {
  /// The total number of active cross-account findings for the resource type.
  final int? totalActiveCrossAccount;

  /// The total number of active errors for the resource type.
  final int? totalActiveErrors;

  /// The total number of active public findings for the resource type.
  final int? totalActivePublic;

  ResourceTypeDetails({
    this.totalActiveCrossAccount,
    this.totalActiveErrors,
    this.totalActivePublic,
  });

  factory ResourceTypeDetails.fromJson(Map<String, dynamic> json) {
    return ResourceTypeDetails(
      totalActiveCrossAccount: json['totalActiveCrossAccount'] as int?,
      totalActiveErrors: json['totalActiveErrors'] as int?,
      totalActivePublic: json['totalActivePublic'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final totalActiveCrossAccount = this.totalActiveCrossAccount;
    final totalActiveErrors = this.totalActiveErrors;
    final totalActivePublic = this.totalActivePublic;
    return {
      if (totalActiveCrossAccount != null)
        'totalActiveCrossAccount': totalActiveCrossAccount,
      if (totalActiveErrors != null) 'totalActiveErrors': totalActiveErrors,
      if (totalActivePublic != null) 'totalActivePublic': totalActivePublic,
    };
  }
}

/// Contains information about the reason that the retrieval of a recommendation
/// for a finding failed.
///
/// @nodoc
class RecommendationError {
  /// The error code for a failed retrieval of a recommendation for a finding.
  final String code;

  /// The error message for a failed retrieval of a recommendation for a finding.
  final String message;

  RecommendationError({
    required this.code,
    required this.message,
  });

  factory RecommendationError.fromJson(Map<String, dynamic> json) {
    return RecommendationError(
      code: (json['code'] as String?) ?? '',
      message: (json['message'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final code = this.code;
    final message = this.message;
    return {
      'code': code,
      'message': message,
    };
  }
}

/// @nodoc
class RecommendationType {
  static const unusedPermissionRecommendation =
      RecommendationType._('UnusedPermissionRecommendation');

  final String value;

  const RecommendationType._(this.value);

  static const values = [unusedPermissionRecommendation];

  static RecommendationType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => RecommendationType._(value));

  @override
  bool operator ==(other) =>
      other is RecommendationType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class Status {
  static const succeeded = Status._('SUCCEEDED');
  static const failed = Status._('FAILED');
  static const inProgress = Status._('IN_PROGRESS');

  final String value;

  const Status._(this.value);

  static const values = [succeeded, failed, inProgress];

  static Status fromString(String value) =>
      values.firstWhere((e) => e.value == value, orElse: () => Status._(value));

  @override
  bool operator ==(other) => other is Status && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about a recommended step for an unused access analyzer
/// finding.
///
/// @nodoc
class RecommendedStep {
  /// A recommended step for an unused permissions finding.
  final UnusedPermissionsRecommendedStep? unusedPermissionsRecommendedStep;

  RecommendedStep({
    this.unusedPermissionsRecommendedStep,
  });

  factory RecommendedStep.fromJson(Map<String, dynamic> json) {
    return RecommendedStep(
      unusedPermissionsRecommendedStep:
          json['unusedPermissionsRecommendedStep'] != null
              ? UnusedPermissionsRecommendedStep.fromJson(
                  json['unusedPermissionsRecommendedStep']
                      as Map<String, dynamic>)
              : null,
    );
  }

  Map<String, dynamic> toJson() {
    final unusedPermissionsRecommendedStep =
        this.unusedPermissionsRecommendedStep;
    return {
      if (unusedPermissionsRecommendedStep != null)
        'unusedPermissionsRecommendedStep': unusedPermissionsRecommendedStep,
    };
  }
}

/// Contains information about the action to take for a policy in an unused
/// permissions finding.
///
/// @nodoc
class UnusedPermissionsRecommendedStep {
  /// A recommendation of whether to create or detach a policy for an unused
  /// permissions finding.
  final RecommendedRemediationAction recommendedAction;

  /// If the recommended action for the unused permissions finding is to detach a
  /// policy, the ID of an existing policy to be detached.
  final String? existingPolicyId;

  /// The time at which the existing policy for the unused permissions finding was
  /// last updated.
  final DateTime? policyUpdatedAt;

  /// If the recommended action for the unused permissions finding is to replace
  /// the existing policy, the contents of the recommended policy to replace the
  /// policy specified in the <code>existingPolicyId</code> field.
  final String? recommendedPolicy;

  UnusedPermissionsRecommendedStep({
    required this.recommendedAction,
    this.existingPolicyId,
    this.policyUpdatedAt,
    this.recommendedPolicy,
  });

  factory UnusedPermissionsRecommendedStep.fromJson(Map<String, dynamic> json) {
    return UnusedPermissionsRecommendedStep(
      recommendedAction: RecommendedRemediationAction.fromString(
          (json['recommendedAction'] as String?) ?? ''),
      existingPolicyId: json['existingPolicyId'] as String?,
      policyUpdatedAt: timeStampFromJson(json['policyUpdatedAt']),
      recommendedPolicy: json['recommendedPolicy'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final recommendedAction = this.recommendedAction;
    final existingPolicyId = this.existingPolicyId;
    final policyUpdatedAt = this.policyUpdatedAt;
    final recommendedPolicy = this.recommendedPolicy;
    return {
      'recommendedAction': recommendedAction.value,
      if (existingPolicyId != null) 'existingPolicyId': existingPolicyId,
      if (policyUpdatedAt != null)
        'policyUpdatedAt': iso8601ToJson(policyUpdatedAt),
      if (recommendedPolicy != null) 'recommendedPolicy': recommendedPolicy,
    };
  }
}

/// @nodoc
class RecommendedRemediationAction {
  static const createPolicy = RecommendedRemediationAction._('CREATE_POLICY');
  static const detachPolicy = RecommendedRemediationAction._('DETACH_POLICY');

  final String value;

  const RecommendedRemediationAction._(this.value);

  static const values = [createPolicy, detachPolicy];

  static RecommendedRemediationAction fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => RecommendedRemediationAction._(value));

  @override
  bool operator ==(other) =>
      other is RecommendedRemediationAction && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about a finding.
///
/// @nodoc
class Finding {
  /// The time at which the resource was analyzed.
  final DateTime analyzedAt;

  /// The condition in the analyzed policy statement that resulted in a finding.
  final Map<String, String> condition;

  /// The time at which the finding was generated.
  final DateTime createdAt;

  /// The ID of the finding.
  final String id;

  /// The Amazon Web Services account ID that owns the resource.
  final String resourceOwnerAccount;

  /// The type of the resource identified in the finding.
  final ResourceType resourceType;

  /// The current status of the finding.
  final FindingStatus status;

  /// The time at which the finding was updated.
  final DateTime updatedAt;

  /// The action in the analyzed policy statement that an external principal has
  /// permission to use.
  final List<String>? action;

  /// An error.
  final String? error;

  /// Indicates whether the policy that generated the finding allows public access
  /// to the resource.
  final bool? isPublic;

  /// The external principal that has access to a resource within the zone of
  /// trust.
  final Map<String, String>? principal;

  /// The resource that an external principal has access to.
  final String? resource;

  /// The type of restriction applied to the finding by the resource owner with an
  /// Organizations resource control policy (RCP).
  final ResourceControlPolicyRestriction? resourceControlPolicyRestriction;

  /// The sources of the finding. This indicates how the access that generated the
  /// finding is granted. It is populated for Amazon S3 bucket findings.
  final List<FindingSource>? sources;

  Finding({
    required this.analyzedAt,
    required this.condition,
    required this.createdAt,
    required this.id,
    required this.resourceOwnerAccount,
    required this.resourceType,
    required this.status,
    required this.updatedAt,
    this.action,
    this.error,
    this.isPublic,
    this.principal,
    this.resource,
    this.resourceControlPolicyRestriction,
    this.sources,
  });

  factory Finding.fromJson(Map<String, dynamic> json) {
    return Finding(
      analyzedAt: nonNullableTimeStampFromJson(json['analyzedAt'] ?? 0),
      condition: ((json['condition'] as Map<String, dynamic>?) ??
              const <String, dynamic>{})
          .map((k, e) => MapEntry(k, e as String)),
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      id: (json['id'] as String?) ?? '',
      resourceOwnerAccount: (json['resourceOwnerAccount'] as String?) ?? '',
      resourceType:
          ResourceType.fromString((json['resourceType'] as String?) ?? ''),
      status: FindingStatus.fromString((json['status'] as String?) ?? ''),
      updatedAt: nonNullableTimeStampFromJson(json['updatedAt'] ?? 0),
      action:
          (json['action'] as List?)?.nonNulls.map((e) => e as String).toList(),
      error: json['error'] as String?,
      isPublic: json['isPublic'] as bool?,
      principal: (json['principal'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      resource: json['resource'] as String?,
      resourceControlPolicyRestriction:
          (json['resourceControlPolicyRestriction'] as String?)
              ?.let(ResourceControlPolicyRestriction.fromString),
      sources: (json['sources'] as List?)
          ?.nonNulls
          .map((e) => FindingSource.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final analyzedAt = this.analyzedAt;
    final condition = this.condition;
    final createdAt = this.createdAt;
    final id = this.id;
    final resourceOwnerAccount = this.resourceOwnerAccount;
    final resourceType = this.resourceType;
    final status = this.status;
    final updatedAt = this.updatedAt;
    final action = this.action;
    final error = this.error;
    final isPublic = this.isPublic;
    final principal = this.principal;
    final resource = this.resource;
    final resourceControlPolicyRestriction =
        this.resourceControlPolicyRestriction;
    final sources = this.sources;
    return {
      'analyzedAt': iso8601ToJson(analyzedAt),
      'condition': condition,
      'createdAt': iso8601ToJson(createdAt),
      'id': id,
      'resourceOwnerAccount': resourceOwnerAccount,
      'resourceType': resourceType.value,
      'status': status.value,
      'updatedAt': iso8601ToJson(updatedAt),
      if (action != null) 'action': action,
      if (error != null) 'error': error,
      if (isPublic != null) 'isPublic': isPublic,
      if (principal != null) 'principal': principal,
      if (resource != null) 'resource': resource,
      if (resourceControlPolicyRestriction != null)
        'resourceControlPolicyRestriction':
            resourceControlPolicyRestriction.value,
      if (sources != null) 'sources': sources,
    };
  }
}

/// Contains details about the analyzed resource.
///
/// @nodoc
class AnalyzedResource {
  /// The time at which the resource was analyzed.
  final DateTime analyzedAt;

  /// The time at which the finding was created.
  final DateTime createdAt;

  /// Indicates whether the policy that generated the finding grants public access
  /// to the resource.
  final bool isPublic;

  /// The ARN of the resource that was analyzed.
  final String resourceArn;

  /// The Amazon Web Services account ID that owns the resource.
  final String resourceOwnerAccount;

  /// The type of the resource that was analyzed.
  final ResourceType resourceType;

  /// The time at which the finding was updated.
  final DateTime updatedAt;

  /// The actions that an external principal is granted permission to use by the
  /// policy that generated the finding.
  final List<String>? actions;

  /// An error message.
  final String? error;

  /// Indicates how the access that generated the finding is granted. This is
  /// populated for Amazon S3 bucket findings.
  final List<String>? sharedVia;

  /// The current status of the finding generated from the analyzed resource.
  final FindingStatus? status;

  AnalyzedResource({
    required this.analyzedAt,
    required this.createdAt,
    required this.isPublic,
    required this.resourceArn,
    required this.resourceOwnerAccount,
    required this.resourceType,
    required this.updatedAt,
    this.actions,
    this.error,
    this.sharedVia,
    this.status,
  });

  factory AnalyzedResource.fromJson(Map<String, dynamic> json) {
    return AnalyzedResource(
      analyzedAt: nonNullableTimeStampFromJson(json['analyzedAt'] ?? 0),
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      isPublic: (json['isPublic'] as bool?) ?? false,
      resourceArn: (json['resourceArn'] as String?) ?? '',
      resourceOwnerAccount: (json['resourceOwnerAccount'] as String?) ?? '',
      resourceType:
          ResourceType.fromString((json['resourceType'] as String?) ?? ''),
      updatedAt: nonNullableTimeStampFromJson(json['updatedAt'] ?? 0),
      actions:
          (json['actions'] as List?)?.nonNulls.map((e) => e as String).toList(),
      error: json['error'] as String?,
      sharedVia: (json['sharedVia'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      status: (json['status'] as String?)?.let(FindingStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final analyzedAt = this.analyzedAt;
    final createdAt = this.createdAt;
    final isPublic = this.isPublic;
    final resourceArn = this.resourceArn;
    final resourceOwnerAccount = this.resourceOwnerAccount;
    final resourceType = this.resourceType;
    final updatedAt = this.updatedAt;
    final actions = this.actions;
    final error = this.error;
    final sharedVia = this.sharedVia;
    final status = this.status;
    return {
      'analyzedAt': iso8601ToJson(analyzedAt),
      'createdAt': iso8601ToJson(createdAt),
      'isPublic': isPublic,
      'resourceArn': resourceArn,
      'resourceOwnerAccount': resourceOwnerAccount,
      'resourceType': resourceType.value,
      'updatedAt': iso8601ToJson(updatedAt),
      if (actions != null) 'actions': actions,
      if (error != null) 'error': error,
      if (sharedVia != null) 'sharedVia': sharedVia,
      if (status != null) 'status': status.value,
    };
  }
}

/// Contains information about an access preview.
///
/// @nodoc
class AccessPreview {
  /// The ARN of the analyzer used to generate the access preview.
  final String analyzerArn;

  /// A map of resource ARNs for the proposed resource configuration.
  final Map<String, Configuration> configurations;

  /// The time at which the access preview was created.
  final DateTime createdAt;

  /// The unique ID for the access preview.
  final String id;

  /// The status of the access preview.
  ///
  /// <ul>
  /// <li>
  /// <code>Creating</code> - The access preview creation is in progress.
  /// </li>
  /// <li>
  /// <code>Completed</code> - The access preview is complete. You can preview
  /// findings for external access to the resource.
  /// </li>
  /// <li>
  /// <code>Failed</code> - The access preview creation has failed.
  /// </li>
  /// </ul>
  final AccessPreviewStatus status;

  /// Provides more details about the current status of the access preview.
  ///
  /// For example, if the creation of the access preview fails, a
  /// <code>Failed</code> status is returned. This failure can be due to an
  /// internal issue with the analysis or due to an invalid resource
  /// configuration.
  final AccessPreviewStatusReason? statusReason;

  AccessPreview({
    required this.analyzerArn,
    required this.configurations,
    required this.createdAt,
    required this.id,
    required this.status,
    this.statusReason,
  });

  factory AccessPreview.fromJson(Map<String, dynamic> json) {
    return AccessPreview(
      analyzerArn: (json['analyzerArn'] as String?) ?? '',
      configurations: ((json['configurations'] as Map<String, dynamic>?) ??
              const <String, dynamic>{})
          .map((k, e) =>
              MapEntry(k, Configuration.fromJson(e as Map<String, dynamic>))),
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      id: (json['id'] as String?) ?? '',
      status: AccessPreviewStatus.fromString((json['status'] as String?) ?? ''),
      statusReason: json['statusReason'] != null
          ? AccessPreviewStatusReason.fromJson(
              json['statusReason'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final analyzerArn = this.analyzerArn;
    final configurations = this.configurations;
    final createdAt = this.createdAt;
    final id = this.id;
    final status = this.status;
    final statusReason = this.statusReason;
    return {
      'analyzerArn': analyzerArn,
      'configurations': configurations,
      'createdAt': iso8601ToJson(createdAt),
      'id': id,
      'status': status.value,
      if (statusReason != null) 'statusReason': statusReason,
    };
  }
}

/// Access control configuration structures for your resource. You specify the
/// configuration as a type-value pair. You can specify only one type of access
/// control configuration.
///
/// @nodoc
class Configuration {
  /// The access control configuration is for a DynamoDB stream.
  final DynamodbStreamConfiguration? dynamodbStream;

  /// The access control configuration is for a DynamoDB table or index.
  final DynamodbTableConfiguration? dynamodbTable;

  /// The access control configuration is for an Amazon EBS volume snapshot.
  final EbsSnapshotConfiguration? ebsSnapshot;

  /// The access control configuration is for an Amazon ECR repository.
  final EcrRepositoryConfiguration? ecrRepository;

  /// The access control configuration is for an Amazon EFS file system.
  final EfsFileSystemConfiguration? efsFileSystem;

  /// The access control configuration is for an IAM role.
  final IamRoleConfiguration? iamRole;

  /// The access control configuration is for a KMS key.
  final KmsKeyConfiguration? kmsKey;

  /// The access control configuration is for an Amazon RDS DB cluster snapshot.
  final RdsDbClusterSnapshotConfiguration? rdsDbClusterSnapshot;

  /// The access control configuration is for an Amazon RDS DB snapshot.
  final RdsDbSnapshotConfiguration? rdsDbSnapshot;

  /// The access control configuration is for an Amazon S3 bucket.
  final S3BucketConfiguration? s3Bucket;

  /// The access control configuration is for an Amazon S3 directory bucket.
  final S3ExpressDirectoryBucketConfiguration? s3ExpressDirectoryBucket;

  /// The access control configuration is for a Secrets Manager secret.
  final SecretsManagerSecretConfiguration? secretsManagerSecret;

  /// The access control configuration is for an Amazon SNS topic
  final SnsTopicConfiguration? snsTopic;

  /// The access control configuration is for an Amazon SQS queue.
  final SqsQueueConfiguration? sqsQueue;

  Configuration({
    this.dynamodbStream,
    this.dynamodbTable,
    this.ebsSnapshot,
    this.ecrRepository,
    this.efsFileSystem,
    this.iamRole,
    this.kmsKey,
    this.rdsDbClusterSnapshot,
    this.rdsDbSnapshot,
    this.s3Bucket,
    this.s3ExpressDirectoryBucket,
    this.secretsManagerSecret,
    this.snsTopic,
    this.sqsQueue,
  });

  factory Configuration.fromJson(Map<String, dynamic> json) {
    return Configuration(
      dynamodbStream: json['dynamodbStream'] != null
          ? DynamodbStreamConfiguration.fromJson(
              json['dynamodbStream'] as Map<String, dynamic>)
          : null,
      dynamodbTable: json['dynamodbTable'] != null
          ? DynamodbTableConfiguration.fromJson(
              json['dynamodbTable'] as Map<String, dynamic>)
          : null,
      ebsSnapshot: json['ebsSnapshot'] != null
          ? EbsSnapshotConfiguration.fromJson(
              json['ebsSnapshot'] as Map<String, dynamic>)
          : null,
      ecrRepository: json['ecrRepository'] != null
          ? EcrRepositoryConfiguration.fromJson(
              json['ecrRepository'] as Map<String, dynamic>)
          : null,
      efsFileSystem: json['efsFileSystem'] != null
          ? EfsFileSystemConfiguration.fromJson(
              json['efsFileSystem'] as Map<String, dynamic>)
          : null,
      iamRole: json['iamRole'] != null
          ? IamRoleConfiguration.fromJson(
              json['iamRole'] as Map<String, dynamic>)
          : null,
      kmsKey: json['kmsKey'] != null
          ? KmsKeyConfiguration.fromJson(json['kmsKey'] as Map<String, dynamic>)
          : null,
      rdsDbClusterSnapshot: json['rdsDbClusterSnapshot'] != null
          ? RdsDbClusterSnapshotConfiguration.fromJson(
              json['rdsDbClusterSnapshot'] as Map<String, dynamic>)
          : null,
      rdsDbSnapshot: json['rdsDbSnapshot'] != null
          ? RdsDbSnapshotConfiguration.fromJson(
              json['rdsDbSnapshot'] as Map<String, dynamic>)
          : null,
      s3Bucket: json['s3Bucket'] != null
          ? S3BucketConfiguration.fromJson(
              json['s3Bucket'] as Map<String, dynamic>)
          : null,
      s3ExpressDirectoryBucket: json['s3ExpressDirectoryBucket'] != null
          ? S3ExpressDirectoryBucketConfiguration.fromJson(
              json['s3ExpressDirectoryBucket'] as Map<String, dynamic>)
          : null,
      secretsManagerSecret: json['secretsManagerSecret'] != null
          ? SecretsManagerSecretConfiguration.fromJson(
              json['secretsManagerSecret'] as Map<String, dynamic>)
          : null,
      snsTopic: json['snsTopic'] != null
          ? SnsTopicConfiguration.fromJson(
              json['snsTopic'] as Map<String, dynamic>)
          : null,
      sqsQueue: json['sqsQueue'] != null
          ? SqsQueueConfiguration.fromJson(
              json['sqsQueue'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final dynamodbStream = this.dynamodbStream;
    final dynamodbTable = this.dynamodbTable;
    final ebsSnapshot = this.ebsSnapshot;
    final ecrRepository = this.ecrRepository;
    final efsFileSystem = this.efsFileSystem;
    final iamRole = this.iamRole;
    final kmsKey = this.kmsKey;
    final rdsDbClusterSnapshot = this.rdsDbClusterSnapshot;
    final rdsDbSnapshot = this.rdsDbSnapshot;
    final s3Bucket = this.s3Bucket;
    final s3ExpressDirectoryBucket = this.s3ExpressDirectoryBucket;
    final secretsManagerSecret = this.secretsManagerSecret;
    final snsTopic = this.snsTopic;
    final sqsQueue = this.sqsQueue;
    return {
      if (dynamodbStream != null) 'dynamodbStream': dynamodbStream,
      if (dynamodbTable != null) 'dynamodbTable': dynamodbTable,
      if (ebsSnapshot != null) 'ebsSnapshot': ebsSnapshot,
      if (ecrRepository != null) 'ecrRepository': ecrRepository,
      if (efsFileSystem != null) 'efsFileSystem': efsFileSystem,
      if (iamRole != null) 'iamRole': iamRole,
      if (kmsKey != null) 'kmsKey': kmsKey,
      if (rdsDbClusterSnapshot != null)
        'rdsDbClusterSnapshot': rdsDbClusterSnapshot,
      if (rdsDbSnapshot != null) 'rdsDbSnapshot': rdsDbSnapshot,
      if (s3Bucket != null) 's3Bucket': s3Bucket,
      if (s3ExpressDirectoryBucket != null)
        's3ExpressDirectoryBucket': s3ExpressDirectoryBucket,
      if (secretsManagerSecret != null)
        'secretsManagerSecret': secretsManagerSecret,
      if (snsTopic != null) 'snsTopic': snsTopic,
      if (sqsQueue != null) 'sqsQueue': sqsQueue,
    };
  }
}

/// The proposed access control configuration for an Amazon EBS volume snapshot.
/// You can propose a configuration for a new Amazon EBS volume snapshot or an
/// Amazon EBS volume snapshot that you own by specifying the user IDs, groups,
/// and optional KMS encryption key. For more information, see <a
/// href="https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_ModifySnapshotAttribute.html">ModifySnapshotAttribute</a>.
///
/// @nodoc
class EbsSnapshotConfiguration {
  /// The groups that have access to the Amazon EBS volume snapshot. If the value
  /// <code>all</code> is specified, then the Amazon EBS volume snapshot is
  /// public.
  ///
  /// <ul>
  /// <li>
  /// If the configuration is for an existing Amazon EBS volume snapshot and you
  /// do not specify the <code>groups</code>, then the access preview uses the
  /// existing shared <code>groups</code> for the snapshot.
  /// </li>
  /// <li>
  /// If the access preview is for a new resource and you do not specify the
  /// <code>groups</code>, then the access preview considers the snapshot without
  /// any <code>groups</code>.
  /// </li>
  /// <li>
  /// To propose deletion of existing shared <code>groups</code>, you can specify
  /// an empty list for <code>groups</code>.
  /// </li>
  /// </ul>
  final List<String>? groups;

  /// The KMS key identifier for an encrypted Amazon EBS volume snapshot. The KMS
  /// key identifier is the key ARN, key ID, alias ARN, or alias name for the KMS
  /// key.
  ///
  /// <ul>
  /// <li>
  /// If the configuration is for an existing Amazon EBS volume snapshot and you
  /// do not specify the <code>kmsKeyId</code>, or you specify an empty string,
  /// then the access preview uses the existing <code>kmsKeyId</code> of the
  /// snapshot.
  /// </li>
  /// <li>
  /// If the access preview is for a new resource and you do not specify the
  /// <code>kmsKeyId</code>, the access preview considers the snapshot as
  /// unencrypted.
  /// </li>
  /// </ul>
  final String? kmsKeyId;

  /// The IDs of the Amazon Web Services accounts that have access to the Amazon
  /// EBS volume snapshot.
  ///
  /// <ul>
  /// <li>
  /// If the configuration is for an existing Amazon EBS volume snapshot and you
  /// do not specify the <code>userIds</code>, then the access preview uses the
  /// existing shared <code>userIds</code> for the snapshot.
  /// </li>
  /// <li>
  /// If the access preview is for a new resource and you do not specify the
  /// <code>userIds</code>, then the access preview considers the snapshot without
  /// any <code>userIds</code>.
  /// </li>
  /// <li>
  /// To propose deletion of existing shared <code>accountIds</code>, you can
  /// specify an empty list for <code>userIds</code>.
  /// </li>
  /// </ul>
  final List<String>? userIds;

  EbsSnapshotConfiguration({
    this.groups,
    this.kmsKeyId,
    this.userIds,
  });

  factory EbsSnapshotConfiguration.fromJson(Map<String, dynamic> json) {
    return EbsSnapshotConfiguration(
      groups:
          (json['groups'] as List?)?.nonNulls.map((e) => e as String).toList(),
      kmsKeyId: json['kmsKeyId'] as String?,
      userIds:
          (json['userIds'] as List?)?.nonNulls.map((e) => e as String).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final groups = this.groups;
    final kmsKeyId = this.kmsKeyId;
    final userIds = this.userIds;
    return {
      if (groups != null) 'groups': groups,
      if (kmsKeyId != null) 'kmsKeyId': kmsKeyId,
      if (userIds != null) 'userIds': userIds,
    };
  }
}

/// The proposed access control configuration for an Amazon ECR repository. You
/// can propose a configuration for a new Amazon ECR repository or an existing
/// Amazon ECR repository that you own by specifying the Amazon ECR policy. For
/// more information, see <a
/// href="https://docs.aws.amazon.com/AmazonECR/latest/APIReference/API_Repository.html">Repository</a>.
///
/// <ul>
/// <li>
/// If the configuration is for an existing Amazon ECR repository and you do not
/// specify the Amazon ECR policy, then the access preview uses the existing
/// Amazon ECR policy for the repository.
/// </li>
/// <li>
/// If the access preview is for a new resource and you do not specify the
/// policy, then the access preview assumes an Amazon ECR repository without a
/// policy.
/// </li>
/// <li>
/// To propose deletion of an existing Amazon ECR repository policy, you can
/// specify an empty string for the Amazon ECR policy.
/// </li>
/// </ul>
///
/// @nodoc
class EcrRepositoryConfiguration {
  /// The JSON repository policy text to apply to the Amazon ECR repository. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/AmazonECR/latest/userguide/repository-policy-examples.html">Private
  /// repository policy examples</a> in the <i>Amazon ECR User Guide</i>.
  final String? repositoryPolicy;

  EcrRepositoryConfiguration({
    this.repositoryPolicy,
  });

  factory EcrRepositoryConfiguration.fromJson(Map<String, dynamic> json) {
    return EcrRepositoryConfiguration(
      repositoryPolicy: json['repositoryPolicy'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final repositoryPolicy = this.repositoryPolicy;
    return {
      if (repositoryPolicy != null) 'repositoryPolicy': repositoryPolicy,
    };
  }
}

/// The proposed access control configuration for an IAM role. You can propose a
/// configuration for a new IAM role or an existing IAM role that you own by
/// specifying the trust policy. If the configuration is for a new IAM role, you
/// must specify the trust policy. If the configuration is for an existing IAM
/// role that you own and you do not propose the trust policy, the access
/// preview uses the existing trust policy for the role. The proposed trust
/// policy cannot be an empty string. For more information about role trust
/// policy limits, see <a
/// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-quotas.html">IAM
/// and STS quotas</a>.
///
/// @nodoc
class IamRoleConfiguration {
  /// The proposed trust policy for the IAM role.
  final String? trustPolicy;

  IamRoleConfiguration({
    this.trustPolicy,
  });

  factory IamRoleConfiguration.fromJson(Map<String, dynamic> json) {
    return IamRoleConfiguration(
      trustPolicy: json['trustPolicy'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final trustPolicy = this.trustPolicy;
    return {
      if (trustPolicy != null) 'trustPolicy': trustPolicy,
    };
  }
}

/// The proposed access control configuration for an Amazon EFS file system. You
/// can propose a configuration for a new Amazon EFS file system or an existing
/// Amazon EFS file system that you own by specifying the Amazon EFS policy. For
/// more information, see <a
/// href="https://docs.aws.amazon.com/efs/latest/ug/using-fs.html">Using file
/// systems in Amazon EFS</a>.
///
/// <ul>
/// <li>
/// If the configuration is for an existing Amazon EFS file system and you do
/// not specify the Amazon EFS policy, then the access preview uses the existing
/// Amazon EFS policy for the file system.
/// </li>
/// <li>
/// If the access preview is for a new resource and you do not specify the
/// policy, then the access preview assumes an Amazon EFS file system without a
/// policy.
/// </li>
/// <li>
/// To propose deletion of an existing Amazon EFS file system policy, you can
/// specify an empty string for the Amazon EFS policy.
/// </li>
/// </ul>
///
/// @nodoc
class EfsFileSystemConfiguration {
  /// The JSON policy definition to apply to the Amazon EFS file system. For more
  /// information on the elements that make up a file system policy, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/access-control-overview.html#access-control-manage-access-intro-resource-policies">Amazon
  /// EFS Resource-based policies</a>.
  final String? fileSystemPolicy;

  EfsFileSystemConfiguration({
    this.fileSystemPolicy,
  });

  factory EfsFileSystemConfiguration.fromJson(Map<String, dynamic> json) {
    return EfsFileSystemConfiguration(
      fileSystemPolicy: json['fileSystemPolicy'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final fileSystemPolicy = this.fileSystemPolicy;
    return {
      if (fileSystemPolicy != null) 'fileSystemPolicy': fileSystemPolicy,
    };
  }
}

/// Proposed access control configuration for a KMS key. You can propose a
/// configuration for a new KMS key or an existing KMS key that you own by
/// specifying the key policy and KMS grant configuration. If the configuration
/// is for an existing key and you do not specify the key policy, the access
/// preview uses the existing policy for the key. If the access preview is for a
/// new resource and you do not specify the key policy, then the access preview
/// uses the default key policy. The proposed key policy cannot be an empty
/// string. For more information, see <a
/// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-policies.html#key-policy-default">Default
/// key policy</a>. For more information about key policy limits, see <a
/// href="https://docs.aws.amazon.com/kms/latest/developerguide/resource-limits.html">Resource
/// quotas</a>.
/// <p/>
///
/// @nodoc
class KmsKeyConfiguration {
  /// A list of proposed grant configurations for the KMS key. If the proposed
  /// grant configuration is for an existing key, the access preview uses the
  /// proposed list of grant configurations in place of the existing grants.
  /// Otherwise, the access preview uses the existing grants for the key.
  final List<KmsGrantConfiguration>? grants;

  /// Resource policy configuration for the KMS key. The only valid value for the
  /// name of the key policy is <code>default</code>. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-policies.html#key-policy-default">Default
  /// key policy</a>.
  final Map<String, String>? keyPolicies;

  KmsKeyConfiguration({
    this.grants,
    this.keyPolicies,
  });

  factory KmsKeyConfiguration.fromJson(Map<String, dynamic> json) {
    return KmsKeyConfiguration(
      grants: (json['grants'] as List?)
          ?.nonNulls
          .map((e) => KmsGrantConfiguration.fromJson(e as Map<String, dynamic>))
          .toList(),
      keyPolicies: (json['keyPolicies'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final grants = this.grants;
    final keyPolicies = this.keyPolicies;
    return {
      if (grants != null) 'grants': grants,
      if (keyPolicies != null) 'keyPolicies': keyPolicies,
    };
  }
}

/// The proposed access control configuration for an Amazon RDS DB cluster
/// snapshot. You can propose a configuration for a new Amazon RDS DB cluster
/// snapshot or an Amazon RDS DB cluster snapshot that you own by specifying the
/// <code>RdsDbClusterSnapshotAttributeValue</code> and optional KMS encryption
/// key. For more information, see <a
/// href="https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_ModifyDBClusterSnapshotAttribute.html">ModifyDBClusterSnapshotAttribute</a>.
///
/// @nodoc
class RdsDbClusterSnapshotConfiguration {
  /// The names and values of manual DB cluster snapshot attributes. Manual DB
  /// cluster snapshot attributes are used to authorize other Amazon Web Services
  /// accounts to restore a manual DB cluster snapshot. The only valid value for
  /// <code>AttributeName</code> for the attribute map is <code>restore</code>
  final Map<String, RdsDbClusterSnapshotAttributeValue>? attributes;

  /// The KMS key identifier for an encrypted Amazon RDS DB cluster snapshot. The
  /// KMS key identifier is the key ARN, key ID, alias ARN, or alias name for the
  /// KMS key.
  ///
  /// <ul>
  /// <li>
  /// If the configuration is for an existing Amazon RDS DB cluster snapshot and
  /// you do not specify the <code>kmsKeyId</code>, or you specify an empty
  /// string, then the access preview uses the existing <code>kmsKeyId</code> of
  /// the snapshot.
  /// </li>
  /// <li>
  /// If the access preview is for a new resource and you do not specify the
  /// specify the <code>kmsKeyId</code>, then the access preview considers the
  /// snapshot as unencrypted.
  /// </li>
  /// </ul>
  final String? kmsKeyId;

  RdsDbClusterSnapshotConfiguration({
    this.attributes,
    this.kmsKeyId,
  });

  factory RdsDbClusterSnapshotConfiguration.fromJson(
      Map<String, dynamic> json) {
    return RdsDbClusterSnapshotConfiguration(
      attributes: (json['attributes'] as Map<String, dynamic>?)?.map((k, e) =>
          MapEntry(
              k,
              RdsDbClusterSnapshotAttributeValue.fromJson(
                  e as Map<String, dynamic>))),
      kmsKeyId: json['kmsKeyId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final attributes = this.attributes;
    final kmsKeyId = this.kmsKeyId;
    return {
      if (attributes != null) 'attributes': attributes,
      if (kmsKeyId != null) 'kmsKeyId': kmsKeyId,
    };
  }
}

/// The proposed access control configuration for an Amazon RDS DB snapshot. You
/// can propose a configuration for a new Amazon RDS DB snapshot or an Amazon
/// RDS DB snapshot that you own by specifying the
/// <code>RdsDbSnapshotAttributeValue</code> and optional KMS encryption key.
/// For more information, see <a
/// href="https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_ModifyDBSnapshotAttribute.html">ModifyDBSnapshotAttribute</a>.
///
/// @nodoc
class RdsDbSnapshotConfiguration {
  /// The names and values of manual DB snapshot attributes. Manual DB snapshot
  /// attributes are used to authorize other Amazon Web Services accounts to
  /// restore a manual DB snapshot. The only valid value for
  /// <code>attributeName</code> for the attribute map is restore.
  final Map<String, RdsDbSnapshotAttributeValue>? attributes;

  /// The KMS key identifier for an encrypted Amazon RDS DB snapshot. The KMS key
  /// identifier is the key ARN, key ID, alias ARN, or alias name for the KMS key.
  ///
  /// <ul>
  /// <li>
  /// If the configuration is for an existing Amazon RDS DB snapshot and you do
  /// not specify the <code>kmsKeyId</code>, or you specify an empty string, then
  /// the access preview uses the existing <code>kmsKeyId</code> of the snapshot.
  /// </li>
  /// <li>
  /// If the access preview is for a new resource and you do not specify the
  /// specify the <code>kmsKeyId</code>, then the access preview considers the
  /// snapshot as unencrypted.
  /// </li>
  /// </ul>
  final String? kmsKeyId;

  RdsDbSnapshotConfiguration({
    this.attributes,
    this.kmsKeyId,
  });

  factory RdsDbSnapshotConfiguration.fromJson(Map<String, dynamic> json) {
    return RdsDbSnapshotConfiguration(
      attributes: (json['attributes'] as Map<String, dynamic>?)?.map((k, e) =>
          MapEntry(k,
              RdsDbSnapshotAttributeValue.fromJson(e as Map<String, dynamic>))),
      kmsKeyId: json['kmsKeyId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final attributes = this.attributes;
    final kmsKeyId = this.kmsKeyId;
    return {
      if (attributes != null) 'attributes': attributes,
      if (kmsKeyId != null) 'kmsKeyId': kmsKeyId,
    };
  }
}

/// The configuration for a Secrets Manager secret. For more information, see <a
/// href="https://docs.aws.amazon.com/secretsmanager/latest/apireference/API_CreateSecret.html">CreateSecret</a>.
///
/// You can propose a configuration for a new secret or an existing secret that
/// you own by specifying the secret policy and optional KMS encryption key. If
/// the configuration is for an existing secret and you do not specify the
/// secret policy, the access preview uses the existing policy for the secret.
/// If the access preview is for a new resource and you do not specify the
/// policy, the access preview assumes a secret without a policy. To propose
/// deletion of an existing policy, you can specify an empty string. If the
/// proposed configuration is for a new secret and you do not specify the KMS
/// key ID, the access preview uses the Amazon Web Services managed key
/// <code>aws/secretsmanager</code>. If you specify an empty string for the KMS
/// key ID, the access preview uses the Amazon Web Services managed key of the
/// Amazon Web Services account. For more information about secret policy
/// limits, see <a
/// href="https://docs.aws.amazon.com/secretsmanager/latest/userguide/reference_limits.html">Quotas
/// for Secrets Manager.</a>.
///
/// @nodoc
class SecretsManagerSecretConfiguration {
  /// The proposed ARN, key ID, or alias of the KMS key.
  final String? kmsKeyId;

  /// The proposed resource policy defining who can access or manage the secret.
  final String? secretPolicy;

  SecretsManagerSecretConfiguration({
    this.kmsKeyId,
    this.secretPolicy,
  });

  factory SecretsManagerSecretConfiguration.fromJson(
      Map<String, dynamic> json) {
    return SecretsManagerSecretConfiguration(
      kmsKeyId: json['kmsKeyId'] as String?,
      secretPolicy: json['secretPolicy'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final kmsKeyId = this.kmsKeyId;
    final secretPolicy = this.secretPolicy;
    return {
      if (kmsKeyId != null) 'kmsKeyId': kmsKeyId,
      if (secretPolicy != null) 'secretPolicy': secretPolicy,
    };
  }
}

/// Proposed access control configuration for an Amazon S3 bucket. You can
/// propose a configuration for a new Amazon S3 bucket or an existing Amazon S3
/// bucket that you own by specifying the Amazon S3 bucket policy, bucket ACLs,
/// bucket BPA settings, Amazon S3 access points, and multi-region access points
/// attached to the bucket. If the configuration is for an existing Amazon S3
/// bucket and you do not specify the Amazon S3 bucket policy, the access
/// preview uses the existing policy attached to the bucket. If the access
/// preview is for a new resource and you do not specify the Amazon S3 bucket
/// policy, the access preview assumes a bucket without a policy. To propose
/// deletion of an existing bucket policy, you can specify an empty string. For
/// more information about bucket policy limits, see <a
/// href="https://docs.aws.amazon.com/AmazonS3/latest/dev/example-bucket-policies.html">Bucket
/// Policy Examples</a>.
///
/// @nodoc
class S3BucketConfiguration {
  /// The configuration of Amazon S3 access points or multi-region access points
  /// for the bucket. You can propose up to 10 new access points per bucket.
  final Map<String, S3AccessPointConfiguration>? accessPoints;

  /// The proposed list of ACL grants for the Amazon S3 bucket. You can propose up
  /// to 100 ACL grants per bucket. If the proposed grant configuration is for an
  /// existing bucket, the access preview uses the proposed list of grant
  /// configurations in place of the existing grants. Otherwise, the access
  /// preview uses the existing grants for the bucket.
  final List<S3BucketAclGrantConfiguration>? bucketAclGrants;

  /// The proposed bucket policy for the Amazon S3 bucket.
  final String? bucketPolicy;

  /// The proposed block public access configuration for the Amazon S3 bucket.
  final S3PublicAccessBlockConfiguration? bucketPublicAccessBlock;

  S3BucketConfiguration({
    this.accessPoints,
    this.bucketAclGrants,
    this.bucketPolicy,
    this.bucketPublicAccessBlock,
  });

  factory S3BucketConfiguration.fromJson(Map<String, dynamic> json) {
    return S3BucketConfiguration(
      accessPoints: (json['accessPoints'] as Map<String, dynamic>?)?.map(
          (k, e) => MapEntry(k,
              S3AccessPointConfiguration.fromJson(e as Map<String, dynamic>))),
      bucketAclGrants: (json['bucketAclGrants'] as List?)
          ?.nonNulls
          .map((e) =>
              S3BucketAclGrantConfiguration.fromJson(e as Map<String, dynamic>))
          .toList(),
      bucketPolicy: json['bucketPolicy'] as String?,
      bucketPublicAccessBlock: json['bucketPublicAccessBlock'] != null
          ? S3PublicAccessBlockConfiguration.fromJson(
              json['bucketPublicAccessBlock'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final accessPoints = this.accessPoints;
    final bucketAclGrants = this.bucketAclGrants;
    final bucketPolicy = this.bucketPolicy;
    final bucketPublicAccessBlock = this.bucketPublicAccessBlock;
    return {
      if (accessPoints != null) 'accessPoints': accessPoints,
      if (bucketAclGrants != null) 'bucketAclGrants': bucketAclGrants,
      if (bucketPolicy != null) 'bucketPolicy': bucketPolicy,
      if (bucketPublicAccessBlock != null)
        'bucketPublicAccessBlock': bucketPublicAccessBlock,
    };
  }
}

/// The proposed access control configuration for an Amazon SNS topic. You can
/// propose a configuration for a new Amazon SNS topic or an existing Amazon SNS
/// topic that you own by specifying the policy. If the configuration is for an
/// existing Amazon SNS topic and you do not specify the Amazon SNS policy, then
/// the access preview uses the existing Amazon SNS policy for the topic. If the
/// access preview is for a new resource and you do not specify the policy, then
/// the access preview assumes an Amazon SNS topic without a policy. To propose
/// deletion of an existing Amazon SNS topic policy, you can specify an empty
/// string for the Amazon SNS policy. For more information, see <a
/// href="https://docs.aws.amazon.com/sns/latest/api/API_Topic.html">Topic</a>.
///
/// @nodoc
class SnsTopicConfiguration {
  /// The JSON policy text that defines who can access an Amazon SNS topic. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/sns/latest/dg/sns-access-policy-use-cases.html">Example
  /// cases for Amazon SNS access control</a> in the <i>Amazon SNS Developer
  /// Guide</i>.
  final String? topicPolicy;

  SnsTopicConfiguration({
    this.topicPolicy,
  });

  factory SnsTopicConfiguration.fromJson(Map<String, dynamic> json) {
    return SnsTopicConfiguration(
      topicPolicy: json['topicPolicy'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final topicPolicy = this.topicPolicy;
    return {
      if (topicPolicy != null) 'topicPolicy': topicPolicy,
    };
  }
}

/// The proposed access control configuration for an Amazon SQS queue. You can
/// propose a configuration for a new Amazon SQS queue or an existing Amazon SQS
/// queue that you own by specifying the Amazon SQS policy. If the configuration
/// is for an existing Amazon SQS queue and you do not specify the Amazon SQS
/// policy, the access preview uses the existing Amazon SQS policy for the
/// queue. If the access preview is for a new resource and you do not specify
/// the policy, the access preview assumes an Amazon SQS queue without a policy.
/// To propose deletion of an existing Amazon SQS queue policy, you can specify
/// an empty string for the Amazon SQS policy. For more information about Amazon
/// SQS policy limits, see <a
/// href="https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/quotas-policies.html">Quotas
/// related to policies</a>.
///
/// @nodoc
class SqsQueueConfiguration {
  /// The proposed resource policy for the Amazon SQS queue.
  final String? queuePolicy;

  SqsQueueConfiguration({
    this.queuePolicy,
  });

  factory SqsQueueConfiguration.fromJson(Map<String, dynamic> json) {
    return SqsQueueConfiguration(
      queuePolicy: json['queuePolicy'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final queuePolicy = this.queuePolicy;
    return {
      if (queuePolicy != null) 'queuePolicy': queuePolicy,
    };
  }
}

/// Proposed access control configuration for an Amazon S3 directory bucket. You
/// can propose a configuration for a new Amazon S3 directory bucket or an
/// existing Amazon S3 directory bucket that you own by specifying the Amazon S3
/// bucket policy. If the configuration is for an existing Amazon S3 directory
/// bucket and you do not specify the Amazon S3 bucket policy, the access
/// preview uses the existing policy attached to the directory bucket. If the
/// access preview is for a new resource and you do not specify the Amazon S3
/// bucket policy, the access preview assumes an directory bucket without a
/// policy. To propose deletion of an existing bucket policy, you can specify an
/// empty string. For more information about Amazon S3 directory bucket
/// policies, see <a
/// href="https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-express-security-iam-example-bucket-policies.html">Example
/// bucket policies for directory buckets</a> in the Amazon Simple Storage
/// Service User Guide.
///
/// @nodoc
class S3ExpressDirectoryBucketConfiguration {
  /// The proposed access points for the Amazon S3 directory bucket.
  final Map<String, S3ExpressDirectoryAccessPointConfiguration>? accessPoints;

  /// The proposed bucket policy for the Amazon S3 directory bucket.
  final String? bucketPolicy;

  S3ExpressDirectoryBucketConfiguration({
    this.accessPoints,
    this.bucketPolicy,
  });

  factory S3ExpressDirectoryBucketConfiguration.fromJson(
      Map<String, dynamic> json) {
    return S3ExpressDirectoryBucketConfiguration(
      accessPoints: (json['accessPoints'] as Map<String, dynamic>?)?.map(
          (k, e) => MapEntry(
              k,
              S3ExpressDirectoryAccessPointConfiguration.fromJson(
                  e as Map<String, dynamic>))),
      bucketPolicy: json['bucketPolicy'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accessPoints = this.accessPoints;
    final bucketPolicy = this.bucketPolicy;
    return {
      if (accessPoints != null) 'accessPoints': accessPoints,
      if (bucketPolicy != null) 'bucketPolicy': bucketPolicy,
    };
  }
}

/// The proposed access control configuration for a DynamoDB stream. You can
/// propose a configuration for a new DynamoDB stream or an existing DynamoDB
/// stream that you own by specifying the policy for the DynamoDB stream. For
/// more information, see <a
/// href="https://docs.aws.amazon.com/amazondynamodb/latest/APIReference/API_PutResourcePolicy.html">PutResourcePolicy</a>.
///
/// <ul>
/// <li>
/// If the configuration is for an existing DynamoDB stream and you do not
/// specify the DynamoDB policy, then the access preview uses the existing
/// DynamoDB policy for the stream.
/// </li>
/// <li>
/// If the access preview is for a new resource and you do not specify the
/// policy, then the access preview assumes a DynamoDB stream without a policy.
/// </li>
/// <li>
/// To propose deletion of an existing DynamoDB stream policy, you can specify
/// an empty string for the DynamoDB policy.
/// </li>
/// </ul>
///
/// @nodoc
class DynamodbStreamConfiguration {
  /// The proposed resource policy defining who can access or manage the DynamoDB
  /// stream.
  final String? streamPolicy;

  DynamodbStreamConfiguration({
    this.streamPolicy,
  });

  factory DynamodbStreamConfiguration.fromJson(Map<String, dynamic> json) {
    return DynamodbStreamConfiguration(
      streamPolicy: json['streamPolicy'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final streamPolicy = this.streamPolicy;
    return {
      if (streamPolicy != null) 'streamPolicy': streamPolicy,
    };
  }
}

/// The proposed access control configuration for a DynamoDB table or index. You
/// can propose a configuration for a new DynamoDB table or index or an existing
/// DynamoDB table or index that you own by specifying the policy for the
/// DynamoDB table or index. For more information, see <a
/// href="https://docs.aws.amazon.com/amazondynamodb/latest/APIReference/API_PutResourcePolicy.html">PutResourcePolicy</a>.
///
/// <ul>
/// <li>
/// If the configuration is for an existing DynamoDB table or index and you do
/// not specify the DynamoDB policy, then the access preview uses the existing
/// DynamoDB policy for the table or index.
/// </li>
/// <li>
/// If the access preview is for a new resource and you do not specify the
/// policy, then the access preview assumes a DynamoDB table without a policy.
/// </li>
/// <li>
/// To propose deletion of an existing DynamoDB table or index policy, you can
/// specify an empty string for the DynamoDB policy.
/// </li>
/// </ul>
///
/// @nodoc
class DynamodbTableConfiguration {
  /// The proposed resource policy defining who can access or manage the DynamoDB
  /// table.
  final String? tablePolicy;

  DynamodbTableConfiguration({
    this.tablePolicy,
  });

  factory DynamodbTableConfiguration.fromJson(Map<String, dynamic> json) {
    return DynamodbTableConfiguration(
      tablePolicy: json['tablePolicy'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final tablePolicy = this.tablePolicy;
    return {
      if (tablePolicy != null) 'tablePolicy': tablePolicy,
    };
  }
}

/// Proposed configuration for an access point attached to an Amazon S3
/// directory bucket. You can propose up to 10 access points per bucket. If the
/// proposed access point configuration is for an existing Amazon S3 directory
/// bucket, the access preview uses the proposed access point configuration in
/// place of the existing access points. To propose an access point without a
/// policy, you can provide an empty string as the access point policy. For more
/// information about access points for Amazon S3 directory buckets, see <a
/// href="https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-points-directory-buckets.html">Managing
/// access to directory buckets with access points</a> in the Amazon Simple
/// Storage Service User Guide.
///
/// @nodoc
class S3ExpressDirectoryAccessPointConfiguration {
  /// The proposed access point policy for an Amazon S3 directory bucket access
  /// point.
  final String? accessPointPolicy;
  final NetworkOriginConfiguration? networkOrigin;

  S3ExpressDirectoryAccessPointConfiguration({
    this.accessPointPolicy,
    this.networkOrigin,
  });

  factory S3ExpressDirectoryAccessPointConfiguration.fromJson(
      Map<String, dynamic> json) {
    return S3ExpressDirectoryAccessPointConfiguration(
      accessPointPolicy: json['accessPointPolicy'] as String?,
      networkOrigin: json['networkOrigin'] != null
          ? NetworkOriginConfiguration.fromJson(
              json['networkOrigin'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final accessPointPolicy = this.accessPointPolicy;
    final networkOrigin = this.networkOrigin;
    return {
      if (accessPointPolicy != null) 'accessPointPolicy': accessPointPolicy,
      if (networkOrigin != null) 'networkOrigin': networkOrigin,
    };
  }
}

/// The proposed <code>InternetConfiguration</code> or
/// <code>VpcConfiguration</code> to apply to the Amazon S3 access point. You
/// can make the access point accessible from the internet, or you can specify
/// that all requests made through that access point must originate from a
/// specific virtual private cloud (VPC). You can specify only one type of
/// network configuration. For more information, see <a
/// href="https://docs.aws.amazon.com/AmazonS3/latest/dev/creating-access-points.html">Creating
/// access points</a>.
///
/// @nodoc
class NetworkOriginConfiguration {
  /// The configuration for the Amazon S3 access point or multi-region access
  /// point with an <code>Internet</code> origin.
  final InternetConfiguration? internetConfiguration;
  final VpcConfiguration? vpcConfiguration;

  NetworkOriginConfiguration({
    this.internetConfiguration,
    this.vpcConfiguration,
  });

  factory NetworkOriginConfiguration.fromJson(Map<String, dynamic> json) {
    return NetworkOriginConfiguration(
      internetConfiguration: json['internetConfiguration'] != null
          ? InternetConfiguration.fromJson(
              json['internetConfiguration'] as Map<String, dynamic>)
          : null,
      vpcConfiguration: json['vpcConfiguration'] != null
          ? VpcConfiguration.fromJson(
              json['vpcConfiguration'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final internetConfiguration = this.internetConfiguration;
    final vpcConfiguration = this.vpcConfiguration;
    return {
      if (internetConfiguration != null)
        'internetConfiguration': internetConfiguration,
      if (vpcConfiguration != null) 'vpcConfiguration': vpcConfiguration,
    };
  }
}

/// The proposed virtual private cloud (VPC) configuration for the Amazon S3
/// access point. VPC configuration does not apply to multi-region access
/// points. For more information, see <a
/// href="https://docs.aws.amazon.com/AmazonS3/latest/API/API_control_VpcConfiguration.html">VpcConfiguration</a>.
///
/// @nodoc
class VpcConfiguration {
  /// If this field is specified, this access point will only allow connections
  /// from the specified VPC ID.
  final String vpcId;

  VpcConfiguration({
    required this.vpcId,
  });

  factory VpcConfiguration.fromJson(Map<String, dynamic> json) {
    return VpcConfiguration(
      vpcId: (json['vpcId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final vpcId = this.vpcId;
    return {
      'vpcId': vpcId,
    };
  }
}

/// This configuration sets the network origin for the Amazon S3 access point or
/// multi-region access point to <code>Internet</code>.
///
/// @nodoc
class InternetConfiguration {
  InternetConfiguration();

  factory InternetConfiguration.fromJson(Map<String, dynamic> _) {
    return InternetConfiguration();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// The <code>PublicAccessBlock</code> configuration to apply to this Amazon S3
/// bucket. If the proposed configuration is for an existing Amazon S3 bucket
/// and the configuration is not specified, the access preview uses the existing
/// setting. If the proposed configuration is for a new bucket and the
/// configuration is not specified, the access preview uses <code>false</code>.
/// If the proposed configuration is for a new access point or multi-region
/// access point and the access point BPA configuration is not specified, the
/// access preview uses <code>true</code>. For more information, see <a
/// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-properties-s3-bucket-publicaccessblockconfiguration.html">PublicAccessBlockConfiguration</a>.
///
/// @nodoc
class S3PublicAccessBlockConfiguration {
  /// Specifies whether Amazon S3 should ignore public ACLs for this bucket and
  /// objects in this bucket.
  final bool ignorePublicAcls;

  /// Specifies whether Amazon S3 should restrict public bucket policies for this
  /// bucket.
  final bool restrictPublicBuckets;

  S3PublicAccessBlockConfiguration({
    required this.ignorePublicAcls,
    required this.restrictPublicBuckets,
  });

  factory S3PublicAccessBlockConfiguration.fromJson(Map<String, dynamic> json) {
    return S3PublicAccessBlockConfiguration(
      ignorePublicAcls: (json['ignorePublicAcls'] as bool?) ?? false,
      restrictPublicBuckets: (json['restrictPublicBuckets'] as bool?) ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    final ignorePublicAcls = this.ignorePublicAcls;
    final restrictPublicBuckets = this.restrictPublicBuckets;
    return {
      'ignorePublicAcls': ignorePublicAcls,
      'restrictPublicBuckets': restrictPublicBuckets,
    };
  }
}

/// The configuration for an Amazon S3 access point or multi-region access point
/// for the bucket. You can propose up to 10 access points or multi-region
/// access points per bucket. If the proposed Amazon S3 access point
/// configuration is for an existing bucket, the access preview uses the
/// proposed access point configuration in place of the existing access points.
/// To propose an access point without a policy, you can provide an empty string
/// as the access point policy. For more information, see <a
/// href="https://docs.aws.amazon.com/AmazonS3/latest/dev/creating-access-points.html">Creating
/// access points</a>. For more information about access point policy limits,
/// see <a
/// href="https://docs.aws.amazon.com/AmazonS3/latest/dev/access-points-restrictions-limitations.html">Access
/// points restrictions and limitations</a>.
///
/// @nodoc
class S3AccessPointConfiguration {
  /// The access point or multi-region access point policy.
  final String? accessPointPolicy;

  /// The proposed <code>Internet</code> and <code>VpcConfiguration</code> to
  /// apply to this Amazon S3 access point. <code>VpcConfiguration</code> does not
  /// apply to multi-region access points. If the access preview is for a new
  /// resource and neither is specified, the access preview uses
  /// <code>Internet</code> for the network origin. If the access preview is for
  /// an existing resource and neither is specified, the access preview uses the
  /// existing network origin.
  final NetworkOriginConfiguration? networkOrigin;

  /// The proposed <code>S3PublicAccessBlock</code> configuration to apply to this
  /// Amazon S3 access point or multi-region access point.
  final S3PublicAccessBlockConfiguration? publicAccessBlock;

  S3AccessPointConfiguration({
    this.accessPointPolicy,
    this.networkOrigin,
    this.publicAccessBlock,
  });

  factory S3AccessPointConfiguration.fromJson(Map<String, dynamic> json) {
    return S3AccessPointConfiguration(
      accessPointPolicy: json['accessPointPolicy'] as String?,
      networkOrigin: json['networkOrigin'] != null
          ? NetworkOriginConfiguration.fromJson(
              json['networkOrigin'] as Map<String, dynamic>)
          : null,
      publicAccessBlock: json['publicAccessBlock'] != null
          ? S3PublicAccessBlockConfiguration.fromJson(
              json['publicAccessBlock'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final accessPointPolicy = this.accessPointPolicy;
    final networkOrigin = this.networkOrigin;
    final publicAccessBlock = this.publicAccessBlock;
    return {
      if (accessPointPolicy != null) 'accessPointPolicy': accessPointPolicy,
      if (networkOrigin != null) 'networkOrigin': networkOrigin,
      if (publicAccessBlock != null) 'publicAccessBlock': publicAccessBlock,
    };
  }
}

/// A proposed access control list grant configuration for an Amazon S3 bucket.
/// For more information, see <a
/// href="https://docs.aws.amazon.com/AmazonS3/latest/dev/acl-overview.html#setting-acls">How
/// to Specify an ACL</a>.
///
/// @nodoc
class S3BucketAclGrantConfiguration {
  /// The grantee to whom you’re assigning access rights.
  final AclGrantee grantee;

  /// The permissions being granted.
  final AclPermission permission;

  S3BucketAclGrantConfiguration({
    required this.grantee,
    required this.permission,
  });

  factory S3BucketAclGrantConfiguration.fromJson(Map<String, dynamic> json) {
    return S3BucketAclGrantConfiguration(
      grantee: AclGrantee.fromJson((json['grantee'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
      permission:
          AclPermission.fromString((json['permission'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final grantee = this.grantee;
    final permission = this.permission;
    return {
      'grantee': grantee,
      'permission': permission.value,
    };
  }
}

/// @nodoc
class AclPermission {
  static const read = AclPermission._('READ');
  static const write = AclPermission._('WRITE');
  static const readAcp = AclPermission._('READ_ACP');
  static const writeAcp = AclPermission._('WRITE_ACP');
  static const fullControl = AclPermission._('FULL_CONTROL');

  final String value;

  const AclPermission._(this.value);

  static const values = [read, write, readAcp, writeAcp, fullControl];

  static AclPermission fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AclPermission._(value));

  @override
  bool operator ==(other) => other is AclPermission && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// You specify each grantee as a type-value pair using one of these types. You
/// can specify only one type of grantee. For more information, see <a
/// href="https://docs.aws.amazon.com/AmazonS3/latest/API/API_PutBucketAcl.html">PutBucketAcl</a>.
///
/// @nodoc
class AclGrantee {
  /// The value specified is the canonical user ID of an Amazon Web Services
  /// account.
  final String? id;

  /// Used for granting permissions to a predefined group.
  final String? uri;

  AclGrantee({
    this.id,
    this.uri,
  });

  factory AclGrantee.fromJson(Map<String, dynamic> json) {
    return AclGrantee(
      id: json['id'] as String?,
      uri: json['uri'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    final uri = this.uri;
    return {
      if (id != null) 'id': id,
      if (uri != null) 'uri': uri,
    };
  }
}

/// The name and values of a manual Amazon RDS DB snapshot attribute. Manual DB
/// snapshot attributes are used to authorize other Amazon Web Services accounts
/// to restore a manual DB snapshot.
///
/// @nodoc
class RdsDbSnapshotAttributeValue {
  /// The Amazon Web Services account IDs that have access to the manual Amazon
  /// RDS DB snapshot. If the value <code>all</code> is specified, then the Amazon
  /// RDS DB snapshot is public and can be copied or restored by all Amazon Web
  /// Services accounts.
  ///
  /// <ul>
  /// <li>
  /// If the configuration is for an existing Amazon RDS DB snapshot and you do
  /// not specify the <code>accountIds</code> in
  /// <code>RdsDbSnapshotAttributeValue</code>, then the access preview uses the
  /// existing shared <code>accountIds</code> for the snapshot.
  /// </li>
  /// <li>
  /// If the access preview is for a new resource and you do not specify the
  /// specify the <code>accountIds</code> in
  /// <code>RdsDbSnapshotAttributeValue</code>, then the access preview considers
  /// the snapshot without any attributes.
  /// </li>
  /// <li>
  /// To propose deletion of an existing shared <code>accountIds</code>, you can
  /// specify an empty list for <code>accountIds</code> in the
  /// <code>RdsDbSnapshotAttributeValue</code>.
  /// </li>
  /// </ul>
  final List<String>? accountIds;

  RdsDbSnapshotAttributeValue({
    this.accountIds,
  });

  factory RdsDbSnapshotAttributeValue.fromJson(Map<String, dynamic> json) {
    return RdsDbSnapshotAttributeValue(
      accountIds: (json['accountIds'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final accountIds = this.accountIds;
    return {
      if (accountIds != null) 'accountIds': accountIds,
    };
  }
}

/// The values for a manual Amazon RDS DB cluster snapshot attribute.
///
/// @nodoc
class RdsDbClusterSnapshotAttributeValue {
  /// The Amazon Web Services account IDs that have access to the manual Amazon
  /// RDS DB cluster snapshot. If the value <code>all</code> is specified, then
  /// the Amazon RDS DB cluster snapshot is public and can be copied or restored
  /// by all Amazon Web Services accounts.
  ///
  /// <ul>
  /// <li>
  /// If the configuration is for an existing Amazon RDS DB cluster snapshot and
  /// you do not specify the <code>accountIds</code> in
  /// <code>RdsDbClusterSnapshotAttributeValue</code>, then the access preview
  /// uses the existing shared <code>accountIds</code> for the snapshot.
  /// </li>
  /// <li>
  /// If the access preview is for a new resource and you do not specify the
  /// specify the <code>accountIds</code> in
  /// <code>RdsDbClusterSnapshotAttributeValue</code>, then the access preview
  /// considers the snapshot without any attributes.
  /// </li>
  /// <li>
  /// To propose deletion of existing shared <code>accountIds</code>, you can
  /// specify an empty list for <code>accountIds</code> in the
  /// <code>RdsDbClusterSnapshotAttributeValue</code>.
  /// </li>
  /// </ul>
  final List<String>? accountIds;

  RdsDbClusterSnapshotAttributeValue({
    this.accountIds,
  });

  factory RdsDbClusterSnapshotAttributeValue.fromJson(
      Map<String, dynamic> json) {
    return RdsDbClusterSnapshotAttributeValue(
      accountIds: (json['accountIds'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final accountIds = this.accountIds;
    return {
      if (accountIds != null) 'accountIds': accountIds,
    };
  }
}

/// A proposed grant configuration for a KMS key. For more information, see <a
/// href="https://docs.aws.amazon.com/kms/latest/APIReference/API_CreateGrant.html">CreateGrant</a>.
///
/// @nodoc
class KmsGrantConfiguration {
  /// The principal that is given permission to perform the operations that the
  /// grant permits.
  final String granteePrincipal;

  /// The Amazon Web Services account under which the grant was issued. The
  /// account is used to propose KMS grants issued by accounts other than the
  /// owner of the key.
  final String issuingAccount;

  /// A list of operations that the grant permits.
  final List<KmsGrantOperation> operations;

  /// Use this structure to propose allowing <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#cryptographic-operations">cryptographic
  /// operations</a> in the grant only when the operation request includes the
  /// specified <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#encrypt_context">encryption
  /// context</a>.
  final KmsGrantConstraints? constraints;

  /// The principal that is given permission to retire the grant by using <a
  /// href="https://docs.aws.amazon.com/kms/latest/APIReference/API_RetireGrant.html">RetireGrant</a>
  /// operation.
  final String? retiringPrincipal;

  KmsGrantConfiguration({
    required this.granteePrincipal,
    required this.issuingAccount,
    required this.operations,
    this.constraints,
    this.retiringPrincipal,
  });

  factory KmsGrantConfiguration.fromJson(Map<String, dynamic> json) {
    return KmsGrantConfiguration(
      granteePrincipal: (json['granteePrincipal'] as String?) ?? '',
      issuingAccount: (json['issuingAccount'] as String?) ?? '',
      operations: ((json['operations'] as List?) ?? const [])
          .nonNulls
          .map((e) => KmsGrantOperation.fromString((e as String)))
          .toList(),
      constraints: json['constraints'] != null
          ? KmsGrantConstraints.fromJson(
              json['constraints'] as Map<String, dynamic>)
          : null,
      retiringPrincipal: json['retiringPrincipal'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final granteePrincipal = this.granteePrincipal;
    final issuingAccount = this.issuingAccount;
    final operations = this.operations;
    final constraints = this.constraints;
    final retiringPrincipal = this.retiringPrincipal;
    return {
      'granteePrincipal': granteePrincipal,
      'issuingAccount': issuingAccount,
      'operations': operations.map((e) => e.value).toList(),
      if (constraints != null) 'constraints': constraints,
      if (retiringPrincipal != null) 'retiringPrincipal': retiringPrincipal,
    };
  }
}

/// Use this structure to propose allowing <a
/// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#cryptographic-operations">cryptographic
/// operations</a> in the grant only when the operation request includes the
/// specified <a
/// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#encrypt_context">encryption
/// context</a>. You can specify only one type of encryption context. An empty
/// map is treated as not specified. For more information, see <a
/// href="https://docs.aws.amazon.com/kms/latest/APIReference/API_GrantConstraints.html">GrantConstraints</a>.
///
/// @nodoc
class KmsGrantConstraints {
  /// A list of key-value pairs that must match the encryption context in the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#cryptographic-operations">cryptographic
  /// operation</a> request. The grant allows the operation only when the
  /// encryption context in the request is the same as the encryption context
  /// specified in this constraint.
  final Map<String, String>? encryptionContextEquals;

  /// A list of key-value pairs that must be included in the encryption context of
  /// the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#cryptographic-operations">cryptographic
  /// operation</a> request. The grant allows the cryptographic operation only
  /// when the encryption context in the request includes the key-value pairs
  /// specified in this constraint, although it can include additional key-value
  /// pairs.
  final Map<String, String>? encryptionContextSubset;

  KmsGrantConstraints({
    this.encryptionContextEquals,
    this.encryptionContextSubset,
  });

  factory KmsGrantConstraints.fromJson(Map<String, dynamic> json) {
    return KmsGrantConstraints(
      encryptionContextEquals:
          (json['encryptionContextEquals'] as Map<String, dynamic>?)
              ?.map((k, e) => MapEntry(k, e as String)),
      encryptionContextSubset:
          (json['encryptionContextSubset'] as Map<String, dynamic>?)
              ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final encryptionContextEquals = this.encryptionContextEquals;
    final encryptionContextSubset = this.encryptionContextSubset;
    return {
      if (encryptionContextEquals != null)
        'encryptionContextEquals': encryptionContextEquals,
      if (encryptionContextSubset != null)
        'encryptionContextSubset': encryptionContextSubset,
    };
  }
}

/// @nodoc
class KmsGrantOperation {
  static const createGrant = KmsGrantOperation._('CreateGrant');
  static const decrypt = KmsGrantOperation._('Decrypt');
  static const describeKey = KmsGrantOperation._('DescribeKey');
  static const encrypt = KmsGrantOperation._('Encrypt');
  static const generateDataKey = KmsGrantOperation._('GenerateDataKey');
  static const generateDataKeyPair = KmsGrantOperation._('GenerateDataKeyPair');
  static const generateDataKeyPairWithoutPlaintext =
      KmsGrantOperation._('GenerateDataKeyPairWithoutPlaintext');
  static const generateDataKeyWithoutPlaintext =
      KmsGrantOperation._('GenerateDataKeyWithoutPlaintext');
  static const getPublicKey = KmsGrantOperation._('GetPublicKey');
  static const reEncryptFrom = KmsGrantOperation._('ReEncryptFrom');
  static const reEncryptTo = KmsGrantOperation._('ReEncryptTo');
  static const retireGrant = KmsGrantOperation._('RetireGrant');
  static const sign = KmsGrantOperation._('Sign');
  static const verify = KmsGrantOperation._('Verify');

  final String value;

  const KmsGrantOperation._(this.value);

  static const values = [
    createGrant,
    decrypt,
    describeKey,
    encrypt,
    generateDataKey,
    generateDataKeyPair,
    generateDataKeyPairWithoutPlaintext,
    generateDataKeyWithoutPlaintext,
    getPublicKey,
    reEncryptFrom,
    reEncryptTo,
    retireGrant,
    sign,
    verify
  ];

  static KmsGrantOperation fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => KmsGrantOperation._(value));

  @override
  bool operator ==(other) => other is KmsGrantOperation && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class CheckNoPublicAccessResult {
  static const pass = CheckNoPublicAccessResult._('PASS');
  static const fail = CheckNoPublicAccessResult._('FAIL');

  final String value;

  const CheckNoPublicAccessResult._(this.value);

  static const values = [pass, fail];

  static CheckNoPublicAccessResult fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => CheckNoPublicAccessResult._(value));

  @override
  bool operator ==(other) =>
      other is CheckNoPublicAccessResult && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the reasoning why a check for access passed or
/// failed.
///
/// @nodoc
class ReasonSummary {
  /// A description of the reasoning of a result of checking for access.
  final String? description;

  /// The identifier for the reason statement.
  final String? statementId;

  /// The index number of the reason statement.
  final int? statementIndex;

  ReasonSummary({
    this.description,
    this.statementId,
    this.statementIndex,
  });

  factory ReasonSummary.fromJson(Map<String, dynamic> json) {
    return ReasonSummary(
      description: json['description'] as String?,
      statementId: json['statementId'] as String?,
      statementIndex: json['statementIndex'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final description = this.description;
    final statementId = this.statementId;
    final statementIndex = this.statementIndex;
    return {
      if (description != null) 'description': description,
      if (statementId != null) 'statementId': statementId,
      if (statementIndex != null) 'statementIndex': statementIndex,
    };
  }
}

/// @nodoc
class AccessCheckResourceType {
  static const awsDynamoDBTable =
      AccessCheckResourceType._('AWS::DynamoDB::Table');
  static const awsDynamoDBStream =
      AccessCheckResourceType._('AWS::DynamoDB::Stream');
  static const awsEfsFileSystem =
      AccessCheckResourceType._('AWS::EFS::FileSystem');
  static const awsOpenSearchServiceDomain =
      AccessCheckResourceType._('AWS::OpenSearchService::Domain');
  static const awsKinesisStream =
      AccessCheckResourceType._('AWS::Kinesis::Stream');
  static const awsKinesisStreamConsumer =
      AccessCheckResourceType._('AWS::Kinesis::StreamConsumer');
  static const awsKmsKey = AccessCheckResourceType._('AWS::KMS::Key');
  static const awsLambdaFunction =
      AccessCheckResourceType._('AWS::Lambda::Function');
  static const awsS3Bucket = AccessCheckResourceType._('AWS::S3::Bucket');
  static const awsS3AccessPoint =
      AccessCheckResourceType._('AWS::S3::AccessPoint');
  static const awsS3ExpressDirectoryBucket =
      AccessCheckResourceType._('AWS::S3Express::DirectoryBucket');
  static const awsS3Glacier = AccessCheckResourceType._('AWS::S3::Glacier');
  static const awsS3OutpostsBucket =
      AccessCheckResourceType._('AWS::S3Outposts::Bucket');
  static const awsS3OutpostsAccessPoint =
      AccessCheckResourceType._('AWS::S3Outposts::AccessPoint');
  static const awsSecretsManagerSecret =
      AccessCheckResourceType._('AWS::SecretsManager::Secret');
  static const awsSnsTopic = AccessCheckResourceType._('AWS::SNS::Topic');
  static const awsSqsQueue = AccessCheckResourceType._('AWS::SQS::Queue');
  static const awsIamAssumeRolePolicyDocument =
      AccessCheckResourceType._('AWS::IAM::AssumeRolePolicyDocument');
  static const awsS3TablesTableBucket =
      AccessCheckResourceType._('AWS::S3Tables::TableBucket');
  static const awsApiGatewayRestApi =
      AccessCheckResourceType._('AWS::ApiGateway::RestApi');
  static const awsCodeArtifactDomain =
      AccessCheckResourceType._('AWS::CodeArtifact::Domain');
  static const awsBackupBackupVault =
      AccessCheckResourceType._('AWS::Backup::BackupVault');
  static const awsCloudTrailDashboard =
      AccessCheckResourceType._('AWS::CloudTrail::Dashboard');
  static const awsCloudTrailEventDataStore =
      AccessCheckResourceType._('AWS::CloudTrail::EventDataStore');
  static const awsS3TablesTable =
      AccessCheckResourceType._('AWS::S3Tables::Table');
  static const awsS3ExpressAccessPoint =
      AccessCheckResourceType._('AWS::S3Express::AccessPoint');

  final String value;

  const AccessCheckResourceType._(this.value);

  static const values = [
    awsDynamoDBTable,
    awsDynamoDBStream,
    awsEfsFileSystem,
    awsOpenSearchServiceDomain,
    awsKinesisStream,
    awsKinesisStreamConsumer,
    awsKmsKey,
    awsLambdaFunction,
    awsS3Bucket,
    awsS3AccessPoint,
    awsS3ExpressDirectoryBucket,
    awsS3Glacier,
    awsS3OutpostsBucket,
    awsS3OutpostsAccessPoint,
    awsSecretsManagerSecret,
    awsSnsTopic,
    awsSqsQueue,
    awsIamAssumeRolePolicyDocument,
    awsS3TablesTableBucket,
    awsApiGatewayRestApi,
    awsCodeArtifactDomain,
    awsBackupBackupVault,
    awsCloudTrailDashboard,
    awsCloudTrailEventDataStore,
    awsS3TablesTable,
    awsS3ExpressAccessPoint
  ];

  static AccessCheckResourceType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AccessCheckResourceType._(value));

  @override
  bool operator ==(other) =>
      other is AccessCheckResourceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class CheckNoNewAccessResult {
  static const pass = CheckNoNewAccessResult._('PASS');
  static const fail = CheckNoNewAccessResult._('FAIL');

  final String value;

  const CheckNoNewAccessResult._(this.value);

  static const values = [pass, fail];

  static CheckNoNewAccessResult fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => CheckNoNewAccessResult._(value));

  @override
  bool operator ==(other) =>
      other is CheckNoNewAccessResult && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AccessCheckPolicyType {
  static const identityPolicy = AccessCheckPolicyType._('IDENTITY_POLICY');
  static const resourcePolicy = AccessCheckPolicyType._('RESOURCE_POLICY');

  final String value;

  const AccessCheckPolicyType._(this.value);

  static const values = [identityPolicy, resourcePolicy];

  static AccessCheckPolicyType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AccessCheckPolicyType._(value));

  @override
  bool operator ==(other) =>
      other is AccessCheckPolicyType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class CheckAccessNotGrantedResult {
  static const pass = CheckAccessNotGrantedResult._('PASS');
  static const fail = CheckAccessNotGrantedResult._('FAIL');

  final String value;

  const CheckAccessNotGrantedResult._(this.value);

  static const values = [pass, fail];

  static CheckAccessNotGrantedResult fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => CheckAccessNotGrantedResult._(value));

  @override
  bool operator ==(other) =>
      other is CheckAccessNotGrantedResult && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about actions and resources that define permissions to
/// check against a policy.
///
/// @nodoc
class Access {
  /// A list of actions for the access permissions. Any strings that can be used
  /// as an action in an IAM policy can be used in the list of actions to check.
  final List<String>? actions;

  /// A list of resources for the access permissions. Any strings that can be used
  /// as an Amazon Resource Name (ARN) in an IAM policy can be used in the list of
  /// resources to check. You can only use a wildcard in the portion of the ARN
  /// that specifies the resource ID.
  final List<String>? resources;

  Access({
    this.actions,
    this.resources,
  });

  Map<String, dynamic> toJson() {
    final actions = this.actions;
    final resources = this.resources;
    return {
      if (actions != null) 'actions': actions,
      if (resources != null) 'resources': resources,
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
class InvalidParameterException extends _s.GenericAwsException {
  InvalidParameterException({String? type, String? message})
      : super(type: type, code: 'InvalidParameterException', message: message);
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
class UnprocessableEntityException extends _s.GenericAwsException {
  UnprocessableEntityException({String? type, String? message})
      : super(
            type: type, code: 'UnprocessableEntityException', message: message);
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
  'InvalidParameterException': (type, message) =>
      InvalidParameterException(type: type, message: message),
  'ResourceNotFoundException': (type, message) =>
      ResourceNotFoundException(type: type, message: message),
  'ServiceQuotaExceededException': (type, message) =>
      ServiceQuotaExceededException(type: type, message: message),
  'ThrottlingException': (type, message) =>
      ThrottlingException(type: type, message: message),
  'UnprocessableEntityException': (type, message) =>
      UnprocessableEntityException(type: type, message: message),
  'ValidationException': (type, message) =>
      ValidationException(type: type, message: message),
};
