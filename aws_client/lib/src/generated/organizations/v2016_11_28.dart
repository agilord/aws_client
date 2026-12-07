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

import 'v2016_11_28.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// Organizations is a web service that enables you to consolidate your multiple
/// Amazon Web Services accounts into an <i>organization</i> and centrally
/// manage your accounts and their resources.
///
/// This guide provides descriptions of the Organizations API. For more
/// information about using this service, see the <a
/// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_introduction.html">Organizations
/// User Guide</a>.
///
/// <b>API version</b>
///
/// This version of the Organizations API Reference documents the Organizations
/// API version 2016-11-28.
/// <note>
/// As an alternative to using the API directly, you can use one of the Amazon
/// Web Services SDKs, which consist of libraries and sample code for various
/// programming languages and platforms (Java, Ruby, .NET, iOS, Android, and
/// more). The SDKs provide a convenient way to create programmatic access to
/// Organizations. For example, the SDKs take care of cryptographically signing
/// requests, managing errors, and retrying requests automatically. For more
/// information about the Amazon Web Services SDKs, including how to download
/// and install them, see <a href="http://aws.amazon.com/tools/">Tools for
/// Amazon Web Services</a>.
/// </note>
/// We recommend that you use the Amazon Web Services SDKs to make programmatic
/// API calls to Organizations. However, you also can use the Organizations
/// Query API to make direct calls to the Organizations web service. To learn
/// more about the Organizations Query API, see <a
/// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_query-requests.html">Calling
/// the API by making HTTP Query requests</a> in the <i>Organizations User
/// Guide</i>. Organizations supports GET and POST requests for all actions.
/// That is, the API doesn't require you to use GET for some actions and POST
/// for others. However, GET requests are subject to the limitation size of a
/// URL. Therefore, for operations that require larger sizes, use a POST
/// request.
///
/// <b>Signing requests</b>
///
/// When you send HTTP requests to Amazon Web Services, sign the requests so
/// that Amazon Web Services can identify who sent them. You sign requests with
/// your Amazon Web Services access key, which consists of an access key ID and
/// a secret access key. We strongly recommend that you don't create an access
/// key for your root account. Anyone who has the access key for your root
/// account has unrestricted access to all the resources in your account.
/// Instead, create an access key for an IAM user that has administrative
/// permissions. As another option, use Amazon Web Services Security Token
/// Service (Amazon Web Services STS) to generate temporary security
/// credentials, and use those credentials to sign requests.
///
/// To sign requests, we recommend that you use <a
/// href="https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html">Signature
/// Version 4</a>. If you have an existing application that uses Signature
/// Version 2, you don't have to update it to use Signature Version 4. However,
/// some operations now require Signature Version 4. The documentation for
/// operations that require version 4 indicate this requirement.
///
/// When you use the Command Line Interface (CLI) or one of the Amazon Web
/// Services SDKs to make requests to Amazon Web Services, these tools
/// automatically sign the requests for you with the access key that you specify
/// when you configure the tools.
///
/// In this release, each organization can have only one root.
///
/// <b>Support and feedback for Organizations</b>
///
/// We welcome your feedback. You can post your feedback and questions in the <a
/// href="https://forums.aws.amazon.com/forum.jspa?forumID=219">Organizations
/// support forum</a>. For more information about the Amazon Web Services
/// Support forums, see <a href="https://forums.aws.amazon.com/help.jspa">Forums
/// Help</a>.
///
/// <b>Endpoint to call When using the CLI or the Amazon Web Services SDK</b>
///
/// For the current release of Organizations, specify the <code>us-east-1</code>
/// region for all Amazon Web Services API and CLI calls made from the
/// commercial Amazon Web Services Regions outside of China. If calling from one
/// of the Amazon Web Services Regions in China, then specify
/// <code>cn-northwest-1</code>. You can do this in the CLI by using these
/// parameters and commands:
///
/// <ul>
/// <li>
/// Use the following parameter with each command to specify both the endpoint
/// and its region:
///
/// <code>--endpoint-url https://organizations.us-east-1.amazonaws.com</code>
/// <i>(from commercial Amazon Web Services Regions outside of China)</i>
///
/// or
///
/// <code>--endpoint-url
/// https://organizations.cn-northwest-1.amazonaws.com.cn</code> <i>(from Amazon
/// Web Services Regions in China)</i>
/// </li>
/// <li>
/// Use the default endpoint, but configure your default region with this
/// command:
///
/// <code>aws configure set default.region us-east-1</code> <i>(from commercial
/// Amazon Web Services Regions outside of China)</i>
///
/// or
///
/// <code>aws configure set default.region cn-northwest-1</code> <i>(from Amazon
/// Web Services Regions in China)</i>
/// </li>
/// <li>
/// Use the following parameter with each command to specify the endpoint:
///
/// <code>--region us-east-1</code> <i>(from commercial Amazon Web Services
/// Regions outside of China)</i>
///
/// or
///
/// <code>--region cn-northwest-1</code> <i>(from Amazon Web Services Regions in
/// China)</i>
/// </li>
/// </ul>
/// <b>How examples are presented</b>
///
/// The JSON returned by the Organizations service as response to your requests
/// arrives as a single long string without line breaks or formatting
/// whitespace. The examples in this guide include both line breaks and
/// whitespace to improve readability. When example input parameters also would
/// result in long strings that would extend beyond the screen, we insert line
/// breaks to enhance readability. Always submit the input as a single JSON text
/// string.
///
/// <b>Recording API Requests</b>
///
/// Organizations supports CloudTrail, a service that records Amazon Web
/// Services API calls for your Amazon Web Services account and delivers log
/// files to an Amazon S3 bucket. By using information collected by CloudTrail,
/// you can determine which requests the Organizations service received, who
/// made the request and when, and so on. For more about Organizations and its
/// support for CloudTrail, see <a
/// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_security_incident-response.html#orgs_cloudtrail-integration">Logging
/// Organizations API calls with CloudTrail</a> in the <i>Organizations User
/// Guide</i>. To learn more about CloudTrail, including how to turn it on and
/// find your log files, see the <a
/// href="https://docs.aws.amazon.com/awscloudtrail/latest/userguide/what_is_cloud_trail_top_level.html">CloudTrail
/// User Guide</a>.
class Organizations {
  final _s.JsonProtocol _protocol;
  factory Organizations({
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
      endpointPrefix: 'organizations',
    );
    return Organizations._(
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
  Organizations._({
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

  /// Accepts a handshake by sending an <code>ACCEPTED</code> response to the
  /// sender. You can view accepted handshakes in API responses for 30 days
  /// before they are deleted.
  ///
  /// <b>Only the management account can accept the following handshakes</b>:
  ///
  /// <ul>
  /// <li>
  /// Enable all features final confirmation (<code>APPROVE_ALL_FEATURES</code>)
  /// </li>
  /// <li>
  /// Billing transfer (<code>TRANSFER_RESPONSIBILITY</code>)
  /// </li>
  /// </ul>
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/manage-begin-all-features-standard-migration.html#manage-approve-all-features-invite">Enabling
  /// all features</a> and <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_transfer_billing-respond-invitation.html">Responding
  /// to a billing transfer invitation</a> in the <i>Organizations User
  /// Guide</i>.
  ///
  /// <b>Only a member account can accept the following handshakes</b>:
  ///
  /// <ul>
  /// <li>
  /// Invitation to join (<code>INVITE</code>)
  /// </li>
  /// <li>
  /// Approve all features request (<code>ENABLE_ALL_FEATURES</code>)
  /// </li>
  /// </ul>
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_accept-decline-invite.html">Responding
  /// to invitations</a> and <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/manage-begin-all-features-standard-migration.html#manage-approve-all-features-invite">Enabling
  /// all features</a> in the <i>Organizations User Guide</i>.
  ///
  /// When a handshake is accepted, Organizations logs membership events in
  /// CloudTrail, available only in the management account's event history. If
  /// the account was standalone and joined a new organization, an
  /// <code>AccountJoinedOrganization</code> event is logged with
  /// <code>joinedMethod:INVITED</code> and <code>joinedTime</code> fields. If
  /// the account departed one organization and joined another, both an
  /// <code>AccountDepartedOrganization</code> event with
  /// <code>departureMethod:LEFT</code> and <code>departureTime</code> and an
  /// <code>AccountJoinedOrganization</code> event with
  /// <code>joinedMethod:INVITED</code> and <code>joinedTime</code> are logged
  /// in their respective management accounts.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AccessDeniedForDependencyException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [HandshakeAlreadyInStateException].
  /// May throw [HandshakeConstraintViolationException].
  /// May throw [HandshakeNotFoundException].
  /// May throw [InvalidHandshakeTransitionException].
  /// May throw [InvalidInputException].
  /// May throw [MasterCannotLeaveOrganizationException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [handshakeId] :
  /// ID for the handshake that you want to accept.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for
  /// handshake ID string requires "h-" followed by from 8 to 32 lowercase
  /// letters or digits.
  Future<AcceptHandshakeResponse> acceptHandshake({
    required String handshakeId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.AcceptHandshake'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'HandshakeId': handshakeId,
      },
    );

    return AcceptHandshakeResponse.fromJson(jsonResponse.body);
  }

  /// Attaches a policy to a root, an organizational unit (OU), or an individual
  /// account. How the policy affects accounts depends on the type of policy.
  /// Refer to the <i>Organizations User Guide</i> for information about each
  /// policy type:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scp.html">SERVICE_CONTROL_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_rcps.html">RESOURCE_CONTROL_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_declarative.html">DECLARATIVE_POLICY_EC2</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_backup.html">BACKUP_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_tag-policies.html">TAG_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_chatbot.html">CHATBOT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_ai-opt-out.html">AISERVICES_OPT_OUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_security_hub.html">SECURITYHUB_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_upgrade_rollout.html">UPGRADE_ROLLOUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_inspector.html">INSPECTOR_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_bedrock.html">BEDROCK_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_s3.html">S3_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_network_security_director.html">NETWORK_SECURITY_DIRECTOR_POLICY</a>
  /// </li>
  /// </ul>
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [DuplicatePolicyAttachmentException].
  /// May throw [InvalidInputException].
  /// May throw [PolicyChangesInProgressException].
  /// May throw [PolicyNotFoundException].
  /// May throw [PolicyTypeNotEnabledException].
  /// May throw [ServiceException].
  /// May throw [TargetNotFoundException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [policyId] :
  /// ID for the policy that you want to attach to the target. You can get the
  /// ID for the policy by calling the <a>ListPolicies</a> operation.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a
  /// policy ID string requires "p-" followed by from 8 to 128 lowercase or
  /// uppercase letters, digits, or the underscore character (_).
  ///
  /// Parameter [targetId] :
  /// ID for the root, OU, or account that you want to attach the policy to. You
  /// can get the ID by calling the <a>ListRoots</a>,
  /// <a>ListOrganizationalUnitsForParent</a>, or <a>ListAccounts</a>
  /// operations.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a
  /// target ID string requires one of the following:
  ///
  /// <ul>
  /// <li>
  /// <b>Root</b> - A string that begins with "r-" followed by from 4 to 32
  /// lowercase letters or digits.
  /// </li>
  /// <li>
  /// <b>Account</b> - A string that consists of exactly 12 digits.
  /// </li>
  /// <li>
  /// <b>Organizational unit (OU)</b> - A string that begins with "ou-" followed
  /// by from 4 to 32 lowercase letters or digits (the ID of the root that the
  /// OU is in). This string is followed by a second "-" dash and from 8 to 32
  /// additional lowercase letters or digits.
  /// </li>
  /// </ul>
  Future<void> attachPolicy({
    required String policyId,
    required String targetId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.AttachPolicy'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'PolicyId': policyId,
        'TargetId': targetId,
      },
    );
  }

  /// Cancels a <a>Handshake</a>.
  ///
  /// Only the account that sent a handshake can call this operation. The
  /// recipient of the handshake can't cancel it, but can use
  /// <a>DeclineHandshake</a> to decline. After a handshake is canceled, the
  /// recipient can no longer respond to the handshake.
  ///
  /// You can view canceled handshakes in API responses for 30 days before they
  /// are deleted.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConcurrentModificationException].
  /// May throw [HandshakeAlreadyInStateException].
  /// May throw [HandshakeNotFoundException].
  /// May throw [InvalidHandshakeTransitionException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [handshakeId] :
  /// ID for the handshake that you want to cancel. You can get the ID from the
  /// <a>ListHandshakesForOrganization</a> operation.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for
  /// handshake ID string requires "h-" followed by from 8 to 32 lowercase
  /// letters or digits.
  Future<CancelHandshakeResponse> cancelHandshake({
    required String handshakeId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.CancelHandshake'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'HandshakeId': handshakeId,
      },
    );

    return CancelHandshakeResponse.fromJson(jsonResponse.body);
  }

  /// Closes an Amazon Web Services member account within an organization. You
  /// can close an account when <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html">all
  /// features are enabled </a>. You can't close the management account with
  /// this API. This is an asynchronous request that Amazon Web Services
  /// performs in the background. Because <code>CloseAccount</code> operates
  /// asynchronously, it can return a successful completion message even though
  /// account closure might still be in progress. You need to wait a few minutes
  /// before the account is fully closed. To check the status of the request, do
  /// one of the following:
  ///
  /// <ul>
  /// <li>
  /// Use the <code>AccountId</code> that you sent in the
  /// <code>CloseAccount</code> request to provide as a parameter to the
  /// <a>DescribeAccount</a> operation.
  ///
  /// While the close account request is in progress, Account status will
  /// indicate PENDING_CLOSURE. When the close account request completes, the
  /// status will change to SUSPENDED.
  /// </li>
  /// <li>
  /// Check the CloudTrail log for the <code>CloseAccountResult</code> event
  /// that gets published after the account closes successfully. For information
  /// on using CloudTrail with Organizations, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_security_incident-response.html#orgs_cloudtrail-integration">Logging
  /// and monitoring in Organizations</a> in the <i>Organizations User
  /// Guide</i>.
  /// </li>
  /// </ul> <note>
  /// <ul>
  /// <li>
  /// Resources remaining within the account after closing will be automatically
  /// deleted after 90 days. During this 90-day period, the resources won't be
  /// available unless you contact Amazon Web Services Support to reopen the
  /// account. After 90 days, you can't reopen an account. You might still
  /// receive a <a
  /// href="https://repost.aws/knowledge-center/closed-account-bill">bill after
  /// account closure</a>.
  /// </li>
  /// <li>
  /// Within a rolling 30 day period you can close the higher of either 250 or
  /// 20% of the member accounts in your organization, up to a maximum of 1,000.
  /// This quota is not bound by a calendar month, but starts when you close an
  /// account. After you reach this limit, you can't close additional accounts.
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_close.html">Closing
  /// a member account in your organization</a> and <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_reference_limits.html">Quotas
  /// for Organizations</a> in the <i>Organizations User Guide</i>.
  /// </li>
  /// <li>
  /// To reinstate a closed account, contact Amazon Web Services Support within
  /// the 90-day grace period while the account is in SUSPENDED status.
  /// </li>
  /// <li>
  /// If the Amazon Web Services account you attempt to close is linked to an
  /// Amazon Web Services GovCloud (US) account, the <code>CloseAccount</code>
  /// request will close both accounts. To learn important pre-closure details,
  /// see <a
  /// href="https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/Closing-govcloud-account.html">
  /// Closing an Amazon Web Services GovCloud (US) account</a> in the <i> Amazon
  /// Web Services GovCloud User Guide</i>.
  /// </li>
  /// </ul> </note>
  /// After the permanent termination of the account after the 90-day waiting
  /// period, Organizations logs a membership event in CloudTrail. The event is
  /// an <code>AccountDepartedOrganization</code> event with
  /// <code>departureMethod:CLEANED</code> and <code>departureTime</code>. This
  /// event is available only in the management account's event history.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AccountAlreadyClosedException].
  /// May throw [AccountNotFoundException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConflictException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [accountId] :
  /// Retrieves the Amazon Web Services account Id for the current
  /// <code>CloseAccount</code> API request.
  Future<void> closeAccount({
    required String accountId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.CloseAccount'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AccountId': accountId,
      },
    );
  }

  /// Creates an Amazon Web Services account that is automatically a member of
  /// the organization whose credentials made the request. This is an
  /// asynchronous request that Amazon Web Services performs in the background.
  /// Because <code>CreateAccount</code> operates asynchronously, it can return
  /// a successful completion message even though account initialization might
  /// still be in progress. You might need to wait a few minutes before you can
  /// successfully access the account. To check the status of the request, do
  /// one of the following:
  ///
  /// <ul>
  /// <li>
  /// Use the <code>Id</code> value of the <code>CreateAccountStatus</code>
  /// response element from this operation to provide as a parameter to the
  /// <a>DescribeCreateAccountStatus</a> operation.
  /// </li>
  /// <li>
  /// Check the CloudTrail log for the <code>CreateAccountResult</code> event.
  /// For information on using CloudTrail with Organizations, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_security_incident-response.html#orgs_cloudtrail-integration">Logging
  /// and monitoring in Organizations</a> in the <i>Organizations User
  /// Guide</i>.
  /// </li>
  /// </ul>
  /// Additionally, the <code>AccountJoinedOrganization</code> event is logged
  /// in CloudTrail and is available only in the management account's event
  /// history. This event includes <code>joinedMethod:Created</code> and
  /// <code>joinedTime</code> fields to provide context on how and when the
  /// account joined the organization.
  ///
  /// The user who calls the API to create an account must have the
  /// <code>organizations:CreateAccount</code> permission. If you enabled all
  /// features in the organization, Organizations creates the required
  /// service-linked role named <code>AWSServiceRoleForOrganizations</code>. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html#orgs_integrate_services-using_slrs">Organizations
  /// and service-linked roles</a> in the <i>Organizations User Guide</i>.
  ///
  /// If the request includes tags, then the requester must have the
  /// <code>organizations:TagResource</code> permission.
  ///
  /// Organizations preconfigures the new member account with a role (named
  /// <code>OrganizationAccountAccessRole</code> by default) that grants users
  /// in the management account administrator permissions in the new member
  /// account. Principals in the management account can assume the role.
  /// Organizations clones the company name and address information for the new
  /// account from the organization's management account.
  ///
  /// You can only call this operation from the management account.
  ///
  /// For more information about creating accounts, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_create.html">Creating
  /// a member account in your organization</a> in the <i>Organizations User
  /// Guide</i>.
  /// <important>
  /// <ul>
  /// <li>
  /// When you create an account in an organization using the Organizations
  /// console, API, or CLI commands, the information required for the account to
  /// operate as a standalone account, such as a payment method is <i>not</i>
  /// automatically collected. If you must remove an account from your
  /// organization later, you can do so only after you provide the missing
  /// information. For more information, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_account-before-remove.html">Considerations
  /// before removing an account from an organization</a> in the
  /// <i>Organizations User Guide</i>.
  /// </li>
  /// <li>
  /// If you get an exception that indicates that you exceeded your account
  /// limits for the organization, contact <a
  /// href="https://console.aws.amazon.com/support/home#/">Amazon Web Services
  /// Support</a>.
  /// </li>
  /// <li>
  /// If you get an exception that indicates that the operation failed because
  /// your organization is still initializing, wait one hour and then try again.
  /// If the error persists, contact <a
  /// href="https://console.aws.amazon.com/support/home#/">Amazon Web Services
  /// Support</a>.
  /// </li>
  /// <li>
  /// It isn't recommended to use <code>CreateAccount</code> to create multiple
  /// temporary accounts, and using the <code>CreateAccount</code> API to close
  /// accounts is subject to a 30-day usage quota. For information on the
  /// requirements and process for closing an account, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_close.html">Closing
  /// a member account in your organization</a> in the <i>Organizations User
  /// Guide</i>.
  /// </li>
  /// </ul> </important> <note>
  /// When you create a member account with this operation, you can choose
  /// whether to create the account with the <b>IAM User and Role Access to
  /// Billing Information</b> switch enabled. If you enable it, IAM users and
  /// roles that have appropriate permissions can view billing information for
  /// the account. If you disable it, only the account root user can access
  /// billing information. For information about how to disable this switch for
  /// an account, see <a
  /// href="https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/control-access-billing.html#grantaccess">Granting
  /// access to your billing information and tools</a>.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [FinalizingOrganizationException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [accountName] :
  /// The friendly name of the member account.
  ///
  /// Parameter [email] :
  /// The email address of the owner to assign to the new member account. This
  /// email address must not already be associated with another Amazon Web
  /// Services account. You must use a valid email address to complete account
  /// creation.
  ///
  /// The rules for a valid email address:
  ///
  /// <ul>
  /// <li>
  /// The address must be a minimum of 6 and a maximum of 64 characters long.
  /// </li>
  /// <li>
  /// All characters must be 7-bit ASCII characters.
  /// </li>
  /// <li>
  /// There must be one and only one @ symbol, which separates the local name
  /// from the domain name.
  /// </li>
  /// <li>
  /// The local name can't contain any of the following characters:
  ///
  /// whitespace, " ' ( ) < > \[ \] : ; , \ | % &
  /// </li>
  /// <li>
  /// The local name can't begin with a dot (.)
  /// </li>
  /// <li>
  /// The domain name can consist of only the characters
  /// \[a-z\],\[A-Z\],\[0-9\], hyphen (-), or dot (.)
  /// </li>
  /// <li>
  /// The domain name can't begin or end with a hyphen (-) or dot (.)
  /// </li>
  /// <li>
  /// The domain name must contain at least one dot
  /// </li>
  /// </ul>
  /// You can't access the root user of the account or remove an account that
  /// was created with an invalid email address.
  ///
  /// Parameter [iamUserAccessToBilling] :
  /// If set to <code>ALLOW</code>, the new account enables IAM users to access
  /// account billing information <i>if</i> they have the required permissions.
  /// If set to <code>DENY</code>, only the root user of the new account can
  /// access account billing information. For more information, see <a
  /// href="https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/grantaccess.html#ControllingAccessWebsite-Activate">About
  /// IAM access to the Billing and Cost Management console</a> in the <i>Amazon
  /// Web Services Billing and Cost Management User Guide</i>.
  ///
  /// If you don't specify this parameter, the value defaults to
  /// <code>ALLOW</code>, and IAM users and roles with the required permissions
  /// can access billing information for the new account.
  ///
  /// Parameter [roleName] :
  /// The name of an IAM role that Organizations automatically preconfigures in
  /// the new member account. This role trusts the management account, allowing
  /// users in the management account to assume the role, as permitted by the
  /// management account administrator. The role has administrator permissions
  /// in the new member account.
  ///
  /// If you don't specify this parameter, the role name defaults to
  /// <code>OrganizationAccountAccessRole</code>.
  ///
  /// For more information about how to use this role to access the member
  /// account, see the following links:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_access.html#orgs_manage_accounts_create-cross-account-role">Creating
  /// the OrganizationAccountAccessRole in an invited member account</a> in the
  /// <i>Organizations User Guide</i>
  /// </li>
  /// <li>
  /// Steps 2 and 3 in <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/tutorial_cross-account-with-roles.html">IAM
  /// Tutorial: Delegate access across Amazon Web Services accounts using IAM
  /// roles</a> in the <i>IAM User Guide</i>
  /// </li>
  /// </ul>
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> that is
  /// used to validate this parameter. The pattern can include uppercase
  /// letters, lowercase letters, digits with no spaces, and any of the
  /// following characters: =,.@-
  ///
  /// Parameter [tags] :
  /// A list of tags that you want to attach to the newly created account. For
  /// each tag in the list, you must specify both a tag key and a value. You can
  /// set the value to an empty string, but you can't set it to
  /// <code>null</code>. For more information about tagging, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_tagging.html">Tagging
  /// Organizations resources</a> in the Organizations User Guide.
  /// <note>
  /// If any one of the tags is not valid or if you exceed the maximum allowed
  /// number of tags for an account, then the entire request fails and the
  /// account is not created.
  /// </note>
  Future<CreateAccountResponse> createAccount({
    required String accountName,
    required String email,
    IAMUserAccessToBilling? iamUserAccessToBilling,
    String? roleName,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.CreateAccount'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AccountName': accountName,
        'Email': email,
        if (iamUserAccessToBilling != null)
          'IamUserAccessToBilling': iamUserAccessToBilling.value,
        if (roleName != null) 'RoleName': roleName,
        if (tags != null) 'Tags': tags,
      },
    );

    return CreateAccountResponse.fromJson(jsonResponse.body);
  }

  /// This action is available if all of the following are true:
  ///
  /// <ul>
  /// <li>
  /// You're authorized to create accounts in the Amazon Web Services GovCloud
  /// (US) Region. For more information on the Amazon Web Services GovCloud (US)
  /// Region, see the <a
  /// href="https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/welcome.html">
  /// <i>Amazon Web Services GovCloud User Guide</i>.</a>
  /// </li>
  /// <li>
  /// You already have an account in the Amazon Web Services GovCloud (US)
  /// Region that is paired with a management account of an organization in the
  /// commercial Region.
  /// </li>
  /// <li>
  /// You call this action from the management account of your organization in
  /// the commercial Region.
  /// </li>
  /// <li>
  /// You have the <code>organizations:CreateGovCloudAccount</code> permission.
  /// </li>
  /// </ul>
  /// Organizations automatically creates the required service-linked role named
  /// <code>AWSServiceRoleForOrganizations</code>. For more information, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html#orgs_integrate_services-using_slrs">Organizations
  /// and service-linked roles</a> in the <i>Organizations User Guide</i>.
  ///
  /// Amazon Web Services automatically enables CloudTrail for Amazon Web
  /// Services GovCloud (US) accounts, but you should also do the following:
  ///
  /// <ul>
  /// <li>
  /// Verify that CloudTrail is enabled to store logs.
  /// </li>
  /// <li>
  /// Create an Amazon S3 bucket for CloudTrail log storage.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/verifying-cloudtrail.html">Verifying
  /// CloudTrail Is Enabled</a> in the <i>Amazon Web Services GovCloud User
  /// Guide</i>.
  /// </li>
  /// </ul>
  /// If the request includes tags, then the requester must have the
  /// <code>organizations:TagResource</code> permission. The tags are attached
  /// to the commercial account associated with the GovCloud account, rather
  /// than the GovCloud account itself. To add tags to the GovCloud account,
  /// call the <a>TagResource</a> operation in the GovCloud Region after the new
  /// GovCloud account exists.
  ///
  /// You call this action from the management account of your organization in
  /// the commercial Region to create a standalone Amazon Web Services account
  /// in the Amazon Web Services GovCloud (US) Region. After the account is
  /// created, the management account of an organization in the Amazon Web
  /// Services GovCloud (US) Region can invite it to that organization. For more
  /// information on inviting standalone accounts in the Amazon Web Services
  /// GovCloud (US) to join an organization, see <a
  /// href="https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/govcloud-organizations.html">Organizations</a>
  /// in the <i>Amazon Web Services GovCloud User Guide</i>.
  ///
  /// Calling <code>CreateGovCloudAccount</code> is an asynchronous request that
  /// Amazon Web Services performs in the background. Because
  /// <code>CreateGovCloudAccount</code> operates asynchronously, it can return
  /// a successful completion message even though account initialization might
  /// still be in progress. You might need to wait a few minutes before you can
  /// successfully access the account. To check the status of the request, do
  /// one of the following:
  ///
  /// <ul>
  /// <li>
  /// Use the <code>OperationId</code> response element from this operation to
  /// provide as a parameter to the <a>DescribeCreateAccountStatus</a>
  /// operation.
  /// </li>
  /// <li>
  /// Check the CloudTrail log for the <code>CreateAccountResult</code> event.
  /// For information on using CloudTrail with Organizations, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_security_incident-response.html">Logging
  /// and monitoring in Organizations</a> in the <i>Organizations User
  /// Guide</i>.
  /// </li>
  /// </ul>
  /// Additionally, the <code>AccountJoinedOrganization</code> event is logged
  /// in CloudTrail and is available only in the management account's event
  /// history only for the linked commercial account. This event includes
  /// <code>joinedMethod:Created</code> and <code>joinedTime</code> fields to
  /// provide context on how and when the account joined the organization.
  ///
  ///
  ///
  /// When you call the <code>CreateGovCloudAccount</code> action, you create
  /// two accounts: a standalone account in the Amazon Web Services GovCloud
  /// (US) Region and an associated account in the commercial Region for billing
  /// and support purposes. The account in the commercial Region is
  /// automatically a member of the organization whose credentials made the
  /// request. Both accounts are associated with the same email address.
  ///
  /// A role is created in the new account in the commercial Region that allows
  /// the management account in the organization in the commercial Region to
  /// assume it. An Amazon Web Services GovCloud (US) account is then created
  /// and associated with the commercial account that you just created. A role
  /// is also created in the new Amazon Web Services GovCloud (US) account that
  /// can be assumed by the Amazon Web Services GovCloud (US) account that is
  /// associated with the management account of the commercial organization. For
  /// more information and to view a diagram that explains how account access
  /// works, see <a
  /// href="https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/govcloud-organizations.html">Organizations</a>
  /// in the <i>Amazon Web Services GovCloud User Guide</i>.
  ///
  /// For more information about creating accounts, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_create.html">Creating
  /// a member account in your organization</a> in the <i>Organizations User
  /// Guide</i>.
  /// <important>
  /// <ul>
  /// <li>
  /// When you create an account in an organization using the Organizations
  /// console, API, or CLI commands, the information required for the account to
  /// operate as a standalone account is <i>not</i> automatically collected.
  /// This includes a payment method and signing the end user license agreement
  /// (EULA). If you must remove an account from your organization later, you
  /// can do so only after you provide the missing information. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_account-before-remove.html">Considerations
  /// before removing an account from an organization</a> in the
  /// <i>Organizations User Guide</i>.
  /// </li>
  /// <li>
  /// If you get an exception that indicates that you exceeded your account
  /// limits for the organization, contact <a
  /// href="https://console.aws.amazon.com/support/home#/">Amazon Web Services
  /// Support</a>.
  /// </li>
  /// <li>
  /// If you get an exception that indicates that the operation failed because
  /// your organization is still initializing, wait one hour and then try again.
  /// If the error persists, contact <a
  /// href="https://console.aws.amazon.com/support/home#/">Amazon Web Services
  /// Support</a>.
  /// </li>
  /// <li>
  /// Using <code>CreateGovCloudAccount</code> to create multiple temporary
  /// accounts isn't recommended. You can only close an account from the Amazon
  /// Web Services Billing and Cost Management console, and you must be signed
  /// in as the root user. For information on the requirements and process for
  /// closing an account, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_close.html">Closing
  /// a member account in your organization</a> in the <i>Organizations User
  /// Guide</i>.
  /// </li>
  /// </ul> </important> <note>
  /// When you create a member account with this operation, you can choose
  /// whether to create the account with the <b>IAM User and Role Access to
  /// Billing Information</b> switch enabled. If you enable it, IAM users and
  /// roles that have appropriate permissions can view billing information for
  /// the account. If you disable it, only the account root user can access
  /// billing information. For information about how to disable this switch for
  /// an account, see <a
  /// href="https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/grantaccess.html">Granting
  /// access to your billing information and tools</a>.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [FinalizingOrganizationException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [accountName] :
  /// The friendly name of the member account.
  ///
  /// The account name can consist of only the characters
  /// \[a-z\],\[A-Z\],\[0-9\], hyphen (-), or dot (.) You can't separate
  /// characters with a dash (–).
  ///
  /// Parameter [email] :
  /// Specifies the email address of the owner to assign to the new member
  /// account in the commercial Region. This email address must not already be
  /// associated with another Amazon Web Services account. You must use a valid
  /// email address to complete account creation.
  ///
  /// The rules for a valid email address:
  ///
  /// <ul>
  /// <li>
  /// The address must be a minimum of 6 and a maximum of 64 characters long.
  /// </li>
  /// <li>
  /// All characters must be 7-bit ASCII characters.
  /// </li>
  /// <li>
  /// There must be one and only one @ symbol, which separates the local name
  /// from the domain name.
  /// </li>
  /// <li>
  /// The local name can't contain any of the following characters:
  ///
  /// whitespace, " ' ( ) < > \[ \] : ; , \ | % &
  /// </li>
  /// <li>
  /// The local name can't begin with a dot (.)
  /// </li>
  /// <li>
  /// The domain name can consist of only the characters
  /// \[a-z\],\[A-Z\],\[0-9\], hyphen (-), or dot (.)
  /// </li>
  /// <li>
  /// The domain name can't begin or end with a hyphen (-) or dot (.)
  /// </li>
  /// <li>
  /// The domain name must contain at least one dot
  /// </li>
  /// </ul>
  /// You can't access the root user of the account or remove an account that
  /// was created with an invalid email address. Like all request parameters for
  /// <code>CreateGovCloudAccount</code>, the request for the email address for
  /// the Amazon Web Services GovCloud (US) account originates from the
  /// commercial Region, not from the Amazon Web Services GovCloud (US) Region.
  ///
  /// Parameter [iamUserAccessToBilling] :
  /// If set to <code>ALLOW</code>, the new linked account in the commercial
  /// Region enables IAM users to access account billing information <i>if</i>
  /// they have the required permissions. If set to <code>DENY</code>, only the
  /// root user of the new account can access account billing information. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/grantaccess.html#ControllingAccessWebsite-Activate">About
  /// IAM access to the Billing and Cost Management console</a> in the <i>Amazon
  /// Web Services Billing and Cost Management User Guide</i>.
  ///
  /// If you don't specify this parameter, the value defaults to
  /// <code>ALLOW</code>, and IAM users and roles with the required permissions
  /// can access billing information for the new account.
  ///
  /// Parameter [roleName] :
  /// (Optional)
  ///
  /// The name of an IAM role that Organizations automatically preconfigures in
  /// the new member accounts in both the Amazon Web Services GovCloud (US)
  /// Region and in the commercial Region. This role trusts the management
  /// account, allowing users in the management account to assume the role, as
  /// permitted by the management account administrator. The role has
  /// administrator permissions in the new member account.
  ///
  /// If you don't specify this parameter, the role name defaults to
  /// <code>OrganizationAccountAccessRole</code>.
  ///
  /// For more information about how to use this role to access the member
  /// account, see the following links:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_access.html#orgs_manage_accounts_create-cross-account-role">Creating
  /// the OrganizationAccountAccessRole in an invited member account</a> in the
  /// <i>Organizations User Guide</i>
  /// </li>
  /// <li>
  /// Steps 2 and 3 in <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/tutorial_cross-account-with-roles.html">IAM
  /// Tutorial: Delegate access across Amazon Web Services accounts using IAM
  /// roles</a> in the <i>IAM User Guide</i>
  /// </li>
  /// </ul>
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> that is
  /// used to validate this parameter. The pattern can include uppercase
  /// letters, lowercase letters, digits with no spaces, and any of the
  /// following characters: =,.@-
  ///
  /// Parameter [tags] :
  /// A list of tags that you want to attach to the newly created account. These
  /// tags are attached to the commercial account associated with the GovCloud
  /// account, and not to the GovCloud account itself. To add tags to the actual
  /// GovCloud account, call the <a>TagResource</a> operation in the GovCloud
  /// region after the new GovCloud account exists.
  ///
  /// For each tag in the list, you must specify both a tag key and a value. You
  /// can set the value to an empty string, but you can't set it to
  /// <code>null</code>. For more information about tagging, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_tagging.html">Tagging
  /// Organizations resources</a> in the Organizations User Guide.
  /// <note>
  /// If any one of the tags is not valid or if you exceed the maximum allowed
  /// number of tags for an account, then the entire request fails and the
  /// account is not created.
  /// </note>
  Future<CreateGovCloudAccountResponse> createGovCloudAccount({
    required String accountName,
    required String email,
    IAMUserAccessToBilling? iamUserAccessToBilling,
    String? roleName,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.CreateGovCloudAccount'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AccountName': accountName,
        'Email': email,
        if (iamUserAccessToBilling != null)
          'IamUserAccessToBilling': iamUserAccessToBilling.value,
        if (roleName != null) 'RoleName': roleName,
        if (tags != null) 'Tags': tags,
      },
    );

    return CreateGovCloudAccountResponse.fromJson(jsonResponse.body);
  }

  /// Creates an Amazon Web Services organization. The account whose user is
  /// calling the <code>CreateOrganization</code> operation automatically
  /// becomes the <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account">management
  /// account</a> of the new organization.
  ///
  /// This operation must be called using credentials from the account that is
  /// to become the new organization's management account. The principal must
  /// also have the relevant IAM permissions.
  ///
  /// By default (or if you set the <code>FeatureSet</code> parameter to
  /// <code>ALL</code>), the new organization is created with all features
  /// enabled and service control policies automatically enabled in the root. If
  /// you instead choose to create the organization supporting only the
  /// consolidated billing features by setting the <code>FeatureSet</code>
  /// parameter to <code>CONSOLIDATED_BILLING</code>, no policy types are
  /// enabled by default and you can't use organization policies.
  ///
  /// The <code>AccountJoinedOrganization</code> event is logged in CloudTrail
  /// and is available only in the management account's event history. This
  /// event includes <code>joinedMethod:INVITED</code> and
  /// <code>joinedTime</code> fields to provide context on how and when the
  /// account joined the organization.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AccessDeniedForDependencyException].
  /// May throw [AlreadyInOrganizationException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [featureSet] :
  /// Specifies the feature set supported by the new organization. Each feature
  /// set supports different levels of functionality.
  ///
  /// <ul>
  /// <li>
  /// <code>CONSOLIDATED_BILLING</code>: All member accounts have their bills
  /// consolidated to and paid by the management account. For more information,
  /// see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#feature-set-cb-only">Consolidated
  /// billing</a> in the <i>Organizations User Guide</i>.
  ///
  /// The consolidated billing feature subset isn't available for organizations
  /// in the Amazon Web Services GovCloud (US) Region.
  /// </li>
  /// <li>
  /// <code>ALL</code>: In addition to all the features supported by the
  /// consolidated billing feature set, the management account can also apply
  /// any policy type to any member account in the organization. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#feature-set-all">All
  /// features</a> in the <i>Organizations User Guide</i>.
  /// </li>
  /// </ul>
  Future<CreateOrganizationResponse> createOrganization({
    OrganizationFeatureSet? featureSet,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.CreateOrganization'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (featureSet != null) 'FeatureSet': featureSet.value,
      },
    );

    return CreateOrganizationResponse.fromJson(jsonResponse.body);
  }

  /// Creates an organizational unit (OU) within a root or parent OU. An OU is a
  /// container for accounts that enables you to organize your accounts to apply
  /// policies according to your business requirements. The number of levels
  /// deep that you can nest OUs is dependent upon the policy types enabled for
  /// that root. For service control policies, the limit is five.
  ///
  /// For more information about OUs, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_ous.html">Managing
  /// organizational units (OUs)</a> in the <i>Organizations User Guide</i>.
  ///
  /// If the request includes tags, then the requester must have the
  /// <code>organizations:TagResource</code> permission.
  ///
  /// You can only call this operation from the management account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [DuplicateOrganizationalUnitException].
  /// May throw [InvalidInputException].
  /// May throw [ParentNotFoundException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [name] :
  /// The friendly name to assign to the new OU.
  ///
  /// Parameter [parentId] :
  /// ID for the parent root or OU that you want to create the new OU in.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a
  /// parent ID string requires one of the following:
  ///
  /// <ul>
  /// <li>
  /// <b>Root</b> - A string that begins with "r-" followed by from 4 to 32
  /// lowercase letters or digits.
  /// </li>
  /// <li>
  /// <b>Organizational unit (OU)</b> - A string that begins with "ou-" followed
  /// by from 4 to 32 lowercase letters or digits (the ID of the root that the
  /// OU is in). This string is followed by a second "-" dash and from 8 to 32
  /// additional lowercase letters or digits.
  /// </li>
  /// </ul>
  ///
  /// Parameter [tags] :
  /// A list of tags that you want to attach to the newly created OU. For each
  /// tag in the list, you must specify both a tag key and a value. You can set
  /// the value to an empty string, but you can't set it to <code>null</code>.
  /// For more information about tagging, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_tagging.html">Tagging
  /// Organizations resources</a> in the Organizations User Guide.
  /// <note>
  /// If any one of the tags is not valid or if you exceed the allowed number of
  /// tags for an OU, then the entire request fails and the OU is not created.
  /// </note>
  Future<CreateOrganizationalUnitResponse> createOrganizationalUnit({
    required String name,
    required String parentId,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.CreateOrganizationalUnit'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
        'ParentId': parentId,
        if (tags != null) 'Tags': tags,
      },
    );

    return CreateOrganizationalUnitResponse.fromJson(jsonResponse.body);
  }

  /// Creates a policy of a specified type that you can attach to a root, an
  /// organizational unit (OU), or an individual Amazon Web Services account.
  ///
  /// For more information about policies and their use, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies.html">Managing
  /// Organizations policies</a>.
  ///
  /// If the request includes tags, then the requester must have the
  /// <code>organizations:TagResource</code> permission.
  ///
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [DuplicatePolicyException].
  /// May throw [InvalidInputException].
  /// May throw [MalformedPolicyDocumentException].
  /// May throw [PolicyTypeNotAvailableForOrganizationException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [content] :
  /// The policy text content to add to the new policy. The text that you supply
  /// must adhere to the rules of the policy type you specify in the
  /// <code>Type</code> parameter.
  ///
  /// The maximum size of a policy document depends on the policy's type. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_reference_limits.html#min-max-values">Maximum
  /// and minimum values</a> in the <i>Organizations User Guide</i>.
  ///
  /// Parameter [description] :
  /// An optional description to assign to the policy.
  ///
  /// Parameter [name] :
  /// The friendly name to assign to the policy.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> that is
  /// used to validate this parameter is a string of any of the characters in
  /// the ASCII character range.
  ///
  /// Parameter [type] :
  /// The type of policy to create. You can specify one of the following values:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scp.html">SERVICE_CONTROL_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_rcps.html">RESOURCE_CONTROL_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_declarative.html">DECLARATIVE_POLICY_EC2</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_backup.html">BACKUP_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_tag-policies.html">TAG_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_chatbot.html">CHATBOT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_ai-opt-out.html">AISERVICES_OPT_OUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_security_hub.html">SECURITYHUB_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_upgrade_rollout.html">UPGRADE_ROLLOUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_inspector.html">INSPECTOR_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_bedrock.html">BEDROCK_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_s3.html">S3_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_network_security_director.html">NETWORK_SECURITY_DIRECTOR_POLICY</a>
  /// </li>
  /// </ul>
  ///
  /// Parameter [tags] :
  /// A list of tags that you want to attach to the newly created policy. For
  /// each tag in the list, you must specify both a tag key and a value. You can
  /// set the value to an empty string, but you can't set it to
  /// <code>null</code>. For more information about tagging, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_tagging.html">Tagging
  /// Organizations resources</a> in the Organizations User Guide.
  /// <note>
  /// If any one of the tags is not valid or if you exceed the allowed number of
  /// tags for a policy, then the entire request fails and the policy is not
  /// created.
  /// </note>
  Future<CreatePolicyResponse> createPolicy({
    required String content,
    required String description,
    required String name,
    required PolicyType type,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.CreatePolicy'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Content': content,
        'Description': description,
        'Name': name,
        'Type': type.value,
        if (tags != null) 'Tags': tags,
      },
    );

    return CreatePolicyResponse.fromJson(jsonResponse.body);
  }

  /// Declines a <a>Handshake</a>.
  ///
  /// Only the account that receives a handshake can call this operation. The
  /// sender of the handshake can use <a>CancelHandshake</a> to cancel if the
  /// handshake hasn't yet been responded to.
  ///
  /// You can view canceled handshakes in API responses for 30 days before they
  /// are deleted.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConcurrentModificationException].
  /// May throw [HandshakeAlreadyInStateException].
  /// May throw [HandshakeNotFoundException].
  /// May throw [InvalidHandshakeTransitionException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [handshakeId] :
  /// ID for the handshake that you want to decline. You can get the ID from the
  /// <a>ListHandshakesForAccount</a> operation.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for
  /// handshake ID string requires "h-" followed by from 8 to 32 lowercase
  /// letters or digits.
  Future<DeclineHandshakeResponse> declineHandshake({
    required String handshakeId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.DeclineHandshake'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'HandshakeId': handshakeId,
      },
    );

    return DeclineHandshakeResponse.fromJson(jsonResponse.body);
  }

  /// Deletes the organization. You can delete an organization only by using
  /// credentials from the management account. The organization must be empty of
  /// member accounts.
  ///
  /// When an organization is deleted, Organizations logs a membership event in
  /// CloudTrail. The event is an <code>AccountDepartedOrganization</code> event
  /// with <code>departureMethod:LEFT</code> and <code>departureTime</code>.
  /// This event is available only in the management account's event history.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [OrganizationNotEmptyException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  Future<void> deleteOrganization() async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.DeleteOrganization'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
    );
  }

  /// Deletes an organizational unit (OU) from a root or another OU. You must
  /// first remove all accounts and child OUs from the OU that you want to
  /// delete.
  ///
  /// You can only call this operation from the management account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [InvalidInputException].
  /// May throw [OrganizationalUnitNotEmptyException].
  /// May throw [OrganizationalUnitNotFoundException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [organizationalUnitId] :
  /// ID for the organizational unit that you want to delete. You can get the ID
  /// from the <a>ListOrganizationalUnitsForParent</a> operation.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for an
  /// organizational unit ID string requires "ou-" followed by from 4 to 32
  /// lowercase letters or digits (the ID of the root that contains the OU).
  /// This string is followed by a second "-" dash and from 8 to 32 additional
  /// lowercase letters or digits.
  Future<void> deleteOrganizationalUnit({
    required String organizationalUnitId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.DeleteOrganizationalUnit'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'OrganizationalUnitId': organizationalUnitId,
      },
    );
  }

  /// Deletes the specified policy from your organization. Before you perform
  /// this operation, you must first detach the policy from all organizational
  /// units (OUs), roots, and accounts.
  ///
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [InvalidInputException].
  /// May throw [PolicyInUseException].
  /// May throw [PolicyNotFoundException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [policyId] :
  /// ID for the policy that you want to delete. You can get the ID from the
  /// <a>ListPolicies</a> or <a>ListPoliciesForTarget</a> operations.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a
  /// policy ID string requires "p-" followed by from 8 to 128 lowercase or
  /// uppercase letters, digits, or the underscore character (_).
  Future<void> deletePolicy({
    required String policyId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.DeletePolicy'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'PolicyId': policyId,
      },
    );
  }

  /// Deletes the resource policy from your organization.
  ///
  /// You can only call this operation from the management account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [ResourcePolicyNotFoundException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  Future<void> deleteResourcePolicy() async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.DeleteResourcePolicy'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
    );
  }

  /// Removes the specified member Amazon Web Services account as a delegated
  /// administrator for the specified Amazon Web Services service.
  /// <important>
  /// Deregistering a delegated administrator can have unintended impacts on the
  /// functionality of the enabled Amazon Web Services service. See the
  /// documentation for the enabled service before you deregister a delegated
  /// administrator so that you understand any potential impacts.
  /// </important>
  /// You can run this action only for Amazon Web Services services that support
  /// this feature. For a current list of services that support it, see the
  /// column <i>Supports Delegated Administrator</i> in the table at <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services_list.html">Amazon
  /// Web Services Services that you can use with Organizations</a> in the
  /// <i>Organizations User Guide.</i>
  ///
  /// You can only call this operation from the management account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AccountNotFoundException].
  /// May throw [AccountNotRegisteredException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [accountId] :
  /// The account ID number of the member account in the organization that you
  /// want to deregister as a delegated administrator.
  ///
  /// Parameter [servicePrincipal] :
  /// The service principal name of an Amazon Web Services service for which the
  /// account is a delegated administrator.
  ///
  /// Delegated administrator privileges are revoked for only the specified
  /// Amazon Web Services service from the member account. If the specified
  /// service is the only service for which the member account is a delegated
  /// administrator, the operation also revokes Organizations read action
  /// permissions.
  Future<void> deregisterDelegatedAdministrator({
    required String accountId,
    required String servicePrincipal,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target':
          'AWSOrganizationsV20161128.DeregisterDelegatedAdministrator'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AccountId': accountId,
        'ServicePrincipal': servicePrincipal,
      },
    );
  }

  /// Retrieves Organizations-related information about the specified account.
  ///
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AccountNotFoundException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [accountId] :
  /// The unique identifier (ID) of the Amazon Web Services account that you
  /// want information about. You can get the ID from the <a>ListAccounts</a> or
  /// <a>ListAccountsForParent</a> operations.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for an
  /// account ID string requires exactly 12 digits.
  Future<DescribeAccountResponse> describeAccount({
    required String accountId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.DescribeAccount'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AccountId': accountId,
      },
    );

    return DescribeAccountResponse.fromJson(jsonResponse.body);
  }

  /// Retrieves the current status of an asynchronous request to create an
  /// account.
  ///
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [CreateAccountStatusNotFoundException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [createAccountRequestId] :
  /// Specifies the <code>Id</code> value that uniquely identifies the
  /// <code>CreateAccount</code> request. You can get the value from the
  /// <code>CreateAccountStatus.Id</code> response in an earlier
  /// <a>CreateAccount</a> request, or from the <a>ListCreateAccountStatus</a>
  /// operation.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a
  /// create account request ID string requires "car-" followed by from 8 to 32
  /// lowercase letters or digits.
  Future<DescribeCreateAccountStatusResponse> describeCreateAccountStatus({
    required String createAccountRequestId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.DescribeCreateAccountStatus'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'CreateAccountRequestId': createAccountRequestId,
      },
    );

    return DescribeCreateAccountStatusResponse.fromJson(jsonResponse.body);
  }

  /// Returns the contents of the effective policy for specified policy type and
  /// account. The effective policy is the aggregation of any policies of the
  /// specified type that the account inherits, plus any policy of that type
  /// that is directly attached to the account.
  ///
  /// This operation applies only to management policies. It does not apply to
  /// authorization policies: service control policies (SCPs) and resource
  /// control policies (RCPs).
  ///
  /// For more information about policy inheritance, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_inheritance_mgmt.html">Understanding
  /// management policy inheritance</a> in the <i>Organizations User Guide</i>.
  ///
  /// You can call this operation from any account in a organization.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConstraintViolationException].
  /// May throw [EffectivePolicyNotFoundException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TargetNotFoundException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [policyType] :
  /// The type of policy that you want information about. You can specify one of
  /// the following values:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_declarative.html">DECLARATIVE_POLICY_EC2</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_backup.html">BACKUP_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_tag-policies.html">TAG_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_chatbot.html">CHATBOT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_ai-opt-out.html">AISERVICES_OPT_OUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_security_hub.html">SECURITYHUB_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_upgrade_rollout.html">UPGRADE_ROLLOUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_inspector.html">INSPECTOR_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_bedrock.html">BEDROCK_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_s3.html">S3_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_network_security_director.html">NETWORK_SECURITY_DIRECTOR_POLICY</a>
  /// </li>
  /// </ul>
  ///
  /// Parameter [targetId] :
  /// When you're signed in as the management account, specify the ID of the
  /// account that you want details about. Specifying an organization root or
  /// organizational unit (OU) as the target is not supported.
  Future<DescribeEffectivePolicyResponse> describeEffectivePolicy({
    required EffectivePolicyType policyType,
    String? targetId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.DescribeEffectivePolicy'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'PolicyType': policyType.value,
        if (targetId != null) 'TargetId': targetId,
      },
    );

    return DescribeEffectivePolicyResponse.fromJson(jsonResponse.body);
  }

  /// Returns details for a handshake. A handshake is the secure exchange of
  /// information between two Amazon Web Services accounts: a sender and a
  /// recipient.
  ///
  /// You can view <code>ACCEPTED</code>, <code>DECLINED</code>, or
  /// <code>CANCELED</code> handshakes in API Responses for 30 days before they
  /// are deleted.
  ///
  /// You can call this operation from any account in a organization.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConcurrentModificationException].
  /// May throw [HandshakeNotFoundException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [handshakeId] :
  /// ID for the handshake that you want information about.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for
  /// handshake ID string requires "h-" followed by from 8 to 32 lowercase
  /// letters or digits.
  Future<DescribeHandshakeResponse> describeHandshake({
    required String handshakeId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.DescribeHandshake'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'HandshakeId': handshakeId,
      },
    );

    return DescribeHandshakeResponse.fromJson(jsonResponse.body);
  }

  /// Retrieves information about the organization that the user's account
  /// belongs to.
  ///
  /// You can call this operation from any account in a organization.
  /// <note>
  /// Even if a policy type is shown as available in the organization, you can
  /// disable it separately at the root level with <a>DisablePolicyType</a>. Use
  /// <a>ListRoots</a> to see the status of policy types for a specified root.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  Future<DescribeOrganizationResponse> describeOrganization() async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.DescribeOrganization'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
    );

    return DescribeOrganizationResponse.fromJson(jsonResponse.body);
  }

  /// Retrieves information about an organizational unit (OU).
  ///
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [InvalidInputException].
  /// May throw [OrganizationalUnitNotFoundException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [organizationalUnitId] :
  /// ID for the organizational unit that you want details about. You can get
  /// the ID from the <a>ListOrganizationalUnitsForParent</a> operation.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for an
  /// organizational unit ID string requires "ou-" followed by from 4 to 32
  /// lowercase letters or digits (the ID of the root that contains the OU).
  /// This string is followed by a second "-" dash and from 8 to 32 additional
  /// lowercase letters or digits.
  Future<DescribeOrganizationalUnitResponse> describeOrganizationalUnit({
    required String organizationalUnitId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.DescribeOrganizationalUnit'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'OrganizationalUnitId': organizationalUnitId,
      },
    );

    return DescribeOrganizationalUnitResponse.fromJson(jsonResponse.body);
  }

  /// Retrieves information about a policy.
  ///
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [InvalidInputException].
  /// May throw [PolicyNotFoundException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [policyId] :
  /// ID for the policy that you want details about. You can get the ID from the
  /// <a>ListPolicies</a> or <a>ListPoliciesForTarget</a> operations.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a
  /// policy ID string requires "p-" followed by from 8 to 128 lowercase or
  /// uppercase letters, digits, or the underscore character (_).
  Future<DescribePolicyResponse> describePolicy({
    required String policyId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.DescribePolicy'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'PolicyId': policyId,
      },
    );

    return DescribePolicyResponse.fromJson(jsonResponse.body);
  }

  /// Retrieves information about a resource policy.
  ///
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConstraintViolationException].
  /// May throw [ResourcePolicyNotFoundException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  Future<DescribeResourcePolicyResponse> describeResourcePolicy() async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.DescribeResourcePolicy'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
    );

    return DescribeResourcePolicyResponse.fromJson(jsonResponse.body);
  }

  /// Returns details for a transfer. A <i>transfer</i> is an arrangement
  /// between two management accounts where one account designates the other
  /// with specified responsibilities for their organization.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [InvalidInputException].
  /// May throw [ResponsibilityTransferNotFoundException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [id] :
  /// ID for the transfer.
  Future<DescribeResponsibilityTransferResponse>
      describeResponsibilityTransfer({
    required String id,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.DescribeResponsibilityTransfer'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Id': id,
      },
    );

    return DescribeResponsibilityTransferResponse.fromJson(jsonResponse.body);
  }

  /// Detaches a policy from a target root, organizational unit (OU), or
  /// account.
  /// <important>
  /// If the policy being detached is a service control policy (SCP), the
  /// changes to permissions for Identity and Access Management (IAM) users and
  /// roles in affected accounts are immediate.
  /// </important>
  /// Every root, OU, and account must have at least one SCP attached. If you
  /// want to replace the default <code>FullAWSAccess</code> policy with an SCP
  /// that limits the permissions that can be delegated, you must attach the
  /// replacement SCP before you can remove the default SCP. This is the
  /// authorization strategy of an "<a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/SCP_strategies.html#orgs_policies_allowlist">allow
  /// list</a>". If you instead attach a second SCP and leave the
  /// <code>FullAWSAccess</code> SCP still attached, and specify <code>"Effect":
  /// "Deny"</code> in the second SCP to override the <code>"Effect":
  /// "Allow"</code> in the <code>FullAWSAccess</code> policy (or any other
  /// attached SCP), you're using the authorization strategy of a "<a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/SCP_strategies.html#orgs_policies_denylist">deny
  /// list</a>".
  ///
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [PolicyChangesInProgressException].
  /// May throw [PolicyNotAttachedException].
  /// May throw [PolicyNotFoundException].
  /// May throw [ServiceException].
  /// May throw [TargetNotFoundException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [policyId] :
  /// ID for the policy you want to detach. You can get the ID from the
  /// <a>ListPolicies</a> or <a>ListPoliciesForTarget</a> operations.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a
  /// policy ID string requires "p-" followed by from 8 to 128 lowercase or
  /// uppercase letters, digits, or the underscore character (_).
  ///
  /// Parameter [targetId] :
  /// ID for the root, OU, or account that you want to detach the policy from.
  /// You can get the ID from the <a>ListRoots</a>,
  /// <a>ListOrganizationalUnitsForParent</a>, or <a>ListAccounts</a>
  /// operations.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a
  /// target ID string requires one of the following:
  ///
  /// <ul>
  /// <li>
  /// <b>Root</b> - A string that begins with "r-" followed by from 4 to 32
  /// lowercase letters or digits.
  /// </li>
  /// <li>
  /// <b>Account</b> - A string that consists of exactly 12 digits.
  /// </li>
  /// <li>
  /// <b>Organizational unit (OU)</b> - A string that begins with "ou-" followed
  /// by from 4 to 32 lowercase letters or digits (the ID of the root that the
  /// OU is in). This string is followed by a second "-" dash and from 8 to 32
  /// additional lowercase letters or digits.
  /// </li>
  /// </ul>
  Future<void> detachPolicy({
    required String policyId,
    required String targetId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.DetachPolicy'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'PolicyId': policyId,
        'TargetId': targetId,
      },
    );
  }

  /// Disables the integration of an Amazon Web Services service (the service
  /// that is specified by <code>ServicePrincipal</code>) with Organizations.
  /// When you disable integration, the specified service no longer can create a
  /// <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/using-service-linked-roles.html">service-linked
  /// role</a> in <i>new</i> accounts in your organization. This means the
  /// service can't perform operations on your behalf on any new accounts in
  /// your organization. The service can still perform operations in older
  /// accounts until the service completes its clean-up from Organizations.
  /// <important>
  /// We <b> <i>strongly recommend</i> </b> that you don't use this command to
  /// disable integration between Organizations and the specified Amazon Web
  /// Services service. Instead, use the console or commands that are provided
  /// by the specified service. This lets the trusted service perform any
  /// required initialization when enabling trusted access, such as creating any
  /// required resources and any required clean up of resources when disabling
  /// trusted access.
  ///
  /// For information about how to disable trusted service access to your
  /// organization using the trusted service, see the <b>Learn more</b> link
  /// under the <b>Supports Trusted Access</b> column at <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services_list.html">Amazon
  /// Web Services services that you can use with Organizations</a>. on this
  /// page.
  ///
  /// If you disable access by using this command, it causes the following
  /// actions to occur:
  ///
  /// <ul>
  /// <li>
  /// The service can no longer create a service-linked role in the accounts in
  /// your organization. This means that the service can't perform operations on
  /// your behalf on any new accounts in your organization. The service can
  /// still perform operations in older accounts until the service completes its
  /// clean-up from Organizations.
  /// </li>
  /// <li>
  /// The service can no longer perform tasks in the member accounts in the
  /// organization, unless those operations are explicitly permitted by the IAM
  /// policies that are attached to your roles. This includes any data
  /// aggregation from the member accounts to the management account, or to a
  /// delegated administrator account, where relevant.
  /// </li>
  /// <li>
  /// Some services detect this and clean up any remaining data or resources
  /// related to the integration, while other services stop accessing the
  /// organization but leave any historical data and configuration in place to
  /// support a possible re-enabling of the integration.
  /// </li>
  /// </ul>
  /// Using the other service's console or commands to disable the integration
  /// ensures that the other service is aware that it can clean up any resources
  /// that are required only for the integration. How the service cleans up its
  /// resources in the organization's accounts depends on that service. For more
  /// information, see the documentation for the other Amazon Web Services
  /// service.
  /// </important>
  /// After you perform the <code>DisableAWSServiceAccess</code> operation, the
  /// specified service can no longer perform operations in your organization's
  /// accounts
  ///
  /// For more information about integrating other services with Organizations,
  /// including the list of services that work with Organizations, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html">Using
  /// Organizations with other Amazon Web Services services</a> in the
  /// <i>Organizations User Guide</i>.
  ///
  /// You can only call this operation from the management account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [servicePrincipal] :
  /// The service principal name of the Amazon Web Services service for which
  /// you want to disable integration with your organization. This is typically
  /// in the form of a URL, such as <code>
  /// <i>service-abbreviation</i>.amazonaws.com</code>.
  Future<void> disableAWSServiceAccess({
    required String servicePrincipal,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.DisableAWSServiceAccess'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ServicePrincipal': servicePrincipal,
      },
    );
  }

  /// Disables an organizational policy type in a root. A policy of a certain
  /// type can be attached to entities in a root only if that type is enabled in
  /// the root. After you perform this operation, you no longer can attach
  /// policies of the specified type to that root or to any organizational unit
  /// (OU) or account in that root. You can undo this by using the
  /// <a>EnablePolicyType</a> operation.
  ///
  /// This is an asynchronous request that Amazon Web Services performs in the
  /// background. If you disable a policy type for a root, it still appears
  /// enabled for the organization if <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html">all
  /// features</a> are enabled for the organization. Amazon Web Services
  /// recommends that you first use <a>ListRoots</a> to see the status of policy
  /// types for a specified root, and then use this operation.
  ///
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// To view the status of available policy types in the organization, use
  /// <a>ListRoots</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [PolicyChangesInProgressException].
  /// May throw [PolicyTypeNotEnabledException].
  /// May throw [RootNotFoundException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [policyType] :
  /// The policy type that you want to disable in this root. You can specify one
  /// of the following values:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scp.html">SERVICE_CONTROL_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_rcps.html">RESOURCE_CONTROL_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_declarative.html">DECLARATIVE_POLICY_EC2</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_backup.html">BACKUP_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_tag-policies.html">TAG_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_chatbot.html">CHATBOT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_ai-opt-out.html">AISERVICES_OPT_OUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_security_hub.html">SECURITYHUB_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_upgrade_rollout.html">UPGRADE_ROLLOUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_inspector.html">INSPECTOR_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_bedrock.html">BEDROCK_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_s3.html">S3_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_network_security_director.html">NETWORK_SECURITY_DIRECTOR_POLICY</a>
  /// </li>
  /// </ul>
  ///
  /// Parameter [rootId] :
  /// ID for the root in which you want to disable a policy type. You can get
  /// the ID from the <a>ListRoots</a> operation.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a root
  /// ID string requires "r-" followed by from 4 to 32 lowercase letters or
  /// digits.
  Future<DisablePolicyTypeResponse> disablePolicyType({
    required PolicyType policyType,
    required String rootId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.DisablePolicyType'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'PolicyType': policyType.value,
        'RootId': rootId,
      },
    );

    return DisablePolicyTypeResponse.fromJson(jsonResponse.body);
  }

  /// Enables all features in an organization. This enables the use of
  /// organization policies that can restrict the services and actions that can
  /// be called in each account. Until you enable all features, you have access
  /// only to consolidated billing, and you can't use any of the advanced
  /// account administration features that Organizations supports. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html">Enabling
  /// all features in your organization</a> in the <i>Organizations User
  /// Guide</i>.
  /// <important>
  /// This operation is required only for organizations that were created
  /// explicitly with only the consolidated billing features enabled. Calling
  /// this operation sends a handshake to every invited account in the
  /// organization. The feature set change can be finalized and the additional
  /// features enabled only after all administrators in the invited accounts
  /// approve the change by accepting the handshake.
  /// </important>
  /// After you enable all features, you can separately enable or disable
  /// individual policy types in a root using <a>EnablePolicyType</a> and
  /// <a>DisablePolicyType</a>. To see the status of policy types in a root, use
  /// <a>ListRoots</a>.
  ///
  /// After all invited member accounts accept the handshake, you finalize the
  /// feature set change by accepting the handshake that contains
  /// <code>"Action": "ENABLE_ALL_FEATURES"</code>. This completes the change.
  ///
  /// After you enable all features in your organization, the management account
  /// in the organization can apply policies on all member accounts. These
  /// policies can restrict what users and even administrators in those accounts
  /// can do. The management account can apply policies that prevent accounts
  /// from leaving the organization. Ensure that your account administrators are
  /// aware of this.
  ///
  /// You can only call this operation from the management account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [HandshakeConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  Future<EnableAllFeaturesResponse> enableAllFeatures() async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.EnableAllFeatures'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
    );

    return EnableAllFeaturesResponse.fromJson(jsonResponse.body);
  }

  /// Provides an Amazon Web Services service (the service that is specified by
  /// <code>ServicePrincipal</code>) with permissions to view the structure of
  /// an organization, create a <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/using-service-linked-roles.html">service-linked
  /// role</a> in all the accounts in the organization, and allow the service to
  /// perform operations on behalf of the organization and its accounts.
  /// Establishing these permissions can be a first step in enabling the
  /// integration of an Amazon Web Services service with Organizations.
  /// <important>
  /// We recommend that you enable integration between Organizations and the
  /// specified Amazon Web Services service by using the console or commands
  /// that are provided by the specified service. Doing so ensures that the
  /// service is aware that it can create the resources that are required for
  /// the integration. How the service creates those resources in the
  /// organization's accounts depends on that service. For more information, see
  /// the documentation for the other Amazon Web Services service.
  /// </important>
  /// For more information about enabling services to integrate with
  /// Organizations, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html">Using
  /// Organizations with other Amazon Web Services services</a> in the
  /// <i>Organizations User Guide</i>.
  ///
  /// You can only call this operation from the management account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [servicePrincipal] :
  /// The service principal name of the Amazon Web Services service for which
  /// you want to enable integration with your organization. This is typically
  /// in the form of a URL, such as <code>
  /// <i>service-abbreviation</i>.amazonaws.com</code>.
  Future<void> enableAWSServiceAccess({
    required String servicePrincipal,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.EnableAWSServiceAccess'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ServicePrincipal': servicePrincipal,
      },
    );
  }

  /// Enables a policy type in a root. After you enable a policy type in a root,
  /// you can attach policies of that type to the root, any organizational unit
  /// (OU), or account in that root. You can undo this by using the
  /// <a>DisablePolicyType</a> operation.
  ///
  /// This is an asynchronous request that Amazon Web Services performs in the
  /// background. Amazon Web Services recommends that you first use
  /// <a>ListRoots</a> to see the status of policy types for a specified root,
  /// and then use this operation.
  ///
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// You can enable a policy type in a root only if that policy type is
  /// available in the organization. To view the status of available policy
  /// types in the organization, use <a>ListRoots</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [PolicyChangesInProgressException].
  /// May throw [PolicyTypeAlreadyEnabledException].
  /// May throw [PolicyTypeNotAvailableForOrganizationException].
  /// May throw [RootNotFoundException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [policyType] :
  /// The policy type that you want to enable. You can specify one of the
  /// following values:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scp.html">SERVICE_CONTROL_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_rcps.html">RESOURCE_CONTROL_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_declarative.html">DECLARATIVE_POLICY_EC2</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_backup.html">BACKUP_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_tag-policies.html">TAG_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_chatbot.html">CHATBOT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_ai-opt-out.html">AISERVICES_OPT_OUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_security_hub.html">SECURITYHUB_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_upgrade_rollout.html">UPGRADE_ROLLOUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_inspector.html">INSPECTOR_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_bedrock.html">BEDROCK_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_s3.html">S3_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_network_security_director.html">NETWORK_SECURITY_DIRECTOR_POLICY</a>
  /// </li>
  /// </ul>
  ///
  /// Parameter [rootId] :
  /// ID for the root in which you want to enable a policy type. You can get the
  /// ID from the <a>ListRoots</a> operation.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a root
  /// ID string requires "r-" followed by from 4 to 32 lowercase letters or
  /// digits.
  Future<EnablePolicyTypeResponse> enablePolicyType({
    required PolicyType policyType,
    required String rootId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.EnablePolicyType'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'PolicyType': policyType.value,
        'RootId': rootId,
      },
    );

    return EnablePolicyTypeResponse.fromJson(jsonResponse.body);
  }

  /// Sends an invitation to another account to join your organization as a
  /// member account. Organizations sends email on your behalf to the email
  /// address that is associated with the other account's owner. The invitation
  /// is implemented as a <a>Handshake</a> whose details are in the response.
  /// <important>
  /// If you receive an exception that indicates that you exceeded your account
  /// limits for the organization or that the operation failed because your
  /// organization is still initializing, wait one hour and then try again. If
  /// the error persists after an hour, contact <a
  /// href="https://console.aws.amazon.com/support/home#/">Amazon Web Services
  /// Support</a>.
  /// </important>
  /// If the request includes tags, then the requester must have the
  /// <code>organizations:TagResource</code> permission.
  ///
  /// You can only call this operation from the management account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AccountOwnerNotVerifiedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [DuplicateHandshakeException].
  /// May throw [FinalizingOrganizationException].
  /// May throw [HandshakeConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [target] :
  /// The identifier (ID) of the Amazon Web Services account that you want to
  /// invite to join your organization. This is a JSON object that contains the
  /// following elements:
  ///
  /// <code>{ "Type": "ACCOUNT", "Id": "<<i> <b>account id number</b> </i>>"
  /// }</code>
  ///
  /// If you use the CLI, you can submit this as a single string, similar to the
  /// following example:
  ///
  /// <code>--target Id=123456789012,Type=ACCOUNT</code>
  ///
  /// If you specify <code>"Type": "ACCOUNT"</code>, you must provide the Amazon
  /// Web Services account ID number as the <code>Id</code>. If you specify
  /// <code>"Type": "EMAIL"</code>, you must specify the email address that is
  /// associated with the account.
  ///
  /// <code>--target Id=diego@example.com,Type=EMAIL</code>
  ///
  /// Parameter [notes] :
  /// Additional information that you want to include in the generated email to
  /// the recipient account owner.
  ///
  /// Parameter [tags] :
  /// A list of tags that you want to attach to the account when it becomes a
  /// member of the organization. For each tag in the list, you must specify
  /// both a tag key and a value. You can set the value to an empty string, but
  /// you can't set it to <code>null</code>. For more information about tagging,
  /// see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_tagging.html">Tagging
  /// Organizations resources</a> in the Organizations User Guide.
  /// <important>
  /// Any tags in the request are checked for compliance with any applicable tag
  /// policies when the request is made. The request is rejected if the tags in
  /// the request don't match the requirements of the policy at that time. Tag
  /// policy compliance is <i> <b>not</b> </i> checked again when the invitation
  /// is accepted and the tags are actually attached to the account. That means
  /// that if the tag policy changes between the invitation and the acceptance,
  /// then that tags could potentially be non-compliant.
  /// </important> <note>
  /// If any one of the tags is not valid or if you exceed the allowed number of
  /// tags for an account, then the entire request fails and invitations are not
  /// sent.
  /// </note>
  Future<InviteAccountToOrganizationResponse> inviteAccountToOrganization({
    required HandshakeParty target,
    String? notes,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.InviteAccountToOrganization'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Target': target,
        if (notes != null) 'Notes': notes,
        if (tags != null) 'Tags': tags,
      },
    );

    return InviteAccountToOrganizationResponse.fromJson(jsonResponse.body);
  }

  /// Sends an invitation to another organization's management account to
  /// designate your account with the specified responsibilities for their
  /// organization. The invitation is implemented as a <a>Handshake</a> whose
  /// details are in the response.
  ///
  /// You can only call this operation from the management account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [DuplicateHandshakeException].
  /// May throw [HandshakeConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [sourceName] :
  /// Name you want to assign to the transfer.
  ///
  /// Parameter [startTimestamp] :
  /// Timestamp when the recipient will begin managing the specified
  /// responsibilities.
  ///
  /// Parameter [target] :
  /// A <code>HandshakeParty</code> object. Contains details for the account you
  /// want to invite. Currently, only <code>ACCOUNT</code> and
  /// <code>EMAIL</code> are supported.
  ///
  /// Parameter [type] :
  /// The type of responsibility you want to designate to your organization.
  /// Currently, only <code>BILLING</code> is supported.
  ///
  /// Parameter [notes] :
  /// Additional information that you want to include in the invitation.
  ///
  /// Parameter [tags] :
  /// A list of tags that you want to attach to the transfer. For each tag in
  /// the list, you must specify both a tag key and a value. You can set the
  /// value to an empty string, but you can't set it to <code>null</code>. For
  /// more information about tagging, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_tagging.html">Tagging
  /// Organizations resources</a> in the Organizations User Guide.
  /// <important>
  /// Any tags in the request are checked for compliance with any applicable tag
  /// policies when the request is made. The request is rejected if the tags in
  /// the request don't match the requirements of the policy at that time. Tag
  /// policy compliance is <i> <b>not</b> </i> checked again when the invitation
  /// is accepted and the tags are actually attached to the transfer. That means
  /// that if the tag policy changes between the invitation and the acceptance,
  /// then that tags could potentially be non-compliant.
  /// </important> <note>
  /// If any one of the tags is not valid or if you exceed the allowed number of
  /// tags for a transfer, then the entire request fails and invitations are not
  /// sent.
  /// </note>
  Future<InviteOrganizationToTransferResponsibilityResponse>
      inviteOrganizationToTransferResponsibility({
    required String sourceName,
    required DateTime startTimestamp,
    required HandshakeParty target,
    required ResponsibilityTransferType type,
    String? notes,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target':
          'AWSOrganizationsV20161128.InviteOrganizationToTransferResponsibility'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'SourceName': sourceName,
        'StartTimestamp': unixTimestampToJson(startTimestamp),
        'Target': target,
        'Type': type.value,
        if (notes != null) 'Notes': notes,
        if (tags != null) 'Tags': tags,
      },
    );

    return InviteOrganizationToTransferResponsibilityResponse.fromJson(
        jsonResponse.body);
  }

  /// Removes a member account from its parent organization. This version of the
  /// operation is performed by the account that wants to leave. To remove a
  /// member account as a user in the management account, use
  /// <a>RemoveAccountFromOrganization</a> instead.
  ///
  /// You can only call from operation from a member account.
  ///
  /// When an account leaves an organization, Organizations logs a membership
  /// event in CloudTrail. The event is an
  /// <code>AccountDepartedOrganization</code> event with
  /// <code>departureMethod:LEFT</code> and <code>departureTime</code>. This
  /// event is available only in the management account's event history.
  /// <important>
  /// <ul>
  /// <li>
  /// The management account in an organization with all features enabled can
  /// set service control policies (SCPs) that can restrict what administrators
  /// of member accounts can do. This includes preventing them from successfully
  /// calling <code>LeaveOrganization</code> and leaving the organization.
  /// </li>
  /// <li>
  /// You can leave an organization as a member account only if the account is
  /// configured with the information required to operate as a standalone
  /// account. When you create an account in an organization using the
  /// Organizations console, API, or CLI commands, the information required of
  /// standalone accounts is <i>not</i> automatically collected. For each
  /// account that you want to make standalone, you must perform the following
  /// steps. If any of the steps are already completed for this account, that
  /// step doesn't appear.
  ///
  /// <ul>
  /// <li>
  /// Choose a support plan
  /// </li>
  /// <li>
  /// Provide and verify the required contact information
  /// </li>
  /// <li>
  /// Provide a current payment method
  /// </li>
  /// </ul>
  /// Amazon Web Services uses the payment method to charge for any billable
  /// (not free tier) Amazon Web Services activity that occurs while the account
  /// isn't attached to an organization. For more information, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_account-before-remove.html">Considerations
  /// before removing an account from an organization</a> in the
  /// <i>Organizations User Guide</i>.
  /// </li>
  /// <li>
  /// The account that you want to leave must not be a delegated administrator
  /// account for any Amazon Web Services service enabled for your organization.
  /// If the account is a delegated administrator, you must first change the
  /// delegated administrator account to another account that is remaining in
  /// the organization.
  /// </li>
  /// <li>
  /// After the account leaves the organization, all tags that were attached to
  /// the account object in the organization are deleted. Amazon Web Services
  /// accounts outside of an organization do not support tags.
  /// </li>
  /// <li>
  /// A newly created account has a waiting period before it can be removed from
  /// its organization. You must wait until at least four days after the account
  /// was created. Invited accounts aren't subject to this waiting period.
  /// </li>
  /// <li>
  /// If you are using an organization principal to call
  /// <code>LeaveOrganization</code> across multiple accounts, you can only do
  /// this up to 5 accounts per second in a single organization.
  /// </li>
  /// </ul> </important>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AccountNotFoundException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [MasterCannotLeaveOrganizationException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  Future<void> leaveOrganization() async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.LeaveOrganization'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
    );
  }

  /// Lists all the accounts in the organization. To request only the accounts
  /// in a specified root or organizational unit (OU), use the
  /// <a>ListAccountsForParent</a> operation instead.
  /// <note>
  /// When calling List* operations, always check the <code>NextToken</code>
  /// response parameter value, even if you receive an empty result set. These
  /// operations can occasionally return an empty set of results even when more
  /// results are available. Continue making requests until
  /// <code>NextToken</code> returns null. A null <code>NextToken</code> value
  /// indicates that you have retrieved all available results.
  /// </note>
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that you can retrieve the remaining results.
  ///
  /// Parameter [nextToken] :
  /// The parameter for receiving additional results if you receive a
  /// <code>NextToken</code> response in a previous request. A
  /// <code>NextToken</code> response indicates that more output is available.
  /// Set this parameter to the value of the previous call's
  /// <code>NextToken</code> response to indicate where the output should
  /// continue from.
  Future<ListAccountsResponse> listAccounts({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      20,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.ListAccounts'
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

    return ListAccountsResponse.fromJson(jsonResponse.body);
  }

  /// Lists the accounts in an organization that are contained by the specified
  /// target root or organizational unit (OU). If you specify the root, you get
  /// a list of all the accounts that aren't in any OU. If you specify an OU,
  /// you get a list of all the accounts in only that OU and not in any child
  /// OUs. To get a list of all accounts in the organization, use the
  /// <a>ListAccounts</a> operation.
  /// <note>
  /// When calling List* operations, always check the <code>NextToken</code>
  /// response parameter value, even if you receive an empty result set. These
  /// operations can occasionally return an empty set of results even when more
  /// results are available. Continue making requests until
  /// <code>NextToken</code> returns null. A null <code>NextToken</code> value
  /// indicates that you have retrieved all available results.
  /// </note>
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [InvalidInputException].
  /// May throw [ParentNotFoundException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [parentId] :
  /// The unique identifier (ID) for the parent root or organization unit (OU)
  /// whose accounts you want to list.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that you can retrieve the remaining results.
  ///
  /// Parameter [nextToken] :
  /// The parameter for receiving additional results if you receive a
  /// <code>NextToken</code> response in a previous request. A
  /// <code>NextToken</code> response indicates that more output is available.
  /// Set this parameter to the value of the previous call's
  /// <code>NextToken</code> response to indicate where the output should
  /// continue from.
  Future<ListAccountsForParentResponse> listAccountsForParent({
    required String parentId,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      20,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.ListAccountsForParent'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ParentId': parentId,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListAccountsForParentResponse.fromJson(jsonResponse.body);
  }

  /// Lists all the accounts in an organization that have invalid effective
  /// policies. An <i>invalid effective policy</i> is an <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_effective.html">effective
  /// policy</a> that fails validation checks, resulting in the effective policy
  /// not being fully enforced on all the intended accounts within an
  /// organization.
  ///
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConstraintViolationException].
  /// May throw [EffectivePolicyNotFoundException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [policyType] :
  /// The type of policy that you want information about. You can specify one of
  /// the following values:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_declarative.html">DECLARATIVE_POLICY_EC2</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_backup.html">BACKUP_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_tag-policies.html">TAG_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_chatbot.html">CHATBOT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_ai-opt-out.html">AISERVICES_OPT_OUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_security_hub.html">SECURITYHUB_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_upgrade_rollout.html">UPGRADE_ROLLOUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_inspector.html">INSPECTOR_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_bedrock.html">BEDROCK_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_s3.html">S3_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_network_security_director.html">NETWORK_SECURITY_DIRECTOR_POLICY</a>
  /// </li>
  /// </ul>
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that you can retrieve the remaining results.
  ///
  /// Parameter [nextToken] :
  /// The parameter for receiving additional results if you receive a
  /// <code>NextToken</code> response in a previous request. A
  /// <code>NextToken</code> response indicates that more output is available.
  /// Set this parameter to the value of the previous call's
  /// <code>NextToken</code> response to indicate where the output should
  /// continue from.
  Future<ListAccountsWithInvalidEffectivePolicyResponse>
      listAccountsWithInvalidEffectivePolicy({
    required EffectivePolicyType policyType,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      20,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target':
          'AWSOrganizationsV20161128.ListAccountsWithInvalidEffectivePolicy'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'PolicyType': policyType.value,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListAccountsWithInvalidEffectivePolicyResponse.fromJson(
        jsonResponse.body);
  }

  /// Returns a list of the Amazon Web Services services that you enabled to
  /// integrate with your organization. After a service on this list creates the
  /// resources that it requires for the integration, it can perform operations
  /// on your organization and its accounts.
  ///
  /// For more information about integrating other services with Organizations,
  /// including the list of services that currently work with Organizations, see
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html">Using
  /// Organizations with other Amazon Web Services services</a> in the
  /// <i>Organizations User Guide</i>.
  ///
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that you can retrieve the remaining results.
  ///
  /// Parameter [nextToken] :
  /// The parameter for receiving additional results if you receive a
  /// <code>NextToken</code> response in a previous request. A
  /// <code>NextToken</code> response indicates that more output is available.
  /// Set this parameter to the value of the previous call's
  /// <code>NextToken</code> response to indicate where the output should
  /// continue from.
  Future<ListAWSServiceAccessForOrganizationResponse>
      listAWSServiceAccessForOrganization({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      20,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target':
          'AWSOrganizationsV20161128.ListAWSServiceAccessForOrganization'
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

    return ListAWSServiceAccessForOrganizationResponse.fromJson(
        jsonResponse.body);
  }

  /// Lists all of the organizational units (OUs) or accounts that are contained
  /// in the specified parent OU or root. This operation, along with
  /// <a>ListParents</a> enables you to traverse the tree structure that makes
  /// up this root.
  /// <note>
  /// When calling List* operations, always check the <code>NextToken</code>
  /// response parameter value, even if you receive an empty result set. These
  /// operations can occasionally return an empty set of results even when more
  /// results are available. Continue making requests until
  /// <code>NextToken</code> returns null. A null <code>NextToken</code> value
  /// indicates that you have retrieved all available results.
  /// </note>
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [InvalidInputException].
  /// May throw [ParentNotFoundException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [childType] :
  /// Filters the output to include only the specified child type.
  ///
  /// Parameter [parentId] :
  /// The unique identifier (ID) for the parent root or OU whose children you
  /// want to list.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a
  /// parent ID string requires one of the following:
  ///
  /// <ul>
  /// <li>
  /// <b>Root</b> - A string that begins with "r-" followed by from 4 to 32
  /// lowercase letters or digits.
  /// </li>
  /// <li>
  /// <b>Organizational unit (OU)</b> - A string that begins with "ou-" followed
  /// by from 4 to 32 lowercase letters or digits (the ID of the root that the
  /// OU is in). This string is followed by a second "-" dash and from 8 to 32
  /// additional lowercase letters or digits.
  /// </li>
  /// </ul>
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that you can retrieve the remaining results.
  ///
  /// Parameter [nextToken] :
  /// The parameter for receiving additional results if you receive a
  /// <code>NextToken</code> response in a previous request. A
  /// <code>NextToken</code> response indicates that more output is available.
  /// Set this parameter to the value of the previous call's
  /// <code>NextToken</code> response to indicate where the output should
  /// continue from.
  Future<ListChildrenResponse> listChildren({
    required ChildType childType,
    required String parentId,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      20,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.ListChildren'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ChildType': childType.value,
        'ParentId': parentId,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListChildrenResponse.fromJson(jsonResponse.body);
  }

  /// Lists the account creation requests that match the specified status that
  /// is currently being tracked for the organization.
  /// <note>
  /// When calling List* operations, always check the <code>NextToken</code>
  /// response parameter value, even if you receive an empty result set. These
  /// operations can occasionally return an empty set of results even when more
  /// results are available. Continue making requests until
  /// <code>NextToken</code> returns null. A null <code>NextToken</code> value
  /// indicates that you have retrieved all available results.
  /// </note>
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that you can retrieve the remaining results.
  ///
  /// Parameter [nextToken] :
  /// The parameter for receiving additional results if you receive a
  /// <code>NextToken</code> response in a previous request. A
  /// <code>NextToken</code> response indicates that more output is available.
  /// Set this parameter to the value of the previous call's
  /// <code>NextToken</code> response to indicate where the output should
  /// continue from.
  ///
  /// Parameter [states] :
  /// A list of one or more states that you want included in the response. If
  /// this parameter isn't present, all requests are included in the response.
  Future<ListCreateAccountStatusResponse> listCreateAccountStatus({
    int? maxResults,
    String? nextToken,
    List<CreateAccountState>? states,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      20,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.ListCreateAccountStatus'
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
        if (states != null) 'States': states.map((e) => e.value).toList(),
      },
    );

    return ListCreateAccountStatusResponse.fromJson(jsonResponse.body);
  }

  /// Lists the Amazon Web Services accounts that are designated as delegated
  /// administrators in this organization.
  ///
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that you can retrieve the remaining results.
  ///
  /// Parameter [nextToken] :
  /// The parameter for receiving additional results if you receive a
  /// <code>NextToken</code> response in a previous request. A
  /// <code>NextToken</code> response indicates that more output is available.
  /// Set this parameter to the value of the previous call's
  /// <code>NextToken</code> response to indicate where the output should
  /// continue from.
  ///
  /// Parameter [servicePrincipal] :
  /// Specifies a service principal name. If specified, then the operation lists
  /// the delegated administrators only for the specified service.
  ///
  /// If you don't specify a service principal, the operation lists all
  /// delegated administrators for all services in your organization.
  Future<ListDelegatedAdministratorsResponse> listDelegatedAdministrators({
    int? maxResults,
    String? nextToken,
    String? servicePrincipal,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      20,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.ListDelegatedAdministrators'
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
        if (servicePrincipal != null) 'ServicePrincipal': servicePrincipal,
      },
    );

    return ListDelegatedAdministratorsResponse.fromJson(jsonResponse.body);
  }

  /// List the Amazon Web Services services for which the specified account is a
  /// delegated administrator.
  ///
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AccountNotFoundException].
  /// May throw [AccountNotRegisteredException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [accountId] :
  /// The account ID number of a delegated administrator account in the
  /// organization.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that you can retrieve the remaining results.
  ///
  /// Parameter [nextToken] :
  /// The parameter for receiving additional results if you receive a
  /// <code>NextToken</code> response in a previous request. A
  /// <code>NextToken</code> response indicates that more output is available.
  /// Set this parameter to the value of the previous call's
  /// <code>NextToken</code> response to indicate where the output should
  /// continue from.
  Future<ListDelegatedServicesForAccountResponse>
      listDelegatedServicesForAccount({
    required String accountId,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      20,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target':
          'AWSOrganizationsV20161128.ListDelegatedServicesForAccount'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AccountId': accountId,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListDelegatedServicesForAccountResponse.fromJson(jsonResponse.body);
  }

  /// Lists all the validation errors on an <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_effective.html">effective
  /// policy</a> for a specified account and policy type.
  ///
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AccountNotFoundException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConstraintViolationException].
  /// May throw [EffectivePolicyNotFoundException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [accountId] :
  /// The ID of the account that you want details about. Specifying an
  /// organization root or organizational unit (OU) as the target is not
  /// supported.
  ///
  /// Parameter [policyType] :
  /// The type of policy that you want information about. You can specify one of
  /// the following values:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_declarative.html">DECLARATIVE_POLICY_EC2</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_backup.html">BACKUP_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_tag-policies.html">TAG_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_chatbot.html">CHATBOT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_ai-opt-out.html">AISERVICES_OPT_OUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_security_hub.html">SECURITYHUB_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_upgrade_rollout.html">UPGRADE_ROLLOUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_inspector.html">INSPECTOR_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_bedrock.html">BEDROCK_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_s3.html">S3_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_network_security_director.html">NETWORK_SECURITY_DIRECTOR_POLICY</a>
  /// </li>
  /// </ul>
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that you can retrieve the remaining results.
  ///
  /// Parameter [nextToken] :
  /// The parameter for receiving additional results if you receive a
  /// <code>NextToken</code> response in a previous request. A
  /// <code>NextToken</code> response indicates that more output is available.
  /// Set this parameter to the value of the previous call's
  /// <code>NextToken</code> response to indicate where the output should
  /// continue from.
  Future<ListEffectivePolicyValidationErrorsResponse>
      listEffectivePolicyValidationErrors({
    required String accountId,
    required EffectivePolicyType policyType,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      20,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target':
          'AWSOrganizationsV20161128.ListEffectivePolicyValidationErrors'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AccountId': accountId,
        'PolicyType': policyType.value,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListEffectivePolicyValidationErrorsResponse.fromJson(
        jsonResponse.body);
  }

  /// Lists the recent handshakes that you have received.
  ///
  /// You can view <code>CANCELED</code>, <code>ACCEPTED</code>,
  /// <code>DECLINED</code>, or <code>EXPIRED</code> handshakes in API responses
  /// for 30 days before they are deleted.
  ///
  /// You can call this operation from any account in a organization.
  /// <note>
  /// When calling List* operations, always check the <code>NextToken</code>
  /// response parameter value, even if you receive an empty result set. These
  /// operations can occasionally return an empty set of results even when more
  /// results are available. Continue making requests until
  /// <code>NextToken</code> returns null. A null <code>NextToken</code> value
  /// indicates that you have retrieved all available results.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConcurrentModificationException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [filter] :
  /// A <code>HandshakeFilter</code> object. Contains the filer used to select
  /// the handshakes for an operation.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that you can retrieve the remaining results.
  ///
  /// Parameter [nextToken] :
  /// The parameter for receiving additional results if you receive a
  /// <code>NextToken</code> response in a previous request. A
  /// <code>NextToken</code> response indicates that more output is available.
  /// Set this parameter to the value of the previous call's
  /// <code>NextToken</code> response to indicate where the output should
  /// continue from.
  Future<ListHandshakesForAccountResponse> listHandshakesForAccount({
    HandshakeFilter? filter,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      20,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.ListHandshakesForAccount'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (filter != null) 'Filter': filter,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListHandshakesForAccountResponse.fromJson(jsonResponse.body);
  }

  /// Lists the recent handshakes that you have sent.
  ///
  /// You can view <code>CANCELED</code>, <code>ACCEPTED</code>,
  /// <code>DECLINED</code>, or <code>EXPIRED</code> handshakes in API responses
  /// for 30 days before they are deleted.
  ///
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  /// <note>
  /// When calling List* operations, always check the <code>NextToken</code>
  /// response parameter value, even if you receive an empty result set. These
  /// operations can occasionally return an empty set of results even when more
  /// results are available. Continue making requests until
  /// <code>NextToken</code> returns null. A null <code>NextToken</code> value
  /// indicates that you have retrieved all available results.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [filter] :
  /// A <code>HandshakeFilter</code> object. Contains the filer used to select
  /// the handshakes for an operation.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that you can retrieve the remaining results.
  ///
  /// Parameter [nextToken] :
  /// The parameter for receiving additional results if you receive a
  /// <code>NextToken</code> response in a previous request. A
  /// <code>NextToken</code> response indicates that more output is available.
  /// Set this parameter to the value of the previous call's
  /// <code>NextToken</code> response to indicate where the output should
  /// continue from.
  Future<ListHandshakesForOrganizationResponse> listHandshakesForOrganization({
    HandshakeFilter? filter,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      20,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.ListHandshakesForOrganization'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (filter != null) 'Filter': filter,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListHandshakesForOrganizationResponse.fromJson(jsonResponse.body);
  }

  /// Lists transfers that allow you to manage the specified responsibilities
  /// for another organization. This operation returns both transfer invitations
  /// and transfers.
  /// <note>
  /// When calling List* operations, always check the <code>NextToken</code>
  /// response parameter value, even if you receive an empty result set. These
  /// operations can occasionally return an empty set of results even when more
  /// results are available. Continue making requests until
  /// <code>NextToken</code> returns null. A null <code>NextToken</code> value
  /// indicates that you have retrieved all available results.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [ResponsibilityTransferNotFoundException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [type] :
  /// The type of responsibility. Currently, only <code>BILLING</code> is
  /// supported.
  ///
  /// Parameter [id] :
  /// ID for the transfer.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that you can retrieve the remaining results.
  ///
  /// Parameter [nextToken] :
  /// The parameter for receiving additional results if you receive a
  /// <code>NextToken</code> response in a previous request. A
  /// <code>NextToken</code> response indicates that more output is available.
  /// Set this parameter to the value of the previous call's
  /// <code>NextToken</code> response to indicate where the output should
  /// continue from.
  Future<ListInboundResponsibilityTransfersResponse>
      listInboundResponsibilityTransfers({
    required ResponsibilityTransferType type,
    String? id,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      20,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target':
          'AWSOrganizationsV20161128.ListInboundResponsibilityTransfers'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Type': type.value,
        if (id != null) 'Id': id,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListInboundResponsibilityTransfersResponse.fromJson(
        jsonResponse.body);
  }

  /// Lists the organizational units (OUs) in a parent organizational unit or
  /// root.
  /// <note>
  /// When calling List* operations, always check the <code>NextToken</code>
  /// response parameter value, even if you receive an empty result set. These
  /// operations can occasionally return an empty set of results even when more
  /// results are available. Continue making requests until
  /// <code>NextToken</code> returns null. A null <code>NextToken</code> value
  /// indicates that you have retrieved all available results.
  /// </note>
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [InvalidInputException].
  /// May throw [ParentNotFoundException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [parentId] :
  /// ID for the root or OU whose child OUs you want to list.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a
  /// parent ID string requires one of the following:
  ///
  /// <ul>
  /// <li>
  /// <b>Root</b> - A string that begins with "r-" followed by from 4 to 32
  /// lowercase letters or digits.
  /// </li>
  /// <li>
  /// <b>Organizational unit (OU)</b> - A string that begins with "ou-" followed
  /// by from 4 to 32 lowercase letters or digits (the ID of the root that the
  /// OU is in). This string is followed by a second "-" dash and from 8 to 32
  /// additional lowercase letters or digits.
  /// </li>
  /// </ul>
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that you can retrieve the remaining results.
  ///
  /// Parameter [nextToken] :
  /// The parameter for receiving additional results if you receive a
  /// <code>NextToken</code> response in a previous request. A
  /// <code>NextToken</code> response indicates that more output is available.
  /// Set this parameter to the value of the previous call's
  /// <code>NextToken</code> response to indicate where the output should
  /// continue from.
  Future<ListOrganizationalUnitsForParentResponse>
      listOrganizationalUnitsForParent({
    required String parentId,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      20,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target':
          'AWSOrganizationsV20161128.ListOrganizationalUnitsForParent'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ParentId': parentId,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListOrganizationalUnitsForParentResponse.fromJson(jsonResponse.body);
  }

  /// Lists transfers that allow an account outside your organization to manage
  /// the specified responsibilities for your organization. This operation
  /// returns both transfer invitations and transfers.
  /// <note>
  /// When calling List* operations, always check the <code>NextToken</code>
  /// response parameter value, even if you receive an empty result set. These
  /// operations can occasionally return an empty set of results even when more
  /// results are available. Continue making requests until
  /// <code>NextToken</code> returns null. A null <code>NextToken</code> value
  /// indicates that you have retrieved all available results.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [type] :
  /// The type of responsibility. Currently, only <code>BILLING</code> is
  /// supported.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that you can retrieve the remaining results.
  ///
  /// Parameter [nextToken] :
  /// The parameter for receiving additional results if you receive a
  /// <code>NextToken</code> response in a previous request. A
  /// <code>NextToken</code> response indicates that more output is available.
  /// Set this parameter to the value of the previous call's
  /// <code>NextToken</code> response to indicate where the output should
  /// continue from.
  Future<ListOutboundResponsibilityTransfersResponse>
      listOutboundResponsibilityTransfers({
    required ResponsibilityTransferType type,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      20,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target':
          'AWSOrganizationsV20161128.ListOutboundResponsibilityTransfers'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Type': type.value,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListOutboundResponsibilityTransfersResponse.fromJson(
        jsonResponse.body);
  }

  /// Lists the root or organizational units (OUs) that serve as the immediate
  /// parent of the specified child OU or account. This operation, along with
  /// <a>ListChildren</a> enables you to traverse the tree structure that makes
  /// up this root.
  /// <note>
  /// When calling List* operations, always check the <code>NextToken</code>
  /// response parameter value, even if you receive an empty result set. These
  /// operations can occasionally return an empty set of results even when more
  /// results are available. Continue making requests until
  /// <code>NextToken</code> returns null. A null <code>NextToken</code> value
  /// indicates that you have retrieved all available results.
  /// </note>
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  /// <note>
  /// In the current release, a child can have only a single parent.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ChildNotFoundException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [childId] :
  /// ID for the OU or account whose parent containers you want to list. Don't
  /// specify a root.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a
  /// child ID string requires one of the following:
  ///
  /// <ul>
  /// <li>
  /// <b>Account</b> - A string that consists of exactly 12 digits.
  /// </li>
  /// <li>
  /// <b>Organizational unit (OU)</b> - A string that begins with "ou-" followed
  /// by from 4 to 32 lowercase letters or digits (the ID of the root that
  /// contains the OU). This string is followed by a second "-" dash and from 8
  /// to 32 additional lowercase letters or digits.
  /// </li>
  /// </ul>
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that you can retrieve the remaining results.
  ///
  /// Parameter [nextToken] :
  /// The parameter for receiving additional results if you receive a
  /// <code>NextToken</code> response in a previous request. A
  /// <code>NextToken</code> response indicates that more output is available.
  /// Set this parameter to the value of the previous call's
  /// <code>NextToken</code> response to indicate where the output should
  /// continue from.
  Future<ListParentsResponse> listParents({
    required String childId,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      20,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.ListParents'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ChildId': childId,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListParentsResponse.fromJson(jsonResponse.body);
  }

  /// Retrieves the list of all policies in an organization of a specified type.
  /// <note>
  /// When calling List* operations, always check the <code>NextToken</code>
  /// response parameter value, even if you receive an empty result set. These
  /// operations can occasionally return an empty set of results even when more
  /// results are available. Continue making requests until
  /// <code>NextToken</code> returns null. A null <code>NextToken</code> value
  /// indicates that you have retrieved all available results.
  /// </note>
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [filter] :
  /// Specifies the type of policy that you want to include in the response. You
  /// must specify one of the following values:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scp.html">SERVICE_CONTROL_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_rcps.html">RESOURCE_CONTROL_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_declarative.html">DECLARATIVE_POLICY_EC2</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_backup.html">BACKUP_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_tag-policies.html">TAG_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_chatbot.html">CHATBOT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_ai-opt-out.html">AISERVICES_OPT_OUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_security_hub.html">SECURITYHUB_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_upgrade_rollout.html">UPGRADE_ROLLOUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_inspector.html">INSPECTOR_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_bedrock.html">BEDROCK_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_s3.html">S3_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_network_security_director.html">NETWORK_SECURITY_DIRECTOR_POLICY</a>
  /// </li>
  /// </ul>
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that you can retrieve the remaining results.
  ///
  /// Parameter [nextToken] :
  /// The parameter for receiving additional results if you receive a
  /// <code>NextToken</code> response in a previous request. A
  /// <code>NextToken</code> response indicates that more output is available.
  /// Set this parameter to the value of the previous call's
  /// <code>NextToken</code> response to indicate where the output should
  /// continue from.
  Future<ListPoliciesResponse> listPolicies({
    required PolicyType filter,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      20,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.ListPolicies'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Filter': filter.value,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListPoliciesResponse.fromJson(jsonResponse.body);
  }

  /// Lists the policies that are directly attached to the specified target
  /// root, organizational unit (OU), or account. You must specify the policy
  /// type that you want included in the returned list.
  /// <note>
  /// When calling List* operations, always check the <code>NextToken</code>
  /// response parameter value, even if you receive an empty result set. These
  /// operations can occasionally return an empty set of results even when more
  /// results are available. Continue making requests until
  /// <code>NextToken</code> returns null. A null <code>NextToken</code> value
  /// indicates that you have retrieved all available results.
  /// </note>
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TargetNotFoundException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [filter] :
  /// The type of policy that you want to include in the returned list. You must
  /// specify one of the following values:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scp.html">SERVICE_CONTROL_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_rcps.html">RESOURCE_CONTROL_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_declarative.html">DECLARATIVE_POLICY_EC2</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_backup.html">BACKUP_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_tag-policies.html">TAG_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_chatbot.html">CHATBOT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_ai-opt-out.html">AISERVICES_OPT_OUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_security_hub.html">SECURITYHUB_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_upgrade_rollout.html">UPGRADE_ROLLOUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_inspector.html">INSPECTOR_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_bedrock.html">BEDROCK_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_s3.html">S3_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_network_security_director.html">NETWORK_SECURITY_DIRECTOR_POLICY</a>
  /// </li>
  /// </ul>
  ///
  /// Parameter [targetId] :
  /// ID for the root, organizational unit, or account whose policies you want
  /// to list.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a
  /// target ID string requires one of the following:
  ///
  /// <ul>
  /// <li>
  /// <b>Root</b> - A string that begins with "r-" followed by from 4 to 32
  /// lowercase letters or digits.
  /// </li>
  /// <li>
  /// <b>Account</b> - A string that consists of exactly 12 digits.
  /// </li>
  /// <li>
  /// <b>Organizational unit (OU)</b> - A string that begins with "ou-" followed
  /// by from 4 to 32 lowercase letters or digits (the ID of the root that the
  /// OU is in). This string is followed by a second "-" dash and from 8 to 32
  /// additional lowercase letters or digits.
  /// </li>
  /// </ul>
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that you can retrieve the remaining results.
  ///
  /// Parameter [nextToken] :
  /// The parameter for receiving additional results if you receive a
  /// <code>NextToken</code> response in a previous request. A
  /// <code>NextToken</code> response indicates that more output is available.
  /// Set this parameter to the value of the previous call's
  /// <code>NextToken</code> response to indicate where the output should
  /// continue from.
  Future<ListPoliciesForTargetResponse> listPoliciesForTarget({
    required PolicyType filter,
    required String targetId,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      20,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.ListPoliciesForTarget'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Filter': filter.value,
        'TargetId': targetId,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListPoliciesForTargetResponse.fromJson(jsonResponse.body);
  }

  /// Lists the roots that are defined in the current organization.
  /// <note>
  /// When calling List* operations, always check the <code>NextToken</code>
  /// response parameter value, even if you receive an empty result set. These
  /// operations can occasionally return an empty set of results even when more
  /// results are available. Continue making requests until
  /// <code>NextToken</code> returns null. A null <code>NextToken</code> value
  /// indicates that you have retrieved all available results.
  /// </note>
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  /// <note>
  /// Policy types can be enabled and disabled in roots. This is distinct from
  /// whether they're available in the organization. When you enable all
  /// features, you make policy types available for use in that organization.
  /// Individual policy types can then be enabled and disabled in a root. To see
  /// the availability of a policy type in an organization, use
  /// <a>DescribeOrganization</a>.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that you can retrieve the remaining results.
  ///
  /// Parameter [nextToken] :
  /// The parameter for receiving additional results if you receive a
  /// <code>NextToken</code> response in a previous request. A
  /// <code>NextToken</code> response indicates that more output is available.
  /// Set this parameter to the value of the previous call's
  /// <code>NextToken</code> response to indicate where the output should
  /// continue from.
  Future<ListRootsResponse> listRoots({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      20,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.ListRoots'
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

    return ListRootsResponse.fromJson(jsonResponse.body);
  }

  /// Lists tags that are attached to the specified resource.
  ///
  /// You can attach tags to the following resources in Organizations.
  ///
  /// <ul>
  /// <li>
  /// Amazon Web Services account
  /// </li>
  /// <li>
  /// Organization root
  /// </li>
  /// <li>
  /// Organizational unit (OU)
  /// </li>
  /// <li>
  /// Policy (any type)
  /// </li>
  /// </ul>
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TargetNotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [resourceId] :
  /// The ID of the resource with the tags to list.
  ///
  /// You can specify any of the following taggable resources.
  ///
  /// <ul>
  /// <li>
  /// Amazon Web Services account – specify the account ID number.
  /// </li>
  /// <li>
  /// Organizational unit – specify the OU ID that begins with <code>ou-</code>
  /// and looks similar to: <code>ou-<i>1a2b-34uvwxyz</i> </code>
  /// </li>
  /// <li>
  /// Root – specify the root ID that begins with <code>r-</code> and looks
  /// similar to: <code>r-<i>1a2b</i> </code>
  /// </li>
  /// <li>
  /// Policy – specify the policy ID that begins with <code>p-</code> andlooks
  /// similar to: <code>p-<i>12abcdefg3</i> </code>
  /// </li>
  /// </ul>
  ///
  /// Parameter [nextToken] :
  /// The parameter for receiving additional results if you receive a
  /// <code>NextToken</code> response in a previous request. A
  /// <code>NextToken</code> response indicates that more output is available.
  /// Set this parameter to the value of the previous call's
  /// <code>NextToken</code> response to indicate where the output should
  /// continue from.
  Future<ListTagsForResourceResponse> listTagsForResource({
    required String resourceId,
    String? nextToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.ListTagsForResource'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceId': resourceId,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListTagsForResourceResponse.fromJson(jsonResponse.body);
  }

  /// Lists all the roots, organizational units (OUs), and accounts that the
  /// specified policy is attached to.
  /// <note>
  /// When calling List* operations, always check the <code>NextToken</code>
  /// response parameter value, even if you receive an empty result set. These
  /// operations can occasionally return an empty set of results even when more
  /// results are available. Continue making requests until
  /// <code>NextToken</code> returns null. A null <code>NextToken</code> value
  /// indicates that you have retrieved all available results.
  /// </note>
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [InvalidInputException].
  /// May throw [PolicyNotFoundException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [policyId] :
  /// ID for the policy whose attachments you want to know.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a
  /// policy ID string requires "p-" followed by from 8 to 128 lowercase or
  /// uppercase letters, digits, or the underscore character (_).
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to return in the response. If more results
  /// exist than the specified <code>MaxResults</code> value, a token is
  /// included in the response so that you can retrieve the remaining results.
  ///
  /// Parameter [nextToken] :
  /// The parameter for receiving additional results if you receive a
  /// <code>NextToken</code> response in a previous request. A
  /// <code>NextToken</code> response indicates that more output is available.
  /// Set this parameter to the value of the previous call's
  /// <code>NextToken</code> response to indicate where the output should
  /// continue from.
  Future<ListTargetsForPolicyResponse> listTargetsForPolicy({
    required String policyId,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      20,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.ListTargetsForPolicy'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'PolicyId': policyId,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListTargetsForPolicyResponse.fromJson(jsonResponse.body);
  }

  /// Moves an account from its current source parent root or organizational
  /// unit (OU) to the specified destination parent root or OU.
  ///
  /// You can only call this operation from the management account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AccountNotFoundException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [DestinationParentNotFoundException].
  /// May throw [DuplicateAccountException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [SourceParentNotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [accountId] :
  /// ID for the account that you want to move.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for an
  /// account ID string requires exactly 12 digits.
  ///
  /// Parameter [destinationParentId] :
  /// ID for the root or organizational unit that you want to move the account
  /// to.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a
  /// parent ID string requires one of the following:
  ///
  /// <ul>
  /// <li>
  /// <b>Root</b> - A string that begins with "r-" followed by from 4 to 32
  /// lowercase letters or digits.
  /// </li>
  /// <li>
  /// <b>Organizational unit (OU)</b> - A string that begins with "ou-" followed
  /// by from 4 to 32 lowercase letters or digits (the ID of the root that the
  /// OU is in). This string is followed by a second "-" dash and from 8 to 32
  /// additional lowercase letters or digits.
  /// </li>
  /// </ul>
  ///
  /// Parameter [sourceParentId] :
  /// ID for the root or organizational unit that you want to move the account
  /// from.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a
  /// parent ID string requires one of the following:
  ///
  /// <ul>
  /// <li>
  /// <b>Root</b> - A string that begins with "r-" followed by from 4 to 32
  /// lowercase letters or digits.
  /// </li>
  /// <li>
  /// <b>Organizational unit (OU)</b> - A string that begins with "ou-" followed
  /// by from 4 to 32 lowercase letters or digits (the ID of the root that the
  /// OU is in). This string is followed by a second "-" dash and from 8 to 32
  /// additional lowercase letters or digits.
  /// </li>
  /// </ul>
  Future<void> moveAccount({
    required String accountId,
    required String destinationParentId,
    required String sourceParentId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.MoveAccount'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AccountId': accountId,
        'DestinationParentId': destinationParentId,
        'SourceParentId': sourceParentId,
      },
    );
  }

  /// Creates or updates a resource policy.
  ///
  /// You can only call this operation from the management account..
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [content] :
  /// If provided, the new content for the resource policy. The text must be
  /// correctly formatted JSON that complies with the syntax for the resource
  /// policy's type. For more information, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scps_syntax.html">SCP
  /// syntax</a> in the <i>Organizations User Guide</i>.
  ///
  /// Parameter [tags] :
  /// A list of tags that you want to attach to the newly created resource
  /// policy. For each tag in the list, you must specify both a tag key and a
  /// value. You can set the value to an empty string, but you can't set it to
  /// <code>null</code>. For more information about tagging, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_tagging.html">Tagging
  /// Organizations resources</a> in the Organizations User Guide.
  /// <note>
  /// Calls with tags apply to the initial creation of the resource policy,
  /// otherwise an exception is thrown. If any one of the tags is not valid or
  /// if you exceed the allowed number of tags for the resource policy, then the
  /// entire request fails and the resource policy is not created.
  /// </note>
  Future<PutResourcePolicyResponse> putResourcePolicy({
    required String content,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.PutResourcePolicy'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Content': content,
        if (tags != null) 'Tags': tags,
      },
    );

    return PutResourcePolicyResponse.fromJson(jsonResponse.body);
  }

  /// Enables the specified member account to administer the Organizations
  /// features of the specified Amazon Web Services service. It grants read-only
  /// access to Organizations service data. The account still requires IAM
  /// permissions to access and administer the Amazon Web Services service.
  ///
  /// You can run this action only for Amazon Web Services services that support
  /// this feature. For a current list of services that support it, see the
  /// column <i>Supports Delegated Administrator</i> in the table at <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services_list.html">Amazon
  /// Web Services Services that you can use with Organizations</a> in the
  /// <i>Organizations User Guide.</i>
  ///
  /// You can only call this operation from the management account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AccountAlreadyRegisteredException].
  /// May throw [AccountNotFoundException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [accountId] :
  /// The account ID number of the member account in the organization to
  /// register as a delegated administrator.
  ///
  /// Parameter [servicePrincipal] :
  /// The service principal of the Amazon Web Services service for which you
  /// want to make the member account a delegated administrator.
  Future<void> registerDelegatedAdministrator({
    required String accountId,
    required String servicePrincipal,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.RegisterDelegatedAdministrator'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AccountId': accountId,
        'ServicePrincipal': servicePrincipal,
      },
    );
  }

  /// Removes the specified account from the organization.
  ///
  /// The removed account becomes a standalone account that isn't a member of
  /// any organization. It's no longer subject to any policies and is
  /// responsible for its own bill payments. The organization's management
  /// account is no longer charged for any expenses accrued by the member
  /// account after it's removed from the organization.
  ///
  /// You can only call this operation from the management account. Member
  /// accounts can remove themselves with <a>LeaveOrganization</a> instead.
  ///
  /// When an account is removed from an organization, Organizations logs a
  /// membership event in CloudTrail. The event is an
  /// <code>AccountDepartedOrganization</code> event with
  /// <code>departureMethod:REMOVED</code> and <code>departureTime</code>. This
  /// event is available only in the management account's event history.
  /// <important>
  /// <ul>
  /// <li>
  /// You can remove an account from your organization only if the account is
  /// configured with the information required to operate as a standalone
  /// account. When you create an account in an organization using the
  /// Organizations console, API, or CLI commands, the information required of
  /// standalone accounts is <i>not</i> automatically collected. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_account-before-remove.html">Considerations
  /// before removing an account from an organization</a> in the
  /// <i>Organizations User Guide</i>.
  /// </li>
  /// <li>
  /// The account that you want to leave must not be a delegated administrator
  /// account for any Amazon Web Services service enabled for your organization.
  /// If the account is a delegated administrator, you must first change the
  /// delegated administrator account to another account that is remaining in
  /// the organization.
  /// </li>
  /// <li>
  /// After the account leaves the organization, all tags that were attached to
  /// the account object in the organization are deleted. Amazon Web Services
  /// accounts outside of an organization do not support tags.
  /// </li>
  /// </ul> </important>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AccountNotFoundException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [MasterCannotLeaveOrganizationException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [accountId] :
  /// ID for the member account that you want to remove from the organization.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for an
  /// account ID string requires exactly 12 digits.
  Future<void> removeAccountFromOrganization({
    required String accountId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.RemoveAccountFromOrganization'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AccountId': accountId,
      },
    );
  }

  /// Adds one or more tags to the specified resource.
  ///
  /// Currently, you can attach tags to the following resources in
  /// Organizations.
  ///
  /// <ul>
  /// <li>
  /// Amazon Web Services account
  /// </li>
  /// <li>
  /// Organization root
  /// </li>
  /// <li>
  /// Organizational unit (OU)
  /// </li>
  /// <li>
  /// Policy (any type)
  /// </li>
  /// </ul>
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TargetNotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [resourceId] :
  /// The ID of the resource to add a tag to.
  ///
  /// You can specify any of the following taggable resources.
  ///
  /// <ul>
  /// <li>
  /// Amazon Web Services account – specify the account ID number.
  /// </li>
  /// <li>
  /// Organizational unit – specify the OU ID that begins with <code>ou-</code>
  /// and looks similar to: <code>ou-<i>1a2b-34uvwxyz</i> </code>
  /// </li>
  /// <li>
  /// Root – specify the root ID that begins with <code>r-</code> and looks
  /// similar to: <code>r-<i>1a2b</i> </code>
  /// </li>
  /// <li>
  /// Policy – specify the policy ID that begins with <code>p-</code> andlooks
  /// similar to: <code>p-<i>12abcdefg3</i> </code>
  /// </li>
  /// </ul>
  ///
  /// Parameter [tags] :
  /// A list of tags to add to the specified resource.
  ///
  /// For each tag in the list, you must specify both a tag key and a value. The
  /// value can be an empty string, but you can't set it to <code>null</code>.
  /// <note>
  /// If any one of the tags is not valid or if you exceed the maximum allowed
  /// number of tags for a resource, then the entire request fails.
  /// </note>
  Future<void> tagResource({
    required String resourceId,
    required List<Tag> tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.TagResource'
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

  /// Ends a transfer. A <i>transfer</i> is an arrangement between two
  /// management accounts where one account designates the other with specified
  /// responsibilities for their organization.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [InvalidResponsibilityTransferTransitionException].
  /// May throw [ResponsibilityTransferAlreadyInStatusException].
  /// May throw [ResponsibilityTransferNotFoundException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [id] :
  /// ID for the transfer.
  ///
  /// Parameter [endTimestamp] :
  /// Timestamp when the responsibility transfer is to end.
  Future<TerminateResponsibilityTransferResponse>
      terminateResponsibilityTransfer({
    required String id,
    DateTime? endTimestamp,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target':
          'AWSOrganizationsV20161128.TerminateResponsibilityTransfer'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Id': id,
        if (endTimestamp != null)
          'EndTimestamp': unixTimestampToJson(endTimestamp),
      },
    );

    return TerminateResponsibilityTransferResponse.fromJson(jsonResponse.body);
  }

  /// Removes any tags with the specified keys from the specified resource.
  ///
  /// You can attach tags to the following resources in Organizations.
  ///
  /// <ul>
  /// <li>
  /// Amazon Web Services account
  /// </li>
  /// <li>
  /// Organization root
  /// </li>
  /// <li>
  /// Organizational unit (OU)
  /// </li>
  /// <li>
  /// Policy (any type)
  /// </li>
  /// </ul>
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [ServiceException].
  /// May throw [TargetNotFoundException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [resourceId] :
  /// The ID of the resource to remove a tag from.
  ///
  /// You can specify any of the following taggable resources.
  ///
  /// <ul>
  /// <li>
  /// Amazon Web Services account – specify the account ID number.
  /// </li>
  /// <li>
  /// Organizational unit – specify the OU ID that begins with <code>ou-</code>
  /// and looks similar to: <code>ou-<i>1a2b-34uvwxyz</i> </code>
  /// </li>
  /// <li>
  /// Root – specify the root ID that begins with <code>r-</code> and looks
  /// similar to: <code>r-<i>1a2b</i> </code>
  /// </li>
  /// <li>
  /// Policy – specify the policy ID that begins with <code>p-</code> andlooks
  /// similar to: <code>p-<i>12abcdefg3</i> </code>
  /// </li>
  /// </ul>
  ///
  /// Parameter [tagKeys] :
  /// The list of keys for tags to remove from the specified resource.
  Future<void> untagResource({
    required String resourceId,
    required List<String> tagKeys,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.UntagResource'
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

  /// Renames the specified organizational unit (OU). The ID and ARN don't
  /// change. The child OUs and accounts remain in place, and any attached
  /// policies of the OU remain attached.
  ///
  /// You can only call this operation from the management account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [DuplicateOrganizationalUnitException].
  /// May throw [InvalidInputException].
  /// May throw [OrganizationalUnitNotFoundException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  ///
  /// Parameter [organizationalUnitId] :
  /// ID for the OU that you want to rename. You can get the ID from the
  /// <a>ListOrganizationalUnitsForParent</a> operation.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for an
  /// organizational unit ID string requires "ou-" followed by from 4 to 32
  /// lowercase letters or digits (the ID of the root that contains the OU).
  /// This string is followed by a second "-" dash and from 8 to 32 additional
  /// lowercase letters or digits.
  ///
  /// Parameter [name] :
  /// The new name that you want to assign to the OU.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> that is
  /// used to validate this parameter is a string of any of the characters in
  /// the ASCII character range.
  Future<UpdateOrganizationalUnitResponse> updateOrganizationalUnit({
    required String organizationalUnitId,
    String? name,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.UpdateOrganizationalUnit'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'OrganizationalUnitId': organizationalUnitId,
        if (name != null) 'Name': name,
      },
    );

    return UpdateOrganizationalUnitResponse.fromJson(jsonResponse.body);
  }

  /// Updates an existing policy with a new name, description, or content. If
  /// you don't supply any parameter, that value remains unchanged. You can't
  /// change a policy's type.
  ///
  /// You can only call this operation from the management account or a member
  /// account that is a delegated administrator.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConstraintViolationException].
  /// May throw [DuplicatePolicyException].
  /// May throw [InvalidInputException].
  /// May throw [MalformedPolicyDocumentException].
  /// May throw [PolicyChangesInProgressException].
  /// May throw [PolicyNotFoundException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [policyId] :
  /// ID for the policy that you want to update.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a
  /// policy ID string requires "p-" followed by from 8 to 128 lowercase or
  /// uppercase letters, digits, or the underscore character (_).
  ///
  /// Parameter [content] :
  /// If provided, the new content for the policy. The text must be correctly
  /// formatted JSON that complies with the syntax for the policy's type. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scps_syntax.html">SCP
  /// syntax</a> in the <i>Organizations User Guide</i>.
  ///
  /// The maximum size of a policy document depends on the policy's type. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_reference_limits.html#min-max-values">Maximum
  /// and minimum values</a> in the <i>Organizations User Guide</i>.
  ///
  /// Parameter [description] :
  /// If provided, the new description for the policy.
  ///
  /// Parameter [name] :
  /// If provided, the new name for the policy.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> that is
  /// used to validate this parameter is a string of any of the characters in
  /// the ASCII character range.
  Future<UpdatePolicyResponse> updatePolicy({
    required String policyId,
    String? content,
    String? description,
    String? name,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.UpdatePolicy'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'PolicyId': policyId,
        if (content != null) 'Content': content,
        if (description != null) 'Description': description,
        if (name != null) 'Name': name,
      },
    );

    return UpdatePolicyResponse.fromJson(jsonResponse.body);
  }

  /// Updates a transfer. A <i>transfer</i> is the arrangement between two
  /// management accounts where one account designates the other with specified
  /// responsibilities for their organization.
  ///
  /// You can update the name assigned to a transfer.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [AWSOrganizationsNotInUseException].
  /// May throw [ConstraintViolationException].
  /// May throw [InvalidInputException].
  /// May throw [ResponsibilityTransferNotFoundException].
  /// May throw [ServiceException].
  /// May throw [TooManyRequestsException].
  /// May throw [UnsupportedAPIEndpointException].
  ///
  /// Parameter [id] :
  /// ID for the transfer.
  ///
  /// Parameter [name] :
  /// New name you want to assign to the transfer.
  Future<UpdateResponsibilityTransferResponse> updateResponsibilityTransfer({
    required String id,
    required String name,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSOrganizationsV20161128.UpdateResponsibilityTransfer'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Id': id,
        'Name': name,
      },
    );

    return UpdateResponsibilityTransferResponse.fromJson(jsonResponse.body);
  }
}

/// @nodoc
class AcceptHandshakeResponse {
  /// A <code>Handshake</code> object. Contains details for the handshake.
  final Handshake? handshake;

  AcceptHandshakeResponse({
    this.handshake,
  });

  factory AcceptHandshakeResponse.fromJson(Map<String, dynamic> json) {
    return AcceptHandshakeResponse(
      handshake: json['Handshake'] != null
          ? Handshake.fromJson(json['Handshake'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final handshake = this.handshake;
    return {
      if (handshake != null) 'Handshake': handshake,
    };
  }
}

/// @nodoc
class CancelHandshakeResponse {
  /// A <code>Handshake</code> object. Contains for the handshake that you
  /// canceled.
  final Handshake? handshake;

  CancelHandshakeResponse({
    this.handshake,
  });

  factory CancelHandshakeResponse.fromJson(Map<String, dynamic> json) {
    return CancelHandshakeResponse(
      handshake: json['Handshake'] != null
          ? Handshake.fromJson(json['Handshake'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final handshake = this.handshake;
    return {
      if (handshake != null) 'Handshake': handshake,
    };
  }
}

/// @nodoc
class CreateAccountResponse {
  /// A structure that contains details about the request to create an account.
  /// This response structure might not be fully populated when you first receive
  /// it because account creation is an asynchronous process. You can pass the
  /// returned <code>CreateAccountStatus</code> ID as a parameter to
  /// <a>DescribeCreateAccountStatus</a> to get status about the progress of the
  /// request at later times. You can also check the CloudTrail log for the
  /// <code>CreateAccountResult</code> event. For more information, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_security_incident-response.html">Logging
  /// and monitoring in Organizations</a> in the <i>Organizations User Guide</i>.
  final CreateAccountStatus? createAccountStatus;

  CreateAccountResponse({
    this.createAccountStatus,
  });

  factory CreateAccountResponse.fromJson(Map<String, dynamic> json) {
    return CreateAccountResponse(
      createAccountStatus: json['CreateAccountStatus'] != null
          ? CreateAccountStatus.fromJson(
              json['CreateAccountStatus'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final createAccountStatus = this.createAccountStatus;
    return {
      if (createAccountStatus != null)
        'CreateAccountStatus': createAccountStatus,
    };
  }
}

/// @nodoc
class CreateGovCloudAccountResponse {
  final CreateAccountStatus? createAccountStatus;

  CreateGovCloudAccountResponse({
    this.createAccountStatus,
  });

  factory CreateGovCloudAccountResponse.fromJson(Map<String, dynamic> json) {
    return CreateGovCloudAccountResponse(
      createAccountStatus: json['CreateAccountStatus'] != null
          ? CreateAccountStatus.fromJson(
              json['CreateAccountStatus'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final createAccountStatus = this.createAccountStatus;
    return {
      if (createAccountStatus != null)
        'CreateAccountStatus': createAccountStatus,
    };
  }
}

/// @nodoc
class CreateOrganizationResponse {
  /// A structure that contains details about the newly created organization.
  final Organization? organization;

  CreateOrganizationResponse({
    this.organization,
  });

  factory CreateOrganizationResponse.fromJson(Map<String, dynamic> json) {
    return CreateOrganizationResponse(
      organization: json['Organization'] != null
          ? Organization.fromJson(json['Organization'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final organization = this.organization;
    return {
      if (organization != null) 'Organization': organization,
    };
  }
}

/// @nodoc
class CreateOrganizationalUnitResponse {
  /// A structure that contains details about the newly created OU.
  final OrganizationalUnit? organizationalUnit;

  CreateOrganizationalUnitResponse({
    this.organizationalUnit,
  });

  factory CreateOrganizationalUnitResponse.fromJson(Map<String, dynamic> json) {
    return CreateOrganizationalUnitResponse(
      organizationalUnit: json['OrganizationalUnit'] != null
          ? OrganizationalUnit.fromJson(
              json['OrganizationalUnit'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final organizationalUnit = this.organizationalUnit;
    return {
      if (organizationalUnit != null) 'OrganizationalUnit': organizationalUnit,
    };
  }
}

/// @nodoc
class CreatePolicyResponse {
  /// A structure that contains details about the newly created policy.
  final Policy? policy;

  CreatePolicyResponse({
    this.policy,
  });

  factory CreatePolicyResponse.fromJson(Map<String, dynamic> json) {
    return CreatePolicyResponse(
      policy: json['Policy'] != null
          ? Policy.fromJson(json['Policy'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final policy = this.policy;
    return {
      if (policy != null) 'Policy': policy,
    };
  }
}

/// @nodoc
class DeclineHandshakeResponse {
  /// A <code>Handshake</code> object. Contains details for the declined
  /// handshake.
  final Handshake? handshake;

  DeclineHandshakeResponse({
    this.handshake,
  });

  factory DeclineHandshakeResponse.fromJson(Map<String, dynamic> json) {
    return DeclineHandshakeResponse(
      handshake: json['Handshake'] != null
          ? Handshake.fromJson(json['Handshake'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final handshake = this.handshake;
    return {
      if (handshake != null) 'Handshake': handshake,
    };
  }
}

/// @nodoc
class DescribeAccountResponse {
  /// A structure that contains information about the requested account.
  /// <important>
  /// The <code>Status</code> parameter in the API response will be retired on
  /// September 9, 2026. Although both the account <code>State</code> and account
  /// <code>Status</code> parameters are currently available in the Organizations
  /// APIs (<code>DescribeAccount</code>, <code>ListAccounts</code>,
  /// <code>ListAccountsForParent</code>), we recommend that you update your
  /// scripts or other code to use the <code>State</code> parameter instead of
  /// <code>Status</code> before September 9, 2026.
  /// </important>
  final Account? account;

  DescribeAccountResponse({
    this.account,
  });

  factory DescribeAccountResponse.fromJson(Map<String, dynamic> json) {
    return DescribeAccountResponse(
      account: json['Account'] != null
          ? Account.fromJson(json['Account'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final account = this.account;
    return {
      if (account != null) 'Account': account,
    };
  }
}

/// @nodoc
class DescribeCreateAccountStatusResponse {
  /// A structure that contains the current status of an account creation request.
  final CreateAccountStatus? createAccountStatus;

  DescribeCreateAccountStatusResponse({
    this.createAccountStatus,
  });

  factory DescribeCreateAccountStatusResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeCreateAccountStatusResponse(
      createAccountStatus: json['CreateAccountStatus'] != null
          ? CreateAccountStatus.fromJson(
              json['CreateAccountStatus'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final createAccountStatus = this.createAccountStatus;
    return {
      if (createAccountStatus != null)
        'CreateAccountStatus': createAccountStatus,
    };
  }
}

/// @nodoc
class DescribeEffectivePolicyResponse {
  /// The contents of the effective policy.
  final EffectivePolicy? effectivePolicy;

  DescribeEffectivePolicyResponse({
    this.effectivePolicy,
  });

  factory DescribeEffectivePolicyResponse.fromJson(Map<String, dynamic> json) {
    return DescribeEffectivePolicyResponse(
      effectivePolicy: json['EffectivePolicy'] != null
          ? EffectivePolicy.fromJson(
              json['EffectivePolicy'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final effectivePolicy = this.effectivePolicy;
    return {
      if (effectivePolicy != null) 'EffectivePolicy': effectivePolicy,
    };
  }
}

/// @nodoc
class DescribeHandshakeResponse {
  /// A <code>Handshake</code> object. Contains details for the handshake.
  final Handshake? handshake;

  DescribeHandshakeResponse({
    this.handshake,
  });

  factory DescribeHandshakeResponse.fromJson(Map<String, dynamic> json) {
    return DescribeHandshakeResponse(
      handshake: json['Handshake'] != null
          ? Handshake.fromJson(json['Handshake'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final handshake = this.handshake;
    return {
      if (handshake != null) 'Handshake': handshake,
    };
  }
}

/// @nodoc
class DescribeOrganizationResponse {
  /// A structure that contains information about the organization.
  /// <important>
  /// The <code>AvailablePolicyTypes</code> part of the response is deprecated,
  /// and you shouldn't use it in your apps. It doesn't include any policy type
  /// supported by Organizations other than SCPs. In the China (Ningxia) Region,
  /// no policy type is included. To determine which policy types are enabled in
  /// your organization, use the <code> <a>ListRoots</a> </code> operation.
  /// </important>
  final Organization? organization;

  DescribeOrganizationResponse({
    this.organization,
  });

  factory DescribeOrganizationResponse.fromJson(Map<String, dynamic> json) {
    return DescribeOrganizationResponse(
      organization: json['Organization'] != null
          ? Organization.fromJson(json['Organization'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final organization = this.organization;
    return {
      if (organization != null) 'Organization': organization,
    };
  }
}

/// @nodoc
class DescribeOrganizationalUnitResponse {
  /// A structure that contains details about the specified OU.
  final OrganizationalUnit? organizationalUnit;

  DescribeOrganizationalUnitResponse({
    this.organizationalUnit,
  });

  factory DescribeOrganizationalUnitResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeOrganizationalUnitResponse(
      organizationalUnit: json['OrganizationalUnit'] != null
          ? OrganizationalUnit.fromJson(
              json['OrganizationalUnit'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final organizationalUnit = this.organizationalUnit;
    return {
      if (organizationalUnit != null) 'OrganizationalUnit': organizationalUnit,
    };
  }
}

/// @nodoc
class DescribePolicyResponse {
  /// A structure that contains details about the specified policy.
  final Policy? policy;

  DescribePolicyResponse({
    this.policy,
  });

  factory DescribePolicyResponse.fromJson(Map<String, dynamic> json) {
    return DescribePolicyResponse(
      policy: json['Policy'] != null
          ? Policy.fromJson(json['Policy'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final policy = this.policy;
    return {
      if (policy != null) 'Policy': policy,
    };
  }
}

/// @nodoc
class DescribeResourcePolicyResponse {
  /// A structure that contains details about the resource policy.
  final ResourcePolicy? resourcePolicy;

  DescribeResourcePolicyResponse({
    this.resourcePolicy,
  });

  factory DescribeResourcePolicyResponse.fromJson(Map<String, dynamic> json) {
    return DescribeResourcePolicyResponse(
      resourcePolicy: json['ResourcePolicy'] != null
          ? ResourcePolicy.fromJson(
              json['ResourcePolicy'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final resourcePolicy = this.resourcePolicy;
    return {
      if (resourcePolicy != null) 'ResourcePolicy': resourcePolicy,
    };
  }
}

/// @nodoc
class DescribeResponsibilityTransferResponse {
  /// A <code>ResponsibilityTransfer</code> object. Contains details for a
  /// transfer.
  final ResponsibilityTransfer? responsibilityTransfer;

  DescribeResponsibilityTransferResponse({
    this.responsibilityTransfer,
  });

  factory DescribeResponsibilityTransferResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeResponsibilityTransferResponse(
      responsibilityTransfer: json['ResponsibilityTransfer'] != null
          ? ResponsibilityTransfer.fromJson(
              json['ResponsibilityTransfer'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final responsibilityTransfer = this.responsibilityTransfer;
    return {
      if (responsibilityTransfer != null)
        'ResponsibilityTransfer': responsibilityTransfer,
    };
  }
}

/// @nodoc
class DisablePolicyTypeResponse {
  /// A structure that shows the root with the updated list of enabled policy
  /// types.
  final Root? root;

  DisablePolicyTypeResponse({
    this.root,
  });

  factory DisablePolicyTypeResponse.fromJson(Map<String, dynamic> json) {
    return DisablePolicyTypeResponse(
      root: json['Root'] != null
          ? Root.fromJson(json['Root'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final root = this.root;
    return {
      if (root != null) 'Root': root,
    };
  }
}

/// @nodoc
class EnableAllFeaturesResponse {
  /// A structure that contains details about the handshake created to support
  /// this request to enable all features in the organization.
  final Handshake? handshake;

  EnableAllFeaturesResponse({
    this.handshake,
  });

  factory EnableAllFeaturesResponse.fromJson(Map<String, dynamic> json) {
    return EnableAllFeaturesResponse(
      handshake: json['Handshake'] != null
          ? Handshake.fromJson(json['Handshake'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final handshake = this.handshake;
    return {
      if (handshake != null) 'Handshake': handshake,
    };
  }
}

/// @nodoc
class EnablePolicyTypeResponse {
  /// A structure that shows the root with the updated list of enabled policy
  /// types.
  final Root? root;

  EnablePolicyTypeResponse({
    this.root,
  });

  factory EnablePolicyTypeResponse.fromJson(Map<String, dynamic> json) {
    return EnablePolicyTypeResponse(
      root: json['Root'] != null
          ? Root.fromJson(json['Root'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final root = this.root;
    return {
      if (root != null) 'Root': root,
    };
  }
}

/// @nodoc
class InviteAccountToOrganizationResponse {
  /// A structure that contains details about the handshake that is created to
  /// support this invitation request.
  final Handshake? handshake;

  InviteAccountToOrganizationResponse({
    this.handshake,
  });

  factory InviteAccountToOrganizationResponse.fromJson(
      Map<String, dynamic> json) {
    return InviteAccountToOrganizationResponse(
      handshake: json['Handshake'] != null
          ? Handshake.fromJson(json['Handshake'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final handshake = this.handshake;
    return {
      if (handshake != null) 'Handshake': handshake,
    };
  }
}

/// @nodoc
class InviteOrganizationToTransferResponsibilityResponse {
  final Handshake? handshake;

  InviteOrganizationToTransferResponsibilityResponse({
    this.handshake,
  });

  factory InviteOrganizationToTransferResponsibilityResponse.fromJson(
      Map<String, dynamic> json) {
    return InviteOrganizationToTransferResponsibilityResponse(
      handshake: json['Handshake'] != null
          ? Handshake.fromJson(json['Handshake'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final handshake = this.handshake;
    return {
      if (handshake != null) 'Handshake': handshake,
    };
  }
}

/// @nodoc
class ListAccountsResponse {
  /// A list of objects in the organization.
  /// <important>
  /// The <code>Status</code> parameter in the API response will be retired on
  /// September 9, 2026. Although both the account <code>State</code> and account
  /// <code>Status</code> parameters are currently available in the Organizations
  /// APIs (<code>DescribeAccount</code>, <code>ListAccounts</code>,
  /// <code>ListAccountsForParent</code>), we recommend that you update your
  /// scripts or other code to use the <code>State</code> parameter instead of
  /// <code>Status</code> before September 9, 2026.
  /// </important>
  final List<Account>? accounts;

  /// If present, indicates that more output is available than is included in the
  /// current response. Use this value in the <code>NextToken</code> request
  /// parameter in a subsequent call to the operation to get the next part of the
  /// output. You should repeat this until the <code>NextToken</code> response
  /// element comes back as <code>null</code>.
  final String? nextToken;

  ListAccountsResponse({
    this.accounts,
    this.nextToken,
  });

  factory ListAccountsResponse.fromJson(Map<String, dynamic> json) {
    return ListAccountsResponse(
      accounts: (json['Accounts'] as List?)
          ?.nonNulls
          .map((e) => Account.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accounts = this.accounts;
    final nextToken = this.nextToken;
    return {
      if (accounts != null) 'Accounts': accounts,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAccountsForParentResponse {
  /// A list of the accounts in the specified root or OU.
  /// <important>
  /// The <code>Status</code> parameter in the API response will be retired on
  /// September 9, 2026. Although both the account <code>State</code> and account
  /// <code>Status</code> parameters are currently available in the Organizations
  /// APIs (<code>DescribeAccount</code>, <code>ListAccounts</code>,
  /// <code>ListAccountsForParent</code>), we recommend that you update your
  /// scripts or other code to use the <code>State</code> parameter instead of
  /// <code>Status</code> before September 9, 2026.
  /// </important>
  final List<Account>? accounts;

  /// If present, indicates that more output is available than is included in the
  /// current response. Use this value in the <code>NextToken</code> request
  /// parameter in a subsequent call to the operation to get the next part of the
  /// output. You should repeat this until the <code>NextToken</code> response
  /// element comes back as <code>null</code>.
  final String? nextToken;

  ListAccountsForParentResponse({
    this.accounts,
    this.nextToken,
  });

  factory ListAccountsForParentResponse.fromJson(Map<String, dynamic> json) {
    return ListAccountsForParentResponse(
      accounts: (json['Accounts'] as List?)
          ?.nonNulls
          .map((e) => Account.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accounts = this.accounts;
    final nextToken = this.nextToken;
    return {
      if (accounts != null) 'Accounts': accounts,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAccountsWithInvalidEffectivePolicyResponse {
  /// The accounts in the organization which have an invalid effective policy for
  /// the specified policy type.
  final List<Account>? accounts;

  /// If present, indicates that more output is available than is included in the
  /// current response. Use this value in the <code>NextToken</code> request
  /// parameter in a subsequent call to the operation to get the next part of the
  /// output. You should repeat this until the <code>NextToken</code> response
  /// element comes back as <code>null</code>.
  final String? nextToken;

  /// The specified policy type. One of the following values:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_declarative.html">DECLARATIVE_POLICY_EC2</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_backup.html">BACKUP_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_tag-policies.html">TAG_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_chatbot.html">CHATBOT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_ai-opt-out.html">AISERVICES_OPT_OUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_security_hub.html">SECURITYHUB_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_upgrade_rollout.html">UPGRADE_ROLLOUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_inspector.html">INSPECTOR_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_bedrock.html">BEDROCK_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_s3.html">S3_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_network_security_director.html">NETWORK_SECURITY_DIRECTOR_POLICY</a>
  /// </li>
  /// </ul>
  final EffectivePolicyType? policyType;

  ListAccountsWithInvalidEffectivePolicyResponse({
    this.accounts,
    this.nextToken,
    this.policyType,
  });

  factory ListAccountsWithInvalidEffectivePolicyResponse.fromJson(
      Map<String, dynamic> json) {
    return ListAccountsWithInvalidEffectivePolicyResponse(
      accounts: (json['Accounts'] as List?)
          ?.nonNulls
          .map((e) => Account.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
      policyType:
          (json['PolicyType'] as String?)?.let(EffectivePolicyType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final accounts = this.accounts;
    final nextToken = this.nextToken;
    final policyType = this.policyType;
    return {
      if (accounts != null) 'Accounts': accounts,
      if (nextToken != null) 'NextToken': nextToken,
      if (policyType != null) 'PolicyType': policyType.value,
    };
  }
}

/// @nodoc
class ListAWSServiceAccessForOrganizationResponse {
  /// A list of the service principals for the services that are enabled to
  /// integrate with your organization. Each principal is a structure that
  /// includes the name and the date that it was enabled for integration with
  /// Organizations.
  final List<EnabledServicePrincipal>? enabledServicePrincipals;

  /// If present, indicates that more output is available than is included in the
  /// current response. Use this value in the <code>NextToken</code> request
  /// parameter in a subsequent call to the operation to get the next part of the
  /// output. You should repeat this until the <code>NextToken</code> response
  /// element comes back as <code>null</code>.
  final String? nextToken;

  ListAWSServiceAccessForOrganizationResponse({
    this.enabledServicePrincipals,
    this.nextToken,
  });

  factory ListAWSServiceAccessForOrganizationResponse.fromJson(
      Map<String, dynamic> json) {
    return ListAWSServiceAccessForOrganizationResponse(
      enabledServicePrincipals: (json['EnabledServicePrincipals'] as List?)
          ?.nonNulls
          .map((e) =>
              EnabledServicePrincipal.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final enabledServicePrincipals = this.enabledServicePrincipals;
    final nextToken = this.nextToken;
    return {
      if (enabledServicePrincipals != null)
        'EnabledServicePrincipals': enabledServicePrincipals,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListChildrenResponse {
  /// The list of children of the specified parent container.
  final List<Child>? children;

  /// If present, indicates that more output is available than is included in the
  /// current response. Use this value in the <code>NextToken</code> request
  /// parameter in a subsequent call to the operation to get the next part of the
  /// output. You should repeat this until the <code>NextToken</code> response
  /// element comes back as <code>null</code>.
  final String? nextToken;

  ListChildrenResponse({
    this.children,
    this.nextToken,
  });

  factory ListChildrenResponse.fromJson(Map<String, dynamic> json) {
    return ListChildrenResponse(
      children: (json['Children'] as List?)
          ?.nonNulls
          .map((e) => Child.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final children = this.children;
    final nextToken = this.nextToken;
    return {
      if (children != null) 'Children': children,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListCreateAccountStatusResponse {
  /// A list of objects with details about the requests. Certain elements, such as
  /// the accountId number, are present in the output only after the account has
  /// been successfully created.
  final List<CreateAccountStatus>? createAccountStatuses;

  /// If present, indicates that more output is available than is included in the
  /// current response. Use this value in the <code>NextToken</code> request
  /// parameter in a subsequent call to the operation to get the next part of the
  /// output. You should repeat this until the <code>NextToken</code> response
  /// element comes back as <code>null</code>.
  final String? nextToken;

  ListCreateAccountStatusResponse({
    this.createAccountStatuses,
    this.nextToken,
  });

  factory ListCreateAccountStatusResponse.fromJson(Map<String, dynamic> json) {
    return ListCreateAccountStatusResponse(
      createAccountStatuses: (json['CreateAccountStatuses'] as List?)
          ?.nonNulls
          .map((e) => CreateAccountStatus.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final createAccountStatuses = this.createAccountStatuses;
    final nextToken = this.nextToken;
    return {
      if (createAccountStatuses != null)
        'CreateAccountStatuses': createAccountStatuses,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListDelegatedAdministratorsResponse {
  /// The list of delegated administrators in your organization.
  final List<DelegatedAdministrator>? delegatedAdministrators;

  /// If present, indicates that more output is available than is included in the
  /// current response. Use this value in the <code>NextToken</code> request
  /// parameter in a subsequent call to the operation to get the next part of the
  /// output. You should repeat this until the <code>NextToken</code> response
  /// element comes back as <code>null</code>.
  final String? nextToken;

  ListDelegatedAdministratorsResponse({
    this.delegatedAdministrators,
    this.nextToken,
  });

  factory ListDelegatedAdministratorsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListDelegatedAdministratorsResponse(
      delegatedAdministrators: (json['DelegatedAdministrators'] as List?)
          ?.nonNulls
          .map(
              (e) => DelegatedAdministrator.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final delegatedAdministrators = this.delegatedAdministrators;
    final nextToken = this.nextToken;
    return {
      if (delegatedAdministrators != null)
        'DelegatedAdministrators': delegatedAdministrators,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListDelegatedServicesForAccountResponse {
  /// The services for which the account is a delegated administrator.
  final List<DelegatedService>? delegatedServices;

  /// If present, indicates that more output is available than is included in the
  /// current response. Use this value in the <code>NextToken</code> request
  /// parameter in a subsequent call to the operation to get the next part of the
  /// output. You should repeat this until the <code>NextToken</code> response
  /// element comes back as <code>null</code>.
  final String? nextToken;

  ListDelegatedServicesForAccountResponse({
    this.delegatedServices,
    this.nextToken,
  });

  factory ListDelegatedServicesForAccountResponse.fromJson(
      Map<String, dynamic> json) {
    return ListDelegatedServicesForAccountResponse(
      delegatedServices: (json['DelegatedServices'] as List?)
          ?.nonNulls
          .map((e) => DelegatedService.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final delegatedServices = this.delegatedServices;
    final nextToken = this.nextToken;
    return {
      if (delegatedServices != null) 'DelegatedServices': delegatedServices,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListEffectivePolicyValidationErrorsResponse {
  /// The ID of the specified account.
  final String? accountId;

  /// The <code>EffectivePolicyValidationError</code> object contains details
  /// about the validation errors that occurred when generating or enforcing an
  /// effective policy, such as which policies contributed to the error and
  /// location of the error.
  final List<EffectivePolicyValidationError>? effectivePolicyValidationErrors;

  /// The time when the latest effective policy was generated for the specified
  /// account.
  final DateTime? evaluationTimestamp;

  /// If present, indicates that more output is available than is included in the
  /// current response. Use this value in the <code>NextToken</code> request
  /// parameter in a subsequent call to the operation to get the next part of the
  /// output. You should repeat this until the <code>NextToken</code> response
  /// element comes back as <code>null</code>.
  final String? nextToken;

  /// The path in the organization where the specified account exists.
  final String? path;

  /// The specified policy type. One of the following values:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_declarative.html">DECLARATIVE_POLICY_EC2</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_backup.html">BACKUP_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_tag-policies.html">TAG_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_chatbot.html">CHATBOT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_ai-opt-out.html">AISERVICES_OPT_OUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_security_hub.html">SECURITYHUB_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_upgrade_rollout.html">UPGRADE_ROLLOUT_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_inspector.html">INSPECTOR_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_bedrock.html">BEDROCK_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_s3.html">S3_POLICY</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_network_security_director.html">NETWORK_SECURITY_DIRECTOR_POLICY</a>
  /// </li>
  /// </ul>
  final EffectivePolicyType? policyType;

  ListEffectivePolicyValidationErrorsResponse({
    this.accountId,
    this.effectivePolicyValidationErrors,
    this.evaluationTimestamp,
    this.nextToken,
    this.path,
    this.policyType,
  });

  factory ListEffectivePolicyValidationErrorsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListEffectivePolicyValidationErrorsResponse(
      accountId: json['AccountId'] as String?,
      effectivePolicyValidationErrors:
          (json['EffectivePolicyValidationErrors'] as List?)
              ?.nonNulls
              .map((e) => EffectivePolicyValidationError.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      evaluationTimestamp: timeStampFromJson(json['EvaluationTimestamp']),
      nextToken: json['NextToken'] as String?,
      path: json['Path'] as String?,
      policyType:
          (json['PolicyType'] as String?)?.let(EffectivePolicyType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final accountId = this.accountId;
    final effectivePolicyValidationErrors =
        this.effectivePolicyValidationErrors;
    final evaluationTimestamp = this.evaluationTimestamp;
    final nextToken = this.nextToken;
    final path = this.path;
    final policyType = this.policyType;
    return {
      if (accountId != null) 'AccountId': accountId,
      if (effectivePolicyValidationErrors != null)
        'EffectivePolicyValidationErrors': effectivePolicyValidationErrors,
      if (evaluationTimestamp != null)
        'EvaluationTimestamp': unixTimestampToJson(evaluationTimestamp),
      if (nextToken != null) 'NextToken': nextToken,
      if (path != null) 'Path': path,
      if (policyType != null) 'PolicyType': policyType.value,
    };
  }
}

/// @nodoc
class ListHandshakesForAccountResponse {
  /// An array of <code>Handshake</code>objects. Contains details for a handshake.
  final List<Handshake>? handshakes;

  /// If present, indicates that more output is available than is included in the
  /// current response. Use this value in the <code>NextToken</code> request
  /// parameter in a subsequent call to the operation to get the next part of the
  /// output. You should repeat this until the <code>NextToken</code> response
  /// element comes back as <code>null</code>.
  final String? nextToken;

  ListHandshakesForAccountResponse({
    this.handshakes,
    this.nextToken,
  });

  factory ListHandshakesForAccountResponse.fromJson(Map<String, dynamic> json) {
    return ListHandshakesForAccountResponse(
      handshakes: (json['Handshakes'] as List?)
          ?.nonNulls
          .map((e) => Handshake.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final handshakes = this.handshakes;
    final nextToken = this.nextToken;
    return {
      if (handshakes != null) 'Handshakes': handshakes,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListHandshakesForOrganizationResponse {
  /// An array of <code>Handshake</code>objects. Contains details for a handshake.
  final List<Handshake>? handshakes;

  /// If present, indicates that more output is available than is included in the
  /// current response. Use this value in the <code>NextToken</code> request
  /// parameter in a subsequent call to the operation to get the next part of the
  /// output. You should repeat this until the <code>NextToken</code> response
  /// element comes back as <code>null</code>.
  final String? nextToken;

  ListHandshakesForOrganizationResponse({
    this.handshakes,
    this.nextToken,
  });

  factory ListHandshakesForOrganizationResponse.fromJson(
      Map<String, dynamic> json) {
    return ListHandshakesForOrganizationResponse(
      handshakes: (json['Handshakes'] as List?)
          ?.nonNulls
          .map((e) => Handshake.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final handshakes = this.handshakes;
    final nextToken = this.nextToken;
    return {
      if (handshakes != null) 'Handshakes': handshakes,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListInboundResponsibilityTransfersResponse {
  /// If present, indicates that more output is available than is included in the
  /// current response. Use this value in the <code>NextToken</code> request
  /// parameter in a subsequent call to the operation to get the next part of the
  /// output. You should repeat this until the <code>NextToken</code> response
  /// element comes back as <code>null</code>.
  final String? nextToken;

  /// A <code>ResponsibilityTransfers</code> object. Contains details for a
  /// transfer.
  final List<ResponsibilityTransfer>? responsibilityTransfers;

  ListInboundResponsibilityTransfersResponse({
    this.nextToken,
    this.responsibilityTransfers,
  });

  factory ListInboundResponsibilityTransfersResponse.fromJson(
      Map<String, dynamic> json) {
    return ListInboundResponsibilityTransfersResponse(
      nextToken: json['NextToken'] as String?,
      responsibilityTransfers: (json['ResponsibilityTransfers'] as List?)
          ?.nonNulls
          .map(
              (e) => ResponsibilityTransfer.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final responsibilityTransfers = this.responsibilityTransfers;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (responsibilityTransfers != null)
        'ResponsibilityTransfers': responsibilityTransfers,
    };
  }
}

/// @nodoc
class ListOrganizationalUnitsForParentResponse {
  /// If present, indicates that more output is available than is included in the
  /// current response. Use this value in the <code>NextToken</code> request
  /// parameter in a subsequent call to the operation to get the next part of the
  /// output. You should repeat this until the <code>NextToken</code> response
  /// element comes back as <code>null</code>.
  final String? nextToken;

  /// A list of the OUs in the specified root or parent OU.
  final List<OrganizationalUnit>? organizationalUnits;

  ListOrganizationalUnitsForParentResponse({
    this.nextToken,
    this.organizationalUnits,
  });

  factory ListOrganizationalUnitsForParentResponse.fromJson(
      Map<String, dynamic> json) {
    return ListOrganizationalUnitsForParentResponse(
      nextToken: json['NextToken'] as String?,
      organizationalUnits: (json['OrganizationalUnits'] as List?)
          ?.nonNulls
          .map((e) => OrganizationalUnit.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final organizationalUnits = this.organizationalUnits;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (organizationalUnits != null)
        'OrganizationalUnits': organizationalUnits,
    };
  }
}

/// @nodoc
class ListOutboundResponsibilityTransfersResponse {
  /// If present, indicates that more output is available than is included in the
  /// current response. Use this value in the <code>NextToken</code> request
  /// parameter in a subsequent call to the operation to get the next part of the
  /// output. You should repeat this until the <code>NextToken</code> response
  /// element comes back as <code>null</code>.
  final String? nextToken;

  /// An array of <code>ResponsibilityTransfer</code> objects. Contains details
  /// for a transfer.
  final List<ResponsibilityTransfer>? responsibilityTransfers;

  ListOutboundResponsibilityTransfersResponse({
    this.nextToken,
    this.responsibilityTransfers,
  });

  factory ListOutboundResponsibilityTransfersResponse.fromJson(
      Map<String, dynamic> json) {
    return ListOutboundResponsibilityTransfersResponse(
      nextToken: json['NextToken'] as String?,
      responsibilityTransfers: (json['ResponsibilityTransfers'] as List?)
          ?.nonNulls
          .map(
              (e) => ResponsibilityTransfer.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final responsibilityTransfers = this.responsibilityTransfers;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (responsibilityTransfers != null)
        'ResponsibilityTransfers': responsibilityTransfers,
    };
  }
}

/// @nodoc
class ListParentsResponse {
  /// If present, indicates that more output is available than is included in the
  /// current response. Use this value in the <code>NextToken</code> request
  /// parameter in a subsequent call to the operation to get the next part of the
  /// output. You should repeat this until the <code>NextToken</code> response
  /// element comes back as <code>null</code>.
  final String? nextToken;

  /// A list of parents for the specified child account or OU.
  final List<Parent>? parents;

  ListParentsResponse({
    this.nextToken,
    this.parents,
  });

  factory ListParentsResponse.fromJson(Map<String, dynamic> json) {
    return ListParentsResponse(
      nextToken: json['NextToken'] as String?,
      parents: (json['Parents'] as List?)
          ?.nonNulls
          .map((e) => Parent.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final parents = this.parents;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (parents != null) 'Parents': parents,
    };
  }
}

/// @nodoc
class ListPoliciesResponse {
  /// If present, indicates that more output is available than is included in the
  /// current response. Use this value in the <code>NextToken</code> request
  /// parameter in a subsequent call to the operation to get the next part of the
  /// output. You should repeat this until the <code>NextToken</code> response
  /// element comes back as <code>null</code>.
  final String? nextToken;

  /// A list of policies that match the filter criteria in the request. The output
  /// list doesn't include the policy contents. To see the content for a policy,
  /// see <a>DescribePolicy</a>.
  final List<PolicySummary>? policies;

  ListPoliciesResponse({
    this.nextToken,
    this.policies,
  });

  factory ListPoliciesResponse.fromJson(Map<String, dynamic> json) {
    return ListPoliciesResponse(
      nextToken: json['NextToken'] as String?,
      policies: (json['Policies'] as List?)
          ?.nonNulls
          .map((e) => PolicySummary.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final policies = this.policies;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (policies != null) 'Policies': policies,
    };
  }
}

/// @nodoc
class ListPoliciesForTargetResponse {
  /// If present, indicates that more output is available than is included in the
  /// current response. Use this value in the <code>NextToken</code> request
  /// parameter in a subsequent call to the operation to get the next part of the
  /// output. You should repeat this until the <code>NextToken</code> response
  /// element comes back as <code>null</code>.
  final String? nextToken;

  /// The list of policies that match the criteria in the request.
  final List<PolicySummary>? policies;

  ListPoliciesForTargetResponse({
    this.nextToken,
    this.policies,
  });

  factory ListPoliciesForTargetResponse.fromJson(Map<String, dynamic> json) {
    return ListPoliciesForTargetResponse(
      nextToken: json['NextToken'] as String?,
      policies: (json['Policies'] as List?)
          ?.nonNulls
          .map((e) => PolicySummary.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final policies = this.policies;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (policies != null) 'Policies': policies,
    };
  }
}

/// @nodoc
class ListRootsResponse {
  /// If present, indicates that more output is available than is included in the
  /// current response. Use this value in the <code>NextToken</code> request
  /// parameter in a subsequent call to the operation to get the next part of the
  /// output. You should repeat this until the <code>NextToken</code> response
  /// element comes back as <code>null</code>.
  final String? nextToken;

  /// A list of roots that are defined in an organization.
  final List<Root>? roots;

  ListRootsResponse({
    this.nextToken,
    this.roots,
  });

  factory ListRootsResponse.fromJson(Map<String, dynamic> json) {
    return ListRootsResponse(
      nextToken: json['NextToken'] as String?,
      roots: (json['Roots'] as List?)
          ?.nonNulls
          .map((e) => Root.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final roots = this.roots;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (roots != null) 'Roots': roots,
    };
  }
}

/// @nodoc
class ListTagsForResourceResponse {
  /// If present, indicates that more output is available than is included in the
  /// current response. Use this value in the <code>NextToken</code> request
  /// parameter in a subsequent call to the operation to get the next part of the
  /// output. You should repeat this until the <code>NextToken</code> response
  /// element comes back as <code>null</code>.
  final String? nextToken;

  /// The tags that are assigned to the resource.
  final List<Tag>? tags;

  ListTagsForResourceResponse({
    this.nextToken,
    this.tags,
  });

  factory ListTagsForResourceResponse.fromJson(Map<String, dynamic> json) {
    return ListTagsForResourceResponse(
      nextToken: json['NextToken'] as String?,
      tags: (json['Tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final tags = this.tags;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (tags != null) 'Tags': tags,
    };
  }
}

/// @nodoc
class ListTargetsForPolicyResponse {
  /// If present, indicates that more output is available than is included in the
  /// current response. Use this value in the <code>NextToken</code> request
  /// parameter in a subsequent call to the operation to get the next part of the
  /// output. You should repeat this until the <code>NextToken</code> response
  /// element comes back as <code>null</code>.
  final String? nextToken;

  /// A list of structures, each of which contains details about one of the
  /// entities to which the specified policy is attached.
  final List<PolicyTargetSummary>? targets;

  ListTargetsForPolicyResponse({
    this.nextToken,
    this.targets,
  });

  factory ListTargetsForPolicyResponse.fromJson(Map<String, dynamic> json) {
    return ListTargetsForPolicyResponse(
      nextToken: json['NextToken'] as String?,
      targets: (json['Targets'] as List?)
          ?.nonNulls
          .map((e) => PolicyTargetSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final targets = this.targets;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (targets != null) 'Targets': targets,
    };
  }
}

/// @nodoc
class PutResourcePolicyResponse {
  /// A structure that contains details about the resource policy.
  final ResourcePolicy? resourcePolicy;

  PutResourcePolicyResponse({
    this.resourcePolicy,
  });

  factory PutResourcePolicyResponse.fromJson(Map<String, dynamic> json) {
    return PutResourcePolicyResponse(
      resourcePolicy: json['ResourcePolicy'] != null
          ? ResourcePolicy.fromJson(
              json['ResourcePolicy'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final resourcePolicy = this.resourcePolicy;
    return {
      if (resourcePolicy != null) 'ResourcePolicy': resourcePolicy,
    };
  }
}

/// @nodoc
class TerminateResponsibilityTransferResponse {
  /// A <code>ResponsibilityTransfer</code> object. Contains details for a
  /// transfer.
  final ResponsibilityTransfer? responsibilityTransfer;

  TerminateResponsibilityTransferResponse({
    this.responsibilityTransfer,
  });

  factory TerminateResponsibilityTransferResponse.fromJson(
      Map<String, dynamic> json) {
    return TerminateResponsibilityTransferResponse(
      responsibilityTransfer: json['ResponsibilityTransfer'] != null
          ? ResponsibilityTransfer.fromJson(
              json['ResponsibilityTransfer'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final responsibilityTransfer = this.responsibilityTransfer;
    return {
      if (responsibilityTransfer != null)
        'ResponsibilityTransfer': responsibilityTransfer,
    };
  }
}

/// @nodoc
class UpdateOrganizationalUnitResponse {
  /// A structure that contains the details about the specified OU, including its
  /// new name.
  final OrganizationalUnit? organizationalUnit;

  UpdateOrganizationalUnitResponse({
    this.organizationalUnit,
  });

  factory UpdateOrganizationalUnitResponse.fromJson(Map<String, dynamic> json) {
    return UpdateOrganizationalUnitResponse(
      organizationalUnit: json['OrganizationalUnit'] != null
          ? OrganizationalUnit.fromJson(
              json['OrganizationalUnit'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final organizationalUnit = this.organizationalUnit;
    return {
      if (organizationalUnit != null) 'OrganizationalUnit': organizationalUnit,
    };
  }
}

/// @nodoc
class UpdatePolicyResponse {
  /// A structure that contains details about the updated policy, showing the
  /// requested changes.
  final Policy? policy;

  UpdatePolicyResponse({
    this.policy,
  });

  factory UpdatePolicyResponse.fromJson(Map<String, dynamic> json) {
    return UpdatePolicyResponse(
      policy: json['Policy'] != null
          ? Policy.fromJson(json['Policy'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final policy = this.policy;
    return {
      if (policy != null) 'Policy': policy,
    };
  }
}

/// @nodoc
class UpdateResponsibilityTransferResponse {
  final ResponsibilityTransfer? responsibilityTransfer;

  UpdateResponsibilityTransferResponse({
    this.responsibilityTransfer,
  });

  factory UpdateResponsibilityTransferResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdateResponsibilityTransferResponse(
      responsibilityTransfer: json['ResponsibilityTransfer'] != null
          ? ResponsibilityTransfer.fromJson(
              json['ResponsibilityTransfer'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final responsibilityTransfer = this.responsibilityTransfer;
    return {
      if (responsibilityTransfer != null)
        'ResponsibilityTransfer': responsibilityTransfer,
    };
  }
}

/// Contains details for a transfer. A <i>transfer</i> is the arrangement
/// between two management accounts where one account designates the other with
/// specified responsibilities for their organization.
///
/// @nodoc
class ResponsibilityTransfer {
  /// ID for the handshake of the transfer.
  final String? activeHandshakeId;

  /// Amazon Resource Name (ARN) for the transfer.
  final String? arn;

  /// Timestamp when the transfer ends.
  final DateTime? endTimestamp;

  /// ID for the transfer.
  final String? id;

  /// Name assigned to the transfer.
  final String? name;

  /// Account that allows another account external to its organization to manage
  /// the specified responsibilities for the organization.
  final TransferParticipant? source;

  /// Timestamp when the transfer starts.
  final DateTime? startTimestamp;

  /// Status for the transfer.
  final ResponsibilityTransferStatus? status;

  /// Account that manages the specified responsibilities for another
  /// organization.
  final TransferParticipant? target;

  /// The type of transfer. Currently, only <code>BILLING</code> is supported.
  final ResponsibilityTransferType? type;

  ResponsibilityTransfer({
    this.activeHandshakeId,
    this.arn,
    this.endTimestamp,
    this.id,
    this.name,
    this.source,
    this.startTimestamp,
    this.status,
    this.target,
    this.type,
  });

  factory ResponsibilityTransfer.fromJson(Map<String, dynamic> json) {
    return ResponsibilityTransfer(
      activeHandshakeId: json['ActiveHandshakeId'] as String?,
      arn: json['Arn'] as String?,
      endTimestamp: timeStampFromJson(json['EndTimestamp']),
      id: json['Id'] as String?,
      name: json['Name'] as String?,
      source: json['Source'] != null
          ? TransferParticipant.fromJson(json['Source'] as Map<String, dynamic>)
          : null,
      startTimestamp: timeStampFromJson(json['StartTimestamp']),
      status: (json['Status'] as String?)
          ?.let(ResponsibilityTransferStatus.fromString),
      target: json['Target'] != null
          ? TransferParticipant.fromJson(json['Target'] as Map<String, dynamic>)
          : null,
      type:
          (json['Type'] as String?)?.let(ResponsibilityTransferType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final activeHandshakeId = this.activeHandshakeId;
    final arn = this.arn;
    final endTimestamp = this.endTimestamp;
    final id = this.id;
    final name = this.name;
    final source = this.source;
    final startTimestamp = this.startTimestamp;
    final status = this.status;
    final target = this.target;
    final type = this.type;
    return {
      if (activeHandshakeId != null) 'ActiveHandshakeId': activeHandshakeId,
      if (arn != null) 'Arn': arn,
      if (endTimestamp != null)
        'EndTimestamp': unixTimestampToJson(endTimestamp),
      if (id != null) 'Id': id,
      if (name != null) 'Name': name,
      if (source != null) 'Source': source,
      if (startTimestamp != null)
        'StartTimestamp': unixTimestampToJson(startTimestamp),
      if (status != null) 'Status': status.value,
      if (target != null) 'Target': target,
      if (type != null) 'Type': type.value,
    };
  }
}

/// @nodoc
class ResponsibilityTransferType {
  static const billing = ResponsibilityTransferType._('BILLING');

  final String value;

  const ResponsibilityTransferType._(this.value);

  static const values = [billing];

  static ResponsibilityTransferType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResponsibilityTransferType._(value));

  @override
  bool operator ==(other) =>
      other is ResponsibilityTransferType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ResponsibilityTransferStatus {
  static const requested = ResponsibilityTransferStatus._('REQUESTED');
  static const declined = ResponsibilityTransferStatus._('DECLINED');
  static const canceled = ResponsibilityTransferStatus._('CANCELED');
  static const expired = ResponsibilityTransferStatus._('EXPIRED');
  static const accepted = ResponsibilityTransferStatus._('ACCEPTED');
  static const withdrawn = ResponsibilityTransferStatus._('WITHDRAWN');

  final String value;

  const ResponsibilityTransferStatus._(this.value);

  static const values = [
    requested,
    declined,
    canceled,
    expired,
    accepted,
    withdrawn
  ];

  static ResponsibilityTransferStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResponsibilityTransferStatus._(value));

  @override
  bool operator ==(other) =>
      other is ResponsibilityTransferStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains details for a participant in a transfer. A <i>transfer</i> is the
/// arrangement between two management accounts where one account designates the
/// other with specified responsibilities for their organization.
///
/// @nodoc
class TransferParticipant {
  /// Email address for the management account.
  final String? managementAccountEmail;

  /// ID for the management account.
  final String? managementAccountId;

  TransferParticipant({
    this.managementAccountEmail,
    this.managementAccountId,
  });

  factory TransferParticipant.fromJson(Map<String, dynamic> json) {
    return TransferParticipant(
      managementAccountEmail: json['ManagementAccountEmail'] as String?,
      managementAccountId: json['ManagementAccountId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final managementAccountEmail = this.managementAccountEmail;
    final managementAccountId = this.managementAccountId;
    return {
      if (managementAccountEmail != null)
        'ManagementAccountEmail': managementAccountEmail,
      if (managementAccountId != null)
        'ManagementAccountId': managementAccountId,
    };
  }
}

/// Contains rules to be applied to the affected accounts. Policies can be
/// attached directly to accounts, or to roots and OUs to affect all accounts in
/// those hierarchies.
///
/// @nodoc
class Policy {
  /// The text content of the policy.
  final String? content;

  /// A structure that contains additional details about the policy.
  final PolicySummary? policySummary;

  Policy({
    this.content,
    this.policySummary,
  });

  factory Policy.fromJson(Map<String, dynamic> json) {
    return Policy(
      content: json['Content'] as String?,
      policySummary: json['PolicySummary'] != null
          ? PolicySummary.fromJson(
              json['PolicySummary'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final content = this.content;
    final policySummary = this.policySummary;
    return {
      if (content != null) 'Content': content,
      if (policySummary != null) 'PolicySummary': policySummary,
    };
  }
}

/// Contains information about a policy, but does not include the content. To
/// see the content of a policy, see <a>DescribePolicy</a>.
///
/// @nodoc
class PolicySummary {
  /// The Amazon Resource Name (ARN) of the policy.
  ///
  /// For more information about ARNs in Organizations, see <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsorganizations.html#awsorganizations-resources-for-iam-policies">ARN
  /// Formats Supported by Organizations</a> in the <i>Amazon Web Services Service
  /// Authorization Reference</i>.
  final String? arn;

  /// A boolean value that indicates whether the specified policy is an Amazon Web
  /// Services managed policy. If true, then you can attach the policy to roots,
  /// OUs, or accounts, but you cannot edit it.
  final bool? awsManaged;

  /// The description of the policy.
  final String? description;

  /// The unique identifier (ID) of the policy.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a policy
  /// ID string requires "p-" followed by from 8 to 128 lowercase or uppercase
  /// letters, digits, or the underscore character (_).
  final String? id;

  /// The friendly name of the policy.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> that is used
  /// to validate this parameter is a string of any of the characters in the ASCII
  /// character range.
  final String? name;

  /// The type of policy.
  final PolicyType? type;

  PolicySummary({
    this.arn,
    this.awsManaged,
    this.description,
    this.id,
    this.name,
    this.type,
  });

  factory PolicySummary.fromJson(Map<String, dynamic> json) {
    return PolicySummary(
      arn: json['Arn'] as String?,
      awsManaged: json['AwsManaged'] as bool?,
      description: json['Description'] as String?,
      id: json['Id'] as String?,
      name: json['Name'] as String?,
      type: (json['Type'] as String?)?.let(PolicyType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final awsManaged = this.awsManaged;
    final description = this.description;
    final id = this.id;
    final name = this.name;
    final type = this.type;
    return {
      if (arn != null) 'Arn': arn,
      if (awsManaged != null) 'AwsManaged': awsManaged,
      if (description != null) 'Description': description,
      if (id != null) 'Id': id,
      if (name != null) 'Name': name,
      if (type != null) 'Type': type.value,
    };
  }
}

/// @nodoc
class PolicyType {
  static const serviceControlPolicy = PolicyType._('SERVICE_CONTROL_POLICY');
  static const resourceControlPolicy = PolicyType._('RESOURCE_CONTROL_POLICY');
  static const tagPolicy = PolicyType._('TAG_POLICY');
  static const backupPolicy = PolicyType._('BACKUP_POLICY');
  static const aiservicesOptOutPolicy =
      PolicyType._('AISERVICES_OPT_OUT_POLICY');
  static const chatbotPolicy = PolicyType._('CHATBOT_POLICY');
  static const declarativePolicyEc2 = PolicyType._('DECLARATIVE_POLICY_EC2');
  static const securityhubPolicy = PolicyType._('SECURITYHUB_POLICY');
  static const inspectorPolicy = PolicyType._('INSPECTOR_POLICY');
  static const upgradeRolloutPolicy = PolicyType._('UPGRADE_ROLLOUT_POLICY');
  static const bedrockPolicy = PolicyType._('BEDROCK_POLICY');
  static const s3Policy = PolicyType._('S3_POLICY');
  static const networkSecurityDirectorPolicy =
      PolicyType._('NETWORK_SECURITY_DIRECTOR_POLICY');

  final String value;

  const PolicyType._(this.value);

  static const values = [
    serviceControlPolicy,
    resourceControlPolicy,
    tagPolicy,
    backupPolicy,
    aiservicesOptOutPolicy,
    chatbotPolicy,
    declarativePolicyEc2,
    securityhubPolicy,
    inspectorPolicy,
    upgradeRolloutPolicy,
    bedrockPolicy,
    s3Policy,
    networkSecurityDirectorPolicy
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

/// Contains details about an organizational unit (OU). An OU is a container of
/// Amazon Web Services accounts within a root of an organization. Policies that
/// are attached to an OU apply to all accounts contained in that OU and in any
/// child OUs.
///
/// @nodoc
class OrganizationalUnit {
  /// The Amazon Resource Name (ARN) of this OU.
  ///
  /// For more information about ARNs in Organizations, see <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsorganizations.html#awsorganizations-resources-for-iam-policies">ARN
  /// Formats Supported by Organizations</a> in the <i>Amazon Web Services Service
  /// Authorization Reference</i>.
  final String? arn;

  /// The unique identifier (ID) associated with this OU. The ID is unique to the
  /// organization only.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for an
  /// organizational unit ID string requires "ou-" followed by from 4 to 32
  /// lowercase letters or digits (the ID of the root that contains the OU). This
  /// string is followed by a second "-" dash and from 8 to 32 additional
  /// lowercase letters or digits.
  final String? id;

  /// The friendly name of this OU.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> that is used
  /// to validate this parameter is a string of any of the characters in the ASCII
  /// character range.
  final String? name;

  /// The path in the organization where this OU exists.
  final String? path;

  OrganizationalUnit({
    this.arn,
    this.id,
    this.name,
    this.path,
  });

  factory OrganizationalUnit.fromJson(Map<String, dynamic> json) {
    return OrganizationalUnit(
      arn: json['Arn'] as String?,
      id: json['Id'] as String?,
      name: json['Name'] as String?,
      path: json['Path'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final id = this.id;
    final name = this.name;
    final path = this.path;
    return {
      if (arn != null) 'Arn': arn,
      if (id != null) 'Id': id,
      if (name != null) 'Name': name,
      if (path != null) 'Path': path,
    };
  }
}

/// A custom key-value pair associated with a resource within your organization.
///
/// You can attach tags to any of the following organization resources.
///
/// <ul>
/// <li>
/// Amazon Web Services account
/// </li>
/// <li>
/// Organizational unit (OU)
/// </li>
/// <li>
/// Organization root
/// </li>
/// <li>
/// Policy
/// </li>
/// </ul>
///
/// @nodoc
class Tag {
  /// The key identifier, or name, of the tag.
  final String key;

  /// The string value that's associated with the key of the tag. You can set the
  /// value of a tag to an empty string, but you can't set the value of a tag to
  /// null.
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

/// A structure that contains details about a resource policy.
///
/// @nodoc
class ResourcePolicy {
  /// The policy text of the resource policy.
  final String? content;

  /// A structure that contains resource policy ID and Amazon Resource Name (ARN).
  final ResourcePolicySummary? resourcePolicySummary;

  ResourcePolicy({
    this.content,
    this.resourcePolicySummary,
  });

  factory ResourcePolicy.fromJson(Map<String, dynamic> json) {
    return ResourcePolicy(
      content: json['Content'] as String?,
      resourcePolicySummary: json['ResourcePolicySummary'] != null
          ? ResourcePolicySummary.fromJson(
              json['ResourcePolicySummary'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final content = this.content;
    final resourcePolicySummary = this.resourcePolicySummary;
    return {
      if (content != null) 'Content': content,
      if (resourcePolicySummary != null)
        'ResourcePolicySummary': resourcePolicySummary,
    };
  }
}

/// A structure that contains resource policy ID and Amazon Resource Name (ARN).
///
/// @nodoc
class ResourcePolicySummary {
  /// The Amazon Resource Name (ARN) of the resource policy.
  final String? arn;

  /// The unique identifier (ID) of the resource policy.
  final String? id;

  ResourcePolicySummary({
    this.arn,
    this.id,
  });

  factory ResourcePolicySummary.fromJson(Map<String, dynamic> json) {
    return ResourcePolicySummary(
      arn: json['Arn'] as String?,
      id: json['Id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final id = this.id;
    return {
      if (arn != null) 'Arn': arn,
      if (id != null) 'Id': id,
    };
  }
}

/// Contains information about a root, OU, or account that a policy is attached
/// to.
///
/// @nodoc
class PolicyTargetSummary {
  /// The Amazon Resource Name (ARN) of the policy target.
  ///
  /// For more information about ARNs in Organizations, see <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsorganizations.html#awsorganizations-resources-for-iam-policies">ARN
  /// Formats Supported by Organizations</a> in the <i>Amazon Web Services Service
  /// Authorization Reference</i>.
  final String? arn;

  /// The friendly name of the policy target.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> that is used
  /// to validate this parameter is a string of any of the characters in the ASCII
  /// character range.
  final String? name;

  /// The unique identifier (ID) of the policy target.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a target
  /// ID string requires one of the following:
  ///
  /// <ul>
  /// <li>
  /// <b>Root</b> - A string that begins with "r-" followed by from 4 to 32
  /// lowercase letters or digits.
  /// </li>
  /// <li>
  /// <b>Account</b> - A string that consists of exactly 12 digits.
  /// </li>
  /// <li>
  /// <b>Organizational unit (OU)</b> - A string that begins with "ou-" followed
  /// by from 4 to 32 lowercase letters or digits (the ID of the root that the OU
  /// is in). This string is followed by a second "-" dash and from 8 to 32
  /// additional lowercase letters or digits.
  /// </li>
  /// </ul>
  final String? targetId;

  /// The type of the policy target.
  final TargetType? type;

  PolicyTargetSummary({
    this.arn,
    this.name,
    this.targetId,
    this.type,
  });

  factory PolicyTargetSummary.fromJson(Map<String, dynamic> json) {
    return PolicyTargetSummary(
      arn: json['Arn'] as String?,
      name: json['Name'] as String?,
      targetId: json['TargetId'] as String?,
      type: (json['Type'] as String?)?.let(TargetType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final name = this.name;
    final targetId = this.targetId;
    final type = this.type;
    return {
      if (arn != null) 'Arn': arn,
      if (name != null) 'Name': name,
      if (targetId != null) 'TargetId': targetId,
      if (type != null) 'Type': type.value,
    };
  }
}

/// @nodoc
class TargetType {
  static const account = TargetType._('ACCOUNT');
  static const organizationalUnit = TargetType._('ORGANIZATIONAL_UNIT');
  static const root = TargetType._('ROOT');

  final String value;

  const TargetType._(this.value);

  static const values = [account, organizationalUnit, root];

  static TargetType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => TargetType._(value));

  @override
  bool operator ==(other) => other is TargetType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains details about a root. A root is a top-level parent node in the
/// hierarchy of an organization that can contain organizational units (OUs) and
/// accounts. The root contains every Amazon Web Services account in the
/// organization.
///
/// @nodoc
class Root {
  /// The Amazon Resource Name (ARN) of the root.
  ///
  /// For more information about ARNs in Organizations, see <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsorganizations.html#awsorganizations-resources-for-iam-policies">ARN
  /// Formats Supported by Organizations</a> in the <i>Amazon Web Services Service
  /// Authorization Reference</i>.
  final String? arn;

  /// The unique identifier (ID) for the root. The ID is unique to the
  /// organization only.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a root
  /// ID string requires "r-" followed by from 4 to 32 lowercase letters or
  /// digits.
  final String? id;

  /// The friendly name of the root.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> that is used
  /// to validate this parameter is a string of any of the characters in the ASCII
  /// character range.
  final String? name;

  /// The types of policies that are currently enabled for the root and therefore
  /// can be attached to the root or to its OUs or accounts.
  /// <note>
  /// Even if a policy type is shown as available in the organization, you can
  /// separately enable and disable them at the root level by using
  /// <a>EnablePolicyType</a> and <a>DisablePolicyType</a>. Use
  /// <a>DescribeOrganization</a> to see the availability of the policy types in
  /// that organization.
  /// </note>
  final List<PolicyTypeSummary>? policyTypes;

  Root({
    this.arn,
    this.id,
    this.name,
    this.policyTypes,
  });

  factory Root.fromJson(Map<String, dynamic> json) {
    return Root(
      arn: json['Arn'] as String?,
      id: json['Id'] as String?,
      name: json['Name'] as String?,
      policyTypes: (json['PolicyTypes'] as List?)
          ?.nonNulls
          .map((e) => PolicyTypeSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final id = this.id;
    final name = this.name;
    final policyTypes = this.policyTypes;
    return {
      if (arn != null) 'Arn': arn,
      if (id != null) 'Id': id,
      if (name != null) 'Name': name,
      if (policyTypes != null) 'PolicyTypes': policyTypes,
    };
  }
}

/// Contains information about a policy type and its status in the associated
/// root.
///
/// @nodoc
class PolicyTypeSummary {
  /// The status of the policy type as it relates to the associated root. To
  /// attach a policy of the specified type to a root or to an OU or account in
  /// that root, it must be available in the organization and enabled for that
  /// root.
  final PolicyTypeStatus? status;

  /// The name of the policy type.
  final PolicyType? type;

  PolicyTypeSummary({
    this.status,
    this.type,
  });

  factory PolicyTypeSummary.fromJson(Map<String, dynamic> json) {
    return PolicyTypeSummary(
      status: (json['Status'] as String?)?.let(PolicyTypeStatus.fromString),
      type: (json['Type'] as String?)?.let(PolicyType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    final type = this.type;
    return {
      if (status != null) 'Status': status.value,
      if (type != null) 'Type': type.value,
    };
  }
}

/// @nodoc
class PolicyTypeStatus {
  static const enabled = PolicyTypeStatus._('ENABLED');
  static const pendingEnable = PolicyTypeStatus._('PENDING_ENABLE');
  static const pendingDisable = PolicyTypeStatus._('PENDING_DISABLE');

  final String value;

  const PolicyTypeStatus._(this.value);

  static const values = [enabled, pendingEnable, pendingDisable];

  static PolicyTypeStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PolicyTypeStatus._(value));

  @override
  bool operator ==(other) => other is PolicyTypeStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about either a root or an organizational unit (OU) that
/// can contain OUs or accounts in an organization.
///
/// @nodoc
class Parent {
  /// The unique identifier (ID) of the parent entity.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a parent
  /// ID string requires one of the following:
  ///
  /// <ul>
  /// <li>
  /// <b>Root</b> - A string that begins with "r-" followed by from 4 to 32
  /// lowercase letters or digits.
  /// </li>
  /// <li>
  /// <b>Organizational unit (OU)</b> - A string that begins with "ou-" followed
  /// by from 4 to 32 lowercase letters or digits (the ID of the root that the OU
  /// is in). This string is followed by a second "-" dash and from 8 to 32
  /// additional lowercase letters or digits.
  /// </li>
  /// </ul>
  final String? id;

  /// The type of the parent entity.
  final ParentType? type;

  Parent({
    this.id,
    this.type,
  });

  factory Parent.fromJson(Map<String, dynamic> json) {
    return Parent(
      id: json['Id'] as String?,
      type: (json['Type'] as String?)?.let(ParentType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    final type = this.type;
    return {
      if (id != null) 'Id': id,
      if (type != null) 'Type': type.value,
    };
  }
}

/// @nodoc
class ParentType {
  static const root = ParentType._('ROOT');
  static const organizationalUnit = ParentType._('ORGANIZATIONAL_UNIT');

  final String value;

  const ParentType._(this.value);

  static const values = [root, organizationalUnit];

  static ParentType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ParentType._(value));

  @override
  bool operator ==(other) => other is ParentType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains details for a handshake. A handshake is the secure exchange of
/// information between two Amazon Web Services accounts: a sender and a
/// recipient.
///
/// <b>Note:</b> Handshakes that are <code>CANCELED</code>,
/// <code>ACCEPTED</code>, <code>DECLINED</code>, or <code>EXPIRED</code> show
/// up in lists for only 30 days after entering that state After that they are
/// deleted.
///
/// @nodoc
class Handshake {
  /// The type of handshake:
  ///
  /// <ul>
  /// <li>
  /// <b>INVITE</b>: Handshake sent to a standalone account requesting that it to
  /// join the sender's organization.
  /// </li>
  /// <li>
  /// <b>ENABLE_ALL_FEATURES</b>: Handshake sent to invited member accounts to
  /// enable all features for the organization.
  /// </li>
  /// <li>
  /// <b>APPROVE_ALL_FEATURES</b>: Handshake sent to the management account when
  /// all invited member accounts have approved to enable all features.
  /// </li>
  /// <li>
  /// <b>TRANSFER_RESPONSIBILITY</b>: Handshake sent to another organization's
  /// management account requesting that it designate the sender with the
  /// specified responsibilities for recipient's organization.
  /// </li>
  /// </ul>
  final ActionType? action;

  /// Amazon Resource Name (ARN) for the handshake.
  ///
  /// For more information about ARNs in Organizations, see <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsorganizations.html#awsorganizations-resources-for-iam-policies">ARN
  /// Formats Supported by Organizations</a> in the <i>Amazon Web Services Service
  /// Authorization Reference</i>.
  final String? arn;

  /// Timestamp when the handshake expires.
  final DateTime? expirationTimestamp;

  /// ID for the handshake.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for
  /// handshake ID string requires "h-" followed by from 8 to 32 lowercase letters
  /// or digits.
  final String? id;

  /// An array of <code>HandshakeParty</code> objects. Contains details for
  /// participant in a handshake.
  final List<HandshakeParty>? parties;

  /// Timestamp when the handshake request was made.
  final DateTime? requestedTimestamp;

  /// An array of <code>HandshakeResource</code> objects. When needed, contains
  /// additional details for a handshake. For example, the email address for the
  /// sender.
  final List<HandshakeResource>? resources;

  /// Current state for the handshake.
  ///
  /// <ul>
  /// <li>
  /// <b>REQUESTED</b>: Handshake awaiting a response from the recipient.
  /// </li>
  /// <li>
  /// <b>OPEN</b>: Handshake sent to multiple recipients and all recipients have
  /// responded. The sender can now complete the handshake action.
  /// </li>
  /// <li>
  /// <b>CANCELED</b>: Handshake canceled by the sender.
  /// </li>
  /// <li>
  /// <b>ACCEPTED</b>: Handshake accepted by the recipient.
  /// </li>
  /// <li>
  /// <b>DECLINED</b>: Handshake declined by the recipient.
  /// </li>
  /// <li>
  /// <b>EXPIRED</b>: Handshake has expired.
  /// </li>
  /// </ul>
  final HandshakeState? state;

  Handshake({
    this.action,
    this.arn,
    this.expirationTimestamp,
    this.id,
    this.parties,
    this.requestedTimestamp,
    this.resources,
    this.state,
  });

  factory Handshake.fromJson(Map<String, dynamic> json) {
    return Handshake(
      action: (json['Action'] as String?)?.let(ActionType.fromString),
      arn: json['Arn'] as String?,
      expirationTimestamp: timeStampFromJson(json['ExpirationTimestamp']),
      id: json['Id'] as String?,
      parties: (json['Parties'] as List?)
          ?.nonNulls
          .map((e) => HandshakeParty.fromJson(e as Map<String, dynamic>))
          .toList(),
      requestedTimestamp: timeStampFromJson(json['RequestedTimestamp']),
      resources: (json['Resources'] as List?)
          ?.nonNulls
          .map((e) => HandshakeResource.fromJson(e as Map<String, dynamic>))
          .toList(),
      state: (json['State'] as String?)?.let(HandshakeState.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final action = this.action;
    final arn = this.arn;
    final expirationTimestamp = this.expirationTimestamp;
    final id = this.id;
    final parties = this.parties;
    final requestedTimestamp = this.requestedTimestamp;
    final resources = this.resources;
    final state = this.state;
    return {
      if (action != null) 'Action': action.value,
      if (arn != null) 'Arn': arn,
      if (expirationTimestamp != null)
        'ExpirationTimestamp': unixTimestampToJson(expirationTimestamp),
      if (id != null) 'Id': id,
      if (parties != null) 'Parties': parties,
      if (requestedTimestamp != null)
        'RequestedTimestamp': unixTimestampToJson(requestedTimestamp),
      if (resources != null) 'Resources': resources,
      if (state != null) 'State': state.value,
    };
  }
}

/// @nodoc
class HandshakeState {
  static const requested = HandshakeState._('REQUESTED');
  static const open = HandshakeState._('OPEN');
  static const canceled = HandshakeState._('CANCELED');
  static const accepted = HandshakeState._('ACCEPTED');
  static const declined = HandshakeState._('DECLINED');
  static const expired = HandshakeState._('EXPIRED');

  final String value;

  const HandshakeState._(this.value);

  static const values = [
    requested,
    open,
    canceled,
    accepted,
    declined,
    expired
  ];

  static HandshakeState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => HandshakeState._(value));

  @override
  bool operator ==(other) => other is HandshakeState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ActionType {
  static const invite = ActionType._('INVITE');
  static const enableAllFeatures = ActionType._('ENABLE_ALL_FEATURES');
  static const approveAllFeatures = ActionType._('APPROVE_ALL_FEATURES');
  static const addOrganizationsServiceLinkedRole =
      ActionType._('ADD_ORGANIZATIONS_SERVICE_LINKED_ROLE');
  static const transferResponsibility = ActionType._('TRANSFER_RESPONSIBILITY');

  final String value;

  const ActionType._(this.value);

  static const values = [
    invite,
    enableAllFeatures,
    approveAllFeatures,
    addOrganizationsServiceLinkedRole,
    transferResponsibility
  ];

  static ActionType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ActionType._(value));

  @override
  bool operator ==(other) => other is ActionType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains additional details for a handshake.
///
/// @nodoc
class HandshakeResource {
  /// An array of <code>HandshakeResource</code> objects. When needed, contains
  /// additional details for a handshake. For example, the email address for the
  /// sender.
  final List<HandshakeResource>? resources;

  /// The type of information being passed, specifying how the value is to be
  /// interpreted by the other party:
  ///
  /// <ul>
  /// <li>
  /// <b>ACCOUNT</b>: ID for an Amazon Web Services account.
  /// </li>
  /// <li>
  /// <b>ORGANIZATION</b>: ID for an organization.
  /// </li>
  /// <li>
  /// <b>EMAIL</b>: Email address for the recipient.
  /// </li>
  /// <li>
  /// <b>OWNER_EMAIL</b>: Email address for the sender.
  /// </li>
  /// <li>
  /// <b>OWNER_NAME</b>: Name of the sender.
  /// </li>
  /// <li>
  /// <b>NOTES</b>: Additional text included by the sender for the recipient.
  /// </li>
  /// </ul>
  final HandshakeResourceType? type;

  /// Additional information for the handshake. The format of the value string
  /// must match the requirements of the specified type.
  final String? value;

  HandshakeResource({
    this.resources,
    this.type,
    this.value,
  });

  factory HandshakeResource.fromJson(Map<String, dynamic> json) {
    return HandshakeResource(
      resources: (json['Resources'] as List?)
          ?.nonNulls
          .map((e) => HandshakeResource.fromJson(e as Map<String, dynamic>))
          .toList(),
      type: (json['Type'] as String?)?.let(HandshakeResourceType.fromString),
      value: json['Value'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final resources = this.resources;
    final type = this.type;
    final value = this.value;
    return {
      if (resources != null) 'Resources': resources,
      if (type != null) 'Type': type.value,
      if (value != null) 'Value': value,
    };
  }
}

/// @nodoc
class HandshakeResourceType {
  static const account = HandshakeResourceType._('ACCOUNT');
  static const organization = HandshakeResourceType._('ORGANIZATION');
  static const organizationFeatureSet =
      HandshakeResourceType._('ORGANIZATION_FEATURE_SET');
  static const email = HandshakeResourceType._('EMAIL');
  static const masterEmail = HandshakeResourceType._('MASTER_EMAIL');
  static const masterName = HandshakeResourceType._('MASTER_NAME');
  static const notes = HandshakeResourceType._('NOTES');
  static const parentHandshake = HandshakeResourceType._('PARENT_HANDSHAKE');
  static const responsibilityTransfer =
      HandshakeResourceType._('RESPONSIBILITY_TRANSFER');
  static const transferStartTimestamp =
      HandshakeResourceType._('TRANSFER_START_TIMESTAMP');
  static const transferType = HandshakeResourceType._('TRANSFER_TYPE');
  static const managementAccount =
      HandshakeResourceType._('MANAGEMENT_ACCOUNT');
  static const managementEmail = HandshakeResourceType._('MANAGEMENT_EMAIL');
  static const managementName = HandshakeResourceType._('MANAGEMENT_NAME');

  final String value;

  const HandshakeResourceType._(this.value);

  static const values = [
    account,
    organization,
    organizationFeatureSet,
    email,
    masterEmail,
    masterName,
    notes,
    parentHandshake,
    responsibilityTransfer,
    transferStartTimestamp,
    transferType,
    managementAccount,
    managementEmail,
    managementName
  ];

  static HandshakeResourceType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => HandshakeResourceType._(value));

  @override
  bool operator ==(other) =>
      other is HandshakeResourceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains details for a participant in a handshake.
///
/// @nodoc
class HandshakeParty {
  /// ID for the participant: Acccount ID, organization ID, or email address.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for
  /// handshake ID string requires "h-" followed by from 8 to 32 lowercase letters
  /// or digits.
  final String id;

  /// The type of ID for the participant.
  final HandshakePartyType type;

  HandshakeParty({
    required this.id,
    required this.type,
  });

  factory HandshakeParty.fromJson(Map<String, dynamic> json) {
    return HandshakeParty(
      id: (json['Id'] as String?) ?? '',
      type: HandshakePartyType.fromString((json['Type'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    final type = this.type;
    return {
      'Id': id,
      'Type': type.value,
    };
  }
}

/// @nodoc
class HandshakePartyType {
  static const account = HandshakePartyType._('ACCOUNT');
  static const organization = HandshakePartyType._('ORGANIZATION');
  static const email = HandshakePartyType._('EMAIL');

  final String value;

  const HandshakePartyType._(this.value);

  static const values = [account, organization, email];

  static HandshakePartyType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => HandshakePartyType._(value));

  @override
  bool operator ==(other) =>
      other is HandshakePartyType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains the filter used to select the handshakes for an operation.
///
/// @nodoc
class HandshakeFilter {
  /// The type of handshake.
  ///
  /// If you specify <code>ActionType</code>, you cannot also specify
  /// <code>ParentHandshakeId</code>.
  final ActionType? actionType;

  /// The parent handshake. Only used for handshake types that are a child of
  /// another type.
  ///
  /// If you specify <code>ParentHandshakeId</code>, you cannot also specify
  /// <code>ActionType</code>.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for
  /// handshake ID string requires "h-" followed by from 8 to 32 lowercase letters
  /// or digits.
  final String? parentHandshakeId;

  HandshakeFilter({
    this.actionType,
    this.parentHandshakeId,
  });

  Map<String, dynamic> toJson() {
    final actionType = this.actionType;
    final parentHandshakeId = this.parentHandshakeId;
    return {
      if (actionType != null) 'ActionType': actionType.value,
      if (parentHandshakeId != null) 'ParentHandshakeId': parentHandshakeId,
    };
  }
}

/// @nodoc
class EffectivePolicyType {
  static const tagPolicy = EffectivePolicyType._('TAG_POLICY');
  static const backupPolicy = EffectivePolicyType._('BACKUP_POLICY');
  static const aiservicesOptOutPolicy =
      EffectivePolicyType._('AISERVICES_OPT_OUT_POLICY');
  static const chatbotPolicy = EffectivePolicyType._('CHATBOT_POLICY');
  static const declarativePolicyEc2 =
      EffectivePolicyType._('DECLARATIVE_POLICY_EC2');
  static const securityhubPolicy = EffectivePolicyType._('SECURITYHUB_POLICY');
  static const inspectorPolicy = EffectivePolicyType._('INSPECTOR_POLICY');
  static const upgradeRolloutPolicy =
      EffectivePolicyType._('UPGRADE_ROLLOUT_POLICY');
  static const bedrockPolicy = EffectivePolicyType._('BEDROCK_POLICY');
  static const s3Policy = EffectivePolicyType._('S3_POLICY');
  static const networkSecurityDirectorPolicy =
      EffectivePolicyType._('NETWORK_SECURITY_DIRECTOR_POLICY');

  final String value;

  const EffectivePolicyType._(this.value);

  static const values = [
    tagPolicy,
    backupPolicy,
    aiservicesOptOutPolicy,
    chatbotPolicy,
    declarativePolicyEc2,
    securityhubPolicy,
    inspectorPolicy,
    upgradeRolloutPolicy,
    bedrockPolicy,
    s3Policy,
    networkSecurityDirectorPolicy
  ];

  static EffectivePolicyType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => EffectivePolicyType._(value));

  @override
  bool operator ==(other) =>
      other is EffectivePolicyType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains details about the validation errors that occurred when generating
/// or enforcing an <a
/// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_effective.html">effective
/// policy</a>, such as which policies contributed to the error and location of
/// the error.
///
/// @nodoc
class EffectivePolicyValidationError {
  /// The individual policies <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_inheritance_mgmt.html">inherited</a>
  /// and <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_policies_attach.html">attached</a>
  /// to the account which contributed to the validation error.
  final List<String>? contributingPolicies;

  /// The error code for the validation error. For example,
  /// <code>ELEMENTS_TOO_MANY</code>.
  final String? errorCode;

  /// The error message for the validation error.
  final String? errorMessage;

  /// The path within the effective policy where the validation error occurred.
  final String? pathToError;

  EffectivePolicyValidationError({
    this.contributingPolicies,
    this.errorCode,
    this.errorMessage,
    this.pathToError,
  });

  factory EffectivePolicyValidationError.fromJson(Map<String, dynamic> json) {
    return EffectivePolicyValidationError(
      contributingPolicies: (json['ContributingPolicies'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      errorCode: json['ErrorCode'] as String?,
      errorMessage: json['ErrorMessage'] as String?,
      pathToError: json['PathToError'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final contributingPolicies = this.contributingPolicies;
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    final pathToError = this.pathToError;
    return {
      if (contributingPolicies != null)
        'ContributingPolicies': contributingPolicies,
      if (errorCode != null) 'ErrorCode': errorCode,
      if (errorMessage != null) 'ErrorMessage': errorMessage,
      if (pathToError != null) 'PathToError': pathToError,
    };
  }
}

/// Contains information about the Amazon Web Services service for which the
/// account is a delegated administrator.
///
/// @nodoc
class DelegatedService {
  /// The date that the account became a delegated administrator for this service.
  final DateTime? delegationEnabledDate;

  /// The name of an Amazon Web Services service that can request an operation for
  /// the specified service. This is typically in the form of a URL, such as:
  /// <code> <i>servicename</i>.amazonaws.com</code>.
  final String? servicePrincipal;

  DelegatedService({
    this.delegationEnabledDate,
    this.servicePrincipal,
  });

  factory DelegatedService.fromJson(Map<String, dynamic> json) {
    return DelegatedService(
      delegationEnabledDate: timeStampFromJson(json['DelegationEnabledDate']),
      servicePrincipal: json['ServicePrincipal'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final delegationEnabledDate = this.delegationEnabledDate;
    final servicePrincipal = this.servicePrincipal;
    return {
      if (delegationEnabledDate != null)
        'DelegationEnabledDate': unixTimestampToJson(delegationEnabledDate),
      if (servicePrincipal != null) 'ServicePrincipal': servicePrincipal,
    };
  }
}

/// Contains information about the delegated administrator.
///
/// @nodoc
class DelegatedAdministrator {
  /// The Amazon Resource Name (ARN) of the delegated administrator's account.
  final String? arn;

  /// The date when the account was made a delegated administrator.
  final DateTime? delegationEnabledDate;

  /// The email address that is associated with the delegated administrator's
  /// Amazon Web Services account.
  final String? email;

  /// The unique identifier (ID) of the delegated administrator's account.
  final String? id;

  /// The method by which the delegated administrator's account joined the
  /// organization.
  final AccountJoinedMethod? joinedMethod;

  /// The date when the delegated administrator's account became a part of the
  /// organization.
  final DateTime? joinedTimestamp;

  /// The friendly name of the delegated administrator's account.
  final String? name;

  /// Each state represents a specific phase in the account lifecycle. Use this
  /// information to manage account access, automate workflows, or trigger actions
  /// based on account state changes.
  ///
  /// For more information about account states and their implications, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_account_state.html">Monitor
  /// the state of your Amazon Web Services accounts </a> in the <i>Organizations
  /// User Guide</i>.
  final AccountState? state;

  /// The status of the delegated administrator's account in the organization.
  final AccountStatus? status;

  DelegatedAdministrator({
    this.arn,
    this.delegationEnabledDate,
    this.email,
    this.id,
    this.joinedMethod,
    this.joinedTimestamp,
    this.name,
    this.state,
    this.status,
  });

  factory DelegatedAdministrator.fromJson(Map<String, dynamic> json) {
    return DelegatedAdministrator(
      arn: json['Arn'] as String?,
      delegationEnabledDate: timeStampFromJson(json['DelegationEnabledDate']),
      email: json['Email'] as String?,
      id: json['Id'] as String?,
      joinedMethod: (json['JoinedMethod'] as String?)
          ?.let(AccountJoinedMethod.fromString),
      joinedTimestamp: timeStampFromJson(json['JoinedTimestamp']),
      name: json['Name'] as String?,
      state: (json['State'] as String?)?.let(AccountState.fromString),
      status: (json['Status'] as String?)?.let(AccountStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final delegationEnabledDate = this.delegationEnabledDate;
    final email = this.email;
    final id = this.id;
    final joinedMethod = this.joinedMethod;
    final joinedTimestamp = this.joinedTimestamp;
    final name = this.name;
    final state = this.state;
    final status = this.status;
    return {
      if (arn != null) 'Arn': arn,
      if (delegationEnabledDate != null)
        'DelegationEnabledDate': unixTimestampToJson(delegationEnabledDate),
      if (email != null) 'Email': email,
      if (id != null) 'Id': id,
      if (joinedMethod != null) 'JoinedMethod': joinedMethod.value,
      if (joinedTimestamp != null)
        'JoinedTimestamp': unixTimestampToJson(joinedTimestamp),
      if (name != null) 'Name': name,
      if (state != null) 'State': state.value,
      if (status != null) 'Status': status.value,
    };
  }
}

/// @nodoc
class AccountStatus {
  static const active = AccountStatus._('ACTIVE');
  static const suspended = AccountStatus._('SUSPENDED');
  static const pendingClosure = AccountStatus._('PENDING_CLOSURE');

  final String value;

  const AccountStatus._(this.value);

  static const values = [active, suspended, pendingClosure];

  static AccountStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AccountStatus._(value));

  @override
  bool operator ==(other) => other is AccountStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AccountState {
  static const pendingActivation = AccountState._('PENDING_ACTIVATION');
  static const active = AccountState._('ACTIVE');
  static const suspended = AccountState._('SUSPENDED');
  static const pendingClosure = AccountState._('PENDING_CLOSURE');
  static const closed = AccountState._('CLOSED');

  final String value;

  const AccountState._(this.value);

  static const values = [
    pendingActivation,
    active,
    suspended,
    pendingClosure,
    closed
  ];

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
class AccountJoinedMethod {
  static const invited = AccountJoinedMethod._('INVITED');
  static const created = AccountJoinedMethod._('CREATED');

  final String value;

  const AccountJoinedMethod._(this.value);

  static const values = [invited, created];

  static AccountJoinedMethod fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AccountJoinedMethod._(value));

  @override
  bool operator ==(other) =>
      other is AccountJoinedMethod && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains the status about a <a>CreateAccount</a> or
/// <a>CreateGovCloudAccount</a> request to create an Amazon Web Services
/// account or an Amazon Web Services GovCloud (US) account in an organization.
///
/// @nodoc
class CreateAccountStatus {
  /// If the account was created successfully, the unique identifier (ID) of the
  /// new account.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for an
  /// account ID string requires exactly 12 digits.
  final String? accountId;

  /// The account name given to the account when it was created.
  final String? accountName;

  /// The date and time that the account was created and the request completed.
  final DateTime? completedTimestamp;

  /// If the request failed, a description of the reason for the failure.
  ///
  /// <ul>
  /// <li>
  /// ACCOUNT_LIMIT_EXCEEDED: The account couldn't be created because you reached
  /// the limit on the number of accounts in your organization.
  /// </li>
  /// <li>
  /// CONCURRENT_ACCOUNT_MODIFICATION: You already submitted a request with the
  /// same information.
  /// </li>
  /// <li>
  /// EMAIL_ALREADY_EXISTS: The account could not be created because another
  /// Amazon Web Services account with that email address already exists.
  /// </li>
  /// <li>
  /// FAILED_BUSINESS_VALIDATION: The Amazon Web Services account that owns your
  /// organization failed to receive business license validation.
  /// </li>
  /// <li>
  /// GOVCLOUD_ACCOUNT_ALREADY_EXISTS: The account in the Amazon Web Services
  /// GovCloud (US) Region could not be created because this Region already
  /// includes an account with that email address.
  /// </li>
  /// <li>
  /// IDENTITY_INVALID_BUSINESS_VALIDATION: The Amazon Web Services account that
  /// owns your organization can't complete business license validation because it
  /// doesn't have valid identity data.
  /// </li>
  /// <li>
  /// INVALID_ADDRESS: The account could not be created because the address you
  /// provided is not valid.
  /// </li>
  /// <li>
  /// INVALID_EMAIL: The account could not be created because the email address
  /// you provided is not valid.
  /// </li>
  /// <li>
  /// INVALID_PAYMENT_INSTRUMENT: The Amazon Web Services account that owns your
  /// organization does not have a supported payment method associated with the
  /// account. Amazon Web Services does not support cards issued by financial
  /// institutions in Russia or Belarus. For more information, see <a
  /// href="https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/manage-general.html">Managing
  /// your Amazon Web Services payments</a>.
  /// </li>
  /// <li>
  /// INTERNAL_FAILURE: The account could not be created because of an internal
  /// failure. Try again later. If the problem persists, contact Amazon Web
  /// Services Customer Support.
  /// </li>
  /// <li>
  /// MISSING_BUSINESS_VALIDATION: The Amazon Web Services account that owns your
  /// organization has not received Business Validation.
  /// </li>
  /// <li>
  /// MISSING_PAYMENT_INSTRUMENT: You must configure the management account with a
  /// valid payment method, such as a credit card.
  /// </li>
  /// <li>
  /// PENDING_BUSINESS_VALIDATION: The Amazon Web Services account that owns your
  /// organization is still in the process of completing business license
  /// validation.
  /// </li>
  /// <li>
  /// UNKNOWN_BUSINESS_VALIDATION: The Amazon Web Services account that owns your
  /// organization has an unknown issue with business license validation.
  /// </li>
  /// </ul>
  final CreateAccountFailureReason? failureReason;

  /// If the account was created successfully, the ID for the new account in the
  /// Amazon Web Services GovCloud (US) Region.
  final String? govCloudAccountId;

  /// The unique identifier (ID) that references this request. You get this value
  /// from the response of the initial <a>CreateAccount</a> request to create the
  /// account.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a create
  /// account request ID string requires "car-" followed by from 8 to 32 lowercase
  /// letters or digits.
  final String? id;

  /// The date and time that the request was made for the account creation.
  final DateTime? requestedTimestamp;

  /// The status of the asynchronous request to create an Amazon Web Services
  /// account.
  final CreateAccountState? state;

  CreateAccountStatus({
    this.accountId,
    this.accountName,
    this.completedTimestamp,
    this.failureReason,
    this.govCloudAccountId,
    this.id,
    this.requestedTimestamp,
    this.state,
  });

  factory CreateAccountStatus.fromJson(Map<String, dynamic> json) {
    return CreateAccountStatus(
      accountId: json['AccountId'] as String?,
      accountName: json['AccountName'] as String?,
      completedTimestamp: timeStampFromJson(json['CompletedTimestamp']),
      failureReason: (json['FailureReason'] as String?)
          ?.let(CreateAccountFailureReason.fromString),
      govCloudAccountId: json['GovCloudAccountId'] as String?,
      id: json['Id'] as String?,
      requestedTimestamp: timeStampFromJson(json['RequestedTimestamp']),
      state: (json['State'] as String?)?.let(CreateAccountState.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final accountId = this.accountId;
    final accountName = this.accountName;
    final completedTimestamp = this.completedTimestamp;
    final failureReason = this.failureReason;
    final govCloudAccountId = this.govCloudAccountId;
    final id = this.id;
    final requestedTimestamp = this.requestedTimestamp;
    final state = this.state;
    return {
      if (accountId != null) 'AccountId': accountId,
      if (accountName != null) 'AccountName': accountName,
      if (completedTimestamp != null)
        'CompletedTimestamp': unixTimestampToJson(completedTimestamp),
      if (failureReason != null) 'FailureReason': failureReason.value,
      if (govCloudAccountId != null) 'GovCloudAccountId': govCloudAccountId,
      if (id != null) 'Id': id,
      if (requestedTimestamp != null)
        'RequestedTimestamp': unixTimestampToJson(requestedTimestamp),
      if (state != null) 'State': state.value,
    };
  }
}

/// @nodoc
class CreateAccountState {
  static const inProgress = CreateAccountState._('IN_PROGRESS');
  static const succeeded = CreateAccountState._('SUCCEEDED');
  static const failed = CreateAccountState._('FAILED');

  final String value;

  const CreateAccountState._(this.value);

  static const values = [inProgress, succeeded, failed];

  static CreateAccountState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => CreateAccountState._(value));

  @override
  bool operator ==(other) =>
      other is CreateAccountState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class CreateAccountFailureReason {
  static const accountLimitExceeded =
      CreateAccountFailureReason._('ACCOUNT_LIMIT_EXCEEDED');
  static const emailAlreadyExists =
      CreateAccountFailureReason._('EMAIL_ALREADY_EXISTS');
  static const invalidAddress = CreateAccountFailureReason._('INVALID_ADDRESS');
  static const invalidEmail = CreateAccountFailureReason._('INVALID_EMAIL');
  static const concurrentAccountModification =
      CreateAccountFailureReason._('CONCURRENT_ACCOUNT_MODIFICATION');
  static const internalFailure =
      CreateAccountFailureReason._('INTERNAL_FAILURE');
  static const govcloudAccountAlreadyExists =
      CreateAccountFailureReason._('GOVCLOUD_ACCOUNT_ALREADY_EXISTS');
  static const missingBusinessValidation =
      CreateAccountFailureReason._('MISSING_BUSINESS_VALIDATION');
  static const failedBusinessValidation =
      CreateAccountFailureReason._('FAILED_BUSINESS_VALIDATION');
  static const pendingBusinessValidation =
      CreateAccountFailureReason._('PENDING_BUSINESS_VALIDATION');
  static const invalidIdentityForBusinessValidation =
      CreateAccountFailureReason._('INVALID_IDENTITY_FOR_BUSINESS_VALIDATION');
  static const unknownBusinessValidation =
      CreateAccountFailureReason._('UNKNOWN_BUSINESS_VALIDATION');
  static const missingPaymentInstrument =
      CreateAccountFailureReason._('MISSING_PAYMENT_INSTRUMENT');
  static const invalidPaymentInstrument =
      CreateAccountFailureReason._('INVALID_PAYMENT_INSTRUMENT');
  static const updateExistingResourcePolicyWithTagsNotSupported =
      CreateAccountFailureReason._(
          'UPDATE_EXISTING_RESOURCE_POLICY_WITH_TAGS_NOT_SUPPORTED');

  final String value;

  const CreateAccountFailureReason._(this.value);

  static const values = [
    accountLimitExceeded,
    emailAlreadyExists,
    invalidAddress,
    invalidEmail,
    concurrentAccountModification,
    internalFailure,
    govcloudAccountAlreadyExists,
    missingBusinessValidation,
    failedBusinessValidation,
    pendingBusinessValidation,
    invalidIdentityForBusinessValidation,
    unknownBusinessValidation,
    missingPaymentInstrument,
    invalidPaymentInstrument,
    updateExistingResourcePolicyWithTagsNotSupported
  ];

  static CreateAccountFailureReason fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => CreateAccountFailureReason._(value));

  @override
  bool operator ==(other) =>
      other is CreateAccountFailureReason && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains a list of child entities, either OUs or accounts.
///
/// @nodoc
class Child {
  /// The unique identifier (ID) of this child entity.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for a child
  /// ID string requires one of the following:
  ///
  /// <ul>
  /// <li>
  /// <b>Account</b> - A string that consists of exactly 12 digits.
  /// </li>
  /// <li>
  /// <b>Organizational unit (OU)</b> - A string that begins with "ou-" followed
  /// by from 4 to 32 lowercase letters or digits (the ID of the root that
  /// contains the OU). This string is followed by a second "-" dash and from 8 to
  /// 32 additional lowercase letters or digits.
  /// </li>
  /// </ul>
  final String? id;

  /// The type of this child entity.
  final ChildType? type;

  Child({
    this.id,
    this.type,
  });

  factory Child.fromJson(Map<String, dynamic> json) {
    return Child(
      id: json['Id'] as String?,
      type: (json['Type'] as String?)?.let(ChildType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    final type = this.type;
    return {
      if (id != null) 'Id': id,
      if (type != null) 'Type': type.value,
    };
  }
}

/// @nodoc
class ChildType {
  static const account = ChildType._('ACCOUNT');
  static const organizationalUnit = ChildType._('ORGANIZATIONAL_UNIT');

  final String value;

  const ChildType._(this.value);

  static const values = [account, organizationalUnit];

  static ChildType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ChildType._(value));

  @override
  bool operator ==(other) => other is ChildType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A structure that contains details of a service principal that represents an
/// Amazon Web Services service that is enabled to integrate with Organizations.
///
/// @nodoc
class EnabledServicePrincipal {
  /// The date that the service principal was enabled for integration with
  /// Organizations.
  final DateTime? dateEnabled;

  /// The name of the service principal. This is typically in the form of a URL,
  /// such as: <code> <i>servicename</i>.amazonaws.com</code>.
  final String? servicePrincipal;

  EnabledServicePrincipal({
    this.dateEnabled,
    this.servicePrincipal,
  });

  factory EnabledServicePrincipal.fromJson(Map<String, dynamic> json) {
    return EnabledServicePrincipal(
      dateEnabled: timeStampFromJson(json['DateEnabled']),
      servicePrincipal: json['ServicePrincipal'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dateEnabled = this.dateEnabled;
    final servicePrincipal = this.servicePrincipal;
    return {
      if (dateEnabled != null) 'DateEnabled': unixTimestampToJson(dateEnabled),
      if (servicePrincipal != null) 'ServicePrincipal': servicePrincipal,
    };
  }
}

/// Contains information about an Amazon Web Services account that is a member
/// of an organization.
///
/// @nodoc
class Account {
  /// The Amazon Resource Name (ARN) of the account.
  ///
  /// For more information about ARNs in Organizations, see <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsorganizations.html#awsorganizations-resources-for-iam-policies">ARN
  /// Formats Supported by Organizations</a> in the <i>Amazon Web Services Service
  /// Authorization Reference</i>.
  final String? arn;

  /// The email address associated with the Amazon Web Services account.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for this
  /// parameter is a string of characters that represents a standard internet
  /// email address.
  final String? email;

  /// The unique identifier (ID) of the account.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for an
  /// account ID string requires exactly 12 digits.
  final String? id;

  /// The method by which the account joined the organization.
  final AccountJoinedMethod? joinedMethod;

  /// The date the account became a part of the organization.
  final DateTime? joinedTimestamp;

  /// The friendly name of the account.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> that is used
  /// to validate this parameter is a string of any of the characters in the ASCII
  /// character range.
  final String? name;

  /// The paths in the organization where the account exists.
  final List<String>? paths;

  /// Each state represents a specific phase in the account lifecycle. Use this
  /// information to manage account access, automate workflows, or trigger actions
  /// based on account state changes.
  ///
  /// For more information about account states and their implications, see <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_account_state.html">Monitor
  /// the state of your Amazon Web Services accounts </a> in the <i>Organizations
  /// User Guide</i>.
  final AccountState? state;

  /// The status of the account in the organization.
  /// <important>
  /// The <code>Status</code> parameter in the <code>Account</code> object will be
  /// retired on September 9, 2026. Although both the account <code>State</code>
  /// and account <code>Status</code> parameters are currently available in the
  /// Organizations APIs (<code>DescribeAccount</code>, <code>ListAccounts</code>,
  /// <code>ListAccountsForParent</code>), we recommend that you update your
  /// scripts or other code to use the <code>State</code> parameter instead of
  /// <code>Status</code> before September 9, 2026.
  /// </important>
  final AccountStatus? status;

  Account({
    this.arn,
    this.email,
    this.id,
    this.joinedMethod,
    this.joinedTimestamp,
    this.name,
    this.paths,
    this.state,
    this.status,
  });

  factory Account.fromJson(Map<String, dynamic> json) {
    return Account(
      arn: json['Arn'] as String?,
      email: json['Email'] as String?,
      id: json['Id'] as String?,
      joinedMethod: (json['JoinedMethod'] as String?)
          ?.let(AccountJoinedMethod.fromString),
      joinedTimestamp: timeStampFromJson(json['JoinedTimestamp']),
      name: json['Name'] as String?,
      paths:
          (json['Paths'] as List?)?.nonNulls.map((e) => e as String).toList(),
      state: (json['State'] as String?)?.let(AccountState.fromString),
      status: (json['Status'] as String?)?.let(AccountStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final email = this.email;
    final id = this.id;
    final joinedMethod = this.joinedMethod;
    final joinedTimestamp = this.joinedTimestamp;
    final name = this.name;
    final paths = this.paths;
    final state = this.state;
    final status = this.status;
    return {
      if (arn != null) 'Arn': arn,
      if (email != null) 'Email': email,
      if (id != null) 'Id': id,
      if (joinedMethod != null) 'JoinedMethod': joinedMethod.value,
      if (joinedTimestamp != null)
        'JoinedTimestamp': unixTimestampToJson(joinedTimestamp),
      if (name != null) 'Name': name,
      if (paths != null) 'Paths': paths,
      if (state != null) 'State': state.value,
      if (status != null) 'Status': status.value,
    };
  }
}

/// Contains details about an organization. An organization is a collection of
/// accounts that are centrally managed together using consolidated billing,
/// organized hierarchically with organizational units (OUs), and controlled
/// with policies .
///
/// @nodoc
class Organization {
  /// The Amazon Resource Name (ARN) of an organization.
  ///
  /// For more information about ARNs in Organizations, see <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsorganizations.html#awsorganizations-resources-for-iam-policies">ARN
  /// Formats Supported by Organizations</a> in the <i>Amazon Web Services Service
  /// Authorization Reference</i>.
  final String? arn;

  /// <important>
  /// Do not use. This field is deprecated and doesn't provide complete
  /// information about the policies in your organization.
  /// </important>
  /// To determine the policies that are enabled and available for use in your
  /// organization, use the <a>ListRoots</a> operation instead.
  final List<PolicyTypeSummary>? availablePolicyTypes;

  /// Specifies the functionality that currently is available to the organization.
  /// If set to "ALL", then all features are enabled and policies can be applied
  /// to accounts in the organization. If set to "CONSOLIDATED_BILLING", then only
  /// consolidated billing functionality is available. For more information, see
  /// <a
  /// href="https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html">Enabling
  /// all features in your organization</a> in the <i>Organizations User
  /// Guide</i>.
  final OrganizationFeatureSet? featureSet;

  /// The unique identifier (ID) of an organization.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for an
  /// organization ID string requires "o-" followed by from 10 to 32 lowercase
  /// letters or digits.
  final String? id;

  /// The Amazon Resource Name (ARN) of the account that is designated as the
  /// management account for the organization.
  ///
  /// For more information about ARNs in Organizations, see <a
  /// href="https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsorganizations.html#awsorganizations-resources-for-iam-policies">ARN
  /// Formats Supported by Organizations</a> in the <i>Amazon Web Services Service
  /// Authorization Reference</i>.
  final String? masterAccountArn;

  /// The email address that is associated with the Amazon Web Services account
  /// that is designated as the management account for the organization.
  final String? masterAccountEmail;

  /// The unique identifier (ID) of the management account of an organization.
  ///
  /// The <a href="http://wikipedia.org/wiki/regex">regex pattern</a> for an
  /// account ID string requires exactly 12 digits.
  final String? masterAccountId;

  Organization({
    this.arn,
    this.availablePolicyTypes,
    this.featureSet,
    this.id,
    this.masterAccountArn,
    this.masterAccountEmail,
    this.masterAccountId,
  });

  factory Organization.fromJson(Map<String, dynamic> json) {
    return Organization(
      arn: json['Arn'] as String?,
      availablePolicyTypes: (json['AvailablePolicyTypes'] as List?)
          ?.nonNulls
          .map((e) => PolicyTypeSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      featureSet: (json['FeatureSet'] as String?)
          ?.let(OrganizationFeatureSet.fromString),
      id: json['Id'] as String?,
      masterAccountArn: json['MasterAccountArn'] as String?,
      masterAccountEmail: json['MasterAccountEmail'] as String?,
      masterAccountId: json['MasterAccountId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final availablePolicyTypes = this.availablePolicyTypes;
    final featureSet = this.featureSet;
    final id = this.id;
    final masterAccountArn = this.masterAccountArn;
    final masterAccountEmail = this.masterAccountEmail;
    final masterAccountId = this.masterAccountId;
    return {
      if (arn != null) 'Arn': arn,
      if (availablePolicyTypes != null)
        'AvailablePolicyTypes': availablePolicyTypes,
      if (featureSet != null) 'FeatureSet': featureSet.value,
      if (id != null) 'Id': id,
      if (masterAccountArn != null) 'MasterAccountArn': masterAccountArn,
      if (masterAccountEmail != null) 'MasterAccountEmail': masterAccountEmail,
      if (masterAccountId != null) 'MasterAccountId': masterAccountId,
    };
  }
}

/// @nodoc
class OrganizationFeatureSet {
  static const all = OrganizationFeatureSet._('ALL');
  static const consolidatedBilling =
      OrganizationFeatureSet._('CONSOLIDATED_BILLING');

  final String value;

  const OrganizationFeatureSet._(this.value);

  static const values = [all, consolidatedBilling];

  static OrganizationFeatureSet fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => OrganizationFeatureSet._(value));

  @override
  bool operator ==(other) =>
      other is OrganizationFeatureSet && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains rules to be applied to the affected accounts. The effective policy
/// is the aggregation of any policies the account inherits, plus any policy
/// directly attached to the account.
///
/// @nodoc
class EffectivePolicy {
  /// The time of the last update to this policy.
  final DateTime? lastUpdatedTimestamp;

  /// The text content of the policy.
  final String? policyContent;

  /// The policy type.
  final EffectivePolicyType? policyType;

  /// The account ID of the policy target.
  final String? targetId;

  EffectivePolicy({
    this.lastUpdatedTimestamp,
    this.policyContent,
    this.policyType,
    this.targetId,
  });

  factory EffectivePolicy.fromJson(Map<String, dynamic> json) {
    return EffectivePolicy(
      lastUpdatedTimestamp: timeStampFromJson(json['LastUpdatedTimestamp']),
      policyContent: json['PolicyContent'] as String?,
      policyType:
          (json['PolicyType'] as String?)?.let(EffectivePolicyType.fromString),
      targetId: json['TargetId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final lastUpdatedTimestamp = this.lastUpdatedTimestamp;
    final policyContent = this.policyContent;
    final policyType = this.policyType;
    final targetId = this.targetId;
    return {
      if (lastUpdatedTimestamp != null)
        'LastUpdatedTimestamp': unixTimestampToJson(lastUpdatedTimestamp),
      if (policyContent != null) 'PolicyContent': policyContent,
      if (policyType != null) 'PolicyType': policyType.value,
      if (targetId != null) 'TargetId': targetId,
    };
  }
}

/// @nodoc
class IAMUserAccessToBilling {
  static const allow = IAMUserAccessToBilling._('ALLOW');
  static const deny = IAMUserAccessToBilling._('DENY');

  final String value;

  const IAMUserAccessToBilling._(this.value);

  static const values = [allow, deny];

  static IAMUserAccessToBilling fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => IAMUserAccessToBilling._(value));

  @override
  bool operator ==(other) =>
      other is IAMUserAccessToBilling && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AWSOrganizationsNotInUseException extends _s.GenericAwsException {
  AWSOrganizationsNotInUseException({String? type, String? message})
      : super(
            type: type,
            code: 'AWSOrganizationsNotInUseException',
            message: message);
}

/// @nodoc
class AccessDeniedException extends _s.GenericAwsException {
  AccessDeniedException({String? type, String? message})
      : super(type: type, code: 'AccessDeniedException', message: message);
}

/// @nodoc
class AccessDeniedForDependencyException extends _s.GenericAwsException {
  AccessDeniedForDependencyException({String? type, String? message})
      : super(
            type: type,
            code: 'AccessDeniedForDependencyException',
            message: message);
}

/// @nodoc
class AccountAlreadyClosedException extends _s.GenericAwsException {
  AccountAlreadyClosedException({String? type, String? message})
      : super(
            type: type,
            code: 'AccountAlreadyClosedException',
            message: message);
}

/// @nodoc
class AccountAlreadyRegisteredException extends _s.GenericAwsException {
  AccountAlreadyRegisteredException({String? type, String? message})
      : super(
            type: type,
            code: 'AccountAlreadyRegisteredException',
            message: message);
}

/// @nodoc
class AccountNotFoundException extends _s.GenericAwsException {
  AccountNotFoundException({String? type, String? message})
      : super(type: type, code: 'AccountNotFoundException', message: message);
}

/// @nodoc
class AccountNotRegisteredException extends _s.GenericAwsException {
  AccountNotRegisteredException({String? type, String? message})
      : super(
            type: type,
            code: 'AccountNotRegisteredException',
            message: message);
}

/// @nodoc
class AccountOwnerNotVerifiedException extends _s.GenericAwsException {
  AccountOwnerNotVerifiedException({String? type, String? message})
      : super(
            type: type,
            code: 'AccountOwnerNotVerifiedException',
            message: message);
}

/// @nodoc
class AlreadyInOrganizationException extends _s.GenericAwsException {
  AlreadyInOrganizationException({String? type, String? message})
      : super(
            type: type,
            code: 'AlreadyInOrganizationException',
            message: message);
}

/// @nodoc
class ChildNotFoundException extends _s.GenericAwsException {
  ChildNotFoundException({String? type, String? message})
      : super(type: type, code: 'ChildNotFoundException', message: message);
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
class ConflictException extends _s.GenericAwsException {
  ConflictException({String? type, String? message})
      : super(type: type, code: 'ConflictException', message: message);
}

/// @nodoc
class ConstraintViolationException extends _s.GenericAwsException {
  ConstraintViolationException({String? type, String? message})
      : super(
            type: type, code: 'ConstraintViolationException', message: message);
}

/// @nodoc
class CreateAccountStatusNotFoundException extends _s.GenericAwsException {
  CreateAccountStatusNotFoundException({String? type, String? message})
      : super(
            type: type,
            code: 'CreateAccountStatusNotFoundException',
            message: message);
}

/// @nodoc
class DestinationParentNotFoundException extends _s.GenericAwsException {
  DestinationParentNotFoundException({String? type, String? message})
      : super(
            type: type,
            code: 'DestinationParentNotFoundException',
            message: message);
}

/// @nodoc
class DuplicateAccountException extends _s.GenericAwsException {
  DuplicateAccountException({String? type, String? message})
      : super(type: type, code: 'DuplicateAccountException', message: message);
}

/// @nodoc
class DuplicateHandshakeException extends _s.GenericAwsException {
  DuplicateHandshakeException({String? type, String? message})
      : super(
            type: type, code: 'DuplicateHandshakeException', message: message);
}

/// @nodoc
class DuplicateOrganizationalUnitException extends _s.GenericAwsException {
  DuplicateOrganizationalUnitException({String? type, String? message})
      : super(
            type: type,
            code: 'DuplicateOrganizationalUnitException',
            message: message);
}

/// @nodoc
class DuplicatePolicyAttachmentException extends _s.GenericAwsException {
  DuplicatePolicyAttachmentException({String? type, String? message})
      : super(
            type: type,
            code: 'DuplicatePolicyAttachmentException',
            message: message);
}

/// @nodoc
class DuplicatePolicyException extends _s.GenericAwsException {
  DuplicatePolicyException({String? type, String? message})
      : super(type: type, code: 'DuplicatePolicyException', message: message);
}

/// @nodoc
class EffectivePolicyNotFoundException extends _s.GenericAwsException {
  EffectivePolicyNotFoundException({String? type, String? message})
      : super(
            type: type,
            code: 'EffectivePolicyNotFoundException',
            message: message);
}

/// @nodoc
class FinalizingOrganizationException extends _s.GenericAwsException {
  FinalizingOrganizationException({String? type, String? message})
      : super(
            type: type,
            code: 'FinalizingOrganizationException',
            message: message);
}

/// @nodoc
class HandshakeAlreadyInStateException extends _s.GenericAwsException {
  HandshakeAlreadyInStateException({String? type, String? message})
      : super(
            type: type,
            code: 'HandshakeAlreadyInStateException',
            message: message);
}

/// @nodoc
class HandshakeConstraintViolationException extends _s.GenericAwsException {
  HandshakeConstraintViolationException({String? type, String? message})
      : super(
            type: type,
            code: 'HandshakeConstraintViolationException',
            message: message);
}

/// @nodoc
class HandshakeNotFoundException extends _s.GenericAwsException {
  HandshakeNotFoundException({String? type, String? message})
      : super(type: type, code: 'HandshakeNotFoundException', message: message);
}

/// @nodoc
class InvalidHandshakeTransitionException extends _s.GenericAwsException {
  InvalidHandshakeTransitionException({String? type, String? message})
      : super(
            type: type,
            code: 'InvalidHandshakeTransitionException',
            message: message);
}

/// @nodoc
class InvalidInputException extends _s.GenericAwsException {
  InvalidInputException({String? type, String? message})
      : super(type: type, code: 'InvalidInputException', message: message);
}

/// @nodoc
class InvalidResponsibilityTransferTransitionException
    extends _s.GenericAwsException {
  InvalidResponsibilityTransferTransitionException(
      {String? type, String? message})
      : super(
            type: type,
            code: 'InvalidResponsibilityTransferTransitionException',
            message: message);
}

/// @nodoc
class MalformedPolicyDocumentException extends _s.GenericAwsException {
  MalformedPolicyDocumentException({String? type, String? message})
      : super(
            type: type,
            code: 'MalformedPolicyDocumentException',
            message: message);
}

/// @nodoc
class MasterCannotLeaveOrganizationException extends _s.GenericAwsException {
  MasterCannotLeaveOrganizationException({String? type, String? message})
      : super(
            type: type,
            code: 'MasterCannotLeaveOrganizationException',
            message: message);
}

/// @nodoc
class OrganizationNotEmptyException extends _s.GenericAwsException {
  OrganizationNotEmptyException({String? type, String? message})
      : super(
            type: type,
            code: 'OrganizationNotEmptyException',
            message: message);
}

/// @nodoc
class OrganizationalUnitNotEmptyException extends _s.GenericAwsException {
  OrganizationalUnitNotEmptyException({String? type, String? message})
      : super(
            type: type,
            code: 'OrganizationalUnitNotEmptyException',
            message: message);
}

/// @nodoc
class OrganizationalUnitNotFoundException extends _s.GenericAwsException {
  OrganizationalUnitNotFoundException({String? type, String? message})
      : super(
            type: type,
            code: 'OrganizationalUnitNotFoundException',
            message: message);
}

/// @nodoc
class ParentNotFoundException extends _s.GenericAwsException {
  ParentNotFoundException({String? type, String? message})
      : super(type: type, code: 'ParentNotFoundException', message: message);
}

/// @nodoc
class PolicyChangesInProgressException extends _s.GenericAwsException {
  PolicyChangesInProgressException({String? type, String? message})
      : super(
            type: type,
            code: 'PolicyChangesInProgressException',
            message: message);
}

/// @nodoc
class PolicyInUseException extends _s.GenericAwsException {
  PolicyInUseException({String? type, String? message})
      : super(type: type, code: 'PolicyInUseException', message: message);
}

/// @nodoc
class PolicyNotAttachedException extends _s.GenericAwsException {
  PolicyNotAttachedException({String? type, String? message})
      : super(type: type, code: 'PolicyNotAttachedException', message: message);
}

/// @nodoc
class PolicyNotFoundException extends _s.GenericAwsException {
  PolicyNotFoundException({String? type, String? message})
      : super(type: type, code: 'PolicyNotFoundException', message: message);
}

/// @nodoc
class PolicyTypeAlreadyEnabledException extends _s.GenericAwsException {
  PolicyTypeAlreadyEnabledException({String? type, String? message})
      : super(
            type: type,
            code: 'PolicyTypeAlreadyEnabledException',
            message: message);
}

/// @nodoc
class PolicyTypeNotAvailableForOrganizationException
    extends _s.GenericAwsException {
  PolicyTypeNotAvailableForOrganizationException(
      {String? type, String? message})
      : super(
            type: type,
            code: 'PolicyTypeNotAvailableForOrganizationException',
            message: message);
}

/// @nodoc
class PolicyTypeNotEnabledException extends _s.GenericAwsException {
  PolicyTypeNotEnabledException({String? type, String? message})
      : super(
            type: type,
            code: 'PolicyTypeNotEnabledException',
            message: message);
}

/// @nodoc
class ResourcePolicyNotFoundException extends _s.GenericAwsException {
  ResourcePolicyNotFoundException({String? type, String? message})
      : super(
            type: type,
            code: 'ResourcePolicyNotFoundException',
            message: message);
}

/// @nodoc
class ResponsibilityTransferAlreadyInStatusException
    extends _s.GenericAwsException {
  ResponsibilityTransferAlreadyInStatusException(
      {String? type, String? message})
      : super(
            type: type,
            code: 'ResponsibilityTransferAlreadyInStatusException',
            message: message);
}

/// @nodoc
class ResponsibilityTransferNotFoundException extends _s.GenericAwsException {
  ResponsibilityTransferNotFoundException({String? type, String? message})
      : super(
            type: type,
            code: 'ResponsibilityTransferNotFoundException',
            message: message);
}

/// @nodoc
class RootNotFoundException extends _s.GenericAwsException {
  RootNotFoundException({String? type, String? message})
      : super(type: type, code: 'RootNotFoundException', message: message);
}

/// @nodoc
class ServiceException extends _s.GenericAwsException {
  ServiceException({String? type, String? message})
      : super(type: type, code: 'ServiceException', message: message);
}

/// @nodoc
class SourceParentNotFoundException extends _s.GenericAwsException {
  SourceParentNotFoundException({String? type, String? message})
      : super(
            type: type,
            code: 'SourceParentNotFoundException',
            message: message);
}

/// @nodoc
class TargetNotFoundException extends _s.GenericAwsException {
  TargetNotFoundException({String? type, String? message})
      : super(type: type, code: 'TargetNotFoundException', message: message);
}

/// @nodoc
class TooManyRequestsException extends _s.GenericAwsException {
  TooManyRequestsException({String? type, String? message})
      : super(type: type, code: 'TooManyRequestsException', message: message);
}

/// @nodoc
class UnsupportedAPIEndpointException extends _s.GenericAwsException {
  UnsupportedAPIEndpointException({String? type, String? message})
      : super(
            type: type,
            code: 'UnsupportedAPIEndpointException',
            message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'AWSOrganizationsNotInUseException': (type, message) =>
      AWSOrganizationsNotInUseException(type: type, message: message),
  'AccessDeniedException': (type, message) =>
      AccessDeniedException(type: type, message: message),
  'AccessDeniedForDependencyException': (type, message) =>
      AccessDeniedForDependencyException(type: type, message: message),
  'AccountAlreadyClosedException': (type, message) =>
      AccountAlreadyClosedException(type: type, message: message),
  'AccountAlreadyRegisteredException': (type, message) =>
      AccountAlreadyRegisteredException(type: type, message: message),
  'AccountNotFoundException': (type, message) =>
      AccountNotFoundException(type: type, message: message),
  'AccountNotRegisteredException': (type, message) =>
      AccountNotRegisteredException(type: type, message: message),
  'AccountOwnerNotVerifiedException': (type, message) =>
      AccountOwnerNotVerifiedException(type: type, message: message),
  'AlreadyInOrganizationException': (type, message) =>
      AlreadyInOrganizationException(type: type, message: message),
  'ChildNotFoundException': (type, message) =>
      ChildNotFoundException(type: type, message: message),
  'ConcurrentModificationException': (type, message) =>
      ConcurrentModificationException(type: type, message: message),
  'ConflictException': (type, message) =>
      ConflictException(type: type, message: message),
  'ConstraintViolationException': (type, message) =>
      ConstraintViolationException(type: type, message: message),
  'CreateAccountStatusNotFoundException': (type, message) =>
      CreateAccountStatusNotFoundException(type: type, message: message),
  'DestinationParentNotFoundException': (type, message) =>
      DestinationParentNotFoundException(type: type, message: message),
  'DuplicateAccountException': (type, message) =>
      DuplicateAccountException(type: type, message: message),
  'DuplicateHandshakeException': (type, message) =>
      DuplicateHandshakeException(type: type, message: message),
  'DuplicateOrganizationalUnitException': (type, message) =>
      DuplicateOrganizationalUnitException(type: type, message: message),
  'DuplicatePolicyAttachmentException': (type, message) =>
      DuplicatePolicyAttachmentException(type: type, message: message),
  'DuplicatePolicyException': (type, message) =>
      DuplicatePolicyException(type: type, message: message),
  'EffectivePolicyNotFoundException': (type, message) =>
      EffectivePolicyNotFoundException(type: type, message: message),
  'FinalizingOrganizationException': (type, message) =>
      FinalizingOrganizationException(type: type, message: message),
  'HandshakeAlreadyInStateException': (type, message) =>
      HandshakeAlreadyInStateException(type: type, message: message),
  'HandshakeConstraintViolationException': (type, message) =>
      HandshakeConstraintViolationException(type: type, message: message),
  'HandshakeNotFoundException': (type, message) =>
      HandshakeNotFoundException(type: type, message: message),
  'InvalidHandshakeTransitionException': (type, message) =>
      InvalidHandshakeTransitionException(type: type, message: message),
  'InvalidInputException': (type, message) =>
      InvalidInputException(type: type, message: message),
  'InvalidResponsibilityTransferTransitionException': (type, message) =>
      InvalidResponsibilityTransferTransitionException(
          type: type, message: message),
  'MalformedPolicyDocumentException': (type, message) =>
      MalformedPolicyDocumentException(type: type, message: message),
  'MasterCannotLeaveOrganizationException': (type, message) =>
      MasterCannotLeaveOrganizationException(type: type, message: message),
  'OrganizationNotEmptyException': (type, message) =>
      OrganizationNotEmptyException(type: type, message: message),
  'OrganizationalUnitNotEmptyException': (type, message) =>
      OrganizationalUnitNotEmptyException(type: type, message: message),
  'OrganizationalUnitNotFoundException': (type, message) =>
      OrganizationalUnitNotFoundException(type: type, message: message),
  'ParentNotFoundException': (type, message) =>
      ParentNotFoundException(type: type, message: message),
  'PolicyChangesInProgressException': (type, message) =>
      PolicyChangesInProgressException(type: type, message: message),
  'PolicyInUseException': (type, message) =>
      PolicyInUseException(type: type, message: message),
  'PolicyNotAttachedException': (type, message) =>
      PolicyNotAttachedException(type: type, message: message),
  'PolicyNotFoundException': (type, message) =>
      PolicyNotFoundException(type: type, message: message),
  'PolicyTypeAlreadyEnabledException': (type, message) =>
      PolicyTypeAlreadyEnabledException(type: type, message: message),
  'PolicyTypeNotAvailableForOrganizationException': (type, message) =>
      PolicyTypeNotAvailableForOrganizationException(
          type: type, message: message),
  'PolicyTypeNotEnabledException': (type, message) =>
      PolicyTypeNotEnabledException(type: type, message: message),
  'ResourcePolicyNotFoundException': (type, message) =>
      ResourcePolicyNotFoundException(type: type, message: message),
  'ResponsibilityTransferAlreadyInStatusException': (type, message) =>
      ResponsibilityTransferAlreadyInStatusException(
          type: type, message: message),
  'ResponsibilityTransferNotFoundException': (type, message) =>
      ResponsibilityTransferNotFoundException(type: type, message: message),
  'RootNotFoundException': (type, message) =>
      RootNotFoundException(type: type, message: message),
  'ServiceException': (type, message) =>
      ServiceException(type: type, message: message),
  'SourceParentNotFoundException': (type, message) =>
      SourceParentNotFoundException(type: type, message: message),
  'TargetNotFoundException': (type, message) =>
      TargetNotFoundException(type: type, message: message),
  'TooManyRequestsException': (type, message) =>
      TooManyRequestsException(type: type, message: message),
  'UnsupportedAPIEndpointException': (type, message) =>
      UnsupportedAPIEndpointException(type: type, message: message),
};
