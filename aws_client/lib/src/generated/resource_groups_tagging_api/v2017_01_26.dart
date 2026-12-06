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

import 'v2017_01_26.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

class ResourceGroupsTaggingApi {
  final _s.JsonProtocol _protocol;
  factory ResourceGroupsTaggingApi({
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
      endpointPrefix: 'tagging',
    );
    return ResourceGroupsTaggingApi._(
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
  ResourceGroupsTaggingApi._({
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

  /// Describes the status of the <code>StartReportCreation</code> operation.
  ///
  /// You can call this operation only from the organization's management
  /// account and from the us-east-1 Region.
  ///
  /// May throw [ConstraintViolationException].
  /// May throw [InternalServiceException].
  /// May throw [InvalidParameterException].
  /// May throw [ThrottledException].
  Future<DescribeReportCreationOutput> describeReportCreation() async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'ResourceGroupsTaggingAPI_20170126.DescribeReportCreation'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
    );

    return DescribeReportCreationOutput.fromJson(jsonResponse.body);
  }

  /// Returns a table that shows counts of resources that are noncompliant with
  /// their tag policies.
  ///
  /// For more information on tag policies, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_tag-policies.html">Tag
  /// Policies</a> in the <i>Organizations User Guide.</i>
  ///
  /// You can call this operation only from the organization's management
  /// account and from the us-east-1 Region.
  ///
  /// This operation supports pagination, where the response can be sent in
  /// multiple pages. You should check the <code>PaginationToken</code> response
  /// parameter to determine if there are additional results available to
  /// return. Repeat the query, passing the <code>PaginationToken</code>
  /// response parameter value as an input to the next request until you recieve
  /// a <code>null</code> value. A null value for <code>PaginationToken</code>
  /// indicates that there are no more results waiting to be returned.
  ///
  /// May throw [ConstraintViolationException].
  /// May throw [InternalServiceException].
  /// May throw [InvalidParameterException].
  /// May throw [ThrottledException].
  ///
  /// Parameter [groupBy] :
  /// Specifies a list of attributes to group the counts of noncompliant
  /// resources by. If supplied, the counts are sorted by those attributes.
  ///
  /// Parameter [maxResults] :
  /// Specifies the maximum number of results to be returned in each page. A
  /// query can return fewer than this maximum, even if there are more results
  /// still to return. You should always check the <code>PaginationToken</code>
  /// response value to see if there are more results. You can specify a minimum
  /// of 1 and a maximum value of 100.
  ///
  /// Parameter [paginationToken] :
  /// Specifies a <code>PaginationToken</code> response value from a previous
  /// request to indicate that you want the next page of results. Leave this
  /// parameter empty in your initial request.
  ///
  /// Parameter [regionFilters] :
  /// Specifies a list of Amazon Web Services Regions to limit the output to. If
  /// you use this parameter, the count of returned noncompliant resources
  /// includes only resources in the specified Regions.
  ///
  /// Parameter [resourceTypeFilters] :
  /// Specifies that you want the response to include information for only
  /// resources of the specified types. The format of each resource type is
  /// <code>service\[:resourceType\]</code>. For example, specifying a resource
  /// type of <code>ec2</code> returns all Amazon EC2 resources (which includes
  /// EC2 instances). Specifying a resource type of <code>ec2:instance</code>
  /// returns only EC2 instances.
  ///
  /// The string for each service name and resource type is the same as that
  /// embedded in a resource's Amazon Resource Name (ARN). Consult the <i> <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/">Amazon Web Services
  /// General Reference</a> </i> for the following:
  ///
  /// <ul>
  /// <li>
  /// For a list of service name strings, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#genref-aws-service-namespaces">Amazon
  /// Web Services Service Namespaces</a>.
  /// </li>
  /// <li>
  /// For resource type strings, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#arns-syntax">Example
  /// ARNs</a>.
  /// </li>
  /// <li>
  /// For more information about ARNs, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">Amazon
  /// Resource Names (ARNs) and Amazon Web Services Service Namespaces</a>.
  /// </li>
  /// </ul> <note>
  /// For the list of services whose resources you can tag using the Resource
  /// Groups Tagging API, see <a
  /// href="https://docs.aws.amazon.com/resourcegroupstagging/latest/APIReference/supported-services.html">Services
  /// that support the Resource Groups Tagging API</a>. If an Amazon Web
  /// Services service isn't listed on that page, you might still be able to tag
  /// that service's resources by using that service's native tagging operations
  /// instead of using Resource Groups Tagging API operations. All tagged
  /// resources, whether the tagging used the Resource Groups Tagging API or
  /// not, are returned by the <code>Get*</code> operation.
  /// </note>
  /// You can specify multiple resource types by using a comma separated array.
  /// The array can include up to 100 items. Note that the length constraint
  /// requirement applies to each resource type filter.
  ///
  /// Parameter [tagKeyFilters] :
  /// Specifies that you want the response to include information for only
  /// resources that have tags with the specified tag keys. If you use this
  /// parameter, the count of returned noncompliant resources includes only
  /// resources that have the specified tag keys.
  ///
  /// Parameter [targetIdFilters] :
  /// Specifies target identifiers (usually, specific account IDs) to limit the
  /// output by. If you use this parameter, the count of returned noncompliant
  /// resources includes only resources with the specified target IDs.
  Future<GetComplianceSummaryOutput> getComplianceSummary({
    List<GroupByAttribute>? groupBy,
    int? maxResults,
    String? paginationToken,
    List<String>? regionFilters,
    List<String>? resourceTypeFilters,
    List<String>? tagKeyFilters,
    List<String>? targetIdFilters,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1000,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'ResourceGroupsTaggingAPI_20170126.GetComplianceSummary'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (groupBy != null) 'GroupBy': groupBy.map((e) => e.value).toList(),
        if (maxResults != null) 'MaxResults': maxResults,
        if (paginationToken != null) 'PaginationToken': paginationToken,
        if (regionFilters != null) 'RegionFilters': regionFilters,
        if (resourceTypeFilters != null)
          'ResourceTypeFilters': resourceTypeFilters,
        if (tagKeyFilters != null) 'TagKeyFilters': tagKeyFilters,
        if (targetIdFilters != null) 'TargetIdFilters': targetIdFilters,
      },
    );

    return GetComplianceSummaryOutput.fromJson(jsonResponse.body);
  }

  /// Returns all the tagged or previously tagged resources that are located in
  /// the specified Amazon Web Services Region for the account.
  ///
  /// Depending on what information you want returned, you can also specify the
  /// following:
  ///
  /// <ul>
  /// <li>
  /// <i>Filters</i> that specify what tags and resource types you want
  /// returned. The response includes all tags that are associated with the
  /// requested resources.
  /// </li>
  /// <li>
  /// Information about compliance with the account's effective tag policy. For
  /// more information on tag policies, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_tag-policies.html">Tag
  /// Policies</a> in the <i>Organizations User Guide.</i>
  /// </li>
  /// </ul>
  /// This operation supports pagination, where the response can be sent in
  /// multiple pages. You should check the <code>PaginationToken</code> response
  /// parameter to determine if there are additional results available to
  /// return. Repeat the query, passing the <code>PaginationToken</code>
  /// response parameter value as an input to the next request until you recieve
  /// a <code>null</code> value. A null value for <code>PaginationToken</code>
  /// indicates that there are no more results waiting to be returned.
  /// <note>
  /// <code>GetResources</code> does not return untagged resources.
  ///
  /// To find untagged resources in your account, use Amazon Web Services
  /// Resource Explorer with a query that uses <code>tag:none</code>. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/resource-explorer/latest/userguide/using-search-query-syntax.html">
  /// Search query syntax reference for Resource Explorer</a>.
  /// </note>
  ///
  /// May throw [InternalServiceException].
  /// May throw [InvalidParameterException].
  /// May throw [PaginationTokenExpiredException].
  /// May throw [ThrottledException].
  ///
  /// Parameter [excludeCompliantResources] :
  /// Specifies whether to exclude resources that are compliant with the tag
  /// policy. Set this to <code>true</code> if you are interested in retrieving
  /// information on noncompliant resources only.
  ///
  /// You can use this parameter only if the
  /// <code>IncludeComplianceDetails</code> parameter is also set to
  /// <code>true</code>.
  ///
  /// Parameter [includeComplianceDetails] :
  /// Specifies whether to include details regarding the compliance with the
  /// effective tag policy. Set this to <code>true</code> to determine whether
  /// resources are compliant with the tag policy and to get details.
  ///
  /// Parameter [paginationToken] :
  /// Specifies a <code>PaginationToken</code> response value from a previous
  /// request to indicate that you want the next page of results. Leave this
  /// parameter empty in your initial request.
  ///
  /// Parameter [resourceARNList] :
  /// Specifies a list of ARNs of resources for which you want to retrieve tag
  /// data.
  ///
  /// You can't specify both this parameter and the
  /// <code>ResourceTypeFilters</code> parameter in the same request. If you do,
  /// you get an <code>Invalid Parameter</code> exception.
  ///
  /// You can't specify both this parameter and the <code>TagFilters</code>
  /// parameter in the same request. If you do, you get an <code>Invalid
  /// Parameter</code> exception.
  ///
  /// You can't specify both this parameter and any of the pagination parameters
  /// (<code>ResourcesPerPage</code>, <code>TagsPerPage</code>,
  /// <code>PaginationToken</code>) in the same request. If you do, you get an
  /// <code>Invalid Parameter</code> exception.
  ///
  /// If a resource specified by this parameter doesn't exist, it doesn't
  /// generate an error; it simply isn't included in the response.
  ///
  /// An ARN (Amazon Resource Name) uniquely identifies a resource. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">Amazon
  /// Resource Names (ARNs) and Amazon Web Services Service Namespaces</a> in
  /// the <i>Amazon Web Services General Reference</i>.
  ///
  /// Parameter [resourceTypeFilters] :
  /// Specifies the resource types that you want included in the response. The
  /// format of each resource type is <code>service\[:resourceType\]</code>. For
  /// example, specifying a service of <code>ec2</code> returns all Amazon EC2
  /// resources (which includes EC2 instances). Specifying a resource type of
  /// <code>ec2:instance</code> returns only EC2 instances.
  ///
  /// You can't specify both this parameter and the <code>ResourceArnList</code>
  /// parameter in the same request. If you do, you get an <code>Invalid
  /// Parameter</code> exception.
  ///
  /// The string for each service name and resource type is the same as that
  /// embedded in a resource's Amazon Resource Name (ARN).
  /// <note>
  /// For the list of services whose resources you can tag using the Resource
  /// Groups Tagging API, see <a
  /// href="https://docs.aws.amazon.com/resourcegroupstagging/latest/APIReference/supported-services.html">Services
  /// that support the Resource Groups Tagging API</a>. If an Amazon Web
  /// Services service isn't listed on that page, you might still be able to tag
  /// that service's resources by using that service's native tagging operations
  /// instead of using Resource Groups Tagging API operations. All tagged
  /// resources, whether the tagging used the Resource Groups Tagging API or
  /// not, are returned by the <code>Get*</code> operation.
  /// </note>
  /// You can specify multiple resource types by using an array. The array can
  /// include up to 100 items. Note that the length constraint requirement
  /// applies to each resource type filter. For example, the following string
  /// would limit the response to only Amazon EC2 instances, Amazon S3 buckets,
  /// or any Audit Manager resource:
  ///
  /// <code>ec2:instance,s3:bucket,auditmanager</code>
  ///
  /// Parameter [resourcesPerPage] :
  /// Specifies the maximum number of results to be returned in each page. A
  /// query can return fewer than this maximum, even if there are more results
  /// still to return. You should always check the <code>PaginationToken</code>
  /// response value to see if there are more results. You can specify a minimum
  /// of 1 and a maximum value of 100.
  ///
  /// Parameter [tagFilters] :
  /// Specifies a list of TagFilters (keys and values) to restrict the output to
  /// only those resources that have tags with the specified keys and, if
  /// included, the specified values. Each <code>TagFilter</code> must contain a
  /// key with values optional. A request can include up to 50 keys, and each
  /// key can include up to 20 values.
  ///
  /// You can't specify both this parameter and the <code>ResourceArnList</code>
  /// parameter in the same request. If you do, you get an <code>Invalid
  /// Parameter</code> exception.
  ///
  /// Note the following when deciding how to use TagFilters:
  ///
  /// <ul>
  /// <li>
  /// If you <i>don't</i> specify a <code>TagFilter</code>, the response
  /// includes all resources that are currently tagged or ever had a tag.
  /// Resources that were previously tagged, <i>but do not currently</i> have
  /// tags, are shown with an empty tag set, like this: <code>"Tags":
  /// \[\]</code>.
  /// </li>
  /// <li>
  /// If you specify more than one filter in a single request, the response
  /// returns only those resources that satisfy all filters.
  /// </li>
  /// <li>
  /// If you specify a filter that contains more than one value for a key, the
  /// response returns resources that match <i>any</i> of the specified values
  /// for that key.
  /// </li>
  /// <li>
  /// If you don't specify a value for a key, the response returns all resources
  /// that are tagged with that key, with any or no value.
  ///
  /// For example, for the following filters: <code>filter1=
  /// {key1,{value1}}</code>,
  /// <code>filter2={key2,{value2,value3,value4}}</code>, <code>filter3=
  /// {key3}</code>:
  ///
  /// <ul>
  /// <li>
  /// <code>GetResources({filter1})</code> returns resources tagged with
  /// <code>key1=value1</code>
  /// </li>
  /// <li>
  /// <code>GetResources({filter2})</code> returns resources tagged with
  /// <code>key2=value2</code> or <code>key2=value3</code> or
  /// <code>key2=value4</code>
  /// </li>
  /// <li>
  /// <code>GetResources({filter3})</code> returns resources tagged with any tag
  /// with the key <code>key3</code>, and with any or no value
  /// </li>
  /// <li>
  /// <code>GetResources({filter1,filter2,filter3})</code> returns resources
  /// tagged with <code>(key1=value1) and (key2=value2 or key2=value3 or
  /// key2=value4) and (key3, any or no value)</code>
  /// </li>
  /// </ul> </li>
  /// </ul>
  ///
  /// Parameter [tagsPerPage] :
  /// Amazon Web Services recommends using <code>ResourcesPerPage</code> instead
  /// of this parameter.
  ///
  /// A limit that restricts the number of tags (key and value pairs) returned
  /// by <code>GetResources</code> in paginated output. A resource with no tags
  /// is counted as having one tag (one key and value pair).
  ///
  /// <code>GetResources</code> does not split a resource and its associated
  /// tags across pages. If the specified <code>TagsPerPage</code> would cause
  /// such a break, a <code>PaginationToken</code> is returned in place of the
  /// affected resource and its tags. Use that token in another request to get
  /// the remaining data. For example, if you specify a <code>TagsPerPage</code>
  /// of <code>100</code> and the account has 22 resources with 10 tags each
  /// (meaning that each resource has 10 key and value pairs), the output will
  /// consist of three pages. The first page displays the first 10 resources,
  /// each with its 10 tags. The second page displays the next 10 resources,
  /// each with its 10 tags. The third page displays the remaining 2 resources,
  /// each with its 10 tags.
  ///
  /// You can set <code>TagsPerPage</code> to a minimum of 100 items up to a
  /// maximum of 500 items.
  Future<GetResourcesOutput> getResources({
    bool? excludeCompliantResources,
    bool? includeComplianceDetails,
    String? paginationToken,
    List<String>? resourceARNList,
    List<String>? resourceTypeFilters,
    int? resourcesPerPage,
    List<TagFilter>? tagFilters,
    int? tagsPerPage,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'ResourceGroupsTaggingAPI_20170126.GetResources'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (excludeCompliantResources != null)
          'ExcludeCompliantResources': excludeCompliantResources,
        if (includeComplianceDetails != null)
          'IncludeComplianceDetails': includeComplianceDetails,
        if (paginationToken != null) 'PaginationToken': paginationToken,
        if (resourceARNList != null) 'ResourceARNList': resourceARNList,
        if (resourceTypeFilters != null)
          'ResourceTypeFilters': resourceTypeFilters,
        if (resourcesPerPage != null) 'ResourcesPerPage': resourcesPerPage,
        if (tagFilters != null) 'TagFilters': tagFilters,
        if (tagsPerPage != null) 'TagsPerPage': tagsPerPage,
      },
    );

    return GetResourcesOutput.fromJson(jsonResponse.body);
  }

  /// Returns all tag keys currently in use in the specified Amazon Web Services
  /// Region for the calling account.
  ///
  /// This operation supports pagination, where the response can be sent in
  /// multiple pages. You should check the <code>PaginationToken</code> response
  /// parameter to determine if there are additional results available to
  /// return. Repeat the query, passing the <code>PaginationToken</code>
  /// response parameter value as an input to the next request until you recieve
  /// a <code>null</code> value. A null value for <code>PaginationToken</code>
  /// indicates that there are no more results waiting to be returned.
  ///
  /// May throw [InternalServiceException].
  /// May throw [InvalidParameterException].
  /// May throw [PaginationTokenExpiredException].
  /// May throw [ThrottledException].
  ///
  /// Parameter [paginationToken] :
  /// Specifies a <code>PaginationToken</code> response value from a previous
  /// request to indicate that you want the next page of results. Leave this
  /// parameter empty in your initial request.
  Future<GetTagKeysOutput> getTagKeys({
    String? paginationToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'ResourceGroupsTaggingAPI_20170126.GetTagKeys'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (paginationToken != null) 'PaginationToken': paginationToken,
      },
    );

    return GetTagKeysOutput.fromJson(jsonResponse.body);
  }

  /// Returns all tag values for the specified key that are used in the
  /// specified Amazon Web Services Region for the calling account.
  ///
  /// This operation supports pagination, where the response can be sent in
  /// multiple pages. You should check the <code>PaginationToken</code> response
  /// parameter to determine if there are additional results available to
  /// return. Repeat the query, passing the <code>PaginationToken</code>
  /// response parameter value as an input to the next request until you recieve
  /// a <code>null</code> value. A null value for <code>PaginationToken</code>
  /// indicates that there are no more results waiting to be returned.
  ///
  /// May throw [InternalServiceException].
  /// May throw [InvalidParameterException].
  /// May throw [PaginationTokenExpiredException].
  /// May throw [ThrottledException].
  ///
  /// Parameter [key] :
  /// Specifies the tag key for which you want to list all existing values that
  /// are currently used in the specified Amazon Web Services Region for the
  /// calling account.
  ///
  /// Parameter [paginationToken] :
  /// Specifies a <code>PaginationToken</code> response value from a previous
  /// request to indicate that you want the next page of results. Leave this
  /// parameter empty in your initial request.
  Future<GetTagValuesOutput> getTagValues({
    required String key,
    String? paginationToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'ResourceGroupsTaggingAPI_20170126.GetTagValues'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Key': key,
        if (paginationToken != null) 'PaginationToken': paginationToken,
      },
    );

    return GetTagValuesOutput.fromJson(jsonResponse.body);
  }

  /// Lists the required tags for supported resource types in an Amazon Web
  /// Services account.
  ///
  /// May throw [InternalServiceException].
  /// May throw [InvalidParameterException].
  /// May throw [PaginationTokenExpiredException].
  /// May throw [ThrottledException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of required tags.
  ///
  /// Parameter [nextToken] :
  /// A token for requesting another page of required tags if the
  /// <code>NextToken</code> response element indicates that more required tags
  /// are available. Use the value of the returned <code>NextToken</code>
  /// element in your request until the token comes back as null. Pass null if
  /// this is the first call.
  Future<ListRequiredTagsOutput> listRequiredTags({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      200,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'ResourceGroupsTaggingAPI_20170126.ListRequiredTags'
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

    return ListRequiredTagsOutput.fromJson(jsonResponse.body);
  }

  /// Generates a report that lists all tagged resources in the accounts across
  /// your organization and tells whether each resource is compliant with the
  /// effective tag policy. Compliance data is refreshed daily. The report is
  /// generated asynchronously.
  ///
  /// The generated report is saved to the following location:
  ///
  /// <code>s3://amzn-s3-demo-bucket/AwsTagPolicies/o-exampleorgid/YYYY-MM-ddTHH:mm:ssZ/report.csv</code>
  ///
  /// For more information about evaluating resource compliance with tag
  /// policies, including the required permissions, review <a
  /// href="https://docs.aws.amazon.com/tag-editor/latest/userguide/tag-policies-orgs.html#tag-policies-permissions-org">Permissions
  /// for evaluating organization-wide compliance</a> in the <i>Tagging Amazon
  /// Web Services Resources and Tag Editor</i> user guide.
  ///
  /// You can call this operation only from the organization's management
  /// account and from the us-east-1 Region.
  ///
  /// If the account associated with the identity used to call
  /// <code>StartReportCreation</code> is different from the account that owns
  /// the Amazon S3 bucket, there must be a bucket policy attached to the bucket
  /// to provide access. For more information, review <a
  /// href="https://docs.aws.amazon.com/tag-editor/latest/userguide/tag-policies-orgs.html#bucket-policy">Amazon
  /// S3 bucket policy for report storage</a> in the <i>Tagging Amazon Web
  /// Services Resources and Tag Editor</i> user guide.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [InternalServiceException].
  /// May throw [InvalidParameterException].
  /// May throw [ThrottledException].
  ///
  /// Parameter [s3Bucket] :
  /// The name of the Amazon S3 bucket where the report will be stored; for
  /// example:
  ///
  /// <code>amzn-s3-demo-bucket</code>
  ///
  /// For more information on S3 bucket requirements, including an example
  /// bucket policy, see the example Amazon S3 bucket policy on this page.
  Future<void> startReportCreation({
    required String s3Bucket,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'ResourceGroupsTaggingAPI_20170126.StartReportCreation'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'S3Bucket': s3Bucket,
      },
    );
  }

  /// Applies one or more tags to the specified resources. Note the following:
  ///
  /// <ul>
  /// <li>
  /// Not all resources can have tags. For a list of services with resources
  /// that support tagging using this operation, see <a
  /// href="https://docs.aws.amazon.com/resourcegroupstagging/latest/APIReference/supported-services.html">Services
  /// that support the Resource Groups Tagging API</a>. If the resource doesn't
  /// yet support this operation, the resource's service might support tagging
  /// using its own API operations. For more information, refer to the
  /// documentation for that service.
  /// </li>
  /// <li>
  /// Each resource can have up to 50 tags. For other limits, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html#tag-conventions">Tag
  /// Naming and Usage Conventions</a> in the <i>Amazon Web Services General
  /// Reference.</i>
  /// </li>
  /// <li>
  /// You can only tag resources that are located in the specified Amazon Web
  /// Services Region for the Amazon Web Services account.
  /// </li>
  /// <li>
  /// To add tags to a resource, you need the necessary permissions for the
  /// service that the resource belongs to as well as permissions for adding
  /// tags. For more information, see the documentation for each service.
  /// </li>
  /// <li>
  /// When you use the <a
  /// href="https://docs.aws.amazon.com/resourcegroupstagging/latest/APIReference/overview.html">Amazon
  /// Web Services Resource Groups Tagging API</a> to update tags for Amazon Web
  /// Services CloudFormation stack sets, Amazon Web Services calls the <a
  /// href="https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_UpdateStack.html">Amazon
  /// Web Services CloudFormation <code>UpdateStack</code> </a> operation. This
  /// operation may initiate additional resource property updates in addition to
  /// the desired tag updates. To avoid unexpected resource updates, Amazon Web
  /// Services recommends that you only apply or update tags to your
  /// CloudFormation stack sets using Amazon Web Services CloudFormation.
  /// </li>
  /// </ul> <important>
  /// Do not store personally identifiable information (PII) or other
  /// confidential or sensitive information in tags. We use tags to provide you
  /// with billing and administration services. Tags are not intended to be used
  /// for private or sensitive data.
  /// </important>
  /// <b>Minimum permissions</b>
  ///
  /// In addition to the <code>tag:TagResources</code> permission required by
  /// this operation, you must also have the tagging permission defined by the
  /// service that created the resource. For example, to tag an Amazon EC2
  /// instance using the <code>TagResources</code> operation, you must have both
  /// of the following permissions:
  ///
  /// <ul>
  /// <li>
  /// <code>tag:TagResources</code>
  /// </li>
  /// <li>
  /// <code>ec2:CreateTags</code>
  /// </li>
  /// </ul> <note>
  /// In addition, some services might have specific requirements for tagging
  /// some types of resources. For example, to tag an Amazon S3 bucket, you must
  /// also have the <code>s3:GetBucketTagging</code> permission. If the expected
  /// minimum permissions don't work, check the documentation for that service's
  /// tagging APIs for more information.
  /// </note>
  ///
  /// May throw [InternalServiceException].
  /// May throw [InvalidParameterException].
  /// May throw [ThrottledException].
  ///
  /// Parameter [resourceARNList] :
  /// Specifies the list of ARNs of the resources that you want to apply tags
  /// to.
  ///
  /// An ARN (Amazon Resource Name) uniquely identifies a resource. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">Amazon
  /// Resource Names (ARNs) and Amazon Web Services Service Namespaces</a> in
  /// the <i>Amazon Web Services General Reference</i>.
  ///
  /// Parameter [tags] :
  /// Specifies a list of tags that you want to add to the specified resources.
  /// A tag consists of a key and a value that you define.
  Future<TagResourcesOutput> tagResources({
    required List<String> resourceARNList,
    required Map<String, String> tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'ResourceGroupsTaggingAPI_20170126.TagResources'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceARNList': resourceARNList,
        'Tags': tags,
      },
    );

    return TagResourcesOutput.fromJson(jsonResponse.body);
  }

  /// Removes the specified tags from the specified resources. When you specify
  /// a tag key, the action removes both that key and its associated value. The
  /// operation succeeds even if you attempt to remove tags from a resource that
  /// were already removed. Note the following:
  ///
  /// <ul>
  /// <li>
  /// To remove tags from a resource, you need the necessary permissions for the
  /// service that the resource belongs to as well as permissions for removing
  /// tags. For more information, see the documentation for the service whose
  /// resource you want to untag.
  /// </li>
  /// <li>
  /// You can only tag resources that are located in the specified Amazon Web
  /// Services Region for the calling Amazon Web Services account.
  /// </li>
  /// </ul>
  /// <b>Minimum permissions</b>
  ///
  /// In addition to the <code>tag:UntagResources</code> permission required by
  /// this operation, you must also have the remove tags permission defined by
  /// the service that created the resource. For example, to remove the tags
  /// from an Amazon EC2 instance using the <code>UntagResources</code>
  /// operation, you must have both of the following permissions:
  ///
  /// <ul>
  /// <li>
  /// <code>tag:UntagResources</code>
  /// </li>
  /// <li>
  /// <code>ec2:DeleteTags</code>
  /// </li>
  /// </ul> <note>
  /// In addition, some services might have specific requirements for untagging
  /// some types of resources. For example, to untag Amazon Web Services Glue
  /// Connection, you must also have the <code>glue:GetConnection</code>
  /// permission. If the expected minimum permissions don't work, check the
  /// documentation for that service's tagging APIs for more information.
  /// </note>
  ///
  /// May throw [InternalServiceException].
  /// May throw [InvalidParameterException].
  /// May throw [ThrottledException].
  ///
  /// Parameter [resourceARNList] :
  /// Specifies a list of ARNs of the resources that you want to remove tags
  /// from.
  ///
  /// An ARN (Amazon Resource Name) uniquely identifies a resource. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">Amazon
  /// Resource Names (ARNs) and Amazon Web Services Service Namespaces</a> in
  /// the <i>Amazon Web Services General Reference</i>.
  ///
  /// Parameter [tagKeys] :
  /// Specifies a list of tag keys that you want to remove from the specified
  /// resources.
  Future<UntagResourcesOutput> untagResources({
    required List<String> resourceARNList,
    required List<String> tagKeys,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'ResourceGroupsTaggingAPI_20170126.UntagResources'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceARNList': resourceARNList,
        'TagKeys': tagKeys,
      },
    );

    return UntagResourcesOutput.fromJson(jsonResponse.body);
  }
}

/// @nodoc
class DescribeReportCreationOutput {
  /// Details of the common errors that all operations return.
  final String? errorMessage;

  /// The path to the Amazon S3 bucket where the report was stored on creation.
  final String? s3Location;

  /// The date and time that the report was started.
  final String? startDate;

  /// Reports the status of the operation.
  ///
  /// The operation status can be one of the following:
  ///
  /// <ul>
  /// <li>
  /// <code>RUNNING</code> - Report creation is in progress.
  /// </li>
  /// <li>
  /// <code>SUCCEEDED</code> - Report creation is complete. You can open the
  /// report from the Amazon S3 bucket that you specified when you ran
  /// <code>StartReportCreation</code>.
  /// </li>
  /// <li>
  /// <code>FAILED</code> - Report creation timed out or the Amazon S3 bucket is
  /// not accessible.
  /// </li>
  /// <li>
  /// <code>NO REPORT</code> - No report was generated in the last 90 days.
  /// </li>
  /// </ul>
  final String? status;

  DescribeReportCreationOutput({
    this.errorMessage,
    this.s3Location,
    this.startDate,
    this.status,
  });

  factory DescribeReportCreationOutput.fromJson(Map<String, dynamic> json) {
    return DescribeReportCreationOutput(
      errorMessage: json['ErrorMessage'] as String?,
      s3Location: json['S3Location'] as String?,
      startDate: json['StartDate'] as String?,
      status: json['Status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final errorMessage = this.errorMessage;
    final s3Location = this.s3Location;
    final startDate = this.startDate;
    final status = this.status;
    return {
      if (errorMessage != null) 'ErrorMessage': errorMessage,
      if (s3Location != null) 'S3Location': s3Location,
      if (startDate != null) 'StartDate': startDate,
      if (status != null) 'Status': status,
    };
  }
}

/// @nodoc
class GetComplianceSummaryOutput {
  /// A string that indicates that there is more data available than this response
  /// contains. To receive the next part of the response, specify this response
  /// value as the <code>PaginationToken</code> value in the request for the next
  /// page.
  final String? paginationToken;

  /// A table that shows counts of noncompliant resources.
  final List<Summary>? summaryList;

  GetComplianceSummaryOutput({
    this.paginationToken,
    this.summaryList,
  });

  factory GetComplianceSummaryOutput.fromJson(Map<String, dynamic> json) {
    return GetComplianceSummaryOutput(
      paginationToken: json['PaginationToken'] as String?,
      summaryList: (json['SummaryList'] as List?)
          ?.nonNulls
          .map((e) => Summary.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final paginationToken = this.paginationToken;
    final summaryList = this.summaryList;
    return {
      if (paginationToken != null) 'PaginationToken': paginationToken,
      if (summaryList != null) 'SummaryList': summaryList,
    };
  }
}

/// @nodoc
class GetResourcesOutput {
  /// A string that indicates that there is more data available than this response
  /// contains. To receive the next part of the response, specify this response
  /// value as the <code>PaginationToken</code> value in the request for the next
  /// page.
  final String? paginationToken;

  /// A list of resource ARNs and the tags (keys and values) associated with each.
  final List<ResourceTagMapping>? resourceTagMappingList;

  GetResourcesOutput({
    this.paginationToken,
    this.resourceTagMappingList,
  });

  factory GetResourcesOutput.fromJson(Map<String, dynamic> json) {
    return GetResourcesOutput(
      paginationToken: json['PaginationToken'] as String?,
      resourceTagMappingList: (json['ResourceTagMappingList'] as List?)
          ?.nonNulls
          .map((e) => ResourceTagMapping.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final paginationToken = this.paginationToken;
    final resourceTagMappingList = this.resourceTagMappingList;
    return {
      if (paginationToken != null) 'PaginationToken': paginationToken,
      if (resourceTagMappingList != null)
        'ResourceTagMappingList': resourceTagMappingList,
    };
  }
}

/// @nodoc
class GetTagKeysOutput {
  /// A string that indicates that there is more data available than this response
  /// contains. To receive the next part of the response, specify this response
  /// value as the <code>PaginationToken</code> value in the request for the next
  /// page.
  final String? paginationToken;

  /// A list of all tag keys in the Amazon Web Services account.
  final List<String>? tagKeys;

  GetTagKeysOutput({
    this.paginationToken,
    this.tagKeys,
  });

  factory GetTagKeysOutput.fromJson(Map<String, dynamic> json) {
    return GetTagKeysOutput(
      paginationToken: json['PaginationToken'] as String?,
      tagKeys:
          (json['TagKeys'] as List?)?.nonNulls.map((e) => e as String).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final paginationToken = this.paginationToken;
    final tagKeys = this.tagKeys;
    return {
      if (paginationToken != null) 'PaginationToken': paginationToken,
      if (tagKeys != null) 'TagKeys': tagKeys,
    };
  }
}

/// @nodoc
class GetTagValuesOutput {
  /// A string that indicates that there is more data available than this response
  /// contains. To receive the next part of the response, specify this response
  /// value as the <code>PaginationToken</code> value in the request for the next
  /// page.
  final String? paginationToken;

  /// A list of all tag values for the specified key currently used in the
  /// specified Amazon Web Services Region for the calling account.
  final List<String>? tagValues;

  GetTagValuesOutput({
    this.paginationToken,
    this.tagValues,
  });

  factory GetTagValuesOutput.fromJson(Map<String, dynamic> json) {
    return GetTagValuesOutput(
      paginationToken: json['PaginationToken'] as String?,
      tagValues: (json['TagValues'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final paginationToken = this.paginationToken;
    final tagValues = this.tagValues;
    return {
      if (paginationToken != null) 'PaginationToken': paginationToken,
      if (tagValues != null) 'TagValues': tagValues,
    };
  }
}

/// @nodoc
class ListRequiredTagsOutput {
  /// A token for requesting another page of required tags if the
  /// <code>NextToken</code> response element indicates that more required tags
  /// are available. Use the value of the returned <code>NextToken</code> element
  /// in your request until the token comes back as null. Pass null if this is the
  /// first call.
  final String? nextToken;

  /// The required tags.
  final List<RequiredTag>? requiredTags;

  ListRequiredTagsOutput({
    this.nextToken,
    this.requiredTags,
  });

  factory ListRequiredTagsOutput.fromJson(Map<String, dynamic> json) {
    return ListRequiredTagsOutput(
      nextToken: json['NextToken'] as String?,
      requiredTags: (json['RequiredTags'] as List?)
          ?.nonNulls
          .map((e) => RequiredTag.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final requiredTags = this.requiredTags;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (requiredTags != null) 'RequiredTags': requiredTags,
    };
  }
}

/// @nodoc
class StartReportCreationOutput {
  StartReportCreationOutput();

  factory StartReportCreationOutput.fromJson(Map<String, dynamic> _) {
    return StartReportCreationOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class TagResourcesOutput {
  /// A map containing a key-value pair for each failed item that couldn't be
  /// tagged. The key is the ARN of the failed resource. The value is a
  /// <code>FailureInfo</code> object that contains an error code, a status code,
  /// and an error message. If there are no errors, the
  /// <code>FailedResourcesMap</code> is empty.
  final Map<String, FailureInfo>? failedResourcesMap;

  TagResourcesOutput({
    this.failedResourcesMap,
  });

  factory TagResourcesOutput.fromJson(Map<String, dynamic> json) {
    return TagResourcesOutput(
      failedResourcesMap: (json['FailedResourcesMap'] as Map<String, dynamic>?)
          ?.map((k, e) =>
              MapEntry(k, FailureInfo.fromJson(e as Map<String, dynamic>))),
    );
  }

  Map<String, dynamic> toJson() {
    final failedResourcesMap = this.failedResourcesMap;
    return {
      if (failedResourcesMap != null) 'FailedResourcesMap': failedResourcesMap,
    };
  }
}

/// @nodoc
class UntagResourcesOutput {
  /// A map containing a key-value pair for each failed item that couldn't be
  /// untagged. The key is the ARN of the failed resource. The value is a
  /// <code>FailureInfo</code> object that contains an error code, a status code,
  /// and an error message. If there are no errors, the
  /// <code>FailedResourcesMap</code> is empty.
  final Map<String, FailureInfo>? failedResourcesMap;

  UntagResourcesOutput({
    this.failedResourcesMap,
  });

  factory UntagResourcesOutput.fromJson(Map<String, dynamic> json) {
    return UntagResourcesOutput(
      failedResourcesMap: (json['FailedResourcesMap'] as Map<String, dynamic>?)
          ?.map((k, e) =>
              MapEntry(k, FailureInfo.fromJson(e as Map<String, dynamic>))),
    );
  }

  Map<String, dynamic> toJson() {
    final failedResourcesMap = this.failedResourcesMap;
    return {
      if (failedResourcesMap != null) 'FailedResourcesMap': failedResourcesMap,
    };
  }
}

/// Information about the errors that are returned for each failed resource.
/// This information can include <code>InternalServiceException</code> and
/// <code>InvalidParameterException</code> errors. It can also include any valid
/// error code returned by the Amazon Web Services service that hosts the
/// resource that the ARN key represents.
///
/// The following are common error codes that you might receive from other
/// Amazon Web Services services:
///
/// <ul>
/// <li>
/// <b>InternalServiceException</b> – This can mean that the Resource Groups
/// Tagging API didn't receive a response from another Amazon Web Services
/// service. It can also mean that the resource type in the request is not
/// supported by the Resource Groups Tagging API. In these cases, it's safe to
/// retry the request and then call <a
/// href="https://docs.aws.amazon.com/resourcegroupstagging/latest/APIReference/API_GetResources.html">GetResources</a>
/// to verify the changes.
/// </li>
/// <li>
/// <b>AccessDeniedException</b> – This can mean that you need permission to
/// call the tagging operations in the Amazon Web Services service that contains
/// the resource. For example, to use the Resource Groups Tagging API to tag a
/// Amazon CloudWatch alarm resource, you need permission to call both <a
/// href="https://docs.aws.amazon.com/resourcegroupstagging/latest/APIReference/API_TagResources.html">
/// <code>TagResources</code> </a> <i>and</i> <a
/// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_TagResource.html">
/// <code>TagResource</code> </a> in the CloudWatch API.
/// </li>
/// </ul>
/// For more information on errors that are generated from other Amazon Web
/// Services services, see the documentation for that service.
///
/// @nodoc
class FailureInfo {
  /// The code of the common error. Valid values include
  /// <code>InternalServiceException</code>,
  /// <code>InvalidParameterException</code>, and any valid error code returned by
  /// the Amazon Web Services service that hosts the resource that you want to
  /// tag.
  final ErrorCode? errorCode;

  /// The message of the common error.
  final String? errorMessage;

  /// The HTTP status code of the common error.
  final int? statusCode;

  FailureInfo({
    this.errorCode,
    this.errorMessage,
    this.statusCode,
  });

  factory FailureInfo.fromJson(Map<String, dynamic> json) {
    return FailureInfo(
      errorCode: (json['ErrorCode'] as String?)?.let(ErrorCode.fromString),
      errorMessage: json['ErrorMessage'] as String?,
      statusCode: json['StatusCode'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    final statusCode = this.statusCode;
    return {
      if (errorCode != null) 'ErrorCode': errorCode.value,
      if (errorMessage != null) 'ErrorMessage': errorMessage,
      if (statusCode != null) 'StatusCode': statusCode,
    };
  }
}

/// @nodoc
class ErrorCode {
  static const internalServiceException =
      ErrorCode._('InternalServiceException');
  static const invalidParameterException =
      ErrorCode._('InvalidParameterException');

  final String value;

  const ErrorCode._(this.value);

  static const values = [internalServiceException, invalidParameterException];

  static ErrorCode fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ErrorCode._(value));

  @override
  bool operator ==(other) => other is ErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information that describes the required tags for a given resource type.
///
/// @nodoc
class RequiredTag {
  /// Describes the CloudFormation resource type assigned the required tag keys.
  final List<String>? cloudFormationResourceTypes;

  /// These tag keys are marked as <code>required</code> in the
  /// <code>report_required_tag_for</code> block of the effective tag policy.
  final List<String>? reportingTagKeys;

  /// Describes the resource type for the required tag keys.
  final String? resourceType;

  RequiredTag({
    this.cloudFormationResourceTypes,
    this.reportingTagKeys,
    this.resourceType,
  });

  factory RequiredTag.fromJson(Map<String, dynamic> json) {
    return RequiredTag(
      cloudFormationResourceTypes:
          (json['CloudFormationResourceTypes'] as List?)
              ?.nonNulls
              .map((e) => e as String)
              .toList(),
      reportingTagKeys: (json['ReportingTagKeys'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      resourceType: json['ResourceType'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final cloudFormationResourceTypes = this.cloudFormationResourceTypes;
    final reportingTagKeys = this.reportingTagKeys;
    final resourceType = this.resourceType;
    return {
      if (cloudFormationResourceTypes != null)
        'CloudFormationResourceTypes': cloudFormationResourceTypes,
      if (reportingTagKeys != null) 'ReportingTagKeys': reportingTagKeys,
      if (resourceType != null) 'ResourceType': resourceType,
    };
  }
}

/// A list of resource ARNs and the tags (keys and values) that are associated
/// with each.
///
/// @nodoc
class ResourceTagMapping {
  /// Information that shows whether a resource is compliant with the effective
  /// tag policy, including details on any noncompliant tag keys.
  final ComplianceDetails? complianceDetails;

  /// The ARN of the resource.
  final String? resourceARN;

  /// The tags that have been applied to one or more Amazon Web Services
  /// resources.
  final List<Tag>? tags;

  ResourceTagMapping({
    this.complianceDetails,
    this.resourceARN,
    this.tags,
  });

  factory ResourceTagMapping.fromJson(Map<String, dynamic> json) {
    return ResourceTagMapping(
      complianceDetails: json['ComplianceDetails'] != null
          ? ComplianceDetails.fromJson(
              json['ComplianceDetails'] as Map<String, dynamic>)
          : null,
      resourceARN: json['ResourceARN'] as String?,
      tags: (json['Tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final complianceDetails = this.complianceDetails;
    final resourceARN = this.resourceARN;
    final tags = this.tags;
    return {
      if (complianceDetails != null) 'ComplianceDetails': complianceDetails,
      if (resourceARN != null) 'ResourceARN': resourceARN,
      if (tags != null) 'Tags': tags,
    };
  }
}

/// Information that shows whether a resource is compliant with the effective
/// tag policy, including details on any noncompliant tag keys.
///
/// @nodoc
class ComplianceDetails {
  /// Whether a resource is compliant with the effective tag policy.
  final bool? complianceStatus;

  /// These are keys defined in the effective policy that are on the resource with
  /// either incorrect case treatment or noncompliant values.
  final List<String>? keysWithNoncompliantValues;

  /// These tag keys are defined as required in the
  /// <code>report_required_tag_for</code> block of the effective tag policy, but
  /// are missing from the resource.
  final List<String>? missingTagKeys;

  /// These tag keys on the resource are noncompliant with the effective tag
  /// policy.
  final List<String>? noncompliantKeys;

  ComplianceDetails({
    this.complianceStatus,
    this.keysWithNoncompliantValues,
    this.missingTagKeys,
    this.noncompliantKeys,
  });

  factory ComplianceDetails.fromJson(Map<String, dynamic> json) {
    return ComplianceDetails(
      complianceStatus: json['ComplianceStatus'] as bool?,
      keysWithNoncompliantValues: (json['KeysWithNoncompliantValues'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      missingTagKeys: (json['MissingTagKeys'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      noncompliantKeys: (json['NoncompliantKeys'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final complianceStatus = this.complianceStatus;
    final keysWithNoncompliantValues = this.keysWithNoncompliantValues;
    final missingTagKeys = this.missingTagKeys;
    final noncompliantKeys = this.noncompliantKeys;
    return {
      if (complianceStatus != null) 'ComplianceStatus': complianceStatus,
      if (keysWithNoncompliantValues != null)
        'KeysWithNoncompliantValues': keysWithNoncompliantValues,
      if (missingTagKeys != null) 'MissingTagKeys': missingTagKeys,
      if (noncompliantKeys != null) 'NoncompliantKeys': noncompliantKeys,
    };
  }
}

/// The metadata that you apply to Amazon Web Services resources to help you
/// categorize and organize them. Each tag consists of a key and a value, both
/// of which you define. For more information, see <a
/// href="https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html">Tagging
/// Amazon Web Services Resources</a> in the <i>Amazon Web Services General
/// Reference</i>.
///
/// @nodoc
class Tag {
  /// One part of a key-value pair that makes up a tag. A key is a general label
  /// that acts like a category for more specific tag values.
  final String key;

  /// One part of a key-value pair that make up a tag. A value acts as a
  /// descriptor within a tag category (key). The value can be empty or null.
  final String value;

  Tag({
    required this.key,
    required this.value,
  });

  factory Tag.fromJson(Map<String, dynamic> json) {
    return Tag(
      key: (json['Key'] as String?) ?? '',
      value: (json['Value'] as String?) ?? '',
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

/// A list of tags (keys and values) that are used to specify the associated
/// resources.
///
/// @nodoc
class TagFilter {
  /// One part of a key-value pair that makes up a tag. A key is a general label
  /// that acts like a category for more specific tag values.
  final String? key;

  /// One part of a key-value pair that make up a tag. A value acts as a
  /// descriptor within a tag category (key). The value can be empty or null.
  final List<String>? values;

  TagFilter({
    this.key,
    this.values,
  });

  Map<String, dynamic> toJson() {
    final key = this.key;
    final values = this.values;
    return {
      if (key != null) 'Key': key,
      if (values != null) 'Values': values,
    };
  }
}

/// A count of noncompliant resources.
///
/// @nodoc
class Summary {
  /// The timestamp that shows when this summary was generated in this Region.
  final String? lastUpdated;

  /// The count of noncompliant resources.
  final int? nonCompliantResources;

  /// The Amazon Web Services Region that the summary applies to.
  final String? region;

  /// The Amazon Web Services resource type.
  final String? resourceType;

  /// The account identifier or the root identifier of the organization. If you
  /// don't know the root ID, you can call the Organizations <a
  /// href="https://docs.aws.amazon.com/organizations/latest/APIReference/API_ListRoots.html">ListRoots</a>
  /// API.
  final String? targetId;

  /// Whether the target is an account, an OU, or the organization root.
  final TargetIdType? targetIdType;

  Summary({
    this.lastUpdated,
    this.nonCompliantResources,
    this.region,
    this.resourceType,
    this.targetId,
    this.targetIdType,
  });

  factory Summary.fromJson(Map<String, dynamic> json) {
    return Summary(
      lastUpdated: json['LastUpdated'] as String?,
      nonCompliantResources: json['NonCompliantResources'] as int?,
      region: json['Region'] as String?,
      resourceType: json['ResourceType'] as String?,
      targetId: json['TargetId'] as String?,
      targetIdType:
          (json['TargetIdType'] as String?)?.let(TargetIdType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final lastUpdated = this.lastUpdated;
    final nonCompliantResources = this.nonCompliantResources;
    final region = this.region;
    final resourceType = this.resourceType;
    final targetId = this.targetId;
    final targetIdType = this.targetIdType;
    return {
      if (lastUpdated != null) 'LastUpdated': lastUpdated,
      if (nonCompliantResources != null)
        'NonCompliantResources': nonCompliantResources,
      if (region != null) 'Region': region,
      if (resourceType != null) 'ResourceType': resourceType,
      if (targetId != null) 'TargetId': targetId,
      if (targetIdType != null) 'TargetIdType': targetIdType.value,
    };
  }
}

/// @nodoc
class TargetIdType {
  static const account = TargetIdType._('ACCOUNT');
  static const ou = TargetIdType._('OU');
  static const root = TargetIdType._('ROOT');

  final String value;

  const TargetIdType._(this.value);

  static const values = [account, ou, root];

  static TargetIdType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => TargetIdType._(value));

  @override
  bool operator ==(other) => other is TargetIdType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class GroupByAttribute {
  static const targetId = GroupByAttribute._('TARGET_ID');
  static const region = GroupByAttribute._('REGION');
  static const resourceType = GroupByAttribute._('RESOURCE_TYPE');

  final String value;

  const GroupByAttribute._(this.value);

  static const values = [targetId, region, resourceType];

  static GroupByAttribute fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => GroupByAttribute._(value));

  @override
  bool operator ==(other) => other is GroupByAttribute && other.value == value;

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
class ConstraintViolationException extends _s.GenericAwsException {
  ConstraintViolationException({String? type, String? message})
      : super(
            type: type, code: 'ConstraintViolationException', message: message);
}

/// @nodoc
class InternalServiceException extends _s.GenericAwsException {
  InternalServiceException({String? type, String? message})
      : super(type: type, code: 'InternalServiceException', message: message);
}

/// @nodoc
class InvalidParameterException extends _s.GenericAwsException {
  InvalidParameterException({String? type, String? message})
      : super(type: type, code: 'InvalidParameterException', message: message);
}

/// @nodoc
class PaginationTokenExpiredException extends _s.GenericAwsException {
  PaginationTokenExpiredException({String? type, String? message})
      : super(
            type: type,
            code: 'PaginationTokenExpiredException',
            message: message);
}

/// @nodoc
class ThrottledException extends _s.GenericAwsException {
  ThrottledException({String? type, String? message})
      : super(type: type, code: 'ThrottledException', message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'ConcurrentModificationException': (type, message) =>
      ConcurrentModificationException(type: type, message: message),
  'ConstraintViolationException': (type, message) =>
      ConstraintViolationException(type: type, message: message),
  'InternalServiceException': (type, message) =>
      InternalServiceException(type: type, message: message),
  'InvalidParameterException': (type, message) =>
      InvalidParameterException(type: type, message: message),
  'PaginationTokenExpiredException': (type, message) =>
      PaginationTokenExpiredException(type: type, message: message),
  'ThrottledException': (type, message) =>
      ThrottledException(type: type, message: message),
};
