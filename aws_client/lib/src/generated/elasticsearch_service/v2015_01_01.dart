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

import 'v2015_01_01.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// Use the Amazon Elasticsearch Configuration API to create, configure, and
/// manage Elasticsearch domains.
class Elasticsearch {
  final _s.RestJsonProtocol _protocol;
  factory Elasticsearch({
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
      endpointPrefix: 'es',
    );
    return Elasticsearch._(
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
  Elasticsearch._({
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

  /// Allows the destination domain owner to accept an inbound cross-cluster
  /// search connection request.
  ///
  /// May throw [DisabledOperationException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [crossClusterSearchConnectionId] :
  /// The id of the inbound connection that you want to accept.
  Future<AcceptInboundCrossClusterSearchConnectionResponse>
      acceptInboundCrossClusterSearchConnection({
    required String crossClusterSearchConnectionId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'PUT',
      requestUri:
          '/2015-01-01/es/ccs/inboundConnection/${Uri.encodeComponent(crossClusterSearchConnectionId)}/accept',
      exceptionFnMap: _exceptionFns,
    );
    return AcceptInboundCrossClusterSearchConnectionResponse.fromJson(response);
  }

  /// Attaches tags to an existing Elasticsearch domain. Tags are a set of
  /// case-sensitive key value pairs. An Elasticsearch domain may have up to 10
  /// tags. See <a
  /// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-managedomains.html#es-managedomains-awsresorcetagging"
  /// target="_blank"> Tagging Amazon Elasticsearch Service Domains for more
  /// information.</a>
  ///
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [LimitExceededException].
  /// May throw [ValidationException].
  ///
  /// Parameter [arn] :
  /// Specify the <code>ARN</code> for which you want to add the tags.
  ///
  /// Parameter [tagList] :
  /// List of <code>Tag</code> that need to be added for the Elasticsearch
  /// domain.
  Future<void> addTags({
    required String arn,
    required List<Tag> tagList,
  }) async {
    final $payload = <String, dynamic>{
      'ARN': arn,
      'TagList': tagList,
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/2015-01-01/tags',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Associates a package with an Amazon ES domain.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BaseException].
  /// May throw [ConflictException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [domainName] :
  /// Name of the domain that you want to associate the package with.
  ///
  /// Parameter [packageID] :
  /// Internal ID of the package that you want to associate with a domain. Use
  /// <code>DescribePackages</code> to find this value.
  Future<AssociatePackageResponse> associatePackage({
    required String domainName,
    required String packageID,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'POST',
      requestUri:
          '/2015-01-01/packages/associate/${Uri.encodeComponent(packageID)}/${Uri.encodeComponent(domainName)}',
      exceptionFnMap: _exceptionFns,
    );
    return AssociatePackageResponse.fromJson(response);
  }

  /// Provides access to an Amazon OpenSearch Service domain through the use of
  /// an interface VPC endpoint.
  ///
  /// May throw [BaseException].
  /// May throw [DisabledOperationException].
  /// May throw [InternalException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [account] :
  /// The account ID to grant access to.
  ///
  /// Parameter [domainName] :
  /// The name of the OpenSearch Service domain to provide access to.
  Future<AuthorizeVpcEndpointAccessResponse> authorizeVpcEndpointAccess({
    required String account,
    required String domainName,
  }) async {
    final $payload = <String, dynamic>{
      'Account': account,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/2015-01-01/es/domain/${Uri.encodeComponent(domainName)}/authorizeVpcEndpointAccess',
      exceptionFnMap: _exceptionFns,
    );
    return AuthorizeVpcEndpointAccessResponse.fromJson(response);
  }

  /// Cancels a pending configuration change on an Amazon OpenSearch Service
  /// domain.
  ///
  /// May throw [BaseException].
  /// May throw [DisabledOperationException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [domainName] :
  /// Name of the OpenSearch Service domain configuration request to cancel.
  ///
  /// Parameter [dryRun] :
  /// When set to <b>True</b>, returns the list of change IDs and properties
  /// that will be cancelled without actually cancelling the change.
  Future<CancelDomainConfigChangeResponse> cancelDomainConfigChange({
    required String domainName,
    bool? dryRun,
  }) async {
    final $payload = <String, dynamic>{
      if (dryRun != null) 'DryRun': dryRun,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/2015-01-01/es/domain/${Uri.encodeComponent(domainName)}/config/cancel',
      exceptionFnMap: _exceptionFns,
    );
    return CancelDomainConfigChangeResponse.fromJson(response);
  }

  /// Cancels a scheduled service software update for an Amazon ES domain. You
  /// can only perform this operation before the
  /// <code>AutomatedUpdateDate</code> and when the <code>UpdateStatus</code> is
  /// in the <code>PENDING_UPDATE</code> state.
  ///
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [domainName] :
  /// The name of the domain that you want to stop the latest service software
  /// update on.
  Future<CancelElasticsearchServiceSoftwareUpdateResponse>
      cancelElasticsearchServiceSoftwareUpdate({
    required String domainName,
  }) async {
    final $payload = <String, dynamic>{
      'DomainName': domainName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/2015-01-01/es/serviceSoftwareUpdate/cancel',
      exceptionFnMap: _exceptionFns,
    );
    return CancelElasticsearchServiceSoftwareUpdateResponse.fromJson(response);
  }

  /// Creates a new Elasticsearch domain. For more information, see <a
  /// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomains"
  /// target="_blank">Creating Elasticsearch Domains</a> in the <i>Amazon
  /// Elasticsearch Service Developer Guide</i>.
  ///
  /// May throw [BaseException].
  /// May throw [DisabledOperationException].
  /// May throw [InternalException].
  /// May throw [InvalidTypeException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ValidationException].
  ///
  /// Parameter [domainName] :
  /// The name of the Elasticsearch domain that you are creating. Domain names
  /// are unique across the domains owned by an account within an AWS region.
  /// Domain names must start with a lowercase letter and can contain the
  /// following characters: a-z (lowercase), 0-9, and - (hyphen).
  ///
  /// Parameter [accessPolicies] :
  /// IAM access policy as a JSON-formatted string.
  ///
  /// Parameter [advancedOptions] :
  /// Option to allow references to indices in an HTTP request body. Must be
  /// <code>false</code> when configuring access to individual sub-resources. By
  /// default, the value is <code>true</code>. See <a
  /// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomain-configure-advanced-options"
  /// target="_blank">Configuration Advanced Options</a> for more information.
  ///
  /// Parameter [advancedSecurityOptions] :
  /// Specifies advanced security options.
  ///
  /// Parameter [autoTuneOptions] :
  /// Specifies Auto-Tune options.
  ///
  /// Parameter [automatedSnapshotPauseOptions] :
  /// Specifies the automated snapshot pause options for the domain.
  /// <important>
  /// Suspending snapshots reduces data protection. You cannot restore your
  /// domain to points in time when snapshots are suspended. Use this feature
  /// only for short-term operational needs such as migrations or maintenance
  /// windows.
  /// </important>
  /// Maximum suspension duration: 3 days.
  ///
  /// Parameter [cognitoOptions] :
  /// Options to specify the Cognito user and identity pools for Kibana
  /// authentication. For more information, see <a
  /// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-cognito-auth.html"
  /// target="_blank">Amazon Cognito Authentication for Kibana</a>.
  ///
  /// Parameter [deploymentStrategyOptions] :
  /// Specifies the deployment strategy options.
  ///
  /// Parameter [domainEndpointOptions] :
  /// Options to specify configuration that will be applied to the domain
  /// endpoint.
  ///
  /// Parameter [eBSOptions] :
  /// Options to enable, disable and specify the type and size of EBS storage
  /// volumes.
  ///
  /// Parameter [elasticsearchClusterConfig] :
  /// Configuration options for an Elasticsearch domain. Specifies the instance
  /// type and number of instances in the domain cluster.
  ///
  /// Parameter [elasticsearchVersion] :
  /// String of format X.Y to specify version for the Elasticsearch domain eg.
  /// "1.5" or "2.3". For more information, see <a
  /// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomains"
  /// target="_blank">Creating Elasticsearch Domains</a> in the <i>Amazon
  /// Elasticsearch Service Developer Guide</i>.
  ///
  /// Parameter [encryptionAtRestOptions] :
  /// Specifies the Encryption At Rest Options.
  ///
  /// Parameter [engineMode] :
  /// The engine mode for the domain. For valid values and requirements, see
  /// <code>DomainEngineMode</code>.
  ///
  /// Parameter [logPublishingOptions] :
  /// Map of <code>LogType</code> and <code>LogPublishingOption</code>, each
  /// containing options to publish a given type of Elasticsearch log.
  ///
  /// Parameter [nodeToNodeEncryptionOptions] :
  /// Specifies the NodeToNodeEncryptionOptions.
  ///
  /// Parameter [snapshotOptions] :
  /// Option to set time, in UTC format, of the daily automated snapshot.
  /// Default value is 0 hours.
  ///
  /// Parameter [tagList] :
  /// A list of <code>Tag</code> added during domain creation.
  ///
  /// Parameter [useCase] :
  /// The primary use case for the domain. For valid values, see
  /// <code>DomainUseCase</code>.
  ///
  /// Parameter [vPCOptions] :
  /// Options to specify the subnets and security groups for VPC endpoint. For
  /// more information, see <a
  /// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-vpc.html#es-creating-vpc"
  /// target="_blank">Creating a VPC</a> in <i>VPC Endpoints for Amazon
  /// Elasticsearch Service Domains</i>
  Future<CreateElasticsearchDomainResponse> createElasticsearchDomain({
    required String domainName,
    String? accessPolicies,
    Map<String, String>? advancedOptions,
    AdvancedSecurityOptionsInput? advancedSecurityOptions,
    AutoTuneOptionsInput? autoTuneOptions,
    AutomatedSnapshotPauseRequestOptions? automatedSnapshotPauseOptions,
    CognitoOptions? cognitoOptions,
    DeploymentStrategyOptions? deploymentStrategyOptions,
    DomainEndpointOptions? domainEndpointOptions,
    EBSOptions? eBSOptions,
    ElasticsearchClusterConfig? elasticsearchClusterConfig,
    String? elasticsearchVersion,
    EncryptionAtRestOptions? encryptionAtRestOptions,
    DomainEngineMode? engineMode,
    Map<LogType, LogPublishingOption>? logPublishingOptions,
    NodeToNodeEncryptionOptions? nodeToNodeEncryptionOptions,
    SnapshotOptions? snapshotOptions,
    List<Tag>? tagList,
    DomainUseCase? useCase,
    VPCOptions? vPCOptions,
  }) async {
    final $payload = <String, dynamic>{
      'DomainName': domainName,
      if (accessPolicies != null) 'AccessPolicies': accessPolicies,
      if (advancedOptions != null) 'AdvancedOptions': advancedOptions,
      if (advancedSecurityOptions != null)
        'AdvancedSecurityOptions': advancedSecurityOptions,
      if (autoTuneOptions != null) 'AutoTuneOptions': autoTuneOptions,
      if (automatedSnapshotPauseOptions != null)
        'AutomatedSnapshotPauseOptions': automatedSnapshotPauseOptions,
      if (cognitoOptions != null) 'CognitoOptions': cognitoOptions,
      if (deploymentStrategyOptions != null)
        'DeploymentStrategyOptions': deploymentStrategyOptions,
      if (domainEndpointOptions != null)
        'DomainEndpointOptions': domainEndpointOptions,
      if (eBSOptions != null) 'EBSOptions': eBSOptions,
      if (elasticsearchClusterConfig != null)
        'ElasticsearchClusterConfig': elasticsearchClusterConfig,
      if (elasticsearchVersion != null)
        'ElasticsearchVersion': elasticsearchVersion,
      if (encryptionAtRestOptions != null)
        'EncryptionAtRestOptions': encryptionAtRestOptions,
      if (engineMode != null) 'EngineMode': engineMode.value,
      if (logPublishingOptions != null)
        'LogPublishingOptions':
            logPublishingOptions.map((k, e) => MapEntry(k.value, e)),
      if (nodeToNodeEncryptionOptions != null)
        'NodeToNodeEncryptionOptions': nodeToNodeEncryptionOptions,
      if (snapshotOptions != null) 'SnapshotOptions': snapshotOptions,
      if (tagList != null) 'TagList': tagList,
      if (useCase != null) 'UseCase': useCase.value,
      if (vPCOptions != null) 'VPCOptions': vPCOptions,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/2015-01-01/es/domain',
      exceptionFnMap: _exceptionFns,
    );
    return CreateElasticsearchDomainResponse.fromJson(response);
  }

  /// Creates a new cross-cluster search connection from a source domain to a
  /// destination domain.
  ///
  /// May throw [DisabledOperationException].
  /// May throw [InternalException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceAlreadyExistsException].
  ///
  /// Parameter [connectionAlias] :
  /// Specifies the connection alias that will be used by the customer for this
  /// connection.
  ///
  /// Parameter [destinationDomainInfo] :
  /// Specifies the <code><a>DomainInformation</a></code> for the destination
  /// Elasticsearch domain.
  ///
  /// Parameter [sourceDomainInfo] :
  /// Specifies the <code><a>DomainInformation</a></code> for the source
  /// Elasticsearch domain.
  Future<CreateOutboundCrossClusterSearchConnectionResponse>
      createOutboundCrossClusterSearchConnection({
    required String connectionAlias,
    required DomainInformation destinationDomainInfo,
    required DomainInformation sourceDomainInfo,
  }) async {
    final $payload = <String, dynamic>{
      'ConnectionAlias': connectionAlias,
      'DestinationDomainInfo': destinationDomainInfo,
      'SourceDomainInfo': sourceDomainInfo,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/2015-01-01/es/ccs/outboundConnection',
      exceptionFnMap: _exceptionFns,
    );
    return CreateOutboundCrossClusterSearchConnectionResponse.fromJson(
        response);
  }

  /// Create a package for use with Amazon ES domains.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [InvalidTypeException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ValidationException].
  ///
  /// Parameter [packageName] :
  /// Unique identifier for the package.
  ///
  /// Parameter [packageSource] :
  /// The customer S3 location <code>PackageSource</code> for importing the
  /// package.
  ///
  /// Parameter [packageType] :
  /// Type of package. Currently supports only TXT-DICTIONARY.
  ///
  /// Parameter [packageDescription] :
  /// Description of the package.
  Future<CreatePackageResponse> createPackage({
    required String packageName,
    required PackageSource packageSource,
    required PackageType packageType,
    String? packageDescription,
  }) async {
    final $payload = <String, dynamic>{
      'PackageName': packageName,
      'PackageSource': packageSource,
      'PackageType': packageType.value,
      if (packageDescription != null) 'PackageDescription': packageDescription,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/2015-01-01/packages',
      exceptionFnMap: _exceptionFns,
    );
    return CreatePackageResponse.fromJson(response);
  }

  /// Creates an Amazon OpenSearch Service-managed VPC endpoint.
  ///
  /// May throw [BaseException].
  /// May throw [ConflictException].
  /// May throw [DisabledOperationException].
  /// May throw [InternalException].
  /// May throw [LimitExceededException].
  /// May throw [ValidationException].
  ///
  /// Parameter [domainArn] :
  /// The Amazon Resource Name (ARN) of the domain to grant access to.
  ///
  /// Parameter [vpcOptions] :
  /// Options to specify the subnets and security groups for the endpoint.
  ///
  /// Parameter [clientToken] :
  /// Unique, case-sensitive identifier to ensure idempotency of the request.
  Future<CreateVpcEndpointResponse> createVpcEndpoint({
    required String domainArn,
    required VPCOptions vpcOptions,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'DomainArn': domainArn,
      'VpcOptions': vpcOptions,
      if (clientToken != null) 'ClientToken': clientToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/2015-01-01/es/vpcEndpoints',
      exceptionFnMap: _exceptionFns,
    );
    return CreateVpcEndpointResponse.fromJson(response);
  }

  /// Permanently deletes the specified Elasticsearch domain and all of its
  /// data. Once a domain is deleted, it cannot be recovered.
  ///
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [domainName] :
  /// The name of the Elasticsearch domain that you want to permanently delete.
  Future<DeleteElasticsearchDomainResponse> deleteElasticsearchDomain({
    required String domainName,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/2015-01-01/es/domain/${Uri.encodeComponent(domainName)}',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteElasticsearchDomainResponse.fromJson(response);
  }

  /// Deletes the service-linked role that Elasticsearch Service uses to manage
  /// and maintain VPC domains. Role deletion will fail if any existing VPC
  /// domains use the role. You must delete any such Elasticsearch domains
  /// before deleting the role. See <a
  /// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-vpc.html#es-enabling-slr"
  /// target="_blank">Deleting Elasticsearch Service Role</a> in <i>VPC
  /// Endpoints for Amazon Elasticsearch Service Domains</i>.
  ///
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [ValidationException].
  Future<void> deleteElasticsearchServiceRole() async {
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/2015-01-01/es/role',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Allows the destination domain owner to delete an existing inbound
  /// cross-cluster search connection.
  ///
  /// May throw [DisabledOperationException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [crossClusterSearchConnectionId] :
  /// The id of the inbound connection that you want to permanently delete.
  Future<DeleteInboundCrossClusterSearchConnectionResponse>
      deleteInboundCrossClusterSearchConnection({
    required String crossClusterSearchConnectionId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/2015-01-01/es/ccs/inboundConnection/${Uri.encodeComponent(crossClusterSearchConnectionId)}',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteInboundCrossClusterSearchConnectionResponse.fromJson(response);
  }

  /// Allows the source domain owner to delete an existing outbound
  /// cross-cluster search connection.
  ///
  /// May throw [DisabledOperationException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [crossClusterSearchConnectionId] :
  /// The id of the outbound connection that you want to permanently delete.
  Future<DeleteOutboundCrossClusterSearchConnectionResponse>
      deleteOutboundCrossClusterSearchConnection({
    required String crossClusterSearchConnectionId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/2015-01-01/es/ccs/outboundConnection/${Uri.encodeComponent(crossClusterSearchConnectionId)}',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteOutboundCrossClusterSearchConnectionResponse.fromJson(
        response);
  }

  /// Delete the package.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BaseException].
  /// May throw [ConflictException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [packageID] :
  /// Internal ID of the package that you want to delete. Use
  /// <code>DescribePackages</code> to find this value.
  Future<DeletePackageResponse> deletePackage({
    required String packageID,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/2015-01-01/packages/${Uri.encodeComponent(packageID)}',
      exceptionFnMap: _exceptionFns,
    );
    return DeletePackageResponse.fromJson(response);
  }

  /// Deletes an Amazon OpenSearch Service-managed interface VPC endpoint.
  ///
  /// May throw [BaseException].
  /// May throw [DisabledOperationException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [vpcEndpointId] :
  /// The unique identifier of the endpoint to be deleted.
  Future<DeleteVpcEndpointResponse> deleteVpcEndpoint({
    required String vpcEndpointId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/2015-01-01/es/vpcEndpoints/${Uri.encodeComponent(vpcEndpointId)}',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteVpcEndpointResponse.fromJson(response);
  }

  /// Provides scheduled Auto-Tune action details for the Elasticsearch domain,
  /// such as Auto-Tune action type, description, severity, and scheduled date.
  ///
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [domainName] :
  /// Specifies the domain name for which you want Auto-Tune action details.
  ///
  /// Parameter [maxResults] :
  /// Set this value to limit the number of results returned. If not specified,
  /// defaults to 100.
  ///
  /// Parameter [nextToken] :
  /// NextToken is sent in case the earlier API call results contain the
  /// NextToken. It is used for pagination.
  Future<DescribeDomainAutoTunesResponse> describeDomainAutoTunes({
    required String domainName,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      0,
      100,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/2015-01-01/es/domain/${Uri.encodeComponent(domainName)}/autoTunes',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return DescribeDomainAutoTunesResponse.fromJson(response);
  }

  /// Returns information about the current blue/green deployment happening on a
  /// domain, including a change ID, status, and progress stages.
  ///
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [domainName] :
  /// The domain you want to get the progress information about.
  ///
  /// Parameter [changeId] :
  /// The specific change ID for which you want to get progress information.
  /// This is an optional parameter. If omitted, the service returns information
  /// about the most recent configuration change.
  Future<DescribeDomainChangeProgressResponse> describeDomainChangeProgress({
    required String domainName,
    String? changeId,
  }) async {
    final $query = <String, List<String>>{
      if (changeId != null) 'changeid': [changeId],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/2015-01-01/es/domain/${Uri.encodeComponent(domainName)}/progress',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return DescribeDomainChangeProgressResponse.fromJson(response);
  }

  /// Returns domain configuration information about the specified Elasticsearch
  /// domain, including the domain ID, domain endpoint, and domain ARN.
  ///
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [domainName] :
  /// The name of the Elasticsearch domain for which you want information.
  Future<DescribeElasticsearchDomainResponse> describeElasticsearchDomain({
    required String domainName,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/2015-01-01/es/domain/${Uri.encodeComponent(domainName)}',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeElasticsearchDomainResponse.fromJson(response);
  }

  /// Provides cluster configuration information about the specified
  /// Elasticsearch domain, such as the state, creation date, update version,
  /// and update date for cluster options.
  ///
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [domainName] :
  /// The Elasticsearch domain that you want to get information about.
  Future<DescribeElasticsearchDomainConfigResponse>
      describeElasticsearchDomainConfig({
    required String domainName,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/2015-01-01/es/domain/${Uri.encodeComponent(domainName)}/config',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeElasticsearchDomainConfigResponse.fromJson(response);
  }

  /// Returns domain configuration information about the specified Elasticsearch
  /// domains, including the domain ID, domain endpoint, and domain ARN.
  ///
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [ValidationException].
  ///
  /// Parameter [domainNames] :
  /// The Elasticsearch domains for which you want information.
  Future<DescribeElasticsearchDomainsResponse> describeElasticsearchDomains({
    required List<String> domainNames,
  }) async {
    final $payload = <String, dynamic>{
      'DomainNames': domainNames,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/2015-01-01/es/domain-info',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeElasticsearchDomainsResponse.fromJson(response);
  }

  /// Describe Elasticsearch Limits for a given InstanceType and
  /// ElasticsearchVersion. When modifying existing Domain, specify the <code>
  /// <a>DomainName</a> </code> to know what Limits are supported for modifying.
  ///
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [InvalidTypeException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [elasticsearchVersion] :
  /// Version of Elasticsearch for which <code> <a>Limits</a> </code> are
  /// needed.
  ///
  /// Parameter [instanceType] :
  /// The instance type for an Elasticsearch cluster for which Elasticsearch
  /// <code> <a>Limits</a> </code> are needed.
  ///
  /// Parameter [domainName] :
  /// DomainName represents the name of the Domain that we are trying to modify.
  /// This should be present only if we are querying for Elasticsearch <code>
  /// <a>Limits</a> </code> for existing domain.
  Future<DescribeElasticsearchInstanceTypeLimitsResponse>
      describeElasticsearchInstanceTypeLimits({
    required String elasticsearchVersion,
    required ESPartitionInstanceType instanceType,
    String? domainName,
  }) async {
    final $query = <String, List<String>>{
      if (domainName != null) 'domainName': [domainName],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/2015-01-01/es/instanceTypeLimits/${Uri.encodeComponent(elasticsearchVersion)}/${Uri.encodeComponent(instanceType.value)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return DescribeElasticsearchInstanceTypeLimitsResponse.fromJson(response);
  }

  /// Lists all the inbound cross-cluster search connections for a destination
  /// domain.
  ///
  /// May throw [DisabledOperationException].
  /// May throw [InvalidPaginationTokenException].
  ///
  /// Parameter [filters] :
  /// A list of filters used to match properties for inbound cross-cluster
  /// search connection. Available <code><a>Filter</a></code> names for this
  /// operation are:
  /// <ul>
  /// <li>cross-cluster-search-connection-id</li>
  /// <li>source-domain-info.domain-name</li>
  /// <li>source-domain-info.owner-id</li>
  /// <li>source-domain-info.region</li>
  /// <li>destination-domain-info.domain-name</li>
  /// </ul>
  ///
  /// Parameter [maxResults] :
  /// Set this value to limit the number of results returned. If not specified,
  /// defaults to 100.
  ///
  /// Parameter [nextToken] :
  /// NextToken is sent in case the earlier API call results contain the
  /// NextToken. It is used for pagination.
  Future<DescribeInboundCrossClusterSearchConnectionsResponse>
      describeInboundCrossClusterSearchConnections({
    List<Filter>? filters,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      0,
      100,
    );
    final $payload = <String, dynamic>{
      if (filters != null) 'Filters': filters,
      if (maxResults != null) 'MaxResults': maxResults,
      if (nextToken != null) 'NextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/2015-01-01/es/ccs/inboundConnection/search',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeInboundCrossClusterSearchConnectionsResponse.fromJson(
        response);
  }

  /// Lists all the outbound cross-cluster search connections for a source
  /// domain.
  ///
  /// May throw [DisabledOperationException].
  /// May throw [InvalidPaginationTokenException].
  ///
  /// Parameter [filters] :
  /// A list of filters used to match properties for outbound cross-cluster
  /// search connection. Available <code><a>Filter</a></code> names for this
  /// operation are:
  /// <ul>
  /// <li>cross-cluster-search-connection-id</li>
  /// <li>destination-domain-info.domain-name</li>
  /// <li>destination-domain-info.owner-id</li>
  /// <li>destination-domain-info.region</li>
  /// <li>source-domain-info.domain-name</li>
  /// </ul>
  ///
  /// Parameter [maxResults] :
  /// Set this value to limit the number of results returned. If not specified,
  /// defaults to 100.
  ///
  /// Parameter [nextToken] :
  /// NextToken is sent in case the earlier API call results contain the
  /// NextToken. It is used for pagination.
  Future<DescribeOutboundCrossClusterSearchConnectionsResponse>
      describeOutboundCrossClusterSearchConnections({
    List<Filter>? filters,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      0,
      100,
    );
    final $payload = <String, dynamic>{
      if (filters != null) 'Filters': filters,
      if (maxResults != null) 'MaxResults': maxResults,
      if (nextToken != null) 'NextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/2015-01-01/es/ccs/outboundConnection/search',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeOutboundCrossClusterSearchConnectionsResponse.fromJson(
        response);
  }

  /// Describes all packages available to Amazon ES. Includes options for
  /// filtering, limiting the number of results, and pagination.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [filters] :
  /// Only returns packages that match the
  /// <code>DescribePackagesFilterList</code> values.
  ///
  /// Parameter [maxResults] :
  /// Limits results to a maximum number of packages.
  ///
  /// Parameter [nextToken] :
  /// Used for pagination. Only necessary if a previous API call includes a
  /// non-null NextToken value. If provided, returns results for the next page.
  Future<DescribePackagesResponse> describePackages({
    List<DescribePackagesFilter>? filters,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      0,
      100,
    );
    final $payload = <String, dynamic>{
      if (filters != null) 'Filters': filters,
      if (maxResults != null) 'MaxResults': maxResults,
      if (nextToken != null) 'NextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/2015-01-01/packages/describe',
      exceptionFnMap: _exceptionFns,
    );
    return DescribePackagesResponse.fromJson(response);
  }

  /// Lists available reserved Elasticsearch instance offerings.
  ///
  /// May throw [DisabledOperationException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [maxResults] :
  /// Set this value to limit the number of results returned. If not specified,
  /// defaults to 100.
  ///
  /// Parameter [nextToken] :
  /// NextToken should be sent in case if earlier API call produced result
  /// containing NextToken. It is used for pagination.
  ///
  /// Parameter [reservedElasticsearchInstanceOfferingId] :
  /// The offering identifier filter value. Use this parameter to show only the
  /// available offering that matches the specified reservation identifier.
  Future<DescribeReservedElasticsearchInstanceOfferingsResponse>
      describeReservedElasticsearchInstanceOfferings({
    int? maxResults,
    String? nextToken,
    String? reservedElasticsearchInstanceOfferingId,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      0,
      100,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
      if (reservedElasticsearchInstanceOfferingId != null)
        'offeringId': [reservedElasticsearchInstanceOfferingId],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/2015-01-01/es/reservedInstanceOfferings',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return DescribeReservedElasticsearchInstanceOfferingsResponse.fromJson(
        response);
  }

  /// Returns information about reserved Elasticsearch instances for this
  /// account.
  ///
  /// May throw [DisabledOperationException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [maxResults] :
  /// Set this value to limit the number of results returned. If not specified,
  /// defaults to 100.
  ///
  /// Parameter [nextToken] :
  /// NextToken should be sent in case if earlier API call produced result
  /// containing NextToken. It is used for pagination.
  ///
  /// Parameter [reservedElasticsearchInstanceId] :
  /// The reserved instance identifier filter value. Use this parameter to show
  /// only the reservation that matches the specified reserved Elasticsearch
  /// instance ID.
  Future<DescribeReservedElasticsearchInstancesResponse>
      describeReservedElasticsearchInstances({
    int? maxResults,
    String? nextToken,
    String? reservedElasticsearchInstanceId,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      0,
      100,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
      if (reservedElasticsearchInstanceId != null)
        'reservationId': [reservedElasticsearchInstanceId],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/2015-01-01/es/reservedInstances',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return DescribeReservedElasticsearchInstancesResponse.fromJson(response);
  }

  /// Describes one or more Amazon OpenSearch Service-managed VPC endpoints.
  ///
  /// May throw [BaseException].
  /// May throw [DisabledOperationException].
  /// May throw [InternalException].
  /// May throw [ValidationException].
  ///
  /// Parameter [vpcEndpointIds] :
  /// The unique identifiers of the endpoints to get information about.
  Future<DescribeVpcEndpointsResponse> describeVpcEndpoints({
    required List<String> vpcEndpointIds,
  }) async {
    final $payload = <String, dynamic>{
      'VpcEndpointIds': vpcEndpointIds,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/2015-01-01/es/vpcEndpoints/describe',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeVpcEndpointsResponse.fromJson(response);
  }

  /// Dissociates a package from the Amazon ES domain.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BaseException].
  /// May throw [ConflictException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [domainName] :
  /// Name of the domain that you want to associate the package with.
  ///
  /// Parameter [packageID] :
  /// Internal ID of the package that you want to associate with a domain. Use
  /// <code>DescribePackages</code> to find this value.
  Future<DissociatePackageResponse> dissociatePackage({
    required String domainName,
    required String packageID,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'POST',
      requestUri:
          '/2015-01-01/packages/dissociate/${Uri.encodeComponent(packageID)}/${Uri.encodeComponent(domainName)}',
      exceptionFnMap: _exceptionFns,
    );
    return DissociatePackageResponse.fromJson(response);
  }

  /// Returns a list of upgrade compatible Elastisearch versions. You can
  /// optionally pass a <code> <a>DomainName</a> </code> to get all upgrade
  /// compatible Elasticsearch versions for that specific domain.
  ///
  /// May throw [BaseException].
  /// May throw [DisabledOperationException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  Future<GetCompatibleElasticsearchVersionsResponse>
      getCompatibleElasticsearchVersions({
    String? domainName,
  }) async {
    final $query = <String, List<String>>{
      if (domainName != null) 'domainName': [domainName],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/2015-01-01/es/compatibleVersions',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return GetCompatibleElasticsearchVersionsResponse.fromJson(response);
  }

  /// Returns a list of versions of the package, along with their creation time
  /// and commit message.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [packageID] :
  /// Returns an audit history of versions of the package.
  ///
  /// Parameter [maxResults] :
  /// Limits results to a maximum number of versions.
  ///
  /// Parameter [nextToken] :
  /// Used for pagination. Only necessary if a previous API call includes a
  /// non-null NextToken value. If provided, returns results for the next page.
  Future<GetPackageVersionHistoryResponse> getPackageVersionHistory({
    required String packageID,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      0,
      100,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/2015-01-01/packages/${Uri.encodeComponent(packageID)}/history',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return GetPackageVersionHistoryResponse.fromJson(response);
  }

  /// Retrieves the complete history of the last 10 upgrades that were performed
  /// on the domain.
  ///
  /// May throw [BaseException].
  /// May throw [DisabledOperationException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  Future<GetUpgradeHistoryResponse> getUpgradeHistory({
    required String domainName,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      0,
      100,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/2015-01-01/es/upgradeDomain/${Uri.encodeComponent(domainName)}/history',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return GetUpgradeHistoryResponse.fromJson(response);
  }

  /// Retrieves the latest status of the last upgrade or upgrade eligibility
  /// check that was performed on the domain.
  ///
  /// May throw [BaseException].
  /// May throw [DisabledOperationException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  Future<GetUpgradeStatusResponse> getUpgradeStatus({
    required String domainName,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/2015-01-01/es/upgradeDomain/${Uri.encodeComponent(domainName)}/status',
      exceptionFnMap: _exceptionFns,
    );
    return GetUpgradeStatusResponse.fromJson(response);
  }

  /// Returns the name of all Elasticsearch domains owned by the current user's
  /// account.
  ///
  /// May throw [BaseException].
  /// May throw [ValidationException].
  ///
  /// Parameter [engineType] :
  /// Optional parameter to filter the output by domain engine type. Acceptable
  /// values are 'Elasticsearch' and 'OpenSearch'.
  Future<ListDomainNamesResponse> listDomainNames({
    EngineType? engineType,
  }) async {
    final $query = <String, List<String>>{
      if (engineType != null) 'engineType': [engineType.value],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/2015-01-01/domain',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListDomainNamesResponse.fromJson(response);
  }

  /// Lists all Amazon ES domains associated with the package.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [packageID] :
  /// The package for which to list domains.
  ///
  /// Parameter [maxResults] :
  /// Limits results to a maximum number of domains.
  ///
  /// Parameter [nextToken] :
  /// Used for pagination. Only necessary if a previous API call includes a
  /// non-null NextToken value. If provided, returns results for the next page.
  Future<ListDomainsForPackageResponse> listDomainsForPackage({
    required String packageID,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      0,
      100,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/2015-01-01/packages/${Uri.encodeComponent(packageID)}/domains',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListDomainsForPackageResponse.fromJson(response);
  }

  /// List all Elasticsearch instance types that are supported for given
  /// ElasticsearchVersion
  ///
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [elasticsearchVersion] :
  /// Version of Elasticsearch for which list of supported elasticsearch
  /// instance types are needed.
  ///
  /// Parameter [domainName] :
  /// DomainName represents the name of the Domain that we are trying to modify.
  /// This should be present only if we are querying for list of available
  /// Elasticsearch instance types when modifying existing domain.
  ///
  /// Parameter [maxResults] :
  /// Set this value to limit the number of results returned. Value provided
  /// must be greater than 30 else it wont be honored.
  ///
  /// Parameter [nextToken] :
  /// NextToken should be sent in case if earlier API call produced result
  /// containing NextToken. It is used for pagination.
  Future<ListElasticsearchInstanceTypesResponse>
      listElasticsearchInstanceTypes({
    required String elasticsearchVersion,
    String? domainName,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      0,
      100,
    );
    final $query = <String, List<String>>{
      if (domainName != null) 'domainName': [domainName],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/2015-01-01/es/instanceTypes/${Uri.encodeComponent(elasticsearchVersion)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListElasticsearchInstanceTypesResponse.fromJson(response);
  }

  /// List all supported Elasticsearch versions
  ///
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [maxResults] :
  /// Set this value to limit the number of results returned. Value provided
  /// must be greater than 10 else it wont be honored.
  Future<ListElasticsearchVersionsResponse> listElasticsearchVersions({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      0,
      100,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/2015-01-01/es/versions',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListElasticsearchVersionsResponse.fromJson(response);
  }

  /// Lists all packages associated with the Amazon ES domain.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [domainName] :
  /// The name of the domain for which you want to list associated packages.
  ///
  /// Parameter [maxResults] :
  /// Limits results to a maximum number of packages.
  ///
  /// Parameter [nextToken] :
  /// Used for pagination. Only necessary if a previous API call includes a
  /// non-null NextToken value. If provided, returns results for the next page.
  Future<ListPackagesForDomainResponse> listPackagesForDomain({
    required String domainName,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      0,
      100,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/2015-01-01/domain/${Uri.encodeComponent(domainName)}/packages',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListPackagesForDomainResponse.fromJson(response);
  }

  /// Returns all tags for the given Elasticsearch domain.
  ///
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [arn] :
  /// Specify the <code>ARN</code> for the Elasticsearch domain to which the
  /// tags are attached that you want to view.
  Future<ListTagsResponse> listTags({
    required String arn,
  }) async {
    final $query = <String, List<String>>{
      'arn': [arn],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/2015-01-01/tags',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListTagsResponse.fromJson(response);
  }

  /// Retrieves information about each principal that is allowed to access a
  /// given Amazon OpenSearch Service domain through the use of an interface VPC
  /// endpoint.
  ///
  /// May throw [BaseException].
  /// May throw [DisabledOperationException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [domainName] :
  /// The name of the OpenSearch Service domain to retrieve access information
  /// for.
  ///
  /// Parameter [nextToken] :
  /// Provides an identifier to allow retrieval of paginated results.
  Future<ListVpcEndpointAccessResponse> listVpcEndpointAccess({
    required String domainName,
    String? nextToken,
  }) async {
    final $query = <String, List<String>>{
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/2015-01-01/es/domain/${Uri.encodeComponent(domainName)}/listVpcEndpointAccess',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListVpcEndpointAccessResponse.fromJson(response);
  }

  /// Retrieves all Amazon OpenSearch Service-managed VPC endpoints in the
  /// current account and Region.
  ///
  /// May throw [BaseException].
  /// May throw [DisabledOperationException].
  /// May throw [InternalException].
  ///
  /// Parameter [nextToken] :
  /// Identifier to allow retrieval of paginated results.
  Future<ListVpcEndpointsResponse> listVpcEndpoints({
    String? nextToken,
  }) async {
    final $query = <String, List<String>>{
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/2015-01-01/es/vpcEndpoints',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListVpcEndpointsResponse.fromJson(response);
  }

  /// Retrieves all Amazon OpenSearch Service-managed VPC endpoints associated
  /// with a particular domain.
  ///
  /// May throw [BaseException].
  /// May throw [DisabledOperationException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [domainName] :
  /// Name of the ElasticSearch domain whose VPC endpoints are to be listed.
  ///
  /// Parameter [nextToken] :
  /// Provides an identifier to allow retrieval of paginated results.
  Future<ListVpcEndpointsForDomainResponse> listVpcEndpointsForDomain({
    required String domainName,
    String? nextToken,
  }) async {
    final $query = <String, List<String>>{
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/2015-01-01/es/domain/${Uri.encodeComponent(domainName)}/vpcEndpoints',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListVpcEndpointsForDomainResponse.fromJson(response);
  }

  /// Allows you to purchase reserved Elasticsearch instances.
  ///
  /// May throw [DisabledOperationException].
  /// May throw [InternalException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [reservationName] :
  /// A customer-specified identifier to track this reservation.
  ///
  /// Parameter [reservedElasticsearchInstanceOfferingId] :
  /// The ID of the reserved Elasticsearch instance offering to purchase.
  ///
  /// Parameter [instanceCount] :
  /// The number of Elasticsearch instances to reserve.
  Future<PurchaseReservedElasticsearchInstanceOfferingResponse>
      purchaseReservedElasticsearchInstanceOffering({
    required String reservationName,
    required String reservedElasticsearchInstanceOfferingId,
    int? instanceCount,
  }) async {
    _s.validateNumRange(
      'instanceCount',
      instanceCount,
      1,
      1152921504606846976,
    );
    final $payload = <String, dynamic>{
      'ReservationName': reservationName,
      'ReservedElasticsearchInstanceOfferingId':
          reservedElasticsearchInstanceOfferingId,
      if (instanceCount != null) 'InstanceCount': instanceCount,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/2015-01-01/es/purchaseReservedInstanceOffering',
      exceptionFnMap: _exceptionFns,
    );
    return PurchaseReservedElasticsearchInstanceOfferingResponse.fromJson(
        response);
  }

  /// Allows the destination domain owner to reject an inbound cross-cluster
  /// search connection request.
  ///
  /// May throw [DisabledOperationException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [crossClusterSearchConnectionId] :
  /// The id of the inbound connection that you want to reject.
  Future<RejectInboundCrossClusterSearchConnectionResponse>
      rejectInboundCrossClusterSearchConnection({
    required String crossClusterSearchConnectionId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'PUT',
      requestUri:
          '/2015-01-01/es/ccs/inboundConnection/${Uri.encodeComponent(crossClusterSearchConnectionId)}/reject',
      exceptionFnMap: _exceptionFns,
    );
    return RejectInboundCrossClusterSearchConnectionResponse.fromJson(response);
  }

  /// Removes the specified set of tags from the specified Elasticsearch domain.
  ///
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [ValidationException].
  ///
  /// Parameter [arn] :
  /// Specifies the <code>ARN</code> for the Elasticsearch domain from which you
  /// want to delete the specified tags.
  ///
  /// Parameter [tagKeys] :
  /// Specifies the <code>TagKey</code> list which you want to remove from the
  /// Elasticsearch domain.
  Future<void> removeTags({
    required String arn,
    required List<String> tagKeys,
  }) async {
    final $payload = <String, dynamic>{
      'ARN': arn,
      'TagKeys': tagKeys,
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/2015-01-01/tags-removal',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Revokes access to an Amazon OpenSearch Service domain that was provided
  /// through an interface VPC endpoint.
  ///
  /// May throw [BaseException].
  /// May throw [DisabledOperationException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [account] :
  /// The account ID to revoke access from.
  ///
  /// Parameter [domainName] :
  /// The name of the OpenSearch Service domain.
  Future<void> revokeVpcEndpointAccess({
    required String account,
    required String domainName,
  }) async {
    final $payload = <String, dynamic>{
      'Account': account,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/2015-01-01/es/domain/${Uri.encodeComponent(domainName)}/revokeVpcEndpointAccess',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Schedules a service software update for an Amazon ES domain.
  ///
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [domainName] :
  /// The name of the domain that you want to update to the latest service
  /// software.
  Future<StartElasticsearchServiceSoftwareUpdateResponse>
      startElasticsearchServiceSoftwareUpdate({
    required String domainName,
  }) async {
    final $payload = <String, dynamic>{
      'DomainName': domainName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/2015-01-01/es/serviceSoftwareUpdate/start',
      exceptionFnMap: _exceptionFns,
    );
    return StartElasticsearchServiceSoftwareUpdateResponse.fromJson(response);
  }

  /// Modifies the cluster configuration of the specified Elasticsearch domain,
  /// setting as setting the instance type and the number of instances.
  ///
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [InvalidTypeException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [domainName] :
  /// The name of the Elasticsearch domain that you are updating.
  ///
  /// Parameter [accessPolicies] :
  /// IAM access policy as a JSON-formatted string.
  ///
  /// Parameter [advancedOptions] :
  /// Modifies the advanced option to allow references to indices in an HTTP
  /// request body. Must be <code>false</code> when configuring access to
  /// individual sub-resources. By default, the value is <code>true</code>. See
  /// <a
  /// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomain-configure-advanced-options"
  /// target="_blank">Configuration Advanced Options</a> for more information.
  ///
  /// Parameter [advancedSecurityOptions] :
  /// Specifies advanced security options.
  ///
  /// Parameter [autoTuneOptions] :
  /// Specifies Auto-Tune options.
  ///
  /// Parameter [automatedSnapshotPauseOptions] :
  /// Specifies the automated snapshot pause options for the domain.
  /// <important>
  /// Suspending snapshots reduces data protection. You cannot restore your
  /// domain to points in time when snapshots are suspended. Use this feature
  /// only for short-term operational needs such as migrations or maintenance
  /// windows.
  /// </important>
  /// Maximum suspension duration: 3 days.
  ///
  /// Parameter [cognitoOptions] :
  /// Options to specify the Cognito user and identity pools for Kibana
  /// authentication. For more information, see <a
  /// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-cognito-auth.html"
  /// target="_blank">Amazon Cognito Authentication for Kibana</a>.
  ///
  /// Parameter [deploymentStrategyOptions] :
  /// Specifies the deployment strategy options.
  ///
  /// Parameter [domainEndpointOptions] :
  /// Options to specify configuration that will be applied to the domain
  /// endpoint.
  ///
  /// Parameter [dryRun] :
  /// This flag, when set to True, specifies whether the
  /// <code>UpdateElasticsearchDomain</code> request should return the results
  /// of validation checks without actually applying the change. This flag, when
  /// set to True, specifies the deployment mechanism through which the update
  /// shall be applied on the domain. This will not actually perform the Update.
  ///
  /// Parameter [eBSOptions] :
  /// Specify the type and size of the EBS volume that you want to use.
  ///
  /// Parameter [elasticsearchClusterConfig] :
  /// The type and number of instances to instantiate for the domain cluster.
  ///
  /// Parameter [encryptionAtRestOptions] :
  /// Specifies the Encryption At Rest Options.
  ///
  /// Parameter [engineMode] :
  /// The engine mode for the domain. For valid values and requirements, see
  /// <code>DomainEngineMode</code>.
  ///
  /// Parameter [logPublishingOptions] :
  /// Map of <code>LogType</code> and <code>LogPublishingOption</code>, each
  /// containing options to publish a given type of Elasticsearch log.
  ///
  /// Parameter [nodeToNodeEncryptionOptions] :
  /// Specifies the NodeToNodeEncryptionOptions.
  ///
  /// Parameter [snapshotOptions] :
  /// Option to set the time, in UTC format, for the daily automated snapshot.
  /// Default value is <code>0</code> hours.
  ///
  /// Parameter [useCase] :
  /// The primary use case for the domain. For valid values, see
  /// <code>DomainUseCase</code>.
  ///
  /// Parameter [vPCOptions] :
  /// Options to specify the subnets and security groups for VPC endpoint. For
  /// more information, see <a
  /// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-vpc.html#es-creating-vpc"
  /// target="_blank">Creating a VPC</a> in <i>VPC Endpoints for Amazon
  /// Elasticsearch Service Domains</i>
  Future<UpdateElasticsearchDomainConfigResponse>
      updateElasticsearchDomainConfig({
    required String domainName,
    String? accessPolicies,
    Map<String, String>? advancedOptions,
    AdvancedSecurityOptionsInput? advancedSecurityOptions,
    AutoTuneOptions? autoTuneOptions,
    AutomatedSnapshotPauseRequestOptions? automatedSnapshotPauseOptions,
    CognitoOptions? cognitoOptions,
    DeploymentStrategyOptions? deploymentStrategyOptions,
    DomainEndpointOptions? domainEndpointOptions,
    bool? dryRun,
    EBSOptions? eBSOptions,
    ElasticsearchClusterConfig? elasticsearchClusterConfig,
    EncryptionAtRestOptions? encryptionAtRestOptions,
    DomainEngineMode? engineMode,
    Map<LogType, LogPublishingOption>? logPublishingOptions,
    NodeToNodeEncryptionOptions? nodeToNodeEncryptionOptions,
    SnapshotOptions? snapshotOptions,
    DomainUseCase? useCase,
    VPCOptions? vPCOptions,
  }) async {
    final $payload = <String, dynamic>{
      if (accessPolicies != null) 'AccessPolicies': accessPolicies,
      if (advancedOptions != null) 'AdvancedOptions': advancedOptions,
      if (advancedSecurityOptions != null)
        'AdvancedSecurityOptions': advancedSecurityOptions,
      if (autoTuneOptions != null) 'AutoTuneOptions': autoTuneOptions,
      if (automatedSnapshotPauseOptions != null)
        'AutomatedSnapshotPauseOptions': automatedSnapshotPauseOptions,
      if (cognitoOptions != null) 'CognitoOptions': cognitoOptions,
      if (deploymentStrategyOptions != null)
        'DeploymentStrategyOptions': deploymentStrategyOptions,
      if (domainEndpointOptions != null)
        'DomainEndpointOptions': domainEndpointOptions,
      if (dryRun != null) 'DryRun': dryRun,
      if (eBSOptions != null) 'EBSOptions': eBSOptions,
      if (elasticsearchClusterConfig != null)
        'ElasticsearchClusterConfig': elasticsearchClusterConfig,
      if (encryptionAtRestOptions != null)
        'EncryptionAtRestOptions': encryptionAtRestOptions,
      if (engineMode != null) 'EngineMode': engineMode.value,
      if (logPublishingOptions != null)
        'LogPublishingOptions':
            logPublishingOptions.map((k, e) => MapEntry(k.value, e)),
      if (nodeToNodeEncryptionOptions != null)
        'NodeToNodeEncryptionOptions': nodeToNodeEncryptionOptions,
      if (snapshotOptions != null) 'SnapshotOptions': snapshotOptions,
      if (useCase != null) 'UseCase': useCase.value,
      if (vPCOptions != null) 'VPCOptions': vPCOptions,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/2015-01-01/es/domain/${Uri.encodeComponent(domainName)}/config',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateElasticsearchDomainConfigResponse.fromJson(response);
  }

  /// Updates a package for use with Amazon ES domains.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BaseException].
  /// May throw [InternalException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [packageID] :
  /// Unique identifier for the package.
  ///
  /// Parameter [commitMessage] :
  /// An info message for the new version which will be shown as part of
  /// <code>GetPackageVersionHistoryResponse</code>.
  ///
  /// Parameter [packageDescription] :
  /// New description of the package.
  Future<UpdatePackageResponse> updatePackage({
    required String packageID,
    required PackageSource packageSource,
    String? commitMessage,
    String? packageDescription,
  }) async {
    final $payload = <String, dynamic>{
      'PackageID': packageID,
      'PackageSource': packageSource,
      if (commitMessage != null) 'CommitMessage': commitMessage,
      if (packageDescription != null) 'PackageDescription': packageDescription,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/2015-01-01/packages/update',
      exceptionFnMap: _exceptionFns,
    );
    return UpdatePackageResponse.fromJson(response);
  }

  /// Modifies an Amazon OpenSearch Service-managed interface VPC endpoint.
  ///
  /// May throw [BaseException].
  /// May throw [ConflictException].
  /// May throw [DisabledOperationException].
  /// May throw [InternalException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [vpcEndpointId] :
  /// Unique identifier of the VPC endpoint to be updated.
  ///
  /// Parameter [vpcOptions] :
  /// The security groups and/or subnets to add, remove, or modify.
  Future<UpdateVpcEndpointResponse> updateVpcEndpoint({
    required String vpcEndpointId,
    required VPCOptions vpcOptions,
  }) async {
    final $payload = <String, dynamic>{
      'VpcEndpointId': vpcEndpointId,
      'VpcOptions': vpcOptions,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/2015-01-01/es/vpcEndpoints/update',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateVpcEndpointResponse.fromJson(response);
  }

  /// Allows you to either upgrade your domain or perform an Upgrade eligibility
  /// check to a compatible Elasticsearch version.
  ///
  /// May throw [BaseException].
  /// May throw [DisabledOperationException].
  /// May throw [InternalException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [targetVersion] :
  /// The version of Elasticsearch that you intend to upgrade the domain to.
  ///
  /// Parameter [performCheckOnly] :
  /// This flag, when set to True, indicates that an Upgrade Eligibility Check
  /// needs to be performed. This will not actually perform the Upgrade.
  Future<UpgradeElasticsearchDomainResponse> upgradeElasticsearchDomain({
    required String domainName,
    required String targetVersion,
    bool? performCheckOnly,
  }) async {
    final $payload = <String, dynamic>{
      'DomainName': domainName,
      'TargetVersion': targetVersion,
      if (performCheckOnly != null) 'PerformCheckOnly': performCheckOnly,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/2015-01-01/es/upgradeDomain',
      exceptionFnMap: _exceptionFns,
    );
    return UpgradeElasticsearchDomainResponse.fromJson(response);
  }
}

/// The result of a
/// <code><a>AcceptInboundCrossClusterSearchConnection</a></code> operation.
/// Contains details of accepted inbound connection.
///
/// @nodoc
class AcceptInboundCrossClusterSearchConnectionResponse {
  /// Specifies the <code><a>InboundCrossClusterSearchConnection</a></code> of
  /// accepted inbound connection.
  final InboundCrossClusterSearchConnection? crossClusterSearchConnection;

  AcceptInboundCrossClusterSearchConnectionResponse({
    this.crossClusterSearchConnection,
  });

  factory AcceptInboundCrossClusterSearchConnectionResponse.fromJson(
      Map<String, dynamic> json) {
    return AcceptInboundCrossClusterSearchConnectionResponse(
      crossClusterSearchConnection: json['CrossClusterSearchConnection'] != null
          ? InboundCrossClusterSearchConnection.fromJson(
              json['CrossClusterSearchConnection'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final crossClusterSearchConnection = this.crossClusterSearchConnection;
    return {
      if (crossClusterSearchConnection != null)
        'CrossClusterSearchConnection': crossClusterSearchConnection,
    };
  }
}

/// Container for response returned by <code> <a>AssociatePackage</a> </code>
/// operation.
///
/// @nodoc
class AssociatePackageResponse {
  /// <code>DomainPackageDetails</code>
  final DomainPackageDetails? domainPackageDetails;

  AssociatePackageResponse({
    this.domainPackageDetails,
  });

  factory AssociatePackageResponse.fromJson(Map<String, dynamic> json) {
    return AssociatePackageResponse(
      domainPackageDetails: json['DomainPackageDetails'] != null
          ? DomainPackageDetails.fromJson(
              json['DomainPackageDetails'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final domainPackageDetails = this.domainPackageDetails;
    return {
      if (domainPackageDetails != null)
        'DomainPackageDetails': domainPackageDetails,
    };
  }
}

/// Container for response parameters to the
/// <code><a>AuthorizeVpcEndpointAccess</a></code> operation. Contains the
/// account ID and the type of the account being authorized to access the VPC
/// endpoint.
///
/// @nodoc
class AuthorizeVpcEndpointAccessResponse {
  /// Information about the account or service that was provided access to the
  /// domain.
  final AuthorizedPrincipal authorizedPrincipal;

  AuthorizeVpcEndpointAccessResponse({
    required this.authorizedPrincipal,
  });

  factory AuthorizeVpcEndpointAccessResponse.fromJson(
      Map<String, dynamic> json) {
    return AuthorizeVpcEndpointAccessResponse(
      authorizedPrincipal: AuthorizedPrincipal.fromJson(
          (json['AuthorizedPrincipal'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final authorizedPrincipal = this.authorizedPrincipal;
    return {
      'AuthorizedPrincipal': authorizedPrincipal,
    };
  }
}

/// Contains the details of the cancelled domain config change.
///
/// @nodoc
class CancelDomainConfigChangeResponse {
  /// The unique identifiers of the changes that were cancelled.
  final List<String>? cancelledChangeIds;

  /// The domain change properties that were cancelled.
  final List<CancelledChangeProperty>? cancelledChangeProperties;

  /// Whether or not the request was a dry run. If <b>True</b>, the changes were
  /// not actually cancelled.
  final bool? dryRun;

  CancelDomainConfigChangeResponse({
    this.cancelledChangeIds,
    this.cancelledChangeProperties,
    this.dryRun,
  });

  factory CancelDomainConfigChangeResponse.fromJson(Map<String, dynamic> json) {
    return CancelDomainConfigChangeResponse(
      cancelledChangeIds: (json['CancelledChangeIds'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      cancelledChangeProperties: (json['CancelledChangeProperties'] as List?)
          ?.nonNulls
          .map((e) =>
              CancelledChangeProperty.fromJson(e as Map<String, dynamic>))
          .toList(),
      dryRun: json['DryRun'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final cancelledChangeIds = this.cancelledChangeIds;
    final cancelledChangeProperties = this.cancelledChangeProperties;
    final dryRun = this.dryRun;
    return {
      if (cancelledChangeIds != null) 'CancelledChangeIds': cancelledChangeIds,
      if (cancelledChangeProperties != null)
        'CancelledChangeProperties': cancelledChangeProperties,
      if (dryRun != null) 'DryRun': dryRun,
    };
  }
}

/// The result of a <code>CancelElasticsearchServiceSoftwareUpdate</code>
/// operation. Contains the status of the update.
///
/// @nodoc
class CancelElasticsearchServiceSoftwareUpdateResponse {
  /// The current status of the Elasticsearch service software update.
  final ServiceSoftwareOptions? serviceSoftwareOptions;

  CancelElasticsearchServiceSoftwareUpdateResponse({
    this.serviceSoftwareOptions,
  });

  factory CancelElasticsearchServiceSoftwareUpdateResponse.fromJson(
      Map<String, dynamic> json) {
    return CancelElasticsearchServiceSoftwareUpdateResponse(
      serviceSoftwareOptions: json['ServiceSoftwareOptions'] != null
          ? ServiceSoftwareOptions.fromJson(
              json['ServiceSoftwareOptions'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final serviceSoftwareOptions = this.serviceSoftwareOptions;
    return {
      if (serviceSoftwareOptions != null)
        'ServiceSoftwareOptions': serviceSoftwareOptions,
    };
  }
}

/// The result of a <code>CreateElasticsearchDomain</code> operation. Contains
/// the status of the newly created Elasticsearch domain.
///
/// @nodoc
class CreateElasticsearchDomainResponse {
  /// The status of the newly created Elasticsearch domain.
  final ElasticsearchDomainStatus? domainStatus;

  CreateElasticsearchDomainResponse({
    this.domainStatus,
  });

  factory CreateElasticsearchDomainResponse.fromJson(
      Map<String, dynamic> json) {
    return CreateElasticsearchDomainResponse(
      domainStatus: json['DomainStatus'] != null
          ? ElasticsearchDomainStatus.fromJson(
              json['DomainStatus'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final domainStatus = this.domainStatus;
    return {
      if (domainStatus != null) 'DomainStatus': domainStatus,
    };
  }
}

/// The result of a
/// <code><a>CreateOutboundCrossClusterSearchConnection</a></code> request.
/// Contains the details of the newly created cross-cluster search connection.
///
/// @nodoc
class CreateOutboundCrossClusterSearchConnectionResponse {
  /// Specifies the connection alias provided during the create connection
  /// request.
  final String? connectionAlias;

  /// Specifies the <code><a>OutboundCrossClusterSearchConnectionStatus</a></code>
  /// for the newly created connection.
  final OutboundCrossClusterSearchConnectionStatus? connectionStatus;

  /// Unique id for the created outbound connection, which is used for subsequent
  /// operations on connection.
  final String? crossClusterSearchConnectionId;

  /// Specifies the <code><a>DomainInformation</a></code> for the destination
  /// Elasticsearch domain.
  final DomainInformation? destinationDomainInfo;

  /// Specifies the <code><a>DomainInformation</a></code> for the source
  /// Elasticsearch domain.
  final DomainInformation? sourceDomainInfo;

  CreateOutboundCrossClusterSearchConnectionResponse({
    this.connectionAlias,
    this.connectionStatus,
    this.crossClusterSearchConnectionId,
    this.destinationDomainInfo,
    this.sourceDomainInfo,
  });

  factory CreateOutboundCrossClusterSearchConnectionResponse.fromJson(
      Map<String, dynamic> json) {
    return CreateOutboundCrossClusterSearchConnectionResponse(
      connectionAlias: json['ConnectionAlias'] as String?,
      connectionStatus: json['ConnectionStatus'] != null
          ? OutboundCrossClusterSearchConnectionStatus.fromJson(
              json['ConnectionStatus'] as Map<String, dynamic>)
          : null,
      crossClusterSearchConnectionId:
          json['CrossClusterSearchConnectionId'] as String?,
      destinationDomainInfo: json['DestinationDomainInfo'] != null
          ? DomainInformation.fromJson(
              json['DestinationDomainInfo'] as Map<String, dynamic>)
          : null,
      sourceDomainInfo: json['SourceDomainInfo'] != null
          ? DomainInformation.fromJson(
              json['SourceDomainInfo'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final connectionAlias = this.connectionAlias;
    final connectionStatus = this.connectionStatus;
    final crossClusterSearchConnectionId = this.crossClusterSearchConnectionId;
    final destinationDomainInfo = this.destinationDomainInfo;
    final sourceDomainInfo = this.sourceDomainInfo;
    return {
      if (connectionAlias != null) 'ConnectionAlias': connectionAlias,
      if (connectionStatus != null) 'ConnectionStatus': connectionStatus,
      if (crossClusterSearchConnectionId != null)
        'CrossClusterSearchConnectionId': crossClusterSearchConnectionId,
      if (destinationDomainInfo != null)
        'DestinationDomainInfo': destinationDomainInfo,
      if (sourceDomainInfo != null) 'SourceDomainInfo': sourceDomainInfo,
    };
  }
}

/// Container for response returned by <code> <a>CreatePackage</a> </code>
/// operation.
///
/// @nodoc
class CreatePackageResponse {
  /// Information about the package <code>PackageDetails</code>.
  final PackageDetails? packageDetails;

  CreatePackageResponse({
    this.packageDetails,
  });

  factory CreatePackageResponse.fromJson(Map<String, dynamic> json) {
    return CreatePackageResponse(
      packageDetails: json['PackageDetails'] != null
          ? PackageDetails.fromJson(
              json['PackageDetails'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final packageDetails = this.packageDetails;
    return {
      if (packageDetails != null) 'PackageDetails': packageDetails,
    };
  }
}

/// Container for response parameters to the
/// <code><a>CreateVpcEndpoint</a></code> operation. Contains the configuration
/// and status of the VPC Endpoint being created.
///
/// @nodoc
class CreateVpcEndpointResponse {
  /// Information about the newly created VPC endpoint.
  final VpcEndpoint vpcEndpoint;

  CreateVpcEndpointResponse({
    required this.vpcEndpoint,
  });

  factory CreateVpcEndpointResponse.fromJson(Map<String, dynamic> json) {
    return CreateVpcEndpointResponse(
      vpcEndpoint: VpcEndpoint.fromJson(
          (json['VpcEndpoint'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final vpcEndpoint = this.vpcEndpoint;
    return {
      'VpcEndpoint': vpcEndpoint,
    };
  }
}

/// The result of a <code>DeleteElasticsearchDomain</code> request. Contains the
/// status of the pending deletion, or no status if the domain and all of its
/// resources have been deleted.
///
/// @nodoc
class DeleteElasticsearchDomainResponse {
  /// The status of the Elasticsearch domain being deleted.
  final ElasticsearchDomainStatus? domainStatus;

  DeleteElasticsearchDomainResponse({
    this.domainStatus,
  });

  factory DeleteElasticsearchDomainResponse.fromJson(
      Map<String, dynamic> json) {
    return DeleteElasticsearchDomainResponse(
      domainStatus: json['DomainStatus'] != null
          ? ElasticsearchDomainStatus.fromJson(
              json['DomainStatus'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final domainStatus = this.domainStatus;
    return {
      if (domainStatus != null) 'DomainStatus': domainStatus,
    };
  }
}

/// The result of a
/// <code><a>DeleteInboundCrossClusterSearchConnection</a></code> operation.
/// Contains details of deleted inbound connection.
///
/// @nodoc
class DeleteInboundCrossClusterSearchConnectionResponse {
  /// Specifies the <code><a>InboundCrossClusterSearchConnection</a></code> of
  /// deleted inbound connection.
  final InboundCrossClusterSearchConnection? crossClusterSearchConnection;

  DeleteInboundCrossClusterSearchConnectionResponse({
    this.crossClusterSearchConnection,
  });

  factory DeleteInboundCrossClusterSearchConnectionResponse.fromJson(
      Map<String, dynamic> json) {
    return DeleteInboundCrossClusterSearchConnectionResponse(
      crossClusterSearchConnection: json['CrossClusterSearchConnection'] != null
          ? InboundCrossClusterSearchConnection.fromJson(
              json['CrossClusterSearchConnection'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final crossClusterSearchConnection = this.crossClusterSearchConnection;
    return {
      if (crossClusterSearchConnection != null)
        'CrossClusterSearchConnection': crossClusterSearchConnection,
    };
  }
}

/// The result of a
/// <code><a>DeleteOutboundCrossClusterSearchConnection</a></code> operation.
/// Contains details of deleted outbound connection.
///
/// @nodoc
class DeleteOutboundCrossClusterSearchConnectionResponse {
  /// Specifies the <code><a>OutboundCrossClusterSearchConnection</a></code> of
  /// deleted outbound connection.
  final OutboundCrossClusterSearchConnection? crossClusterSearchConnection;

  DeleteOutboundCrossClusterSearchConnectionResponse({
    this.crossClusterSearchConnection,
  });

  factory DeleteOutboundCrossClusterSearchConnectionResponse.fromJson(
      Map<String, dynamic> json) {
    return DeleteOutboundCrossClusterSearchConnectionResponse(
      crossClusterSearchConnection: json['CrossClusterSearchConnection'] != null
          ? OutboundCrossClusterSearchConnection.fromJson(
              json['CrossClusterSearchConnection'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final crossClusterSearchConnection = this.crossClusterSearchConnection;
    return {
      if (crossClusterSearchConnection != null)
        'CrossClusterSearchConnection': crossClusterSearchConnection,
    };
  }
}

/// Container for response parameters to <code> <a>DeletePackage</a> </code>
/// operation.
///
/// @nodoc
class DeletePackageResponse {
  /// <code>PackageDetails</code>
  final PackageDetails? packageDetails;

  DeletePackageResponse({
    this.packageDetails,
  });

  factory DeletePackageResponse.fromJson(Map<String, dynamic> json) {
    return DeletePackageResponse(
      packageDetails: json['PackageDetails'] != null
          ? PackageDetails.fromJson(
              json['PackageDetails'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final packageDetails = this.packageDetails;
    return {
      if (packageDetails != null) 'PackageDetails': packageDetails,
    };
  }
}

/// Container for response parameters to the
/// <code><a>DeleteVpcEndpoint</a></code> operation. Contains the summarized
/// detail of the VPC Endpoint being deleted.
///
/// @nodoc
class DeleteVpcEndpointResponse {
  /// Information about the deleted endpoint, including its current status
  /// (<code>DELETING</code> or <code>DELETE_FAILED</code>).
  final VpcEndpointSummary vpcEndpointSummary;

  DeleteVpcEndpointResponse({
    required this.vpcEndpointSummary,
  });

  factory DeleteVpcEndpointResponse.fromJson(Map<String, dynamic> json) {
    return DeleteVpcEndpointResponse(
      vpcEndpointSummary: VpcEndpointSummary.fromJson(
          (json['VpcEndpointSummary'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final vpcEndpointSummary = this.vpcEndpointSummary;
    return {
      'VpcEndpointSummary': vpcEndpointSummary,
    };
  }
}

/// The result of <code>DescribeDomainAutoTunes</code> request. See the <a
/// href="https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html"
/// target="_blank">Developer Guide</a> for more information.
///
/// @nodoc
class DescribeDomainAutoTunesResponse {
  /// Specifies the list of setting adjustments that Auto-Tune has made to the
  /// domain. See the <a
  /// href="https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html"
  /// target="_blank">Developer Guide</a> for more information.
  final List<AutoTune>? autoTunes;

  /// Specifies an identifier to allow retrieval of paginated results.
  final String? nextToken;

  DescribeDomainAutoTunesResponse({
    this.autoTunes,
    this.nextToken,
  });

  factory DescribeDomainAutoTunesResponse.fromJson(Map<String, dynamic> json) {
    return DescribeDomainAutoTunesResponse(
      autoTunes: (json['AutoTunes'] as List?)
          ?.nonNulls
          .map((e) => AutoTune.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final autoTunes = this.autoTunes;
    final nextToken = this.nextToken;
    return {
      if (autoTunes != null) 'AutoTunes': autoTunes,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// The result of a <code>DescribeDomainChangeProgress</code> request. Contains
/// the progress information of the requested domain change.
///
/// @nodoc
class DescribeDomainChangeProgressResponse {
  /// Progress information for the configuration change that is requested in the
  /// <code>DescribeDomainChangeProgress</code> request.
  final ChangeProgressStatusDetails? changeProgressStatus;

  DescribeDomainChangeProgressResponse({
    this.changeProgressStatus,
  });

  factory DescribeDomainChangeProgressResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeDomainChangeProgressResponse(
      changeProgressStatus: json['ChangeProgressStatus'] != null
          ? ChangeProgressStatusDetails.fromJson(
              json['ChangeProgressStatus'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final changeProgressStatus = this.changeProgressStatus;
    return {
      if (changeProgressStatus != null)
        'ChangeProgressStatus': changeProgressStatus,
    };
  }
}

/// The result of a <code>DescribeElasticsearchDomain</code> request. Contains
/// the status of the domain specified in the request.
///
/// @nodoc
class DescribeElasticsearchDomainResponse {
  /// The current status of the Elasticsearch domain.
  final ElasticsearchDomainStatus domainStatus;

  DescribeElasticsearchDomainResponse({
    required this.domainStatus,
  });

  factory DescribeElasticsearchDomainResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeElasticsearchDomainResponse(
      domainStatus: ElasticsearchDomainStatus.fromJson(
          (json['DomainStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final domainStatus = this.domainStatus;
    return {
      'DomainStatus': domainStatus,
    };
  }
}

/// The result of a <code>DescribeElasticsearchDomainConfig</code> request.
/// Contains the configuration information of the requested domain.
///
/// @nodoc
class DescribeElasticsearchDomainConfigResponse {
  /// The configuration information of the domain requested in the
  /// <code>DescribeElasticsearchDomainConfig</code> request.
  final ElasticsearchDomainConfig domainConfig;

  DescribeElasticsearchDomainConfigResponse({
    required this.domainConfig,
  });

  factory DescribeElasticsearchDomainConfigResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeElasticsearchDomainConfigResponse(
      domainConfig: ElasticsearchDomainConfig.fromJson(
          (json['DomainConfig'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final domainConfig = this.domainConfig;
    return {
      'DomainConfig': domainConfig,
    };
  }
}

/// The result of a <code>DescribeElasticsearchDomains</code> request. Contains
/// the status of the specified domains or all domains owned by the account.
///
/// @nodoc
class DescribeElasticsearchDomainsResponse {
  /// The status of the domains requested in the
  /// <code>DescribeElasticsearchDomains</code> request.
  final List<ElasticsearchDomainStatus> domainStatusList;

  DescribeElasticsearchDomainsResponse({
    required this.domainStatusList,
  });

  factory DescribeElasticsearchDomainsResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeElasticsearchDomainsResponse(
      domainStatusList: ((json['DomainStatusList'] as List?) ?? const [])
          .nonNulls
          .map((e) =>
              ElasticsearchDomainStatus.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final domainStatusList = this.domainStatusList;
    return {
      'DomainStatusList': domainStatusList,
    };
  }
}

/// Container for the parameters received from <code>
/// <a>DescribeElasticsearchInstanceTypeLimits</a> </code> operation.
///
/// @nodoc
class DescribeElasticsearchInstanceTypeLimitsResponse {
  final Map<String, Limits>? limitsByRole;

  DescribeElasticsearchInstanceTypeLimitsResponse({
    this.limitsByRole,
  });

  factory DescribeElasticsearchInstanceTypeLimitsResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeElasticsearchInstanceTypeLimitsResponse(
      limitsByRole: (json['LimitsByRole'] as Map<String, dynamic>?)?.map(
          (k, e) => MapEntry(k, Limits.fromJson(e as Map<String, dynamic>))),
    );
  }

  Map<String, dynamic> toJson() {
    final limitsByRole = this.limitsByRole;
    return {
      if (limitsByRole != null) 'LimitsByRole': limitsByRole,
    };
  }
}

/// The result of a
/// <code><a>DescribeInboundCrossClusterSearchConnections</a></code> request.
/// Contains the list of connections matching the filter criteria.
///
/// @nodoc
class DescribeInboundCrossClusterSearchConnectionsResponse {
  /// Consists of list of <code><a>InboundCrossClusterSearchConnection</a></code>
  /// matching the specified filter criteria.
  final List<InboundCrossClusterSearchConnection>?
      crossClusterSearchConnections;

  /// If more results are available and NextToken is present, make the next
  /// request to the same API with the received NextToken to paginate the
  /// remaining results.
  final String? nextToken;

  DescribeInboundCrossClusterSearchConnectionsResponse({
    this.crossClusterSearchConnections,
    this.nextToken,
  });

  factory DescribeInboundCrossClusterSearchConnectionsResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeInboundCrossClusterSearchConnectionsResponse(
      crossClusterSearchConnections:
          (json['CrossClusterSearchConnections'] as List?)
              ?.nonNulls
              .map((e) => InboundCrossClusterSearchConnection.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final crossClusterSearchConnections = this.crossClusterSearchConnections;
    final nextToken = this.nextToken;
    return {
      if (crossClusterSearchConnections != null)
        'CrossClusterSearchConnections': crossClusterSearchConnections,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// The result of a
/// <code><a>DescribeOutboundCrossClusterSearchConnections</a></code> request.
/// Contains the list of connections matching the filter criteria.
///
/// @nodoc
class DescribeOutboundCrossClusterSearchConnectionsResponse {
  /// Consists of list of <code><a>OutboundCrossClusterSearchConnection</a></code>
  /// matching the specified filter criteria.
  final List<OutboundCrossClusterSearchConnection>?
      crossClusterSearchConnections;

  /// If more results are available and NextToken is present, make the next
  /// request to the same API with the received NextToken to paginate the
  /// remaining results.
  final String? nextToken;

  DescribeOutboundCrossClusterSearchConnectionsResponse({
    this.crossClusterSearchConnections,
    this.nextToken,
  });

  factory DescribeOutboundCrossClusterSearchConnectionsResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeOutboundCrossClusterSearchConnectionsResponse(
      crossClusterSearchConnections:
          (json['CrossClusterSearchConnections'] as List?)
              ?.nonNulls
              .map((e) => OutboundCrossClusterSearchConnection.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final crossClusterSearchConnections = this.crossClusterSearchConnections;
    final nextToken = this.nextToken;
    return {
      if (crossClusterSearchConnections != null)
        'CrossClusterSearchConnections': crossClusterSearchConnections,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// Container for response returned by <code> <a>DescribePackages</a> </code>
/// operation.
///
/// @nodoc
class DescribePackagesResponse {
  final String? nextToken;

  /// List of <code>PackageDetails</code> objects.
  final List<PackageDetails>? packageDetailsList;

  DescribePackagesResponse({
    this.nextToken,
    this.packageDetailsList,
  });

  factory DescribePackagesResponse.fromJson(Map<String, dynamic> json) {
    return DescribePackagesResponse(
      nextToken: json['NextToken'] as String?,
      packageDetailsList: (json['PackageDetailsList'] as List?)
          ?.nonNulls
          .map((e) => PackageDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final packageDetailsList = this.packageDetailsList;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (packageDetailsList != null) 'PackageDetailsList': packageDetailsList,
    };
  }
}

/// Container for results from
/// <code>DescribeReservedElasticsearchInstanceOfferings</code>
///
/// @nodoc
class DescribeReservedElasticsearchInstanceOfferingsResponse {
  /// Provides an identifier to allow retrieval of paginated results.
  final String? nextToken;

  /// List of reserved Elasticsearch instance offerings
  final List<ReservedElasticsearchInstanceOffering>?
      reservedElasticsearchInstanceOfferings;

  DescribeReservedElasticsearchInstanceOfferingsResponse({
    this.nextToken,
    this.reservedElasticsearchInstanceOfferings,
  });

  factory DescribeReservedElasticsearchInstanceOfferingsResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeReservedElasticsearchInstanceOfferingsResponse(
      nextToken: json['NextToken'] as String?,
      reservedElasticsearchInstanceOfferings:
          (json['ReservedElasticsearchInstanceOfferings'] as List?)
              ?.nonNulls
              .map((e) => ReservedElasticsearchInstanceOffering.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final reservedElasticsearchInstanceOfferings =
        this.reservedElasticsearchInstanceOfferings;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (reservedElasticsearchInstanceOfferings != null)
        'ReservedElasticsearchInstanceOfferings':
            reservedElasticsearchInstanceOfferings,
    };
  }
}

/// Container for results from
/// <code>DescribeReservedElasticsearchInstances</code>
///
/// @nodoc
class DescribeReservedElasticsearchInstancesResponse {
  /// Provides an identifier to allow retrieval of paginated results.
  final String? nextToken;

  /// List of reserved Elasticsearch instances.
  final List<ReservedElasticsearchInstance>? reservedElasticsearchInstances;

  DescribeReservedElasticsearchInstancesResponse({
    this.nextToken,
    this.reservedElasticsearchInstances,
  });

  factory DescribeReservedElasticsearchInstancesResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeReservedElasticsearchInstancesResponse(
      nextToken: json['NextToken'] as String?,
      reservedElasticsearchInstances: (json['ReservedElasticsearchInstances']
              as List?)
          ?.nonNulls
          .map((e) =>
              ReservedElasticsearchInstance.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final reservedElasticsearchInstances = this.reservedElasticsearchInstances;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (reservedElasticsearchInstances != null)
        'ReservedElasticsearchInstances': reservedElasticsearchInstances,
    };
  }
}

/// Container for response parameters to the
/// <code><a>DescribeVpcEndpoints</a></code> operation. Returns a list
/// containing configuration details and status of the VPC Endpoints as well as
/// a list containing error responses of the endpoints that could not be
/// described
///
/// @nodoc
class DescribeVpcEndpointsResponse {
  /// Any errors associated with the request.
  final List<VpcEndpointError> vpcEndpointErrors;

  /// Information about each requested VPC endpoint.
  final List<VpcEndpoint> vpcEndpoints;

  DescribeVpcEndpointsResponse({
    required this.vpcEndpointErrors,
    required this.vpcEndpoints,
  });

  factory DescribeVpcEndpointsResponse.fromJson(Map<String, dynamic> json) {
    return DescribeVpcEndpointsResponse(
      vpcEndpointErrors: ((json['VpcEndpointErrors'] as List?) ?? const [])
          .nonNulls
          .map((e) => VpcEndpointError.fromJson(e as Map<String, dynamic>))
          .toList(),
      vpcEndpoints: ((json['VpcEndpoints'] as List?) ?? const [])
          .nonNulls
          .map((e) => VpcEndpoint.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final vpcEndpointErrors = this.vpcEndpointErrors;
    final vpcEndpoints = this.vpcEndpoints;
    return {
      'VpcEndpointErrors': vpcEndpointErrors,
      'VpcEndpoints': vpcEndpoints,
    };
  }
}

/// Container for response returned by <code> <a>DissociatePackage</a> </code>
/// operation.
///
/// @nodoc
class DissociatePackageResponse {
  /// <code>DomainPackageDetails</code>
  final DomainPackageDetails? domainPackageDetails;

  DissociatePackageResponse({
    this.domainPackageDetails,
  });

  factory DissociatePackageResponse.fromJson(Map<String, dynamic> json) {
    return DissociatePackageResponse(
      domainPackageDetails: json['DomainPackageDetails'] != null
          ? DomainPackageDetails.fromJson(
              json['DomainPackageDetails'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final domainPackageDetails = this.domainPackageDetails;
    return {
      if (domainPackageDetails != null)
        'DomainPackageDetails': domainPackageDetails,
    };
  }
}

/// Container for response returned by <code>
/// <a>GetCompatibleElasticsearchVersions</a> </code> operation.
///
/// @nodoc
class GetCompatibleElasticsearchVersionsResponse {
  /// A map of compatible Elasticsearch versions returned as part of the <code>
  /// <a>GetCompatibleElasticsearchVersions</a> </code> operation.
  final List<CompatibleVersionsMap>? compatibleElasticsearchVersions;

  GetCompatibleElasticsearchVersionsResponse({
    this.compatibleElasticsearchVersions,
  });

  factory GetCompatibleElasticsearchVersionsResponse.fromJson(
      Map<String, dynamic> json) {
    return GetCompatibleElasticsearchVersionsResponse(
      compatibleElasticsearchVersions: (json['CompatibleElasticsearchVersions']
              as List?)
          ?.nonNulls
          .map((e) => CompatibleVersionsMap.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final compatibleElasticsearchVersions =
        this.compatibleElasticsearchVersions;
    return {
      if (compatibleElasticsearchVersions != null)
        'CompatibleElasticsearchVersions': compatibleElasticsearchVersions,
    };
  }
}

/// Container for response returned by <code> <a>GetPackageVersionHistory</a>
/// </code> operation.
///
/// @nodoc
class GetPackageVersionHistoryResponse {
  final String? nextToken;
  final String? packageID;

  /// List of <code>PackageVersionHistory</code> objects.
  final List<PackageVersionHistory>? packageVersionHistoryList;

  GetPackageVersionHistoryResponse({
    this.nextToken,
    this.packageID,
    this.packageVersionHistoryList,
  });

  factory GetPackageVersionHistoryResponse.fromJson(Map<String, dynamic> json) {
    return GetPackageVersionHistoryResponse(
      nextToken: json['NextToken'] as String?,
      packageID: json['PackageID'] as String?,
      packageVersionHistoryList: (json['PackageVersionHistoryList'] as List?)
          ?.nonNulls
          .map((e) => PackageVersionHistory.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final packageID = this.packageID;
    final packageVersionHistoryList = this.packageVersionHistoryList;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (packageID != null) 'PackageID': packageID,
      if (packageVersionHistoryList != null)
        'PackageVersionHistoryList': packageVersionHistoryList,
    };
  }
}

/// Container for response returned by <code> <a>GetUpgradeHistory</a> </code>
/// operation.
///
/// @nodoc
class GetUpgradeHistoryResponse {
  /// Pagination token that needs to be supplied to the next call to get the next
  /// page of results
  final String? nextToken;

  /// A list of <code> <a>UpgradeHistory</a> </code> objects corresponding to each
  /// Upgrade or Upgrade Eligibility Check performed on a domain returned as part
  /// of <code> <a>GetUpgradeHistoryResponse</a> </code> object.
  final List<UpgradeHistory>? upgradeHistories;

  GetUpgradeHistoryResponse({
    this.nextToken,
    this.upgradeHistories,
  });

  factory GetUpgradeHistoryResponse.fromJson(Map<String, dynamic> json) {
    return GetUpgradeHistoryResponse(
      nextToken: json['NextToken'] as String?,
      upgradeHistories: (json['UpgradeHistories'] as List?)
          ?.nonNulls
          .map((e) => UpgradeHistory.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final upgradeHistories = this.upgradeHistories;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (upgradeHistories != null) 'UpgradeHistories': upgradeHistories,
    };
  }
}

/// Container for response returned by <code> <a>GetUpgradeStatus</a> </code>
/// operation.
///
/// @nodoc
class GetUpgradeStatusResponse {
  /// One of 4 statuses that a step can go through returned as part of the <code>
  /// <a>GetUpgradeStatusResponse</a> </code> object. The status can take one of
  /// the following values:
  /// <ul>
  /// <li>In Progress</li>
  /// <li>Succeeded</li>
  /// <li>Succeeded with Issues</li>
  /// <li>Failed</li>
  /// </ul>
  final UpgradeStatus? stepStatus;

  /// A string that describes the update briefly
  final String? upgradeName;

  /// Represents one of 3 steps that an Upgrade or Upgrade Eligibility Check does
  /// through:
  /// <ul>
  /// <li>PreUpgradeCheck</li>
  /// <li>Snapshot</li>
  /// <li>Upgrade</li>
  /// </ul>
  final UpgradeStep? upgradeStep;

  GetUpgradeStatusResponse({
    this.stepStatus,
    this.upgradeName,
    this.upgradeStep,
  });

  factory GetUpgradeStatusResponse.fromJson(Map<String, dynamic> json) {
    return GetUpgradeStatusResponse(
      stepStatus:
          (json['StepStatus'] as String?)?.let(UpgradeStatus.fromString),
      upgradeName: json['UpgradeName'] as String?,
      upgradeStep:
          (json['UpgradeStep'] as String?)?.let(UpgradeStep.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final stepStatus = this.stepStatus;
    final upgradeName = this.upgradeName;
    final upgradeStep = this.upgradeStep;
    return {
      if (stepStatus != null) 'StepStatus': stepStatus.value,
      if (upgradeName != null) 'UpgradeName': upgradeName,
      if (upgradeStep != null) 'UpgradeStep': upgradeStep.value,
    };
  }
}

/// The result of a <code>ListDomainNames</code> operation. Contains the names
/// of all domains owned by this account and their respective engine types.
///
/// @nodoc
class ListDomainNamesResponse {
  /// List of domain names and respective engine types.
  final List<DomainInfo>? domainNames;

  ListDomainNamesResponse({
    this.domainNames,
  });

  factory ListDomainNamesResponse.fromJson(Map<String, dynamic> json) {
    return ListDomainNamesResponse(
      domainNames: (json['DomainNames'] as List?)
          ?.nonNulls
          .map((e) => DomainInfo.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final domainNames = this.domainNames;
    return {
      if (domainNames != null) 'DomainNames': domainNames,
    };
  }
}

/// Container for response parameters to <code> <a>ListDomainsForPackage</a>
/// </code> operation.
///
/// @nodoc
class ListDomainsForPackageResponse {
  /// List of <code>DomainPackageDetails</code> objects.
  final List<DomainPackageDetails>? domainPackageDetailsList;
  final String? nextToken;

  ListDomainsForPackageResponse({
    this.domainPackageDetailsList,
    this.nextToken,
  });

  factory ListDomainsForPackageResponse.fromJson(Map<String, dynamic> json) {
    return ListDomainsForPackageResponse(
      domainPackageDetailsList: (json['DomainPackageDetailsList'] as List?)
          ?.nonNulls
          .map((e) => DomainPackageDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final domainPackageDetailsList = this.domainPackageDetailsList;
    final nextToken = this.nextToken;
    return {
      if (domainPackageDetailsList != null)
        'DomainPackageDetailsList': domainPackageDetailsList,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// Container for the parameters returned by <code>
/// <a>ListElasticsearchInstanceTypes</a> </code> operation.
///
/// @nodoc
class ListElasticsearchInstanceTypesResponse {
  /// List of instance types supported by Amazon Elasticsearch service for given
  /// <code> <a>ElasticsearchVersion</a> </code>
  final List<ESPartitionInstanceType>? elasticsearchInstanceTypes;

  /// In case if there are more results available NextToken would be present, make
  /// further request to the same API with received NextToken to paginate
  /// remaining results.
  final String? nextToken;

  ListElasticsearchInstanceTypesResponse({
    this.elasticsearchInstanceTypes,
    this.nextToken,
  });

  factory ListElasticsearchInstanceTypesResponse.fromJson(
      Map<String, dynamic> json) {
    return ListElasticsearchInstanceTypesResponse(
      elasticsearchInstanceTypes: (json['ElasticsearchInstanceTypes'] as List?)
          ?.nonNulls
          .map((e) => ESPartitionInstanceType.fromString((e as String)))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final elasticsearchInstanceTypes = this.elasticsearchInstanceTypes;
    final nextToken = this.nextToken;
    return {
      if (elasticsearchInstanceTypes != null)
        'ElasticsearchInstanceTypes':
            elasticsearchInstanceTypes.map((e) => e.value).toList(),
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// Container for the parameters for response received from <code>
/// <a>ListElasticsearchVersions</a> </code> operation.
///
/// @nodoc
class ListElasticsearchVersionsResponse {
  final List<String>? elasticsearchVersions;
  final String? nextToken;

  ListElasticsearchVersionsResponse({
    this.elasticsearchVersions,
    this.nextToken,
  });

  factory ListElasticsearchVersionsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListElasticsearchVersionsResponse(
      elasticsearchVersions: (json['ElasticsearchVersions'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final elasticsearchVersions = this.elasticsearchVersions;
    final nextToken = this.nextToken;
    return {
      if (elasticsearchVersions != null)
        'ElasticsearchVersions': elasticsearchVersions,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// Container for response parameters to <code> <a>ListPackagesForDomain</a>
/// </code> operation.
///
/// @nodoc
class ListPackagesForDomainResponse {
  /// List of <code>DomainPackageDetails</code> objects.
  final List<DomainPackageDetails>? domainPackageDetailsList;

  /// Pagination token that needs to be supplied to the next call to get the next
  /// page of results.
  final String? nextToken;

  ListPackagesForDomainResponse({
    this.domainPackageDetailsList,
    this.nextToken,
  });

  factory ListPackagesForDomainResponse.fromJson(Map<String, dynamic> json) {
    return ListPackagesForDomainResponse(
      domainPackageDetailsList: (json['DomainPackageDetailsList'] as List?)
          ?.nonNulls
          .map((e) => DomainPackageDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final domainPackageDetailsList = this.domainPackageDetailsList;
    final nextToken = this.nextToken;
    return {
      if (domainPackageDetailsList != null)
        'DomainPackageDetailsList': domainPackageDetailsList,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// The result of a <code>ListTags</code> operation. Contains tags for all
/// requested Elasticsearch domains.
///
/// @nodoc
class ListTagsResponse {
  /// List of <code>Tag</code> for the requested Elasticsearch domain.
  final List<Tag>? tagList;

  ListTagsResponse({
    this.tagList,
  });

  factory ListTagsResponse.fromJson(Map<String, dynamic> json) {
    return ListTagsResponse(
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

/// Container for response parameters to the
/// <code><a>ListVpcEndpointAccess</a></code> operation. Returns a list of
/// accounts id and account type authorized to manage VPC endpoints.
///
/// @nodoc
class ListVpcEndpointAccessResponse {
  /// List of <code>AuthorizedPrincipal</code> describing the details of the
  /// permissions to manage VPC endpoints against the specified domain.
  final List<AuthorizedPrincipal> authorizedPrincipalList;

  /// Provides an identifier to allow retrieval of paginated results.
  final String nextToken;

  ListVpcEndpointAccessResponse({
    required this.authorizedPrincipalList,
    required this.nextToken,
  });

  factory ListVpcEndpointAccessResponse.fromJson(Map<String, dynamic> json) {
    return ListVpcEndpointAccessResponse(
      authorizedPrincipalList: ((json['AuthorizedPrincipalList'] as List?) ??
              const [])
          .nonNulls
          .map((e) => AuthorizedPrincipal.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: (json['NextToken'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final authorizedPrincipalList = this.authorizedPrincipalList;
    final nextToken = this.nextToken;
    return {
      'AuthorizedPrincipalList': authorizedPrincipalList,
      'NextToken': nextToken,
    };
  }
}

/// Container for response parameters to the
/// <code><a>ListVpcEndpoints</a></code> operation. Returns a list containing
/// summarized details of the VPC endpoints.
///
/// @nodoc
class ListVpcEndpointsResponse {
  /// Provides an identifier to allow retrieval of paginated results.
  final String nextToken;

  /// Information about each endpoint.
  final List<VpcEndpointSummary> vpcEndpointSummaryList;

  ListVpcEndpointsResponse({
    required this.nextToken,
    required this.vpcEndpointSummaryList,
  });

  factory ListVpcEndpointsResponse.fromJson(Map<String, dynamic> json) {
    return ListVpcEndpointsResponse(
      nextToken: (json['NextToken'] as String?) ?? '',
      vpcEndpointSummaryList: ((json['VpcEndpointSummaryList'] as List?) ??
              const [])
          .nonNulls
          .map((e) => VpcEndpointSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final vpcEndpointSummaryList = this.vpcEndpointSummaryList;
    return {
      'NextToken': nextToken,
      'VpcEndpointSummaryList': vpcEndpointSummaryList,
    };
  }
}

/// Container for response parameters to the
/// <code><a>ListVpcEndpointsForDomain</a></code> operation. Returns a list
/// containing summarized details of the VPC endpoints.
///
/// @nodoc
class ListVpcEndpointsForDomainResponse {
  /// Information about each endpoint associated with the domain.
  final String nextToken;

  /// Provides list of <code>VpcEndpointSummary</code> summarizing details of the
  /// VPC endpoints.
  final List<VpcEndpointSummary> vpcEndpointSummaryList;

  ListVpcEndpointsForDomainResponse({
    required this.nextToken,
    required this.vpcEndpointSummaryList,
  });

  factory ListVpcEndpointsForDomainResponse.fromJson(
      Map<String, dynamic> json) {
    return ListVpcEndpointsForDomainResponse(
      nextToken: (json['NextToken'] as String?) ?? '',
      vpcEndpointSummaryList: ((json['VpcEndpointSummaryList'] as List?) ??
              const [])
          .nonNulls
          .map((e) => VpcEndpointSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final vpcEndpointSummaryList = this.vpcEndpointSummaryList;
    return {
      'NextToken': nextToken,
      'VpcEndpointSummaryList': vpcEndpointSummaryList,
    };
  }
}

/// Represents the output of a
/// <code>PurchaseReservedElasticsearchInstanceOffering</code> operation.
///
/// @nodoc
class PurchaseReservedElasticsearchInstanceOfferingResponse {
  /// The customer-specified identifier used to track this reservation.
  final String? reservationName;

  /// Details of the reserved Elasticsearch instance which was purchased.
  final String? reservedElasticsearchInstanceId;

  PurchaseReservedElasticsearchInstanceOfferingResponse({
    this.reservationName,
    this.reservedElasticsearchInstanceId,
  });

  factory PurchaseReservedElasticsearchInstanceOfferingResponse.fromJson(
      Map<String, dynamic> json) {
    return PurchaseReservedElasticsearchInstanceOfferingResponse(
      reservationName: json['ReservationName'] as String?,
      reservedElasticsearchInstanceId:
          json['ReservedElasticsearchInstanceId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final reservationName = this.reservationName;
    final reservedElasticsearchInstanceId =
        this.reservedElasticsearchInstanceId;
    return {
      if (reservationName != null) 'ReservationName': reservationName,
      if (reservedElasticsearchInstanceId != null)
        'ReservedElasticsearchInstanceId': reservedElasticsearchInstanceId,
    };
  }
}

/// The result of a
/// <code><a>RejectInboundCrossClusterSearchConnection</a></code> operation.
/// Contains details of rejected inbound connection.
///
/// @nodoc
class RejectInboundCrossClusterSearchConnectionResponse {
  /// Specifies the <code><a>InboundCrossClusterSearchConnection</a></code> of
  /// rejected inbound connection.
  final InboundCrossClusterSearchConnection? crossClusterSearchConnection;

  RejectInboundCrossClusterSearchConnectionResponse({
    this.crossClusterSearchConnection,
  });

  factory RejectInboundCrossClusterSearchConnectionResponse.fromJson(
      Map<String, dynamic> json) {
    return RejectInboundCrossClusterSearchConnectionResponse(
      crossClusterSearchConnection: json['CrossClusterSearchConnection'] != null
          ? InboundCrossClusterSearchConnection.fromJson(
              json['CrossClusterSearchConnection'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final crossClusterSearchConnection = this.crossClusterSearchConnection;
    return {
      if (crossClusterSearchConnection != null)
        'CrossClusterSearchConnection': crossClusterSearchConnection,
    };
  }
}

/// Container for response parameters to the
/// <code><a>RevokeVpcEndpointAccess</a></code> operation. The response body for
/// this operation is empty.
///
/// @nodoc
class RevokeVpcEndpointAccessResponse {
  RevokeVpcEndpointAccessResponse();

  factory RevokeVpcEndpointAccessResponse.fromJson(Map<String, dynamic> _) {
    return RevokeVpcEndpointAccessResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// The result of a <code>StartElasticsearchServiceSoftwareUpdate</code>
/// operation. Contains the status of the update.
///
/// @nodoc
class StartElasticsearchServiceSoftwareUpdateResponse {
  /// The current status of the Elasticsearch service software update.
  final ServiceSoftwareOptions? serviceSoftwareOptions;

  StartElasticsearchServiceSoftwareUpdateResponse({
    this.serviceSoftwareOptions,
  });

  factory StartElasticsearchServiceSoftwareUpdateResponse.fromJson(
      Map<String, dynamic> json) {
    return StartElasticsearchServiceSoftwareUpdateResponse(
      serviceSoftwareOptions: json['ServiceSoftwareOptions'] != null
          ? ServiceSoftwareOptions.fromJson(
              json['ServiceSoftwareOptions'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final serviceSoftwareOptions = this.serviceSoftwareOptions;
    return {
      if (serviceSoftwareOptions != null)
        'ServiceSoftwareOptions': serviceSoftwareOptions,
    };
  }
}

/// The result of an <code>UpdateElasticsearchDomain</code> request. Contains
/// the status of the Elasticsearch domain being updated.
///
/// @nodoc
class UpdateElasticsearchDomainConfigResponse {
  /// The status of the updated Elasticsearch domain.
  final ElasticsearchDomainConfig domainConfig;

  /// Contains result of DryRun.
  final DryRunResults? dryRunResults;

  UpdateElasticsearchDomainConfigResponse({
    required this.domainConfig,
    this.dryRunResults,
  });

  factory UpdateElasticsearchDomainConfigResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdateElasticsearchDomainConfigResponse(
      domainConfig: ElasticsearchDomainConfig.fromJson(
          (json['DomainConfig'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      dryRunResults: json['DryRunResults'] != null
          ? DryRunResults.fromJson(
              json['DryRunResults'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final domainConfig = this.domainConfig;
    final dryRunResults = this.dryRunResults;
    return {
      'DomainConfig': domainConfig,
      if (dryRunResults != null) 'DryRunResults': dryRunResults,
    };
  }
}

/// Container for response returned by <code> <a>UpdatePackage</a> </code>
/// operation.
///
/// @nodoc
class UpdatePackageResponse {
  /// Information about the package <code>PackageDetails</code>.
  final PackageDetails? packageDetails;

  UpdatePackageResponse({
    this.packageDetails,
  });

  factory UpdatePackageResponse.fromJson(Map<String, dynamic> json) {
    return UpdatePackageResponse(
      packageDetails: json['PackageDetails'] != null
          ? PackageDetails.fromJson(
              json['PackageDetails'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final packageDetails = this.packageDetails;
    return {
      if (packageDetails != null) 'PackageDetails': packageDetails,
    };
  }
}

/// Contains the configuration and status of the VPC endpoint being updated.
///
/// @nodoc
class UpdateVpcEndpointResponse {
  /// The endpoint to be updated.
  final VpcEndpoint vpcEndpoint;

  UpdateVpcEndpointResponse({
    required this.vpcEndpoint,
  });

  factory UpdateVpcEndpointResponse.fromJson(Map<String, dynamic> json) {
    return UpdateVpcEndpointResponse(
      vpcEndpoint: VpcEndpoint.fromJson(
          (json['VpcEndpoint'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final vpcEndpoint = this.vpcEndpoint;
    return {
      'VpcEndpoint': vpcEndpoint,
    };
  }
}

/// Container for response returned by <code> <a>UpgradeElasticsearchDomain</a>
/// </code> operation.
///
/// @nodoc
class UpgradeElasticsearchDomainResponse {
  final ChangeProgressDetails? changeProgressDetails;
  final String? domainName;

  /// This flag, when set to True, indicates that an Upgrade Eligibility Check
  /// needs to be performed. This will not actually perform the Upgrade.
  final bool? performCheckOnly;

  /// The version of Elasticsearch that you intend to upgrade the domain to.
  final String? targetVersion;

  UpgradeElasticsearchDomainResponse({
    this.changeProgressDetails,
    this.domainName,
    this.performCheckOnly,
    this.targetVersion,
  });

  factory UpgradeElasticsearchDomainResponse.fromJson(
      Map<String, dynamic> json) {
    return UpgradeElasticsearchDomainResponse(
      changeProgressDetails: json['ChangeProgressDetails'] != null
          ? ChangeProgressDetails.fromJson(
              json['ChangeProgressDetails'] as Map<String, dynamic>)
          : null,
      domainName: json['DomainName'] as String?,
      performCheckOnly: json['PerformCheckOnly'] as bool?,
      targetVersion: json['TargetVersion'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final changeProgressDetails = this.changeProgressDetails;
    final domainName = this.domainName;
    final performCheckOnly = this.performCheckOnly;
    final targetVersion = this.targetVersion;
    return {
      if (changeProgressDetails != null)
        'ChangeProgressDetails': changeProgressDetails,
      if (domainName != null) 'DomainName': domainName,
      if (performCheckOnly != null) 'PerformCheckOnly': performCheckOnly,
      if (targetVersion != null) 'TargetVersion': targetVersion,
    };
  }
}

/// Specifies change details of the domain configuration change.
///
/// @nodoc
class ChangeProgressDetails {
  /// The unique change identifier associated with a specific domain configuration
  /// change.
  final String? changeId;

  /// The current status of the configuration change.
  final ConfigChangeStatus? configChangeStatus;

  /// The IAM principal who initiated the configuration change.
  final InitiatedBy? initiatedBy;

  /// The last time that the configuration change was updated.
  final DateTime? lastUpdatedTime;

  /// Contains an optional message associated with the domain configuration
  /// change.
  final String? message;

  /// The time that the configuration change was initiated, in Universal
  /// Coordinated Time (UTC).
  final DateTime? startTime;

  ChangeProgressDetails({
    this.changeId,
    this.configChangeStatus,
    this.initiatedBy,
    this.lastUpdatedTime,
    this.message,
    this.startTime,
  });

  factory ChangeProgressDetails.fromJson(Map<String, dynamic> json) {
    return ChangeProgressDetails(
      changeId: json['ChangeId'] as String?,
      configChangeStatus: (json['ConfigChangeStatus'] as String?)
          ?.let(ConfigChangeStatus.fromString),
      initiatedBy:
          (json['InitiatedBy'] as String?)?.let(InitiatedBy.fromString),
      lastUpdatedTime: timeStampFromJson(json['LastUpdatedTime']),
      message: json['Message'] as String?,
      startTime: timeStampFromJson(json['StartTime']),
    );
  }

  Map<String, dynamic> toJson() {
    final changeId = this.changeId;
    final configChangeStatus = this.configChangeStatus;
    final initiatedBy = this.initiatedBy;
    final lastUpdatedTime = this.lastUpdatedTime;
    final message = this.message;
    final startTime = this.startTime;
    return {
      if (changeId != null) 'ChangeId': changeId,
      if (configChangeStatus != null)
        'ConfigChangeStatus': configChangeStatus.value,
      if (initiatedBy != null) 'InitiatedBy': initiatedBy.value,
      if (lastUpdatedTime != null)
        'LastUpdatedTime': unixTimestampToJson(lastUpdatedTime),
      if (message != null) 'Message': message,
      if (startTime != null) 'StartTime': unixTimestampToJson(startTime),
    };
  }
}

/// @nodoc
class ConfigChangeStatus {
  static const pending = ConfigChangeStatus._('Pending');
  static const initializing = ConfigChangeStatus._('Initializing');
  static const validating = ConfigChangeStatus._('Validating');
  static const validationFailed = ConfigChangeStatus._('ValidationFailed');
  static const applyingChanges = ConfigChangeStatus._('ApplyingChanges');
  static const completed = ConfigChangeStatus._('Completed');
  static const pendingUserInput = ConfigChangeStatus._('PendingUserInput');
  static const cancelled = ConfigChangeStatus._('Cancelled');

  final String value;

  const ConfigChangeStatus._(this.value);

  static const values = [
    pending,
    initializing,
    validating,
    validationFailed,
    applyingChanges,
    completed,
    pendingUserInput,
    cancelled
  ];

  static ConfigChangeStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ConfigChangeStatus._(value));

  @override
  bool operator ==(other) =>
      other is ConfigChangeStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class InitiatedBy {
  static const customer = InitiatedBy._('CUSTOMER');
  static const service = InitiatedBy._('SERVICE');

  final String value;

  const InitiatedBy._(this.value);

  static const values = [customer, service];

  static InitiatedBy fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => InitiatedBy._(value));

  @override
  bool operator ==(other) => other is InitiatedBy && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The connection endpoint for connecting to an Amazon OpenSearch Service
/// domain through a proxy.
///
/// @nodoc
class VpcEndpoint {
  /// The Amazon Resource Name (ARN) of the domain associated with the endpoint.
  final String? domainArn;

  /// The connection endpoint ID for connecting to the domain.
  final String? endpoint;

  /// The current status of the endpoint.
  final VpcEndpointStatus? status;

  /// The unique identifier of the endpoint.
  final String? vpcEndpointId;

  /// The creator of the endpoint.
  final String? vpcEndpointOwner;

  /// Options to specify the subnets and security groups for an Amazon OpenSearch
  /// Service VPC endpoint.
  final VPCDerivedInfo? vpcOptions;

  VpcEndpoint({
    this.domainArn,
    this.endpoint,
    this.status,
    this.vpcEndpointId,
    this.vpcEndpointOwner,
    this.vpcOptions,
  });

  factory VpcEndpoint.fromJson(Map<String, dynamic> json) {
    return VpcEndpoint(
      domainArn: json['DomainArn'] as String?,
      endpoint: json['Endpoint'] as String?,
      status: (json['Status'] as String?)?.let(VpcEndpointStatus.fromString),
      vpcEndpointId: json['VpcEndpointId'] as String?,
      vpcEndpointOwner: json['VpcEndpointOwner'] as String?,
      vpcOptions: json['VpcOptions'] != null
          ? VPCDerivedInfo.fromJson(json['VpcOptions'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final domainArn = this.domainArn;
    final endpoint = this.endpoint;
    final status = this.status;
    final vpcEndpointId = this.vpcEndpointId;
    final vpcEndpointOwner = this.vpcEndpointOwner;
    final vpcOptions = this.vpcOptions;
    return {
      if (domainArn != null) 'DomainArn': domainArn,
      if (endpoint != null) 'Endpoint': endpoint,
      if (status != null) 'Status': status.value,
      if (vpcEndpointId != null) 'VpcEndpointId': vpcEndpointId,
      if (vpcEndpointOwner != null) 'VpcEndpointOwner': vpcEndpointOwner,
      if (vpcOptions != null) 'VpcOptions': vpcOptions,
    };
  }
}

/// Options to specify the subnets and security groups for VPC endpoint. For
/// more information, see <a
/// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-vpc.html"
/// target="_blank"> VPC Endpoints for Amazon Elasticsearch Service Domains</a>.
///
/// @nodoc
class VPCDerivedInfo {
  /// The availability zones for the Elasticsearch domain. Exists only if the
  /// domain was created with VPCOptions.
  final List<String>? availabilityZones;

  /// Specifies the security groups for VPC endpoint.
  final List<String>? securityGroupIds;

  /// Specifies the subnets for VPC endpoint.
  final List<String>? subnetIds;

  /// The VPC Id for the Elasticsearch domain. Exists only if the domain was
  /// created with VPCOptions.
  final String? vPCId;

  VPCDerivedInfo({
    this.availabilityZones,
    this.securityGroupIds,
    this.subnetIds,
    this.vPCId,
  });

  factory VPCDerivedInfo.fromJson(Map<String, dynamic> json) {
    return VPCDerivedInfo(
      availabilityZones: (json['AvailabilityZones'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      securityGroupIds: (json['SecurityGroupIds'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      subnetIds: (json['SubnetIds'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      vPCId: json['VPCId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final availabilityZones = this.availabilityZones;
    final securityGroupIds = this.securityGroupIds;
    final subnetIds = this.subnetIds;
    final vPCId = this.vPCId;
    return {
      if (availabilityZones != null) 'AvailabilityZones': availabilityZones,
      if (securityGroupIds != null) 'SecurityGroupIds': securityGroupIds,
      if (subnetIds != null) 'SubnetIds': subnetIds,
      if (vPCId != null) 'VPCId': vPCId,
    };
  }
}

/// Specifies the current status of the VPC endpoint:
/// <ul>
/// <li>CREATING: Indicates that the VPC endpoint is currently being
/// created.</li>
/// <li>CREATE_FAILED: Indicates that the VPC endpoint creation failed.</li>
/// <li>ACTIVE: Indicates that the VPC endpoint is currently active.</li>
/// <li>UPDATING: Indicates that the VPC endpoint is currently being
/// updated.</li>
/// <li>UPDATE_FAILED: Indicates that the VPC endpoint update failed.</li>
/// <li>DELETING: Indicates that the VPC endpoint is currently being
/// deleted.</li>
/// <li>DELETE_FAILED: Indicates that the VPC endpoint deletion failed.</li>
/// </ul>
///
/// @nodoc
class VpcEndpointStatus {
  static const creating = VpcEndpointStatus._('CREATING');
  static const createFailed = VpcEndpointStatus._('CREATE_FAILED');
  static const active = VpcEndpointStatus._('ACTIVE');
  static const updating = VpcEndpointStatus._('UPDATING');
  static const updateFailed = VpcEndpointStatus._('UPDATE_FAILED');
  static const deleting = VpcEndpointStatus._('DELETING');
  static const deleteFailed = VpcEndpointStatus._('DELETE_FAILED');

  final String value;

  const VpcEndpointStatus._(this.value);

  static const values = [
    creating,
    createFailed,
    active,
    updating,
    updateFailed,
    deleting,
    deleteFailed
  ];

  static VpcEndpointStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => VpcEndpointStatus._(value));

  @override
  bool operator ==(other) => other is VpcEndpointStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Options to specify the subnets and security groups for VPC endpoint. For
/// more information, see <a
/// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-vpc.html"
/// target="_blank"> VPC Endpoints for Amazon Elasticsearch Service Domains</a>.
///
/// @nodoc
class VPCOptions {
  /// Specifies the security groups for VPC endpoint.
  final List<String>? securityGroupIds;

  /// Specifies the subnets for VPC endpoint.
  final List<String>? subnetIds;

  VPCOptions({
    this.securityGroupIds,
    this.subnetIds,
  });

  Map<String, dynamic> toJson() {
    final securityGroupIds = this.securityGroupIds;
    final subnetIds = this.subnetIds;
    return {
      if (securityGroupIds != null) 'SecurityGroupIds': securityGroupIds,
      if (subnetIds != null) 'SubnetIds': subnetIds,
    };
  }
}

/// Basic information about a package.
///
/// @nodoc
class PackageDetails {
  final String? availablePackageVersion;

  /// Timestamp which tells creation date of the package.
  final DateTime? createdAt;

  /// Additional information if the package is in an error state. Null otherwise.
  final ErrorDetails? errorDetails;
  final DateTime? lastUpdatedAt;

  /// User-specified description of the package.
  final String? packageDescription;

  /// Internal ID of the package.
  final String? packageID;

  /// User specified name of the package.
  final String? packageName;

  /// Current state of the package. Values are
  /// COPYING/COPY_FAILED/AVAILABLE/DELETING/DELETE_FAILED
  final PackageStatus? packageStatus;

  /// Currently supports only TXT-DICTIONARY.
  final PackageType? packageType;

  PackageDetails({
    this.availablePackageVersion,
    this.createdAt,
    this.errorDetails,
    this.lastUpdatedAt,
    this.packageDescription,
    this.packageID,
    this.packageName,
    this.packageStatus,
    this.packageType,
  });

  factory PackageDetails.fromJson(Map<String, dynamic> json) {
    return PackageDetails(
      availablePackageVersion: json['AvailablePackageVersion'] as String?,
      createdAt: timeStampFromJson(json['CreatedAt']),
      errorDetails: json['ErrorDetails'] != null
          ? ErrorDetails.fromJson(json['ErrorDetails'] as Map<String, dynamic>)
          : null,
      lastUpdatedAt: timeStampFromJson(json['LastUpdatedAt']),
      packageDescription: json['PackageDescription'] as String?,
      packageID: json['PackageID'] as String?,
      packageName: json['PackageName'] as String?,
      packageStatus:
          (json['PackageStatus'] as String?)?.let(PackageStatus.fromString),
      packageType:
          (json['PackageType'] as String?)?.let(PackageType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final availablePackageVersion = this.availablePackageVersion;
    final createdAt = this.createdAt;
    final errorDetails = this.errorDetails;
    final lastUpdatedAt = this.lastUpdatedAt;
    final packageDescription = this.packageDescription;
    final packageID = this.packageID;
    final packageName = this.packageName;
    final packageStatus = this.packageStatus;
    final packageType = this.packageType;
    return {
      if (availablePackageVersion != null)
        'AvailablePackageVersion': availablePackageVersion,
      if (createdAt != null) 'CreatedAt': unixTimestampToJson(createdAt),
      if (errorDetails != null) 'ErrorDetails': errorDetails,
      if (lastUpdatedAt != null)
        'LastUpdatedAt': unixTimestampToJson(lastUpdatedAt),
      if (packageDescription != null) 'PackageDescription': packageDescription,
      if (packageID != null) 'PackageID': packageID,
      if (packageName != null) 'PackageName': packageName,
      if (packageStatus != null) 'PackageStatus': packageStatus.value,
      if (packageType != null) 'PackageType': packageType.value,
    };
  }
}

/// @nodoc
class PackageType {
  static const txtDictionary = PackageType._('TXT-DICTIONARY');

  final String value;

  const PackageType._(this.value);

  static const values = [txtDictionary];

  static PackageType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => PackageType._(value));

  @override
  bool operator ==(other) => other is PackageType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class PackageStatus {
  static const copying = PackageStatus._('COPYING');
  static const copyFailed = PackageStatus._('COPY_FAILED');
  static const validating = PackageStatus._('VALIDATING');
  static const validationFailed = PackageStatus._('VALIDATION_FAILED');
  static const available = PackageStatus._('AVAILABLE');
  static const deleting = PackageStatus._('DELETING');
  static const deleted = PackageStatus._('DELETED');
  static const deleteFailed = PackageStatus._('DELETE_FAILED');

  final String value;

  const PackageStatus._(this.value);

  static const values = [
    copying,
    copyFailed,
    validating,
    validationFailed,
    available,
    deleting,
    deleted,
    deleteFailed
  ];

  static PackageStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PackageStatus._(value));

  @override
  bool operator ==(other) => other is PackageStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ErrorDetails {
  final String? errorMessage;
  final String? errorType;

  ErrorDetails({
    this.errorMessage,
    this.errorType,
  });

  factory ErrorDetails.fromJson(Map<String, dynamic> json) {
    return ErrorDetails(
      errorMessage: json['ErrorMessage'] as String?,
      errorType: json['ErrorType'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final errorMessage = this.errorMessage;
    final errorType = this.errorType;
    return {
      if (errorMessage != null) 'ErrorMessage': errorMessage,
      if (errorType != null) 'ErrorType': errorType,
    };
  }
}

/// The S3 location for importing the package specified as
/// <code>S3BucketName</code> and <code>S3Key</code>
///
/// @nodoc
class PackageSource {
  /// Name of the bucket containing the package.
  final String? s3BucketName;

  /// Key (file name) of the package.
  final String? s3Key;

  PackageSource({
    this.s3BucketName,
    this.s3Key,
  });

  Map<String, dynamic> toJson() {
    final s3BucketName = this.s3BucketName;
    final s3Key = this.s3Key;
    return {
      if (s3BucketName != null) 'S3BucketName': s3BucketName,
      if (s3Key != null) 'S3Key': s3Key,
    };
  }
}

/// The configuration of an Elasticsearch domain.
///
/// @nodoc
class ElasticsearchDomainConfig {
  /// IAM access policy as a JSON-formatted string.
  final AccessPoliciesStatus? accessPolicies;

  /// Specifies the <code>AdvancedOptions</code> for the domain. See <a
  /// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomain-configure-advanced-options"
  /// target="_blank">Configuring Advanced Options</a> for more information.
  final AdvancedOptionsStatus? advancedOptions;

  /// Specifies <code>AdvancedSecurityOptions</code> for the domain.
  final AdvancedSecurityOptionsStatus? advancedSecurityOptions;

  /// Specifies <code>AutoTuneOptions</code> for the domain.
  final AutoTuneOptionsStatus? autoTuneOptions;

  /// Specifies <code>AutomatedSnapshotPauseOptions</code> for the domain.
  final AutomatedSnapshotPauseOptionsStatus? automatedSnapshotPauseOptions;

  /// Specifies change details of the domain configuration change.
  final ChangeProgressDetails? changeProgressDetails;

  /// The <code>CognitoOptions</code> for the specified domain. For more
  /// information, see <a
  /// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-cognito-auth.html"
  /// target="_blank">Amazon Cognito Authentication for Kibana</a>.
  final CognitoOptionsStatus? cognitoOptions;

  /// Specifies <code>DeploymentStrategyOptions</code> for the domain.
  final DeploymentStrategyOptionsStatus? deploymentStrategyOptions;

  /// Specifies the <code>DomainEndpointOptions</code> for the Elasticsearch
  /// domain.
  final DomainEndpointOptionsStatus? domainEndpointOptions;

  /// Specifies the <code>EBSOptions</code> for the Elasticsearch domain.
  final EBSOptionsStatus? eBSOptions;

  /// Specifies the <code>ElasticsearchClusterConfig</code> for the Elasticsearch
  /// domain.
  final ElasticsearchClusterConfigStatus? elasticsearchClusterConfig;

  /// String of format X.Y to specify version for the Elasticsearch domain.
  final ElasticsearchVersionStatus? elasticsearchVersion;

  /// Specifies the <code>EncryptionAtRestOptions</code> for the Elasticsearch
  /// domain.
  final EncryptionAtRestOptionsStatus? encryptionAtRestOptions;

  /// The engine mode configured for the domain.
  final EngineModeStatus? engineMode;

  /// Log publishing options for the given domain.
  final LogPublishingOptionsStatus? logPublishingOptions;

  /// Information about the domain properties that are currently being modified.
  final List<ModifyingProperties>? modifyingProperties;

  /// Specifies the <code>NodeToNodeEncryptionOptions</code> for the Elasticsearch
  /// domain.
  final NodeToNodeEncryptionOptionsStatus? nodeToNodeEncryptionOptions;

  /// Specifies the <code>SnapshotOptions</code> for the Elasticsearch domain.
  final SnapshotOptionsStatus? snapshotOptions;

  /// The use case configured for the domain.
  final UseCaseStatus? useCase;

  /// The <code>VPCOptions</code> for the specified domain. For more information,
  /// see <a
  /// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-vpc.html"
  /// target="_blank">VPC Endpoints for Amazon Elasticsearch Service Domains</a>.
  final VPCDerivedInfoStatus? vPCOptions;

  ElasticsearchDomainConfig({
    this.accessPolicies,
    this.advancedOptions,
    this.advancedSecurityOptions,
    this.autoTuneOptions,
    this.automatedSnapshotPauseOptions,
    this.changeProgressDetails,
    this.cognitoOptions,
    this.deploymentStrategyOptions,
    this.domainEndpointOptions,
    this.eBSOptions,
    this.elasticsearchClusterConfig,
    this.elasticsearchVersion,
    this.encryptionAtRestOptions,
    this.engineMode,
    this.logPublishingOptions,
    this.modifyingProperties,
    this.nodeToNodeEncryptionOptions,
    this.snapshotOptions,
    this.useCase,
    this.vPCOptions,
  });

  factory ElasticsearchDomainConfig.fromJson(Map<String, dynamic> json) {
    return ElasticsearchDomainConfig(
      accessPolicies: json['AccessPolicies'] != null
          ? AccessPoliciesStatus.fromJson(
              json['AccessPolicies'] as Map<String, dynamic>)
          : null,
      advancedOptions: json['AdvancedOptions'] != null
          ? AdvancedOptionsStatus.fromJson(
              json['AdvancedOptions'] as Map<String, dynamic>)
          : null,
      advancedSecurityOptions: json['AdvancedSecurityOptions'] != null
          ? AdvancedSecurityOptionsStatus.fromJson(
              json['AdvancedSecurityOptions'] as Map<String, dynamic>)
          : null,
      autoTuneOptions: json['AutoTuneOptions'] != null
          ? AutoTuneOptionsStatus.fromJson(
              json['AutoTuneOptions'] as Map<String, dynamic>)
          : null,
      automatedSnapshotPauseOptions:
          json['AutomatedSnapshotPauseOptions'] != null
              ? AutomatedSnapshotPauseOptionsStatus.fromJson(
                  json['AutomatedSnapshotPauseOptions'] as Map<String, dynamic>)
              : null,
      changeProgressDetails: json['ChangeProgressDetails'] != null
          ? ChangeProgressDetails.fromJson(
              json['ChangeProgressDetails'] as Map<String, dynamic>)
          : null,
      cognitoOptions: json['CognitoOptions'] != null
          ? CognitoOptionsStatus.fromJson(
              json['CognitoOptions'] as Map<String, dynamic>)
          : null,
      deploymentStrategyOptions: json['DeploymentStrategyOptions'] != null
          ? DeploymentStrategyOptionsStatus.fromJson(
              json['DeploymentStrategyOptions'] as Map<String, dynamic>)
          : null,
      domainEndpointOptions: json['DomainEndpointOptions'] != null
          ? DomainEndpointOptionsStatus.fromJson(
              json['DomainEndpointOptions'] as Map<String, dynamic>)
          : null,
      eBSOptions: json['EBSOptions'] != null
          ? EBSOptionsStatus.fromJson(
              json['EBSOptions'] as Map<String, dynamic>)
          : null,
      elasticsearchClusterConfig: json['ElasticsearchClusterConfig'] != null
          ? ElasticsearchClusterConfigStatus.fromJson(
              json['ElasticsearchClusterConfig'] as Map<String, dynamic>)
          : null,
      elasticsearchVersion: json['ElasticsearchVersion'] != null
          ? ElasticsearchVersionStatus.fromJson(
              json['ElasticsearchVersion'] as Map<String, dynamic>)
          : null,
      encryptionAtRestOptions: json['EncryptionAtRestOptions'] != null
          ? EncryptionAtRestOptionsStatus.fromJson(
              json['EncryptionAtRestOptions'] as Map<String, dynamic>)
          : null,
      engineMode: json['EngineMode'] != null
          ? EngineModeStatus.fromJson(
              json['EngineMode'] as Map<String, dynamic>)
          : null,
      logPublishingOptions: json['LogPublishingOptions'] != null
          ? LogPublishingOptionsStatus.fromJson(
              json['LogPublishingOptions'] as Map<String, dynamic>)
          : null,
      modifyingProperties: (json['ModifyingProperties'] as List?)
          ?.nonNulls
          .map((e) => ModifyingProperties.fromJson(e as Map<String, dynamic>))
          .toList(),
      nodeToNodeEncryptionOptions: json['NodeToNodeEncryptionOptions'] != null
          ? NodeToNodeEncryptionOptionsStatus.fromJson(
              json['NodeToNodeEncryptionOptions'] as Map<String, dynamic>)
          : null,
      snapshotOptions: json['SnapshotOptions'] != null
          ? SnapshotOptionsStatus.fromJson(
              json['SnapshotOptions'] as Map<String, dynamic>)
          : null,
      useCase: json['UseCase'] != null
          ? UseCaseStatus.fromJson(json['UseCase'] as Map<String, dynamic>)
          : null,
      vPCOptions: json['VPCOptions'] != null
          ? VPCDerivedInfoStatus.fromJson(
              json['VPCOptions'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final accessPolicies = this.accessPolicies;
    final advancedOptions = this.advancedOptions;
    final advancedSecurityOptions = this.advancedSecurityOptions;
    final autoTuneOptions = this.autoTuneOptions;
    final automatedSnapshotPauseOptions = this.automatedSnapshotPauseOptions;
    final changeProgressDetails = this.changeProgressDetails;
    final cognitoOptions = this.cognitoOptions;
    final deploymentStrategyOptions = this.deploymentStrategyOptions;
    final domainEndpointOptions = this.domainEndpointOptions;
    final eBSOptions = this.eBSOptions;
    final elasticsearchClusterConfig = this.elasticsearchClusterConfig;
    final elasticsearchVersion = this.elasticsearchVersion;
    final encryptionAtRestOptions = this.encryptionAtRestOptions;
    final engineMode = this.engineMode;
    final logPublishingOptions = this.logPublishingOptions;
    final modifyingProperties = this.modifyingProperties;
    final nodeToNodeEncryptionOptions = this.nodeToNodeEncryptionOptions;
    final snapshotOptions = this.snapshotOptions;
    final useCase = this.useCase;
    final vPCOptions = this.vPCOptions;
    return {
      if (accessPolicies != null) 'AccessPolicies': accessPolicies,
      if (advancedOptions != null) 'AdvancedOptions': advancedOptions,
      if (advancedSecurityOptions != null)
        'AdvancedSecurityOptions': advancedSecurityOptions,
      if (autoTuneOptions != null) 'AutoTuneOptions': autoTuneOptions,
      if (automatedSnapshotPauseOptions != null)
        'AutomatedSnapshotPauseOptions': automatedSnapshotPauseOptions,
      if (changeProgressDetails != null)
        'ChangeProgressDetails': changeProgressDetails,
      if (cognitoOptions != null) 'CognitoOptions': cognitoOptions,
      if (deploymentStrategyOptions != null)
        'DeploymentStrategyOptions': deploymentStrategyOptions,
      if (domainEndpointOptions != null)
        'DomainEndpointOptions': domainEndpointOptions,
      if (eBSOptions != null) 'EBSOptions': eBSOptions,
      if (elasticsearchClusterConfig != null)
        'ElasticsearchClusterConfig': elasticsearchClusterConfig,
      if (elasticsearchVersion != null)
        'ElasticsearchVersion': elasticsearchVersion,
      if (encryptionAtRestOptions != null)
        'EncryptionAtRestOptions': encryptionAtRestOptions,
      if (engineMode != null) 'EngineMode': engineMode,
      if (logPublishingOptions != null)
        'LogPublishingOptions': logPublishingOptions,
      if (modifyingProperties != null)
        'ModifyingProperties': modifyingProperties,
      if (nodeToNodeEncryptionOptions != null)
        'NodeToNodeEncryptionOptions': nodeToNodeEncryptionOptions,
      if (snapshotOptions != null) 'SnapshotOptions': snapshotOptions,
      if (useCase != null) 'UseCase': useCase,
      if (vPCOptions != null) 'VPCOptions': vPCOptions,
    };
  }
}

/// @nodoc
class DryRunResults {
  /// Specifies the deployment mechanism through which the update shall be applied
  /// on the domain. Possible responses are <code>Blue/Green</code> (The update
  /// will require a blue/green deployment.) <code>DynamicUpdate</code> (The
  /// update can be applied in-place without a Blue/Green deployment required.)
  /// <code>Undetermined</code> (The domain is undergoing an update which needs to
  /// complete before the deployment type can be predicted.) <code>None</code>
  /// (The configuration change matches the current configuration and will not
  /// result in any update.)
  final String? deploymentType;

  /// Contains an optional message associated with the DryRunResults.
  final String? message;

  DryRunResults({
    this.deploymentType,
    this.message,
  });

  factory DryRunResults.fromJson(Map<String, dynamic> json) {
    return DryRunResults(
      deploymentType: json['DeploymentType'] as String?,
      message: json['Message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final deploymentType = this.deploymentType;
    final message = this.message;
    return {
      if (deploymentType != null) 'DeploymentType': deploymentType,
      if (message != null) 'Message': message,
    };
  }
}

/// Status of the Elasticsearch version options for the specified Elasticsearch
/// domain.
///
/// @nodoc
class ElasticsearchVersionStatus {
  /// Specifies the Elasticsearch version for the specified Elasticsearch domain.
  final String options;

  /// Specifies the status of the Elasticsearch version options for the specified
  /// Elasticsearch domain.
  final OptionStatus status;

  ElasticsearchVersionStatus({
    required this.options,
    required this.status,
  });

  factory ElasticsearchVersionStatus.fromJson(Map<String, dynamic> json) {
    return ElasticsearchVersionStatus(
      options: (json['Options'] as String?) ?? '',
      status: OptionStatus.fromJson((json['Status'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final options = this.options;
    final status = this.status;
    return {
      'Options': options,
      'Status': status,
    };
  }
}

/// Specifies the configuration status for the specified Elasticsearch domain.
///
/// @nodoc
class ElasticsearchClusterConfigStatus {
  /// Specifies the cluster configuration for the specified Elasticsearch domain.
  final ElasticsearchClusterConfig options;

  /// Specifies the status of the configuration for the specified Elasticsearch
  /// domain.
  final OptionStatus status;

  ElasticsearchClusterConfigStatus({
    required this.options,
    required this.status,
  });

  factory ElasticsearchClusterConfigStatus.fromJson(Map<String, dynamic> json) {
    return ElasticsearchClusterConfigStatus(
      options: ElasticsearchClusterConfig.fromJson(
          (json['Options'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      status: OptionStatus.fromJson((json['Status'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final options = this.options;
    final status = this.status;
    return {
      'Options': options,
      'Status': status,
    };
  }
}

/// Status of the EBS options for the specified Elasticsearch domain.
///
/// @nodoc
class EBSOptionsStatus {
  /// Specifies the EBS options for the specified Elasticsearch domain.
  final EBSOptions options;

  /// Specifies the status of the EBS options for the specified Elasticsearch
  /// domain.
  final OptionStatus status;

  EBSOptionsStatus({
    required this.options,
    required this.status,
  });

  factory EBSOptionsStatus.fromJson(Map<String, dynamic> json) {
    return EBSOptionsStatus(
      options: EBSOptions.fromJson((json['Options'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
      status: OptionStatus.fromJson((json['Status'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final options = this.options;
    final status = this.status;
    return {
      'Options': options,
      'Status': status,
    };
  }
}

/// The configured access rules for the domain's document and search endpoints,
/// and the current status of those rules.
///
/// @nodoc
class AccessPoliciesStatus {
  /// The access policy configured for the Elasticsearch domain. Access policies
  /// may be resource-based, IP-based, or IAM-based. See <a
  /// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomain-configure-access-policies"
  /// target="_blank"> Configuring Access Policies</a>for more information.
  final String options;

  /// The status of the access policy for the Elasticsearch domain. See
  /// <code>OptionStatus</code> for the status information that's included.
  final OptionStatus status;

  AccessPoliciesStatus({
    required this.options,
    required this.status,
  });

  factory AccessPoliciesStatus.fromJson(Map<String, dynamic> json) {
    return AccessPoliciesStatus(
      options: (json['Options'] as String?) ?? '',
      status: OptionStatus.fromJson((json['Status'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final options = this.options;
    final status = this.status;
    return {
      'Options': options,
      'Status': status,
    };
  }
}

/// Status of a daily automated snapshot.
///
/// @nodoc
class SnapshotOptionsStatus {
  /// Specifies the daily snapshot options specified for the Elasticsearch domain.
  final SnapshotOptions options;

  /// Specifies the status of a daily automated snapshot.
  final OptionStatus status;

  SnapshotOptionsStatus({
    required this.options,
    required this.status,
  });

  factory SnapshotOptionsStatus.fromJson(Map<String, dynamic> json) {
    return SnapshotOptionsStatus(
      options: SnapshotOptions.fromJson(
          (json['Options'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      status: OptionStatus.fromJson((json['Status'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final options = this.options;
    final status = this.status;
    return {
      'Options': options,
      'Status': status,
    };
  }
}

/// Status of the VPC options for the specified Elasticsearch domain.
///
/// @nodoc
class VPCDerivedInfoStatus {
  /// Specifies the VPC options for the specified Elasticsearch domain.
  final VPCDerivedInfo options;

  /// Specifies the status of the VPC options for the specified Elasticsearch
  /// domain.
  final OptionStatus status;

  VPCDerivedInfoStatus({
    required this.options,
    required this.status,
  });

  factory VPCDerivedInfoStatus.fromJson(Map<String, dynamic> json) {
    return VPCDerivedInfoStatus(
      options: VPCDerivedInfo.fromJson(
          (json['Options'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      status: OptionStatus.fromJson((json['Status'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final options = this.options;
    final status = this.status;
    return {
      'Options': options,
      'Status': status,
    };
  }
}

/// Status of the Cognito options for the specified Elasticsearch domain.
///
/// @nodoc
class CognitoOptionsStatus {
  /// Specifies the Cognito options for the specified Elasticsearch domain.
  final CognitoOptions options;

  /// Specifies the status of the Cognito options for the specified Elasticsearch
  /// domain.
  final OptionStatus status;

  CognitoOptionsStatus({
    required this.options,
    required this.status,
  });

  factory CognitoOptionsStatus.fromJson(Map<String, dynamic> json) {
    return CognitoOptionsStatus(
      options: CognitoOptions.fromJson(
          (json['Options'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      status: OptionStatus.fromJson((json['Status'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final options = this.options;
    final status = this.status;
    return {
      'Options': options,
      'Status': status,
    };
  }
}

/// Status of the Encryption At Rest options for the specified Elasticsearch
/// domain.
///
/// @nodoc
class EncryptionAtRestOptionsStatus {
  /// Specifies the Encryption At Rest options for the specified Elasticsearch
  /// domain.
  final EncryptionAtRestOptions options;

  /// Specifies the status of the Encryption At Rest options for the specified
  /// Elasticsearch domain.
  final OptionStatus status;

  EncryptionAtRestOptionsStatus({
    required this.options,
    required this.status,
  });

  factory EncryptionAtRestOptionsStatus.fromJson(Map<String, dynamic> json) {
    return EncryptionAtRestOptionsStatus(
      options: EncryptionAtRestOptions.fromJson(
          (json['Options'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      status: OptionStatus.fromJson((json['Status'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final options = this.options;
    final status = this.status;
    return {
      'Options': options,
      'Status': status,
    };
  }
}

/// Status of the node-to-node encryption options for the specified
/// Elasticsearch domain.
///
/// @nodoc
class NodeToNodeEncryptionOptionsStatus {
  /// Specifies the node-to-node encryption options for the specified
  /// Elasticsearch domain.
  final NodeToNodeEncryptionOptions options;

  /// Specifies the status of the node-to-node encryption options for the
  /// specified Elasticsearch domain.
  final OptionStatus status;

  NodeToNodeEncryptionOptionsStatus({
    required this.options,
    required this.status,
  });

  factory NodeToNodeEncryptionOptionsStatus.fromJson(
      Map<String, dynamic> json) {
    return NodeToNodeEncryptionOptionsStatus(
      options: NodeToNodeEncryptionOptions.fromJson(
          (json['Options'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      status: OptionStatus.fromJson((json['Status'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final options = this.options;
    final status = this.status;
    return {
      'Options': options,
      'Status': status,
    };
  }
}

/// Status of the advanced options for the specified Elasticsearch domain.
/// Currently, the following advanced options are available:
///
/// <ul>
/// <li>Option to allow references to indices in an HTTP request body. Must be
/// <code>false</code> when configuring access to individual sub-resources. By
/// default, the value is <code>true</code>. See <a
/// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomain-configure-advanced-options"
/// target="_blank">Configuration Advanced Options</a> for more
/// information.</li>
/// <li>Option to specify the percentage of heap space that is allocated to
/// field data. By default, this setting is unbounded.</li>
/// </ul>
/// For more information, see <a
/// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomain-configure-advanced-options">Configuring
/// Advanced Options</a>.
///
/// @nodoc
class AdvancedOptionsStatus {
  /// Specifies the status of advanced options for the specified Elasticsearch
  /// domain.
  final Map<String, String> options;

  /// Specifies the status of <code>OptionStatus</code> for advanced options for
  /// the specified Elasticsearch domain.
  final OptionStatus status;

  AdvancedOptionsStatus({
    required this.options,
    required this.status,
  });

  factory AdvancedOptionsStatus.fromJson(Map<String, dynamic> json) {
    return AdvancedOptionsStatus(
      options: ((json['Options'] as Map<String, dynamic>?) ??
              const <String, dynamic>{})
          .map((k, e) => MapEntry(k, e as String)),
      status: OptionStatus.fromJson((json['Status'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final options = this.options;
    final status = this.status;
    return {
      'Options': options,
      'Status': status,
    };
  }
}

/// The configured log publishing options for the domain and their current
/// status.
///
/// @nodoc
class LogPublishingOptionsStatus {
  /// The log publishing options configured for the Elasticsearch domain.
  final Map<LogType, LogPublishingOption>? options;

  /// The status of the log publishing options for the Elasticsearch domain. See
  /// <code>OptionStatus</code> for the status information that's included.
  final OptionStatus? status;

  LogPublishingOptionsStatus({
    this.options,
    this.status,
  });

  factory LogPublishingOptionsStatus.fromJson(Map<String, dynamic> json) {
    return LogPublishingOptionsStatus(
      options: (json['Options'] as Map<String, dynamic>?)?.map((k, e) =>
          MapEntry(LogType.fromString(k),
              LogPublishingOption.fromJson(e as Map<String, dynamic>))),
      status: json['Status'] != null
          ? OptionStatus.fromJson(json['Status'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final options = this.options;
    final status = this.status;
    return {
      if (options != null)
        'Options': options.map((k, e) => MapEntry(k.value, e)),
      if (status != null) 'Status': status,
    };
  }
}

/// The configured endpoint options for the domain and their current status.
///
/// @nodoc
class DomainEndpointOptionsStatus {
  /// Options to configure endpoint for the Elasticsearch domain.
  final DomainEndpointOptions options;

  /// The status of the endpoint options for the Elasticsearch domain. See
  /// <code>OptionStatus</code> for the status information that's included.
  final OptionStatus status;

  DomainEndpointOptionsStatus({
    required this.options,
    required this.status,
  });

  factory DomainEndpointOptionsStatus.fromJson(Map<String, dynamic> json) {
    return DomainEndpointOptionsStatus(
      options: DomainEndpointOptions.fromJson(
          (json['Options'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      status: OptionStatus.fromJson((json['Status'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final options = this.options;
    final status = this.status;
    return {
      'Options': options,
      'Status': status,
    };
  }
}

/// Specifies the status of advanced security options for the specified
/// Elasticsearch domain.
///
/// @nodoc
class AdvancedSecurityOptionsStatus {
  /// Specifies advanced security options for the specified Elasticsearch domain.
  final AdvancedSecurityOptions options;

  /// Status of the advanced security options for the specified Elasticsearch
  /// domain.
  final OptionStatus status;

  AdvancedSecurityOptionsStatus({
    required this.options,
    required this.status,
  });

  factory AdvancedSecurityOptionsStatus.fromJson(Map<String, dynamic> json) {
    return AdvancedSecurityOptionsStatus(
      options: AdvancedSecurityOptions.fromJson(
          (json['Options'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      status: OptionStatus.fromJson((json['Status'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final options = this.options;
    final status = this.status;
    return {
      'Options': options,
      'Status': status,
    };
  }
}

/// Specifies the status of Auto-Tune options for the specified Elasticsearch
/// domain.
///
/// @nodoc
class AutoTuneOptionsStatus {
  /// Specifies Auto-Tune options for the specified Elasticsearch domain.
  final AutoTuneOptions? options;

  /// Specifies Status of the Auto-Tune options for the specified Elasticsearch
  /// domain.
  final AutoTuneStatus? status;

  AutoTuneOptionsStatus({
    this.options,
    this.status,
  });

  factory AutoTuneOptionsStatus.fromJson(Map<String, dynamic> json) {
    return AutoTuneOptionsStatus(
      options: json['Options'] != null
          ? AutoTuneOptions.fromJson(json['Options'] as Map<String, dynamic>)
          : null,
      status: json['Status'] != null
          ? AutoTuneStatus.fromJson(json['Status'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final options = this.options;
    final status = this.status;
    return {
      if (options != null) 'Options': options,
      if (status != null) 'Status': status,
    };
  }
}

/// Specifies the status of deployment strategy options for the specified
/// Elasticsearch domain.
///
/// @nodoc
class DeploymentStrategyOptionsStatus {
  /// Specifies deployment strategy options for the specified Elasticsearch
  /// domain.
  final DeploymentStrategyOptions options;

  /// Specifies the status of the deployment strategy options for the specified
  /// Elasticsearch domain.
  final OptionStatus status;

  DeploymentStrategyOptionsStatus({
    required this.options,
    required this.status,
  });

  factory DeploymentStrategyOptionsStatus.fromJson(Map<String, dynamic> json) {
    return DeploymentStrategyOptionsStatus(
      options: DeploymentStrategyOptions.fromJson(
          (json['Options'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      status: OptionStatus.fromJson((json['Status'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final options = this.options;
    final status = this.status;
    return {
      'Options': options,
      'Status': status,
    };
  }
}

/// The status of automated snapshot pause options for the specified
/// Elasticsearch domain.
///
/// @nodoc
class AutomatedSnapshotPauseOptionsStatus {
  /// Automated snapshot pause options for the specified Elasticsearch domain.
  final AutomatedSnapshotPauseOptions options;

  /// The current status of the automated snapshot pause options for the specified
  /// Elasticsearch domain.
  final OptionStatus status;

  AutomatedSnapshotPauseOptionsStatus({
    required this.options,
    required this.status,
  });

  factory AutomatedSnapshotPauseOptionsStatus.fromJson(
      Map<String, dynamic> json) {
    return AutomatedSnapshotPauseOptionsStatus(
      options: AutomatedSnapshotPauseOptions.fromJson(
          (json['Options'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      status: OptionStatus.fromJson((json['Status'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final options = this.options;
    final status = this.status;
    return {
      'Options': options,
      'Status': status,
    };
  }
}

/// The status of the use case for the domain.
///
/// @nodoc
class UseCaseStatus {
  /// The use case configured for the domain.
  final DomainUseCase options;

  /// The current status of the use case for the domain.
  final OptionStatus status;

  UseCaseStatus({
    required this.options,
    required this.status,
  });

  factory UseCaseStatus.fromJson(Map<String, dynamic> json) {
    return UseCaseStatus(
      options: DomainUseCase.fromString((json['Options'] as String?) ?? ''),
      status: OptionStatus.fromJson((json['Status'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final options = this.options;
    final status = this.status;
    return {
      'Options': options.value,
      'Status': status,
    };
  }
}

/// The status of the engine mode for the domain.
///
/// @nodoc
class EngineModeStatus {
  /// The engine mode configured for the domain.
  final DomainEngineMode options;

  /// The current status of the engine mode for the domain.
  final OptionStatus status;

  EngineModeStatus({
    required this.options,
    required this.status,
  });

  factory EngineModeStatus.fromJson(Map<String, dynamic> json) {
    return EngineModeStatus(
      options: DomainEngineMode.fromString((json['Options'] as String?) ?? ''),
      status: OptionStatus.fromJson((json['Status'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final options = this.options;
    final status = this.status;
    return {
      'Options': options.value,
      'Status': status,
    };
  }
}

/// The engine mode for the domain. Valid values are <code>GENERAL</code> (the
/// standard Elasticsearch/OpenSearch engine) and <code>OPTIMIZED</code> (the
/// cost- and performance-optimized engine for observability and log-analytics
/// workloads). If you don't specify an engine mode, <code>GENERAL</code> is
/// used. <code>OPTIMIZED</code> requires OpenSearch 3.5 or later, OpenSearch
/// Optimized instance types (OR1, OR2, OM2, or OI2) for the data tier, and
/// encryption at rest, and is available only for the <code>OBSERVABILITY</code>
/// and <code>MIXED</code> use cases. The engine mode can't be changed after the
/// domain is created.
///
/// @nodoc
class DomainEngineMode {
  static const general = DomainEngineMode._('GENERAL');
  static const optimized = DomainEngineMode._('OPTIMIZED');

  final String value;

  const DomainEngineMode._(this.value);

  static const values = [general, optimized];

  static DomainEngineMode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DomainEngineMode._(value));

  @override
  bool operator ==(other) => other is DomainEngineMode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Provides the current status of the entity.
///
/// @nodoc
class OptionStatus {
  /// Timestamp which tells the creation date for the entity.
  final DateTime creationDate;

  /// Provides the <code>OptionState</code> for the Elasticsearch domain.
  final OptionState state;

  /// Timestamp which tells the last updated time for the entity.
  final DateTime updateDate;

  /// Indicates whether the Elasticsearch domain is being deleted.
  final bool? pendingDeletion;

  /// Specifies the latest version for the entity.
  final int? updateVersion;

  OptionStatus({
    required this.creationDate,
    required this.state,
    required this.updateDate,
    this.pendingDeletion,
    this.updateVersion,
  });

  factory OptionStatus.fromJson(Map<String, dynamic> json) {
    return OptionStatus(
      creationDate: nonNullableTimeStampFromJson(json['CreationDate'] ?? 0),
      state: OptionState.fromString((json['State'] as String?) ?? ''),
      updateDate: nonNullableTimeStampFromJson(json['UpdateDate'] ?? 0),
      pendingDeletion: json['PendingDeletion'] as bool?,
      updateVersion: json['UpdateVersion'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final creationDate = this.creationDate;
    final state = this.state;
    final updateDate = this.updateDate;
    final pendingDeletion = this.pendingDeletion;
    final updateVersion = this.updateVersion;
    return {
      'CreationDate': unixTimestampToJson(creationDate),
      'State': state.value,
      'UpdateDate': unixTimestampToJson(updateDate),
      if (pendingDeletion != null) 'PendingDeletion': pendingDeletion,
      if (updateVersion != null) 'UpdateVersion': updateVersion,
    };
  }
}

/// The state of a requested change. One of the following:
///
/// <ul>
/// <li>Processing: The request change is still in-process.</li>
/// <li>Active: The request change is processed and deployed to the
/// Elasticsearch domain.</li>
/// </ul>
///
/// @nodoc
class OptionState {
  static const requiresIndexDocuments = OptionState._('RequiresIndexDocuments');
  static const processing = OptionState._('Processing');
  static const active = OptionState._('Active');

  final String value;

  const OptionState._(this.value);

  static const values = [requiresIndexDocuments, processing, active];

  static OptionState fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => OptionState._(value));

  @override
  bool operator ==(other) => other is OptionState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The primary use case for the domain, which determines the default
/// configuration and the engine modes that are available. Valid values are
/// <code>SEARCH</code> (full-text search, e-commerce, content discovery, and
/// hybrid and semantic search), <code>VECTOR</code> (k-NN and semantic search,
/// and retrieval-augmented generation), <code>OBSERVABILITY</code> (logs,
/// metrics, traces, and dashboards), and <code>MIXED</code> (a combination of
/// search and analytics). If you don't specify a use case, <code>MIXED</code>
/// is used.
///
/// @nodoc
class DomainUseCase {
  static const search = DomainUseCase._('SEARCH');
  static const vector = DomainUseCase._('VECTOR');
  static const observability = DomainUseCase._('OBSERVABILITY');
  static const mixed = DomainUseCase._('MIXED');

  final String value;

  const DomainUseCase._(this.value);

  static const values = [search, vector, observability, mixed];

  static DomainUseCase fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DomainUseCase._(value));

  @override
  bool operator ==(other) => other is DomainUseCase && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Specifies the automated snapshot pause options for the domain. These options
/// allow you to temporarily pause automated snapshots for a specified time
/// period.
///
/// @nodoc
class AutomatedSnapshotPauseOptions {
  /// Whether automated snapshot pause is enabled for the domain.
  final bool enabled;

  /// The timestamp at which the automated snapshot pause ends.
  final DateTime? endTime;

  /// The timestamp at which the automated snapshot pause begins.
  final DateTime? startTime;

  /// The current state of the automated snapshot pause. Valid values are
  /// <code>Active</code>, <code>Completed</code>, <code>Scheduled</code>, and
  /// <code>Disabled</code>.
  final PauseState? state;

  AutomatedSnapshotPauseOptions({
    required this.enabled,
    this.endTime,
    this.startTime,
    this.state,
  });

  factory AutomatedSnapshotPauseOptions.fromJson(Map<String, dynamic> json) {
    return AutomatedSnapshotPauseOptions(
      enabled: (json['Enabled'] as bool?) ?? false,
      endTime: timeStampFromJson(json['EndTime']),
      startTime: timeStampFromJson(json['StartTime']),
      state: (json['State'] as String?)?.let(PauseState.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final enabled = this.enabled;
    final endTime = this.endTime;
    final startTime = this.startTime;
    final state = this.state;
    return {
      'Enabled': enabled,
      if (endTime != null) 'EndTime': unixTimestampToJson(endTime),
      if (startTime != null) 'StartTime': unixTimestampToJson(startTime),
      if (state != null) 'State': state.value,
    };
  }
}

/// @nodoc
class PauseState {
  static const active = PauseState._('Active');
  static const completed = PauseState._('Completed');
  static const scheduled = PauseState._('Scheduled');
  static const disabled = PauseState._('Disabled');

  final String value;

  const PauseState._(this.value);

  static const values = [active, completed, scheduled, disabled];

  static PauseState fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => PauseState._(value));

  @override
  bool operator ==(other) => other is PauseState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Specifies the deployment strategy options for the domain.
///
/// @nodoc
class DeploymentStrategyOptions {
  /// Specifies the deployment strategy for the domain. Valid values are
  /// <code>Default</code> and <code>CapacityOptimized</code>.
  final DeploymentStrategy deploymentStrategy;

  DeploymentStrategyOptions({
    required this.deploymentStrategy,
  });

  factory DeploymentStrategyOptions.fromJson(Map<String, dynamic> json) {
    return DeploymentStrategyOptions(
      deploymentStrategy: DeploymentStrategy.fromString(
          (json['DeploymentStrategy'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final deploymentStrategy = this.deploymentStrategy;
    return {
      'DeploymentStrategy': deploymentStrategy.value,
    };
  }
}

/// Specifies the deployment strategy for the domain. Valid values are
/// <code>Default</code> and <code>CapacityOptimized</code>.
///
/// @nodoc
class DeploymentStrategy {
  static const $default = DeploymentStrategy._('Default');
  static const capacityOptimized = DeploymentStrategy._('CapacityOptimized');

  final String value;

  const DeploymentStrategy._(this.value);

  static const values = [$default, capacityOptimized];

  static DeploymentStrategy fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DeploymentStrategy._(value));

  @override
  bool operator ==(other) =>
      other is DeploymentStrategy && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information about the domain properties that are currently being modified.
///
/// @nodoc
class ModifyingProperties {
  /// The current value of the domain property that is being modified.
  final String? activeValue;

  /// The name of the property that is currently being modified.
  final String? name;

  /// The value that the property that is currently being modified will eventually
  /// have.
  final String? pendingValue;

  /// The type of value that is currently being modified. Properties can have two
  /// types:
  ///
  /// <ul>
  /// <li><b>PLAIN_TEXT</b>: Contain direct values such as "1", "True", or
  /// "c5.large.search".</li>
  /// <li><b>STRINGIFIED_JSON</b>: Contain content in JSON format, such as
  /// {"Enabled":"True"}".</li>
  /// </ul>
  final PropertyValueType? valueType;

  ModifyingProperties({
    this.activeValue,
    this.name,
    this.pendingValue,
    this.valueType,
  });

  factory ModifyingProperties.fromJson(Map<String, dynamic> json) {
    return ModifyingProperties(
      activeValue: json['ActiveValue'] as String?,
      name: json['Name'] as String?,
      pendingValue: json['PendingValue'] as String?,
      valueType:
          (json['ValueType'] as String?)?.let(PropertyValueType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final activeValue = this.activeValue;
    final name = this.name;
    final pendingValue = this.pendingValue;
    final valueType = this.valueType;
    return {
      if (activeValue != null) 'ActiveValue': activeValue,
      if (name != null) 'Name': name,
      if (pendingValue != null) 'PendingValue': pendingValue,
      if (valueType != null) 'ValueType': valueType.value,
    };
  }
}

/// @nodoc
class PropertyValueType {
  static const plainText = PropertyValueType._('PLAIN_TEXT');
  static const stringifiedJson = PropertyValueType._('STRINGIFIED_JSON');

  final String value;

  const PropertyValueType._(this.value);

  static const values = [plainText, stringifiedJson];

  static PropertyValueType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PropertyValueType._(value));

  @override
  bool operator ==(other) => other is PropertyValueType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Specifies the Auto-Tune options: the Auto-Tune desired state for the domain,
/// rollback state when disabling Auto-Tune options and list of maintenance
/// schedules.
///
/// @nodoc
class AutoTuneOptions {
  /// Specifies the Auto-Tune desired state. Valid values are ENABLED, DISABLED.
  final AutoTuneDesiredState? desiredState;

  /// Specifies list of maitenance schedules. See the <a
  /// href="https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html"
  /// target="_blank">Developer Guide</a> for more information.
  final List<AutoTuneMaintenanceSchedule>? maintenanceSchedules;

  /// Specifies the rollback state while disabling Auto-Tune for the domain. Valid
  /// values are NO_ROLLBACK, DEFAULT_ROLLBACK.
  final RollbackOnDisable? rollbackOnDisable;

  AutoTuneOptions({
    this.desiredState,
    this.maintenanceSchedules,
    this.rollbackOnDisable,
  });

  factory AutoTuneOptions.fromJson(Map<String, dynamic> json) {
    return AutoTuneOptions(
      desiredState: (json['DesiredState'] as String?)
          ?.let(AutoTuneDesiredState.fromString),
      maintenanceSchedules: (json['MaintenanceSchedules'] as List?)
          ?.nonNulls
          .map((e) =>
              AutoTuneMaintenanceSchedule.fromJson(e as Map<String, dynamic>))
          .toList(),
      rollbackOnDisable: (json['RollbackOnDisable'] as String?)
          ?.let(RollbackOnDisable.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final desiredState = this.desiredState;
    final maintenanceSchedules = this.maintenanceSchedules;
    final rollbackOnDisable = this.rollbackOnDisable;
    return {
      if (desiredState != null) 'DesiredState': desiredState.value,
      if (maintenanceSchedules != null)
        'MaintenanceSchedules': maintenanceSchedules,
      if (rollbackOnDisable != null)
        'RollbackOnDisable': rollbackOnDisable.value,
    };
  }
}

/// Provides the current status of the Auto-Tune options.
///
/// @nodoc
class AutoTuneStatus {
  /// Timestamp which tells Auto-Tune options creation date .
  final DateTime creationDate;

  /// Specifies the <code>AutoTuneState</code> for the Elasticsearch domain.
  final AutoTuneState state;

  /// Timestamp which tells Auto-Tune options last updated time.
  final DateTime updateDate;

  /// Specifies the error message while enabling or disabling the Auto-Tune
  /// options.
  final String? errorMessage;

  /// Indicates whether the Elasticsearch domain is being deleted.
  final bool? pendingDeletion;

  /// Specifies the Auto-Tune options latest version.
  final int? updateVersion;

  AutoTuneStatus({
    required this.creationDate,
    required this.state,
    required this.updateDate,
    this.errorMessage,
    this.pendingDeletion,
    this.updateVersion,
  });

  factory AutoTuneStatus.fromJson(Map<String, dynamic> json) {
    return AutoTuneStatus(
      creationDate: nonNullableTimeStampFromJson(json['CreationDate'] ?? 0),
      state: AutoTuneState.fromString((json['State'] as String?) ?? ''),
      updateDate: nonNullableTimeStampFromJson(json['UpdateDate'] ?? 0),
      errorMessage: json['ErrorMessage'] as String?,
      pendingDeletion: json['PendingDeletion'] as bool?,
      updateVersion: json['UpdateVersion'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final creationDate = this.creationDate;
    final state = this.state;
    final updateDate = this.updateDate;
    final errorMessage = this.errorMessage;
    final pendingDeletion = this.pendingDeletion;
    final updateVersion = this.updateVersion;
    return {
      'CreationDate': unixTimestampToJson(creationDate),
      'State': state.value,
      'UpdateDate': unixTimestampToJson(updateDate),
      if (errorMessage != null) 'ErrorMessage': errorMessage,
      if (pendingDeletion != null) 'PendingDeletion': pendingDeletion,
      if (updateVersion != null) 'UpdateVersion': updateVersion,
    };
  }
}

/// Specifies the Auto-Tune state for the Elasticsearch domain. For valid states
/// see the <a
/// href="https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html"
/// target="_blank">Developer Guide</a>.
///
/// @nodoc
class AutoTuneState {
  static const enabled = AutoTuneState._('ENABLED');
  static const disabled = AutoTuneState._('DISABLED');
  static const enableInProgress = AutoTuneState._('ENABLE_IN_PROGRESS');
  static const disableInProgress = AutoTuneState._('DISABLE_IN_PROGRESS');
  static const disabledAndRollbackScheduled =
      AutoTuneState._('DISABLED_AND_ROLLBACK_SCHEDULED');
  static const disabledAndRollbackInProgress =
      AutoTuneState._('DISABLED_AND_ROLLBACK_IN_PROGRESS');
  static const disabledAndRollbackComplete =
      AutoTuneState._('DISABLED_AND_ROLLBACK_COMPLETE');
  static const disabledAndRollbackError =
      AutoTuneState._('DISABLED_AND_ROLLBACK_ERROR');
  static const error = AutoTuneState._('ERROR');

  final String value;

  const AutoTuneState._(this.value);

  static const values = [
    enabled,
    disabled,
    enableInProgress,
    disableInProgress,
    disabledAndRollbackScheduled,
    disabledAndRollbackInProgress,
    disabledAndRollbackComplete,
    disabledAndRollbackError,
    error
  ];

  static AutoTuneState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AutoTuneState._(value));

  @override
  bool operator ==(other) => other is AutoTuneState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Specifies the Auto-Tune desired state. Valid values are ENABLED, DISABLED.
///
/// @nodoc
class AutoTuneDesiredState {
  static const enabled = AutoTuneDesiredState._('ENABLED');
  static const disabled = AutoTuneDesiredState._('DISABLED');

  final String value;

  const AutoTuneDesiredState._(this.value);

  static const values = [enabled, disabled];

  static AutoTuneDesiredState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AutoTuneDesiredState._(value));

  @override
  bool operator ==(other) =>
      other is AutoTuneDesiredState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Specifies the rollback state while disabling Auto-Tune for the domain. Valid
/// values are NO_ROLLBACK, DEFAULT_ROLLBACK.
///
/// @nodoc
class RollbackOnDisable {
  static const noRollback = RollbackOnDisable._('NO_ROLLBACK');
  static const defaultRollback = RollbackOnDisable._('DEFAULT_ROLLBACK');

  final String value;

  const RollbackOnDisable._(this.value);

  static const values = [noRollback, defaultRollback];

  static RollbackOnDisable fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => RollbackOnDisable._(value));

  @override
  bool operator ==(other) => other is RollbackOnDisable && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Specifies Auto-Tune maitenance schedule. See the <a
/// href="https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html"
/// target="_blank">Developer Guide</a> for more information.
///
/// @nodoc
class AutoTuneMaintenanceSchedule {
  /// Specifies cron expression for a recurring maintenance schedule. See the <a
  /// href="https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html"
  /// target="_blank">Developer Guide</a> for more information.
  final String? cronExpressionForRecurrence;

  /// Specifies maintenance schedule duration: duration value and duration unit.
  /// See the <a
  /// href="https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html"
  /// target="_blank">Developer Guide</a> for more information.
  final Duration? duration;

  /// Specifies timestamp at which Auto-Tune maintenance schedule start.
  final DateTime? startAt;

  AutoTuneMaintenanceSchedule({
    this.cronExpressionForRecurrence,
    this.duration,
    this.startAt,
  });

  factory AutoTuneMaintenanceSchedule.fromJson(Map<String, dynamic> json) {
    return AutoTuneMaintenanceSchedule(
      cronExpressionForRecurrence:
          json['CronExpressionForRecurrence'] as String?,
      duration: json['Duration'] != null
          ? Duration.fromJson(json['Duration'] as Map<String, dynamic>)
          : null,
      startAt: timeStampFromJson(json['StartAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final cronExpressionForRecurrence = this.cronExpressionForRecurrence;
    final duration = this.duration;
    final startAt = this.startAt;
    return {
      if (cronExpressionForRecurrence != null)
        'CronExpressionForRecurrence': cronExpressionForRecurrence,
      if (duration != null) 'Duration': duration,
      if (startAt != null) 'StartAt': unixTimestampToJson(startAt),
    };
  }
}

/// Specifies maintenance schedule duration: duration value and duration unit.
/// See the <a
/// href="https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html"
/// target="_blank">Developer Guide</a> for more information.
///
/// @nodoc
class Duration {
  /// Specifies the unit of a maintenance schedule duration. Valid value is HOURS.
  /// See the <a
  /// href="https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html"
  /// target="_blank">Developer Guide</a> for more information.
  final TimeUnit? unit;

  /// Integer to specify the value of a maintenance schedule duration. See the <a
  /// href="https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html"
  /// target="_blank">Developer Guide</a> for more information.
  final int? value;

  Duration({
    this.unit,
    this.value,
  });

  factory Duration.fromJson(Map<String, dynamic> json) {
    return Duration(
      unit: (json['Unit'] as String?)?.let(TimeUnit.fromString),
      value: json['Value'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final unit = this.unit;
    final value = this.value;
    return {
      if (unit != null) 'Unit': unit.value,
      if (value != null) 'Value': value,
    };
  }
}

/// Specifies the unit of a maintenance schedule duration. Valid value is HOUR.
/// See the <a
/// href="https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html"
/// target="_blank">Developer Guide</a> for more information.
///
/// @nodoc
class TimeUnit {
  static const hours = TimeUnit._('HOURS');

  final String value;

  const TimeUnit._(this.value);

  static const values = [hours];

  static TimeUnit fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => TimeUnit._(value));

  @override
  bool operator ==(other) => other is TimeUnit && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Specifies the advanced security configuration: whether advanced security is
/// enabled, whether the internal database option is enabled.
///
/// @nodoc
class AdvancedSecurityOptions {
  /// Specifies the Anonymous Auth Disable Date when Anonymous Auth is enabled.
  final DateTime? anonymousAuthDisableDate;

  /// True if Anonymous auth is enabled. Anonymous auth can be enabled only when
  /// AdvancedSecurity is enabled on existing domains.
  final bool? anonymousAuthEnabled;

  /// True if advanced security is enabled.
  final bool? enabled;

  /// True if the internal user database is enabled.
  final bool? internalUserDatabaseEnabled;

  /// Describes the SAML application configured for a domain.
  final SAMLOptionsOutput? sAMLOptions;

  AdvancedSecurityOptions({
    this.anonymousAuthDisableDate,
    this.anonymousAuthEnabled,
    this.enabled,
    this.internalUserDatabaseEnabled,
    this.sAMLOptions,
  });

  factory AdvancedSecurityOptions.fromJson(Map<String, dynamic> json) {
    return AdvancedSecurityOptions(
      anonymousAuthDisableDate:
          timeStampFromJson(json['AnonymousAuthDisableDate']),
      anonymousAuthEnabled: json['AnonymousAuthEnabled'] as bool?,
      enabled: json['Enabled'] as bool?,
      internalUserDatabaseEnabled: json['InternalUserDatabaseEnabled'] as bool?,
      sAMLOptions: json['SAMLOptions'] != null
          ? SAMLOptionsOutput.fromJson(
              json['SAMLOptions'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final anonymousAuthDisableDate = this.anonymousAuthDisableDate;
    final anonymousAuthEnabled = this.anonymousAuthEnabled;
    final enabled = this.enabled;
    final internalUserDatabaseEnabled = this.internalUserDatabaseEnabled;
    final sAMLOptions = this.sAMLOptions;
    return {
      if (anonymousAuthDisableDate != null)
        'AnonymousAuthDisableDate':
            unixTimestampToJson(anonymousAuthDisableDate),
      if (anonymousAuthEnabled != null)
        'AnonymousAuthEnabled': anonymousAuthEnabled,
      if (enabled != null) 'Enabled': enabled,
      if (internalUserDatabaseEnabled != null)
        'InternalUserDatabaseEnabled': internalUserDatabaseEnabled,
      if (sAMLOptions != null) 'SAMLOptions': sAMLOptions,
    };
  }
}

/// Describes the SAML application configured for the domain.
///
/// @nodoc
class SAMLOptionsOutput {
  /// True if SAML is enabled.
  final bool? enabled;

  /// Describes the SAML Identity Provider's information.
  final SAMLIdp? idp;

  /// The key used for matching the SAML Roles attribute.
  final String? rolesKey;

  /// The duration, in minutes, after which a user session becomes inactive.
  final int? sessionTimeoutMinutes;

  /// The key used for matching the SAML Subject attribute.
  final String? subjectKey;

  SAMLOptionsOutput({
    this.enabled,
    this.idp,
    this.rolesKey,
    this.sessionTimeoutMinutes,
    this.subjectKey,
  });

  factory SAMLOptionsOutput.fromJson(Map<String, dynamic> json) {
    return SAMLOptionsOutput(
      enabled: json['Enabled'] as bool?,
      idp: json['Idp'] != null
          ? SAMLIdp.fromJson(json['Idp'] as Map<String, dynamic>)
          : null,
      rolesKey: json['RolesKey'] as String?,
      sessionTimeoutMinutes: json['SessionTimeoutMinutes'] as int?,
      subjectKey: json['SubjectKey'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final enabled = this.enabled;
    final idp = this.idp;
    final rolesKey = this.rolesKey;
    final sessionTimeoutMinutes = this.sessionTimeoutMinutes;
    final subjectKey = this.subjectKey;
    return {
      if (enabled != null) 'Enabled': enabled,
      if (idp != null) 'Idp': idp,
      if (rolesKey != null) 'RolesKey': rolesKey,
      if (sessionTimeoutMinutes != null)
        'SessionTimeoutMinutes': sessionTimeoutMinutes,
      if (subjectKey != null) 'SubjectKey': subjectKey,
    };
  }
}

/// Specifies the SAML Identity Provider's information.
///
/// @nodoc
class SAMLIdp {
  /// The unique Entity ID of the application in SAML Identity Provider.
  final String entityId;

  /// The Metadata of the SAML application in xml format.
  final String metadataContent;

  SAMLIdp({
    required this.entityId,
    required this.metadataContent,
  });

  factory SAMLIdp.fromJson(Map<String, dynamic> json) {
    return SAMLIdp(
      entityId: (json['EntityId'] as String?) ?? '',
      metadataContent: (json['MetadataContent'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final entityId = this.entityId;
    final metadataContent = this.metadataContent;
    return {
      'EntityId': entityId,
      'MetadataContent': metadataContent,
    };
  }
}

/// Options to configure endpoint for the Elasticsearch domain.
///
/// @nodoc
class DomainEndpointOptions {
  /// Specify the fully qualified domain for your custom endpoint.
  final String? customEndpoint;

  /// Specify ACM certificate ARN for your custom endpoint.
  final String? customEndpointCertificateArn;

  /// Specify if custom endpoint should be enabled for the Elasticsearch domain.
  final bool? customEndpointEnabled;

  /// Specify if only HTTPS endpoint should be enabled for the Elasticsearch
  /// domain.
  final bool? enforceHTTPS;

  /// Specify the TLS security policy that needs to be applied to the HTTPS
  /// endpoint of Elasticsearch domain. <br></br> It can be one of the following
  /// values:
  /// <ul>
  /// <li><b>Policy-Min-TLS-1-0-2019-07: </b> TLS security policy that supports
  /// TLS version 1.0 to TLS version 1.2</li>
  /// <li><b>Policy-Min-TLS-1-2-2019-07: </b> TLS security policy that supports
  /// only TLS version 1.2</li>
  /// <li><b>Policy-Min-TLS-1-2-PFS-2023-10: </b> TLS security policy that
  /// supports TLS version 1.2 to TLS version 1.3 with perfect forward secrecy
  /// cipher suites</li>
  /// <li><b>Policy-Min-TLS-1-2-RFC9151-FIPS-2024-08: </b> TLS security policy
  /// that supports TLS version 1.3 with FIPS</li>
  /// </ul>
  final TLSSecurityPolicy? tLSSecurityPolicy;

  DomainEndpointOptions({
    this.customEndpoint,
    this.customEndpointCertificateArn,
    this.customEndpointEnabled,
    this.enforceHTTPS,
    this.tLSSecurityPolicy,
  });

  factory DomainEndpointOptions.fromJson(Map<String, dynamic> json) {
    return DomainEndpointOptions(
      customEndpoint: json['CustomEndpoint'] as String?,
      customEndpointCertificateArn:
          json['CustomEndpointCertificateArn'] as String?,
      customEndpointEnabled: json['CustomEndpointEnabled'] as bool?,
      enforceHTTPS: json['EnforceHTTPS'] as bool?,
      tLSSecurityPolicy: (json['TLSSecurityPolicy'] as String?)
          ?.let(TLSSecurityPolicy.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final customEndpoint = this.customEndpoint;
    final customEndpointCertificateArn = this.customEndpointCertificateArn;
    final customEndpointEnabled = this.customEndpointEnabled;
    final enforceHTTPS = this.enforceHTTPS;
    final tLSSecurityPolicy = this.tLSSecurityPolicy;
    return {
      if (customEndpoint != null) 'CustomEndpoint': customEndpoint,
      if (customEndpointCertificateArn != null)
        'CustomEndpointCertificateArn': customEndpointCertificateArn,
      if (customEndpointEnabled != null)
        'CustomEndpointEnabled': customEndpointEnabled,
      if (enforceHTTPS != null) 'EnforceHTTPS': enforceHTTPS,
      if (tLSSecurityPolicy != null)
        'TLSSecurityPolicy': tLSSecurityPolicy.value,
    };
  }
}

/// @nodoc
class TLSSecurityPolicy {
  static const policyMinTls_1_0_2019_07 =
      TLSSecurityPolicy._('Policy-Min-TLS-1-0-2019-07');
  static const policyMinTls_1_2_2019_07 =
      TLSSecurityPolicy._('Policy-Min-TLS-1-2-2019-07');
  static const policyMinTls_1_2Pfs_2023_10 =
      TLSSecurityPolicy._('Policy-Min-TLS-1-2-PFS-2023-10');
  static const policyMinTls_1_2Rfc9151Fips_2024_08 =
      TLSSecurityPolicy._('Policy-Min-TLS-1-2-RFC9151-FIPS-2024-08');

  final String value;

  const TLSSecurityPolicy._(this.value);

  static const values = [
    policyMinTls_1_0_2019_07,
    policyMinTls_1_2_2019_07,
    policyMinTls_1_2Pfs_2023_10,
    policyMinTls_1_2Rfc9151Fips_2024_08
  ];

  static TLSSecurityPolicy fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TLSSecurityPolicy._(value));

  @override
  bool operator ==(other) => other is TLSSecurityPolicy && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Type of Log File, it can be one of the following:
/// <ul>
/// <li>INDEX_SLOW_LOGS: Index slow logs contain insert requests that took more
/// time than configured index query log threshold to execute.</li>
/// <li>SEARCH_SLOW_LOGS: Search slow logs contain search queries that took more
/// time than configured search query log threshold to execute.</li>
/// <li>ES_APPLICATION_LOGS: Elasticsearch application logs contain information
/// about errors and warnings raised during the operation of the service and can
/// be useful for troubleshooting.</li>
/// <li>AUDIT_LOGS: Audit logs contain records of user requests for access from
/// the domain.</li>
/// </ul>
///
/// @nodoc
class LogType {
  static const indexSlowLogs = LogType._('INDEX_SLOW_LOGS');
  static const searchSlowLogs = LogType._('SEARCH_SLOW_LOGS');
  static const esApplicationLogs = LogType._('ES_APPLICATION_LOGS');
  static const auditLogs = LogType._('AUDIT_LOGS');

  final String value;

  const LogType._(this.value);

  static const values = [
    indexSlowLogs,
    searchSlowLogs,
    esApplicationLogs,
    auditLogs
  ];

  static LogType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => LogType._(value));

  @override
  bool operator ==(other) => other is LogType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Log Publishing option that is set for given domain. <br></br>Attributes and
/// their details:
/// <ul>
/// <li>CloudWatchLogsLogGroupArn: ARN of the Cloudwatch log group to which log
/// needs to be published.</li>
/// <li>Enabled: Whether the log publishing for given log type is enabled or
/// not</li>
/// </ul>
///
/// @nodoc
class LogPublishingOption {
  final String? cloudWatchLogsLogGroupArn;

  /// Specifies whether given log publishing option is enabled or not.
  final bool? enabled;

  LogPublishingOption({
    this.cloudWatchLogsLogGroupArn,
    this.enabled,
  });

  factory LogPublishingOption.fromJson(Map<String, dynamic> json) {
    return LogPublishingOption(
      cloudWatchLogsLogGroupArn: json['CloudWatchLogsLogGroupArn'] as String?,
      enabled: json['Enabled'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final cloudWatchLogsLogGroupArn = this.cloudWatchLogsLogGroupArn;
    final enabled = this.enabled;
    return {
      if (cloudWatchLogsLogGroupArn != null)
        'CloudWatchLogsLogGroupArn': cloudWatchLogsLogGroupArn,
      if (enabled != null) 'Enabled': enabled,
    };
  }
}

/// Specifies the node-to-node encryption options.
///
/// @nodoc
class NodeToNodeEncryptionOptions {
  /// Specify true to enable node-to-node encryption.
  final bool? enabled;

  NodeToNodeEncryptionOptions({
    this.enabled,
  });

  factory NodeToNodeEncryptionOptions.fromJson(Map<String, dynamic> json) {
    return NodeToNodeEncryptionOptions(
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

/// Specifies the Encryption At Rest Options.
///
/// @nodoc
class EncryptionAtRestOptions {
  /// Specifies the option to enable Encryption At Rest.
  final bool? enabled;

  /// Specifies the KMS Key ID for Encryption At Rest options.
  final String? kmsKeyId;

  EncryptionAtRestOptions({
    this.enabled,
    this.kmsKeyId,
  });

  factory EncryptionAtRestOptions.fromJson(Map<String, dynamic> json) {
    return EncryptionAtRestOptions(
      enabled: json['Enabled'] as bool?,
      kmsKeyId: json['KmsKeyId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final enabled = this.enabled;
    final kmsKeyId = this.kmsKeyId;
    return {
      if (enabled != null) 'Enabled': enabled,
      if (kmsKeyId != null) 'KmsKeyId': kmsKeyId,
    };
  }
}

/// Options to specify the Cognito user and identity pools for Kibana
/// authentication. For more information, see <a
/// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-cognito-auth.html"
/// target="_blank">Amazon Cognito Authentication for Kibana</a>.
///
/// @nodoc
class CognitoOptions {
  /// Specifies the option to enable Cognito for Kibana authentication.
  final bool? enabled;

  /// Specifies the Cognito identity pool ID for Kibana authentication.
  final String? identityPoolId;

  /// Specifies the role ARN that provides Elasticsearch permissions for accessing
  /// Cognito resources.
  final String? roleArn;

  /// Specifies the Cognito user pool ID for Kibana authentication.
  final String? userPoolId;

  CognitoOptions({
    this.enabled,
    this.identityPoolId,
    this.roleArn,
    this.userPoolId,
  });

  factory CognitoOptions.fromJson(Map<String, dynamic> json) {
    return CognitoOptions(
      enabled: json['Enabled'] as bool?,
      identityPoolId: json['IdentityPoolId'] as String?,
      roleArn: json['RoleArn'] as String?,
      userPoolId: json['UserPoolId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final enabled = this.enabled;
    final identityPoolId = this.identityPoolId;
    final roleArn = this.roleArn;
    final userPoolId = this.userPoolId;
    return {
      if (enabled != null) 'Enabled': enabled,
      if (identityPoolId != null) 'IdentityPoolId': identityPoolId,
      if (roleArn != null) 'RoleArn': roleArn,
      if (userPoolId != null) 'UserPoolId': userPoolId,
    };
  }
}

/// Specifies the time, in UTC format, when the service takes a daily automated
/// snapshot of the specified Elasticsearch domain. Default value is
/// <code>0</code> hours.
///
/// @nodoc
class SnapshotOptions {
  /// Specifies the time, in UTC format, when the service takes a daily automated
  /// snapshot of the specified Elasticsearch domain. Default value is
  /// <code>0</code> hours.
  final int? automatedSnapshotStartHour;

  SnapshotOptions({
    this.automatedSnapshotStartHour,
  });

  factory SnapshotOptions.fromJson(Map<String, dynamic> json) {
    return SnapshotOptions(
      automatedSnapshotStartHour: json['AutomatedSnapshotStartHour'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final automatedSnapshotStartHour = this.automatedSnapshotStartHour;
    return {
      if (automatedSnapshotStartHour != null)
        'AutomatedSnapshotStartHour': automatedSnapshotStartHour,
    };
  }
}

/// Options to enable, disable, and specify the properties of EBS storage
/// volumes. For more information, see <a
/// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomain-configure-ebs"
/// target="_blank"> Configuring EBS-based Storage</a>.
///
/// @nodoc
class EBSOptions {
  /// Specifies whether EBS-based storage is enabled.
  final bool? eBSEnabled;

  /// Specifies the IOPS for Provisioned IOPS And GP3 EBS volume (SSD).
  final int? iops;

  /// Specifies the Throughput for GP3 EBS volume (SSD).
  final int? throughput;

  /// Integer to specify the size of an EBS volume.
  final int? volumeSize;

  /// Specifies the volume type for EBS-based storage.
  final VolumeType? volumeType;

  EBSOptions({
    this.eBSEnabled,
    this.iops,
    this.throughput,
    this.volumeSize,
    this.volumeType,
  });

  factory EBSOptions.fromJson(Map<String, dynamic> json) {
    return EBSOptions(
      eBSEnabled: json['EBSEnabled'] as bool?,
      iops: json['Iops'] as int?,
      throughput: json['Throughput'] as int?,
      volumeSize: json['VolumeSize'] as int?,
      volumeType: (json['VolumeType'] as String?)?.let(VolumeType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final eBSEnabled = this.eBSEnabled;
    final iops = this.iops;
    final throughput = this.throughput;
    final volumeSize = this.volumeSize;
    final volumeType = this.volumeType;
    return {
      if (eBSEnabled != null) 'EBSEnabled': eBSEnabled,
      if (iops != null) 'Iops': iops,
      if (throughput != null) 'Throughput': throughput,
      if (volumeSize != null) 'VolumeSize': volumeSize,
      if (volumeType != null) 'VolumeType': volumeType.value,
    };
  }
}

/// The type of EBS volume, standard, gp2, gp3 or io1. See <a
/// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomain-configure-ebs"
/// target="_blank">Configuring EBS-based Storage</a>for more information.
///
/// @nodoc
class VolumeType {
  static const standard = VolumeType._('standard');
  static const gp2 = VolumeType._('gp2');
  static const io1 = VolumeType._('io1');
  static const gp3 = VolumeType._('gp3');

  final String value;

  const VolumeType._(this.value);

  static const values = [standard, gp2, io1, gp3];

  static VolumeType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => VolumeType._(value));

  @override
  bool operator ==(other) => other is VolumeType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Specifies the configuration for the domain cluster, such as the type and
/// number of instances.
///
/// @nodoc
class ElasticsearchClusterConfig {
  /// Specifies the <code>ColdStorageOptions</code> config for Elasticsearch
  /// Domain
  final ColdStorageOptions? coldStorageOptions;

  /// Total number of dedicated master nodes, active and on standby, for the
  /// cluster.
  final int? dedicatedMasterCount;

  /// A boolean value to indicate whether a dedicated master node is enabled. See
  /// <a
  /// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-managedomains.html#es-managedomains-dedicatedmasternodes"
  /// target="_blank">About Dedicated Master Nodes</a> for more information.
  final bool? dedicatedMasterEnabled;

  /// The instance type for a dedicated master node.
  final ESPartitionInstanceType? dedicatedMasterType;

  /// The number of instances in the specified domain cluster.
  final int? instanceCount;

  /// The instance type for an Elasticsearch cluster. UltraWarm instance types are
  /// not supported for data instances.
  final ESPartitionInstanceType? instanceType;

  /// The number of warm nodes in the cluster.
  final int? warmCount;

  /// True to enable warm storage.
  final bool? warmEnabled;

  /// The instance type for the Elasticsearch cluster's warm nodes.
  final ESWarmPartitionInstanceType? warmType;

  /// Specifies the zone awareness configuration for a domain when zone awareness
  /// is enabled.
  final ZoneAwarenessConfig? zoneAwarenessConfig;

  /// A boolean value to indicate whether zone awareness is enabled. See <a
  /// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-managedomains.html#es-managedomains-zoneawareness"
  /// target="_blank">About Zone Awareness</a> for more information.
  final bool? zoneAwarenessEnabled;

  ElasticsearchClusterConfig({
    this.coldStorageOptions,
    this.dedicatedMasterCount,
    this.dedicatedMasterEnabled,
    this.dedicatedMasterType,
    this.instanceCount,
    this.instanceType,
    this.warmCount,
    this.warmEnabled,
    this.warmType,
    this.zoneAwarenessConfig,
    this.zoneAwarenessEnabled,
  });

  factory ElasticsearchClusterConfig.fromJson(Map<String, dynamic> json) {
    return ElasticsearchClusterConfig(
      coldStorageOptions: json['ColdStorageOptions'] != null
          ? ColdStorageOptions.fromJson(
              json['ColdStorageOptions'] as Map<String, dynamic>)
          : null,
      dedicatedMasterCount: json['DedicatedMasterCount'] as int?,
      dedicatedMasterEnabled: json['DedicatedMasterEnabled'] as bool?,
      dedicatedMasterType: (json['DedicatedMasterType'] as String?)
          ?.let(ESPartitionInstanceType.fromString),
      instanceCount: json['InstanceCount'] as int?,
      instanceType: (json['InstanceType'] as String?)
          ?.let(ESPartitionInstanceType.fromString),
      warmCount: json['WarmCount'] as int?,
      warmEnabled: json['WarmEnabled'] as bool?,
      warmType: (json['WarmType'] as String?)
          ?.let(ESWarmPartitionInstanceType.fromString),
      zoneAwarenessConfig: json['ZoneAwarenessConfig'] != null
          ? ZoneAwarenessConfig.fromJson(
              json['ZoneAwarenessConfig'] as Map<String, dynamic>)
          : null,
      zoneAwarenessEnabled: json['ZoneAwarenessEnabled'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final coldStorageOptions = this.coldStorageOptions;
    final dedicatedMasterCount = this.dedicatedMasterCount;
    final dedicatedMasterEnabled = this.dedicatedMasterEnabled;
    final dedicatedMasterType = this.dedicatedMasterType;
    final instanceCount = this.instanceCount;
    final instanceType = this.instanceType;
    final warmCount = this.warmCount;
    final warmEnabled = this.warmEnabled;
    final warmType = this.warmType;
    final zoneAwarenessConfig = this.zoneAwarenessConfig;
    final zoneAwarenessEnabled = this.zoneAwarenessEnabled;
    return {
      if (coldStorageOptions != null) 'ColdStorageOptions': coldStorageOptions,
      if (dedicatedMasterCount != null)
        'DedicatedMasterCount': dedicatedMasterCount,
      if (dedicatedMasterEnabled != null)
        'DedicatedMasterEnabled': dedicatedMasterEnabled,
      if (dedicatedMasterType != null)
        'DedicatedMasterType': dedicatedMasterType.value,
      if (instanceCount != null) 'InstanceCount': instanceCount,
      if (instanceType != null) 'InstanceType': instanceType.value,
      if (warmCount != null) 'WarmCount': warmCount,
      if (warmEnabled != null) 'WarmEnabled': warmEnabled,
      if (warmType != null) 'WarmType': warmType.value,
      if (zoneAwarenessConfig != null)
        'ZoneAwarenessConfig': zoneAwarenessConfig,
      if (zoneAwarenessEnabled != null)
        'ZoneAwarenessEnabled': zoneAwarenessEnabled,
    };
  }
}

/// @nodoc
class ESPartitionInstanceType {
  static const m3MediumElasticsearch =
      ESPartitionInstanceType._('m3.medium.elasticsearch');
  static const m3LargeElasticsearch =
      ESPartitionInstanceType._('m3.large.elasticsearch');
  static const m3XlargeElasticsearch =
      ESPartitionInstanceType._('m3.xlarge.elasticsearch');
  static const m3_2xlargeElasticsearch =
      ESPartitionInstanceType._('m3.2xlarge.elasticsearch');
  static const m4LargeElasticsearch =
      ESPartitionInstanceType._('m4.large.elasticsearch');
  static const m4XlargeElasticsearch =
      ESPartitionInstanceType._('m4.xlarge.elasticsearch');
  static const m4_2xlargeElasticsearch =
      ESPartitionInstanceType._('m4.2xlarge.elasticsearch');
  static const m4_4xlargeElasticsearch =
      ESPartitionInstanceType._('m4.4xlarge.elasticsearch');
  static const m4_10xlargeElasticsearch =
      ESPartitionInstanceType._('m4.10xlarge.elasticsearch');
  static const m5LargeElasticsearch =
      ESPartitionInstanceType._('m5.large.elasticsearch');
  static const m5XlargeElasticsearch =
      ESPartitionInstanceType._('m5.xlarge.elasticsearch');
  static const m5_2xlargeElasticsearch =
      ESPartitionInstanceType._('m5.2xlarge.elasticsearch');
  static const m5_4xlargeElasticsearch =
      ESPartitionInstanceType._('m5.4xlarge.elasticsearch');
  static const m5_12xlargeElasticsearch =
      ESPartitionInstanceType._('m5.12xlarge.elasticsearch');
  static const r5LargeElasticsearch =
      ESPartitionInstanceType._('r5.large.elasticsearch');
  static const r5XlargeElasticsearch =
      ESPartitionInstanceType._('r5.xlarge.elasticsearch');
  static const r5_2xlargeElasticsearch =
      ESPartitionInstanceType._('r5.2xlarge.elasticsearch');
  static const r5_4xlargeElasticsearch =
      ESPartitionInstanceType._('r5.4xlarge.elasticsearch');
  static const r5_12xlargeElasticsearch =
      ESPartitionInstanceType._('r5.12xlarge.elasticsearch');
  static const c5LargeElasticsearch =
      ESPartitionInstanceType._('c5.large.elasticsearch');
  static const c5XlargeElasticsearch =
      ESPartitionInstanceType._('c5.xlarge.elasticsearch');
  static const c5_2xlargeElasticsearch =
      ESPartitionInstanceType._('c5.2xlarge.elasticsearch');
  static const c5_4xlargeElasticsearch =
      ESPartitionInstanceType._('c5.4xlarge.elasticsearch');
  static const c5_9xlargeElasticsearch =
      ESPartitionInstanceType._('c5.9xlarge.elasticsearch');
  static const c5_18xlargeElasticsearch =
      ESPartitionInstanceType._('c5.18xlarge.elasticsearch');
  static const ultrawarm1MediumElasticsearch =
      ESPartitionInstanceType._('ultrawarm1.medium.elasticsearch');
  static const ultrawarm1LargeElasticsearch =
      ESPartitionInstanceType._('ultrawarm1.large.elasticsearch');
  static const t2MicroElasticsearch =
      ESPartitionInstanceType._('t2.micro.elasticsearch');
  static const t2SmallElasticsearch =
      ESPartitionInstanceType._('t2.small.elasticsearch');
  static const t2MediumElasticsearch =
      ESPartitionInstanceType._('t2.medium.elasticsearch');
  static const r3LargeElasticsearch =
      ESPartitionInstanceType._('r3.large.elasticsearch');
  static const r3XlargeElasticsearch =
      ESPartitionInstanceType._('r3.xlarge.elasticsearch');
  static const r3_2xlargeElasticsearch =
      ESPartitionInstanceType._('r3.2xlarge.elasticsearch');
  static const r3_4xlargeElasticsearch =
      ESPartitionInstanceType._('r3.4xlarge.elasticsearch');
  static const r3_8xlargeElasticsearch =
      ESPartitionInstanceType._('r3.8xlarge.elasticsearch');
  static const i2XlargeElasticsearch =
      ESPartitionInstanceType._('i2.xlarge.elasticsearch');
  static const i2_2xlargeElasticsearch =
      ESPartitionInstanceType._('i2.2xlarge.elasticsearch');
  static const d2XlargeElasticsearch =
      ESPartitionInstanceType._('d2.xlarge.elasticsearch');
  static const d2_2xlargeElasticsearch =
      ESPartitionInstanceType._('d2.2xlarge.elasticsearch');
  static const d2_4xlargeElasticsearch =
      ESPartitionInstanceType._('d2.4xlarge.elasticsearch');
  static const d2_8xlargeElasticsearch =
      ESPartitionInstanceType._('d2.8xlarge.elasticsearch');
  static const c4LargeElasticsearch =
      ESPartitionInstanceType._('c4.large.elasticsearch');
  static const c4XlargeElasticsearch =
      ESPartitionInstanceType._('c4.xlarge.elasticsearch');
  static const c4_2xlargeElasticsearch =
      ESPartitionInstanceType._('c4.2xlarge.elasticsearch');
  static const c4_4xlargeElasticsearch =
      ESPartitionInstanceType._('c4.4xlarge.elasticsearch');
  static const c4_8xlargeElasticsearch =
      ESPartitionInstanceType._('c4.8xlarge.elasticsearch');
  static const r4LargeElasticsearch =
      ESPartitionInstanceType._('r4.large.elasticsearch');
  static const r4XlargeElasticsearch =
      ESPartitionInstanceType._('r4.xlarge.elasticsearch');
  static const r4_2xlargeElasticsearch =
      ESPartitionInstanceType._('r4.2xlarge.elasticsearch');
  static const r4_4xlargeElasticsearch =
      ESPartitionInstanceType._('r4.4xlarge.elasticsearch');
  static const r4_8xlargeElasticsearch =
      ESPartitionInstanceType._('r4.8xlarge.elasticsearch');
  static const r4_16xlargeElasticsearch =
      ESPartitionInstanceType._('r4.16xlarge.elasticsearch');
  static const i3LargeElasticsearch =
      ESPartitionInstanceType._('i3.large.elasticsearch');
  static const i3XlargeElasticsearch =
      ESPartitionInstanceType._('i3.xlarge.elasticsearch');
  static const i3_2xlargeElasticsearch =
      ESPartitionInstanceType._('i3.2xlarge.elasticsearch');
  static const i3_4xlargeElasticsearch =
      ESPartitionInstanceType._('i3.4xlarge.elasticsearch');
  static const i3_8xlargeElasticsearch =
      ESPartitionInstanceType._('i3.8xlarge.elasticsearch');
  static const i3_16xlargeElasticsearch =
      ESPartitionInstanceType._('i3.16xlarge.elasticsearch');

  final String value;

  const ESPartitionInstanceType._(this.value);

  static const values = [
    m3MediumElasticsearch,
    m3LargeElasticsearch,
    m3XlargeElasticsearch,
    m3_2xlargeElasticsearch,
    m4LargeElasticsearch,
    m4XlargeElasticsearch,
    m4_2xlargeElasticsearch,
    m4_4xlargeElasticsearch,
    m4_10xlargeElasticsearch,
    m5LargeElasticsearch,
    m5XlargeElasticsearch,
    m5_2xlargeElasticsearch,
    m5_4xlargeElasticsearch,
    m5_12xlargeElasticsearch,
    r5LargeElasticsearch,
    r5XlargeElasticsearch,
    r5_2xlargeElasticsearch,
    r5_4xlargeElasticsearch,
    r5_12xlargeElasticsearch,
    c5LargeElasticsearch,
    c5XlargeElasticsearch,
    c5_2xlargeElasticsearch,
    c5_4xlargeElasticsearch,
    c5_9xlargeElasticsearch,
    c5_18xlargeElasticsearch,
    ultrawarm1MediumElasticsearch,
    ultrawarm1LargeElasticsearch,
    t2MicroElasticsearch,
    t2SmallElasticsearch,
    t2MediumElasticsearch,
    r3LargeElasticsearch,
    r3XlargeElasticsearch,
    r3_2xlargeElasticsearch,
    r3_4xlargeElasticsearch,
    r3_8xlargeElasticsearch,
    i2XlargeElasticsearch,
    i2_2xlargeElasticsearch,
    d2XlargeElasticsearch,
    d2_2xlargeElasticsearch,
    d2_4xlargeElasticsearch,
    d2_8xlargeElasticsearch,
    c4LargeElasticsearch,
    c4XlargeElasticsearch,
    c4_2xlargeElasticsearch,
    c4_4xlargeElasticsearch,
    c4_8xlargeElasticsearch,
    r4LargeElasticsearch,
    r4XlargeElasticsearch,
    r4_2xlargeElasticsearch,
    r4_4xlargeElasticsearch,
    r4_8xlargeElasticsearch,
    r4_16xlargeElasticsearch,
    i3LargeElasticsearch,
    i3XlargeElasticsearch,
    i3_2xlargeElasticsearch,
    i3_4xlargeElasticsearch,
    i3_8xlargeElasticsearch,
    i3_16xlargeElasticsearch
  ];

  static ESPartitionInstanceType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ESPartitionInstanceType._(value));

  @override
  bool operator ==(other) =>
      other is ESPartitionInstanceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Specifies the zone awareness configuration for the domain cluster, such as
/// the number of availability zones.
///
/// @nodoc
class ZoneAwarenessConfig {
  /// An integer value to indicate the number of availability zones for a domain
  /// when zone awareness is enabled. This should be equal to number of subnets if
  /// VPC endpoints is enabled
  final int? availabilityZoneCount;

  ZoneAwarenessConfig({
    this.availabilityZoneCount,
  });

  factory ZoneAwarenessConfig.fromJson(Map<String, dynamic> json) {
    return ZoneAwarenessConfig(
      availabilityZoneCount: json['AvailabilityZoneCount'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final availabilityZoneCount = this.availabilityZoneCount;
    return {
      if (availabilityZoneCount != null)
        'AvailabilityZoneCount': availabilityZoneCount,
    };
  }
}

/// @nodoc
class ESWarmPartitionInstanceType {
  static const ultrawarm1MediumElasticsearch =
      ESWarmPartitionInstanceType._('ultrawarm1.medium.elasticsearch');
  static const ultrawarm1LargeElasticsearch =
      ESWarmPartitionInstanceType._('ultrawarm1.large.elasticsearch');

  final String value;

  const ESWarmPartitionInstanceType._(this.value);

  static const values = [
    ultrawarm1MediumElasticsearch,
    ultrawarm1LargeElasticsearch
  ];

  static ESWarmPartitionInstanceType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ESWarmPartitionInstanceType._(value));

  @override
  bool operator ==(other) =>
      other is ESWarmPartitionInstanceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Specifies the configuration for cold storage options such as enabled
///
/// @nodoc
class ColdStorageOptions {
  /// Enable cold storage option. Accepted values true or false
  final bool enabled;

  ColdStorageOptions({
    required this.enabled,
  });

  factory ColdStorageOptions.fromJson(Map<String, dynamic> json) {
    return ColdStorageOptions(
      enabled: (json['Enabled'] as bool?) ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    final enabled = this.enabled;
    return {
      'Enabled': enabled,
    };
  }
}

/// Specifies the advanced security configuration: whether advanced security is
/// enabled, whether the internal database option is enabled, master username
/// and password (if internal database is enabled), and master user ARN (if IAM
/// is enabled).
///
/// @nodoc
class AdvancedSecurityOptionsInput {
  /// True if Anonymous auth is enabled. Anonymous auth can be enabled only when
  /// AdvancedSecurity is enabled on existing domains.
  final bool? anonymousAuthEnabled;

  /// True if advanced security is enabled.
  final bool? enabled;

  /// True if the internal user database is enabled.
  final bool? internalUserDatabaseEnabled;

  /// Credentials for the master user: username and password, ARN, or both.
  final MasterUserOptions? masterUserOptions;

  /// Specifies the SAML application configuration for the domain.
  final SAMLOptionsInput? sAMLOptions;

  AdvancedSecurityOptionsInput({
    this.anonymousAuthEnabled,
    this.enabled,
    this.internalUserDatabaseEnabled,
    this.masterUserOptions,
    this.sAMLOptions,
  });

  Map<String, dynamic> toJson() {
    final anonymousAuthEnabled = this.anonymousAuthEnabled;
    final enabled = this.enabled;
    final internalUserDatabaseEnabled = this.internalUserDatabaseEnabled;
    final masterUserOptions = this.masterUserOptions;
    final sAMLOptions = this.sAMLOptions;
    return {
      if (anonymousAuthEnabled != null)
        'AnonymousAuthEnabled': anonymousAuthEnabled,
      if (enabled != null) 'Enabled': enabled,
      if (internalUserDatabaseEnabled != null)
        'InternalUserDatabaseEnabled': internalUserDatabaseEnabled,
      if (masterUserOptions != null) 'MasterUserOptions': masterUserOptions,
      if (sAMLOptions != null) 'SAMLOptions': sAMLOptions,
    };
  }
}

/// Specifies the automated snapshot pause request options for the domain.
/// <important>
/// Suspending snapshots reduces data protection. You cannot restore your domain
/// to points in time when snapshots are suspended. Use this feature only for
/// short-term operational needs such as migrations or maintenance windows.
/// </important>
/// Maximum suspension duration: 3 days.
///
/// @nodoc
class AutomatedSnapshotPauseRequestOptions {
  /// Whether to enable or disable automated snapshot pause for the domain.
  final bool enabled;

  /// The timestamp at which the automated snapshot pause should end. The maximum
  /// allowed duration between <code>StartTime</code> and <code>EndTime</code> is
  /// 3 days.
  final DateTime? endTime;

  /// The timestamp at which the automated snapshot pause should begin.
  final DateTime? startTime;

  AutomatedSnapshotPauseRequestOptions({
    required this.enabled,
    this.endTime,
    this.startTime,
  });

  Map<String, dynamic> toJson() {
    final enabled = this.enabled;
    final endTime = this.endTime;
    final startTime = this.startTime;
    return {
      'Enabled': enabled,
      if (endTime != null) 'EndTime': unixTimestampToJson(endTime),
      if (startTime != null) 'StartTime': unixTimestampToJson(startTime),
    };
  }
}

/// Credentials for the master user: username and password, ARN, or both.
///
/// @nodoc
class MasterUserOptions {
  /// ARN for the master user (if IAM is enabled).
  final String? masterUserARN;

  /// The master user's username, which is stored in the Amazon Elasticsearch
  /// Service domain's internal database.
  final String? masterUserName;

  /// The master user's password, which is stored in the Amazon Elasticsearch
  /// Service domain's internal database.
  final String? masterUserPassword;

  MasterUserOptions({
    this.masterUserARN,
    this.masterUserName,
    this.masterUserPassword,
  });

  Map<String, dynamic> toJson() {
    final masterUserARN = this.masterUserARN;
    final masterUserName = this.masterUserName;
    final masterUserPassword = this.masterUserPassword;
    return {
      if (masterUserARN != null) 'MasterUserARN': masterUserARN,
      if (masterUserName != null) 'MasterUserName': masterUserName,
      if (masterUserPassword != null) 'MasterUserPassword': masterUserPassword,
    };
  }
}

/// Specifies the SAML application configuration for the domain.
///
/// @nodoc
class SAMLOptionsInput {
  /// True if SAML is enabled.
  final bool? enabled;

  /// Specifies the SAML Identity Provider's information.
  final SAMLIdp? idp;

  /// The backend role to which the SAML master user is mapped to.
  final String? masterBackendRole;

  /// The SAML master username, which is stored in the Amazon Elasticsearch
  /// Service domain's internal database.
  final String? masterUserName;

  /// The key to use for matching the SAML Roles attribute.
  final String? rolesKey;

  /// The duration, in minutes, after which a user session becomes inactive.
  /// Acceptable values are between 1 and 1440, and the default value is 60.
  final int? sessionTimeoutMinutes;

  /// The key to use for matching the SAML Subject attribute.
  final String? subjectKey;

  SAMLOptionsInput({
    this.enabled,
    this.idp,
    this.masterBackendRole,
    this.masterUserName,
    this.rolesKey,
    this.sessionTimeoutMinutes,
    this.subjectKey,
  });

  Map<String, dynamic> toJson() {
    final enabled = this.enabled;
    final idp = this.idp;
    final masterBackendRole = this.masterBackendRole;
    final masterUserName = this.masterUserName;
    final rolesKey = this.rolesKey;
    final sessionTimeoutMinutes = this.sessionTimeoutMinutes;
    final subjectKey = this.subjectKey;
    return {
      if (enabled != null) 'Enabled': enabled,
      if (idp != null) 'Idp': idp,
      if (masterBackendRole != null) 'MasterBackendRole': masterBackendRole,
      if (masterUserName != null) 'MasterUserName': masterUserName,
      if (rolesKey != null) 'RolesKey': rolesKey,
      if (sessionTimeoutMinutes != null)
        'SessionTimeoutMinutes': sessionTimeoutMinutes,
      if (subjectKey != null) 'SubjectKey': subjectKey,
    };
  }
}

/// The current options of an Elasticsearch domain service software options.
///
/// @nodoc
class ServiceSoftwareOptions {
  /// Timestamp, in Epoch time, until which you can manually request a service
  /// software update. After this date, we automatically update your service
  /// software.
  final DateTime? automatedUpdateDate;

  /// <code>True</code> if you are able to cancel your service software version
  /// update. <code>False</code> if you are not able to cancel your service
  /// software version.
  final bool? cancellable;

  /// The current service software version that is present on the domain.
  final String? currentVersion;

  /// The description of the <code>UpdateStatus</code>.
  final String? description;

  /// The new service software version if one is available.
  final String? newVersion;

  /// <code>True</code> if a service software is never automatically updated.
  /// <code>False</code> if a service software is automatically updated after
  /// <code>AutomatedUpdateDate</code>.
  final bool? optionalDeployment;

  /// <code>True</code> if you are able to update you service software version.
  /// <code>False</code> if you are not able to update your service software
  /// version.
  final bool? updateAvailable;

  /// The status of your service software update. This field can take the
  /// following values: <code>ELIGIBLE</code>, <code>PENDING_UPDATE</code>,
  /// <code>IN_PROGRESS</code>, <code>COMPLETED</code>, and
  /// <code>NOT_ELIGIBLE</code>.
  final DeploymentStatus? updateStatus;

  ServiceSoftwareOptions({
    this.automatedUpdateDate,
    this.cancellable,
    this.currentVersion,
    this.description,
    this.newVersion,
    this.optionalDeployment,
    this.updateAvailable,
    this.updateStatus,
  });

  factory ServiceSoftwareOptions.fromJson(Map<String, dynamic> json) {
    return ServiceSoftwareOptions(
      automatedUpdateDate: timeStampFromJson(json['AutomatedUpdateDate']),
      cancellable: json['Cancellable'] as bool?,
      currentVersion: json['CurrentVersion'] as String?,
      description: json['Description'] as String?,
      newVersion: json['NewVersion'] as String?,
      optionalDeployment: json['OptionalDeployment'] as bool?,
      updateAvailable: json['UpdateAvailable'] as bool?,
      updateStatus:
          (json['UpdateStatus'] as String?)?.let(DeploymentStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final automatedUpdateDate = this.automatedUpdateDate;
    final cancellable = this.cancellable;
    final currentVersion = this.currentVersion;
    final description = this.description;
    final newVersion = this.newVersion;
    final optionalDeployment = this.optionalDeployment;
    final updateAvailable = this.updateAvailable;
    final updateStatus = this.updateStatus;
    return {
      if (automatedUpdateDate != null)
        'AutomatedUpdateDate': unixTimestampToJson(automatedUpdateDate),
      if (cancellable != null) 'Cancellable': cancellable,
      if (currentVersion != null) 'CurrentVersion': currentVersion,
      if (description != null) 'Description': description,
      if (newVersion != null) 'NewVersion': newVersion,
      if (optionalDeployment != null) 'OptionalDeployment': optionalDeployment,
      if (updateAvailable != null) 'UpdateAvailable': updateAvailable,
      if (updateStatus != null) 'UpdateStatus': updateStatus.value,
    };
  }
}

/// @nodoc
class DeploymentStatus {
  static const pendingUpdate = DeploymentStatus._('PENDING_UPDATE');
  static const inProgress = DeploymentStatus._('IN_PROGRESS');
  static const completed = DeploymentStatus._('COMPLETED');
  static const notEligible = DeploymentStatus._('NOT_ELIGIBLE');
  static const eligible = DeploymentStatus._('ELIGIBLE');

  final String value;

  const DeploymentStatus._(this.value);

  static const values = [
    pendingUpdate,
    inProgress,
    completed,
    notEligible,
    eligible
  ];

  static DeploymentStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DeploymentStatus._(value));

  @override
  bool operator ==(other) => other is DeploymentStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Specifies details of an inbound connection.
///
/// @nodoc
class InboundCrossClusterSearchConnection {
  /// Specifies the <code><a>InboundCrossClusterSearchConnectionStatus</a></code>
  /// for the outbound connection.
  final InboundCrossClusterSearchConnectionStatus? connectionStatus;

  /// Specifies the connection id for the inbound cross-cluster search connection.
  final String? crossClusterSearchConnectionId;

  /// Specifies the <code><a>DomainInformation</a></code> for the destination
  /// Elasticsearch domain.
  final DomainInformation? destinationDomainInfo;

  /// Specifies the <code><a>DomainInformation</a></code> for the source
  /// Elasticsearch domain.
  final DomainInformation? sourceDomainInfo;

  InboundCrossClusterSearchConnection({
    this.connectionStatus,
    this.crossClusterSearchConnectionId,
    this.destinationDomainInfo,
    this.sourceDomainInfo,
  });

  factory InboundCrossClusterSearchConnection.fromJson(
      Map<String, dynamic> json) {
    return InboundCrossClusterSearchConnection(
      connectionStatus: json['ConnectionStatus'] != null
          ? InboundCrossClusterSearchConnectionStatus.fromJson(
              json['ConnectionStatus'] as Map<String, dynamic>)
          : null,
      crossClusterSearchConnectionId:
          json['CrossClusterSearchConnectionId'] as String?,
      destinationDomainInfo: json['DestinationDomainInfo'] != null
          ? DomainInformation.fromJson(
              json['DestinationDomainInfo'] as Map<String, dynamic>)
          : null,
      sourceDomainInfo: json['SourceDomainInfo'] != null
          ? DomainInformation.fromJson(
              json['SourceDomainInfo'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final connectionStatus = this.connectionStatus;
    final crossClusterSearchConnectionId = this.crossClusterSearchConnectionId;
    final destinationDomainInfo = this.destinationDomainInfo;
    final sourceDomainInfo = this.sourceDomainInfo;
    return {
      if (connectionStatus != null) 'ConnectionStatus': connectionStatus,
      if (crossClusterSearchConnectionId != null)
        'CrossClusterSearchConnectionId': crossClusterSearchConnectionId,
      if (destinationDomainInfo != null)
        'DestinationDomainInfo': destinationDomainInfo,
      if (sourceDomainInfo != null) 'SourceDomainInfo': sourceDomainInfo,
    };
  }
}

/// @nodoc
class DomainInformation {
  final String domainName;
  final String? ownerId;
  final String? region;

  DomainInformation({
    required this.domainName,
    this.ownerId,
    this.region,
  });

  factory DomainInformation.fromJson(Map<String, dynamic> json) {
    return DomainInformation(
      domainName: (json['DomainName'] as String?) ?? '',
      ownerId: json['OwnerId'] as String?,
      region: json['Region'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final domainName = this.domainName;
    final ownerId = this.ownerId;
    final region = this.region;
    return {
      'DomainName': domainName,
      if (ownerId != null) 'OwnerId': ownerId,
      if (region != null) 'Region': region,
    };
  }
}

/// Specifies the coonection status of an inbound cross-cluster search
/// connection.
///
/// @nodoc
class InboundCrossClusterSearchConnectionStatus {
  /// Specifies verbose information for the inbound connection status.
  final String? message;

  /// The state code for inbound connection. This can be one of the following:
  ///
  /// <ul>
  /// <li>PENDING_ACCEPTANCE: Inbound connection is not yet accepted by
  /// destination domain owner.</li>
  /// <li>APPROVED: Inbound connection is pending acceptance by destination domain
  /// owner.</li>
  /// <li>REJECTING: Inbound connection rejection is in process.</li>
  /// <li>REJECTED: Inbound connection is rejected.</li>
  /// <li>DELETING: Inbound connection deletion is in progress.</li>
  /// <li>DELETED: Inbound connection is deleted and cannot be used further.</li>
  /// </ul>
  final InboundCrossClusterSearchConnectionStatusCode? statusCode;

  InboundCrossClusterSearchConnectionStatus({
    this.message,
    this.statusCode,
  });

  factory InboundCrossClusterSearchConnectionStatus.fromJson(
      Map<String, dynamic> json) {
    return InboundCrossClusterSearchConnectionStatus(
      message: json['Message'] as String?,
      statusCode: (json['StatusCode'] as String?)
          ?.let(InboundCrossClusterSearchConnectionStatusCode.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final message = this.message;
    final statusCode = this.statusCode;
    return {
      if (message != null) 'Message': message,
      if (statusCode != null) 'StatusCode': statusCode.value,
    };
  }
}

/// @nodoc
class InboundCrossClusterSearchConnectionStatusCode {
  static const pendingAcceptance =
      InboundCrossClusterSearchConnectionStatusCode._('PENDING_ACCEPTANCE');
  static const approved =
      InboundCrossClusterSearchConnectionStatusCode._('APPROVED');
  static const rejecting =
      InboundCrossClusterSearchConnectionStatusCode._('REJECTING');
  static const rejected =
      InboundCrossClusterSearchConnectionStatusCode._('REJECTED');
  static const deleting =
      InboundCrossClusterSearchConnectionStatusCode._('DELETING');
  static const deleted =
      InboundCrossClusterSearchConnectionStatusCode._('DELETED');

  final String value;

  const InboundCrossClusterSearchConnectionStatusCode._(this.value);

  static const values = [
    pendingAcceptance,
    approved,
    rejecting,
    rejected,
    deleting,
    deleted
  ];

  static InboundCrossClusterSearchConnectionStatusCode fromString(
          String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => InboundCrossClusterSearchConnectionStatusCode._(value));

  @override
  bool operator ==(other) =>
      other is InboundCrossClusterSearchConnectionStatusCode &&
      other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Summary information for an Amazon OpenSearch Service-managed VPC endpoint.
///
/// @nodoc
class VpcEndpointSummary {
  /// The Amazon Resource Name (ARN) of the domain associated with the endpoint.
  final String? domainArn;

  /// The current status of the endpoint.
  final VpcEndpointStatus? status;

  /// The unique identifier of the endpoint.
  final String? vpcEndpointId;

  /// The creator of the endpoint.
  final String? vpcEndpointOwner;

  VpcEndpointSummary({
    this.domainArn,
    this.status,
    this.vpcEndpointId,
    this.vpcEndpointOwner,
  });

  factory VpcEndpointSummary.fromJson(Map<String, dynamic> json) {
    return VpcEndpointSummary(
      domainArn: json['DomainArn'] as String?,
      status: (json['Status'] as String?)?.let(VpcEndpointStatus.fromString),
      vpcEndpointId: json['VpcEndpointId'] as String?,
      vpcEndpointOwner: json['VpcEndpointOwner'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final domainArn = this.domainArn;
    final status = this.status;
    final vpcEndpointId = this.vpcEndpointId;
    final vpcEndpointOwner = this.vpcEndpointOwner;
    return {
      if (domainArn != null) 'DomainArn': domainArn,
      if (status != null) 'Status': status.value,
      if (vpcEndpointId != null) 'VpcEndpointId': vpcEndpointId,
      if (vpcEndpointOwner != null) 'VpcEndpointOwner': vpcEndpointOwner,
    };
  }
}

/// Information about an account or service that has access to an Amazon
/// OpenSearch Service domain through the use of an interface VPC endpoint.
///
/// @nodoc
class AuthorizedPrincipal {
  /// The IAM principal that is allowed access to the domain.
  final String? principal;

  /// The type of principal.
  final PrincipalType? principalType;

  AuthorizedPrincipal({
    this.principal,
    this.principalType,
  });

  factory AuthorizedPrincipal.fromJson(Map<String, dynamic> json) {
    return AuthorizedPrincipal(
      principal: json['Principal'] as String?,
      principalType:
          (json['PrincipalType'] as String?)?.let(PrincipalType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final principal = this.principal;
    final principalType = this.principalType;
    return {
      if (principal != null) 'Principal': principal,
      if (principalType != null) 'PrincipalType': principalType.value,
    };
  }
}

/// Specifies the type of AWS account permitted to manage VPC endpoints.:
/// <ul>
/// <li>AWS_ACCOUNT: Indicates that the account is owned by an AWS user.</li>
/// <li>AWS_SERVICE: Indicates the the account is owned by an AWS service.</li>
/// </ul>
///
/// @nodoc
class PrincipalType {
  static const awsAccount = PrincipalType._('AWS_ACCOUNT');
  static const awsService = PrincipalType._('AWS_SERVICE');

  final String value;

  const PrincipalType._(this.value);

  static const values = [awsAccount, awsService];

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

/// Specifies a key value pair for a resource tag.
///
/// @nodoc
class Tag {
  /// Specifies the <code>TagKey</code>, the name of the tag. Tag keys must be
  /// unique for the Elasticsearch domain to which they are attached.
  final String key;

  /// Specifies the <code>TagValue</code>, the value assigned to the corresponding
  /// tag key. Tag values can be null and do not have to be unique in a tag set.
  /// For example, you can have a key value pair in a tag set of <code>project :
  /// Trinity</code> and <code>cost-center : Trinity</code>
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

/// Information on a package that is associated with a domain.
///
/// @nodoc
class DomainPackageDetails {
  /// Name of the domain you've associated a package with.
  final String? domainName;

  /// State of the association. Values are
  /// ASSOCIATING/ASSOCIATION_FAILED/ACTIVE/DISSOCIATING/DISSOCIATION_FAILED.
  final DomainPackageStatus? domainPackageStatus;

  /// Additional information if the package is in an error state. Null otherwise.
  final ErrorDetails? errorDetails;

  /// Timestamp of the most-recent update to the association status.
  final DateTime? lastUpdated;

  /// Internal ID of the package.
  final String? packageID;

  /// User specified name of the package.
  final String? packageName;

  /// Currently supports only TXT-DICTIONARY.
  final PackageType? packageType;
  final String? packageVersion;

  /// The relative path on Amazon ES nodes, which can be used as synonym_path when
  /// the package is synonym file.
  final String? referencePath;

  DomainPackageDetails({
    this.domainName,
    this.domainPackageStatus,
    this.errorDetails,
    this.lastUpdated,
    this.packageID,
    this.packageName,
    this.packageType,
    this.packageVersion,
    this.referencePath,
  });

  factory DomainPackageDetails.fromJson(Map<String, dynamic> json) {
    return DomainPackageDetails(
      domainName: json['DomainName'] as String?,
      domainPackageStatus: (json['DomainPackageStatus'] as String?)
          ?.let(DomainPackageStatus.fromString),
      errorDetails: json['ErrorDetails'] != null
          ? ErrorDetails.fromJson(json['ErrorDetails'] as Map<String, dynamic>)
          : null,
      lastUpdated: timeStampFromJson(json['LastUpdated']),
      packageID: json['PackageID'] as String?,
      packageName: json['PackageName'] as String?,
      packageType:
          (json['PackageType'] as String?)?.let(PackageType.fromString),
      packageVersion: json['PackageVersion'] as String?,
      referencePath: json['ReferencePath'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final domainName = this.domainName;
    final domainPackageStatus = this.domainPackageStatus;
    final errorDetails = this.errorDetails;
    final lastUpdated = this.lastUpdated;
    final packageID = this.packageID;
    final packageName = this.packageName;
    final packageType = this.packageType;
    final packageVersion = this.packageVersion;
    final referencePath = this.referencePath;
    return {
      if (domainName != null) 'DomainName': domainName,
      if (domainPackageStatus != null)
        'DomainPackageStatus': domainPackageStatus.value,
      if (errorDetails != null) 'ErrorDetails': errorDetails,
      if (lastUpdated != null) 'LastUpdated': unixTimestampToJson(lastUpdated),
      if (packageID != null) 'PackageID': packageID,
      if (packageName != null) 'PackageName': packageName,
      if (packageType != null) 'PackageType': packageType.value,
      if (packageVersion != null) 'PackageVersion': packageVersion,
      if (referencePath != null) 'ReferencePath': referencePath,
    };
  }
}

/// @nodoc
class DomainPackageStatus {
  static const associating = DomainPackageStatus._('ASSOCIATING');
  static const associationFailed = DomainPackageStatus._('ASSOCIATION_FAILED');
  static const active = DomainPackageStatus._('ACTIVE');
  static const dissociating = DomainPackageStatus._('DISSOCIATING');
  static const dissociationFailed =
      DomainPackageStatus._('DISSOCIATION_FAILED');

  final String value;

  const DomainPackageStatus._(this.value);

  static const values = [
    associating,
    associationFailed,
    active,
    dissociating,
    dissociationFailed
  ];

  static DomainPackageStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DomainPackageStatus._(value));

  @override
  bool operator ==(other) =>
      other is DomainPackageStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class DomainInfo {
  /// Specifies the <code>DomainName</code>.
  final String? domainName;

  /// Specifies the <code>EngineType</code> of the domain.
  final EngineType? engineType;

  DomainInfo({
    this.domainName,
    this.engineType,
  });

  factory DomainInfo.fromJson(Map<String, dynamic> json) {
    return DomainInfo(
      domainName: json['DomainName'] as String?,
      engineType: (json['EngineType'] as String?)?.let(EngineType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final domainName = this.domainName;
    final engineType = this.engineType;
    return {
      if (domainName != null) 'DomainName': domainName,
      if (engineType != null) 'EngineType': engineType.value,
    };
  }
}

/// @nodoc
class EngineType {
  static const openSearch = EngineType._('OpenSearch');
  static const elasticsearch = EngineType._('Elasticsearch');

  final String value;

  const EngineType._(this.value);

  static const values = [openSearch, elasticsearch];

  static EngineType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => EngineType._(value));

  @override
  bool operator ==(other) => other is EngineType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class UpgradeStep {
  static const preUpgradeCheck = UpgradeStep._('PRE_UPGRADE_CHECK');
  static const snapshot = UpgradeStep._('SNAPSHOT');
  static const upgrade = UpgradeStep._('UPGRADE');

  final String value;

  const UpgradeStep._(this.value);

  static const values = [preUpgradeCheck, snapshot, upgrade];

  static UpgradeStep fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => UpgradeStep._(value));

  @override
  bool operator ==(other) => other is UpgradeStep && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class UpgradeStatus {
  static const inProgress = UpgradeStatus._('IN_PROGRESS');
  static const succeeded = UpgradeStatus._('SUCCEEDED');
  static const succeededWithIssues = UpgradeStatus._('SUCCEEDED_WITH_ISSUES');
  static const failed = UpgradeStatus._('FAILED');

  final String value;

  const UpgradeStatus._(this.value);

  static const values = [inProgress, succeeded, succeededWithIssues, failed];

  static UpgradeStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => UpgradeStatus._(value));

  @override
  bool operator ==(other) => other is UpgradeStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// History of the last 10 Upgrades and Upgrade Eligibility Checks.
///
/// @nodoc
class UpgradeHistory {
  /// UTC Timestamp at which the Upgrade API call was made in
  /// "yyyy-MM-ddTHH:mm:ssZ" format.
  final DateTime? startTimestamp;

  /// A list of <code> <a>UpgradeStepItem</a> </code> s representing information
  /// about each step performed as pard of a specific Upgrade or Upgrade
  /// Eligibility Check.
  final List<UpgradeStepItem>? stepsList;

  /// A string that describes the update briefly
  final String? upgradeName;

  /// The overall status of the update. The status can take one of the following
  /// values:
  /// <ul>
  /// <li>In Progress</li>
  /// <li>Succeeded</li>
  /// <li>Succeeded with Issues</li>
  /// <li>Failed</li>
  /// </ul>
  final UpgradeStatus? upgradeStatus;

  UpgradeHistory({
    this.startTimestamp,
    this.stepsList,
    this.upgradeName,
    this.upgradeStatus,
  });

  factory UpgradeHistory.fromJson(Map<String, dynamic> json) {
    return UpgradeHistory(
      startTimestamp: timeStampFromJson(json['StartTimestamp']),
      stepsList: (json['StepsList'] as List?)
          ?.nonNulls
          .map((e) => UpgradeStepItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      upgradeName: json['UpgradeName'] as String?,
      upgradeStatus:
          (json['UpgradeStatus'] as String?)?.let(UpgradeStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final startTimestamp = this.startTimestamp;
    final stepsList = this.stepsList;
    final upgradeName = this.upgradeName;
    final upgradeStatus = this.upgradeStatus;
    return {
      if (startTimestamp != null)
        'StartTimestamp': unixTimestampToJson(startTimestamp),
      if (stepsList != null) 'StepsList': stepsList,
      if (upgradeName != null) 'UpgradeName': upgradeName,
      if (upgradeStatus != null) 'UpgradeStatus': upgradeStatus.value,
    };
  }
}

/// Represents a single step of the Upgrade or Upgrade Eligibility Check
/// workflow.
///
/// @nodoc
class UpgradeStepItem {
  /// A list of strings containing detailed information about the errors
  /// encountered in a particular step.
  final List<String>? issues;

  /// The Floating point value representing progress percentage of a particular
  /// step.
  final double? progressPercent;

  /// Represents one of 3 steps that an Upgrade or Upgrade Eligibility Check does
  /// through:
  /// <ul>
  /// <li>PreUpgradeCheck</li>
  /// <li>Snapshot</li>
  /// <li>Upgrade</li>
  /// </ul>
  final UpgradeStep? upgradeStep;

  /// The status of a particular step during an upgrade. The status can take one
  /// of the following values:
  /// <ul>
  /// <li>In Progress</li>
  /// <li>Succeeded</li>
  /// <li>Succeeded with Issues</li>
  /// <li>Failed</li>
  /// </ul>
  final UpgradeStatus? upgradeStepStatus;

  UpgradeStepItem({
    this.issues,
    this.progressPercent,
    this.upgradeStep,
    this.upgradeStepStatus,
  });

  factory UpgradeStepItem.fromJson(Map<String, dynamic> json) {
    return UpgradeStepItem(
      issues:
          (json['Issues'] as List?)?.nonNulls.map((e) => e as String).toList(),
      progressPercent: _s.parseJsonDouble(json['ProgressPercent']),
      upgradeStep:
          (json['UpgradeStep'] as String?)?.let(UpgradeStep.fromString),
      upgradeStepStatus:
          (json['UpgradeStepStatus'] as String?)?.let(UpgradeStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final issues = this.issues;
    final progressPercent = this.progressPercent;
    final upgradeStep = this.upgradeStep;
    final upgradeStepStatus = this.upgradeStepStatus;
    return {
      if (issues != null) 'Issues': issues,
      if (progressPercent != null)
        'ProgressPercent': _s.encodeJsonDouble(progressPercent),
      if (upgradeStep != null) 'UpgradeStep': upgradeStep.value,
      if (upgradeStepStatus != null)
        'UpgradeStepStatus': upgradeStepStatus.value,
    };
  }
}

/// Details of a package version.
///
/// @nodoc
class PackageVersionHistory {
  /// A message associated with the version.
  final String? commitMessage;

  /// Timestamp which tells creation time of the package version.
  final DateTime? createdAt;

  /// Version of the package.
  final String? packageVersion;

  PackageVersionHistory({
    this.commitMessage,
    this.createdAt,
    this.packageVersion,
  });

  factory PackageVersionHistory.fromJson(Map<String, dynamic> json) {
    return PackageVersionHistory(
      commitMessage: json['CommitMessage'] as String?,
      createdAt: timeStampFromJson(json['CreatedAt']),
      packageVersion: json['PackageVersion'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final commitMessage = this.commitMessage;
    final createdAt = this.createdAt;
    final packageVersion = this.packageVersion;
    return {
      if (commitMessage != null) 'CommitMessage': commitMessage,
      if (createdAt != null) 'CreatedAt': unixTimestampToJson(createdAt),
      if (packageVersion != null) 'PackageVersion': packageVersion,
    };
  }
}

/// A map from an <code> <a>ElasticsearchVersion</a> </code> to a list of
/// compatible <code> <a>ElasticsearchVersion</a> </code> s to which the domain
/// can be upgraded.
///
/// @nodoc
class CompatibleVersionsMap {
  /// The current version of Elasticsearch on which a domain is.
  final String? sourceVersion;
  final List<String>? targetVersions;

  CompatibleVersionsMap({
    this.sourceVersion,
    this.targetVersions,
  });

  factory CompatibleVersionsMap.fromJson(Map<String, dynamic> json) {
    return CompatibleVersionsMap(
      sourceVersion: json['SourceVersion'] as String?,
      targetVersions: (json['TargetVersions'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final sourceVersion = this.sourceVersion;
    final targetVersions = this.targetVersions;
    return {
      if (sourceVersion != null) 'SourceVersion': sourceVersion,
      if (targetVersions != null) 'TargetVersions': targetVersions,
    };
  }
}

/// Error information when attempting to describe an Amazon OpenSearch
/// Service-managed VPC endpoint.
///
/// @nodoc
class VpcEndpointError {
  /// The code associated with the error.
  final VpcEndpointErrorCode? errorCode;

  /// A message describing the error.
  final String? errorMessage;

  /// The unique identifier of the endpoint.
  final String? vpcEndpointId;

  VpcEndpointError({
    this.errorCode,
    this.errorMessage,
    this.vpcEndpointId,
  });

  factory VpcEndpointError.fromJson(Map<String, dynamic> json) {
    return VpcEndpointError(
      errorCode:
          (json['ErrorCode'] as String?)?.let(VpcEndpointErrorCode.fromString),
      errorMessage: json['ErrorMessage'] as String?,
      vpcEndpointId: json['VpcEndpointId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    final vpcEndpointId = this.vpcEndpointId;
    return {
      if (errorCode != null) 'ErrorCode': errorCode.value,
      if (errorMessage != null) 'ErrorMessage': errorMessage,
      if (vpcEndpointId != null) 'VpcEndpointId': vpcEndpointId,
    };
  }
}

/// Specifies the error code of the failure encountered while describing the VPC
/// endpoint:
/// <ul>
/// <li>ENDPOINT_NOT_FOUND: Indicates that the requested VPC endpoint does not
/// exist.</li>
/// <li>SERVER_ERROR: Indicates the describe endpoint operation failed due to an
/// internal server error.</li>
/// </ul>
///
/// @nodoc
class VpcEndpointErrorCode {
  static const endpointNotFound = VpcEndpointErrorCode._('ENDPOINT_NOT_FOUND');
  static const serverError = VpcEndpointErrorCode._('SERVER_ERROR');

  final String value;

  const VpcEndpointErrorCode._(this.value);

  static const values = [endpointNotFound, serverError];

  static VpcEndpointErrorCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => VpcEndpointErrorCode._(value));

  @override
  bool operator ==(other) =>
      other is VpcEndpointErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Details of a reserved Elasticsearch instance.
///
/// @nodoc
class ReservedElasticsearchInstance {
  /// The currency code for the reserved Elasticsearch instance offering.
  final String? currencyCode;

  /// The duration, in seconds, for which the Elasticsearch instance is reserved.
  final int? duration;

  /// The number of Elasticsearch instances that have been reserved.
  final int? elasticsearchInstanceCount;

  /// The Elasticsearch instance type offered by the reserved instance offering.
  final ESPartitionInstanceType? elasticsearchInstanceType;

  /// The upfront fixed charge you will paid to purchase the specific reserved
  /// Elasticsearch instance offering.
  final double? fixedPrice;

  /// The payment option as defined in the reserved Elasticsearch instance
  /// offering.
  final ReservedElasticsearchInstancePaymentOption? paymentOption;

  /// The charge to your account regardless of whether you are creating any
  /// domains using the instance offering.
  final List<RecurringCharge>? recurringCharges;

  /// The customer-specified identifier to track this reservation.
  final String? reservationName;

  /// The unique identifier for the reservation.
  final String? reservedElasticsearchInstanceId;

  /// The offering identifier.
  final String? reservedElasticsearchInstanceOfferingId;

  /// The time the reservation started.
  final DateTime? startTime;

  /// The state of the reserved Elasticsearch instance.
  final String? state;

  /// The rate you are charged for each hour for the domain that is using this
  /// reserved instance.
  final double? usagePrice;

  ReservedElasticsearchInstance({
    this.currencyCode,
    this.duration,
    this.elasticsearchInstanceCount,
    this.elasticsearchInstanceType,
    this.fixedPrice,
    this.paymentOption,
    this.recurringCharges,
    this.reservationName,
    this.reservedElasticsearchInstanceId,
    this.reservedElasticsearchInstanceOfferingId,
    this.startTime,
    this.state,
    this.usagePrice,
  });

  factory ReservedElasticsearchInstance.fromJson(Map<String, dynamic> json) {
    return ReservedElasticsearchInstance(
      currencyCode: json['CurrencyCode'] as String?,
      duration: json['Duration'] as int?,
      elasticsearchInstanceCount: json['ElasticsearchInstanceCount'] as int?,
      elasticsearchInstanceType: (json['ElasticsearchInstanceType'] as String?)
          ?.let(ESPartitionInstanceType.fromString),
      fixedPrice: _s.parseJsonDouble(json['FixedPrice']),
      paymentOption: (json['PaymentOption'] as String?)
          ?.let(ReservedElasticsearchInstancePaymentOption.fromString),
      recurringCharges: (json['RecurringCharges'] as List?)
          ?.nonNulls
          .map((e) => RecurringCharge.fromJson(e as Map<String, dynamic>))
          .toList(),
      reservationName: json['ReservationName'] as String?,
      reservedElasticsearchInstanceId:
          json['ReservedElasticsearchInstanceId'] as String?,
      reservedElasticsearchInstanceOfferingId:
          json['ReservedElasticsearchInstanceOfferingId'] as String?,
      startTime: timeStampFromJson(json['StartTime']),
      state: json['State'] as String?,
      usagePrice: _s.parseJsonDouble(json['UsagePrice']),
    );
  }

  Map<String, dynamic> toJson() {
    final currencyCode = this.currencyCode;
    final duration = this.duration;
    final elasticsearchInstanceCount = this.elasticsearchInstanceCount;
    final elasticsearchInstanceType = this.elasticsearchInstanceType;
    final fixedPrice = this.fixedPrice;
    final paymentOption = this.paymentOption;
    final recurringCharges = this.recurringCharges;
    final reservationName = this.reservationName;
    final reservedElasticsearchInstanceId =
        this.reservedElasticsearchInstanceId;
    final reservedElasticsearchInstanceOfferingId =
        this.reservedElasticsearchInstanceOfferingId;
    final startTime = this.startTime;
    final state = this.state;
    final usagePrice = this.usagePrice;
    return {
      if (currencyCode != null) 'CurrencyCode': currencyCode,
      if (duration != null) 'Duration': duration,
      if (elasticsearchInstanceCount != null)
        'ElasticsearchInstanceCount': elasticsearchInstanceCount,
      if (elasticsearchInstanceType != null)
        'ElasticsearchInstanceType': elasticsearchInstanceType.value,
      if (fixedPrice != null) 'FixedPrice': _s.encodeJsonDouble(fixedPrice),
      if (paymentOption != null) 'PaymentOption': paymentOption.value,
      if (recurringCharges != null) 'RecurringCharges': recurringCharges,
      if (reservationName != null) 'ReservationName': reservationName,
      if (reservedElasticsearchInstanceId != null)
        'ReservedElasticsearchInstanceId': reservedElasticsearchInstanceId,
      if (reservedElasticsearchInstanceOfferingId != null)
        'ReservedElasticsearchInstanceOfferingId':
            reservedElasticsearchInstanceOfferingId,
      if (startTime != null) 'StartTime': unixTimestampToJson(startTime),
      if (state != null) 'State': state,
      if (usagePrice != null) 'UsagePrice': _s.encodeJsonDouble(usagePrice),
    };
  }
}

/// @nodoc
class ReservedElasticsearchInstancePaymentOption {
  static const allUpfront =
      ReservedElasticsearchInstancePaymentOption._('ALL_UPFRONT');
  static const partialUpfront =
      ReservedElasticsearchInstancePaymentOption._('PARTIAL_UPFRONT');
  static const noUpfront =
      ReservedElasticsearchInstancePaymentOption._('NO_UPFRONT');

  final String value;

  const ReservedElasticsearchInstancePaymentOption._(this.value);

  static const values = [allUpfront, partialUpfront, noUpfront];

  static ReservedElasticsearchInstancePaymentOption fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ReservedElasticsearchInstancePaymentOption._(value));

  @override
  bool operator ==(other) =>
      other is ReservedElasticsearchInstancePaymentOption &&
      other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains the specific price and frequency of a recurring charges for a
/// reserved Elasticsearch instance, or for a reserved Elasticsearch instance
/// offering.
///
/// @nodoc
class RecurringCharge {
  /// The monetary amount of the recurring charge.
  final double? recurringChargeAmount;

  /// The frequency of the recurring charge.
  final String? recurringChargeFrequency;

  RecurringCharge({
    this.recurringChargeAmount,
    this.recurringChargeFrequency,
  });

  factory RecurringCharge.fromJson(Map<String, dynamic> json) {
    return RecurringCharge(
      recurringChargeAmount: _s.parseJsonDouble(json['RecurringChargeAmount']),
      recurringChargeFrequency: json['RecurringChargeFrequency'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final recurringChargeAmount = this.recurringChargeAmount;
    final recurringChargeFrequency = this.recurringChargeFrequency;
    return {
      if (recurringChargeAmount != null)
        'RecurringChargeAmount': _s.encodeJsonDouble(recurringChargeAmount),
      if (recurringChargeFrequency != null)
        'RecurringChargeFrequency': recurringChargeFrequency,
    };
  }
}

/// Details of a reserved Elasticsearch instance offering.
///
/// @nodoc
class ReservedElasticsearchInstanceOffering {
  /// The currency code for the reserved Elasticsearch instance offering.
  final String? currencyCode;

  /// The duration, in seconds, for which the offering will reserve the
  /// Elasticsearch instance.
  final int? duration;

  /// The Elasticsearch instance type offered by the reserved instance offering.
  final ESPartitionInstanceType? elasticsearchInstanceType;

  /// The upfront fixed charge you will pay to purchase the specific reserved
  /// Elasticsearch instance offering.
  final double? fixedPrice;

  /// Payment option for the reserved Elasticsearch instance offering
  final ReservedElasticsearchInstancePaymentOption? paymentOption;

  /// The charge to your account regardless of whether you are creating any
  /// domains using the instance offering.
  final List<RecurringCharge>? recurringCharges;

  /// The Elasticsearch reserved instance offering identifier.
  final String? reservedElasticsearchInstanceOfferingId;

  /// The rate you are charged for each hour the domain that is using the offering
  /// is running.
  final double? usagePrice;

  ReservedElasticsearchInstanceOffering({
    this.currencyCode,
    this.duration,
    this.elasticsearchInstanceType,
    this.fixedPrice,
    this.paymentOption,
    this.recurringCharges,
    this.reservedElasticsearchInstanceOfferingId,
    this.usagePrice,
  });

  factory ReservedElasticsearchInstanceOffering.fromJson(
      Map<String, dynamic> json) {
    return ReservedElasticsearchInstanceOffering(
      currencyCode: json['CurrencyCode'] as String?,
      duration: json['Duration'] as int?,
      elasticsearchInstanceType: (json['ElasticsearchInstanceType'] as String?)
          ?.let(ESPartitionInstanceType.fromString),
      fixedPrice: _s.parseJsonDouble(json['FixedPrice']),
      paymentOption: (json['PaymentOption'] as String?)
          ?.let(ReservedElasticsearchInstancePaymentOption.fromString),
      recurringCharges: (json['RecurringCharges'] as List?)
          ?.nonNulls
          .map((e) => RecurringCharge.fromJson(e as Map<String, dynamic>))
          .toList(),
      reservedElasticsearchInstanceOfferingId:
          json['ReservedElasticsearchInstanceOfferingId'] as String?,
      usagePrice: _s.parseJsonDouble(json['UsagePrice']),
    );
  }

  Map<String, dynamic> toJson() {
    final currencyCode = this.currencyCode;
    final duration = this.duration;
    final elasticsearchInstanceType = this.elasticsearchInstanceType;
    final fixedPrice = this.fixedPrice;
    final paymentOption = this.paymentOption;
    final recurringCharges = this.recurringCharges;
    final reservedElasticsearchInstanceOfferingId =
        this.reservedElasticsearchInstanceOfferingId;
    final usagePrice = this.usagePrice;
    return {
      if (currencyCode != null) 'CurrencyCode': currencyCode,
      if (duration != null) 'Duration': duration,
      if (elasticsearchInstanceType != null)
        'ElasticsearchInstanceType': elasticsearchInstanceType.value,
      if (fixedPrice != null) 'FixedPrice': _s.encodeJsonDouble(fixedPrice),
      if (paymentOption != null) 'PaymentOption': paymentOption.value,
      if (recurringCharges != null) 'RecurringCharges': recurringCharges,
      if (reservedElasticsearchInstanceOfferingId != null)
        'ReservedElasticsearchInstanceOfferingId':
            reservedElasticsearchInstanceOfferingId,
      if (usagePrice != null) 'UsagePrice': _s.encodeJsonDouble(usagePrice),
    };
  }
}

/// Filter to apply in <code>DescribePackage</code> response.
///
/// @nodoc
class DescribePackagesFilter {
  /// Any field from <code>PackageDetails</code>.
  final DescribePackagesFilterName? name;

  /// A non-empty list of values for the specified field.
  final List<String>? value;

  DescribePackagesFilter({
    this.name,
    this.value,
  });

  Map<String, dynamic> toJson() {
    final name = this.name;
    final value = this.value;
    return {
      if (name != null) 'Name': name.value,
      if (value != null) 'Value': value,
    };
  }
}

/// @nodoc
class DescribePackagesFilterName {
  static const packageID = DescribePackagesFilterName._('PackageID');
  static const packageName = DescribePackagesFilterName._('PackageName');
  static const packageStatus = DescribePackagesFilterName._('PackageStatus');

  final String value;

  const DescribePackagesFilterName._(this.value);

  static const values = [packageID, packageName, packageStatus];

  static DescribePackagesFilterName fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DescribePackagesFilterName._(value));

  @override
  bool operator ==(other) =>
      other is DescribePackagesFilterName && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Specifies details of an outbound connection.
///
/// @nodoc
class OutboundCrossClusterSearchConnection {
  /// Specifies the connection alias for the outbound cross-cluster search
  /// connection.
  final String? connectionAlias;

  /// Specifies the <code><a>OutboundCrossClusterSearchConnectionStatus</a></code>
  /// for the outbound connection.
  final OutboundCrossClusterSearchConnectionStatus? connectionStatus;

  /// Specifies the connection id for the outbound cross-cluster search
  /// connection.
  final String? crossClusterSearchConnectionId;

  /// Specifies the <code><a>DomainInformation</a></code> for the destination
  /// Elasticsearch domain.
  final DomainInformation? destinationDomainInfo;

  /// Specifies the <code><a>DomainInformation</a></code> for the source
  /// Elasticsearch domain.
  final DomainInformation? sourceDomainInfo;

  OutboundCrossClusterSearchConnection({
    this.connectionAlias,
    this.connectionStatus,
    this.crossClusterSearchConnectionId,
    this.destinationDomainInfo,
    this.sourceDomainInfo,
  });

  factory OutboundCrossClusterSearchConnection.fromJson(
      Map<String, dynamic> json) {
    return OutboundCrossClusterSearchConnection(
      connectionAlias: json['ConnectionAlias'] as String?,
      connectionStatus: json['ConnectionStatus'] != null
          ? OutboundCrossClusterSearchConnectionStatus.fromJson(
              json['ConnectionStatus'] as Map<String, dynamic>)
          : null,
      crossClusterSearchConnectionId:
          json['CrossClusterSearchConnectionId'] as String?,
      destinationDomainInfo: json['DestinationDomainInfo'] != null
          ? DomainInformation.fromJson(
              json['DestinationDomainInfo'] as Map<String, dynamic>)
          : null,
      sourceDomainInfo: json['SourceDomainInfo'] != null
          ? DomainInformation.fromJson(
              json['SourceDomainInfo'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final connectionAlias = this.connectionAlias;
    final connectionStatus = this.connectionStatus;
    final crossClusterSearchConnectionId = this.crossClusterSearchConnectionId;
    final destinationDomainInfo = this.destinationDomainInfo;
    final sourceDomainInfo = this.sourceDomainInfo;
    return {
      if (connectionAlias != null) 'ConnectionAlias': connectionAlias,
      if (connectionStatus != null) 'ConnectionStatus': connectionStatus,
      if (crossClusterSearchConnectionId != null)
        'CrossClusterSearchConnectionId': crossClusterSearchConnectionId,
      if (destinationDomainInfo != null)
        'DestinationDomainInfo': destinationDomainInfo,
      if (sourceDomainInfo != null) 'SourceDomainInfo': sourceDomainInfo,
    };
  }
}

/// Specifies the connection status of an outbound cross-cluster search
/// connection.
///
/// @nodoc
class OutboundCrossClusterSearchConnectionStatus {
  /// Specifies verbose information for the outbound connection status.
  final String? message;

  /// The state code for outbound connection. This can be one of the following:
  ///
  /// <ul>
  /// <li>VALIDATING: The outbound connection request is being validated.</li>
  /// <li>VALIDATION_FAILED: Validation failed for the connection request.</li>
  /// <li>PENDING_ACCEPTANCE: Outbound connection request is validated and is not
  /// yet accepted by destination domain owner.</li>
  /// <li>PROVISIONING: Outbound connection request is in process.</li>
  /// <li>ACTIVE: Outbound connection is active and ready to use.</li>
  /// <li>REJECTED: Outbound connection request is rejected by destination domain
  /// owner.</li>
  /// <li>DELETING: Outbound connection deletion is in progress.</li>
  /// <li>DELETED: Outbound connection is deleted and cannot be used further.</li>
  /// </ul>
  final OutboundCrossClusterSearchConnectionStatusCode? statusCode;

  OutboundCrossClusterSearchConnectionStatus({
    this.message,
    this.statusCode,
  });

  factory OutboundCrossClusterSearchConnectionStatus.fromJson(
      Map<String, dynamic> json) {
    return OutboundCrossClusterSearchConnectionStatus(
      message: json['Message'] as String?,
      statusCode: (json['StatusCode'] as String?)
          ?.let(OutboundCrossClusterSearchConnectionStatusCode.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final message = this.message;
    final statusCode = this.statusCode;
    return {
      if (message != null) 'Message': message,
      if (statusCode != null) 'StatusCode': statusCode.value,
    };
  }
}

/// @nodoc
class OutboundCrossClusterSearchConnectionStatusCode {
  static const pendingAcceptance =
      OutboundCrossClusterSearchConnectionStatusCode._('PENDING_ACCEPTANCE');
  static const validating =
      OutboundCrossClusterSearchConnectionStatusCode._('VALIDATING');
  static const validationFailed =
      OutboundCrossClusterSearchConnectionStatusCode._('VALIDATION_FAILED');
  static const provisioning =
      OutboundCrossClusterSearchConnectionStatusCode._('PROVISIONING');
  static const active =
      OutboundCrossClusterSearchConnectionStatusCode._('ACTIVE');
  static const rejected =
      OutboundCrossClusterSearchConnectionStatusCode._('REJECTED');
  static const deleting =
      OutboundCrossClusterSearchConnectionStatusCode._('DELETING');
  static const deleted =
      OutboundCrossClusterSearchConnectionStatusCode._('DELETED');

  final String value;

  const OutboundCrossClusterSearchConnectionStatusCode._(this.value);

  static const values = [
    pendingAcceptance,
    validating,
    validationFailed,
    provisioning,
    active,
    rejected,
    deleting,
    deleted
  ];

  static OutboundCrossClusterSearchConnectionStatusCode fromString(
          String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () =>
              OutboundCrossClusterSearchConnectionStatusCode._(value));

  @override
  bool operator ==(other) =>
      other is OutboundCrossClusterSearchConnectionStatusCode &&
      other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A filter used to limit results when describing inbound or outbound
/// cross-cluster search connections. Multiple values can be specified per
/// filter. A cross-cluster search connection must match at least one of the
/// specified values for it to be returned from an operation.
///
/// @nodoc
class Filter {
  /// Specifies the name of the filter.
  final String? name;

  /// Contains one or more values for the filter.
  final List<String>? values;

  Filter({
    this.name,
    this.values,
  });

  Map<String, dynamic> toJson() {
    final name = this.name;
    final values = this.values;
    return {
      if (name != null) 'Name': name,
      if (values != null) 'Values': values,
    };
  }
}

/// Limits for given InstanceType and for each of it's role. <br></br> Limits
/// contains following <code> <a>StorageTypes,</a> </code> <code>
/// <a>InstanceLimits</a> </code> and <code> <a>AdditionalLimits</a> </code>
///
/// @nodoc
class Limits {
  /// List of additional limits that are specific to a given InstanceType and for
  /// each of it's <code> <a>InstanceRole</a> </code> .
  final List<AdditionalLimit>? additionalLimits;
  final InstanceLimits? instanceLimits;

  /// StorageType represents the list of storage related types and attributes that
  /// are available for given InstanceType.
  final List<StorageType>? storageTypes;

  Limits({
    this.additionalLimits,
    this.instanceLimits,
    this.storageTypes,
  });

  factory Limits.fromJson(Map<String, dynamic> json) {
    return Limits(
      additionalLimits: (json['AdditionalLimits'] as List?)
          ?.nonNulls
          .map((e) => AdditionalLimit.fromJson(e as Map<String, dynamic>))
          .toList(),
      instanceLimits: json['InstanceLimits'] != null
          ? InstanceLimits.fromJson(
              json['InstanceLimits'] as Map<String, dynamic>)
          : null,
      storageTypes: (json['StorageTypes'] as List?)
          ?.nonNulls
          .map((e) => StorageType.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final additionalLimits = this.additionalLimits;
    final instanceLimits = this.instanceLimits;
    final storageTypes = this.storageTypes;
    return {
      if (additionalLimits != null) 'AdditionalLimits': additionalLimits,
      if (instanceLimits != null) 'InstanceLimits': instanceLimits,
      if (storageTypes != null) 'StorageTypes': storageTypes,
    };
  }
}

/// InstanceLimits represents the list of instance related attributes that are
/// available for given InstanceType.
///
/// @nodoc
class InstanceLimits {
  final InstanceCountLimits? instanceCountLimits;

  InstanceLimits({
    this.instanceCountLimits,
  });

  factory InstanceLimits.fromJson(Map<String, dynamic> json) {
    return InstanceLimits(
      instanceCountLimits: json['InstanceCountLimits'] != null
          ? InstanceCountLimits.fromJson(
              json['InstanceCountLimits'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final instanceCountLimits = this.instanceCountLimits;
    return {
      if (instanceCountLimits != null)
        'InstanceCountLimits': instanceCountLimits,
    };
  }
}

/// List of limits that are specific to a given InstanceType and for each of
/// it's <code> <a>InstanceRole</a> </code> .
///
/// @nodoc
class AdditionalLimit {
  /// Name of Additional Limit is specific to a given InstanceType and for each of
  /// it's <code> <a>InstanceRole</a> </code> etc. <br></br> Attributes and their
  /// details: <br></br>
  /// <ul>
  /// <li>MaximumNumberOfDataNodesSupported</li> This attribute will be present in
  /// Master node only to specify how much data nodes upto which given <code>
  /// <a>ESPartitionInstanceType</a> </code> can support as master node.
  /// <li>MaximumNumberOfDataNodesWithoutMasterNode</li> This attribute will be
  /// present in Data node only to specify how much data nodes of given <code>
  /// <a>ESPartitionInstanceType</a> </code> upto which you don't need any master
  /// nodes to govern them.
  /// </ul>
  final String? limitName;

  /// Value for given <code> <a>AdditionalLimit$LimitName</a> </code> .
  final List<String>? limitValues;

  AdditionalLimit({
    this.limitName,
    this.limitValues,
  });

  factory AdditionalLimit.fromJson(Map<String, dynamic> json) {
    return AdditionalLimit(
      limitName: json['LimitName'] as String?,
      limitValues: (json['LimitValues'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final limitName = this.limitName;
    final limitValues = this.limitValues;
    return {
      if (limitName != null) 'LimitName': limitName,
      if (limitValues != null) 'LimitValues': limitValues,
    };
  }
}

/// InstanceCountLimits represents the limits on number of instances that be
/// created in Amazon Elasticsearch for given InstanceType.
///
/// @nodoc
class InstanceCountLimits {
  final int? maximumInstanceCount;
  final int? minimumInstanceCount;

  InstanceCountLimits({
    this.maximumInstanceCount,
    this.minimumInstanceCount,
  });

  factory InstanceCountLimits.fromJson(Map<String, dynamic> json) {
    return InstanceCountLimits(
      maximumInstanceCount: json['MaximumInstanceCount'] as int?,
      minimumInstanceCount: json['MinimumInstanceCount'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final maximumInstanceCount = this.maximumInstanceCount;
    final minimumInstanceCount = this.minimumInstanceCount;
    return {
      if (maximumInstanceCount != null)
        'MaximumInstanceCount': maximumInstanceCount,
      if (minimumInstanceCount != null)
        'MinimumInstanceCount': minimumInstanceCount,
    };
  }
}

/// StorageTypes represents the list of storage related types and their
/// attributes that are available for given InstanceType.
///
/// @nodoc
class StorageType {
  final String? storageSubTypeName;

  /// List of limits that are applicable for given storage type.
  final List<StorageTypeLimit>? storageTypeLimits;
  final String? storageTypeName;

  StorageType({
    this.storageSubTypeName,
    this.storageTypeLimits,
    this.storageTypeName,
  });

  factory StorageType.fromJson(Map<String, dynamic> json) {
    return StorageType(
      storageSubTypeName: json['StorageSubTypeName'] as String?,
      storageTypeLimits: (json['StorageTypeLimits'] as List?)
          ?.nonNulls
          .map((e) => StorageTypeLimit.fromJson(e as Map<String, dynamic>))
          .toList(),
      storageTypeName: json['StorageTypeName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final storageSubTypeName = this.storageSubTypeName;
    final storageTypeLimits = this.storageTypeLimits;
    final storageTypeName = this.storageTypeName;
    return {
      if (storageSubTypeName != null) 'StorageSubTypeName': storageSubTypeName,
      if (storageTypeLimits != null) 'StorageTypeLimits': storageTypeLimits,
      if (storageTypeName != null) 'StorageTypeName': storageTypeName,
    };
  }
}

/// Limits that are applicable for given storage type.
///
/// @nodoc
class StorageTypeLimit {
  /// Name of storage limits that are applicable for given storage type. If <code>
  /// <a>StorageType</a> </code> is ebs, following storage options are applicable
  /// <ol>
  /// <li>MinimumVolumeSize</li> Minimum amount of volume size that is applicable
  /// for given storage type.It can be empty if it is not applicable.
  /// <li>MaximumVolumeSize</li> Maximum amount of volume size that is applicable
  /// for given storage type.It can be empty if it is not applicable.
  /// <li>MaximumIops</li> Maximum amount of Iops that is applicable for given
  /// storage type.It can be empty if it is not applicable.
  /// <li>MinimumIops</li> Minimum amount of Iops that is applicable for given
  /// storage type.It can be empty if it is not applicable.
  /// <li>MaximumThroughput</li> Maximum amount of Throughput that is applicable
  /// for given storage type.It can be empty if it is not applicable.
  /// <li>MinimumThroughput</li> Minimum amount of Throughput that is applicable
  /// for given storage type.It can be empty if it is not applicable. </ol>
  final String? limitName;

  /// Values for the <code> <a>StorageTypeLimit$LimitName</a> </code> .
  final List<String>? limitValues;

  StorageTypeLimit({
    this.limitName,
    this.limitValues,
  });

  factory StorageTypeLimit.fromJson(Map<String, dynamic> json) {
    return StorageTypeLimit(
      limitName: json['LimitName'] as String?,
      limitValues: (json['LimitValues'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final limitName = this.limitName;
    final limitValues = this.limitValues;
    return {
      if (limitName != null) 'LimitName': limitName,
      if (limitValues != null) 'LimitValues': limitValues,
    };
  }
}

/// The current status of an Elasticsearch domain.
///
/// @nodoc
class ElasticsearchDomainStatus {
  /// The Amazon resource name (ARN) of an Elasticsearch domain. See <a
  /// href="http://docs.aws.amazon.com/IAM/latest/UserGuide/index.html?Using_Identifiers.html"
  /// target="_blank">Identifiers for IAM Entities</a> in <i>Using AWS Identity
  /// and Access Management</i> for more information.
  final String arn;

  /// The unique identifier for the specified Elasticsearch domain.
  final String domainId;

  /// The name of an Elasticsearch domain. Domain names are unique across the
  /// domains owned by an account within an AWS region. Domain names start with a
  /// letter or number and can contain the following characters: a-z (lowercase),
  /// 0-9, and - (hyphen).
  final String domainName;

  /// The type and number of instances in the domain cluster.
  final ElasticsearchClusterConfig elasticsearchClusterConfig;

  /// IAM access policy as a JSON-formatted string.
  final String? accessPolicies;

  /// Specifies the status of the <code>AdvancedOptions</code>
  final Map<String, String>? advancedOptions;

  /// The current status of the Elasticsearch domain's advanced security options.
  final AdvancedSecurityOptions? advancedSecurityOptions;

  /// The current status of the Elasticsearch domain's Auto-Tune options.
  final AutoTuneOptionsOutput? autoTuneOptions;

  /// The current status of the Elasticsearch domain's automated snapshot pause
  /// options.
  final AutomatedSnapshotPauseOptions? automatedSnapshotPauseOptions;

  /// Specifies change details of the domain configuration change.
  final ChangeProgressDetails? changeProgressDetails;

  /// The <code>CognitoOptions</code> for the specified domain. For more
  /// information, see <a
  /// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-cognito-auth.html"
  /// target="_blank">Amazon Cognito Authentication for Kibana</a>.
  final CognitoOptions? cognitoOptions;

  /// The domain creation status. <code>True</code> if the creation of an
  /// Elasticsearch domain is complete. <code>False</code> if domain creation is
  /// still in progress.
  final bool? created;

  /// The domain deletion status. <code>True</code> if a delete request has been
  /// received for the domain but resource cleanup is still in progress.
  /// <code>False</code> if the domain has not been deleted. Once domain deletion
  /// is complete, the status of the domain is no longer returned.
  final bool? deleted;

  /// The current status of the Elasticsearch domain's deployment strategy
  /// options.
  final DeploymentStrategyOptions? deploymentStrategyOptions;

  /// The current status of the Elasticsearch domain's endpoint options.
  final DomainEndpointOptions? domainEndpointOptions;

  /// The status of any changes that are currently in progress for the domain.
  final DomainProcessingStatusType? domainProcessingStatus;

  /// The <code>EBSOptions</code> for the specified domain. See <a
  /// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomain-configure-ebs"
  /// target="_blank">Configuring EBS-based Storage</a> for more information.
  final EBSOptions? eBSOptions;
  final String? elasticsearchVersion;

  /// Specifies the status of the <code>EncryptionAtRestOptions</code>.
  final EncryptionAtRestOptions? encryptionAtRestOptions;

  /// The Elasticsearch domain endpoint that you use to submit index and search
  /// requests.
  final String? endpoint;

  /// Map containing the Elasticsearch domain endpoints used to submit index and
  /// search requests. Example <code>key, value</code>:
  /// <code>'vpc','vpc-endpoint-h2dsd34efgyghrtguk5gt6j2foh4.us-east-1.es.amazonaws.com'</code>.
  final Map<String, String>? endpoints;

  /// The engine mode for the domain.
  final DomainEngineMode? engineMode;

  /// Log publishing options for the given domain.
  final Map<LogType, LogPublishingOption>? logPublishingOptions;

  /// Information about the domain properties that are currently being modified.
  final List<ModifyingProperties>? modifyingProperties;

  /// Specifies the status of the <code>NodeToNodeEncryptionOptions</code>.
  final NodeToNodeEncryptionOptions? nodeToNodeEncryptionOptions;

  /// The status of the Elasticsearch domain configuration. <code>True</code> if
  /// Amazon Elasticsearch Service is processing configuration changes.
  /// <code>False</code> if the configuration is active.
  final bool? processing;

  /// The current status of the Elasticsearch domain's service software.
  final ServiceSoftwareOptions? serviceSoftwareOptions;

  /// Specifies the status of the <code>SnapshotOptions</code>
  final SnapshotOptions? snapshotOptions;

  /// The status of an Elasticsearch domain version upgrade. <code>True</code> if
  /// Amazon Elasticsearch Service is undergoing a version upgrade.
  /// <code>False</code> if the configuration is active.
  final bool? upgradeProcessing;

  /// The primary use case for the domain.
  final DomainUseCase? useCase;

  /// The <code>VPCOptions</code> for the specified domain. For more information,
  /// see <a
  /// href="http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-vpc.html"
  /// target="_blank">VPC Endpoints for Amazon Elasticsearch Service Domains</a>.
  final VPCDerivedInfo? vPCOptions;

  ElasticsearchDomainStatus({
    required this.arn,
    required this.domainId,
    required this.domainName,
    required this.elasticsearchClusterConfig,
    this.accessPolicies,
    this.advancedOptions,
    this.advancedSecurityOptions,
    this.autoTuneOptions,
    this.automatedSnapshotPauseOptions,
    this.changeProgressDetails,
    this.cognitoOptions,
    this.created,
    this.deleted,
    this.deploymentStrategyOptions,
    this.domainEndpointOptions,
    this.domainProcessingStatus,
    this.eBSOptions,
    this.elasticsearchVersion,
    this.encryptionAtRestOptions,
    this.endpoint,
    this.endpoints,
    this.engineMode,
    this.logPublishingOptions,
    this.modifyingProperties,
    this.nodeToNodeEncryptionOptions,
    this.processing,
    this.serviceSoftwareOptions,
    this.snapshotOptions,
    this.upgradeProcessing,
    this.useCase,
    this.vPCOptions,
  });

  factory ElasticsearchDomainStatus.fromJson(Map<String, dynamic> json) {
    return ElasticsearchDomainStatus(
      arn: (json['ARN'] as String?) ?? '',
      domainId: (json['DomainId'] as String?) ?? '',
      domainName: (json['DomainName'] as String?) ?? '',
      elasticsearchClusterConfig: ElasticsearchClusterConfig.fromJson(
          (json['ElasticsearchClusterConfig'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      accessPolicies: json['AccessPolicies'] as String?,
      advancedOptions: (json['AdvancedOptions'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      advancedSecurityOptions: json['AdvancedSecurityOptions'] != null
          ? AdvancedSecurityOptions.fromJson(
              json['AdvancedSecurityOptions'] as Map<String, dynamic>)
          : null,
      autoTuneOptions: json['AutoTuneOptions'] != null
          ? AutoTuneOptionsOutput.fromJson(
              json['AutoTuneOptions'] as Map<String, dynamic>)
          : null,
      automatedSnapshotPauseOptions:
          json['AutomatedSnapshotPauseOptions'] != null
              ? AutomatedSnapshotPauseOptions.fromJson(
                  json['AutomatedSnapshotPauseOptions'] as Map<String, dynamic>)
              : null,
      changeProgressDetails: json['ChangeProgressDetails'] != null
          ? ChangeProgressDetails.fromJson(
              json['ChangeProgressDetails'] as Map<String, dynamic>)
          : null,
      cognitoOptions: json['CognitoOptions'] != null
          ? CognitoOptions.fromJson(
              json['CognitoOptions'] as Map<String, dynamic>)
          : null,
      created: json['Created'] as bool?,
      deleted: json['Deleted'] as bool?,
      deploymentStrategyOptions: json['DeploymentStrategyOptions'] != null
          ? DeploymentStrategyOptions.fromJson(
              json['DeploymentStrategyOptions'] as Map<String, dynamic>)
          : null,
      domainEndpointOptions: json['DomainEndpointOptions'] != null
          ? DomainEndpointOptions.fromJson(
              json['DomainEndpointOptions'] as Map<String, dynamic>)
          : null,
      domainProcessingStatus: (json['DomainProcessingStatus'] as String?)
          ?.let(DomainProcessingStatusType.fromString),
      eBSOptions: json['EBSOptions'] != null
          ? EBSOptions.fromJson(json['EBSOptions'] as Map<String, dynamic>)
          : null,
      elasticsearchVersion: json['ElasticsearchVersion'] as String?,
      encryptionAtRestOptions: json['EncryptionAtRestOptions'] != null
          ? EncryptionAtRestOptions.fromJson(
              json['EncryptionAtRestOptions'] as Map<String, dynamic>)
          : null,
      endpoint: json['Endpoint'] as String?,
      endpoints: (json['Endpoints'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      engineMode:
          (json['EngineMode'] as String?)?.let(DomainEngineMode.fromString),
      logPublishingOptions:
          (json['LogPublishingOptions'] as Map<String, dynamic>?)?.map((k, e) =>
              MapEntry(LogType.fromString(k),
                  LogPublishingOption.fromJson(e as Map<String, dynamic>))),
      modifyingProperties: (json['ModifyingProperties'] as List?)
          ?.nonNulls
          .map((e) => ModifyingProperties.fromJson(e as Map<String, dynamic>))
          .toList(),
      nodeToNodeEncryptionOptions: json['NodeToNodeEncryptionOptions'] != null
          ? NodeToNodeEncryptionOptions.fromJson(
              json['NodeToNodeEncryptionOptions'] as Map<String, dynamic>)
          : null,
      processing: json['Processing'] as bool?,
      serviceSoftwareOptions: json['ServiceSoftwareOptions'] != null
          ? ServiceSoftwareOptions.fromJson(
              json['ServiceSoftwareOptions'] as Map<String, dynamic>)
          : null,
      snapshotOptions: json['SnapshotOptions'] != null
          ? SnapshotOptions.fromJson(
              json['SnapshotOptions'] as Map<String, dynamic>)
          : null,
      upgradeProcessing: json['UpgradeProcessing'] as bool?,
      useCase: (json['UseCase'] as String?)?.let(DomainUseCase.fromString),
      vPCOptions: json['VPCOptions'] != null
          ? VPCDerivedInfo.fromJson(json['VPCOptions'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final domainId = this.domainId;
    final domainName = this.domainName;
    final elasticsearchClusterConfig = this.elasticsearchClusterConfig;
    final accessPolicies = this.accessPolicies;
    final advancedOptions = this.advancedOptions;
    final advancedSecurityOptions = this.advancedSecurityOptions;
    final autoTuneOptions = this.autoTuneOptions;
    final automatedSnapshotPauseOptions = this.automatedSnapshotPauseOptions;
    final changeProgressDetails = this.changeProgressDetails;
    final cognitoOptions = this.cognitoOptions;
    final created = this.created;
    final deleted = this.deleted;
    final deploymentStrategyOptions = this.deploymentStrategyOptions;
    final domainEndpointOptions = this.domainEndpointOptions;
    final domainProcessingStatus = this.domainProcessingStatus;
    final eBSOptions = this.eBSOptions;
    final elasticsearchVersion = this.elasticsearchVersion;
    final encryptionAtRestOptions = this.encryptionAtRestOptions;
    final endpoint = this.endpoint;
    final endpoints = this.endpoints;
    final engineMode = this.engineMode;
    final logPublishingOptions = this.logPublishingOptions;
    final modifyingProperties = this.modifyingProperties;
    final nodeToNodeEncryptionOptions = this.nodeToNodeEncryptionOptions;
    final processing = this.processing;
    final serviceSoftwareOptions = this.serviceSoftwareOptions;
    final snapshotOptions = this.snapshotOptions;
    final upgradeProcessing = this.upgradeProcessing;
    final useCase = this.useCase;
    final vPCOptions = this.vPCOptions;
    return {
      'ARN': arn,
      'DomainId': domainId,
      'DomainName': domainName,
      'ElasticsearchClusterConfig': elasticsearchClusterConfig,
      if (accessPolicies != null) 'AccessPolicies': accessPolicies,
      if (advancedOptions != null) 'AdvancedOptions': advancedOptions,
      if (advancedSecurityOptions != null)
        'AdvancedSecurityOptions': advancedSecurityOptions,
      if (autoTuneOptions != null) 'AutoTuneOptions': autoTuneOptions,
      if (automatedSnapshotPauseOptions != null)
        'AutomatedSnapshotPauseOptions': automatedSnapshotPauseOptions,
      if (changeProgressDetails != null)
        'ChangeProgressDetails': changeProgressDetails,
      if (cognitoOptions != null) 'CognitoOptions': cognitoOptions,
      if (created != null) 'Created': created,
      if (deleted != null) 'Deleted': deleted,
      if (deploymentStrategyOptions != null)
        'DeploymentStrategyOptions': deploymentStrategyOptions,
      if (domainEndpointOptions != null)
        'DomainEndpointOptions': domainEndpointOptions,
      if (domainProcessingStatus != null)
        'DomainProcessingStatus': domainProcessingStatus.value,
      if (eBSOptions != null) 'EBSOptions': eBSOptions,
      if (elasticsearchVersion != null)
        'ElasticsearchVersion': elasticsearchVersion,
      if (encryptionAtRestOptions != null)
        'EncryptionAtRestOptions': encryptionAtRestOptions,
      if (endpoint != null) 'Endpoint': endpoint,
      if (endpoints != null) 'Endpoints': endpoints,
      if (engineMode != null) 'EngineMode': engineMode.value,
      if (logPublishingOptions != null)
        'LogPublishingOptions':
            logPublishingOptions.map((k, e) => MapEntry(k.value, e)),
      if (modifyingProperties != null)
        'ModifyingProperties': modifyingProperties,
      if (nodeToNodeEncryptionOptions != null)
        'NodeToNodeEncryptionOptions': nodeToNodeEncryptionOptions,
      if (processing != null) 'Processing': processing,
      if (serviceSoftwareOptions != null)
        'ServiceSoftwareOptions': serviceSoftwareOptions,
      if (snapshotOptions != null) 'SnapshotOptions': snapshotOptions,
      if (upgradeProcessing != null) 'UpgradeProcessing': upgradeProcessing,
      if (useCase != null) 'UseCase': useCase.value,
      if (vPCOptions != null) 'VPCOptions': vPCOptions,
    };
  }
}

/// Specifies the Auto-Tune options: the Auto-Tune desired state for the domain
/// and list of maintenance schedules.
///
/// @nodoc
class AutoTuneOptionsOutput {
  /// Specifies the error message while enabling or disabling the Auto-Tune.
  final String? errorMessage;

  /// Specifies the <code>AutoTuneState</code> for the Elasticsearch domain.
  final AutoTuneState? state;

  AutoTuneOptionsOutput({
    this.errorMessage,
    this.state,
  });

  factory AutoTuneOptionsOutput.fromJson(Map<String, dynamic> json) {
    return AutoTuneOptionsOutput(
      errorMessage: json['ErrorMessage'] as String?,
      state: (json['State'] as String?)?.let(AutoTuneState.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final errorMessage = this.errorMessage;
    final state = this.state;
    return {
      if (errorMessage != null) 'ErrorMessage': errorMessage,
      if (state != null) 'State': state.value,
    };
  }
}

/// @nodoc
class DomainProcessingStatusType {
  static const creating = DomainProcessingStatusType._('Creating');
  static const active = DomainProcessingStatusType._('Active');
  static const modifying = DomainProcessingStatusType._('Modifying');
  static const upgradingEngineVersion =
      DomainProcessingStatusType._('UpgradingEngineVersion');
  static const updatingServiceSoftware =
      DomainProcessingStatusType._('UpdatingServiceSoftware');
  static const isolated = DomainProcessingStatusType._('Isolated');
  static const deleting = DomainProcessingStatusType._('Deleting');

  final String value;

  const DomainProcessingStatusType._(this.value);

  static const values = [
    creating,
    active,
    modifying,
    upgradingEngineVersion,
    updatingServiceSoftware,
    isolated,
    deleting
  ];

  static DomainProcessingStatusType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DomainProcessingStatusType._(value));

  @override
  bool operator ==(other) =>
      other is DomainProcessingStatusType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The progress details of a specific domain configuration change.
///
/// @nodoc
class ChangeProgressStatusDetails {
  /// The unique change identifier associated with a specific domain configuration
  /// change.
  final String? changeId;

  /// The specific stages that the domain is going through to perform the
  /// configuration change.
  final List<ChangeProgressStage>? changeProgressStages;

  /// The list of properties involved in the domain configuration change that are
  /// completed.
  final List<String>? completedProperties;

  /// The current status of the configuration change.
  final ConfigChangeStatus? configChangeStatus;

  /// The IAM principal who initiated the configuration change.
  final InitiatedBy? initiatedBy;

  /// The last time that the status of the configuration change was updated.
  final DateTime? lastUpdatedTime;

  /// The list of properties involved in the domain configuration change that are
  /// still in pending.
  final List<String>? pendingProperties;

  /// The time at which the configuration change is made on the domain.
  final DateTime? startTime;

  /// The overall status of the domain configuration change. This field can take
  /// the following values: <code>PENDING</code>, <code>PROCESSING</code>,
  /// <code>COMPLETED</code> and <code>FAILED</code>
  final OverallChangeStatus? status;

  /// The total number of stages required for the configuration change.
  final int? totalNumberOfStages;

  ChangeProgressStatusDetails({
    this.changeId,
    this.changeProgressStages,
    this.completedProperties,
    this.configChangeStatus,
    this.initiatedBy,
    this.lastUpdatedTime,
    this.pendingProperties,
    this.startTime,
    this.status,
    this.totalNumberOfStages,
  });

  factory ChangeProgressStatusDetails.fromJson(Map<String, dynamic> json) {
    return ChangeProgressStatusDetails(
      changeId: json['ChangeId'] as String?,
      changeProgressStages: (json['ChangeProgressStages'] as List?)
          ?.nonNulls
          .map((e) => ChangeProgressStage.fromJson(e as Map<String, dynamic>))
          .toList(),
      completedProperties: (json['CompletedProperties'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      configChangeStatus: (json['ConfigChangeStatus'] as String?)
          ?.let(ConfigChangeStatus.fromString),
      initiatedBy:
          (json['InitiatedBy'] as String?)?.let(InitiatedBy.fromString),
      lastUpdatedTime: timeStampFromJson(json['LastUpdatedTime']),
      pendingProperties: (json['PendingProperties'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      startTime: timeStampFromJson(json['StartTime']),
      status: (json['Status'] as String?)?.let(OverallChangeStatus.fromString),
      totalNumberOfStages: json['TotalNumberOfStages'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final changeId = this.changeId;
    final changeProgressStages = this.changeProgressStages;
    final completedProperties = this.completedProperties;
    final configChangeStatus = this.configChangeStatus;
    final initiatedBy = this.initiatedBy;
    final lastUpdatedTime = this.lastUpdatedTime;
    final pendingProperties = this.pendingProperties;
    final startTime = this.startTime;
    final status = this.status;
    final totalNumberOfStages = this.totalNumberOfStages;
    return {
      if (changeId != null) 'ChangeId': changeId,
      if (changeProgressStages != null)
        'ChangeProgressStages': changeProgressStages,
      if (completedProperties != null)
        'CompletedProperties': completedProperties,
      if (configChangeStatus != null)
        'ConfigChangeStatus': configChangeStatus.value,
      if (initiatedBy != null) 'InitiatedBy': initiatedBy.value,
      if (lastUpdatedTime != null)
        'LastUpdatedTime': unixTimestampToJson(lastUpdatedTime),
      if (pendingProperties != null) 'PendingProperties': pendingProperties,
      if (startTime != null) 'StartTime': unixTimestampToJson(startTime),
      if (status != null) 'Status': status.value,
      if (totalNumberOfStages != null)
        'TotalNumberOfStages': totalNumberOfStages,
    };
  }
}

/// The overall status value of the domain configuration change.
///
/// @nodoc
class OverallChangeStatus {
  static const pending = OverallChangeStatus._('PENDING');
  static const processing = OverallChangeStatus._('PROCESSING');
  static const completed = OverallChangeStatus._('COMPLETED');
  static const failed = OverallChangeStatus._('FAILED');

  final String value;

  const OverallChangeStatus._(this.value);

  static const values = [pending, processing, completed, failed];

  static OverallChangeStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => OverallChangeStatus._(value));

  @override
  bool operator ==(other) =>
      other is OverallChangeStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A progress stage details of a specific domain configuration change.
///
/// @nodoc
class ChangeProgressStage {
  /// The description of the progress stage.
  final String? description;

  /// The last updated timestamp of the progress stage.
  final DateTime? lastUpdated;

  /// The name of the specific progress stage.
  final String? name;

  /// The overall status of a specific progress stage.
  final String? status;

  ChangeProgressStage({
    this.description,
    this.lastUpdated,
    this.name,
    this.status,
  });

  factory ChangeProgressStage.fromJson(Map<String, dynamic> json) {
    return ChangeProgressStage(
      description: json['Description'] as String?,
      lastUpdated: timeStampFromJson(json['LastUpdated']),
      name: json['Name'] as String?,
      status: json['Status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final description = this.description;
    final lastUpdated = this.lastUpdated;
    final name = this.name;
    final status = this.status;
    return {
      if (description != null) 'Description': description,
      if (lastUpdated != null) 'LastUpdated': unixTimestampToJson(lastUpdated),
      if (name != null) 'Name': name,
      if (status != null) 'Status': status,
    };
  }
}

/// Specifies Auto-Tune type and Auto-Tune action details.
///
/// @nodoc
class AutoTune {
  /// Specifies details of the Auto-Tune action. See the <a
  /// href="https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html"
  /// target="_blank">Developer Guide</a> for more information.
  final AutoTuneDetails? autoTuneDetails;

  /// Specifies Auto-Tune type. Valid value is SCHEDULED_ACTION.
  final AutoTuneType? autoTuneType;

  AutoTune({
    this.autoTuneDetails,
    this.autoTuneType,
  });

  factory AutoTune.fromJson(Map<String, dynamic> json) {
    return AutoTune(
      autoTuneDetails: json['AutoTuneDetails'] != null
          ? AutoTuneDetails.fromJson(
              json['AutoTuneDetails'] as Map<String, dynamic>)
          : null,
      autoTuneType:
          (json['AutoTuneType'] as String?)?.let(AutoTuneType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final autoTuneDetails = this.autoTuneDetails;
    final autoTuneType = this.autoTuneType;
    return {
      if (autoTuneDetails != null) 'AutoTuneDetails': autoTuneDetails,
      if (autoTuneType != null) 'AutoTuneType': autoTuneType.value,
    };
  }
}

/// Specifies Auto-Tune type. Valid value is SCHEDULED_ACTION.
///
/// @nodoc
class AutoTuneType {
  static const scheduledAction = AutoTuneType._('SCHEDULED_ACTION');

  final String value;

  const AutoTuneType._(this.value);

  static const values = [scheduledAction];

  static AutoTuneType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => AutoTuneType._(value));

  @override
  bool operator ==(other) => other is AutoTuneType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Specifies details of the Auto-Tune action. See the <a
/// href="https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html"
/// target="_blank">Developer Guide</a> for more information.
///
/// @nodoc
class AutoTuneDetails {
  final ScheduledAutoTuneDetails? scheduledAutoTuneDetails;

  AutoTuneDetails({
    this.scheduledAutoTuneDetails,
  });

  factory AutoTuneDetails.fromJson(Map<String, dynamic> json) {
    return AutoTuneDetails(
      scheduledAutoTuneDetails: json['ScheduledAutoTuneDetails'] != null
          ? ScheduledAutoTuneDetails.fromJson(
              json['ScheduledAutoTuneDetails'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final scheduledAutoTuneDetails = this.scheduledAutoTuneDetails;
    return {
      if (scheduledAutoTuneDetails != null)
        'ScheduledAutoTuneDetails': scheduledAutoTuneDetails,
    };
  }
}

/// Specifies details of the scheduled Auto-Tune action. See the <a
/// href="https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html"
/// target="_blank">Developer Guide</a> for more information.
///
/// @nodoc
class ScheduledAutoTuneDetails {
  /// Specifies Auto-Tune action description.
  final String? action;

  /// Specifies Auto-Tune action type. Valid values are JVM_HEAP_SIZE_TUNING and
  /// JVM_YOUNG_GEN_TUNING.
  final ScheduledAutoTuneActionType? actionType;

  /// Specifies timestamp for the Auto-Tune action scheduled for the domain.
  final DateTime? date;

  /// Specifies Auto-Tune action severity. Valid values are LOW, MEDIUM and HIGH.
  final ScheduledAutoTuneSeverityType? severity;

  ScheduledAutoTuneDetails({
    this.action,
    this.actionType,
    this.date,
    this.severity,
  });

  factory ScheduledAutoTuneDetails.fromJson(Map<String, dynamic> json) {
    return ScheduledAutoTuneDetails(
      action: json['Action'] as String?,
      actionType: (json['ActionType'] as String?)
          ?.let(ScheduledAutoTuneActionType.fromString),
      date: timeStampFromJson(json['Date']),
      severity: (json['Severity'] as String?)
          ?.let(ScheduledAutoTuneSeverityType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final action = this.action;
    final actionType = this.actionType;
    final date = this.date;
    final severity = this.severity;
    return {
      if (action != null) 'Action': action,
      if (actionType != null) 'ActionType': actionType.value,
      if (date != null) 'Date': unixTimestampToJson(date),
      if (severity != null) 'Severity': severity.value,
    };
  }
}

/// Specifies Auto-Tune action type. Valid values are JVM_HEAP_SIZE_TUNING and
/// JVM_YOUNG_GEN_TUNING.
///
/// @nodoc
class ScheduledAutoTuneActionType {
  static const jvmHeapSizeTuning =
      ScheduledAutoTuneActionType._('JVM_HEAP_SIZE_TUNING');
  static const jvmYoungGenTuning =
      ScheduledAutoTuneActionType._('JVM_YOUNG_GEN_TUNING');

  final String value;

  const ScheduledAutoTuneActionType._(this.value);

  static const values = [jvmHeapSizeTuning, jvmYoungGenTuning];

  static ScheduledAutoTuneActionType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ScheduledAutoTuneActionType._(value));

  @override
  bool operator ==(other) =>
      other is ScheduledAutoTuneActionType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Specifies Auto-Tune action severity. Valid values are LOW, MEDIUM and HIGH.
///
/// @nodoc
class ScheduledAutoTuneSeverityType {
  static const low = ScheduledAutoTuneSeverityType._('LOW');
  static const medium = ScheduledAutoTuneSeverityType._('MEDIUM');
  static const high = ScheduledAutoTuneSeverityType._('HIGH');

  final String value;

  const ScheduledAutoTuneSeverityType._(this.value);

  static const values = [low, medium, high];

  static ScheduledAutoTuneSeverityType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ScheduledAutoTuneSeverityType._(value));

  @override
  bool operator ==(other) =>
      other is ScheduledAutoTuneSeverityType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Specifies the Auto-Tune options: the Auto-Tune desired state for the domain
/// and list of maintenance schedules.
///
/// @nodoc
class AutoTuneOptionsInput {
  /// Specifies the Auto-Tune desired state. Valid values are ENABLED, DISABLED.
  final AutoTuneDesiredState? desiredState;

  /// Specifies list of maitenance schedules. See the <a
  /// href="https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html"
  /// target="_blank">Developer Guide</a> for more information.
  final List<AutoTuneMaintenanceSchedule>? maintenanceSchedules;

  AutoTuneOptionsInput({
    this.desiredState,
    this.maintenanceSchedules,
  });

  Map<String, dynamic> toJson() {
    final desiredState = this.desiredState;
    final maintenanceSchedules = this.maintenanceSchedules;
    return {
      if (desiredState != null) 'DesiredState': desiredState.value,
      if (maintenanceSchedules != null)
        'MaintenanceSchedules': maintenanceSchedules,
    };
  }
}

/// A property change that was cancelled for an Amazon OpenSearch Service
/// domain.
///
/// @nodoc
class CancelledChangeProperty {
  /// The current value of the property, after the change was cancelled.
  final String? activeValue;

  /// The pending value of the property that was cancelled. This would have been
  /// the eventual value of the property if the chance had not been cancelled.
  final String? cancelledValue;

  /// The name of the property whose change was cancelled.
  final String? propertyName;

  CancelledChangeProperty({
    this.activeValue,
    this.cancelledValue,
    this.propertyName,
  });

  factory CancelledChangeProperty.fromJson(Map<String, dynamic> json) {
    return CancelledChangeProperty(
      activeValue: json['ActiveValue'] as String?,
      cancelledValue: json['CancelledValue'] as String?,
      propertyName: json['PropertyName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final activeValue = this.activeValue;
    final cancelledValue = this.cancelledValue;
    final propertyName = this.propertyName;
    return {
      if (activeValue != null) 'ActiveValue': activeValue,
      if (cancelledValue != null) 'CancelledValue': cancelledValue,
      if (propertyName != null) 'PropertyName': propertyName,
    };
  }
}

/// @nodoc
class AccessDeniedException extends _s.GenericAwsException {
  AccessDeniedException({String? type, String? message})
      : super(type: type, code: 'AccessDeniedException', message: message);
}

/// @nodoc
class BaseException extends _s.GenericAwsException {
  BaseException({String? type, String? message})
      : super(type: type, code: 'BaseException', message: message);
}

/// @nodoc
class ConflictException extends _s.GenericAwsException {
  ConflictException({String? type, String? message})
      : super(type: type, code: 'ConflictException', message: message);
}

/// @nodoc
class DisabledOperationException extends _s.GenericAwsException {
  DisabledOperationException({String? type, String? message})
      : super(type: type, code: 'DisabledOperationException', message: message);
}

/// @nodoc
class InternalException extends _s.GenericAwsException {
  InternalException({String? type, String? message})
      : super(type: type, code: 'InternalException', message: message);
}

/// @nodoc
class InvalidPaginationTokenException extends _s.GenericAwsException {
  InvalidPaginationTokenException({String? type, String? message})
      : super(
            type: type,
            code: 'InvalidPaginationTokenException',
            message: message);
}

/// @nodoc
class InvalidTypeException extends _s.GenericAwsException {
  InvalidTypeException({String? type, String? message})
      : super(type: type, code: 'InvalidTypeException', message: message);
}

/// @nodoc
class LimitExceededException extends _s.GenericAwsException {
  LimitExceededException({String? type, String? message})
      : super(type: type, code: 'LimitExceededException', message: message);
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
class ResourceNotFoundException extends _s.GenericAwsException {
  ResourceNotFoundException({String? type, String? message})
      : super(type: type, code: 'ResourceNotFoundException', message: message);
}

/// @nodoc
class ValidationException extends _s.GenericAwsException {
  ValidationException({String? type, String? message})
      : super(type: type, code: 'ValidationException', message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'AccessDeniedException': (type, message) =>
      AccessDeniedException(type: type, message: message),
  'BaseException': (type, message) =>
      BaseException(type: type, message: message),
  'ConflictException': (type, message) =>
      ConflictException(type: type, message: message),
  'DisabledOperationException': (type, message) =>
      DisabledOperationException(type: type, message: message),
  'InternalException': (type, message) =>
      InternalException(type: type, message: message),
  'InvalidPaginationTokenException': (type, message) =>
      InvalidPaginationTokenException(type: type, message: message),
  'InvalidTypeException': (type, message) =>
      InvalidTypeException(type: type, message: message),
  'LimitExceededException': (type, message) =>
      LimitExceededException(type: type, message: message),
  'ResourceAlreadyExistsException': (type, message) =>
      ResourceAlreadyExistsException(type: type, message: message),
  'ResourceNotFoundException': (type, message) =>
      ResourceNotFoundException(type: type, message: message),
  'ValidationException': (type, message) =>
      ValidationException(type: type, message: message),
};
