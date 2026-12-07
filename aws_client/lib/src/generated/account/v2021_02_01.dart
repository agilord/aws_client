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

import 'v2021_02_01.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// Operations for Amazon Web Services Account Management
class Account {
  final _s.RestJsonProtocol _protocol;
  factory Account({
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
      endpointPrefix: 'account',
    );
    return Account._(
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
  Account._({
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

  /// Updates the account name of the specified account. To use this API, IAM
  /// principals must have the <code>account:PutAccountName</code> IAM
  /// permission.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [TooManyRequestsException].
  /// May throw [ValidationException].
  ///
  /// Parameter [accountName] :
  /// The name of the account.
  ///
  /// Parameter [accountId] :
  /// Specifies the 12 digit account ID number of the Amazon Web Services
  /// account that you want to access or modify with this operation.
  ///
  /// If you do not specify this parameter, it defaults to the Amazon Web
  /// Services account of the identity used to call the operation.
  ///
  /// To use this parameter, the caller must be an identity in the <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account">organization's
  /// management account</a> or a delegated administrator account, and the
  /// specified account ID must be a member account in the same organization.
  /// The organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html">all
  /// features enabled</a>, and the organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html">trusted
  /// access</a> enabled for the Account Management service, and optionally a <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin">delegated
  /// administrator</a> account assigned.
  /// <note>
  /// The management account can't specify its own <code>AccountId</code>; it
  /// must call the operation in standalone context by not including the
  /// <code>AccountId</code> parameter.
  /// </note>
  /// To call this operation on an account that is not a member of an
  /// organization, then don't specify this parameter, and call the operation
  /// using an identity belonging to the account whose contacts you wish to
  /// retrieve or modify.
  Future<void> putAccountName({
    required String accountName,
    String? accountId,
  }) async {
    final $payload = <String, dynamic>{
      'AccountName': accountName,
      if (accountId != null) 'AccountId': accountId,
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/putAccountName',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Retrieves information about the specified account including its account
  /// name, account ID, account creation date and time, and account state. To
  /// use this API, an IAM user or role must have the
  /// <code>account:GetAccountInformation</code> IAM permission.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [TooManyRequestsException].
  /// May throw [ValidationException].
  ///
  /// Parameter [accountId] :
  /// Specifies the 12 digit account ID number of the Amazon Web Services
  /// account that you want to access or modify with this operation.
  ///
  /// If you do not specify this parameter, it defaults to the Amazon Web
  /// Services account of the identity used to call the operation.
  ///
  /// To use this parameter, the caller must be an identity in the <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account">organization's
  /// management account</a> or a delegated administrator account, and the
  /// specified account ID must be a member account in the same organization.
  /// The organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html">all
  /// features enabled</a>, and the organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html">trusted
  /// access</a> enabled for the Account Management service, and optionally a <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin">delegated
  /// administrator</a> account assigned.
  /// <note>
  /// The management account can't specify its own <code>AccountId</code>; it
  /// must call the operation in standalone context by not including the
  /// <code>AccountId</code> parameter.
  /// </note>
  /// To call this operation on an account that is not a member of an
  /// organization, then don't specify this parameter, and call the operation
  /// using an identity belonging to the account whose contacts you wish to
  /// retrieve or modify.
  Future<GetAccountInformationResponse> getAccountInformation({
    String? accountId,
  }) async {
    final $payload = <String, dynamic>{
      if (accountId != null) 'AccountId': accountId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/getAccountInformation',
      exceptionFnMap: _exceptionFns,
    );
    return GetAccountInformationResponse.fromJson(response);
  }

  /// Modifies the specified alternate contact attached to an Amazon Web
  /// Services account.
  ///
  /// For complete details about how to use the alternate contact operations,
  /// see <a
  /// href="https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-alternate.html">Update
  /// the alternate contacts for your Amazon Web Services account</a>.
  /// <note>
  /// Before you can update the alternate contact information for an Amazon Web
  /// Services account that is managed by Organizations, you must first enable
  /// integration between Amazon Web Services Account Management and
  /// Organizations. For more information, see <a
  /// href="https://docs.aws.amazon.com/accounts/latest/reference/using-orgs-trusted-access.html">Enable
  /// trusted access for Amazon Web Services Account Management</a>.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [TooManyRequestsException].
  /// May throw [ValidationException].
  ///
  /// Parameter [alternateContactType] :
  /// Specifies which alternate contact you want to create or update.
  ///
  /// Parameter [emailAddress] :
  /// Specifies an email address for the alternate contact.
  ///
  /// Parameter [name] :
  /// Specifies a name for the alternate contact.
  ///
  /// Parameter [phoneNumber] :
  /// Specifies a phone number for the alternate contact.
  ///
  /// Parameter [title] :
  /// Specifies a title for the alternate contact.
  ///
  /// Parameter [accountId] :
  /// Specifies the 12 digit account ID number of the Amazon Web Services
  /// account that you want to access or modify with this operation.
  ///
  /// If you do not specify this parameter, it defaults to the Amazon Web
  /// Services account of the identity used to call the operation.
  ///
  /// To use this parameter, the caller must be an identity in the <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account">organization's
  /// management account</a> or a delegated administrator account, and the
  /// specified account ID must be a member account in the same organization.
  /// The organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html">all
  /// features enabled</a>, and the organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html">trusted
  /// access</a> enabled for the Account Management service, and optionally a <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin">delegated
  /// administrator</a> account assigned.
  /// <note>
  /// The management account can't specify its own <code>AccountId</code>; it
  /// must call the operation in standalone context by not including the
  /// <code>AccountId</code> parameter.
  /// </note>
  /// To call this operation on an account that is not a member of an
  /// organization, then don't specify this parameter, and call the operation
  /// using an identity belonging to the account whose contacts you wish to
  /// retrieve or modify.
  Future<void> putAlternateContact({
    required AlternateContactType alternateContactType,
    required String emailAddress,
    required String name,
    required String phoneNumber,
    required String title,
    String? accountId,
  }) async {
    final $payload = <String, dynamic>{
      'AlternateContactType': alternateContactType.value,
      'EmailAddress': emailAddress,
      'Name': name,
      'PhoneNumber': phoneNumber,
      'Title': title,
      if (accountId != null) 'AccountId': accountId,
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/putAlternateContact',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Retrieves the specified alternate contact attached to an Amazon Web
  /// Services account.
  ///
  /// For complete details about how to use the alternate contact operations,
  /// see <a
  /// href="https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-alternate.html">Update
  /// the alternate contacts for your Amazon Web Services account</a>.
  /// <note>
  /// Before you can update the alternate contact information for an Amazon Web
  /// Services account that is managed by Organizations, you must first enable
  /// integration between Amazon Web Services Account Management and
  /// Organizations. For more information, see <a
  /// href="https://docs.aws.amazon.com/accounts/latest/reference/using-orgs-trusted-access.html">Enable
  /// trusted access for Amazon Web Services Account Management</a>.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [TooManyRequestsException].
  /// May throw [ValidationException].
  ///
  /// Parameter [alternateContactType] :
  /// Specifies which alternate contact you want to retrieve.
  ///
  /// Parameter [accountId] :
  /// Specifies the 12 digit account ID number of the Amazon Web Services
  /// account that you want to access or modify with this operation.
  ///
  /// If you do not specify this parameter, it defaults to the Amazon Web
  /// Services account of the identity used to call the operation.
  ///
  /// To use this parameter, the caller must be an identity in the <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account">organization's
  /// management account</a> or a delegated administrator account, and the
  /// specified account ID must be a member account in the same organization.
  /// The organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html">all
  /// features enabled</a>, and the organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html">trusted
  /// access</a> enabled for the Account Management service, and optionally a <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin">delegated
  /// administrator</a> account assigned.
  /// <note>
  /// The management account can't specify its own <code>AccountId</code>; it
  /// must call the operation in standalone context by not including the
  /// <code>AccountId</code> parameter.
  /// </note>
  /// To call this operation on an account that is not a member of an
  /// organization, then don't specify this parameter, and call the operation
  /// using an identity belonging to the account whose contacts you wish to
  /// retrieve or modify.
  Future<GetAlternateContactResponse> getAlternateContact({
    required AlternateContactType alternateContactType,
    String? accountId,
  }) async {
    final $payload = <String, dynamic>{
      'AlternateContactType': alternateContactType.value,
      if (accountId != null) 'AccountId': accountId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/getAlternateContact',
      exceptionFnMap: _exceptionFns,
    );
    return GetAlternateContactResponse.fromJson(response);
  }

  /// Deletes the specified alternate contact from an Amazon Web Services
  /// account.
  ///
  /// For complete details about how to use the alternate contact operations,
  /// see <a
  /// href="https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-alternate.html">Update
  /// the alternate contacts for your Amazon Web Services account</a>.
  /// <note>
  /// Before you can update the alternate contact information for an Amazon Web
  /// Services account that is managed by Organizations, you must first enable
  /// integration between Amazon Web Services Account Management and
  /// Organizations. For more information, see <a
  /// href="https://docs.aws.amazon.com/accounts/latest/reference/using-orgs-trusted-access.html">Enable
  /// trusted access for Amazon Web Services Account Management</a>.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [TooManyRequestsException].
  /// May throw [ValidationException].
  ///
  /// Parameter [alternateContactType] :
  /// Specifies which of the alternate contacts to delete.
  ///
  /// Parameter [accountId] :
  /// Specifies the 12 digit account ID number of the Amazon Web Services
  /// account that you want to access or modify with this operation.
  ///
  /// If you do not specify this parameter, it defaults to the Amazon Web
  /// Services account of the identity used to call the operation.
  ///
  /// To use this parameter, the caller must be an identity in the <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account">organization's
  /// management account</a> or a delegated administrator account, and the
  /// specified account ID must be a member account in the same organization.
  /// The organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html">all
  /// features enabled</a>, and the organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html">trusted
  /// access</a> enabled for the Account Management service, and optionally a <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin">delegated
  /// administrator</a> account assigned.
  /// <note>
  /// The management account can't specify its own <code>AccountId</code>; it
  /// must call the operation in standalone context by not including the
  /// <code>AccountId</code> parameter.
  /// </note>
  /// To call this operation on an account that is not a member of an
  /// organization, then don't specify this parameter, and call the operation
  /// using an identity belonging to the account whose contacts you wish to
  /// retrieve or modify.
  Future<void> deleteAlternateContact({
    required AlternateContactType alternateContactType,
    String? accountId,
  }) async {
    final $payload = <String, dynamic>{
      'AlternateContactType': alternateContactType.value,
      if (accountId != null) 'AccountId': accountId,
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/deleteAlternateContact',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Retrieves information about the GovCloud account linked to the specified
  /// standard account (if it exists) including the GovCloud account ID and
  /// state. To use this API, an IAM user or role must have the
  /// <code>account:GetGovCloudAccountInformation</code> IAM permission.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ResourceUnavailableException].
  /// May throw [TooManyRequestsException].
  /// May throw [ValidationException].
  ///
  /// Parameter [standardAccountId] :
  /// Specifies the 12 digit account ID number of the Amazon Web Services
  /// account that you want to access or modify with this operation.
  ///
  /// If you do not specify this parameter, it defaults to the Amazon Web
  /// Services account of the identity used to call the operation.
  ///
  /// To use this parameter, the caller must be an identity in the <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account">organization's
  /// management account</a> or a delegated administrator account, and the
  /// specified account ID must be a member account in the same organization.
  /// The organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html">all
  /// features enabled</a>, and the organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html">trusted
  /// access</a> enabled for the Account Management service, and optionally a <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin">delegated
  /// administrator</a> account assigned.
  /// <note>
  /// The management account can't specify its own <code>AccountId</code>; it
  /// must call the operation in standalone context by not including the
  /// <code>AccountId</code> parameter.
  /// </note>
  /// To call this operation on an account that is not a member of an
  /// organization, then don't specify this parameter, and call the operation
  /// using an identity belonging to the account whose contacts you wish to
  /// retrieve or modify.
  Future<GetGovCloudAccountInformationResponse> getGovCloudAccountInformation({
    String? standardAccountId,
  }) async {
    final $payload = <String, dynamic>{
      if (standardAccountId != null) 'StandardAccountId': standardAccountId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/getGovCloudAccountInformation',
      exceptionFnMap: _exceptionFns,
    );
    return GetGovCloudAccountInformationResponse.fromJson(response);
  }

  /// Updates the primary contact information of an Amazon Web Services account.
  ///
  /// For complete details about how to use the primary contact operations, see
  /// <a
  /// href="https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-primary.html">Update
  /// the primary contact for your Amazon Web Services account</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [TooManyRequestsException].
  /// May throw [ValidationException].
  ///
  /// Parameter [contactInformation] :
  /// Contains the details of the primary contact information associated with an
  /// Amazon Web Services account.
  ///
  /// Parameter [accountId] :
  /// Specifies the 12-digit account ID number of the Amazon Web Services
  /// account that you want to access or modify with this operation. If you
  /// don't specify this parameter, it defaults to the Amazon Web Services
  /// account of the identity used to call the operation. To use this parameter,
  /// the caller must be an identity in the <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account">organization's
  /// management account</a> or a delegated administrator account. The specified
  /// account ID must be a member account in the same organization. The
  /// organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html">all
  /// features enabled</a>, and the organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html">trusted
  /// access</a> enabled for the Account Management service, and optionally a <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin">delegated
  /// administrator</a> account assigned.
  /// <note>
  /// The management account can't specify its own <code>AccountId</code>. It
  /// must call the operation in standalone context by not including the
  /// <code>AccountId</code> parameter.
  /// </note>
  /// To call this operation on an account that is not a member of an
  /// organization, don't specify this parameter. Instead, call the operation
  /// using an identity belonging to the account whose contacts you wish to
  /// retrieve or modify.
  Future<void> putContactInformation({
    required ContactInformation contactInformation,
    String? accountId,
  }) async {
    final $payload = <String, dynamic>{
      'ContactInformation': contactInformation,
      if (accountId != null) 'AccountId': accountId,
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/putContactInformation',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Retrieves the primary contact information of an Amazon Web Services
  /// account.
  ///
  /// For complete details about how to use the primary contact operations, see
  /// <a
  /// href="https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-primary.html">Update
  /// the primary contact for your Amazon Web Services account</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [TooManyRequestsException].
  /// May throw [ValidationException].
  ///
  /// Parameter [accountId] :
  /// Specifies the 12-digit account ID number of the Amazon Web Services
  /// account that you want to access or modify with this operation. If you
  /// don't specify this parameter, it defaults to the Amazon Web Services
  /// account of the identity used to call the operation. To use this parameter,
  /// the caller must be an identity in the <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account">organization's
  /// management account</a> or a delegated administrator account. The specified
  /// account ID must be a member account in the same organization. The
  /// organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html">all
  /// features enabled</a>, and the organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html">trusted
  /// access</a> enabled for the Account Management service, and optionally a <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin">delegated
  /// admin</a> account assigned.
  /// <note>
  /// The management account can't specify its own <code>AccountId</code>. It
  /// must call the operation in standalone context by not including the
  /// <code>AccountId</code> parameter.
  /// </note>
  /// To call this operation on an account that is not a member of an
  /// organization, don't specify this parameter. Instead, call the operation
  /// using an identity belonging to the account whose contacts you wish to
  /// retrieve or modify.
  Future<GetContactInformationResponse> getContactInformation({
    String? accountId,
  }) async {
    final $payload = <String, dynamic>{
      if (accountId != null) 'AccountId': accountId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/getContactInformation',
      exceptionFnMap: _exceptionFns,
    );
    return GetContactInformationResponse.fromJson(response);
  }

  /// Accepts the request that originated from <a>StartPrimaryEmailUpdate</a> to
  /// update the primary email address (also known as the root user email
  /// address) for the specified account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [TooManyRequestsException].
  /// May throw [ValidationException].
  ///
  /// Parameter [accountId] :
  /// Specifies the 12-digit account ID number of the Amazon Web Services
  /// account that you want to access or modify with this operation. To use this
  /// parameter, the caller must be an identity in the <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account">organization's
  /// management account</a> or a delegated administrator account. The specified
  /// account ID must be a member account in the same organization. The
  /// organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html">all
  /// features enabled</a>, and the organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html">trusted
  /// access</a> enabled for the Account Management service, and optionally a <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin">delegated
  /// admin</a> account assigned.
  ///
  /// This operation can only be called from the management account or the
  /// delegated administrator account of an organization for a member account.
  /// <note>
  /// The management account can't specify its own <code>AccountId</code>.
  /// </note>
  ///
  /// Parameter [otp] :
  /// The OTP code sent to the <code>PrimaryEmail</code> specified on the
  /// <code>StartPrimaryEmailUpdate</code> API call.
  ///
  /// Parameter [primaryEmail] :
  /// The new primary email address for use with the specified account. This
  /// must match the <code>PrimaryEmail</code> from the
  /// <code>StartPrimaryEmailUpdate</code> API call.
  Future<AcceptPrimaryEmailUpdateResponse> acceptPrimaryEmailUpdate({
    required String accountId,
    required String otp,
    required String primaryEmail,
  }) async {
    final $payload = <String, dynamic>{
      'AccountId': accountId,
      'Otp': otp,
      'PrimaryEmail': primaryEmail,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/acceptPrimaryEmailUpdate',
      exceptionFnMap: _exceptionFns,
    );
    return AcceptPrimaryEmailUpdateResponse.fromJson(response);
  }

  /// Retrieves the primary email address for the specified account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [TooManyRequestsException].
  /// May throw [ValidationException].
  ///
  /// Parameter [accountId] :
  /// Specifies the 12-digit account ID number of the Amazon Web Services
  /// account that you want to access or modify with this operation. To use this
  /// parameter, the caller must be an identity in the <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account">organization's
  /// management account</a> or a delegated administrator account. The specified
  /// account ID must be a member account in the same organization. The
  /// organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html">all
  /// features enabled</a>, and the organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html">trusted
  /// access</a> enabled for the Account Management service, and optionally a <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin">delegated
  /// admin</a> account assigned.
  ///
  /// This operation can only be called from the management account or the
  /// delegated administrator account of an organization for a member account.
  /// <note>
  /// The management account can't specify its own <code>AccountId</code>.
  /// </note>
  Future<GetPrimaryEmailResponse> getPrimaryEmail({
    required String accountId,
  }) async {
    final $payload = <String, dynamic>{
      'AccountId': accountId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/getPrimaryEmail',
      exceptionFnMap: _exceptionFns,
    );
    return GetPrimaryEmailResponse.fromJson(response);
  }

  /// Retrieves the status of the most recent primary email update for the
  /// specified account. For complete details about how to update the primary
  /// email address, see <a
  /// href="https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-root-user-email.html">Update
  /// the primary email address for your AWS account</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [TooManyRequestsException].
  /// May throw [ValidationException].
  ///
  /// Parameter [accountId] :
  /// Specifies the 12-digit account ID number of the Amazon Web Services
  /// account that you want to access or modify with this operation. To use this
  /// parameter, the caller must be an identity in the <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account">organization's
  /// management account</a> or a delegated administrator account. The specified
  /// account ID must be a member account in the same organization. The
  /// organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html">all
  /// features enabled</a>, and the organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html">trusted
  /// access</a> enabled for the Account Management service, and optionally a <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin">delegated
  /// admin</a> account assigned.
  ///
  /// This operation can only be called from the management account or the
  /// delegated administrator account of an organization for a member account.
  /// <note>
  /// The management account can't specify its own <code>AccountId</code>.
  /// </note>
  Future<GetPrimaryEmailUpdateStatusResponse> getPrimaryEmailUpdateStatus({
    String? accountId,
  }) async {
    final $payload = <String, dynamic>{
      if (accountId != null) 'AccountId': accountId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/getPrimaryEmailUpdateStatus',
      exceptionFnMap: _exceptionFns,
    );
    return GetPrimaryEmailUpdateStatusResponse.fromJson(response);
  }

  /// Starts the process to update the primary email address for the specified
  /// account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [TooManyRequestsException].
  /// May throw [ValidationException].
  ///
  /// Parameter [accountId] :
  /// Specifies the 12-digit account ID number of the Amazon Web Services
  /// account that you want to access or modify with this operation. To use this
  /// parameter, the caller must be an identity in the <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account">organization's
  /// management account</a> or a delegated administrator account. The specified
  /// account ID must be a member account in the same organization. The
  /// organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html">all
  /// features enabled</a>, and the organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html">trusted
  /// access</a> enabled for the Account Management service, and optionally a <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin">delegated
  /// admin</a> account assigned.
  ///
  /// This operation can only be called from the management account or the
  /// delegated administrator account of an organization for a member account.
  /// <note>
  /// The management account can't specify its own <code>AccountId</code>.
  /// </note>
  ///
  /// Parameter [primaryEmail] :
  /// The new primary email address (also known as the root user email address)
  /// to use in the specified account.
  Future<StartPrimaryEmailUpdateResponse> startPrimaryEmailUpdate({
    required String accountId,
    required String primaryEmail,
  }) async {
    final $payload = <String, dynamic>{
      'AccountId': accountId,
      'PrimaryEmail': primaryEmail,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/startPrimaryEmailUpdate',
      exceptionFnMap: _exceptionFns,
    );
    return StartPrimaryEmailUpdateResponse.fromJson(response);
  }

  /// Disables (opts-out) a particular Region for an account.
  /// <note>
  /// The act of disabling a Region will remove all IAM access to any resources
  /// that reside in that Region.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [TooManyRequestsException].
  /// May throw [ValidationException].
  ///
  /// Parameter [regionName] :
  /// Specifies the Region-code for a given Region name (for example,
  /// <code>af-south-1</code>). When you disable a Region, Amazon Web Services
  /// performs actions to deactivate that Region in your account, such as
  /// destroying IAM resources in the Region. This process takes a few minutes
  /// for most accounts, but this can take several hours. You cannot enable the
  /// Region until the disabling process is fully completed.
  ///
  /// Parameter [accountId] :
  /// Specifies the 12-digit account ID number of the Amazon Web Services
  /// account that you want to access or modify with this operation. If you
  /// don't specify this parameter, it defaults to the Amazon Web Services
  /// account of the identity used to call the operation. To use this parameter,
  /// the caller must be an identity in the <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account">organization's
  /// management account</a> or a delegated administrator account. The specified
  /// account ID must be a member account in the same organization. The
  /// organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html">all
  /// features enabled</a>, and the organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html">trusted
  /// access</a> enabled for the Account Management service, and optionally a <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin">delegated
  /// admin</a> account assigned.
  /// <note>
  /// The management account can't specify its own <code>AccountId</code>. It
  /// must call the operation in standalone context by not including the
  /// <code>AccountId</code> parameter.
  /// </note>
  /// To call this operation on an account that is not a member of an
  /// organization, don't specify this parameter. Instead, call the operation
  /// using an identity belonging to the account whose contacts you wish to
  /// retrieve or modify.
  Future<void> disableRegion({
    required String regionName,
    String? accountId,
  }) async {
    final $payload = <String, dynamic>{
      'RegionName': regionName,
      if (accountId != null) 'AccountId': accountId,
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/disableRegion',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Enables (opts-in) a particular Region for an account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [TooManyRequestsException].
  /// May throw [ValidationException].
  ///
  /// Parameter [regionName] :
  /// Specifies the Region-code for a given Region name (for example,
  /// <code>af-south-1</code>). When you enable a Region, Amazon Web Services
  /// performs actions to prepare your account in that Region, such as
  /// distributing your IAM resources to the Region. This process takes a few
  /// minutes for most accounts, but it can take several hours. You cannot use
  /// the Region until this process is complete. Furthermore, you cannot disable
  /// the Region until the enabling process is fully completed.
  ///
  /// Parameter [accountId] :
  /// Specifies the 12-digit account ID number of the Amazon Web Services
  /// account that you want to access or modify with this operation. If you
  /// don't specify this parameter, it defaults to the Amazon Web Services
  /// account of the identity used to call the operation. To use this parameter,
  /// the caller must be an identity in the <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account">organization's
  /// management account</a> or a delegated administrator account. The specified
  /// account ID must be a member account in the same organization. The
  /// organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html">all
  /// features enabled</a>, and the organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html">trusted
  /// access</a> enabled for the Account Management service, and optionally a <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin">delegated
  /// admin</a> account assigned.
  /// <note>
  /// The management account can't specify its own <code>AccountId</code>. It
  /// must call the operation in standalone context by not including the
  /// <code>AccountId</code> parameter.
  /// </note>
  /// To call this operation on an account that is not a member of an
  /// organization, don't specify this parameter. Instead, call the operation
  /// using an identity belonging to the account whose contacts you wish to
  /// retrieve or modify.
  Future<void> enableRegion({
    required String regionName,
    String? accountId,
  }) async {
    final $payload = <String, dynamic>{
      'RegionName': regionName,
      if (accountId != null) 'AccountId': accountId,
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/enableRegion',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Retrieves the opt-in status of a particular Region.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [TooManyRequestsException].
  /// May throw [ValidationException].
  ///
  /// Parameter [regionName] :
  /// Specifies the Region-code for a given Region name (for example,
  /// <code>af-south-1</code>). This function will return the status of whatever
  /// Region you pass into this parameter.
  ///
  /// Parameter [accountId] :
  /// Specifies the 12-digit account ID number of the Amazon Web Services
  /// account that you want to access or modify with this operation. If you
  /// don't specify this parameter, it defaults to the Amazon Web Services
  /// account of the identity used to call the operation. To use this parameter,
  /// the caller must be an identity in the <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account">organization's
  /// management account</a> or a delegated administrator account. The specified
  /// account ID must be a member account in the same organization. The
  /// organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html">all
  /// features enabled</a>, and the organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html">trusted
  /// access</a> enabled for the Account Management service, and optionally a <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin">delegated
  /// admin</a> account assigned.
  /// <note>
  /// The management account can't specify its own <code>AccountId</code>. It
  /// must call the operation in standalone context by not including the
  /// <code>AccountId</code> parameter.
  /// </note>
  /// To call this operation on an account that is not a member of an
  /// organization, don't specify this parameter. Instead, call the operation
  /// using an identity belonging to the account whose contacts you wish to
  /// retrieve or modify.
  Future<GetRegionOptStatusResponse> getRegionOptStatus({
    required String regionName,
    String? accountId,
  }) async {
    final $payload = <String, dynamic>{
      'RegionName': regionName,
      if (accountId != null) 'AccountId': accountId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/getRegionOptStatus',
      exceptionFnMap: _exceptionFns,
    );
    return GetRegionOptStatusResponse.fromJson(response);
  }

  /// Lists all the Regions for a given account and their respective opt-in
  /// statuses. Optionally, this list can be filtered by the
  /// <code>region-opt-status-contains</code> parameter.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [TooManyRequestsException].
  /// May throw [ValidationException].
  ///
  /// Parameter [accountId] :
  /// Specifies the 12-digit account ID number of the Amazon Web Services
  /// account that you want to access or modify with this operation. If you
  /// don't specify this parameter, it defaults to the Amazon Web Services
  /// account of the identity used to call the operation. To use this parameter,
  /// the caller must be an identity in the <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account">organization's
  /// management account</a> or a delegated administrator account. The specified
  /// account ID must be a member account in the same organization. The
  /// organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html">all
  /// features enabled</a>, and the organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html">trusted
  /// access</a> enabled for the Account Management service, and optionally a <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin">delegated
  /// admin</a> account assigned.
  /// <note>
  /// The management account can't specify its own <code>AccountId</code>. It
  /// must call the operation in standalone context by not including the
  /// <code>AccountId</code> parameter.
  /// </note>
  /// To call this operation on an account that is not a member of an
  /// organization, don't specify this parameter. Instead, call the operation
  /// using an identity belonging to the account whose contacts you wish to
  /// retrieve or modify.
  ///
  /// Parameter [maxResults] :
  /// The total number of items to return in the command’s output. If the total
  /// number of items available is more than the value specified, a
  /// <code>NextToken</code> is provided in the command’s output. To resume
  /// pagination, provide the <code>NextToken</code> value in the
  /// <code>starting-token</code> argument of a subsequent command. Do not use
  /// the <code>NextToken</code> response element directly outside of the Amazon
  /// Web Services CLI. For usage examples, see <a
  /// href="http://docs.aws.amazon.com/cli/latest/userguide/pagination.html">Pagination</a>
  /// in the <i>Amazon Web Services Command Line Interface User Guide</i>.
  ///
  /// Parameter [nextToken] :
  /// A token used to specify where to start paginating. This is the
  /// <code>NextToken</code> from a previously truncated response. For usage
  /// examples, see <a
  /// href="http://docs.aws.amazon.com/cli/latest/userguide/pagination.html">Pagination</a>
  /// in the <i>Amazon Web Services Command Line Interface User Guide</i>.
  ///
  /// Parameter [regionOptStatusContains] :
  /// A list of Region statuses (Enabling, Enabled, Disabling, Disabled,
  /// Enabled_by_default) to use to filter the list of Regions for a given
  /// account. For example, passing in a value of ENABLING will only return a
  /// list of Regions with a Region status of ENABLING.
  Future<ListRegionsResponse> listRegions({
    String? accountId,
    int? maxResults,
    String? nextToken,
    List<RegionOptStatus>? regionOptStatusContains,
  }) async {
    final $payload = <String, dynamic>{
      if (accountId != null) 'AccountId': accountId,
      if (maxResults != null) 'MaxResults': maxResults,
      if (nextToken != null) 'NextToken': nextToken,
      if (regionOptStatusContains != null)
        'RegionOptStatusContains':
            regionOptStatusContains.map((e) => e.value).toList(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/listRegions',
      exceptionFnMap: _exceptionFns,
    );
    return ListRegionsResponse.fromJson(response);
  }
}

/// @nodoc
class GetAccountInformationResponse {
  /// The date and time the account was created.
  final DateTime? accountCreatedDate;

  /// Specifies the 12-digit account ID number of the Amazon Web Services account
  /// that you want to access or modify with this operation. To use this
  /// parameter, the caller must be an identity in the <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account">organization's
  /// management account</a> or a delegated administrator account. The specified
  /// account ID must be a member account in the same organization. The
  /// organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html">all
  /// features enabled</a>, and the organization must have <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html">trusted
  /// access</a> enabled for the Account Management service, and optionally a <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin">delegated
  /// admin</a> account assigned.
  ///
  /// This operation can only be called from the management account or the
  /// delegated administrator account of an organization for a member account.
  /// <note>
  /// The management account can't specify its own <code>AccountId</code>.
  /// </note>
  final String? accountId;

  /// The name of the account.
  final String? accountName;

  /// The state of the account. Each account state represents a specific phase in
  /// the account lifecycle. Use this information to manage account access,
  /// automate workflows, or trigger actions based on account state changes.
  ///
  /// Valid values: <code>PENDING_ACTIVATION | ACTIVE | SUSPENDED | CLOSED</code>
  final AccountState? accountState;

  GetAccountInformationResponse({
    this.accountCreatedDate,
    this.accountId,
    this.accountName,
    this.accountState,
  });

  factory GetAccountInformationResponse.fromJson(Map<String, dynamic> json) {
    return GetAccountInformationResponse(
      accountCreatedDate: timeStampFromJson(json['AccountCreatedDate']),
      accountId: json['AccountId'] as String?,
      accountName: json['AccountName'] as String?,
      accountState:
          (json['AccountState'] as String?)?.let(AccountState.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final accountCreatedDate = this.accountCreatedDate;
    final accountId = this.accountId;
    final accountName = this.accountName;
    final accountState = this.accountState;
    return {
      if (accountCreatedDate != null)
        'AccountCreatedDate': iso8601ToJson(accountCreatedDate),
      if (accountId != null) 'AccountId': accountId,
      if (accountName != null) 'AccountName': accountName,
      if (accountState != null) 'AccountState': accountState.value,
    };
  }
}

/// @nodoc
class GetAlternateContactResponse {
  /// A structure that contains the details for the specified alternate contact.
  final AlternateContact? alternateContact;

  GetAlternateContactResponse({
    this.alternateContact,
  });

  factory GetAlternateContactResponse.fromJson(Map<String, dynamic> json) {
    return GetAlternateContactResponse(
      alternateContact: json['AlternateContact'] != null
          ? AlternateContact.fromJson(
              json['AlternateContact'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final alternateContact = this.alternateContact;
    return {
      if (alternateContact != null) 'AlternateContact': alternateContact,
    };
  }
}

/// @nodoc
class GetGovCloudAccountInformationResponse {
  /// The account state of the linked GovCloud account.
  final AwsAccountState accountState;

  /// The 12-digit account ID number of the linked GovCloud account.
  final String govCloudAccountId;

  GetGovCloudAccountInformationResponse({
    required this.accountState,
    required this.govCloudAccountId,
  });

  factory GetGovCloudAccountInformationResponse.fromJson(
      Map<String, dynamic> json) {
    return GetGovCloudAccountInformationResponse(
      accountState:
          AwsAccountState.fromString((json['AccountState'] as String?) ?? ''),
      govCloudAccountId: (json['GovCloudAccountId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final accountState = this.accountState;
    final govCloudAccountId = this.govCloudAccountId;
    return {
      'AccountState': accountState.value,
      'GovCloudAccountId': govCloudAccountId,
    };
  }
}

/// @nodoc
class GetContactInformationResponse {
  /// Contains the details of the primary contact information associated with an
  /// Amazon Web Services account.
  final ContactInformation? contactInformation;

  GetContactInformationResponse({
    this.contactInformation,
  });

  factory GetContactInformationResponse.fromJson(Map<String, dynamic> json) {
    return GetContactInformationResponse(
      contactInformation: json['ContactInformation'] != null
          ? ContactInformation.fromJson(
              json['ContactInformation'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final contactInformation = this.contactInformation;
    return {
      if (contactInformation != null) 'ContactInformation': contactInformation,
    };
  }
}

/// @nodoc
class AcceptPrimaryEmailUpdateResponse {
  /// Retrieves the status of the accepted primary email update request.
  final PrimaryEmailUpdateStatus? status;

  AcceptPrimaryEmailUpdateResponse({
    this.status,
  });

  factory AcceptPrimaryEmailUpdateResponse.fromJson(Map<String, dynamic> json) {
    return AcceptPrimaryEmailUpdateResponse(
      status:
          (json['Status'] as String?)?.let(PrimaryEmailUpdateStatus.fromString),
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
class GetPrimaryEmailResponse {
  /// Retrieves the primary email address associated with the specified account.
  final String? primaryEmail;

  GetPrimaryEmailResponse({
    this.primaryEmail,
  });

  factory GetPrimaryEmailResponse.fromJson(Map<String, dynamic> json) {
    return GetPrimaryEmailResponse(
      primaryEmail: json['PrimaryEmail'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final primaryEmail = this.primaryEmail;
    return {
      if (primaryEmail != null) 'PrimaryEmail': primaryEmail,
    };
  }
}

/// @nodoc
class GetPrimaryEmailUpdateStatusResponse {
  /// The status of the most recent primary email update request.
  final PrimaryEmailUpdateStatus status;

  /// The date and time that the most recent primary email update status was last
  /// changed.
  final DateTime? updatedAt;

  GetPrimaryEmailUpdateStatusResponse({
    required this.status,
    this.updatedAt,
  });

  factory GetPrimaryEmailUpdateStatusResponse.fromJson(
      Map<String, dynamic> json) {
    return GetPrimaryEmailUpdateStatusResponse(
      status: PrimaryEmailUpdateStatus.fromString(
          (json['Status'] as String?) ?? ''),
      updatedAt: timeStampFromJson(json['UpdatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    final updatedAt = this.updatedAt;
    return {
      'Status': status.value,
      if (updatedAt != null) 'UpdatedAt': unixTimestampToJson(updatedAt),
    };
  }
}

/// @nodoc
class StartPrimaryEmailUpdateResponse {
  /// The status of the primary email update request.
  final PrimaryEmailUpdateStatus? status;

  StartPrimaryEmailUpdateResponse({
    this.status,
  });

  factory StartPrimaryEmailUpdateResponse.fromJson(Map<String, dynamic> json) {
    return StartPrimaryEmailUpdateResponse(
      status:
          (json['Status'] as String?)?.let(PrimaryEmailUpdateStatus.fromString),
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
class GetRegionOptStatusResponse {
  /// The Region code that was passed in.
  final String? regionName;

  /// One of the potential statuses a Region can undergo (Enabled, Enabling,
  /// Disabled, Disabling, Enabled_By_Default).
  final RegionOptStatus? regionOptStatus;

  GetRegionOptStatusResponse({
    this.regionName,
    this.regionOptStatus,
  });

  factory GetRegionOptStatusResponse.fromJson(Map<String, dynamic> json) {
    return GetRegionOptStatusResponse(
      regionName: json['RegionName'] as String?,
      regionOptStatus:
          (json['RegionOptStatus'] as String?)?.let(RegionOptStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final regionName = this.regionName;
    final regionOptStatus = this.regionOptStatus;
    return {
      if (regionName != null) 'RegionName': regionName,
      if (regionOptStatus != null) 'RegionOptStatus': regionOptStatus.value,
    };
  }
}

/// @nodoc
class ListRegionsResponse {
  /// If there is more data to be returned, this will be populated. It should be
  /// passed into the <code>next-token</code> request parameter of
  /// <code>list-regions</code>.
  final String? nextToken;

  /// This is a list of Regions for a given account, or if the filtered parameter
  /// was used, a list of Regions that match the filter criteria set in the
  /// <code>filter</code> parameter.
  final List<Region>? regions;

  ListRegionsResponse({
    this.nextToken,
    this.regions,
  });

  factory ListRegionsResponse.fromJson(Map<String, dynamic> json) {
    return ListRegionsResponse(
      nextToken: json['NextToken'] as String?,
      regions: (json['Regions'] as List?)
          ?.nonNulls
          .map((e) => Region.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final regions = this.regions;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (regions != null) 'Regions': regions,
    };
  }
}

/// This is a structure that expresses the Region for a given account,
/// consisting of a name and opt-in status.
///
/// @nodoc
class Region {
  /// The Region code of a given Region (for example, <code>us-east-1</code>).
  final String? regionName;

  /// One of potential statuses a Region can undergo (Enabled, Enabling, Disabled,
  /// Disabling, Enabled_By_Default).
  final RegionOptStatus? regionOptStatus;

  Region({
    this.regionName,
    this.regionOptStatus,
  });

  factory Region.fromJson(Map<String, dynamic> json) {
    return Region(
      regionName: json['RegionName'] as String?,
      regionOptStatus:
          (json['RegionOptStatus'] as String?)?.let(RegionOptStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final regionName = this.regionName;
    final regionOptStatus = this.regionOptStatus;
    return {
      if (regionName != null) 'RegionName': regionName,
      if (regionOptStatus != null) 'RegionOptStatus': regionOptStatus.value,
    };
  }
}

/// @nodoc
class RegionOptStatus {
  static const enabled = RegionOptStatus._('ENABLED');
  static const enabling = RegionOptStatus._('ENABLING');
  static const disabling = RegionOptStatus._('DISABLING');
  static const disabled = RegionOptStatus._('DISABLED');
  static const enabledByDefault = RegionOptStatus._('ENABLED_BY_DEFAULT');

  final String value;

  const RegionOptStatus._(this.value);

  static const values = [
    enabled,
    enabling,
    disabling,
    disabled,
    enabledByDefault
  ];

  static RegionOptStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => RegionOptStatus._(value));

  @override
  bool operator ==(other) => other is RegionOptStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class PrimaryEmailUpdateStatus {
  static const pending = PrimaryEmailUpdateStatus._('PENDING');
  static const accepted = PrimaryEmailUpdateStatus._('ACCEPTED');
  static const completed = PrimaryEmailUpdateStatus._('COMPLETED');
  static const failed = PrimaryEmailUpdateStatus._('FAILED');

  final String value;

  const PrimaryEmailUpdateStatus._(this.value);

  static const values = [pending, accepted, completed, failed];

  static PrimaryEmailUpdateStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PrimaryEmailUpdateStatus._(value));

  @override
  bool operator ==(other) =>
      other is PrimaryEmailUpdateStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains the details of the primary contact information associated with an
/// Amazon Web Services account.
///
/// @nodoc
class ContactInformation {
  /// The first line of the primary contact address.
  final String addressLine1;

  /// The city of the primary contact address.
  final String city;

  /// The ISO-3166 two-letter country code for the primary contact address.
  final String countryCode;

  /// The full name of the primary contact address.
  final String fullName;

  /// The phone number of the primary contact information. The number will be
  /// validated and, in some countries, checked for activation.
  final String phoneNumber;

  /// The postal code of the primary contact address.
  final String postalCode;

  /// The second line of the primary contact address, if any.
  final String? addressLine2;

  /// The third line of the primary contact address, if any.
  final String? addressLine3;

  /// The name of the company associated with the primary contact information, if
  /// any.
  final String? companyName;

  /// The district or county of the primary contact address, if any.
  final String? districtOrCounty;

  /// The state or region of the primary contact address. If the mailing address
  /// is within the United States (US), the value in this field can be either a
  /// two character state code (for example, <code>NJ</code>) or the full state
  /// name (for example, <code>New Jersey</code>). This field is required in the
  /// following countries: <code>US</code>, <code>CA</code>, <code>GB</code>,
  /// <code>DE</code>, <code>JP</code>, <code>IN</code>, and <code>BR</code>.
  final String? stateOrRegion;

  /// The URL of the website associated with the primary contact information, if
  /// any.
  final String? websiteUrl;

  ContactInformation({
    required this.addressLine1,
    required this.city,
    required this.countryCode,
    required this.fullName,
    required this.phoneNumber,
    required this.postalCode,
    this.addressLine2,
    this.addressLine3,
    this.companyName,
    this.districtOrCounty,
    this.stateOrRegion,
    this.websiteUrl,
  });

  factory ContactInformation.fromJson(Map<String, dynamic> json) {
    return ContactInformation(
      addressLine1: (json['AddressLine1'] as String?) ?? '',
      city: (json['City'] as String?) ?? '',
      countryCode: (json['CountryCode'] as String?) ?? '',
      fullName: (json['FullName'] as String?) ?? '',
      phoneNumber: (json['PhoneNumber'] as String?) ?? '',
      postalCode: (json['PostalCode'] as String?) ?? '',
      addressLine2: json['AddressLine2'] as String?,
      addressLine3: json['AddressLine3'] as String?,
      companyName: json['CompanyName'] as String?,
      districtOrCounty: json['DistrictOrCounty'] as String?,
      stateOrRegion: json['StateOrRegion'] as String?,
      websiteUrl: json['WebsiteUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final addressLine1 = this.addressLine1;
    final city = this.city;
    final countryCode = this.countryCode;
    final fullName = this.fullName;
    final phoneNumber = this.phoneNumber;
    final postalCode = this.postalCode;
    final addressLine2 = this.addressLine2;
    final addressLine3 = this.addressLine3;
    final companyName = this.companyName;
    final districtOrCounty = this.districtOrCounty;
    final stateOrRegion = this.stateOrRegion;
    final websiteUrl = this.websiteUrl;
    return {
      'AddressLine1': addressLine1,
      'City': city,
      'CountryCode': countryCode,
      'FullName': fullName,
      'PhoneNumber': phoneNumber,
      'PostalCode': postalCode,
      if (addressLine2 != null) 'AddressLine2': addressLine2,
      if (addressLine3 != null) 'AddressLine3': addressLine3,
      if (companyName != null) 'CompanyName': companyName,
      if (districtOrCounty != null) 'DistrictOrCounty': districtOrCounty,
      if (stateOrRegion != null) 'StateOrRegion': stateOrRegion,
      if (websiteUrl != null) 'WebsiteUrl': websiteUrl,
    };
  }
}

/// @nodoc
class AwsAccountState {
  static const pendingActivation = AwsAccountState._('PENDING_ACTIVATION');
  static const active = AwsAccountState._('ACTIVE');
  static const suspended = AwsAccountState._('SUSPENDED');
  static const closed = AwsAccountState._('CLOSED');

  final String value;

  const AwsAccountState._(this.value);

  static const values = [pendingActivation, active, suspended, closed];

  static AwsAccountState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AwsAccountState._(value));

  @override
  bool operator ==(other) => other is AwsAccountState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AlternateContactType {
  static const billing = AlternateContactType._('BILLING');
  static const operations = AlternateContactType._('OPERATIONS');
  static const security = AlternateContactType._('SECURITY');

  final String value;

  const AlternateContactType._(this.value);

  static const values = [billing, operations, security];

  static AlternateContactType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AlternateContactType._(value));

  @override
  bool operator ==(other) =>
      other is AlternateContactType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A structure that contains the details of an alternate contact associated
/// with an Amazon Web Services account
///
/// @nodoc
class AlternateContact {
  /// The type of alternate contact.
  final AlternateContactType? alternateContactType;

  /// The email address associated with this alternate contact.
  final String? emailAddress;

  /// The name associated with this alternate contact.
  final String? name;

  /// The phone number associated with this alternate contact.
  final String? phoneNumber;

  /// The title associated with this alternate contact.
  final String? title;

  AlternateContact({
    this.alternateContactType,
    this.emailAddress,
    this.name,
    this.phoneNumber,
    this.title,
  });

  factory AlternateContact.fromJson(Map<String, dynamic> json) {
    return AlternateContact(
      alternateContactType: (json['AlternateContactType'] as String?)
          ?.let(AlternateContactType.fromString),
      emailAddress: json['EmailAddress'] as String?,
      name: json['Name'] as String?,
      phoneNumber: json['PhoneNumber'] as String?,
      title: json['Title'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final alternateContactType = this.alternateContactType;
    final emailAddress = this.emailAddress;
    final name = this.name;
    final phoneNumber = this.phoneNumber;
    final title = this.title;
    return {
      if (alternateContactType != null)
        'AlternateContactType': alternateContactType.value,
      if (emailAddress != null) 'EmailAddress': emailAddress,
      if (name != null) 'Name': name,
      if (phoneNumber != null) 'PhoneNumber': phoneNumber,
      if (title != null) 'Title': title,
    };
  }
}

/// @nodoc
class AccountState {
  static const pendingActivation = AccountState._('PENDING_ACTIVATION');
  static const active = AccountState._('ACTIVE');
  static const suspended = AccountState._('SUSPENDED');
  static const closed = AccountState._('CLOSED');

  final String value;

  const AccountState._(this.value);

  static const values = [pendingActivation, active, suspended, closed];

  static AccountState fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => AccountState._(value));

  @override
  bool operator ==(other) => other is AccountState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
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
class ResourceUnavailableException extends _s.GenericAwsException {
  ResourceUnavailableException({String? type, String? message})
      : super(
            type: type, code: 'ResourceUnavailableException', message: message);
}

/// @nodoc
class TooManyRequestsException extends _s.GenericAwsException {
  TooManyRequestsException({String? type, String? message})
      : super(type: type, code: 'TooManyRequestsException', message: message);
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
  'ResourceUnavailableException': (type, message) =>
      ResourceUnavailableException(type: type, message: message),
  'TooManyRequestsException': (type, message) =>
      TooManyRequestsException(type: type, message: message),
  'ValidationException': (type, message) =>
      ValidationException(type: type, message: message),
};
