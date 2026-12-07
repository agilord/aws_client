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

import 'v2018_05_10.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// Amazon Web Services Private CA Connector for Active Directory creates a
/// connector between Amazon Web Services Private CA and Active Directory (AD)
/// that enables you to provision security certificates for AD signed by a
/// private CA that you own. For more information, see <a
/// href="https://docs.aws.amazon.com/privateca/latest/userguide/ad-connector.html">Amazon
/// Web Services Private CA Connector for Active Directory</a>.
class PcaConnectorAd {
  final _s.RestJsonProtocol _protocol;
  factory PcaConnectorAd({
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
      endpointPrefix: 'pca-connector-ad',
    );
    return PcaConnectorAd._(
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
  PcaConnectorAd._({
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

  /// Lists the tags, if any, that are associated with your resource.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) that was returned when you created the
  /// resource.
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

  /// Adds one or more tags to your resource.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) that was returned when you created the
  /// resource.
  ///
  /// Parameter [tags] :
  /// Metadata assigned to a directory registration consisting of a key-value
  /// pair.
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

  /// Removes one or more tags from your resource.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) that was returned when you created the
  /// resource.
  ///
  /// Parameter [tagKeys] :
  /// Specifies a list of tag keys that you want to remove from the specified
  /// resources.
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

  /// Creates a connector between Amazon Web Services Private CA and an Active
  /// Directory. You must specify the private CA, directory ID, and security
  /// groups.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [certificateAuthorityArn] :
  /// The Amazon Resource Name (ARN) of the certificate authority being used.
  ///
  /// Parameter [directoryId] :
  /// The identifier of the Active Directory.
  ///
  /// Parameter [vpcInformation] :
  /// Information about your VPC and security groups used with the connector.
  ///
  /// Parameter [clientToken] :
  /// Idempotency token.
  ///
  /// Parameter [tags] :
  /// Metadata assigned to a connector consisting of a key-value pair.
  Future<CreateConnectorResponse> createConnector({
    required String certificateAuthorityArn,
    required String directoryId,
    required VpcInformation vpcInformation,
    String? clientToken,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'CertificateAuthorityArn': certificateAuthorityArn,
      'DirectoryId': directoryId,
      'VpcInformation': vpcInformation,
      'ClientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (tags != null) 'Tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/connectors',
      exceptionFnMap: _exceptionFns,
    );
    return CreateConnectorResponse.fromJson(response);
  }

  /// Lists information about your connector. You specify the connector on input
  /// by its ARN (Amazon Resource Name).
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [connectorArn] :
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html">CreateConnector</a>.
  Future<GetConnectorResponse> getConnector({
    required String connectorArn,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/connectors/${Uri.encodeComponent(connectorArn)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetConnectorResponse.fromJson(response);
  }

  /// Deletes a connector for Active Directory. You must provide the Amazon
  /// Resource Name (ARN) of the connector that you want to delete. You can find
  /// the ARN by calling the <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_ListConnectors">https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_ListConnectors</a>
  /// action. Deleting a connector does not deregister your directory with
  /// Amazon Web Services Private CA. You can deregister your directory by
  /// calling the <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_DeleteDirectoryRegistration">https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_DeleteDirectoryRegistration</a>
  /// action.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [connectorArn] :
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html">CreateConnector</a>.
  Future<void> deleteConnector({
    required String connectorArn,
  }) async {
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/connectors/${Uri.encodeComponent(connectorArn)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Lists the connectors that you created by using the <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector">https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector</a>
  /// action.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [maxResults] :
  /// Use this parameter when paginating results to specify the maximum number
  /// of items to return in the response on each page. If additional items exist
  /// beyond the number you specify, the <code>NextToken</code> element is sent
  /// in the response. Use this <code>NextToken</code> value in a subsequent
  /// request to retrieve additional items.
  ///
  /// Parameter [nextToken] :
  /// Use this parameter when paginating results in a subsequent request after
  /// you receive a response with truncated results. Set it to the value of the
  /// <code>NextToken</code> parameter from the response you just received.
  Future<ListConnectorsResponse> listConnectors({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1000,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'MaxResults': [maxResults.toString()],
      if (nextToken != null) 'NextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/connectors',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListConnectorsResponse.fromJson(response);
  }

  /// Creates a directory registration that authorizes communication between
  /// Amazon Web Services Private CA and an Active Directory
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [directoryId] :
  /// The identifier of the Active Directory.
  ///
  /// Parameter [clientToken] :
  /// Idempotency token.
  ///
  /// Parameter [tags] :
  /// Metadata assigned to a directory registration consisting of a key-value
  /// pair.
  Future<CreateDirectoryRegistrationResponse> createDirectoryRegistration({
    required String directoryId,
    String? clientToken,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'DirectoryId': directoryId,
      'ClientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (tags != null) 'Tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/directoryRegistrations',
      exceptionFnMap: _exceptionFns,
    );
    return CreateDirectoryRegistrationResponse.fromJson(response);
  }

  /// A structure that contains information about your directory registration.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [directoryRegistrationArn] :
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration.html">CreateDirectoryRegistration</a>.
  Future<GetDirectoryRegistrationResponse> getDirectoryRegistration({
    required String directoryRegistrationArn,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/directoryRegistrations/${Uri.encodeComponent(directoryRegistrationArn)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetDirectoryRegistrationResponse.fromJson(response);
  }

  /// Deletes a directory registration. Deleting a directory registration
  /// deauthorizes Amazon Web Services Private CA with the directory.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [directoryRegistrationArn] :
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration.html">CreateDirectoryRegistration</a>.
  Future<void> deleteDirectoryRegistration({
    required String directoryRegistrationArn,
  }) async {
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/directoryRegistrations/${Uri.encodeComponent(directoryRegistrationArn)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Lists the directory registrations that you created by using the <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration">https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration</a>
  /// action.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [maxResults] :
  /// Use this parameter when paginating results to specify the maximum number
  /// of items to return in the response on each page. If additional items exist
  /// beyond the number you specify, the <code>NextToken</code> element is sent
  /// in the response. Use this <code>NextToken</code> value in a subsequent
  /// request to retrieve additional items.
  ///
  /// Parameter [nextToken] :
  /// Use this parameter when paginating results in a subsequent request after
  /// you receive a response with truncated results. Set it to the value of the
  /// <code>NextToken</code> parameter from the response you just received.
  Future<ListDirectoryRegistrationsResponse> listDirectoryRegistrations({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1000,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'MaxResults': [maxResults.toString()],
      if (nextToken != null) 'NextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/directoryRegistrations',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListDirectoryRegistrationsResponse.fromJson(response);
  }

  /// Creates a service principal name (SPN) for the service account in Active
  /// Directory. Kerberos authentication uses SPNs to associate a service
  /// instance with a service sign-in account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [connectorArn] :
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html">CreateConnector</a>.
  ///
  /// Parameter [directoryRegistrationArn] :
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration.html">CreateDirectoryRegistration</a>.
  ///
  /// Parameter [clientToken] :
  /// Idempotency token.
  Future<void> createServicePrincipalName({
    required String connectorArn,
    required String directoryRegistrationArn,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'ClientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/directoryRegistrations/${Uri.encodeComponent(directoryRegistrationArn)}/servicePrincipalNames/${Uri.encodeComponent(connectorArn)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Lists the service principal name that the connector uses to authenticate
  /// with Active Directory.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [connectorArn] :
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html">CreateConnector</a>.
  ///
  /// Parameter [directoryRegistrationArn] :
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration.html">CreateDirectoryRegistration</a>.
  Future<GetServicePrincipalNameResponse> getServicePrincipalName({
    required String connectorArn,
    required String directoryRegistrationArn,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/directoryRegistrations/${Uri.encodeComponent(directoryRegistrationArn)}/servicePrincipalNames/${Uri.encodeComponent(connectorArn)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetServicePrincipalNameResponse.fromJson(response);
  }

  /// Deletes the service principal name (SPN) used by a connector to
  /// authenticate with your Active Directory.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [connectorArn] :
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html">CreateConnector</a>.
  ///
  /// Parameter [directoryRegistrationArn] :
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration.html">CreateDirectoryRegistration</a>.
  Future<void> deleteServicePrincipalName({
    required String connectorArn,
    required String directoryRegistrationArn,
  }) async {
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/directoryRegistrations/${Uri.encodeComponent(directoryRegistrationArn)}/servicePrincipalNames/${Uri.encodeComponent(connectorArn)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Lists the service principal names that the connector uses to authenticate
  /// with Active Directory.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [directoryRegistrationArn] :
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration.html">CreateDirectoryRegistration</a>.
  ///
  /// Parameter [maxResults] :
  /// Use this parameter when paginating results to specify the maximum number
  /// of items to return in the response on each page. If additional items exist
  /// beyond the number you specify, the <code>NextToken</code> element is sent
  /// in the response. Use this <code>NextToken</code> value in a subsequent
  /// request to retrieve additional items.
  ///
  /// Parameter [nextToken] :
  /// Use this parameter when paginating results in a subsequent request after
  /// you receive a response with truncated results. Set it to the value of the
  /// <code>NextToken</code> parameter from the response you just received.
  Future<ListServicePrincipalNamesResponse> listServicePrincipalNames({
    required String directoryRegistrationArn,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1000,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'MaxResults': [maxResults.toString()],
      if (nextToken != null) 'NextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/directoryRegistrations/${Uri.encodeComponent(directoryRegistrationArn)}/servicePrincipalNames',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListServicePrincipalNamesResponse.fromJson(response);
  }

  /// Create a group access control entry. Allow or deny Active Directory groups
  /// from enrolling and/or autoenrolling with the template based on the group
  /// security identifiers (SIDs).
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [accessRights] :
  /// Allow or deny permissions for an Active Directory group to enroll or
  /// autoenroll certificates for a template.
  ///
  /// Parameter [groupDisplayName] :
  /// Name of the Active Directory group. This name does not need to match the
  /// group name in Active Directory.
  ///
  /// Parameter [groupSecurityIdentifier] :
  /// Security identifier (SID) of the group object from Active Directory. The
  /// SID starts with "S-".
  ///
  /// Parameter [templateArn] :
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html">CreateTemplate</a>.
  ///
  /// Parameter [clientToken] :
  /// Idempotency token.
  Future<void> createTemplateGroupAccessControlEntry({
    required AccessRights accessRights,
    required String groupDisplayName,
    required String groupSecurityIdentifier,
    required String templateArn,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'AccessRights': accessRights,
      'GroupDisplayName': groupDisplayName,
      'GroupSecurityIdentifier': groupSecurityIdentifier,
      'ClientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/templates/${Uri.encodeComponent(templateArn)}/accessControlEntries',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Retrieves the group access control entries for a template.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [groupSecurityIdentifier] :
  /// Security identifier (SID) of the group object from Active Directory. The
  /// SID starts with "S-".
  ///
  /// Parameter [templateArn] :
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html">CreateTemplate</a>.
  Future<GetTemplateGroupAccessControlEntryResponse>
      getTemplateGroupAccessControlEntry({
    required String groupSecurityIdentifier,
    required String templateArn,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/templates/${Uri.encodeComponent(templateArn)}/accessControlEntries/${Uri.encodeComponent(groupSecurityIdentifier)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetTemplateGroupAccessControlEntryResponse.fromJson(response);
  }

  /// Update a group access control entry you created using <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplateGroupAccessControlEntry.html">CreateTemplateGroupAccessControlEntry</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [groupSecurityIdentifier] :
  /// Security identifier (SID) of the group object from Active Directory. The
  /// SID starts with "S-".
  ///
  /// Parameter [templateArn] :
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html">CreateTemplate</a>.
  ///
  /// Parameter [accessRights] :
  /// Allow or deny permissions for an Active Directory group to enroll or
  /// autoenroll certificates for a template.
  ///
  /// Parameter [groupDisplayName] :
  /// Name of the Active Directory group. This name does not need to match the
  /// group name in Active Directory.
  Future<void> updateTemplateGroupAccessControlEntry({
    required String groupSecurityIdentifier,
    required String templateArn,
    AccessRights? accessRights,
    String? groupDisplayName,
  }) async {
    final $payload = <String, dynamic>{
      if (accessRights != null) 'AccessRights': accessRights,
      if (groupDisplayName != null) 'GroupDisplayName': groupDisplayName,
    };
    await _protocol.send(
      payload: $payload,
      method: 'PATCH',
      requestUri:
          '/templates/${Uri.encodeComponent(templateArn)}/accessControlEntries/${Uri.encodeComponent(groupSecurityIdentifier)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes a group access control entry.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [groupSecurityIdentifier] :
  /// Security identifier (SID) of the group object from Active Directory. The
  /// SID starts with "S-".
  ///
  /// Parameter [templateArn] :
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html">CreateTemplate</a>.
  Future<void> deleteTemplateGroupAccessControlEntry({
    required String groupSecurityIdentifier,
    required String templateArn,
  }) async {
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/templates/${Uri.encodeComponent(templateArn)}/accessControlEntries/${Uri.encodeComponent(groupSecurityIdentifier)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Lists group access control entries you created.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [templateArn] :
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html">CreateTemplate</a>.
  ///
  /// Parameter [maxResults] :
  /// Use this parameter when paginating results to specify the maximum number
  /// of items to return in the response on each page. If additional items exist
  /// beyond the number you specify, the <code>NextToken</code> element is sent
  /// in the response. Use this <code>NextToken</code> value in a subsequent
  /// request to retrieve additional items.
  ///
  /// Parameter [nextToken] :
  /// Use this parameter when paginating results in a subsequent request after
  /// you receive a response with truncated results. Set it to the value of the
  /// <code>NextToken</code> parameter from the response you just received.
  Future<ListTemplateGroupAccessControlEntriesResponse>
      listTemplateGroupAccessControlEntries({
    required String templateArn,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1000,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'MaxResults': [maxResults.toString()],
      if (nextToken != null) 'NextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/templates/${Uri.encodeComponent(templateArn)}/accessControlEntries',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListTemplateGroupAccessControlEntriesResponse.fromJson(response);
  }

  /// Creates an Active Directory compatible certificate template. The
  /// connectors issues certificates using these templates based on the
  /// requester’s Active Directory group membership.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceQuotaExceededException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [connectorArn] :
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html">CreateConnector</a>.
  ///
  /// Parameter [definition] :
  /// Template configuration to define the information included in certificates.
  /// Define certificate validity and renewal periods, certificate request
  /// handling and enrollment options, key usage extensions, application
  /// policies, and cryptography settings.
  ///
  /// Parameter [name] :
  /// Name of the template. The template name must be unique.
  ///
  /// Parameter [clientToken] :
  /// Idempotency token.
  ///
  /// Parameter [tags] :
  /// Metadata assigned to a template consisting of a key-value pair.
  Future<CreateTemplateResponse> createTemplate({
    required String connectorArn,
    required TemplateDefinition definition,
    required String name,
    String? clientToken,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'ConnectorArn': connectorArn,
      'Definition': definition,
      'Name': name,
      'ClientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (tags != null) 'Tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/templates',
      exceptionFnMap: _exceptionFns,
    );
    return CreateTemplateResponse.fromJson(response);
  }

  /// Retrieves a certificate template that the connector uses to issue
  /// certificates from a private CA.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [templateArn] :
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html">CreateTemplate</a>.
  Future<GetTemplateResponse> getTemplate({
    required String templateArn,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/templates/${Uri.encodeComponent(templateArn)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetTemplateResponse.fromJson(response);
  }

  /// Update template configuration to define the information included in
  /// certificates.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [templateArn] :
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html">CreateTemplate</a>.
  ///
  /// Parameter [definition] :
  /// Template configuration to define the information included in certificates.
  /// Define certificate validity and renewal periods, certificate request
  /// handling and enrollment options, key usage extensions, application
  /// policies, and cryptography settings.
  ///
  /// Parameter [reenrollAllCertificateHolders] :
  /// This setting allows the major version of a template to be increased
  /// automatically. All members of Active Directory groups that are allowed to
  /// enroll with a template will receive a new certificate issued using that
  /// template.
  Future<void> updateTemplate({
    required String templateArn,
    TemplateDefinition? definition,
    bool? reenrollAllCertificateHolders,
  }) async {
    final $payload = <String, dynamic>{
      if (definition != null) 'Definition': definition,
      if (reenrollAllCertificateHolders != null)
        'ReenrollAllCertificateHolders': reenrollAllCertificateHolders,
    };
    await _protocol.send(
      payload: $payload,
      method: 'PATCH',
      requestUri: '/templates/${Uri.encodeComponent(templateArn)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes a template. Certificates issued using the template are still valid
  /// until they are revoked or expired.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [templateArn] :
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html">CreateTemplate</a>.
  Future<void> deleteTemplate({
    required String templateArn,
  }) async {
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/templates/${Uri.encodeComponent(templateArn)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Lists the templates, if any, that are associated with a connector.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [connectorArn] :
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html">CreateConnector</a>.
  ///
  /// Parameter [maxResults] :
  /// Use this parameter when paginating results to specify the maximum number
  /// of items to return in the response on each page. If additional items exist
  /// beyond the number you specify, the <code>NextToken</code> element is sent
  /// in the response. Use this <code>NextToken</code> value in a subsequent
  /// request to retrieve additional items.
  ///
  /// Parameter [nextToken] :
  /// Use this parameter when paginating results in a subsequent request after
  /// you receive a response with truncated results. Set it to the value of the
  /// <code>NextToken</code> parameter from the response you just received.
  Future<ListTemplatesResponse> listTemplates({
    required String connectorArn,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1000,
    );
    final $query = <String, List<String>>{
      'ConnectorArn': [connectorArn],
      if (maxResults != null) 'MaxResults': [maxResults.toString()],
      if (nextToken != null) 'NextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/templates',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListTemplatesResponse.fromJson(response);
  }
}

/// @nodoc
class ListTagsForResourceResponse {
  /// The tags, if any, that are associated with your resource.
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
class CreateConnectorResponse {
  /// If successful, the Amazon Resource Name (ARN) of the connector for Active
  /// Directory.
  final String? connectorArn;

  CreateConnectorResponse({
    this.connectorArn,
  });

  factory CreateConnectorResponse.fromJson(Map<String, dynamic> json) {
    return CreateConnectorResponse(
      connectorArn: json['ConnectorArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final connectorArn = this.connectorArn;
    return {
      if (connectorArn != null) 'ConnectorArn': connectorArn,
    };
  }
}

/// @nodoc
class GetConnectorResponse {
  /// A structure that contains information about your connector.
  final Connector? connector;

  GetConnectorResponse({
    this.connector,
  });

  factory GetConnectorResponse.fromJson(Map<String, dynamic> json) {
    return GetConnectorResponse(
      connector: json['Connector'] != null
          ? Connector.fromJson(json['Connector'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final connector = this.connector;
    return {
      if (connector != null) 'Connector': connector,
    };
  }
}

/// @nodoc
class ListConnectorsResponse {
  /// Summary information about each connector you have created.
  final List<ConnectorSummary>? connectors;

  /// Use this parameter when paginating results in a subsequent request after you
  /// receive a response with truncated results. Set it to the value of the
  /// NextToken parameter from the response you just received.
  final String? nextToken;

  ListConnectorsResponse({
    this.connectors,
    this.nextToken,
  });

  factory ListConnectorsResponse.fromJson(Map<String, dynamic> json) {
    return ListConnectorsResponse(
      connectors: (json['Connectors'] as List?)
          ?.nonNulls
          .map((e) => ConnectorSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final connectors = this.connectors;
    final nextToken = this.nextToken;
    return {
      if (connectors != null) 'Connectors': connectors,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class CreateDirectoryRegistrationResponse {
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration.html">CreateDirectoryRegistration</a>.
  final String? directoryRegistrationArn;

  CreateDirectoryRegistrationResponse({
    this.directoryRegistrationArn,
  });

  factory CreateDirectoryRegistrationResponse.fromJson(
      Map<String, dynamic> json) {
    return CreateDirectoryRegistrationResponse(
      directoryRegistrationArn: json['DirectoryRegistrationArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final directoryRegistrationArn = this.directoryRegistrationArn;
    return {
      if (directoryRegistrationArn != null)
        'DirectoryRegistrationArn': directoryRegistrationArn,
    };
  }
}

/// @nodoc
class GetDirectoryRegistrationResponse {
  /// The directory registration represents the authorization of the connector
  /// service with a directory.
  final DirectoryRegistration? directoryRegistration;

  GetDirectoryRegistrationResponse({
    this.directoryRegistration,
  });

  factory GetDirectoryRegistrationResponse.fromJson(Map<String, dynamic> json) {
    return GetDirectoryRegistrationResponse(
      directoryRegistration: json['DirectoryRegistration'] != null
          ? DirectoryRegistration.fromJson(
              json['DirectoryRegistration'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final directoryRegistration = this.directoryRegistration;
    return {
      if (directoryRegistration != null)
        'DirectoryRegistration': directoryRegistration,
    };
  }
}

/// @nodoc
class ListDirectoryRegistrationsResponse {
  /// Summary information about each directory registration you have created.
  final List<DirectoryRegistrationSummary>? directoryRegistrations;

  /// Use this parameter when paginating results in a subsequent request after you
  /// receive a response with truncated results. Set it to the value of the
  /// <code>NextToken</code> parameter from the response you just received.
  final String? nextToken;

  ListDirectoryRegistrationsResponse({
    this.directoryRegistrations,
    this.nextToken,
  });

  factory ListDirectoryRegistrationsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListDirectoryRegistrationsResponse(
      directoryRegistrations: (json['DirectoryRegistrations'] as List?)
          ?.nonNulls
          .map((e) =>
              DirectoryRegistrationSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final directoryRegistrations = this.directoryRegistrations;
    final nextToken = this.nextToken;
    return {
      if (directoryRegistrations != null)
        'DirectoryRegistrations': directoryRegistrations,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class GetServicePrincipalNameResponse {
  /// The service principal name that the connector uses to authenticate with
  /// Active Directory.
  final ServicePrincipalName? servicePrincipalName;

  GetServicePrincipalNameResponse({
    this.servicePrincipalName,
  });

  factory GetServicePrincipalNameResponse.fromJson(Map<String, dynamic> json) {
    return GetServicePrincipalNameResponse(
      servicePrincipalName: json['ServicePrincipalName'] != null
          ? ServicePrincipalName.fromJson(
              json['ServicePrincipalName'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final servicePrincipalName = this.servicePrincipalName;
    return {
      if (servicePrincipalName != null)
        'ServicePrincipalName': servicePrincipalName,
    };
  }
}

/// @nodoc
class ListServicePrincipalNamesResponse {
  /// Use this parameter when paginating results in a subsequent request after you
  /// receive a response with truncated results. Set it to the value of the
  /// <code>NextToken</code> parameter from the response you just received.
  final String? nextToken;

  /// The service principal name, if any, that the connector uses to authenticate
  /// with Active Directory.
  final List<ServicePrincipalNameSummary>? servicePrincipalNames;

  ListServicePrincipalNamesResponse({
    this.nextToken,
    this.servicePrincipalNames,
  });

  factory ListServicePrincipalNamesResponse.fromJson(
      Map<String, dynamic> json) {
    return ListServicePrincipalNamesResponse(
      nextToken: json['NextToken'] as String?,
      servicePrincipalNames: (json['ServicePrincipalNames'] as List?)
          ?.nonNulls
          .map((e) =>
              ServicePrincipalNameSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final servicePrincipalNames = this.servicePrincipalNames;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (servicePrincipalNames != null)
        'ServicePrincipalNames': servicePrincipalNames,
    };
  }
}

/// @nodoc
class GetTemplateGroupAccessControlEntryResponse {
  /// An access control entry allows or denies an Active Directory group from
  /// enrolling and/or autoenrolling with a template.
  final AccessControlEntry? accessControlEntry;

  GetTemplateGroupAccessControlEntryResponse({
    this.accessControlEntry,
  });

  factory GetTemplateGroupAccessControlEntryResponse.fromJson(
      Map<String, dynamic> json) {
    return GetTemplateGroupAccessControlEntryResponse(
      accessControlEntry: json['AccessControlEntry'] != null
          ? AccessControlEntry.fromJson(
              json['AccessControlEntry'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final accessControlEntry = this.accessControlEntry;
    return {
      if (accessControlEntry != null) 'AccessControlEntry': accessControlEntry,
    };
  }
}

/// @nodoc
class ListTemplateGroupAccessControlEntriesResponse {
  /// An access control entry grants or denies permission to an Active Directory
  /// group to enroll certificates for a template.
  final List<AccessControlEntrySummary>? accessControlEntries;

  /// Use this parameter when paginating results in a subsequent request after you
  /// receive a response with truncated results. Set it to the value of the
  /// <code>NextToken</code> parameter from the response you just received.
  final String? nextToken;

  ListTemplateGroupAccessControlEntriesResponse({
    this.accessControlEntries,
    this.nextToken,
  });

  factory ListTemplateGroupAccessControlEntriesResponse.fromJson(
      Map<String, dynamic> json) {
    return ListTemplateGroupAccessControlEntriesResponse(
      accessControlEntries: (json['AccessControlEntries'] as List?)
          ?.nonNulls
          .map((e) =>
              AccessControlEntrySummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accessControlEntries = this.accessControlEntries;
    final nextToken = this.nextToken;
    return {
      if (accessControlEntries != null)
        'AccessControlEntries': accessControlEntries,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class CreateTemplateResponse {
  /// If successful, the Amazon Resource Name (ARN) of the template.
  final String? templateArn;

  CreateTemplateResponse({
    this.templateArn,
  });

  factory CreateTemplateResponse.fromJson(Map<String, dynamic> json) {
    return CreateTemplateResponse(
      templateArn: json['TemplateArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final templateArn = this.templateArn;
    return {
      if (templateArn != null) 'TemplateArn': templateArn,
    };
  }
}

/// @nodoc
class GetTemplateResponse {
  /// A certificate template that the connector uses to issue certificates from a
  /// private CA.
  final Template? template;

  GetTemplateResponse({
    this.template,
  });

  factory GetTemplateResponse.fromJson(Map<String, dynamic> json) {
    return GetTemplateResponse(
      template: json['Template'] != null
          ? Template.fromJson(json['Template'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final template = this.template;
    return {
      if (template != null) 'Template': template,
    };
  }
}

/// @nodoc
class ListTemplatesResponse {
  /// Use this parameter when paginating results in a subsequent request after you
  /// receive a response with truncated results. Set it to the value of the
  /// <code>NextToken</code> parameter from the response you just received.
  final String? nextToken;

  /// Custom configuration templates used when issuing a certificate.
  final List<TemplateSummary>? templates;

  ListTemplatesResponse({
    this.nextToken,
    this.templates,
  });

  factory ListTemplatesResponse.fromJson(Map<String, dynamic> json) {
    return ListTemplatesResponse(
      nextToken: json['NextToken'] as String?,
      templates: (json['Templates'] as List?)
          ?.nonNulls
          .map((e) => TemplateSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final templates = this.templates;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (templates != null) 'Templates': templates,
    };
  }
}

/// An Active Directory compatible certificate template. Connectors issue
/// certificates against these templates based on the requestor's Active
/// Directory group membership.
///
/// @nodoc
class TemplateSummary {
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html">CreateTemplate</a>.
  final String? arn;

  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html">CreateConnector</a>.
  final String? connectorArn;

  /// The date and time that the template was created.
  final DateTime? createdAt;

  /// Template configuration to define the information included in certificates.
  /// Define certificate validity and renewal periods, certificate request
  /// handling and enrollment options, key usage extensions, application policies,
  /// and cryptography settings.
  final TemplateDefinition? definition;

  /// Name of the template. The template name must be unique.
  final String? name;

  /// Object identifier of a template.
  final String? objectIdentifier;

  /// The template schema version. Template schema versions can be v2, v3, or v4.
  /// The template configuration options change based on the template schema
  /// version.
  final int? policySchema;

  /// The revision version of the template. Template updates will increment the
  /// minor revision. Re-enrolling all certificate holders will increment the
  /// major revision.
  final TemplateRevision? revision;

  /// Status of the template. Status can be creating, active, deleting, or failed.
  final TemplateStatus? status;

  /// The date and time that the template was updated.
  final DateTime? updatedAt;

  TemplateSummary({
    this.arn,
    this.connectorArn,
    this.createdAt,
    this.definition,
    this.name,
    this.objectIdentifier,
    this.policySchema,
    this.revision,
    this.status,
    this.updatedAt,
  });

  factory TemplateSummary.fromJson(Map<String, dynamic> json) {
    return TemplateSummary(
      arn: json['Arn'] as String?,
      connectorArn: json['ConnectorArn'] as String?,
      createdAt: timeStampFromJson(json['CreatedAt']),
      definition: json['Definition'] != null
          ? TemplateDefinition.fromJson(
              json['Definition'] as Map<String, dynamic>)
          : null,
      name: json['Name'] as String?,
      objectIdentifier: json['ObjectIdentifier'] as String?,
      policySchema: json['PolicySchema'] as int?,
      revision: json['Revision'] != null
          ? TemplateRevision.fromJson(json['Revision'] as Map<String, dynamic>)
          : null,
      status: (json['Status'] as String?)?.let(TemplateStatus.fromString),
      updatedAt: timeStampFromJson(json['UpdatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final connectorArn = this.connectorArn;
    final createdAt = this.createdAt;
    final definition = this.definition;
    final name = this.name;
    final objectIdentifier = this.objectIdentifier;
    final policySchema = this.policySchema;
    final revision = this.revision;
    final status = this.status;
    final updatedAt = this.updatedAt;
    return {
      if (arn != null) 'Arn': arn,
      if (connectorArn != null) 'ConnectorArn': connectorArn,
      if (createdAt != null) 'CreatedAt': unixTimestampToJson(createdAt),
      if (definition != null) 'Definition': definition,
      if (name != null) 'Name': name,
      if (objectIdentifier != null) 'ObjectIdentifier': objectIdentifier,
      if (policySchema != null) 'PolicySchema': policySchema,
      if (revision != null) 'Revision': revision,
      if (status != null) 'Status': status.value,
      if (updatedAt != null) 'UpdatedAt': unixTimestampToJson(updatedAt),
    };
  }
}

/// Template configuration to define the information included in certificates.
/// Define certificate validity and renewal periods, certificate request
/// handling and enrollment options, key usage extensions, application policies,
/// and cryptography settings.
///
/// @nodoc
class TemplateDefinition {
  /// Template configuration to define the information included in certificates.
  /// Define certificate validity and renewal periods, certificate request
  /// handling and enrollment options, key usage extensions, application policies,
  /// and cryptography settings.
  final TemplateV2? templateV2;

  /// Template configuration to define the information included in certificates.
  /// Define certificate validity and renewal periods, certificate request
  /// handling and enrollment options, key usage extensions, application policies,
  /// and cryptography settings.
  final TemplateV3? templateV3;

  /// Template configuration to define the information included in certificates.
  /// Define certificate validity and renewal periods, certificate request
  /// handling and enrollment options, key usage extensions, application policies,
  /// and cryptography settings.
  final TemplateV4? templateV4;

  TemplateDefinition({
    this.templateV2,
    this.templateV3,
    this.templateV4,
  });

  factory TemplateDefinition.fromJson(Map<String, dynamic> json) {
    return TemplateDefinition(
      templateV2: json['TemplateV2'] != null
          ? TemplateV2.fromJson(json['TemplateV2'] as Map<String, dynamic>)
          : null,
      templateV3: json['TemplateV3'] != null
          ? TemplateV3.fromJson(json['TemplateV3'] as Map<String, dynamic>)
          : null,
      templateV4: json['TemplateV4'] != null
          ? TemplateV4.fromJson(json['TemplateV4'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final templateV2 = this.templateV2;
    final templateV3 = this.templateV3;
    final templateV4 = this.templateV4;
    return {
      if (templateV2 != null) 'TemplateV2': templateV2,
      if (templateV3 != null) 'TemplateV3': templateV3,
      if (templateV4 != null) 'TemplateV4': templateV4,
    };
  }
}

/// @nodoc
class TemplateStatus {
  static const active = TemplateStatus._('ACTIVE');
  static const deleting = TemplateStatus._('DELETING');

  final String value;

  const TemplateStatus._(this.value);

  static const values = [active, deleting];

  static TemplateStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TemplateStatus._(value));

  @override
  bool operator ==(other) => other is TemplateStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The revision version of the template. Template updates will increment the
/// minor revision. Re-enrolling all certificate holders will increment the
/// major revision.
///
/// @nodoc
class TemplateRevision {
  /// The revision version of the template. Re-enrolling all certificate holders
  /// will increment the major revision.
  final int majorRevision;

  /// The revision version of the template. Re-enrolling all certificate holders
  /// will increment the major revision.
  final int minorRevision;

  TemplateRevision({
    required this.majorRevision,
    required this.minorRevision,
  });

  factory TemplateRevision.fromJson(Map<String, dynamic> json) {
    return TemplateRevision(
      majorRevision: (json['MajorRevision'] as int?) ?? 0,
      minorRevision: (json['MinorRevision'] as int?) ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    final majorRevision = this.majorRevision;
    final minorRevision = this.minorRevision;
    return {
      'MajorRevision': majorRevision,
      'MinorRevision': minorRevision,
    };
  }
}

/// v2 template schema that uses Legacy Cryptographic Providers.
///
/// @nodoc
class TemplateV2 {
  /// Certificate validity describes the validity and renewal periods of a
  /// certificate.
  final CertificateValidity certificateValidity;

  /// Enrollment flags describe the enrollment settings for certificates such as
  /// using the existing private key and deleting expired or revoked certificates.
  final EnrollmentFlagsV2 enrollmentFlags;

  /// Extensions describe the key usage extensions and application policies for a
  /// template.
  final ExtensionsV2 extensions;

  /// General flags describe whether the template is used for computers or users
  /// and if the template can be used with autoenrollment.
  final GeneralFlagsV2 generalFlags;

  /// Private key attributes allow you to specify the minimal key length, key
  /// spec, and cryptographic providers for the private key of a certificate for
  /// v2 templates. V2 templates allow you to use Legacy Cryptographic Service
  /// Providers.
  final PrivateKeyAttributesV2 privateKeyAttributes;

  /// Private key flags for v2 templates specify the client compatibility, if the
  /// private key can be exported, and if user input is required when using a
  /// private key.
  final PrivateKeyFlagsV2 privateKeyFlags;

  /// Subject name flags describe the subject name and subject alternate name that
  /// is included in a certificate.
  final SubjectNameFlagsV2 subjectNameFlags;

  /// List of templates in Active Directory that are superseded by this template.
  final List<String>? supersededTemplates;

  TemplateV2({
    required this.certificateValidity,
    required this.enrollmentFlags,
    required this.extensions,
    required this.generalFlags,
    required this.privateKeyAttributes,
    required this.privateKeyFlags,
    required this.subjectNameFlags,
    this.supersededTemplates,
  });

  factory TemplateV2.fromJson(Map<String, dynamic> json) {
    return TemplateV2(
      certificateValidity: CertificateValidity.fromJson(
          (json['CertificateValidity'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      enrollmentFlags: EnrollmentFlagsV2.fromJson(
          (json['EnrollmentFlags'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      extensions: ExtensionsV2.fromJson(
          (json['Extensions'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      generalFlags: GeneralFlagsV2.fromJson(
          (json['GeneralFlags'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      privateKeyAttributes: PrivateKeyAttributesV2.fromJson(
          (json['PrivateKeyAttributes'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      privateKeyFlags: PrivateKeyFlagsV2.fromJson(
          (json['PrivateKeyFlags'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      subjectNameFlags: SubjectNameFlagsV2.fromJson(
          (json['SubjectNameFlags'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      supersededTemplates: (json['SupersededTemplates'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final certificateValidity = this.certificateValidity;
    final enrollmentFlags = this.enrollmentFlags;
    final extensions = this.extensions;
    final generalFlags = this.generalFlags;
    final privateKeyAttributes = this.privateKeyAttributes;
    final privateKeyFlags = this.privateKeyFlags;
    final subjectNameFlags = this.subjectNameFlags;
    final supersededTemplates = this.supersededTemplates;
    return {
      'CertificateValidity': certificateValidity,
      'EnrollmentFlags': enrollmentFlags,
      'Extensions': extensions,
      'GeneralFlags': generalFlags,
      'PrivateKeyAttributes': privateKeyAttributes,
      'PrivateKeyFlags': privateKeyFlags,
      'SubjectNameFlags': subjectNameFlags,
      if (supersededTemplates != null)
        'SupersededTemplates': supersededTemplates,
    };
  }
}

/// v3 template schema that uses Key Storage Providers.
///
/// @nodoc
class TemplateV3 {
  /// Certificate validity describes the validity and renewal periods of a
  /// certificate.
  final CertificateValidity certificateValidity;

  /// Enrollment flags describe the enrollment settings for certificates such as
  /// using the existing private key and deleting expired or revoked certificates.
  final EnrollmentFlagsV3 enrollmentFlags;

  /// Extensions describe the key usage extensions and application policies for a
  /// template.
  final ExtensionsV3 extensions;

  /// General flags describe whether the template is used for computers or users
  /// and if the template can be used with autoenrollment.
  final GeneralFlagsV3 generalFlags;

  /// Specifies the hash algorithm used to hash the private key.
  final HashAlgorithm hashAlgorithm;

  /// Private key attributes allow you to specify the algorithm, minimal key
  /// length, key spec, key usage, and cryptographic providers for the private key
  /// of a certificate for v3 templates. V3 templates allow you to use Key Storage
  /// Providers.
  final PrivateKeyAttributesV3 privateKeyAttributes;

  /// Private key flags for v3 templates specify the client compatibility, if the
  /// private key can be exported, if user input is required when using a private
  /// key, and if an alternate signature algorithm should be used.
  final PrivateKeyFlagsV3 privateKeyFlags;

  /// Subject name flags describe the subject name and subject alternate name that
  /// is included in a certificate.
  final SubjectNameFlagsV3 subjectNameFlags;

  /// List of templates in Active Directory that are superseded by this template.
  final List<String>? supersededTemplates;

  TemplateV3({
    required this.certificateValidity,
    required this.enrollmentFlags,
    required this.extensions,
    required this.generalFlags,
    required this.hashAlgorithm,
    required this.privateKeyAttributes,
    required this.privateKeyFlags,
    required this.subjectNameFlags,
    this.supersededTemplates,
  });

  factory TemplateV3.fromJson(Map<String, dynamic> json) {
    return TemplateV3(
      certificateValidity: CertificateValidity.fromJson(
          (json['CertificateValidity'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      enrollmentFlags: EnrollmentFlagsV3.fromJson(
          (json['EnrollmentFlags'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      extensions: ExtensionsV3.fromJson(
          (json['Extensions'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      generalFlags: GeneralFlagsV3.fromJson(
          (json['GeneralFlags'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      hashAlgorithm:
          HashAlgorithm.fromString((json['HashAlgorithm'] as String?) ?? ''),
      privateKeyAttributes: PrivateKeyAttributesV3.fromJson(
          (json['PrivateKeyAttributes'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      privateKeyFlags: PrivateKeyFlagsV3.fromJson(
          (json['PrivateKeyFlags'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      subjectNameFlags: SubjectNameFlagsV3.fromJson(
          (json['SubjectNameFlags'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      supersededTemplates: (json['SupersededTemplates'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final certificateValidity = this.certificateValidity;
    final enrollmentFlags = this.enrollmentFlags;
    final extensions = this.extensions;
    final generalFlags = this.generalFlags;
    final hashAlgorithm = this.hashAlgorithm;
    final privateKeyAttributes = this.privateKeyAttributes;
    final privateKeyFlags = this.privateKeyFlags;
    final subjectNameFlags = this.subjectNameFlags;
    final supersededTemplates = this.supersededTemplates;
    return {
      'CertificateValidity': certificateValidity,
      'EnrollmentFlags': enrollmentFlags,
      'Extensions': extensions,
      'GeneralFlags': generalFlags,
      'HashAlgorithm': hashAlgorithm.value,
      'PrivateKeyAttributes': privateKeyAttributes,
      'PrivateKeyFlags': privateKeyFlags,
      'SubjectNameFlags': subjectNameFlags,
      if (supersededTemplates != null)
        'SupersededTemplates': supersededTemplates,
    };
  }
}

/// v4 template schema that can use either Legacy Cryptographic Providers or Key
/// Storage Providers.
///
/// @nodoc
class TemplateV4 {
  /// Certificate validity describes the validity and renewal periods of a
  /// certificate.
  final CertificateValidity certificateValidity;

  /// Enrollment flags describe the enrollment settings for certificates using the
  /// existing private key and deleting expired or revoked certificates.
  final EnrollmentFlagsV4 enrollmentFlags;

  /// Extensions describe the key usage extensions and application policies for a
  /// template.
  final ExtensionsV4 extensions;

  /// General flags describe whether the template is used for computers or users
  /// and if the template can be used with autoenrollment.
  final GeneralFlagsV4 generalFlags;

  /// Private key attributes allow you to specify the minimal key length, key
  /// spec, key usage, and cryptographic providers for the private key of a
  /// certificate for v4 templates. V4 templates allow you to use either Key
  /// Storage Providers or Legacy Cryptographic Service Providers. You specify the
  /// cryptography provider category in private key flags.
  final PrivateKeyAttributesV4 privateKeyAttributes;

  /// Private key flags for v4 templates specify the client compatibility, if the
  /// private key can be exported, if user input is required when using a private
  /// key, if an alternate signature algorithm should be used, and if certificates
  /// are renewed using the same private key.
  final PrivateKeyFlagsV4 privateKeyFlags;

  /// Subject name flags describe the subject name and subject alternate name that
  /// is included in a certificate.
  final SubjectNameFlagsV4 subjectNameFlags;

  /// Specifies the hash algorithm used to hash the private key. Hash algorithm
  /// can only be specified when using Key Storage Providers.
  final HashAlgorithm? hashAlgorithm;

  /// List of templates in Active Directory that are superseded by this template.
  final List<String>? supersededTemplates;

  TemplateV4({
    required this.certificateValidity,
    required this.enrollmentFlags,
    required this.extensions,
    required this.generalFlags,
    required this.privateKeyAttributes,
    required this.privateKeyFlags,
    required this.subjectNameFlags,
    this.hashAlgorithm,
    this.supersededTemplates,
  });

  factory TemplateV4.fromJson(Map<String, dynamic> json) {
    return TemplateV4(
      certificateValidity: CertificateValidity.fromJson(
          (json['CertificateValidity'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      enrollmentFlags: EnrollmentFlagsV4.fromJson(
          (json['EnrollmentFlags'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      extensions: ExtensionsV4.fromJson(
          (json['Extensions'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      generalFlags: GeneralFlagsV4.fromJson(
          (json['GeneralFlags'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      privateKeyAttributes: PrivateKeyAttributesV4.fromJson(
          (json['PrivateKeyAttributes'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      privateKeyFlags: PrivateKeyFlagsV4.fromJson(
          (json['PrivateKeyFlags'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      subjectNameFlags: SubjectNameFlagsV4.fromJson(
          (json['SubjectNameFlags'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      hashAlgorithm:
          (json['HashAlgorithm'] as String?)?.let(HashAlgorithm.fromString),
      supersededTemplates: (json['SupersededTemplates'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final certificateValidity = this.certificateValidity;
    final enrollmentFlags = this.enrollmentFlags;
    final extensions = this.extensions;
    final generalFlags = this.generalFlags;
    final privateKeyAttributes = this.privateKeyAttributes;
    final privateKeyFlags = this.privateKeyFlags;
    final subjectNameFlags = this.subjectNameFlags;
    final hashAlgorithm = this.hashAlgorithm;
    final supersededTemplates = this.supersededTemplates;
    return {
      'CertificateValidity': certificateValidity,
      'EnrollmentFlags': enrollmentFlags,
      'Extensions': extensions,
      'GeneralFlags': generalFlags,
      'PrivateKeyAttributes': privateKeyAttributes,
      'PrivateKeyFlags': privateKeyFlags,
      'SubjectNameFlags': subjectNameFlags,
      if (hashAlgorithm != null) 'HashAlgorithm': hashAlgorithm.value,
      if (supersededTemplates != null)
        'SupersededTemplates': supersededTemplates,
    };
  }
}

/// Information describing the end of the validity period of the certificate.
/// This parameter sets the “Not After” date for the certificate. Certificate
/// validity is the period of time during which a certificate is valid. Validity
/// can be expressed as an explicit date and time when the certificate expires,
/// or as a span of time after issuance, stated in days, months, or years. For
/// more information, see Validity in RFC 5280. This value is unaffected when
/// ValidityNotBefore is also specified. For example, if Validity is set to 20
/// days in the future, the certificate will expire 20 days from issuance time
/// regardless of the ValidityNotBefore value.
///
/// @nodoc
class CertificateValidity {
  /// Renewal period is the period of time before certificate expiration when a
  /// new certificate will be requested.
  final ValidityPeriod renewalPeriod;

  /// Information describing the end of the validity period of the certificate.
  /// This parameter sets the “Not After” date for the certificate. Certificate
  /// validity is the period of time during which a certificate is valid. Validity
  /// can be expressed as an explicit date and time when the certificate expires,
  /// or as a span of time after issuance, stated in days, months, or years. For
  /// more information, see Validity in RFC 5280. This value is unaffected when
  /// ValidityNotBefore is also specified. For example, if Validity is set to 20
  /// days in the future, the certificate will expire 20 days from issuance time
  /// regardless of the ValidityNotBefore value.
  final ValidityPeriod validityPeriod;

  CertificateValidity({
    required this.renewalPeriod,
    required this.validityPeriod,
  });

  factory CertificateValidity.fromJson(Map<String, dynamic> json) {
    return CertificateValidity(
      renewalPeriod: ValidityPeriod.fromJson(
          (json['RenewalPeriod'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      validityPeriod: ValidityPeriod.fromJson(
          (json['ValidityPeriod'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final renewalPeriod = this.renewalPeriod;
    final validityPeriod = this.validityPeriod;
    return {
      'RenewalPeriod': renewalPeriod,
      'ValidityPeriod': validityPeriod,
    };
  }
}

/// Defines the attributes of the private key.
///
/// @nodoc
class PrivateKeyAttributesV4 {
  /// Defines the purpose of the private key. Set it to "KEY_EXCHANGE" or
  /// "SIGNATURE" value.
  final KeySpec keySpec;

  /// Set the minimum key length of the private key.
  final int minimalKeyLength;

  /// Defines the algorithm used to generate the private key.
  final PrivateKeyAlgorithm? algorithm;

  /// Defines the cryptographic providers used to generate the private key.
  final List<String>? cryptoProviders;

  /// The key usage property defines the purpose of the private key contained in
  /// the certificate. You can specify specific purposes using property flags or
  /// all by using property type ALL.
  final KeyUsageProperty? keyUsageProperty;

  PrivateKeyAttributesV4({
    required this.keySpec,
    required this.minimalKeyLength,
    this.algorithm,
    this.cryptoProviders,
    this.keyUsageProperty,
  });

  factory PrivateKeyAttributesV4.fromJson(Map<String, dynamic> json) {
    return PrivateKeyAttributesV4(
      keySpec: KeySpec.fromString((json['KeySpec'] as String?) ?? ''),
      minimalKeyLength: (json['MinimalKeyLength'] as int?) ?? 0,
      algorithm:
          (json['Algorithm'] as String?)?.let(PrivateKeyAlgorithm.fromString),
      cryptoProviders: (json['CryptoProviders'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      keyUsageProperty: json['KeyUsageProperty'] != null
          ? KeyUsageProperty.fromJson(
              json['KeyUsageProperty'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final keySpec = this.keySpec;
    final minimalKeyLength = this.minimalKeyLength;
    final algorithm = this.algorithm;
    final cryptoProviders = this.cryptoProviders;
    final keyUsageProperty = this.keyUsageProperty;
    return {
      'KeySpec': keySpec.value,
      'MinimalKeyLength': minimalKeyLength,
      if (algorithm != null) 'Algorithm': algorithm.value,
      if (cryptoProviders != null) 'CryptoProviders': cryptoProviders,
      if (keyUsageProperty != null) 'KeyUsageProperty': keyUsageProperty,
    };
  }
}

/// Private key flags for v4 templates specify the client compatibility, if the
/// private key can be exported, if user input is required when using a private
/// key, if an alternate signature algorithm should be used, and if certificates
/// are renewed using the same private key.
///
/// @nodoc
class PrivateKeyFlagsV4 {
  /// Defines the minimum client compatibility.
  final ClientCompatibilityV4 clientVersion;

  /// Allows the private key to be exported.
  final bool? exportableKey;

  /// Requires the PKCS #1 v2.1 signature format for certificates. You should
  /// verify that your CA, objects, and applications can accept this signature
  /// format.
  final bool? requireAlternateSignatureAlgorithm;

  /// Renew certificate using the same private key.
  final bool? requireSameKeyRenewal;

  /// Require user input when using the private key for enrollment.
  final bool? strongKeyProtectionRequired;

  /// Specifies the cryptographic service provider category used to generate
  /// private keys. Set to TRUE to use Legacy Cryptographic Service Providers and
  /// FALSE to use Key Storage Providers.
  final bool? useLegacyProvider;

  PrivateKeyFlagsV4({
    required this.clientVersion,
    this.exportableKey,
    this.requireAlternateSignatureAlgorithm,
    this.requireSameKeyRenewal,
    this.strongKeyProtectionRequired,
    this.useLegacyProvider,
  });

  factory PrivateKeyFlagsV4.fromJson(Map<String, dynamic> json) {
    return PrivateKeyFlagsV4(
      clientVersion: ClientCompatibilityV4.fromString(
          (json['ClientVersion'] as String?) ?? ''),
      exportableKey: json['ExportableKey'] as bool?,
      requireAlternateSignatureAlgorithm:
          json['RequireAlternateSignatureAlgorithm'] as bool?,
      requireSameKeyRenewal: json['RequireSameKeyRenewal'] as bool?,
      strongKeyProtectionRequired: json['StrongKeyProtectionRequired'] as bool?,
      useLegacyProvider: json['UseLegacyProvider'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final clientVersion = this.clientVersion;
    final exportableKey = this.exportableKey;
    final requireAlternateSignatureAlgorithm =
        this.requireAlternateSignatureAlgorithm;
    final requireSameKeyRenewal = this.requireSameKeyRenewal;
    final strongKeyProtectionRequired = this.strongKeyProtectionRequired;
    final useLegacyProvider = this.useLegacyProvider;
    return {
      'ClientVersion': clientVersion.value,
      if (exportableKey != null) 'ExportableKey': exportableKey,
      if (requireAlternateSignatureAlgorithm != null)
        'RequireAlternateSignatureAlgorithm':
            requireAlternateSignatureAlgorithm,
      if (requireSameKeyRenewal != null)
        'RequireSameKeyRenewal': requireSameKeyRenewal,
      if (strongKeyProtectionRequired != null)
        'StrongKeyProtectionRequired': strongKeyProtectionRequired,
      if (useLegacyProvider != null) 'UseLegacyProvider': useLegacyProvider,
    };
  }
}

/// Template configurations for v4 template schema.
///
/// @nodoc
class EnrollmentFlagsV4 {
  /// Allow renewal using the same key.
  final bool? enableKeyReuseOnNtTokenKeysetStorageFull;

  /// Include symmetric algorithms allowed by the subject.
  final bool? includeSymmetricAlgorithms;

  /// This flag instructs the CA to not include the security extension
  /// szOID_NTDS_CA_SECURITY_EXT (OID:1.3.6.1.4.1.311.25.2), as specified in
  /// \[MS-WCCE\] sections 2.2.2.7.7.4 and 3.2.2.6.2.1.4.5.9, in the issued
  /// certificate. This addresses a Windows Kerberos elevation-of-privilege
  /// vulnerability.
  final bool? noSecurityExtension;

  /// Delete expired or revoked certificates instead of archiving them.
  final bool? removeInvalidCertificateFromPersonalStore;

  /// Require user interaction when the subject is enrolled and the private key
  /// associated with the certificate is used.
  final bool? userInteractionRequired;

  EnrollmentFlagsV4({
    this.enableKeyReuseOnNtTokenKeysetStorageFull,
    this.includeSymmetricAlgorithms,
    this.noSecurityExtension,
    this.removeInvalidCertificateFromPersonalStore,
    this.userInteractionRequired,
  });

  factory EnrollmentFlagsV4.fromJson(Map<String, dynamic> json) {
    return EnrollmentFlagsV4(
      enableKeyReuseOnNtTokenKeysetStorageFull:
          json['EnableKeyReuseOnNtTokenKeysetStorageFull'] as bool?,
      includeSymmetricAlgorithms: json['IncludeSymmetricAlgorithms'] as bool?,
      noSecurityExtension: json['NoSecurityExtension'] as bool?,
      removeInvalidCertificateFromPersonalStore:
          json['RemoveInvalidCertificateFromPersonalStore'] as bool?,
      userInteractionRequired: json['UserInteractionRequired'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final enableKeyReuseOnNtTokenKeysetStorageFull =
        this.enableKeyReuseOnNtTokenKeysetStorageFull;
    final includeSymmetricAlgorithms = this.includeSymmetricAlgorithms;
    final noSecurityExtension = this.noSecurityExtension;
    final removeInvalidCertificateFromPersonalStore =
        this.removeInvalidCertificateFromPersonalStore;
    final userInteractionRequired = this.userInteractionRequired;
    return {
      if (enableKeyReuseOnNtTokenKeysetStorageFull != null)
        'EnableKeyReuseOnNtTokenKeysetStorageFull':
            enableKeyReuseOnNtTokenKeysetStorageFull,
      if (includeSymmetricAlgorithms != null)
        'IncludeSymmetricAlgorithms': includeSymmetricAlgorithms,
      if (noSecurityExtension != null)
        'NoSecurityExtension': noSecurityExtension,
      if (removeInvalidCertificateFromPersonalStore != null)
        'RemoveInvalidCertificateFromPersonalStore':
            removeInvalidCertificateFromPersonalStore,
      if (userInteractionRequired != null)
        'UserInteractionRequired': userInteractionRequired,
    };
  }
}

/// Information to include in the subject name and alternate subject name of the
/// certificate. The subject name can be common name, directory path, DNS as
/// common name, or left blank. You can optionally include email to the subject
/// name for user templates. If you leave the subject name blank then you must
/// set a subject alternate name. The subject alternate name (SAN) can include
/// globally unique identifier (GUID), DNS, domain DNS, email, service principal
/// name (SPN), and user principal name (UPN). You can leave the SAN blank. If
/// you leave the SAN blank, then you must set a subject name.
///
/// @nodoc
class SubjectNameFlagsV4 {
  /// Include the common name in the subject name.
  final bool? requireCommonName;

  /// Include the directory path in the subject name.
  final bool? requireDirectoryPath;

  /// Include the DNS as common name in the subject name.
  final bool? requireDnsAsCn;

  /// Include the subject's email in the subject name.
  final bool? requireEmail;

  /// Include the globally unique identifier (GUID) in the subject alternate name.
  final bool? sanRequireDirectoryGuid;

  /// Include the DNS in the subject alternate name.
  final bool? sanRequireDns;

  /// Include the domain DNS in the subject alternate name.
  final bool? sanRequireDomainDns;

  /// Include the subject's email in the subject alternate name.
  final bool? sanRequireEmail;

  /// Include the service principal name (SPN) in the subject alternate name.
  final bool? sanRequireSpn;

  /// Include the user principal name (UPN) in the subject alternate name.
  final bool? sanRequireUpn;

  SubjectNameFlagsV4({
    this.requireCommonName,
    this.requireDirectoryPath,
    this.requireDnsAsCn,
    this.requireEmail,
    this.sanRequireDirectoryGuid,
    this.sanRequireDns,
    this.sanRequireDomainDns,
    this.sanRequireEmail,
    this.sanRequireSpn,
    this.sanRequireUpn,
  });

  factory SubjectNameFlagsV4.fromJson(Map<String, dynamic> json) {
    return SubjectNameFlagsV4(
      requireCommonName: json['RequireCommonName'] as bool?,
      requireDirectoryPath: json['RequireDirectoryPath'] as bool?,
      requireDnsAsCn: json['RequireDnsAsCn'] as bool?,
      requireEmail: json['RequireEmail'] as bool?,
      sanRequireDirectoryGuid: json['SanRequireDirectoryGuid'] as bool?,
      sanRequireDns: json['SanRequireDns'] as bool?,
      sanRequireDomainDns: json['SanRequireDomainDns'] as bool?,
      sanRequireEmail: json['SanRequireEmail'] as bool?,
      sanRequireSpn: json['SanRequireSpn'] as bool?,
      sanRequireUpn: json['SanRequireUpn'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final requireCommonName = this.requireCommonName;
    final requireDirectoryPath = this.requireDirectoryPath;
    final requireDnsAsCn = this.requireDnsAsCn;
    final requireEmail = this.requireEmail;
    final sanRequireDirectoryGuid = this.sanRequireDirectoryGuid;
    final sanRequireDns = this.sanRequireDns;
    final sanRequireDomainDns = this.sanRequireDomainDns;
    final sanRequireEmail = this.sanRequireEmail;
    final sanRequireSpn = this.sanRequireSpn;
    final sanRequireUpn = this.sanRequireUpn;
    return {
      if (requireCommonName != null) 'RequireCommonName': requireCommonName,
      if (requireDirectoryPath != null)
        'RequireDirectoryPath': requireDirectoryPath,
      if (requireDnsAsCn != null) 'RequireDnsAsCn': requireDnsAsCn,
      if (requireEmail != null) 'RequireEmail': requireEmail,
      if (sanRequireDirectoryGuid != null)
        'SanRequireDirectoryGuid': sanRequireDirectoryGuid,
      if (sanRequireDns != null) 'SanRequireDns': sanRequireDns,
      if (sanRequireDomainDns != null)
        'SanRequireDomainDns': sanRequireDomainDns,
      if (sanRequireEmail != null) 'SanRequireEmail': sanRequireEmail,
      if (sanRequireSpn != null) 'SanRequireSpn': sanRequireSpn,
      if (sanRequireUpn != null) 'SanRequireUpn': sanRequireUpn,
    };
  }
}

/// General flags for v4 template schema that defines if the template is for a
/// machine or a user and if the template can be issued using autoenrollment.
///
/// @nodoc
class GeneralFlagsV4 {
  /// Allows certificate issuance using autoenrollment. Set to TRUE to allow
  /// autoenrollment.
  final bool? autoEnrollment;

  /// Defines if the template is for machines or users. Set to TRUE if the
  /// template is for machines. Set to FALSE if the template is for users
  final bool? machineType;

  GeneralFlagsV4({
    this.autoEnrollment,
    this.machineType,
  });

  factory GeneralFlagsV4.fromJson(Map<String, dynamic> json) {
    return GeneralFlagsV4(
      autoEnrollment: json['AutoEnrollment'] as bool?,
      machineType: json['MachineType'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final autoEnrollment = this.autoEnrollment;
    final machineType = this.machineType;
    return {
      if (autoEnrollment != null) 'AutoEnrollment': autoEnrollment,
      if (machineType != null) 'MachineType': machineType,
    };
  }
}

/// @nodoc
class HashAlgorithm {
  static const sha256 = HashAlgorithm._('SHA256');
  static const sha384 = HashAlgorithm._('SHA384');
  static const sha512 = HashAlgorithm._('SHA512');

  final String value;

  const HashAlgorithm._(this.value);

  static const values = [sha256, sha384, sha512];

  static HashAlgorithm fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => HashAlgorithm._(value));

  @override
  bool operator ==(other) => other is HashAlgorithm && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Certificate extensions for v4 template schema
///
/// @nodoc
class ExtensionsV4 {
  /// The key usage extension defines the purpose (e.g., encipherment, signature)
  /// of the key contained in the certificate.
  final KeyUsage keyUsage;

  /// Application policies specify what the certificate is used for and its
  /// purpose.
  final ApplicationPolicies? applicationPolicies;

  ExtensionsV4({
    required this.keyUsage,
    this.applicationPolicies,
  });

  factory ExtensionsV4.fromJson(Map<String, dynamic> json) {
    return ExtensionsV4(
      keyUsage: KeyUsage.fromJson((json['KeyUsage'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
      applicationPolicies: json['ApplicationPolicies'] != null
          ? ApplicationPolicies.fromJson(
              json['ApplicationPolicies'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final keyUsage = this.keyUsage;
    final applicationPolicies = this.applicationPolicies;
    return {
      'KeyUsage': keyUsage,
      if (applicationPolicies != null)
        'ApplicationPolicies': applicationPolicies,
    };
  }
}

/// The key usage extension defines the purpose (e.g., encipherment, signature)
/// of the key contained in the certificate.
///
/// @nodoc
class KeyUsage {
  /// The key usage flags represent the purpose (e.g., encipherment, signature) of
  /// the key contained in the certificate.
  final KeyUsageFlags usageFlags;

  /// Sets the key usage extension to critical.
  final bool? critical;

  KeyUsage({
    required this.usageFlags,
    this.critical,
  });

  factory KeyUsage.fromJson(Map<String, dynamic> json) {
    return KeyUsage(
      usageFlags: KeyUsageFlags.fromJson(
          (json['UsageFlags'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      critical: json['Critical'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final usageFlags = this.usageFlags;
    final critical = this.critical;
    return {
      'UsageFlags': usageFlags,
      if (critical != null) 'Critical': critical,
    };
  }
}

/// Application policies describe what the certificate can be used for.
///
/// @nodoc
class ApplicationPolicies {
  /// Application policies describe what the certificate can be used for.
  final List<ApplicationPolicy> policies;

  /// Marks the application policy extension as critical.
  final bool? critical;

  ApplicationPolicies({
    required this.policies,
    this.critical,
  });

  factory ApplicationPolicies.fromJson(Map<String, dynamic> json) {
    return ApplicationPolicies(
      policies: ((json['Policies'] as List?) ?? const [])
          .nonNulls
          .map((e) => ApplicationPolicy.fromJson(e as Map<String, dynamic>))
          .toList(),
      critical: json['Critical'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final policies = this.policies;
    final critical = this.critical;
    return {
      'Policies': policies,
      if (critical != null) 'Critical': critical,
    };
  }
}

/// Application policies describe what the certificate can be used for.
///
/// @nodoc
class ApplicationPolicy {
  /// The object identifier (OID) of an application policy.
  final String? policyObjectIdentifier;

  /// The type of application policy
  final ApplicationPolicyType? policyType;

  ApplicationPolicy({
    this.policyObjectIdentifier,
    this.policyType,
  });

  factory ApplicationPolicy.fromJson(Map<String, dynamic> json) {
    return ApplicationPolicy(
      policyObjectIdentifier: json['PolicyObjectIdentifier'] as String?,
      policyType: (json['PolicyType'] as String?)
          ?.let(ApplicationPolicyType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final policyObjectIdentifier = this.policyObjectIdentifier;
    final policyType = this.policyType;
    return {
      if (policyObjectIdentifier != null)
        'PolicyObjectIdentifier': policyObjectIdentifier,
      if (policyType != null) 'PolicyType': policyType.value,
    };
  }
}

/// @nodoc
class ApplicationPolicyType {
  static const allApplicationPolicies =
      ApplicationPolicyType._('ALL_APPLICATION_POLICIES');
  static const anyPurpose = ApplicationPolicyType._('ANY_PURPOSE');
  static const attestationIdentityKeyCertificate =
      ApplicationPolicyType._('ATTESTATION_IDENTITY_KEY_CERTIFICATE');
  static const certificateRequestAgent =
      ApplicationPolicyType._('CERTIFICATE_REQUEST_AGENT');
  static const clientAuthentication =
      ApplicationPolicyType._('CLIENT_AUTHENTICATION');
  static const codeSigning = ApplicationPolicyType._('CODE_SIGNING');
  static const ctlUsage = ApplicationPolicyType._('CTL_USAGE');
  static const digitalRights = ApplicationPolicyType._('DIGITAL_RIGHTS');
  static const directoryServiceEmailReplication =
      ApplicationPolicyType._('DIRECTORY_SERVICE_EMAIL_REPLICATION');
  static const disallowedList = ApplicationPolicyType._('DISALLOWED_LIST');
  static const dnsServerTrust = ApplicationPolicyType._('DNS_SERVER_TRUST');
  static const documentEncryption =
      ApplicationPolicyType._('DOCUMENT_ENCRYPTION');
  static const documentSigning = ApplicationPolicyType._('DOCUMENT_SIGNING');
  static const dynamicCodeGenerator =
      ApplicationPolicyType._('DYNAMIC_CODE_GENERATOR');
  static const earlyLaunchAntimalwareDriver =
      ApplicationPolicyType._('EARLY_LAUNCH_ANTIMALWARE_DRIVER');
  static const embeddedWindowsSystemComponentVerification =
      ApplicationPolicyType._('EMBEDDED_WINDOWS_SYSTEM_COMPONENT_VERIFICATION');
  static const enclave = ApplicationPolicyType._('ENCLAVE');
  static const encryptingFileSystem =
      ApplicationPolicyType._('ENCRYPTING_FILE_SYSTEM');
  static const endorsementKeyCertificate =
      ApplicationPolicyType._('ENDORSEMENT_KEY_CERTIFICATE');
  static const fileRecovery = ApplicationPolicyType._('FILE_RECOVERY');
  static const halExtension = ApplicationPolicyType._('HAL_EXTENSION');
  static const ipSecurityEndSystem =
      ApplicationPolicyType._('IP_SECURITY_END_SYSTEM');
  static const ipSecurityIkeIntermediate =
      ApplicationPolicyType._('IP_SECURITY_IKE_INTERMEDIATE');
  static const ipSecurityTunnelTermination =
      ApplicationPolicyType._('IP_SECURITY_TUNNEL_TERMINATION');
  static const ipSecurityUser = ApplicationPolicyType._('IP_SECURITY_USER');
  static const isolatedUserMode = ApplicationPolicyType._('ISOLATED_USER_MODE');
  static const kdcAuthentication =
      ApplicationPolicyType._('KDC_AUTHENTICATION');
  static const kernelModeCodeSigning =
      ApplicationPolicyType._('KERNEL_MODE_CODE_SIGNING');
  static const keyPackLicenses = ApplicationPolicyType._('KEY_PACK_LICENSES');
  static const keyRecovery = ApplicationPolicyType._('KEY_RECOVERY');
  static const keyRecoveryAgent = ApplicationPolicyType._('KEY_RECOVERY_AGENT');
  static const licenseServerVerification =
      ApplicationPolicyType._('LICENSE_SERVER_VERIFICATION');
  static const lifetimeSigning = ApplicationPolicyType._('LIFETIME_SIGNING');
  static const microsoftPublisher =
      ApplicationPolicyType._('MICROSOFT_PUBLISHER');
  static const microsoftTimeStamping =
      ApplicationPolicyType._('MICROSOFT_TIME_STAMPING');
  static const microsoftTrustListSigning =
      ApplicationPolicyType._('MICROSOFT_TRUST_LIST_SIGNING');
  static const ocspSigning = ApplicationPolicyType._('OCSP_SIGNING');
  static const oemWindowsSystemComponentVerification =
      ApplicationPolicyType._('OEM_WINDOWS_SYSTEM_COMPONENT_VERIFICATION');
  static const platformCertificate =
      ApplicationPolicyType._('PLATFORM_CERTIFICATE');
  static const previewBuildSigning =
      ApplicationPolicyType._('PREVIEW_BUILD_SIGNING');
  static const privateKeyArchival =
      ApplicationPolicyType._('PRIVATE_KEY_ARCHIVAL');
  static const protectedProcessLightVerification =
      ApplicationPolicyType._('PROTECTED_PROCESS_LIGHT_VERIFICATION');
  static const protectedProcessVerification =
      ApplicationPolicyType._('PROTECTED_PROCESS_VERIFICATION');
  static const qualifiedSubordination =
      ApplicationPolicyType._('QUALIFIED_SUBORDINATION');
  static const revokedListSigner =
      ApplicationPolicyType._('REVOKED_LIST_SIGNER');
  static const rootProgramAutoUpdateCaRevocation =
      ApplicationPolicyType._('ROOT_PROGRAM_AUTO_UPDATE_CA_REVOCATION');
  static const rootProgramAutoUpdateEndRevocation =
      ApplicationPolicyType._('ROOT_PROGRAM_AUTO_UPDATE_END_REVOCATION');
  static const rootProgramNoOscpFailoverToCrl =
      ApplicationPolicyType._('ROOT_PROGRAM_NO_OSCP_FAILOVER_TO_CRL');
  static const rootListSigner = ApplicationPolicyType._('ROOT_LIST_SIGNER');
  static const secureEmail = ApplicationPolicyType._('SECURE_EMAIL');
  static const serverAuthentication =
      ApplicationPolicyType._('SERVER_AUTHENTICATION');
  static const smartCardLogin = ApplicationPolicyType._('SMART_CARD_LOGIN');
  static const spcEncryptedDigestRetryCount =
      ApplicationPolicyType._('SPC_ENCRYPTED_DIGEST_RETRY_COUNT');
  static const spcRelaxedPeMarkerCheck =
      ApplicationPolicyType._('SPC_RELAXED_PE_MARKER_CHECK');
  static const timeStamping = ApplicationPolicyType._('TIME_STAMPING');
  static const windowsHardwareDriverAttestedVerification =
      ApplicationPolicyType._('WINDOWS_HARDWARE_DRIVER_ATTESTED_VERIFICATION');
  static const windowsHardwareDriverExtendedVerification =
      ApplicationPolicyType._('WINDOWS_HARDWARE_DRIVER_EXTENDED_VERIFICATION');
  static const windowsHardwareDriverVerification =
      ApplicationPolicyType._('WINDOWS_HARDWARE_DRIVER_VERIFICATION');
  static const windowsHelloRecoveryKeyEncryption =
      ApplicationPolicyType._('WINDOWS_HELLO_RECOVERY_KEY_ENCRYPTION');
  static const windowsKitsComponent =
      ApplicationPolicyType._('WINDOWS_KITS_COMPONENT');
  static const windowsRtVerification =
      ApplicationPolicyType._('WINDOWS_RT_VERIFICATION');
  static const windowsSoftwareExtensionVerification =
      ApplicationPolicyType._('WINDOWS_SOFTWARE_EXTENSION_VERIFICATION');
  static const windowsStore = ApplicationPolicyType._('WINDOWS_STORE');
  static const windowsSystemComponentVerification =
      ApplicationPolicyType._('WINDOWS_SYSTEM_COMPONENT_VERIFICATION');
  static const windowsTcbComponent =
      ApplicationPolicyType._('WINDOWS_TCB_COMPONENT');
  static const windowsThirdPartyApplicationComponent =
      ApplicationPolicyType._('WINDOWS_THIRD_PARTY_APPLICATION_COMPONENT');
  static const windowsUpdate = ApplicationPolicyType._('WINDOWS_UPDATE');

  final String value;

  const ApplicationPolicyType._(this.value);

  static const values = [
    allApplicationPolicies,
    anyPurpose,
    attestationIdentityKeyCertificate,
    certificateRequestAgent,
    clientAuthentication,
    codeSigning,
    ctlUsage,
    digitalRights,
    directoryServiceEmailReplication,
    disallowedList,
    dnsServerTrust,
    documentEncryption,
    documentSigning,
    dynamicCodeGenerator,
    earlyLaunchAntimalwareDriver,
    embeddedWindowsSystemComponentVerification,
    enclave,
    encryptingFileSystem,
    endorsementKeyCertificate,
    fileRecovery,
    halExtension,
    ipSecurityEndSystem,
    ipSecurityIkeIntermediate,
    ipSecurityTunnelTermination,
    ipSecurityUser,
    isolatedUserMode,
    kdcAuthentication,
    kernelModeCodeSigning,
    keyPackLicenses,
    keyRecovery,
    keyRecoveryAgent,
    licenseServerVerification,
    lifetimeSigning,
    microsoftPublisher,
    microsoftTimeStamping,
    microsoftTrustListSigning,
    ocspSigning,
    oemWindowsSystemComponentVerification,
    platformCertificate,
    previewBuildSigning,
    privateKeyArchival,
    protectedProcessLightVerification,
    protectedProcessVerification,
    qualifiedSubordination,
    revokedListSigner,
    rootProgramAutoUpdateCaRevocation,
    rootProgramAutoUpdateEndRevocation,
    rootProgramNoOscpFailoverToCrl,
    rootListSigner,
    secureEmail,
    serverAuthentication,
    smartCardLogin,
    spcEncryptedDigestRetryCount,
    spcRelaxedPeMarkerCheck,
    timeStamping,
    windowsHardwareDriverAttestedVerification,
    windowsHardwareDriverExtendedVerification,
    windowsHardwareDriverVerification,
    windowsHelloRecoveryKeyEncryption,
    windowsKitsComponent,
    windowsRtVerification,
    windowsSoftwareExtensionVerification,
    windowsStore,
    windowsSystemComponentVerification,
    windowsTcbComponent,
    windowsThirdPartyApplicationComponent,
    windowsUpdate
  ];

  static ApplicationPolicyType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ApplicationPolicyType._(value));

  @override
  bool operator ==(other) =>
      other is ApplicationPolicyType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The key usage flags represent the purpose (e.g., encipherment, signature) of
/// the key contained in the certificate.
///
/// @nodoc
class KeyUsageFlags {
  /// DataEncipherment is asserted when the subject public key is used for
  /// directly enciphering raw user data without the use of an intermediate
  /// symmetric cipher.
  final bool? dataEncipherment;

  /// The digitalSignature is asserted when the subject public key is used for
  /// verifying digital signatures.
  final bool? digitalSignature;

  /// KeyAgreement is asserted when the subject public key is used for key
  /// agreement.
  final bool? keyAgreement;

  /// KeyEncipherment is asserted when the subject public key is used for
  /// enciphering private or secret keys, i.e., for key transport.
  final bool? keyEncipherment;

  /// NonRepudiation is asserted when the subject public key is used to verify
  /// digital signatures.
  final bool? nonRepudiation;

  KeyUsageFlags({
    this.dataEncipherment,
    this.digitalSignature,
    this.keyAgreement,
    this.keyEncipherment,
    this.nonRepudiation,
  });

  factory KeyUsageFlags.fromJson(Map<String, dynamic> json) {
    return KeyUsageFlags(
      dataEncipherment: json['DataEncipherment'] as bool?,
      digitalSignature: json['DigitalSignature'] as bool?,
      keyAgreement: json['KeyAgreement'] as bool?,
      keyEncipherment: json['KeyEncipherment'] as bool?,
      nonRepudiation: json['NonRepudiation'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final dataEncipherment = this.dataEncipherment;
    final digitalSignature = this.digitalSignature;
    final keyAgreement = this.keyAgreement;
    final keyEncipherment = this.keyEncipherment;
    final nonRepudiation = this.nonRepudiation;
    return {
      if (dataEncipherment != null) 'DataEncipherment': dataEncipherment,
      if (digitalSignature != null) 'DigitalSignature': digitalSignature,
      if (keyAgreement != null) 'KeyAgreement': keyAgreement,
      if (keyEncipherment != null) 'KeyEncipherment': keyEncipherment,
      if (nonRepudiation != null) 'NonRepudiation': nonRepudiation,
    };
  }
}

/// @nodoc
class ClientCompatibilityV4 {
  static const windowsServer_2012 =
      ClientCompatibilityV4._('WINDOWS_SERVER_2012');
  static const windowsServer_2012R2 =
      ClientCompatibilityV4._('WINDOWS_SERVER_2012_R2');
  static const windowsServer_2016 =
      ClientCompatibilityV4._('WINDOWS_SERVER_2016');

  final String value;

  const ClientCompatibilityV4._(this.value);

  static const values = [
    windowsServer_2012,
    windowsServer_2012R2,
    windowsServer_2016
  ];

  static ClientCompatibilityV4 fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ClientCompatibilityV4._(value));

  @override
  bool operator ==(other) =>
      other is ClientCompatibilityV4 && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class KeySpec {
  static const keyExchange = KeySpec._('KEY_EXCHANGE');
  static const signature = KeySpec._('SIGNATURE');

  final String value;

  const KeySpec._(this.value);

  static const values = [keyExchange, signature];

  static KeySpec fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => KeySpec._(value));

  @override
  bool operator ==(other) => other is KeySpec && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The key usage property defines the purpose of the private key contained in
/// the certificate. You can specify specific purposes using property flags or
/// all by using property type ALL.
///
/// @nodoc
class KeyUsageProperty {
  /// You can specify key usage for encryption, key agreement, and signature. You
  /// can use property flags or property type but not both.
  final KeyUsagePropertyFlags? propertyFlags;

  /// You can specify all key usages using property type ALL. You can use property
  /// type or property flags but not both.
  final KeyUsagePropertyType? propertyType;

  KeyUsageProperty({
    this.propertyFlags,
    this.propertyType,
  });

  factory KeyUsageProperty.fromJson(Map<String, dynamic> json) {
    return KeyUsageProperty(
      propertyFlags: json['PropertyFlags'] != null
          ? KeyUsagePropertyFlags.fromJson(
              json['PropertyFlags'] as Map<String, dynamic>)
          : null,
      propertyType: (json['PropertyType'] as String?)
          ?.let(KeyUsagePropertyType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final propertyFlags = this.propertyFlags;
    final propertyType = this.propertyType;
    return {
      if (propertyFlags != null) 'PropertyFlags': propertyFlags,
      if (propertyType != null) 'PropertyType': propertyType.value,
    };
  }
}

/// @nodoc
class PrivateKeyAlgorithm {
  static const rsa = PrivateKeyAlgorithm._('RSA');
  static const ecdhP256 = PrivateKeyAlgorithm._('ECDH_P256');
  static const ecdhP384 = PrivateKeyAlgorithm._('ECDH_P384');
  static const ecdhP521 = PrivateKeyAlgorithm._('ECDH_P521');

  final String value;

  const PrivateKeyAlgorithm._(this.value);

  static const values = [rsa, ecdhP256, ecdhP384, ecdhP521];

  static PrivateKeyAlgorithm fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PrivateKeyAlgorithm._(value));

  @override
  bool operator ==(other) =>
      other is PrivateKeyAlgorithm && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class KeyUsagePropertyType {
  static const all = KeyUsagePropertyType._('ALL');

  final String value;

  const KeyUsagePropertyType._(this.value);

  static const values = [all];

  static KeyUsagePropertyType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => KeyUsagePropertyType._(value));

  @override
  bool operator ==(other) =>
      other is KeyUsagePropertyType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Specifies key usage.
///
/// @nodoc
class KeyUsagePropertyFlags {
  /// Allows key for encryption and decryption.
  final bool? decrypt;

  /// Allows key exchange without encryption.
  final bool? keyAgreement;

  /// Allow key use for digital signature.
  final bool? sign;

  KeyUsagePropertyFlags({
    this.decrypt,
    this.keyAgreement,
    this.sign,
  });

  factory KeyUsagePropertyFlags.fromJson(Map<String, dynamic> json) {
    return KeyUsagePropertyFlags(
      decrypt: json['Decrypt'] as bool?,
      keyAgreement: json['KeyAgreement'] as bool?,
      sign: json['Sign'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final decrypt = this.decrypt;
    final keyAgreement = this.keyAgreement;
    final sign = this.sign;
    return {
      if (decrypt != null) 'Decrypt': decrypt,
      if (keyAgreement != null) 'KeyAgreement': keyAgreement,
      if (sign != null) 'Sign': sign,
    };
  }
}

/// Information describing the end of the validity period of the certificate.
/// This parameter sets the “Not After” date for the certificate. Certificate
/// validity is the period of time during which a certificate is valid. Validity
/// can be expressed as an explicit date and time when the certificate expires,
/// or as a span of time after issuance, stated in hours, days, months, or
/// years. For more information, see Validity in RFC 5280. This value is
/// unaffected when ValidityNotBefore is also specified. For example, if
/// Validity is set to 20 days in the future, the certificate will expire 20
/// days from issuance time regardless of the ValidityNotBefore value.
///
/// @nodoc
class ValidityPeriod {
  /// The numeric value for the validity period.
  final int period;

  /// The unit of time. You can select hours, days, weeks, months, and years.
  final ValidityPeriodType periodType;

  ValidityPeriod({
    required this.period,
    required this.periodType,
  });

  factory ValidityPeriod.fromJson(Map<String, dynamic> json) {
    return ValidityPeriod(
      period: (json['Period'] as int?) ?? 0,
      periodType:
          ValidityPeriodType.fromString((json['PeriodType'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final period = this.period;
    final periodType = this.periodType;
    return {
      'Period': period,
      'PeriodType': periodType.value,
    };
  }
}

/// @nodoc
class ValidityPeriodType {
  static const hours = ValidityPeriodType._('HOURS');
  static const days = ValidityPeriodType._('DAYS');
  static const weeks = ValidityPeriodType._('WEEKS');
  static const months = ValidityPeriodType._('MONTHS');
  static const years = ValidityPeriodType._('YEARS');

  final String value;

  const ValidityPeriodType._(this.value);

  static const values = [hours, days, weeks, months, years];

  static ValidityPeriodType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ValidityPeriodType._(value));

  @override
  bool operator ==(other) =>
      other is ValidityPeriodType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Defines the attributes of the private key.
///
/// @nodoc
class PrivateKeyAttributesV3 {
  /// Defines the algorithm used to generate the private key.
  final PrivateKeyAlgorithm algorithm;

  /// Defines the purpose of the private key. Set it to "KEY_EXCHANGE" or
  /// "SIGNATURE" value.
  final KeySpec keySpec;

  /// The key usage property defines the purpose of the private key contained in
  /// the certificate. You can specify specific purposes using property flags or
  /// all by using property type ALL.
  final KeyUsageProperty keyUsageProperty;

  /// Set the minimum key length of the private key.
  final int minimalKeyLength;

  /// Defines the cryptographic providers used to generate the private key.
  final List<String>? cryptoProviders;

  PrivateKeyAttributesV3({
    required this.algorithm,
    required this.keySpec,
    required this.keyUsageProperty,
    required this.minimalKeyLength,
    this.cryptoProviders,
  });

  factory PrivateKeyAttributesV3.fromJson(Map<String, dynamic> json) {
    return PrivateKeyAttributesV3(
      algorithm:
          PrivateKeyAlgorithm.fromString((json['Algorithm'] as String?) ?? ''),
      keySpec: KeySpec.fromString((json['KeySpec'] as String?) ?? ''),
      keyUsageProperty: KeyUsageProperty.fromJson(
          (json['KeyUsageProperty'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      minimalKeyLength: (json['MinimalKeyLength'] as int?) ?? 0,
      cryptoProviders: (json['CryptoProviders'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final algorithm = this.algorithm;
    final keySpec = this.keySpec;
    final keyUsageProperty = this.keyUsageProperty;
    final minimalKeyLength = this.minimalKeyLength;
    final cryptoProviders = this.cryptoProviders;
    return {
      'Algorithm': algorithm.value,
      'KeySpec': keySpec.value,
      'KeyUsageProperty': keyUsageProperty,
      'MinimalKeyLength': minimalKeyLength,
      if (cryptoProviders != null) 'CryptoProviders': cryptoProviders,
    };
  }
}

/// Private key flags for v3 templates specify the client compatibility, if the
/// private key can be exported, if user input is required when using a private
/// key, and if an alternate signature algorithm should be used.
///
/// @nodoc
class PrivateKeyFlagsV3 {
  /// Defines the minimum client compatibility.
  final ClientCompatibilityV3 clientVersion;

  /// Allows the private key to be exported.
  final bool? exportableKey;

  /// Reguires the PKCS #1 v2.1 signature format for certificates. You should
  /// verify that your CA, objects, and applications can accept this signature
  /// format.
  final bool? requireAlternateSignatureAlgorithm;

  /// Requirer user input when using the private key for enrollment.
  final bool? strongKeyProtectionRequired;

  PrivateKeyFlagsV3({
    required this.clientVersion,
    this.exportableKey,
    this.requireAlternateSignatureAlgorithm,
    this.strongKeyProtectionRequired,
  });

  factory PrivateKeyFlagsV3.fromJson(Map<String, dynamic> json) {
    return PrivateKeyFlagsV3(
      clientVersion: ClientCompatibilityV3.fromString(
          (json['ClientVersion'] as String?) ?? ''),
      exportableKey: json['ExportableKey'] as bool?,
      requireAlternateSignatureAlgorithm:
          json['RequireAlternateSignatureAlgorithm'] as bool?,
      strongKeyProtectionRequired: json['StrongKeyProtectionRequired'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final clientVersion = this.clientVersion;
    final exportableKey = this.exportableKey;
    final requireAlternateSignatureAlgorithm =
        this.requireAlternateSignatureAlgorithm;
    final strongKeyProtectionRequired = this.strongKeyProtectionRequired;
    return {
      'ClientVersion': clientVersion.value,
      if (exportableKey != null) 'ExportableKey': exportableKey,
      if (requireAlternateSignatureAlgorithm != null)
        'RequireAlternateSignatureAlgorithm':
            requireAlternateSignatureAlgorithm,
      if (strongKeyProtectionRequired != null)
        'StrongKeyProtectionRequired': strongKeyProtectionRequired,
    };
  }
}

/// Template configurations for v3 template schema.
///
/// @nodoc
class EnrollmentFlagsV3 {
  /// Allow renewal using the same key.
  final bool? enableKeyReuseOnNtTokenKeysetStorageFull;

  /// Include symmetric algorithms allowed by the subject.
  final bool? includeSymmetricAlgorithms;

  /// This flag instructs the CA to not include the security extension
  /// szOID_NTDS_CA_SECURITY_EXT (OID:1.3.6.1.4.1.311.25.2), as specified in
  /// \[MS-WCCE\] sections 2.2.2.7.7.4 and 3.2.2.6.2.1.4.5.9, in the issued
  /// certificate. This addresses a Windows Kerberos elevation-of-privilege
  /// vulnerability.
  final bool? noSecurityExtension;

  /// Delete expired or revoked certificates instead of archiving them.
  final bool? removeInvalidCertificateFromPersonalStore;

  /// Require user interaction when the subject is enrolled and the private key
  /// associated with the certificate is used.
  final bool? userInteractionRequired;

  EnrollmentFlagsV3({
    this.enableKeyReuseOnNtTokenKeysetStorageFull,
    this.includeSymmetricAlgorithms,
    this.noSecurityExtension,
    this.removeInvalidCertificateFromPersonalStore,
    this.userInteractionRequired,
  });

  factory EnrollmentFlagsV3.fromJson(Map<String, dynamic> json) {
    return EnrollmentFlagsV3(
      enableKeyReuseOnNtTokenKeysetStorageFull:
          json['EnableKeyReuseOnNtTokenKeysetStorageFull'] as bool?,
      includeSymmetricAlgorithms: json['IncludeSymmetricAlgorithms'] as bool?,
      noSecurityExtension: json['NoSecurityExtension'] as bool?,
      removeInvalidCertificateFromPersonalStore:
          json['RemoveInvalidCertificateFromPersonalStore'] as bool?,
      userInteractionRequired: json['UserInteractionRequired'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final enableKeyReuseOnNtTokenKeysetStorageFull =
        this.enableKeyReuseOnNtTokenKeysetStorageFull;
    final includeSymmetricAlgorithms = this.includeSymmetricAlgorithms;
    final noSecurityExtension = this.noSecurityExtension;
    final removeInvalidCertificateFromPersonalStore =
        this.removeInvalidCertificateFromPersonalStore;
    final userInteractionRequired = this.userInteractionRequired;
    return {
      if (enableKeyReuseOnNtTokenKeysetStorageFull != null)
        'EnableKeyReuseOnNtTokenKeysetStorageFull':
            enableKeyReuseOnNtTokenKeysetStorageFull,
      if (includeSymmetricAlgorithms != null)
        'IncludeSymmetricAlgorithms': includeSymmetricAlgorithms,
      if (noSecurityExtension != null)
        'NoSecurityExtension': noSecurityExtension,
      if (removeInvalidCertificateFromPersonalStore != null)
        'RemoveInvalidCertificateFromPersonalStore':
            removeInvalidCertificateFromPersonalStore,
      if (userInteractionRequired != null)
        'UserInteractionRequired': userInteractionRequired,
    };
  }
}

/// Information to include in the subject name and alternate subject name of the
/// certificate. The subject name can be common name, directory path, DNS as
/// common name, or left blank. You can optionally include email to the subject
/// name for user templates. If you leave the subject name blank then you must
/// set a subject alternate name. The subject alternate name (SAN) can include
/// globally unique identifier (GUID), DNS, domain DNS, email, service principal
/// name (SPN), and user principal name (UPN). You can leave the SAN blank. If
/// you leave the SAN blank, then you must set a subject name.
///
/// @nodoc
class SubjectNameFlagsV3 {
  /// Include the common name in the subject name.
  final bool? requireCommonName;

  /// Include the directory path in the subject name.
  final bool? requireDirectoryPath;

  /// Include the DNS as common name in the subject name.
  final bool? requireDnsAsCn;

  /// Include the subject's email in the subject name.
  final bool? requireEmail;

  /// Include the globally unique identifier (GUID) in the subject alternate name.
  final bool? sanRequireDirectoryGuid;

  /// Include the DNS in the subject alternate name.
  final bool? sanRequireDns;

  /// Include the domain DNS in the subject alternate name.
  final bool? sanRequireDomainDns;

  /// Include the subject's email in the subject alternate name.
  final bool? sanRequireEmail;

  /// Include the service principal name (SPN) in the subject alternate name.
  final bool? sanRequireSpn;

  /// Include the user principal name (UPN) in the subject alternate name.
  final bool? sanRequireUpn;

  SubjectNameFlagsV3({
    this.requireCommonName,
    this.requireDirectoryPath,
    this.requireDnsAsCn,
    this.requireEmail,
    this.sanRequireDirectoryGuid,
    this.sanRequireDns,
    this.sanRequireDomainDns,
    this.sanRequireEmail,
    this.sanRequireSpn,
    this.sanRequireUpn,
  });

  factory SubjectNameFlagsV3.fromJson(Map<String, dynamic> json) {
    return SubjectNameFlagsV3(
      requireCommonName: json['RequireCommonName'] as bool?,
      requireDirectoryPath: json['RequireDirectoryPath'] as bool?,
      requireDnsAsCn: json['RequireDnsAsCn'] as bool?,
      requireEmail: json['RequireEmail'] as bool?,
      sanRequireDirectoryGuid: json['SanRequireDirectoryGuid'] as bool?,
      sanRequireDns: json['SanRequireDns'] as bool?,
      sanRequireDomainDns: json['SanRequireDomainDns'] as bool?,
      sanRequireEmail: json['SanRequireEmail'] as bool?,
      sanRequireSpn: json['SanRequireSpn'] as bool?,
      sanRequireUpn: json['SanRequireUpn'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final requireCommonName = this.requireCommonName;
    final requireDirectoryPath = this.requireDirectoryPath;
    final requireDnsAsCn = this.requireDnsAsCn;
    final requireEmail = this.requireEmail;
    final sanRequireDirectoryGuid = this.sanRequireDirectoryGuid;
    final sanRequireDns = this.sanRequireDns;
    final sanRequireDomainDns = this.sanRequireDomainDns;
    final sanRequireEmail = this.sanRequireEmail;
    final sanRequireSpn = this.sanRequireSpn;
    final sanRequireUpn = this.sanRequireUpn;
    return {
      if (requireCommonName != null) 'RequireCommonName': requireCommonName,
      if (requireDirectoryPath != null)
        'RequireDirectoryPath': requireDirectoryPath,
      if (requireDnsAsCn != null) 'RequireDnsAsCn': requireDnsAsCn,
      if (requireEmail != null) 'RequireEmail': requireEmail,
      if (sanRequireDirectoryGuid != null)
        'SanRequireDirectoryGuid': sanRequireDirectoryGuid,
      if (sanRequireDns != null) 'SanRequireDns': sanRequireDns,
      if (sanRequireDomainDns != null)
        'SanRequireDomainDns': sanRequireDomainDns,
      if (sanRequireEmail != null) 'SanRequireEmail': sanRequireEmail,
      if (sanRequireSpn != null) 'SanRequireSpn': sanRequireSpn,
      if (sanRequireUpn != null) 'SanRequireUpn': sanRequireUpn,
    };
  }
}

/// General flags for v3 template schema that defines if the template is for a
/// machine or a user and if the template can be issued using autoenrollment.
///
/// @nodoc
class GeneralFlagsV3 {
  /// Allows certificate issuance using autoenrollment. Set to TRUE to allow
  /// autoenrollment.
  final bool? autoEnrollment;

  /// Defines if the template is for machines or users. Set to TRUE if the
  /// template is for machines. Set to FALSE if the template is for users
  final bool? machineType;

  GeneralFlagsV3({
    this.autoEnrollment,
    this.machineType,
  });

  factory GeneralFlagsV3.fromJson(Map<String, dynamic> json) {
    return GeneralFlagsV3(
      autoEnrollment: json['AutoEnrollment'] as bool?,
      machineType: json['MachineType'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final autoEnrollment = this.autoEnrollment;
    final machineType = this.machineType;
    return {
      if (autoEnrollment != null) 'AutoEnrollment': autoEnrollment,
      if (machineType != null) 'MachineType': machineType,
    };
  }
}

/// Certificate extensions for v3 template schema
///
/// @nodoc
class ExtensionsV3 {
  /// The key usage extension defines the purpose (e.g., encipherment, signature,
  /// certificate signing) of the key contained in the certificate.
  final KeyUsage keyUsage;

  /// Application policies specify what the certificate is used for and its
  /// purpose.
  final ApplicationPolicies? applicationPolicies;

  ExtensionsV3({
    required this.keyUsage,
    this.applicationPolicies,
  });

  factory ExtensionsV3.fromJson(Map<String, dynamic> json) {
    return ExtensionsV3(
      keyUsage: KeyUsage.fromJson((json['KeyUsage'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
      applicationPolicies: json['ApplicationPolicies'] != null
          ? ApplicationPolicies.fromJson(
              json['ApplicationPolicies'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final keyUsage = this.keyUsage;
    final applicationPolicies = this.applicationPolicies;
    return {
      'KeyUsage': keyUsage,
      if (applicationPolicies != null)
        'ApplicationPolicies': applicationPolicies,
    };
  }
}

/// @nodoc
class ClientCompatibilityV3 {
  static const windowsServer_2008 =
      ClientCompatibilityV3._('WINDOWS_SERVER_2008');
  static const windowsServer_2008R2 =
      ClientCompatibilityV3._('WINDOWS_SERVER_2008_R2');
  static const windowsServer_2012 =
      ClientCompatibilityV3._('WINDOWS_SERVER_2012');
  static const windowsServer_2012R2 =
      ClientCompatibilityV3._('WINDOWS_SERVER_2012_R2');
  static const windowsServer_2016 =
      ClientCompatibilityV3._('WINDOWS_SERVER_2016');

  final String value;

  const ClientCompatibilityV3._(this.value);

  static const values = [
    windowsServer_2008,
    windowsServer_2008R2,
    windowsServer_2012,
    windowsServer_2012R2,
    windowsServer_2016
  ];

  static ClientCompatibilityV3 fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ClientCompatibilityV3._(value));

  @override
  bool operator ==(other) =>
      other is ClientCompatibilityV3 && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Defines the attributes of the private key.
///
/// @nodoc
class PrivateKeyAttributesV2 {
  /// Defines the purpose of the private key. Set it to "KEY_EXCHANGE" or
  /// "SIGNATURE" value.
  final KeySpec keySpec;

  /// Set the minimum key length of the private key.
  final int minimalKeyLength;

  /// Defines the cryptographic providers used to generate the private key.
  final List<String>? cryptoProviders;

  PrivateKeyAttributesV2({
    required this.keySpec,
    required this.minimalKeyLength,
    this.cryptoProviders,
  });

  factory PrivateKeyAttributesV2.fromJson(Map<String, dynamic> json) {
    return PrivateKeyAttributesV2(
      keySpec: KeySpec.fromString((json['KeySpec'] as String?) ?? ''),
      minimalKeyLength: (json['MinimalKeyLength'] as int?) ?? 0,
      cryptoProviders: (json['CryptoProviders'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final keySpec = this.keySpec;
    final minimalKeyLength = this.minimalKeyLength;
    final cryptoProviders = this.cryptoProviders;
    return {
      'KeySpec': keySpec.value,
      'MinimalKeyLength': minimalKeyLength,
      if (cryptoProviders != null) 'CryptoProviders': cryptoProviders,
    };
  }
}

/// Private key flags for v2 templates specify the client compatibility, if the
/// private key can be exported, and if user input is required when using a
/// private key.
///
/// @nodoc
class PrivateKeyFlagsV2 {
  /// Defines the minimum client compatibility.
  final ClientCompatibilityV2 clientVersion;

  /// Allows the private key to be exported.
  final bool? exportableKey;

  /// Require user input when using the private key for enrollment.
  final bool? strongKeyProtectionRequired;

  PrivateKeyFlagsV2({
    required this.clientVersion,
    this.exportableKey,
    this.strongKeyProtectionRequired,
  });

  factory PrivateKeyFlagsV2.fromJson(Map<String, dynamic> json) {
    return PrivateKeyFlagsV2(
      clientVersion: ClientCompatibilityV2.fromString(
          (json['ClientVersion'] as String?) ?? ''),
      exportableKey: json['ExportableKey'] as bool?,
      strongKeyProtectionRequired: json['StrongKeyProtectionRequired'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final clientVersion = this.clientVersion;
    final exportableKey = this.exportableKey;
    final strongKeyProtectionRequired = this.strongKeyProtectionRequired;
    return {
      'ClientVersion': clientVersion.value,
      if (exportableKey != null) 'ExportableKey': exportableKey,
      if (strongKeyProtectionRequired != null)
        'StrongKeyProtectionRequired': strongKeyProtectionRequired,
    };
  }
}

/// Template configurations for v2 template schema.
///
/// @nodoc
class EnrollmentFlagsV2 {
  /// Allow renewal using the same key.
  final bool? enableKeyReuseOnNtTokenKeysetStorageFull;

  /// Include symmetric algorithms allowed by the subject.
  final bool? includeSymmetricAlgorithms;

  /// This flag instructs the CA to not include the security extension
  /// szOID_NTDS_CA_SECURITY_EXT (OID:1.3.6.1.4.1.311.25.2), as specified in
  /// \[MS-WCCE\] sections 2.2.2.7.7.4 and 3.2.2.6.2.1.4.5.9, in the issued
  /// certificate. This addresses a Windows Kerberos elevation-of-privilege
  /// vulnerability.
  final bool? noSecurityExtension;

  /// Delete expired or revoked certificates instead of archiving them.
  final bool? removeInvalidCertificateFromPersonalStore;

  /// Require user interaction when the subject is enrolled and the private key
  /// associated with the certificate is used.
  final bool? userInteractionRequired;

  EnrollmentFlagsV2({
    this.enableKeyReuseOnNtTokenKeysetStorageFull,
    this.includeSymmetricAlgorithms,
    this.noSecurityExtension,
    this.removeInvalidCertificateFromPersonalStore,
    this.userInteractionRequired,
  });

  factory EnrollmentFlagsV2.fromJson(Map<String, dynamic> json) {
    return EnrollmentFlagsV2(
      enableKeyReuseOnNtTokenKeysetStorageFull:
          json['EnableKeyReuseOnNtTokenKeysetStorageFull'] as bool?,
      includeSymmetricAlgorithms: json['IncludeSymmetricAlgorithms'] as bool?,
      noSecurityExtension: json['NoSecurityExtension'] as bool?,
      removeInvalidCertificateFromPersonalStore:
          json['RemoveInvalidCertificateFromPersonalStore'] as bool?,
      userInteractionRequired: json['UserInteractionRequired'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final enableKeyReuseOnNtTokenKeysetStorageFull =
        this.enableKeyReuseOnNtTokenKeysetStorageFull;
    final includeSymmetricAlgorithms = this.includeSymmetricAlgorithms;
    final noSecurityExtension = this.noSecurityExtension;
    final removeInvalidCertificateFromPersonalStore =
        this.removeInvalidCertificateFromPersonalStore;
    final userInteractionRequired = this.userInteractionRequired;
    return {
      if (enableKeyReuseOnNtTokenKeysetStorageFull != null)
        'EnableKeyReuseOnNtTokenKeysetStorageFull':
            enableKeyReuseOnNtTokenKeysetStorageFull,
      if (includeSymmetricAlgorithms != null)
        'IncludeSymmetricAlgorithms': includeSymmetricAlgorithms,
      if (noSecurityExtension != null)
        'NoSecurityExtension': noSecurityExtension,
      if (removeInvalidCertificateFromPersonalStore != null)
        'RemoveInvalidCertificateFromPersonalStore':
            removeInvalidCertificateFromPersonalStore,
      if (userInteractionRequired != null)
        'UserInteractionRequired': userInteractionRequired,
    };
  }
}

/// Information to include in the subject name and alternate subject name of the
/// certificate. The subject name can be common name, directory path, DNS as
/// common name, or left blank. You can optionally include email to the subject
/// name for user templates. If you leave the subject name blank then you must
/// set a subject alternate name. The subject alternate name (SAN) can include
/// globally unique identifier (GUID), DNS, domain DNS, email, service principal
/// name (SPN), and user principal name (UPN). You can leave the SAN blank. If
/// you leave the SAN blank, then you must set a subject name.
///
/// @nodoc
class SubjectNameFlagsV2 {
  /// Include the common name in the subject name.
  final bool? requireCommonName;

  /// Include the directory path in the subject name.
  final bool? requireDirectoryPath;

  /// Include the DNS as common name in the subject name.
  final bool? requireDnsAsCn;

  /// Include the subject's email in the subject name.
  final bool? requireEmail;

  /// Include the globally unique identifier (GUID) in the subject alternate name.
  final bool? sanRequireDirectoryGuid;

  /// Include the DNS in the subject alternate name.
  final bool? sanRequireDns;

  /// Include the domain DNS in the subject alternate name.
  final bool? sanRequireDomainDns;

  /// Include the subject's email in the subject alternate name.
  final bool? sanRequireEmail;

  /// Include the service principal name (SPN) in the subject alternate name.
  final bool? sanRequireSpn;

  /// Include the user principal name (UPN) in the subject alternate name.
  final bool? sanRequireUpn;

  SubjectNameFlagsV2({
    this.requireCommonName,
    this.requireDirectoryPath,
    this.requireDnsAsCn,
    this.requireEmail,
    this.sanRequireDirectoryGuid,
    this.sanRequireDns,
    this.sanRequireDomainDns,
    this.sanRequireEmail,
    this.sanRequireSpn,
    this.sanRequireUpn,
  });

  factory SubjectNameFlagsV2.fromJson(Map<String, dynamic> json) {
    return SubjectNameFlagsV2(
      requireCommonName: json['RequireCommonName'] as bool?,
      requireDirectoryPath: json['RequireDirectoryPath'] as bool?,
      requireDnsAsCn: json['RequireDnsAsCn'] as bool?,
      requireEmail: json['RequireEmail'] as bool?,
      sanRequireDirectoryGuid: json['SanRequireDirectoryGuid'] as bool?,
      sanRequireDns: json['SanRequireDns'] as bool?,
      sanRequireDomainDns: json['SanRequireDomainDns'] as bool?,
      sanRequireEmail: json['SanRequireEmail'] as bool?,
      sanRequireSpn: json['SanRequireSpn'] as bool?,
      sanRequireUpn: json['SanRequireUpn'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final requireCommonName = this.requireCommonName;
    final requireDirectoryPath = this.requireDirectoryPath;
    final requireDnsAsCn = this.requireDnsAsCn;
    final requireEmail = this.requireEmail;
    final sanRequireDirectoryGuid = this.sanRequireDirectoryGuid;
    final sanRequireDns = this.sanRequireDns;
    final sanRequireDomainDns = this.sanRequireDomainDns;
    final sanRequireEmail = this.sanRequireEmail;
    final sanRequireSpn = this.sanRequireSpn;
    final sanRequireUpn = this.sanRequireUpn;
    return {
      if (requireCommonName != null) 'RequireCommonName': requireCommonName,
      if (requireDirectoryPath != null)
        'RequireDirectoryPath': requireDirectoryPath,
      if (requireDnsAsCn != null) 'RequireDnsAsCn': requireDnsAsCn,
      if (requireEmail != null) 'RequireEmail': requireEmail,
      if (sanRequireDirectoryGuid != null)
        'SanRequireDirectoryGuid': sanRequireDirectoryGuid,
      if (sanRequireDns != null) 'SanRequireDns': sanRequireDns,
      if (sanRequireDomainDns != null)
        'SanRequireDomainDns': sanRequireDomainDns,
      if (sanRequireEmail != null) 'SanRequireEmail': sanRequireEmail,
      if (sanRequireSpn != null) 'SanRequireSpn': sanRequireSpn,
      if (sanRequireUpn != null) 'SanRequireUpn': sanRequireUpn,
    };
  }
}

/// General flags for v2 template schema that defines if the template is for a
/// machine or a user and if the template can be issued using autoenrollment.
///
/// @nodoc
class GeneralFlagsV2 {
  /// Allows certificate issuance using autoenrollment. Set to TRUE to allow
  /// autoenrollment.
  final bool? autoEnrollment;

  /// Defines if the template is for machines or users. Set to TRUE if the
  /// template is for machines. Set to FALSE if the template is for users.
  final bool? machineType;

  GeneralFlagsV2({
    this.autoEnrollment,
    this.machineType,
  });

  factory GeneralFlagsV2.fromJson(Map<String, dynamic> json) {
    return GeneralFlagsV2(
      autoEnrollment: json['AutoEnrollment'] as bool?,
      machineType: json['MachineType'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final autoEnrollment = this.autoEnrollment;
    final machineType = this.machineType;
    return {
      if (autoEnrollment != null) 'AutoEnrollment': autoEnrollment,
      if (machineType != null) 'MachineType': machineType,
    };
  }
}

/// Certificate extensions for v2 template schema
///
/// @nodoc
class ExtensionsV2 {
  /// The key usage extension defines the purpose (e.g., encipherment, signature,
  /// certificate signing) of the key contained in the certificate.
  final KeyUsage keyUsage;

  /// Application policies specify what the certificate is used for and its
  /// purpose.
  final ApplicationPolicies? applicationPolicies;

  ExtensionsV2({
    required this.keyUsage,
    this.applicationPolicies,
  });

  factory ExtensionsV2.fromJson(Map<String, dynamic> json) {
    return ExtensionsV2(
      keyUsage: KeyUsage.fromJson((json['KeyUsage'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
      applicationPolicies: json['ApplicationPolicies'] != null
          ? ApplicationPolicies.fromJson(
              json['ApplicationPolicies'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final keyUsage = this.keyUsage;
    final applicationPolicies = this.applicationPolicies;
    return {
      'KeyUsage': keyUsage,
      if (applicationPolicies != null)
        'ApplicationPolicies': applicationPolicies,
    };
  }
}

/// @nodoc
class ClientCompatibilityV2 {
  static const windowsServer_2003 =
      ClientCompatibilityV2._('WINDOWS_SERVER_2003');
  static const windowsServer_2008 =
      ClientCompatibilityV2._('WINDOWS_SERVER_2008');
  static const windowsServer_2008R2 =
      ClientCompatibilityV2._('WINDOWS_SERVER_2008_R2');
  static const windowsServer_2012 =
      ClientCompatibilityV2._('WINDOWS_SERVER_2012');
  static const windowsServer_2012R2 =
      ClientCompatibilityV2._('WINDOWS_SERVER_2012_R2');
  static const windowsServer_2016 =
      ClientCompatibilityV2._('WINDOWS_SERVER_2016');

  final String value;

  const ClientCompatibilityV2._(this.value);

  static const values = [
    windowsServer_2003,
    windowsServer_2008,
    windowsServer_2008R2,
    windowsServer_2012,
    windowsServer_2012R2,
    windowsServer_2016
  ];

  static ClientCompatibilityV2 fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ClientCompatibilityV2._(value));

  @override
  bool operator ==(other) =>
      other is ClientCompatibilityV2 && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// An Active Directory compatible certificate template. Connectors issue
/// certificates against these templates based on the requestor's Active
/// Directory group membership.
///
/// @nodoc
class Template {
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html">CreateTemplate</a>.
  final String? arn;

  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html">CreateConnector</a>.
  final String? connectorArn;

  /// The date and time that the template was created.
  final DateTime? createdAt;

  /// Template configuration to define the information included in certificates.
  /// Define certificate validity and renewal periods, certificate request
  /// handling and enrollment options, key usage extensions, application policies,
  /// and cryptography settings.
  final TemplateDefinition? definition;

  /// Name of the templates. Template names must be unique.
  final String? name;

  /// Object identifier of a template.
  final String? objectIdentifier;

  /// The template schema version. Template schema versions can be v2, v3, or v4.
  /// The template configuration options change based on the template schema
  /// version.
  final int? policySchema;

  /// The version of the template. Template updates will increment the minor
  /// revision. Re-enrolling all certificate holders will increment the major
  /// revision.
  final TemplateRevision? revision;

  /// Status of the template. Status can be creating, active, deleting, or failed.
  final TemplateStatus? status;

  /// The date and time that the template was updated.
  final DateTime? updatedAt;

  Template({
    this.arn,
    this.connectorArn,
    this.createdAt,
    this.definition,
    this.name,
    this.objectIdentifier,
    this.policySchema,
    this.revision,
    this.status,
    this.updatedAt,
  });

  factory Template.fromJson(Map<String, dynamic> json) {
    return Template(
      arn: json['Arn'] as String?,
      connectorArn: json['ConnectorArn'] as String?,
      createdAt: timeStampFromJson(json['CreatedAt']),
      definition: json['Definition'] != null
          ? TemplateDefinition.fromJson(
              json['Definition'] as Map<String, dynamic>)
          : null,
      name: json['Name'] as String?,
      objectIdentifier: json['ObjectIdentifier'] as String?,
      policySchema: json['PolicySchema'] as int?,
      revision: json['Revision'] != null
          ? TemplateRevision.fromJson(json['Revision'] as Map<String, dynamic>)
          : null,
      status: (json['Status'] as String?)?.let(TemplateStatus.fromString),
      updatedAt: timeStampFromJson(json['UpdatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final connectorArn = this.connectorArn;
    final createdAt = this.createdAt;
    final definition = this.definition;
    final name = this.name;
    final objectIdentifier = this.objectIdentifier;
    final policySchema = this.policySchema;
    final revision = this.revision;
    final status = this.status;
    final updatedAt = this.updatedAt;
    return {
      if (arn != null) 'Arn': arn,
      if (connectorArn != null) 'ConnectorArn': connectorArn,
      if (createdAt != null) 'CreatedAt': unixTimestampToJson(createdAt),
      if (definition != null) 'Definition': definition,
      if (name != null) 'Name': name,
      if (objectIdentifier != null) 'ObjectIdentifier': objectIdentifier,
      if (policySchema != null) 'PolicySchema': policySchema,
      if (revision != null) 'Revision': revision,
      if (status != null) 'Status': status.value,
      if (updatedAt != null) 'UpdatedAt': unixTimestampToJson(updatedAt),
    };
  }
}

/// Summary of group access control entries that allow or deny Active Directory
/// groups based on their security identifiers (SIDs) from enrolling and/or
/// autofenrolling with the template.
///
/// @nodoc
class AccessControlEntrySummary {
  /// Allow or deny an Active Directory group from enrolling and autoenrolling
  /// certificates issued against a template.
  final AccessRights? accessRights;

  /// The date and time that the Access Control Entry was created.
  final DateTime? createdAt;

  /// Name of the Active Directory group. This name does not need to match the
  /// group name in Active Directory.
  final String? groupDisplayName;

  /// Security identifier (SID) of the group object from Active Directory. The SID
  /// starts with "S-".
  final String? groupSecurityIdentifier;

  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html">CreateTemplate</a>.
  final String? templateArn;

  /// The date and time that the Access Control Entry was updated.
  final DateTime? updatedAt;

  AccessControlEntrySummary({
    this.accessRights,
    this.createdAt,
    this.groupDisplayName,
    this.groupSecurityIdentifier,
    this.templateArn,
    this.updatedAt,
  });

  factory AccessControlEntrySummary.fromJson(Map<String, dynamic> json) {
    return AccessControlEntrySummary(
      accessRights: json['AccessRights'] != null
          ? AccessRights.fromJson(json['AccessRights'] as Map<String, dynamic>)
          : null,
      createdAt: timeStampFromJson(json['CreatedAt']),
      groupDisplayName: json['GroupDisplayName'] as String?,
      groupSecurityIdentifier: json['GroupSecurityIdentifier'] as String?,
      templateArn: json['TemplateArn'] as String?,
      updatedAt: timeStampFromJson(json['UpdatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final accessRights = this.accessRights;
    final createdAt = this.createdAt;
    final groupDisplayName = this.groupDisplayName;
    final groupSecurityIdentifier = this.groupSecurityIdentifier;
    final templateArn = this.templateArn;
    final updatedAt = this.updatedAt;
    return {
      if (accessRights != null) 'AccessRights': accessRights,
      if (createdAt != null) 'CreatedAt': unixTimestampToJson(createdAt),
      if (groupDisplayName != null) 'GroupDisplayName': groupDisplayName,
      if (groupSecurityIdentifier != null)
        'GroupSecurityIdentifier': groupSecurityIdentifier,
      if (templateArn != null) 'TemplateArn': templateArn,
      if (updatedAt != null) 'UpdatedAt': unixTimestampToJson(updatedAt),
    };
  }
}

/// Allow or deny permissions for an Active Directory group to enroll or
/// autoenroll certificates for a template.
///
/// @nodoc
class AccessRights {
  /// Allow or deny an Active Directory group from autoenrolling certificates
  /// issued against a template. The Active Directory group must be allowed to
  /// enroll to allow autoenrollment
  final AccessRight? autoEnroll;

  /// Allow or deny an Active Directory group from enrolling certificates issued
  /// against a template.
  final AccessRight? enroll;

  AccessRights({
    this.autoEnroll,
    this.enroll,
  });

  factory AccessRights.fromJson(Map<String, dynamic> json) {
    return AccessRights(
      autoEnroll: (json['AutoEnroll'] as String?)?.let(AccessRight.fromString),
      enroll: (json['Enroll'] as String?)?.let(AccessRight.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final autoEnroll = this.autoEnroll;
    final enroll = this.enroll;
    return {
      if (autoEnroll != null) 'AutoEnroll': autoEnroll.value,
      if (enroll != null) 'Enroll': enroll.value,
    };
  }
}

/// @nodoc
class AccessRight {
  static const allow = AccessRight._('ALLOW');
  static const deny = AccessRight._('DENY');

  final String value;

  const AccessRight._(this.value);

  static const values = [allow, deny];

  static AccessRight fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => AccessRight._(value));

  @override
  bool operator ==(other) => other is AccessRight && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// An access control entry allows or denies Active Directory groups based on
/// their security identifiers (SIDs) from enrolling and/or autoenrolling with
/// the template.
///
/// @nodoc
class AccessControlEntry {
  /// Permissions to allow or deny an Active Directory group to enroll or
  /// autoenroll certificates issued against a template.
  final AccessRights? accessRights;

  /// The date and time that the Access Control Entry was created.
  final DateTime? createdAt;

  /// Name of the Active Directory group. This name does not need to match the
  /// group name in Active Directory.
  final String? groupDisplayName;

  /// Security identifier (SID) of the group object from Active Directory. The SID
  /// starts with "S-".
  final String? groupSecurityIdentifier;

  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html">CreateTemplate</a>.
  final String? templateArn;

  /// The date and time that the Access Control Entry was updated.
  final DateTime? updatedAt;

  AccessControlEntry({
    this.accessRights,
    this.createdAt,
    this.groupDisplayName,
    this.groupSecurityIdentifier,
    this.templateArn,
    this.updatedAt,
  });

  factory AccessControlEntry.fromJson(Map<String, dynamic> json) {
    return AccessControlEntry(
      accessRights: json['AccessRights'] != null
          ? AccessRights.fromJson(json['AccessRights'] as Map<String, dynamic>)
          : null,
      createdAt: timeStampFromJson(json['CreatedAt']),
      groupDisplayName: json['GroupDisplayName'] as String?,
      groupSecurityIdentifier: json['GroupSecurityIdentifier'] as String?,
      templateArn: json['TemplateArn'] as String?,
      updatedAt: timeStampFromJson(json['UpdatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final accessRights = this.accessRights;
    final createdAt = this.createdAt;
    final groupDisplayName = this.groupDisplayName;
    final groupSecurityIdentifier = this.groupSecurityIdentifier;
    final templateArn = this.templateArn;
    final updatedAt = this.updatedAt;
    return {
      if (accessRights != null) 'AccessRights': accessRights,
      if (createdAt != null) 'CreatedAt': unixTimestampToJson(createdAt),
      if (groupDisplayName != null) 'GroupDisplayName': groupDisplayName,
      if (groupSecurityIdentifier != null)
        'GroupSecurityIdentifier': groupSecurityIdentifier,
      if (templateArn != null) 'TemplateArn': templateArn,
      if (updatedAt != null) 'UpdatedAt': unixTimestampToJson(updatedAt),
    };
  }
}

/// The service principal name that the connector uses to authenticate with
/// Active Directory.
///
/// @nodoc
class ServicePrincipalNameSummary {
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html">CreateConnector</a>.
  final String? connectorArn;

  /// The date and time that the service principal name was created.
  final DateTime? createdAt;

  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration.html">CreateDirectoryRegistration</a>.
  final String? directoryRegistrationArn;

  /// The status of a service principal name.
  final ServicePrincipalNameStatus? status;

  /// Additional information for the status of a service principal name if the
  /// status is failed.
  final ServicePrincipalNameStatusReason? statusReason;

  /// Time when the service principal name was updated.
  final DateTime? updatedAt;

  ServicePrincipalNameSummary({
    this.connectorArn,
    this.createdAt,
    this.directoryRegistrationArn,
    this.status,
    this.statusReason,
    this.updatedAt,
  });

  factory ServicePrincipalNameSummary.fromJson(Map<String, dynamic> json) {
    return ServicePrincipalNameSummary(
      connectorArn: json['ConnectorArn'] as String?,
      createdAt: timeStampFromJson(json['CreatedAt']),
      directoryRegistrationArn: json['DirectoryRegistrationArn'] as String?,
      status: (json['Status'] as String?)
          ?.let(ServicePrincipalNameStatus.fromString),
      statusReason: (json['StatusReason'] as String?)
          ?.let(ServicePrincipalNameStatusReason.fromString),
      updatedAt: timeStampFromJson(json['UpdatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final connectorArn = this.connectorArn;
    final createdAt = this.createdAt;
    final directoryRegistrationArn = this.directoryRegistrationArn;
    final status = this.status;
    final statusReason = this.statusReason;
    final updatedAt = this.updatedAt;
    return {
      if (connectorArn != null) 'ConnectorArn': connectorArn,
      if (createdAt != null) 'CreatedAt': unixTimestampToJson(createdAt),
      if (directoryRegistrationArn != null)
        'DirectoryRegistrationArn': directoryRegistrationArn,
      if (status != null) 'Status': status.value,
      if (statusReason != null) 'StatusReason': statusReason.value,
      if (updatedAt != null) 'UpdatedAt': unixTimestampToJson(updatedAt),
    };
  }
}

/// @nodoc
class ServicePrincipalNameStatus {
  static const creating = ServicePrincipalNameStatus._('CREATING');
  static const active = ServicePrincipalNameStatus._('ACTIVE');
  static const deleting = ServicePrincipalNameStatus._('DELETING');
  static const failed = ServicePrincipalNameStatus._('FAILED');

  final String value;

  const ServicePrincipalNameStatus._(this.value);

  static const values = [creating, active, deleting, failed];

  static ServicePrincipalNameStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ServicePrincipalNameStatus._(value));

  @override
  bool operator ==(other) =>
      other is ServicePrincipalNameStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ServicePrincipalNameStatusReason {
  static const directoryAccessDenied =
      ServicePrincipalNameStatusReason._('DIRECTORY_ACCESS_DENIED');
  static const directoryNotReachable =
      ServicePrincipalNameStatusReason._('DIRECTORY_NOT_REACHABLE');
  static const directoryResourceNotFound =
      ServicePrincipalNameStatusReason._('DIRECTORY_RESOURCE_NOT_FOUND');
  static const spnExistsOnDifferentAdObject =
      ServicePrincipalNameStatusReason._('SPN_EXISTS_ON_DIFFERENT_AD_OBJECT');
  static const spnLimitExceeded =
      ServicePrincipalNameStatusReason._('SPN_LIMIT_EXCEEDED');
  static const internalFailure =
      ServicePrincipalNameStatusReason._('INTERNAL_FAILURE');

  final String value;

  const ServicePrincipalNameStatusReason._(this.value);

  static const values = [
    directoryAccessDenied,
    directoryNotReachable,
    directoryResourceNotFound,
    spnExistsOnDifferentAdObject,
    spnLimitExceeded,
    internalFailure
  ];

  static ServicePrincipalNameStatusReason fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ServicePrincipalNameStatusReason._(value));

  @override
  bool operator ==(other) =>
      other is ServicePrincipalNameStatusReason && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The service principal name that the connector uses to authenticate with
/// Active Directory.
///
/// @nodoc
class ServicePrincipalName {
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html">CreateConnector.html</a>.
  final String? connectorArn;

  /// The date and time that the service principal name was created.
  final DateTime? createdAt;

  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration.html">CreateDirectoryRegistration</a>.
  final String? directoryRegistrationArn;

  /// The status of a service principal name.
  final ServicePrincipalNameStatus? status;

  /// Additional information for the status of a service principal name if the
  /// status is failed.
  final ServicePrincipalNameStatusReason? statusReason;

  /// The date and time that the service principal name was updated.
  final DateTime? updatedAt;

  ServicePrincipalName({
    this.connectorArn,
    this.createdAt,
    this.directoryRegistrationArn,
    this.status,
    this.statusReason,
    this.updatedAt,
  });

  factory ServicePrincipalName.fromJson(Map<String, dynamic> json) {
    return ServicePrincipalName(
      connectorArn: json['ConnectorArn'] as String?,
      createdAt: timeStampFromJson(json['CreatedAt']),
      directoryRegistrationArn: json['DirectoryRegistrationArn'] as String?,
      status: (json['Status'] as String?)
          ?.let(ServicePrincipalNameStatus.fromString),
      statusReason: (json['StatusReason'] as String?)
          ?.let(ServicePrincipalNameStatusReason.fromString),
      updatedAt: timeStampFromJson(json['UpdatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final connectorArn = this.connectorArn;
    final createdAt = this.createdAt;
    final directoryRegistrationArn = this.directoryRegistrationArn;
    final status = this.status;
    final statusReason = this.statusReason;
    final updatedAt = this.updatedAt;
    return {
      if (connectorArn != null) 'ConnectorArn': connectorArn,
      if (createdAt != null) 'CreatedAt': unixTimestampToJson(createdAt),
      if (directoryRegistrationArn != null)
        'DirectoryRegistrationArn': directoryRegistrationArn,
      if (status != null) 'Status': status.value,
      if (statusReason != null) 'StatusReason': statusReason.value,
      if (updatedAt != null) 'UpdatedAt': unixTimestampToJson(updatedAt),
    };
  }
}

/// The directory registration represents the authorization of the connector
/// service with the Active Directory.
///
/// @nodoc
class DirectoryRegistrationSummary {
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration.html">CreateDirectoryRegistration</a>.
  final String? arn;

  /// The date and time that the directory registration was created.
  final DateTime? createdAt;

  /// The identifier of the Active Directory.
  final String? directoryId;

  /// Status of the directory registration.
  final DirectoryRegistrationStatus? status;

  /// Additional information about the directory registration status if the status
  /// is failed.
  final DirectoryRegistrationStatusReason? statusReason;

  /// The date and time that the directory registration was updated.
  final DateTime? updatedAt;

  DirectoryRegistrationSummary({
    this.arn,
    this.createdAt,
    this.directoryId,
    this.status,
    this.statusReason,
    this.updatedAt,
  });

  factory DirectoryRegistrationSummary.fromJson(Map<String, dynamic> json) {
    return DirectoryRegistrationSummary(
      arn: json['Arn'] as String?,
      createdAt: timeStampFromJson(json['CreatedAt']),
      directoryId: json['DirectoryId'] as String?,
      status: (json['Status'] as String?)
          ?.let(DirectoryRegistrationStatus.fromString),
      statusReason: (json['StatusReason'] as String?)
          ?.let(DirectoryRegistrationStatusReason.fromString),
      updatedAt: timeStampFromJson(json['UpdatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final createdAt = this.createdAt;
    final directoryId = this.directoryId;
    final status = this.status;
    final statusReason = this.statusReason;
    final updatedAt = this.updatedAt;
    return {
      if (arn != null) 'Arn': arn,
      if (createdAt != null) 'CreatedAt': unixTimestampToJson(createdAt),
      if (directoryId != null) 'DirectoryId': directoryId,
      if (status != null) 'Status': status.value,
      if (statusReason != null) 'StatusReason': statusReason.value,
      if (updatedAt != null) 'UpdatedAt': unixTimestampToJson(updatedAt),
    };
  }
}

/// @nodoc
class DirectoryRegistrationStatus {
  static const creating = DirectoryRegistrationStatus._('CREATING');
  static const active = DirectoryRegistrationStatus._('ACTIVE');
  static const deleting = DirectoryRegistrationStatus._('DELETING');
  static const failed = DirectoryRegistrationStatus._('FAILED');

  final String value;

  const DirectoryRegistrationStatus._(this.value);

  static const values = [creating, active, deleting, failed];

  static DirectoryRegistrationStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DirectoryRegistrationStatus._(value));

  @override
  bool operator ==(other) =>
      other is DirectoryRegistrationStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class DirectoryRegistrationStatusReason {
  static const directoryAccessDenied =
      DirectoryRegistrationStatusReason._('DIRECTORY_ACCESS_DENIED');
  static const directoryResourceNotFound =
      DirectoryRegistrationStatusReason._('DIRECTORY_RESOURCE_NOT_FOUND');
  static const directoryNotActive =
      DirectoryRegistrationStatusReason._('DIRECTORY_NOT_ACTIVE');
  static const directoryNotReachable =
      DirectoryRegistrationStatusReason._('DIRECTORY_NOT_REACHABLE');
  static const directoryTypeNotSupported =
      DirectoryRegistrationStatusReason._('DIRECTORY_TYPE_NOT_SUPPORTED');
  static const internalFailure =
      DirectoryRegistrationStatusReason._('INTERNAL_FAILURE');

  final String value;

  const DirectoryRegistrationStatusReason._(this.value);

  static const values = [
    directoryAccessDenied,
    directoryResourceNotFound,
    directoryNotActive,
    directoryNotReachable,
    directoryTypeNotSupported,
    internalFailure
  ];

  static DirectoryRegistrationStatusReason fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DirectoryRegistrationStatusReason._(value));

  @override
  bool operator ==(other) =>
      other is DirectoryRegistrationStatusReason && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The directory registration represents the authorization of the connector
/// service with a directory.
///
/// @nodoc
class DirectoryRegistration {
  /// The Amazon Resource Name (ARN) that was returned when you called
  /// CreateDirectoryRegistration.
  final String? arn;

  /// The date and time that the directory registration was created.
  final DateTime? createdAt;

  /// The identifier of the Active Directory.
  final String? directoryId;

  /// Status of the directory registration.
  final DirectoryRegistrationStatus? status;

  /// Additional information about the directory registration status if the status
  /// is failed.
  final DirectoryRegistrationStatusReason? statusReason;

  /// The date and time that the directory registration was updated.
  final DateTime? updatedAt;

  DirectoryRegistration({
    this.arn,
    this.createdAt,
    this.directoryId,
    this.status,
    this.statusReason,
    this.updatedAt,
  });

  factory DirectoryRegistration.fromJson(Map<String, dynamic> json) {
    return DirectoryRegistration(
      arn: json['Arn'] as String?,
      createdAt: timeStampFromJson(json['CreatedAt']),
      directoryId: json['DirectoryId'] as String?,
      status: (json['Status'] as String?)
          ?.let(DirectoryRegistrationStatus.fromString),
      statusReason: (json['StatusReason'] as String?)
          ?.let(DirectoryRegistrationStatusReason.fromString),
      updatedAt: timeStampFromJson(json['UpdatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final createdAt = this.createdAt;
    final directoryId = this.directoryId;
    final status = this.status;
    final statusReason = this.statusReason;
    final updatedAt = this.updatedAt;
    return {
      if (arn != null) 'Arn': arn,
      if (createdAt != null) 'CreatedAt': unixTimestampToJson(createdAt),
      if (directoryId != null) 'DirectoryId': directoryId,
      if (status != null) 'Status': status.value,
      if (statusReason != null) 'StatusReason': statusReason.value,
      if (updatedAt != null) 'UpdatedAt': unixTimestampToJson(updatedAt),
    };
  }
}

/// Summary description of the Amazon Web Services Private CA AD connectors
/// belonging to an Amazon Web Services account.
///
/// @nodoc
class ConnectorSummary {
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html">CreateConnector</a>.
  final String? arn;

  /// The Amazon Resource Name (ARN) of the certificate authority being used.
  final String? certificateAuthorityArn;

  /// Certificate enrollment endpoint for Active Directory domain-joined objects
  /// to request certificates.
  final String? certificateEnrollmentPolicyServerEndpoint;

  /// The date and time that the connector was created.
  final DateTime? createdAt;

  /// The identifier of the Active Directory.
  final String? directoryId;

  /// Status of the connector. Status can be creating, active, deleting, or
  /// failed.
  final ConnectorStatus? status;

  /// Additional information about the connector status if the status is failed.
  final ConnectorStatusReason? statusReason;

  /// The date and time that the connector was updated.
  final DateTime? updatedAt;

  /// Information of the VPC and security group(s) used with the connector.
  final VpcInformation? vpcInformation;

  ConnectorSummary({
    this.arn,
    this.certificateAuthorityArn,
    this.certificateEnrollmentPolicyServerEndpoint,
    this.createdAt,
    this.directoryId,
    this.status,
    this.statusReason,
    this.updatedAt,
    this.vpcInformation,
  });

  factory ConnectorSummary.fromJson(Map<String, dynamic> json) {
    return ConnectorSummary(
      arn: json['Arn'] as String?,
      certificateAuthorityArn: json['CertificateAuthorityArn'] as String?,
      certificateEnrollmentPolicyServerEndpoint:
          json['CertificateEnrollmentPolicyServerEndpoint'] as String?,
      createdAt: timeStampFromJson(json['CreatedAt']),
      directoryId: json['DirectoryId'] as String?,
      status: (json['Status'] as String?)?.let(ConnectorStatus.fromString),
      statusReason: (json['StatusReason'] as String?)
          ?.let(ConnectorStatusReason.fromString),
      updatedAt: timeStampFromJson(json['UpdatedAt']),
      vpcInformation: json['VpcInformation'] != null
          ? VpcInformation.fromJson(
              json['VpcInformation'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final certificateAuthorityArn = this.certificateAuthorityArn;
    final certificateEnrollmentPolicyServerEndpoint =
        this.certificateEnrollmentPolicyServerEndpoint;
    final createdAt = this.createdAt;
    final directoryId = this.directoryId;
    final status = this.status;
    final statusReason = this.statusReason;
    final updatedAt = this.updatedAt;
    final vpcInformation = this.vpcInformation;
    return {
      if (arn != null) 'Arn': arn,
      if (certificateAuthorityArn != null)
        'CertificateAuthorityArn': certificateAuthorityArn,
      if (certificateEnrollmentPolicyServerEndpoint != null)
        'CertificateEnrollmentPolicyServerEndpoint':
            certificateEnrollmentPolicyServerEndpoint,
      if (createdAt != null) 'CreatedAt': unixTimestampToJson(createdAt),
      if (directoryId != null) 'DirectoryId': directoryId,
      if (status != null) 'Status': status.value,
      if (statusReason != null) 'StatusReason': statusReason.value,
      if (updatedAt != null) 'UpdatedAt': unixTimestampToJson(updatedAt),
      if (vpcInformation != null) 'VpcInformation': vpcInformation,
    };
  }
}

/// Information about your VPC and security groups used with the connector.
///
/// @nodoc
class VpcInformation {
  /// The security groups used with the connector. You can use a maximum of 4
  /// security groups with a connector.
  final List<String> securityGroupIds;

  /// The VPC IP address type.
  final IpAddressType? ipAddressType;

  VpcInformation({
    required this.securityGroupIds,
    this.ipAddressType,
  });

  factory VpcInformation.fromJson(Map<String, dynamic> json) {
    return VpcInformation(
      securityGroupIds: ((json['SecurityGroupIds'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
      ipAddressType:
          (json['IpAddressType'] as String?)?.let(IpAddressType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final securityGroupIds = this.securityGroupIds;
    final ipAddressType = this.ipAddressType;
    return {
      'SecurityGroupIds': securityGroupIds,
      if (ipAddressType != null) 'IpAddressType': ipAddressType.value,
    };
  }
}

/// @nodoc
class ConnectorStatus {
  static const creating = ConnectorStatus._('CREATING');
  static const active = ConnectorStatus._('ACTIVE');
  static const deleting = ConnectorStatus._('DELETING');
  static const failed = ConnectorStatus._('FAILED');

  final String value;

  const ConnectorStatus._(this.value);

  static const values = [creating, active, deleting, failed];

  static ConnectorStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ConnectorStatus._(value));

  @override
  bool operator ==(other) => other is ConnectorStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ConnectorStatusReason {
  static const caCertificateRegistrationFailed =
      ConnectorStatusReason._('CA_CERTIFICATE_REGISTRATION_FAILED');
  static const directoryAccessDenied =
      ConnectorStatusReason._('DIRECTORY_ACCESS_DENIED');
  static const internalFailure = ConnectorStatusReason._('INTERNAL_FAILURE');
  static const insufficientFreeAddresses =
      ConnectorStatusReason._('INSUFFICIENT_FREE_ADDRESSES');
  static const invalidSubnetIpProtocol =
      ConnectorStatusReason._('INVALID_SUBNET_IP_PROTOCOL');
  static const privatecaAccessDenied =
      ConnectorStatusReason._('PRIVATECA_ACCESS_DENIED');
  static const privatecaResourceNotFound =
      ConnectorStatusReason._('PRIVATECA_RESOURCE_NOT_FOUND');
  static const securityGroupNotInVpc =
      ConnectorStatusReason._('SECURITY_GROUP_NOT_IN_VPC');
  static const vpcAccessDenied = ConnectorStatusReason._('VPC_ACCESS_DENIED');
  static const vpcEndpointLimitExceeded =
      ConnectorStatusReason._('VPC_ENDPOINT_LIMIT_EXCEEDED');
  static const vpcResourceNotFound =
      ConnectorStatusReason._('VPC_RESOURCE_NOT_FOUND');

  final String value;

  const ConnectorStatusReason._(this.value);

  static const values = [
    caCertificateRegistrationFailed,
    directoryAccessDenied,
    internalFailure,
    insufficientFreeAddresses,
    invalidSubnetIpProtocol,
    privatecaAccessDenied,
    privatecaResourceNotFound,
    securityGroupNotInVpc,
    vpcAccessDenied,
    vpcEndpointLimitExceeded,
    vpcResourceNotFound
  ];

  static ConnectorStatusReason fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ConnectorStatusReason._(value));

  @override
  bool operator ==(other) =>
      other is ConnectorStatusReason && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class IpAddressType {
  static const ipv4 = IpAddressType._('IPV4');
  static const dualstack = IpAddressType._('DUALSTACK');

  final String value;

  const IpAddressType._(this.value);

  static const values = [ipv4, dualstack];

  static IpAddressType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => IpAddressType._(value));

  @override
  bool operator ==(other) => other is IpAddressType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Amazon Web Services Private CA Connector for Active Directory is a service
/// that links your Active Directory with Amazon Web Services Private CA. The
/// connector brokers the exchange of certificates from Amazon Web Services
/// Private CA to domain-joined users and machines managed with Active
/// Directory.
///
/// @nodoc
class Connector {
  /// The Amazon Resource Name (ARN) that was returned when you called <a
  /// href="https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html">CreateConnector</a>.
  final String? arn;

  /// The Amazon Resource Name (ARN) of the certificate authority being used.
  final String? certificateAuthorityArn;

  /// Certificate enrollment endpoint for Active Directory domain-joined objects
  /// reach out to when requesting certificates.
  final String? certificateEnrollmentPolicyServerEndpoint;

  /// The date and time that the connector was created.
  final DateTime? createdAt;

  /// The identifier of the Active Directory.
  final String? directoryId;

  /// Status of the connector. Status can be creating, active, deleting, or
  /// failed.
  final ConnectorStatus? status;

  /// Additional information about the connector status if the status is failed.
  final ConnectorStatusReason? statusReason;

  /// The date and time that the connector was updated.
  final DateTime? updatedAt;

  /// Information of the VPC and security group(s) used with the connector.
  final VpcInformation? vpcInformation;

  Connector({
    this.arn,
    this.certificateAuthorityArn,
    this.certificateEnrollmentPolicyServerEndpoint,
    this.createdAt,
    this.directoryId,
    this.status,
    this.statusReason,
    this.updatedAt,
    this.vpcInformation,
  });

  factory Connector.fromJson(Map<String, dynamic> json) {
    return Connector(
      arn: json['Arn'] as String?,
      certificateAuthorityArn: json['CertificateAuthorityArn'] as String?,
      certificateEnrollmentPolicyServerEndpoint:
          json['CertificateEnrollmentPolicyServerEndpoint'] as String?,
      createdAt: timeStampFromJson(json['CreatedAt']),
      directoryId: json['DirectoryId'] as String?,
      status: (json['Status'] as String?)?.let(ConnectorStatus.fromString),
      statusReason: (json['StatusReason'] as String?)
          ?.let(ConnectorStatusReason.fromString),
      updatedAt: timeStampFromJson(json['UpdatedAt']),
      vpcInformation: json['VpcInformation'] != null
          ? VpcInformation.fromJson(
              json['VpcInformation'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final certificateAuthorityArn = this.certificateAuthorityArn;
    final certificateEnrollmentPolicyServerEndpoint =
        this.certificateEnrollmentPolicyServerEndpoint;
    final createdAt = this.createdAt;
    final directoryId = this.directoryId;
    final status = this.status;
    final statusReason = this.statusReason;
    final updatedAt = this.updatedAt;
    final vpcInformation = this.vpcInformation;
    return {
      if (arn != null) 'Arn': arn,
      if (certificateAuthorityArn != null)
        'CertificateAuthorityArn': certificateAuthorityArn,
      if (certificateEnrollmentPolicyServerEndpoint != null)
        'CertificateEnrollmentPolicyServerEndpoint':
            certificateEnrollmentPolicyServerEndpoint,
      if (createdAt != null) 'CreatedAt': unixTimestampToJson(createdAt),
      if (directoryId != null) 'DirectoryId': directoryId,
      if (status != null) 'Status': status.value,
      if (statusReason != null) 'StatusReason': statusReason.value,
      if (updatedAt != null) 'UpdatedAt': unixTimestampToJson(updatedAt),
      if (vpcInformation != null) 'VpcInformation': vpcInformation,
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
