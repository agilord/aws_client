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

import 'v2020_11_12.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// This is the API Reference for Network Firewall. This guide is for developers
/// who need detailed information about the Network Firewall API actions, data
/// types, and errors.
///
/// The REST API requires you to handle connection details, such as calculating
/// signatures, handling request retries, and error handling. For general
/// information about using the Amazon Web Services REST APIs, see <a
/// href="https://docs.aws.amazon.com/general/latest/gr/aws-apis.html">Amazon
/// Web Services APIs</a>.
///
/// To view the complete list of Amazon Web Services Regions where Network
/// Firewall is available, see <a
/// href="https://docs.aws.amazon.com/general/latest/gr/network-firewall.html">Service
/// endpoints and quotas</a> in the <i>Amazon Web Services General
/// Reference</i>.
///
/// To access Network Firewall using the IPv4 REST API endpoint:
/// <code>https://network-firewall.<region>.amazonaws.com </code>
///
/// To access Network Firewall using the Dualstack (IPv4 and IPv6) REST API
/// endpoint: <code>https://network-firewall.<region>.aws.api </code>
///
/// Alternatively, you can use one of the Amazon Web Services SDKs to access an
/// API that's tailored to the programming language or platform that you're
/// using. For more information, see <a
/// href="http://aws.amazon.com/tools/#SDKs">Amazon Web Services SDKs</a>.
///
/// For descriptions of Network Firewall features, including and step-by-step
/// instructions on how to use them through the Network Firewall console, see
/// the <a
/// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/">Network
/// Firewall Developer Guide</a>.
///
/// Network Firewall is a stateful, managed, network firewall and intrusion
/// detection and prevention service for Amazon Virtual Private Cloud (Amazon
/// VPC). With Network Firewall, you can filter traffic at the perimeter of your
/// VPC. This includes filtering traffic going to and coming from an internet
/// gateway, NAT gateway, or over VPN or Direct Connect. Network Firewall uses
/// rules that are compatible with Suricata, a free, open source network
/// analysis and threat detection engine. Network Firewall supports Suricata
/// version 7.0.8. For information about Suricata, see the <a
/// href="https://suricata.io/">Suricata website</a> and the <a
/// href="https://suricata.readthedocs.io/en/suricata-7.0.8/">Suricata User
/// Guide</a>.
///
/// You can use Network Firewall to monitor and protect your VPC traffic in a
/// number of ways. The following are just a few examples:
///
/// <ul>
/// <li>
/// Allow domains or IP addresses for known Amazon Web Services service
/// endpoints, such as Amazon S3, and block all other forms of traffic.
/// </li>
/// <li>
/// Use custom lists of known bad domains to limit the types of domain names
/// that your applications can access.
/// </li>
/// <li>
/// Perform deep packet inspection on traffic entering or leaving your VPC.
/// </li>
/// <li>
/// Use stateful protocol detection to filter protocols like HTTPS, regardless
/// of the port used.
/// </li>
/// </ul>
/// To enable Network Firewall for your VPCs, you perform steps in both Amazon
/// VPC and in Network Firewall. For information about using Amazon VPC, see <a
/// href="https://docs.aws.amazon.com/vpc/latest/userguide/">Amazon VPC User
/// Guide</a>.
///
/// To start using Network Firewall, do the following:
/// <ol>
/// <li>
/// (Optional) If you don't already have a VPC that you want to protect, create
/// it in Amazon VPC.
/// </li>
/// <li>
/// In Amazon VPC, in each Availability Zone where you want to have a firewall
/// endpoint, create a subnet for the sole use of Network Firewall.
/// </li>
/// <li>
/// In Network Firewall, define the firewall behavior as follows:
/// <ol>
/// <li>
/// Create stateless and stateful rule groups, to define the components of the
/// network traffic filtering behavior that you want your firewall to have.
/// </li>
/// <li>
/// Create a firewall policy that uses your rule groups and specifies additional
/// default traffic filtering behavior.
/// </li> </ol> </li>
/// <li>
/// In Network Firewall, create a firewall and specify your new firewall policy
/// and VPC subnets. Network Firewall creates a firewall endpoint in each subnet
/// that you specify, with the behavior that's defined in the firewall policy.
/// </li>
/// <li>
/// In Amazon VPC, use ingress routing enhancements to route traffic through the
/// new firewall endpoints.
/// </li> </ol>
/// After your firewall is established, you can add firewall endpoints for new
/// Availability Zones by following the prior steps for the Amazon VPC setup and
/// firewall subnet definitions. You can also add endpoints to Availability
/// Zones that you're using in the firewall, either for the same VPC or for
/// another VPC, by following the prior steps for the Amazon VPC setup, and
/// defining the new VPC subnets as VPC endpoint associations.
class NetworkFirewall {
  final _s.JsonProtocol _protocol;
  factory NetworkFirewall({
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
      endpointPrefix: 'network-firewall',
    );
    return NetworkFirewall._(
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
  NetworkFirewall._({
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

  /// Accepts a transit gateway attachment request for Network Firewall. When
  /// you accept the attachment request, Network Firewall creates the necessary
  /// routing components to enable traffic flow between the transit gateway and
  /// firewall endpoints.
  ///
  /// You must accept a transit gateway attachment to complete the creation of a
  /// transit gateway-attached firewall, unless auto-accept is enabled on the
  /// transit gateway. After acceptance, use <a>DescribeFirewall</a> to verify
  /// the firewall status.
  ///
  /// To reject an attachment instead of accepting it, use
  /// <a>RejectNetworkFirewallTransitGatewayAttachment</a>.
  /// <note>
  /// It can take several minutes for the attachment acceptance to complete and
  /// the firewall to become available.
  /// </note>
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [transitGatewayAttachmentId] :
  /// Required. The unique identifier of the transit gateway attachment to
  /// accept. This ID is returned in the response when creating a transit
  /// gateway-attached firewall.
  Future<AcceptNetworkFirewallTransitGatewayAttachmentResponse>
      acceptNetworkFirewallTransitGatewayAttachment({
    required String transitGatewayAttachmentId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target':
          'NetworkFirewall_20201112.AcceptNetworkFirewallTransitGatewayAttachment'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'TransitGatewayAttachmentId': transitGatewayAttachmentId,
      },
    );

    return AcceptNetworkFirewallTransitGatewayAttachmentResponse.fromJson(
        jsonResponse.body);
  }

  /// Associates the specified Availability Zones with a transit
  /// gateway-attached firewall. For each Availability Zone, Network Firewall
  /// creates a firewall endpoint to process traffic. You can specify one or
  /// more Availability Zones where you want to deploy the firewall.
  ///
  /// After adding Availability Zones, you must update your transit gateway
  /// route tables to direct traffic through the new firewall endpoints. Use
  /// <a>DescribeFirewall</a> to monitor the status of the new endpoints.
  ///
  /// May throw [InsufficientCapacityException].
  /// May throw [InternalServerError].
  /// May throw [InvalidOperationException].
  /// May throw [InvalidRequestException].
  /// May throw [InvalidTokenException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [availabilityZoneMappings] :
  /// Required. The Availability Zones where you want to create firewall
  /// endpoints. You must specify at least one Availability Zone.
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallName] :
  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [updateToken] :
  /// An optional token that you can use for optimistic locking. Network
  /// Firewall returns a token to your requests that access the firewall. The
  /// token marks the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved
  /// it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the
  /// firewall hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the firewall again to get a current copy of it with a
  /// new token. Reapply your changes as needed, then try the operation again
  /// using the new token.
  Future<AssociateAvailabilityZonesResponse> associateAvailabilityZones({
    required List<AvailabilityZoneMapping> availabilityZoneMappings,
    String? firewallArn,
    String? firewallName,
    String? updateToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.AssociateAvailabilityZones'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AvailabilityZoneMappings': availabilityZoneMappings,
        if (firewallArn != null) 'FirewallArn': firewallArn,
        if (firewallName != null) 'FirewallName': firewallName,
        if (updateToken != null) 'UpdateToken': updateToken,
      },
    );

    return AssociateAvailabilityZonesResponse.fromJson(jsonResponse.body);
  }

  /// Associates a <a>FirewallPolicy</a> to a <a>Firewall</a>.
  ///
  /// A firewall policy defines how to monitor and manage your VPC network
  /// traffic, using a collection of inspection rule groups and other settings.
  /// Each firewall requires one firewall policy association, and you can use
  /// the same firewall policy for multiple firewalls.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidOperationException].
  /// May throw [InvalidRequestException].
  /// May throw [InvalidTokenException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [firewallPolicyArn] :
  /// The Amazon Resource Name (ARN) of the firewall policy.
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallName] :
  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [updateToken] :
  /// An optional token that you can use for optimistic locking. Network
  /// Firewall returns a token to your requests that access the firewall. The
  /// token marks the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved
  /// it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the
  /// firewall hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the firewall again to get a current copy of it with a
  /// new token. Reapply your changes as needed, then try the operation again
  /// using the new token.
  Future<AssociateFirewallPolicyResponse> associateFirewallPolicy({
    required String firewallPolicyArn,
    String? firewallArn,
    String? firewallName,
    String? updateToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.AssociateFirewallPolicy'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'FirewallPolicyArn': firewallPolicyArn,
        if (firewallArn != null) 'FirewallArn': firewallArn,
        if (firewallName != null) 'FirewallName': firewallName,
        if (updateToken != null) 'UpdateToken': updateToken,
      },
    );

    return AssociateFirewallPolicyResponse.fromJson(jsonResponse.body);
  }

  /// Associates the specified subnets in the Amazon VPC to the firewall. You
  /// can specify one subnet for each of the Availability Zones that the VPC
  /// spans.
  ///
  /// This request creates an Network Firewall firewall endpoint in each of the
  /// subnets. To enable the firewall's protections, you must also modify the
  /// VPC's route tables for each subnet's Availability Zone, to redirect the
  /// traffic that's coming into and going out of the zone through the firewall
  /// endpoint.
  ///
  /// May throw [InsufficientCapacityException].
  /// May throw [InternalServerError].
  /// May throw [InvalidOperationException].
  /// May throw [InvalidRequestException].
  /// May throw [InvalidTokenException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [subnetMappings] :
  /// The IDs of the subnets that you want to associate with the firewall.
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallName] :
  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [updateToken] :
  /// An optional token that you can use for optimistic locking. Network
  /// Firewall returns a token to your requests that access the firewall. The
  /// token marks the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved
  /// it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the
  /// firewall hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the firewall again to get a current copy of it with a
  /// new token. Reapply your changes as needed, then try the operation again
  /// using the new token.
  Future<AssociateSubnetsResponse> associateSubnets({
    required List<SubnetMapping> subnetMappings,
    String? firewallArn,
    String? firewallName,
    String? updateToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.AssociateSubnets'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'SubnetMappings': subnetMappings,
        if (firewallArn != null) 'FirewallArn': firewallArn,
        if (firewallName != null) 'FirewallName': firewallName,
        if (updateToken != null) 'UpdateToken': updateToken,
      },
    );

    return AssociateSubnetsResponse.fromJson(jsonResponse.body);
  }

  /// Attaches <a>ProxyRuleGroup</a> resources to a <a>ProxyConfiguration</a>
  ///
  /// A Proxy Configuration defines the monitoring and protection behavior for a
  /// Proxy. The details of the behavior are defined in the rule groups that you
  /// add to your configuration.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [ruleGroups] :
  /// The proxy rule group(s) to attach to the proxy configuration
  ///
  /// Parameter [updateToken] :
  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy configuration. The token marks the
  /// state of the proxy configuration resource at the time of the request.
  ///
  /// To make changes to the proxy configuration, you provide the token in your
  /// request. Network Firewall uses the token to ensure that the proxy
  /// configuration hasn't changed since you last retrieved it. If it has
  /// changed, the operation fails with an <code>InvalidTokenException</code>.
  /// If this happens, retrieve the proxy configuration again to get a current
  /// copy of it with a current token. Reapply your changes as needed, then try
  /// the operation again using the new token.
  ///
  /// Parameter [proxyConfigurationArn] :
  /// The Amazon Resource Name (ARN) of a proxy configuration.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [proxyConfigurationName] :
  /// The descriptive name of the proxy configuration. You can't change the name
  /// of a proxy configuration after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<AttachRuleGroupsToProxyConfigurationResponse>
      attachRuleGroupsToProxyConfiguration({
    required List<ProxyRuleGroupAttachment> ruleGroups,
    required String updateToken,
    String? proxyConfigurationArn,
    String? proxyConfigurationName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target':
          'NetworkFirewall_20201112.AttachRuleGroupsToProxyConfiguration'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'RuleGroups': ruleGroups,
        'UpdateToken': updateToken,
        if (proxyConfigurationArn != null)
          'ProxyConfigurationArn': proxyConfigurationArn,
        if (proxyConfigurationName != null)
          'ProxyConfigurationName': proxyConfigurationName,
      },
    );

    return AttachRuleGroupsToProxyConfigurationResponse.fromJson(
        jsonResponse.body);
  }

  /// Creates a Network Firewall container association. The association monitors
  /// container lifecycle events in your Amazon ECS or Amazon EKS clusters and
  /// resolves running container addresses for use in firewall rules.
  ///
  /// May throw [InsufficientCapacityException].
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [containerAssociationName] :
  /// The descriptive name of the container association. You can't change the
  /// name of a container association after you create it.
  ///
  /// Parameter [containerMonitoringConfigurations] :
  /// The monitoring configurations for the container association. Each
  /// configuration specifies an Amazon ECS or Amazon EKS cluster to monitor and
  /// optional attribute filters to narrow which containers are tracked.
  ///
  /// Parameter [type] :
  /// The type of containers to monitor. You can't change the container type
  /// after creation. Valid values:
  ///
  /// <ul>
  /// <li>
  /// <code>ECS</code> - Amazon Elastic Container Service
  /// </li>
  /// <li>
  /// <code>EKS</code> - Amazon Elastic Kubernetes Service
  /// </li>
  /// </ul>
  ///
  /// Parameter [description] :
  /// A description of the container association.
  ///
  /// Parameter [tags] :
  /// The key:value pairs to associate with the resource.
  Future<CreateContainerAssociationResponse> createContainerAssociation({
    required String containerAssociationName,
    required List<ContainerMonitoringConfiguration>
        containerMonitoringConfigurations,
    required ContainerMonitoringType type,
    String? description,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.CreateContainerAssociation'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ContainerAssociationName': containerAssociationName,
        'ContainerMonitoringConfigurations': containerMonitoringConfigurations,
        'Type': type.value,
        if (description != null) 'Description': description,
        if (tags != null) 'Tags': tags,
      },
    );

    return CreateContainerAssociationResponse.fromJson(jsonResponse.body);
  }

  /// Creates an Network Firewall <a>Firewall</a> and accompanying
  /// <a>FirewallStatus</a> for a VPC.
  ///
  /// The firewall defines the configuration settings for an Network Firewall
  /// firewall. The settings that you can define at creation include the
  /// firewall policy, the subnets in your VPC to use for the firewall
  /// endpoints, and any tags that are attached to the firewall Amazon Web
  /// Services resource.
  ///
  /// After you create a firewall, you can provide additional settings, like the
  /// logging configuration.
  ///
  /// To update the settings for a firewall, you use the operations that apply
  /// to the settings themselves, for example <a>UpdateLoggingConfiguration</a>,
  /// <a>AssociateSubnets</a>, and <a>UpdateFirewallDeleteProtection</a>.
  ///
  /// To manage a firewall's tags, use the standard Amazon Web Services resource
  /// tagging operations, <a>ListTagsForResource</a>, <a>TagResource</a>, and
  /// <a>UntagResource</a>.
  ///
  /// To retrieve information about firewalls, use <a>ListFirewalls</a> and
  /// <a>DescribeFirewall</a>.
  ///
  /// To generate a report on the last 30 days of traffic monitored by a
  /// firewall, use <a>StartAnalysisReport</a>.
  ///
  /// May throw [InsufficientCapacityException].
  /// May throw [InternalServerError].
  /// May throw [InvalidOperationException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [firewallName] :
  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// Parameter [firewallPolicyArn] :
  /// The Amazon Resource Name (ARN) of the <a>FirewallPolicy</a> that you want
  /// to use for the firewall.
  ///
  /// Parameter [availabilityZoneChangeProtection] :
  /// Optional. A setting indicating whether the firewall is protected against
  /// changes to its Availability Zone configuration. When set to
  /// <code>TRUE</code>, you cannot add or remove Availability Zones without
  /// first disabling this protection using
  /// <a>UpdateAvailabilityZoneChangeProtection</a>.
  ///
  /// Default value: <code>FALSE</code>
  ///
  /// Parameter [availabilityZoneMappings] :
  /// Required. The Availability Zones where you want to create firewall
  /// endpoints for a transit gateway-attached firewall. You must specify at
  /// least one Availability Zone. Consider enabling the firewall in every
  /// Availability Zone where you have workloads to maintain Availability Zone
  /// isolation.
  ///
  /// You can modify Availability Zones later using
  /// <a>AssociateAvailabilityZones</a> or <a>DisassociateAvailabilityZones</a>,
  /// but this may briefly disrupt traffic. The
  /// <code>AvailabilityZoneChangeProtection</code> setting controls whether you
  /// can make these modifications.
  ///
  /// Parameter [deleteProtection] :
  /// A flag indicating whether it is possible to delete the firewall. A setting
  /// of <code>TRUE</code> indicates that the firewall is protected against
  /// deletion. Use this setting to protect against accidentally deleting a
  /// firewall that is in use. When you create a firewall, the operation
  /// initializes this flag to <code>TRUE</code>.
  ///
  /// Parameter [description] :
  /// A description of the firewall.
  ///
  /// Parameter [enabledAnalysisTypes] :
  /// An optional setting indicating the specific traffic analysis types to
  /// enable on the firewall.
  ///
  /// Parameter [encryptionConfiguration] :
  /// A complex type that contains settings for encryption of your firewall
  /// resources.
  ///
  /// Parameter [firewallPolicyChangeProtection] :
  /// A setting indicating whether the firewall is protected against a change to
  /// the firewall policy association. Use this setting to protect against
  /// accidentally modifying the firewall policy for a firewall that is in use.
  /// When you create a firewall, the operation initializes this setting to
  /// <code>TRUE</code>.
  ///
  /// Parameter [natGatewayMappings] :
  /// The NAT gateways that the firewall uses to proxy traffic when
  /// <code>NoSourcePreservation</code> is <code>TRUE</code>. Network Firewall
  /// attaches the firewall to each NAT gateway that you specify, so that egress
  /// traffic is proxied through the NAT gateway.
  ///
  /// Parameter [noSourcePreservation] :
  /// Optional. Indicates whether the firewall operates in proxy mode, in which
  /// the source IP address of the traffic is not preserved. When set to
  /// <code>TRUE</code>, the firewall proxies traffic through a NAT gateway and
  /// the traffic reaching the destination uses the NAT gateway's IP address as
  /// the source.
  ///
  /// When you set this to <code>TRUE</code>, you must specify
  /// <code>NatGatewayMappings</code> and <code>VpcEndpoint</code> instead of a
  /// top-level <code>VpcId</code> and <code>SubnetMappings</code>.
  ///
  /// You can't change this setting after you create the firewall.
  ///
  /// Default value: <code>FALSE</code>
  ///
  /// Parameter [proxySettings] :
  /// The listener configuration for a proxy mode firewall, used when
  /// <code>NoSourcePreservation</code> is <code>TRUE</code>. This specifies the
  /// ports and protocols on which the firewall's proxy listens for traffic.
  ///
  /// Parameter [subnetChangeProtection] :
  /// A setting indicating whether the firewall is protected against changes to
  /// the subnet associations. Use this setting to protect against accidentally
  /// modifying the subnet associations for a firewall that is in use. When you
  /// create a firewall, the operation initializes this setting to
  /// <code>TRUE</code>.
  ///
  /// Parameter [subnetMappings] :
  /// The public subnets to use for your Network Firewall firewalls. Each subnet
  /// must belong to a different Availability Zone in the VPC. Network Firewall
  /// creates a firewall endpoint in each subnet.
  ///
  /// Parameter [tags] :
  /// The key:value pairs to associate with the resource.
  ///
  /// Parameter [transitGatewayId] :
  /// Required when creating a transit gateway-attached firewall. The unique
  /// identifier of the transit gateway to attach to this firewall. You can
  /// provide either a transit gateway from your account or one that has been
  /// shared with you through Resource Access Manager.
  /// <important>
  /// After creating the firewall, you cannot change the transit gateway
  /// association. To use a different transit gateway, you must create a new
  /// firewall.
  /// </important>
  /// For information about creating firewalls, see <a>CreateFirewall</a>. For
  /// specific guidance about transit gateway-attached firewalls, see <a
  /// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/tgw-firewall-considerations.html">Considerations
  /// for transit gateway-attached firewalls</a> in the <i>Network Firewall
  /// Developer Guide</i>.
  ///
  /// Parameter [vpcEndpoint] :
  /// The VPC and subnets for the firewall endpoint, used when
  /// <code>NoSourcePreservation</code> is <code>TRUE</code>. Network Firewall
  /// creates the firewall endpoint in the subnets that you specify here.
  ///
  /// For proxy mode firewalls, provide the firewall's VPC and endpoint subnets
  /// through this parameter instead of the top-level <code>VpcId</code> and
  /// <code>SubnetMappings</code>.
  ///
  /// Parameter [vpcId] :
  /// The unique identifier of the VPC where Network Firewall should create the
  /// firewall.
  ///
  /// You can't change this setting after you create the firewall.
  Future<CreateFirewallResponse> createFirewall({
    required String firewallName,
    required String firewallPolicyArn,
    bool? availabilityZoneChangeProtection,
    List<AvailabilityZoneMapping>? availabilityZoneMappings,
    bool? deleteProtection,
    String? description,
    List<EnabledAnalysisType>? enabledAnalysisTypes,
    EncryptionConfiguration? encryptionConfiguration,
    bool? firewallPolicyChangeProtection,
    List<NatGatewayMapping>? natGatewayMappings,
    bool? noSourcePreservation,
    ProxySettings? proxySettings,
    bool? subnetChangeProtection,
    List<SubnetMapping>? subnetMappings,
    List<Tag>? tags,
    String? transitGatewayId,
    VpcEndpoint? vpcEndpoint,
    String? vpcId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.CreateFirewall'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'FirewallName': firewallName,
        'FirewallPolicyArn': firewallPolicyArn,
        if (availabilityZoneChangeProtection != null)
          'AvailabilityZoneChangeProtection': availabilityZoneChangeProtection,
        if (availabilityZoneMappings != null)
          'AvailabilityZoneMappings': availabilityZoneMappings,
        if (deleteProtection != null) 'DeleteProtection': deleteProtection,
        if (description != null) 'Description': description,
        if (enabledAnalysisTypes != null)
          'EnabledAnalysisTypes':
              enabledAnalysisTypes.map((e) => e.value).toList(),
        if (encryptionConfiguration != null)
          'EncryptionConfiguration': encryptionConfiguration,
        if (firewallPolicyChangeProtection != null)
          'FirewallPolicyChangeProtection': firewallPolicyChangeProtection,
        if (natGatewayMappings != null)
          'NatGatewayMappings': natGatewayMappings,
        if (noSourcePreservation != null)
          'NoSourcePreservation': noSourcePreservation,
        if (proxySettings != null) 'ProxySettings': proxySettings,
        if (subnetChangeProtection != null)
          'SubnetChangeProtection': subnetChangeProtection,
        if (subnetMappings != null) 'SubnetMappings': subnetMappings,
        if (tags != null) 'Tags': tags,
        if (transitGatewayId != null) 'TransitGatewayId': transitGatewayId,
        if (vpcEndpoint != null) 'VpcEndpoint': vpcEndpoint,
        if (vpcId != null) 'VpcId': vpcId,
      },
    );

    return CreateFirewallResponse.fromJson(jsonResponse.body);
  }

  /// Creates the firewall policy for the firewall according to the
  /// specifications.
  ///
  /// An Network Firewall firewall policy defines the behavior of a firewall, in
  /// a collection of stateless and stateful rule groups and other settings. You
  /// can use one firewall policy for multiple firewalls.
  ///
  /// May throw [InsufficientCapacityException].
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [firewallPolicy] :
  /// The rule groups and policy actions to use in the firewall policy.
  ///
  /// Parameter [firewallPolicyName] :
  /// The descriptive name of the firewall policy. You can't change the name of
  /// a firewall policy after you create it.
  ///
  /// Parameter [description] :
  /// A description of the firewall policy.
  ///
  /// Parameter [dryRun] :
  /// Indicates whether you want Network Firewall to just check the validity of
  /// the request, rather than run the request.
  ///
  /// If set to <code>TRUE</code>, Network Firewall checks whether the request
  /// can run successfully, but doesn't actually make the requested changes. The
  /// call returns the value that the request would return if you ran it with
  /// dry run set to <code>FALSE</code>, but doesn't make additions or changes
  /// to your resources. This option allows you to make sure that you have the
  /// required permissions to run the request and that your request parameters
  /// are valid.
  ///
  /// If set to <code>FALSE</code>, Network Firewall makes the requested changes
  /// to your resources.
  ///
  /// Parameter [encryptionConfiguration] :
  /// A complex type that contains settings for encryption of your firewall
  /// policy resources.
  ///
  /// Parameter [tags] :
  /// The key:value pairs to associate with the resource.
  Future<CreateFirewallPolicyResponse> createFirewallPolicy({
    required FirewallPolicy firewallPolicy,
    required String firewallPolicyName,
    String? description,
    bool? dryRun,
    EncryptionConfiguration? encryptionConfiguration,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.CreateFirewallPolicy'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'FirewallPolicy': firewallPolicy,
        'FirewallPolicyName': firewallPolicyName,
        if (description != null) 'Description': description,
        if (dryRun != null) 'DryRun': dryRun,
        if (encryptionConfiguration != null)
          'EncryptionConfiguration': encryptionConfiguration,
        if (tags != null) 'Tags': tags,
      },
    );

    return CreateFirewallPolicyResponse.fromJson(jsonResponse.body);
  }

  /// Creates an Network Firewall <a>Proxy</a>
  ///
  /// Attaches a Proxy configuration to a NAT Gateway.
  ///
  /// To manage a proxy's tags, use the standard Amazon Web Services resource
  /// tagging operations, <a>ListTagsForResource</a>, <a>TagResource</a>, and
  /// <a>UntagResource</a>.
  ///
  /// To retrieve information about proxies, use <a>ListProxies</a> and
  /// <a>DescribeProxy</a>.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [natGatewayId] :
  /// A unique identifier for the NAT gateway to use with proxy resources.
  ///
  /// Parameter [proxyName] :
  /// The descriptive name of the proxy. You can't change the name of a proxy
  /// after you create it.
  ///
  /// Parameter [tlsInterceptProperties] :
  /// TLS decryption on traffic to filter on attributes in the HTTP header.
  ///
  /// Parameter [listenerProperties] :
  /// Listener properties for HTTP and HTTPS traffic.
  ///
  /// Parameter [proxyConfigurationArn] :
  /// The Amazon Resource Name (ARN) of a proxy configuration.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [proxyConfigurationName] :
  /// The descriptive name of the proxy configuration. You can't change the name
  /// of a proxy configuration after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [tags] :
  /// The key:value pairs to associate with the resource.
  Future<CreateProxyResponse> createProxy({
    required String natGatewayId,
    required String proxyName,
    required TlsInterceptPropertiesRequest tlsInterceptProperties,
    List<ListenerPropertyRequest>? listenerProperties,
    String? proxyConfigurationArn,
    String? proxyConfigurationName,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.CreateProxy'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'NatGatewayId': natGatewayId,
        'ProxyName': proxyName,
        'TlsInterceptProperties': tlsInterceptProperties,
        if (listenerProperties != null)
          'ListenerProperties': listenerProperties,
        if (proxyConfigurationArn != null)
          'ProxyConfigurationArn': proxyConfigurationArn,
        if (proxyConfigurationName != null)
          'ProxyConfigurationName': proxyConfigurationName,
        if (tags != null) 'Tags': tags,
      },
    );

    return CreateProxyResponse.fromJson(jsonResponse.body);
  }

  /// Creates an Network Firewall <a>ProxyConfiguration</a>
  ///
  /// A Proxy Configuration defines the monitoring and protection behavior for a
  /// Proxy. The details of the behavior are defined in the rule groups that you
  /// add to your configuration.
  ///
  /// To manage a proxy configuration's tags, use the standard Amazon Web
  /// Services resource tagging operations, <a>ListTagsForResource</a>,
  /// <a>TagResource</a>, and <a>UntagResource</a>.
  ///
  /// To retrieve information about proxies, use <a>ListProxyConfigurations</a>
  /// and <a>DescribeProxyConfiguration</a>.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [defaultRulePhaseActions] :
  /// Evaluation points in the traffic flow where rules are applied. There are
  /// three phases in a traffic where the rule match is applied.
  ///
  /// Parameter [proxyConfigurationName] :
  /// The descriptive name of the proxy configuration. You can't change the name
  /// of a proxy configuration after you create it.
  ///
  /// Parameter [description] :
  /// A description of the proxy configuration.
  ///
  /// Parameter [ruleGroupArns] :
  /// The proxy rule group arn(s) to attach to the proxy configuration.
  ///
  /// You must specify the ARNs or the names, and you can specify both.
  ///
  /// Parameter [ruleGroupNames] :
  /// The proxy rule group name(s) to attach to the proxy configuration.
  ///
  /// You must specify the ARNs or the names, and you can specify both.
  ///
  /// Parameter [tags] :
  /// The key:value pairs to associate with the resource.
  Future<CreateProxyConfigurationResponse> createProxyConfiguration({
    required ProxyConfigDefaultRulePhaseActionsRequest defaultRulePhaseActions,
    required String proxyConfigurationName,
    String? description,
    List<String>? ruleGroupArns,
    List<String>? ruleGroupNames,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.CreateProxyConfiguration'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'DefaultRulePhaseActions': defaultRulePhaseActions,
        'ProxyConfigurationName': proxyConfigurationName,
        if (description != null) 'Description': description,
        if (ruleGroupArns != null) 'RuleGroupArns': ruleGroupArns,
        if (ruleGroupNames != null) 'RuleGroupNames': ruleGroupNames,
        if (tags != null) 'Tags': tags,
      },
    );

    return CreateProxyConfigurationResponse.fromJson(jsonResponse.body);
  }

  /// Creates an Network Firewall <a>ProxyRuleGroup</a>
  ///
  /// Collections of related proxy filtering rules. Rule groups help you manage
  /// and reuse sets of rules across multiple proxy configurations.
  ///
  /// To manage a proxy rule group's tags, use the standard Amazon Web Services
  /// resource tagging operations, <a>ListTagsForResource</a>,
  /// <a>TagResource</a>, and <a>UntagResource</a>.
  ///
  /// To retrieve information about proxy rule groups, use
  /// <a>ListProxyRuleGroups</a> and <a>DescribeProxyRuleGroup</a>.
  ///
  /// To retrieve information about individual proxy rules, use
  /// <a>DescribeProxyRuleGroup</a> and <a>DescribeProxyRule</a>.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [proxyRuleGroupName] :
  /// The descriptive name of the proxy rule group. You can't change the name of
  /// a proxy rule group after you create it.
  ///
  /// Parameter [description] :
  /// A description of the proxy rule group.
  ///
  /// Parameter [rules] :
  /// Individual rules that define match conditions and actions for
  /// application-layer traffic. Rules specify what to inspect (domains,
  /// headers, methods) and what action to take (allow, deny, alert).
  ///
  /// Parameter [tags] :
  /// The key:value pairs to associate with the resource.
  Future<CreateProxyRuleGroupResponse> createProxyRuleGroup({
    required String proxyRuleGroupName,
    String? description,
    ProxyRulesByRequestPhase? rules,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.CreateProxyRuleGroup'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ProxyRuleGroupName': proxyRuleGroupName,
        if (description != null) 'Description': description,
        if (rules != null) 'Rules': rules,
        if (tags != null) 'Tags': tags,
      },
    );

    return CreateProxyRuleGroupResponse.fromJson(jsonResponse.body);
  }

  /// Creates Network Firewall <a>ProxyRule</a> resources.
  ///
  /// Attaches new proxy rule(s) to an existing proxy rule group.
  ///
  /// To retrieve information about individual proxy rules, use
  /// <a>DescribeProxyRuleGroup</a> and <a>DescribeProxyRule</a>.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [rules] :
  /// Individual rules that define match conditions and actions for
  /// application-layer traffic. Rules specify what to inspect (domains,
  /// headers, methods) and what action to take (allow, deny, alert).
  ///
  /// Parameter [proxyRuleGroupArn] :
  /// The Amazon Resource Name (ARN) of a proxy rule group.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [proxyRuleGroupName] :
  /// The descriptive name of the proxy rule group. You can't change the name of
  /// a proxy rule group after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<CreateProxyRulesResponse> createProxyRules({
    required CreateProxyRulesByRequestPhase rules,
    String? proxyRuleGroupArn,
    String? proxyRuleGroupName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.CreateProxyRules'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Rules': rules,
        if (proxyRuleGroupArn != null) 'ProxyRuleGroupArn': proxyRuleGroupArn,
        if (proxyRuleGroupName != null)
          'ProxyRuleGroupName': proxyRuleGroupName,
      },
    );

    return CreateProxyRulesResponse.fromJson(jsonResponse.body);
  }

  /// Creates the specified stateless or stateful rule group, which includes the
  /// rules for network traffic inspection, a capacity setting, and tags.
  ///
  /// You provide your rule group specification in your request using either
  /// <code>RuleGroup</code> or <code>Rules</code>.
  ///
  /// May throw [InsufficientCapacityException].
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [capacity] :
  /// The maximum operating resources that this rule group can use. Rule group
  /// capacity is fixed at creation. When you update a rule group, you are
  /// limited to this capacity. When you reference a rule group from a firewall
  /// policy, Network Firewall reserves this capacity for the rule group.
  ///
  /// You can retrieve the capacity that would be required for a rule group
  /// before you create the rule group by calling <a>CreateRuleGroup</a> with
  /// <code>DryRun</code> set to <code>TRUE</code>.
  /// <note>
  /// You can't change or exceed this capacity when you update the rule group,
  /// so leave room for your rule group to grow.
  /// </note>
  /// <b>Capacity for a stateless rule group</b>
  ///
  /// For a stateless rule group, the capacity required is the sum of the
  /// capacity requirements of the individual rules that you expect to have in
  /// the rule group.
  ///
  /// To calculate the capacity requirement of a single rule, multiply the
  /// capacity requirement values of each of the rule's match settings:
  ///
  /// <ul>
  /// <li>
  /// A match setting with no criteria specified has a value of 1.
  /// </li>
  /// <li>
  /// A match setting with <code>Any</code> specified has a value of 1.
  /// </li>
  /// <li>
  /// All other match settings have a value equal to the number of elements
  /// provided in the setting. For example, a protocol setting \["UDP"\] and a
  /// source setting \["10.0.0.0/24"\] each have a value of 1. A protocol
  /// setting \["UDP","TCP"\] has a value of 2. A source setting
  /// \["10.0.0.0/24","10.0.0.1/24","10.0.0.2/24"\] has a value of 3.
  /// </li>
  /// </ul>
  /// A rule with no criteria specified in any of its match settings has a
  /// capacity requirement of 1. A rule with protocol setting \["UDP","TCP"\],
  /// source setting \["10.0.0.0/24","10.0.0.1/24","10.0.0.2/24"\], and a single
  /// specification or no specification for each of the other match settings has
  /// a capacity requirement of 6.
  ///
  /// <b>Capacity for a stateful rule group</b>
  ///
  /// For a stateful rule group, the minimum capacity required is the number of
  /// individual rules that you expect to have in the rule group.
  ///
  /// Parameter [ruleGroupName] :
  /// The descriptive name of the rule group. You can't change the name of a
  /// rule group after you create it.
  ///
  /// Parameter [type] :
  /// Indicates whether the rule group is stateless or stateful. If the rule
  /// group is stateless, it contains stateless rules. If it is stateful, it
  /// contains stateful rules.
  ///
  /// Parameter [analyzeRuleGroup] :
  /// Indicates whether you want Network Firewall to analyze the stateless rules
  /// in the rule group for rule behavior such as asymmetric routing. If set to
  /// <code>TRUE</code>, Network Firewall runs the analysis and then creates the
  /// rule group for you. To run the stateless rule group analyzer without
  /// creating the rule group, set <code>DryRun</code> to <code>TRUE</code>.
  ///
  /// Parameter [description] :
  /// A description of the rule group.
  ///
  /// Parameter [dryRun] :
  /// Indicates whether you want Network Firewall to just check the validity of
  /// the request, rather than run the request.
  ///
  /// If set to <code>TRUE</code>, Network Firewall checks whether the request
  /// can run successfully, but doesn't actually make the requested changes. The
  /// call returns the value that the request would return if you ran it with
  /// dry run set to <code>FALSE</code>, but doesn't make additions or changes
  /// to your resources. This option allows you to make sure that you have the
  /// required permissions to run the request and that your request parameters
  /// are valid.
  ///
  /// If set to <code>FALSE</code>, Network Firewall makes the requested changes
  /// to your resources.
  ///
  /// Parameter [encryptionConfiguration] :
  /// A complex type that contains settings for encryption of your rule group
  /// resources.
  ///
  /// Parameter [ruleGroup] :
  /// An object that defines the rule group rules.
  /// <note>
  /// You must provide either this rule group setting or a <code>Rules</code>
  /// setting, but not both.
  /// </note>
  ///
  /// Parameter [rules] :
  /// A string containing stateful rule group rules specifications in Suricata
  /// flat format, with one rule per line. Use this to import your existing
  /// Suricata compatible rule groups.
  /// <note>
  /// You must provide either this rules setting or a populated
  /// <code>RuleGroup</code> setting, but not both.
  /// </note>
  /// You can provide your rule group specification in Suricata flat format
  /// through this setting when you create or update your rule group. The call
  /// response returns a <a>RuleGroup</a> object that Network Firewall has
  /// populated from your string.
  ///
  /// Parameter [sourceMetadata] :
  /// A complex type that contains metadata about the rule group that your own
  /// rule group is copied from. You can use the metadata to keep track of
  /// updates made to the originating rule group.
  ///
  /// Parameter [summaryConfiguration] :
  /// An object that contains a <code>RuleOptions</code> array of strings. You
  /// use <code>RuleOptions</code> to determine which of the following
  /// <a>RuleSummary</a> values are returned in response to
  /// <code>DescribeRuleGroupSummary</code>.
  ///
  /// <ul>
  /// <li>
  /// <code>Metadata</code> - returns
  /// </li>
  /// <li>
  /// <code>Msg</code>
  /// </li>
  /// <li>
  /// <code>SID</code>
  /// </li>
  /// </ul>
  ///
  /// Parameter [tags] :
  /// The key:value pairs to associate with the resource.
  Future<CreateRuleGroupResponse> createRuleGroup({
    required int capacity,
    required String ruleGroupName,
    required RuleGroupType type,
    bool? analyzeRuleGroup,
    String? description,
    bool? dryRun,
    EncryptionConfiguration? encryptionConfiguration,
    RuleGroup? ruleGroup,
    String? rules,
    SourceMetadata? sourceMetadata,
    SummaryConfiguration? summaryConfiguration,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.CreateRuleGroup'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Capacity': capacity,
        'RuleGroupName': ruleGroupName,
        'Type': type.value,
        if (analyzeRuleGroup != null) 'AnalyzeRuleGroup': analyzeRuleGroup,
        if (description != null) 'Description': description,
        if (dryRun != null) 'DryRun': dryRun,
        if (encryptionConfiguration != null)
          'EncryptionConfiguration': encryptionConfiguration,
        if (ruleGroup != null) 'RuleGroup': ruleGroup,
        if (rules != null) 'Rules': rules,
        if (sourceMetadata != null) 'SourceMetadata': sourceMetadata,
        if (summaryConfiguration != null)
          'SummaryConfiguration': summaryConfiguration,
        if (tags != null) 'Tags': tags,
      },
    );

    return CreateRuleGroupResponse.fromJson(jsonResponse.body);
  }

  /// Creates an Network Firewall TLS inspection configuration. Network Firewall
  /// uses TLS inspection configurations to decrypt your firewall's inbound and
  /// outbound SSL/TLS traffic. After decryption, Network Firewall inspects the
  /// traffic according to your firewall policy's stateful rules, and then
  /// re-encrypts it before sending it to its destination. You can enable
  /// inspection of your firewall's inbound traffic, outbound traffic, or both.
  /// To use TLS inspection with your firewall, you must first import or
  /// provision certificates using ACM, create a TLS inspection configuration,
  /// add that configuration to a new firewall policy, and then associate that
  /// policy with your firewall.
  ///
  /// To update the settings for a TLS inspection configuration, use
  /// <a>UpdateTLSInspectionConfiguration</a>.
  ///
  /// To manage a TLS inspection configuration's tags, use the standard Amazon
  /// Web Services resource tagging operations, <a>ListTagsForResource</a>,
  /// <a>TagResource</a>, and <a>UntagResource</a>.
  ///
  /// To retrieve information about TLS inspection configurations, use
  /// <a>ListTLSInspectionConfigurations</a> and
  /// <a>DescribeTLSInspectionConfiguration</a>.
  ///
  /// For more information about TLS inspection configurations, see <a
  /// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/tls-inspection.html">Inspecting
  /// SSL/TLS traffic with TLS inspection configurations</a> in the <i>Network
  /// Firewall Developer Guide</i>.
  ///
  /// May throw [InsufficientCapacityException].
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [tLSInspectionConfiguration] :
  /// The object that defines a TLS inspection configuration. This, along with
  /// <a>TLSInspectionConfigurationResponse</a>, define the TLS inspection
  /// configuration. You can retrieve all objects for a TLS inspection
  /// configuration by calling <a>DescribeTLSInspectionConfiguration</a>.
  ///
  /// Network Firewall uses a TLS inspection configuration to decrypt traffic.
  /// Network Firewall re-encrypts the traffic before sending it to its
  /// destination.
  ///
  /// To use a TLS inspection configuration, you add it to a new Network
  /// Firewall firewall policy, then you apply the firewall policy to a
  /// firewall. Network Firewall acts as a proxy service to decrypt and inspect
  /// the traffic traveling through your firewalls. You can reference a TLS
  /// inspection configuration from more than one firewall policy, and you can
  /// use a firewall policy in more than one firewall. For more information
  /// about using TLS inspection configurations, see <a
  /// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/tls-inspection.html">Inspecting
  /// SSL/TLS traffic with TLS inspection configurations</a> in the <i>Network
  /// Firewall Developer Guide</i>.
  ///
  /// Parameter [tLSInspectionConfigurationName] :
  /// The descriptive name of the TLS inspection configuration. You can't change
  /// the name of a TLS inspection configuration after you create it.
  ///
  /// Parameter [description] :
  /// A description of the TLS inspection configuration.
  ///
  /// Parameter [tags] :
  /// The key:value pairs to associate with the resource.
  Future<CreateTLSInspectionConfigurationResponse>
      createTLSInspectionConfiguration({
    required TLSInspectionConfiguration tLSInspectionConfiguration,
    required String tLSInspectionConfigurationName,
    String? description,
    EncryptionConfiguration? encryptionConfiguration,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target':
          'NetworkFirewall_20201112.CreateTLSInspectionConfiguration'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'TLSInspectionConfiguration': tLSInspectionConfiguration,
        'TLSInspectionConfigurationName': tLSInspectionConfigurationName,
        if (description != null) 'Description': description,
        if (encryptionConfiguration != null)
          'EncryptionConfiguration': encryptionConfiguration,
        if (tags != null) 'Tags': tags,
      },
    );

    return CreateTLSInspectionConfigurationResponse.fromJson(jsonResponse.body);
  }

  /// Creates a firewall endpoint for an Network Firewall firewall. This type of
  /// firewall endpoint is independent of the firewall endpoints that you
  /// specify in the <code>Firewall</code> itself, and you define it in addition
  /// to those endpoints after the firewall has been created. You can define a
  /// VPC endpoint association using a different VPC than the one you used in
  /// the firewall specifications.
  ///
  /// May throw [InsufficientCapacityException].
  /// May throw [InternalServerError].
  /// May throw [InvalidOperationException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// Parameter [vpcId] :
  /// The unique identifier of the VPC where you want to create a firewall
  /// endpoint.
  ///
  /// Parameter [description] :
  /// A description of the VPC endpoint association.
  ///
  /// Parameter [tags] :
  /// The key:value pairs to associate with the resource.
  Future<CreateVpcEndpointAssociationResponse> createVpcEndpointAssociation({
    required String firewallArn,
    required SubnetMapping subnetMapping,
    required String vpcId,
    String? description,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.CreateVpcEndpointAssociation'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'FirewallArn': firewallArn,
        'SubnetMapping': subnetMapping,
        'VpcId': vpcId,
        if (description != null) 'Description': description,
        if (tags != null) 'Tags': tags,
      },
    );

    return CreateVpcEndpointAssociationResponse.fromJson(jsonResponse.body);
  }

  /// Deletes a container association. The resource transitions to a
  /// <code>DELETING</code> state. Deletion is asynchronous - Network Firewall
  /// returns immediately while cleanup proceeds in the background. You can't
  /// delete a container association while a rule group references it.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidOperationException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [containerAssociationArn] :
  /// The Amazon Resource Name (ARN) of the container association.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [containerAssociationName] :
  /// The descriptive name of the container association.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<DeleteContainerAssociationResponse> deleteContainerAssociation({
    String? containerAssociationArn,
    String? containerAssociationName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DeleteContainerAssociation'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (containerAssociationArn != null)
          'ContainerAssociationArn': containerAssociationArn,
        if (containerAssociationName != null)
          'ContainerAssociationName': containerAssociationName,
      },
    );

    return DeleteContainerAssociationResponse.fromJson(jsonResponse.body);
  }

  /// Deletes the specified <a>Firewall</a> and its <a>FirewallStatus</a>. This
  /// operation requires the firewall's <code>DeleteProtection</code> flag to be
  /// <code>FALSE</code>. You can't revert this operation.
  ///
  /// You can check whether a firewall is in use by reviewing the route tables
  /// for the Availability Zones where you have firewall subnet mappings.
  /// Retrieve the subnet mappings by calling <a>DescribeFirewall</a>. You
  /// define and update the route tables through Amazon VPC. As needed, update
  /// the route tables for the zones to remove the firewall endpoints. When the
  /// route tables no longer use the firewall endpoints, you can remove the
  /// firewall safely.
  ///
  /// To delete a firewall, remove the delete protection if you need to using
  /// <a>UpdateFirewallDeleteProtection</a>, then delete the firewall by calling
  /// <a>DeleteFirewall</a>.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidOperationException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallName] :
  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<DeleteFirewallResponse> deleteFirewall({
    String? firewallArn,
    String? firewallName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DeleteFirewall'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (firewallArn != null) 'FirewallArn': firewallArn,
        if (firewallName != null) 'FirewallName': firewallName,
      },
    );

    return DeleteFirewallResponse.fromJson(jsonResponse.body);
  }

  /// Deletes the specified <a>FirewallPolicy</a>.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidOperationException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [firewallPolicyArn] :
  /// The Amazon Resource Name (ARN) of the firewall policy.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallPolicyName] :
  /// The descriptive name of the firewall policy. You can't change the name of
  /// a firewall policy after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<DeleteFirewallPolicyResponse> deleteFirewallPolicy({
    String? firewallPolicyArn,
    String? firewallPolicyName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DeleteFirewallPolicy'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (firewallPolicyArn != null) 'FirewallPolicyArn': firewallPolicyArn,
        if (firewallPolicyName != null)
          'FirewallPolicyName': firewallPolicyName,
      },
    );

    return DeleteFirewallPolicyResponse.fromJson(jsonResponse.body);
  }

  /// Deletes a transit gateway attachment from a Network Firewall. Either the
  /// firewall owner or the transit gateway owner can delete the attachment.
  /// <important>
  /// After you delete a transit gateway attachment, traffic will no longer flow
  /// through the firewall endpoints.
  /// </important>
  /// After you initiate the delete operation, use <a>DescribeFirewall</a> to
  /// monitor the deletion status.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [transitGatewayAttachmentId] :
  /// Required. The unique identifier of the transit gateway attachment to
  /// delete.
  Future<DeleteNetworkFirewallTransitGatewayAttachmentResponse>
      deleteNetworkFirewallTransitGatewayAttachment({
    required String transitGatewayAttachmentId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target':
          'NetworkFirewall_20201112.DeleteNetworkFirewallTransitGatewayAttachment'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'TransitGatewayAttachmentId': transitGatewayAttachmentId,
      },
    );

    return DeleteNetworkFirewallTransitGatewayAttachmentResponse.fromJson(
        jsonResponse.body);
  }

  /// Deletes the specified <a>Proxy</a>.
  ///
  /// Detaches a Proxy configuration from a NAT Gateway.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [natGatewayId] :
  /// The NAT Gateway the proxy is attached to.
  ///
  /// Parameter [proxyArn] :
  /// The Amazon Resource Name (ARN) of a proxy.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [proxyName] :
  /// The descriptive name of the proxy. You can't change the name of a proxy
  /// after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<DeleteProxyResponse> deleteProxy({
    required String natGatewayId,
    String? proxyArn,
    String? proxyName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DeleteProxy'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'NatGatewayId': natGatewayId,
        if (proxyArn != null) 'ProxyArn': proxyArn,
        if (proxyName != null) 'ProxyName': proxyName,
      },
    );

    return DeleteProxyResponse.fromJson(jsonResponse.body);
  }

  /// Deletes the specified <a>ProxyConfiguration</a>.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [proxyConfigurationArn] :
  /// The Amazon Resource Name (ARN) of a proxy configuration.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [proxyConfigurationName] :
  /// The descriptive name of the proxy configuration. You can't change the name
  /// of a proxy configuration after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<DeleteProxyConfigurationResponse> deleteProxyConfiguration({
    String? proxyConfigurationArn,
    String? proxyConfigurationName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DeleteProxyConfiguration'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (proxyConfigurationArn != null)
          'ProxyConfigurationArn': proxyConfigurationArn,
        if (proxyConfigurationName != null)
          'ProxyConfigurationName': proxyConfigurationName,
      },
    );

    return DeleteProxyConfigurationResponse.fromJson(jsonResponse.body);
  }

  /// Deletes the specified <a>ProxyRuleGroup</a>.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [proxyRuleGroupArn] :
  /// The Amazon Resource Name (ARN) of a proxy rule group.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [proxyRuleGroupName] :
  /// The descriptive name of the proxy rule group. You can't change the name of
  /// a proxy rule group after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<DeleteProxyRuleGroupResponse> deleteProxyRuleGroup({
    String? proxyRuleGroupArn,
    String? proxyRuleGroupName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DeleteProxyRuleGroup'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (proxyRuleGroupArn != null) 'ProxyRuleGroupArn': proxyRuleGroupArn,
        if (proxyRuleGroupName != null)
          'ProxyRuleGroupName': proxyRuleGroupName,
      },
    );

    return DeleteProxyRuleGroupResponse.fromJson(jsonResponse.body);
  }

  /// Deletes the specified <a>ProxyRule</a>(s). currently attached to a
  /// <a>ProxyRuleGroup</a>
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [rules] :
  /// The proxy rule(s) to remove from the existing proxy rule group.
  ///
  /// Parameter [proxyRuleGroupArn] :
  /// The Amazon Resource Name (ARN) of a proxy rule group.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [proxyRuleGroupName] :
  /// The descriptive name of the proxy rule group. You can't change the name of
  /// a proxy rule group after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<DeleteProxyRulesResponse> deleteProxyRules({
    required List<String> rules,
    String? proxyRuleGroupArn,
    String? proxyRuleGroupName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DeleteProxyRules'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Rules': rules,
        if (proxyRuleGroupArn != null) 'ProxyRuleGroupArn': proxyRuleGroupArn,
        if (proxyRuleGroupName != null)
          'ProxyRuleGroupName': proxyRuleGroupName,
      },
    );

    return DeleteProxyRulesResponse.fromJson(jsonResponse.body);
  }

  /// Deletes a resource policy that you created in a <a>PutResourcePolicy</a>
  /// request.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [InvalidResourcePolicyException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) of the rule group or firewall policy whose
  /// resource policy you want to delete.
  Future<void> deleteResourcePolicy({
    required String resourceArn,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DeleteResourcePolicy'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceArn': resourceArn,
      },
    );
  }

  /// Deletes the specified <a>RuleGroup</a>.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidOperationException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [ruleGroupArn] :
  /// The Amazon Resource Name (ARN) of the rule group.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [ruleGroupName] :
  /// The descriptive name of the rule group. You can't change the name of a
  /// rule group after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [type] :
  /// Indicates whether the rule group is stateless or stateful. If the rule
  /// group is stateless, it contains stateless rules. If it is stateful, it
  /// contains stateful rules.
  /// <note>
  /// This setting is required for requests that do not include the
  /// <code>RuleGroupARN</code>.
  /// </note>
  Future<DeleteRuleGroupResponse> deleteRuleGroup({
    String? ruleGroupArn,
    String? ruleGroupName,
    RuleGroupType? type,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DeleteRuleGroup'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (ruleGroupArn != null) 'RuleGroupArn': ruleGroupArn,
        if (ruleGroupName != null) 'RuleGroupName': ruleGroupName,
        if (type != null) 'Type': type.value,
      },
    );

    return DeleteRuleGroupResponse.fromJson(jsonResponse.body);
  }

  /// Deletes the specified <a>TLSInspectionConfiguration</a>.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidOperationException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [tLSInspectionConfigurationArn] :
  /// The Amazon Resource Name (ARN) of the TLS inspection configuration.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [tLSInspectionConfigurationName] :
  /// The descriptive name of the TLS inspection configuration. You can't change
  /// the name of a TLS inspection configuration after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<DeleteTLSInspectionConfigurationResponse>
      deleteTLSInspectionConfiguration({
    String? tLSInspectionConfigurationArn,
    String? tLSInspectionConfigurationName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target':
          'NetworkFirewall_20201112.DeleteTLSInspectionConfiguration'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (tLSInspectionConfigurationArn != null)
          'TLSInspectionConfigurationArn': tLSInspectionConfigurationArn,
        if (tLSInspectionConfigurationName != null)
          'TLSInspectionConfigurationName': tLSInspectionConfigurationName,
      },
    );

    return DeleteTLSInspectionConfigurationResponse.fromJson(jsonResponse.body);
  }

  /// Deletes the specified <a>VpcEndpointAssociation</a>.
  ///
  /// You can check whether an endpoint association is in use by reviewing the
  /// route tables for the Availability Zones where you have the endpoint subnet
  /// mapping. You can retrieve the subnet mapping by calling
  /// <a>DescribeVpcEndpointAssociation</a>. You define and update the route
  /// tables through Amazon VPC. As needed, update the route tables for the
  /// Availability Zone to remove the firewall endpoint for the association.
  /// When the route tables no longer use the firewall endpoint, you can remove
  /// the endpoint association safely.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidOperationException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [vpcEndpointAssociationArn] :
  /// The Amazon Resource Name (ARN) of a VPC endpoint association.
  Future<DeleteVpcEndpointAssociationResponse> deleteVpcEndpointAssociation({
    required String vpcEndpointAssociationArn,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DeleteVpcEndpointAssociation'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'VpcEndpointAssociationArn': vpcEndpointAssociationArn,
      },
    );

    return DeleteVpcEndpointAssociationResponse.fromJson(jsonResponse.body);
  }

  /// Retrieves the configuration and status of a container association.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [containerAssociationArn] :
  /// The Amazon Resource Name (ARN) of the container association.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [containerAssociationName] :
  /// The descriptive name of the container association.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<DescribeContainerAssociationResponse> describeContainerAssociation({
    String? containerAssociationArn,
    String? containerAssociationName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DescribeContainerAssociation'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (containerAssociationArn != null)
          'ContainerAssociationArn': containerAssociationArn,
        if (containerAssociationName != null)
          'ContainerAssociationName': containerAssociationName,
      },
    );

    return DescribeContainerAssociationResponse.fromJson(jsonResponse.body);
  }

  /// Returns the data objects for the specified firewall.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallName] :
  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<DescribeFirewallResponse> describeFirewall({
    String? firewallArn,
    String? firewallName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DescribeFirewall'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (firewallArn != null) 'FirewallArn': firewallArn,
        if (firewallName != null) 'FirewallName': firewallName,
      },
    );

    return DescribeFirewallResponse.fromJson(jsonResponse.body);
  }

  /// Returns the high-level information about a firewall, including the
  /// Availability Zones where the Firewall is currently in use.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  Future<DescribeFirewallMetadataResponse> describeFirewallMetadata({
    String? firewallArn,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DescribeFirewallMetadata'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (firewallArn != null) 'FirewallArn': firewallArn,
      },
    );

    return DescribeFirewallMetadataResponse.fromJson(jsonResponse.body);
  }

  /// Returns the data objects for the specified firewall policy.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [firewallPolicyArn] :
  /// The Amazon Resource Name (ARN) of the firewall policy.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallPolicyName] :
  /// The descriptive name of the firewall policy. You can't change the name of
  /// a firewall policy after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<DescribeFirewallPolicyResponse> describeFirewallPolicy({
    String? firewallPolicyArn,
    String? firewallPolicyName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DescribeFirewallPolicy'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (firewallPolicyArn != null) 'FirewallPolicyArn': firewallPolicyArn,
        if (firewallPolicyName != null)
          'FirewallPolicyName': firewallPolicyName,
      },
    );

    return DescribeFirewallPolicyResponse.fromJson(jsonResponse.body);
  }

  /// Returns key information about a specific flow operation.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// Parameter [flowOperationId] :
  /// A unique identifier for the flow operation. This ID is returned in the
  /// responses to start and list commands. You provide to describe commands.
  ///
  /// Parameter [availabilityZone] :
  /// The ID of the Availability Zone where the firewall is located. For
  /// example, <code>us-east-2a</code>.
  ///
  /// Defines the scope a flow operation. You can use up to 20 filters to
  /// configure a single flow operation.
  ///
  /// Parameter [vpcEndpointAssociationArn] :
  /// The Amazon Resource Name (ARN) of a VPC endpoint association.
  ///
  /// Parameter [vpcEndpointId] :
  /// A unique identifier for the primary endpoint associated with a firewall.
  Future<DescribeFlowOperationResponse> describeFlowOperation({
    required String firewallArn,
    required String flowOperationId,
    String? availabilityZone,
    String? vpcEndpointAssociationArn,
    String? vpcEndpointId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DescribeFlowOperation'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'FirewallArn': firewallArn,
        'FlowOperationId': flowOperationId,
        if (availabilityZone != null) 'AvailabilityZone': availabilityZone,
        if (vpcEndpointAssociationArn != null)
          'VpcEndpointAssociationArn': vpcEndpointAssociationArn,
        if (vpcEndpointId != null) 'VpcEndpointId': vpcEndpointId,
      },
    );

    return DescribeFlowOperationResponse.fromJson(jsonResponse.body);
  }

  /// Returns the logging configuration for the specified firewall.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallName] :
  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<DescribeLoggingConfigurationResponse> describeLoggingConfiguration({
    String? firewallArn,
    String? firewallName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DescribeLoggingConfiguration'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (firewallArn != null) 'FirewallArn': firewallArn,
        if (firewallName != null) 'FirewallName': firewallName,
      },
    );

    return DescribeLoggingConfigurationResponse.fromJson(jsonResponse.body);
  }

  /// Returns the data objects for the specified proxy.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [proxyArn] :
  /// The Amazon Resource Name (ARN) of a proxy.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [proxyName] :
  /// The descriptive name of the proxy. You can't change the name of a proxy
  /// after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<DescribeProxyResponse> describeProxy({
    String? proxyArn,
    String? proxyName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DescribeProxy'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (proxyArn != null) 'ProxyArn': proxyArn,
        if (proxyName != null) 'ProxyName': proxyName,
      },
    );

    return DescribeProxyResponse.fromJson(jsonResponse.body);
  }

  /// Returns the data objects for the specified proxy configuration.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [proxyConfigurationArn] :
  /// The Amazon Resource Name (ARN) of a proxy configuration.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [proxyConfigurationName] :
  /// The descriptive name of the proxy configuration. You can't change the name
  /// of a proxy configuration after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<DescribeProxyConfigurationResponse> describeProxyConfiguration({
    String? proxyConfigurationArn,
    String? proxyConfigurationName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DescribeProxyConfiguration'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (proxyConfigurationArn != null)
          'ProxyConfigurationArn': proxyConfigurationArn,
        if (proxyConfigurationName != null)
          'ProxyConfigurationName': proxyConfigurationName,
      },
    );

    return DescribeProxyConfigurationResponse.fromJson(jsonResponse.body);
  }

  /// Returns the data objects for the specified proxy configuration for the
  /// specified proxy rule group.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [proxyRuleName] :
  /// The descriptive name of the proxy rule. You can't change the name of a
  /// proxy rule after you create it.
  ///
  /// Parameter [proxyRuleGroupArn] :
  /// The Amazon Resource Name (ARN) of a proxy rule group.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [proxyRuleGroupName] :
  /// The descriptive name of the proxy rule group. You can't change the name of
  /// a proxy rule group after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<DescribeProxyRuleResponse> describeProxyRule({
    required String proxyRuleName,
    String? proxyRuleGroupArn,
    String? proxyRuleGroupName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DescribeProxyRule'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ProxyRuleName': proxyRuleName,
        if (proxyRuleGroupArn != null) 'ProxyRuleGroupArn': proxyRuleGroupArn,
        if (proxyRuleGroupName != null)
          'ProxyRuleGroupName': proxyRuleGroupName,
      },
    );

    return DescribeProxyRuleResponse.fromJson(jsonResponse.body);
  }

  /// Returns the data objects for the specified proxy rule group.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [proxyRuleGroupArn] :
  /// The Amazon Resource Name (ARN) of a proxy rule group.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [proxyRuleGroupName] :
  /// The descriptive name of the proxy rule group. You can't change the name of
  /// a proxy rule group after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<DescribeProxyRuleGroupResponse> describeProxyRuleGroup({
    String? proxyRuleGroupArn,
    String? proxyRuleGroupName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DescribeProxyRuleGroup'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (proxyRuleGroupArn != null) 'ProxyRuleGroupArn': proxyRuleGroupArn,
        if (proxyRuleGroupName != null)
          'ProxyRuleGroupName': proxyRuleGroupName,
      },
    );

    return DescribeProxyRuleGroupResponse.fromJson(jsonResponse.body);
  }

  /// Retrieves a resource policy that you created in a <a>PutResourcePolicy</a>
  /// request.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) of the rule group or firewall policy whose
  /// resource policy you want to retrieve.
  Future<DescribeResourcePolicyResponse> describeResourcePolicy({
    required String resourceArn,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DescribeResourcePolicy'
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

    return DescribeResourcePolicyResponse.fromJson(jsonResponse.body);
  }

  /// Returns the data objects for the specified rule group.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [analyzeRuleGroup] :
  /// Indicates whether you want Network Firewall to analyze the stateless rules
  /// in the rule group for rule behavior such as asymmetric routing. If set to
  /// <code>TRUE</code>, Network Firewall runs the analysis.
  ///
  /// Parameter [ruleGroupArn] :
  /// The Amazon Resource Name (ARN) of the rule group.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [ruleGroupName] :
  /// The descriptive name of the rule group. You can't change the name of a
  /// rule group after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [type] :
  /// Indicates whether the rule group is stateless or stateful. If the rule
  /// group is stateless, it contains stateless rules. If it is stateful, it
  /// contains stateful rules.
  /// <note>
  /// This setting is required for requests that do not include the
  /// <code>RuleGroupARN</code>.
  /// </note>
  Future<DescribeRuleGroupResponse> describeRuleGroup({
    bool? analyzeRuleGroup,
    String? ruleGroupArn,
    String? ruleGroupName,
    RuleGroupType? type,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DescribeRuleGroup'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (analyzeRuleGroup != null) 'AnalyzeRuleGroup': analyzeRuleGroup,
        if (ruleGroupArn != null) 'RuleGroupArn': ruleGroupArn,
        if (ruleGroupName != null) 'RuleGroupName': ruleGroupName,
        if (type != null) 'Type': type.value,
      },
    );

    return DescribeRuleGroupResponse.fromJson(jsonResponse.body);
  }

  /// High-level information about a rule group, returned by operations like
  /// create and describe. You can use the information provided in the metadata
  /// to retrieve and manage a rule group. You can retrieve all objects for a
  /// rule group by calling <a>DescribeRuleGroup</a>.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [ruleGroupArn] :
  /// The descriptive name of the rule group. You can't change the name of a
  /// rule group after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [ruleGroupName] :
  /// The descriptive name of the rule group. You can't change the name of a
  /// rule group after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [type] :
  /// Indicates whether the rule group is stateless or stateful. If the rule
  /// group is stateless, it contains stateless rules. If it is stateful, it
  /// contains stateful rules.
  /// <note>
  /// This setting is required for requests that do not include the
  /// <code>RuleGroupARN</code>.
  /// </note>
  Future<DescribeRuleGroupMetadataResponse> describeRuleGroupMetadata({
    String? ruleGroupArn,
    String? ruleGroupName,
    RuleGroupType? type,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DescribeRuleGroupMetadata'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (ruleGroupArn != null) 'RuleGroupArn': ruleGroupArn,
        if (ruleGroupName != null) 'RuleGroupName': ruleGroupName,
        if (type != null) 'Type': type.value,
      },
    );

    return DescribeRuleGroupMetadataResponse.fromJson(jsonResponse.body);
  }

  /// Returns detailed information for a stateful rule group.
  ///
  /// For active threat defense Amazon Web Services managed rule groups, this
  /// operation provides insight into the protections enabled by the rule group,
  /// based on Suricata rule metadata fields. Summaries are available for rule
  /// groups you manage and for active threat defense Amazon Web Services
  /// managed rule groups.
  ///
  /// To modify how threat information appears in summaries, use the
  /// <code>SummaryConfiguration</code> parameter in <a>UpdateRuleGroup</a>.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [ruleGroupArn] :
  /// Required. The Amazon Resource Name (ARN) of the rule group.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [ruleGroupName] :
  /// The descriptive name of the rule group. You can't change the name of a
  /// rule group after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [type] :
  /// The type of rule group you want a summary for. This is a required field.
  ///
  /// Valid value: <code>STATEFUL</code>
  ///
  /// Note that <code>STATELESS</code> exists but is not currently supported. If
  /// you provide <code>STATELESS</code>, an exception is returned.
  Future<DescribeRuleGroupSummaryResponse> describeRuleGroupSummary({
    String? ruleGroupArn,
    String? ruleGroupName,
    RuleGroupType? type,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DescribeRuleGroupSummary'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (ruleGroupArn != null) 'RuleGroupArn': ruleGroupArn,
        if (ruleGroupName != null) 'RuleGroupName': ruleGroupName,
        if (type != null) 'Type': type.value,
      },
    );

    return DescribeRuleGroupSummaryResponse.fromJson(jsonResponse.body);
  }

  /// Returns the data objects for the specified TLS inspection configuration.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [tLSInspectionConfigurationArn] :
  /// The Amazon Resource Name (ARN) of the TLS inspection configuration.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [tLSInspectionConfigurationName] :
  /// The descriptive name of the TLS inspection configuration. You can't change
  /// the name of a TLS inspection configuration after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<DescribeTLSInspectionConfigurationResponse>
      describeTLSInspectionConfiguration({
    String? tLSInspectionConfigurationArn,
    String? tLSInspectionConfigurationName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target':
          'NetworkFirewall_20201112.DescribeTLSInspectionConfiguration'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (tLSInspectionConfigurationArn != null)
          'TLSInspectionConfigurationArn': tLSInspectionConfigurationArn,
        if (tLSInspectionConfigurationName != null)
          'TLSInspectionConfigurationName': tLSInspectionConfigurationName,
      },
    );

    return DescribeTLSInspectionConfigurationResponse.fromJson(
        jsonResponse.body);
  }

  /// Returns the data object for the specified VPC endpoint association.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [vpcEndpointAssociationArn] :
  /// The Amazon Resource Name (ARN) of a VPC endpoint association.
  Future<DescribeVpcEndpointAssociationResponse>
      describeVpcEndpointAssociation({
    required String vpcEndpointAssociationArn,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DescribeVpcEndpointAssociation'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'VpcEndpointAssociationArn': vpcEndpointAssociationArn,
      },
    );

    return DescribeVpcEndpointAssociationResponse.fromJson(jsonResponse.body);
  }

  /// Detaches <a>ProxyRuleGroup</a> resources from a <a>ProxyConfiguration</a>
  ///
  /// A Proxy Configuration defines the monitoring and protection behavior for a
  /// Proxy. The details of the behavior are defined in the rule groups that you
  /// add to your configuration.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [updateToken] :
  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy configuration. The token marks the
  /// state of the proxy configuration resource at the time of the request.
  ///
  /// To make changes to the proxy configuration, you provide the token in your
  /// request. Network Firewall uses the token to ensure that the proxy
  /// configuration hasn't changed since you last retrieved it. If it has
  /// changed, the operation fails with an <code>InvalidTokenException</code>.
  /// If this happens, retrieve the proxy configuration again to get a current
  /// copy of it with a current token. Reapply your changes as needed, then try
  /// the operation again using the new token.
  ///
  /// Parameter [proxyConfigurationArn] :
  /// The Amazon Resource Name (ARN) of a proxy configuration.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [proxyConfigurationName] :
  /// The descriptive name of the proxy configuration. You can't change the name
  /// of a proxy configuration after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [ruleGroupArns] :
  /// The proxy rule group arns to detach from the proxy configuration
  ///
  /// Parameter [ruleGroupNames] :
  /// The proxy rule group names to detach from the proxy configuration
  Future<DetachRuleGroupsFromProxyConfigurationResponse>
      detachRuleGroupsFromProxyConfiguration({
    required String updateToken,
    String? proxyConfigurationArn,
    String? proxyConfigurationName,
    List<String>? ruleGroupArns,
    List<String>? ruleGroupNames,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target':
          'NetworkFirewall_20201112.DetachRuleGroupsFromProxyConfiguration'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'UpdateToken': updateToken,
        if (proxyConfigurationArn != null)
          'ProxyConfigurationArn': proxyConfigurationArn,
        if (proxyConfigurationName != null)
          'ProxyConfigurationName': proxyConfigurationName,
        if (ruleGroupArns != null) 'RuleGroupArns': ruleGroupArns,
        if (ruleGroupNames != null) 'RuleGroupNames': ruleGroupNames,
      },
    );

    return DetachRuleGroupsFromProxyConfigurationResponse.fromJson(
        jsonResponse.body);
  }

  /// Removes the specified Availability Zone associations from a transit
  /// gateway-attached firewall. This removes the firewall endpoints from these
  /// Availability Zones and stops traffic filtering in those zones. Before
  /// removing an Availability Zone, ensure you've updated your transit gateway
  /// route tables to redirect traffic appropriately.
  /// <note>
  /// If <code>AvailabilityZoneChangeProtection</code> is enabled, you must
  /// first disable it using <a>UpdateAvailabilityZoneChangeProtection</a>.
  /// </note>
  /// To verify the status of your Availability Zone changes, use
  /// <a>DescribeFirewall</a>.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidOperationException].
  /// May throw [InvalidRequestException].
  /// May throw [InvalidTokenException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [availabilityZoneMappings] :
  /// Required. The Availability Zones to remove from the firewall's
  /// configuration.
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallName] :
  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [updateToken] :
  /// An optional token that you can use for optimistic locking. Network
  /// Firewall returns a token to your requests that access the firewall. The
  /// token marks the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved
  /// it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the
  /// firewall hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the firewall again to get a current copy of it with a
  /// new token. Reapply your changes as needed, then try the operation again
  /// using the new token.
  Future<DisassociateAvailabilityZonesResponse> disassociateAvailabilityZones({
    required List<AvailabilityZoneMapping> availabilityZoneMappings,
    String? firewallArn,
    String? firewallName,
    String? updateToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DisassociateAvailabilityZones'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AvailabilityZoneMappings': availabilityZoneMappings,
        if (firewallArn != null) 'FirewallArn': firewallArn,
        if (firewallName != null) 'FirewallName': firewallName,
        if (updateToken != null) 'UpdateToken': updateToken,
      },
    );

    return DisassociateAvailabilityZonesResponse.fromJson(jsonResponse.body);
  }

  /// Removes the specified subnet associations from the firewall. This removes
  /// the firewall endpoints from the subnets and removes any network filtering
  /// protections that the endpoints were providing.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidOperationException].
  /// May throw [InvalidRequestException].
  /// May throw [InvalidTokenException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [subnetIds] :
  /// The unique identifiers for the subnets that you want to disassociate.
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallName] :
  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [updateToken] :
  /// An optional token that you can use for optimistic locking. Network
  /// Firewall returns a token to your requests that access the firewall. The
  /// token marks the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved
  /// it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the
  /// firewall hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the firewall again to get a current copy of it with a
  /// new token. Reapply your changes as needed, then try the operation again
  /// using the new token.
  Future<DisassociateSubnetsResponse> disassociateSubnets({
    required List<String> subnetIds,
    String? firewallArn,
    String? firewallName,
    String? updateToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.DisassociateSubnets'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'SubnetIds': subnetIds,
        if (firewallArn != null) 'FirewallArn': firewallArn,
        if (firewallName != null) 'FirewallName': firewallName,
        if (updateToken != null) 'UpdateToken': updateToken,
      },
    );

    return DisassociateSubnetsResponse.fromJson(jsonResponse.body);
  }

  /// The results of a <code>COMPLETED</code> analysis report generated with
  /// <a>StartAnalysisReport</a>.
  ///
  /// For more information, see <a>AnalysisTypeReportResult</a>.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [analysisReportId] :
  /// The unique ID of the query that ran when you requested an analysis report.
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallName] :
  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of objects that you want Network Firewall to return for
  /// this request. If more objects are available, in the response, Network
  /// Firewall provides a <code>NextToken</code> value that you can use in a
  /// subsequent call to get the next batch of objects.
  ///
  /// Parameter [nextToken] :
  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds
  /// the maximum you requested, Network Firewall returns a
  /// <code>NextToken</code> value in the response. To retrieve the next batch
  /// of objects, use the token returned from the prior request in your next
  /// request.
  Future<GetAnalysisReportResultsResponse> getAnalysisReportResults({
    required String analysisReportId,
    String? firewallArn,
    String? firewallName,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.GetAnalysisReportResults'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AnalysisReportId': analysisReportId,
        if (firewallArn != null) 'FirewallArn': firewallArn,
        if (firewallName != null) 'FirewallName': firewallName,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return GetAnalysisReportResultsResponse.fromJson(jsonResponse.body);
  }

  /// Returns a list of all traffic analysis reports generated within the last
  /// 30 days.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallName] :
  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of objects that you want Network Firewall to return for
  /// this request. If more objects are available, in the response, Network
  /// Firewall provides a <code>NextToken</code> value that you can use in a
  /// subsequent call to get the next batch of objects.
  ///
  /// Parameter [nextToken] :
  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds
  /// the maximum you requested, Network Firewall returns a
  /// <code>NextToken</code> value in the response. To retrieve the next batch
  /// of objects, use the token returned from the prior request in your next
  /// request.
  Future<ListAnalysisReportsResponse> listAnalysisReports({
    String? firewallArn,
    String? firewallName,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.ListAnalysisReports'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (firewallArn != null) 'FirewallArn': firewallArn,
        if (firewallName != null) 'FirewallName': firewallName,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListAnalysisReportsResponse.fromJson(jsonResponse.body);
  }

  /// Lists the container associations in your account and Region. Use the
  /// <code>NextToken</code> parameter in subsequent requests to retrieve
  /// additional results.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of objects that you want Network Firewall to return for
  /// this request. If more objects are available, in the response, Network
  /// Firewall provides a <code>NextToken</code> value that you can use in a
  /// subsequent call to get the next batch of objects.
  ///
  /// Parameter [nextToken] :
  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds
  /// the maximum you requested, Network Firewall returns a
  /// <code>NextToken</code> value in the response. To retrieve the next batch
  /// of objects, use the token returned from the prior request in your next
  /// request.
  Future<ListContainerAssociationsResponse> listContainerAssociations({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.ListContainerAssociations'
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

    return ListContainerAssociationsResponse.fromJson(jsonResponse.body);
  }

  /// Retrieves the metadata for the firewall policies that you have defined.
  /// Depending on your setting for max results and the number of firewall
  /// policies, a single call might not return the full list.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of objects that you want Network Firewall to return for
  /// this request. If more objects are available, in the response, Network
  /// Firewall provides a <code>NextToken</code> value that you can use in a
  /// subsequent call to get the next batch of objects.
  ///
  /// Parameter [nextToken] :
  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds
  /// the maximum you requested, Network Firewall returns a
  /// <code>NextToken</code> value in the response. To retrieve the next batch
  /// of objects, use the token returned from the prior request in your next
  /// request.
  Future<ListFirewallPoliciesResponse> listFirewallPolicies({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.ListFirewallPolicies'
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

    return ListFirewallPoliciesResponse.fromJson(jsonResponse.body);
  }

  /// Retrieves the metadata for the firewalls that you have defined. If you
  /// provide VPC identifiers in your request, this returns only the firewalls
  /// for those VPCs.
  ///
  /// Depending on your setting for max results and the number of firewalls, a
  /// single call might not return the full list.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of objects that you want Network Firewall to return for
  /// this request. If more objects are available, in the response, Network
  /// Firewall provides a <code>NextToken</code> value that you can use in a
  /// subsequent call to get the next batch of objects.
  ///
  /// Parameter [nextToken] :
  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds
  /// the maximum you requested, Network Firewall returns a
  /// <code>NextToken</code> value in the response. To retrieve the next batch
  /// of objects, use the token returned from the prior request in your next
  /// request.
  ///
  /// Parameter [vpcIds] :
  /// The unique identifiers of the VPCs that you want Network Firewall to
  /// retrieve the firewalls for. Leave this blank to retrieve all firewalls
  /// that you have defined.
  Future<ListFirewallsResponse> listFirewalls({
    int? maxResults,
    String? nextToken,
    List<String>? vpcIds,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.ListFirewalls'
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
        if (vpcIds != null) 'VpcIds': vpcIds,
      },
    );

    return ListFirewallsResponse.fromJson(jsonResponse.body);
  }

  /// Returns the results of a specific flow operation.
  ///
  /// Flow operations let you manage the flows tracked in the flow table, also
  /// known as the firewall table.
  ///
  /// A flow is network traffic that is monitored by a firewall, either by
  /// stateful or stateless rules. For traffic to be considered part of a flow,
  /// it must share Destination, DestinationPort, Direction, Protocol, Source,
  /// and SourcePort.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// Parameter [flowOperationId] :
  /// A unique identifier for the flow operation. This ID is returned in the
  /// responses to start and list commands. You provide to describe commands.
  ///
  /// Parameter [availabilityZone] :
  /// The ID of the Availability Zone where the firewall is located. For
  /// example, <code>us-east-2a</code>.
  ///
  /// Defines the scope a flow operation. You can use up to 20 filters to
  /// configure a single flow operation.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of objects that you want Network Firewall to return for
  /// this request. If more objects are available, in the response, Network
  /// Firewall provides a <code>NextToken</code> value that you can use in a
  /// subsequent call to get the next batch of objects.
  ///
  /// Parameter [nextToken] :
  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds
  /// the maximum you requested, Network Firewall returns a
  /// <code>NextToken</code> value in the response. To retrieve the next batch
  /// of objects, use the token returned from the prior request in your next
  /// request.
  ///
  /// Parameter [vpcEndpointAssociationArn] :
  /// The Amazon Resource Name (ARN) of a VPC endpoint association.
  ///
  /// Parameter [vpcEndpointId] :
  /// A unique identifier for the primary endpoint associated with a firewall.
  Future<ListFlowOperationResultsResponse> listFlowOperationResults({
    required String firewallArn,
    required String flowOperationId,
    String? availabilityZone,
    int? maxResults,
    String? nextToken,
    String? vpcEndpointAssociationArn,
    String? vpcEndpointId,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.ListFlowOperationResults'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'FirewallArn': firewallArn,
        'FlowOperationId': flowOperationId,
        if (availabilityZone != null) 'AvailabilityZone': availabilityZone,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
        if (vpcEndpointAssociationArn != null)
          'VpcEndpointAssociationArn': vpcEndpointAssociationArn,
        if (vpcEndpointId != null) 'VpcEndpointId': vpcEndpointId,
      },
    );

    return ListFlowOperationResultsResponse.fromJson(jsonResponse.body);
  }

  /// Returns a list of all flow operations ran in a specific firewall. You can
  /// optionally narrow the request scope by specifying the operation type or
  /// Availability Zone associated with a firewall's flow operations.
  ///
  /// Flow operations let you manage the flows tracked in the flow table, also
  /// known as the firewall table.
  ///
  /// A flow is network traffic that is monitored by a firewall, either by
  /// stateful or stateless rules. For traffic to be considered part of a flow,
  /// it must share Destination, DestinationPort, Direction, Protocol, Source,
  /// and SourcePort.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// Parameter [availabilityZone] :
  /// The ID of the Availability Zone where the firewall is located. For
  /// example, <code>us-east-2a</code>.
  ///
  /// Defines the scope a flow operation. You can use up to 20 filters to
  /// configure a single flow operation.
  ///
  /// Parameter [flowOperationType] :
  /// An optional string that defines whether any or all operation types are
  /// returned.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of objects that you want Network Firewall to return for
  /// this request. If more objects are available, in the response, Network
  /// Firewall provides a <code>NextToken</code> value that you can use in a
  /// subsequent call to get the next batch of objects.
  ///
  /// Parameter [nextToken] :
  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds
  /// the maximum you requested, Network Firewall returns a
  /// <code>NextToken</code> value in the response. To retrieve the next batch
  /// of objects, use the token returned from the prior request in your next
  /// request.
  ///
  /// Parameter [vpcEndpointAssociationArn] :
  /// The Amazon Resource Name (ARN) of a VPC endpoint association.
  ///
  /// Parameter [vpcEndpointId] :
  /// A unique identifier for the primary endpoint associated with a firewall.
  Future<ListFlowOperationsResponse> listFlowOperations({
    required String firewallArn,
    String? availabilityZone,
    FlowOperationType? flowOperationType,
    int? maxResults,
    String? nextToken,
    String? vpcEndpointAssociationArn,
    String? vpcEndpointId,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.ListFlowOperations'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'FirewallArn': firewallArn,
        if (availabilityZone != null) 'AvailabilityZone': availabilityZone,
        if (flowOperationType != null)
          'FlowOperationType': flowOperationType.value,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
        if (vpcEndpointAssociationArn != null)
          'VpcEndpointAssociationArn': vpcEndpointAssociationArn,
        if (vpcEndpointId != null) 'VpcEndpointId': vpcEndpointId,
      },
    );

    return ListFlowOperationsResponse.fromJson(jsonResponse.body);
  }

  /// Retrieves the metadata for the proxies that you have defined. Depending on
  /// your setting for max results and the number of proxies, a single call
  /// might not return the full list.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of objects that you want Network Firewall to return for
  /// this request. If more objects are available, in the response, Network
  /// Firewall provides a <code>NextToken</code> value that you can use in a
  /// subsequent call to get the next batch of objects.
  ///
  /// Parameter [nextToken] :
  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds
  /// the maximum you requested, Network Firewall returns a
  /// <code>NextToken</code> value in the response. To retrieve the next batch
  /// of objects, use the token returned from the prior request in your next
  /// request.
  Future<ListProxiesResponse> listProxies({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.ListProxies'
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

    return ListProxiesResponse.fromJson(jsonResponse.body);
  }

  /// Retrieves the metadata for the proxy configuration that you have defined.
  /// Depending on your setting for max results and the number of proxy
  /// configurations, a single call might not return the full list.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of objects that you want Network Firewall to return for
  /// this request. If more objects are available, in the response, Network
  /// Firewall provides a <code>NextToken</code> value that you can use in a
  /// subsequent call to get the next batch of objects.
  ///
  /// Parameter [nextToken] :
  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds
  /// the maximum you requested, Network Firewall returns a
  /// <code>NextToken</code> value in the response. To retrieve the next batch
  /// of objects, use the token returned from the prior request in your next
  /// request.
  Future<ListProxyConfigurationsResponse> listProxyConfigurations({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.ListProxyConfigurations'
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

    return ListProxyConfigurationsResponse.fromJson(jsonResponse.body);
  }

  /// Retrieves the metadata for the proxy rule groups that you have defined.
  /// Depending on your setting for max results and the number of proxy rule
  /// groups, a single call might not return the full list.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of objects that you want Network Firewall to return for
  /// this request. If more objects are available, in the response, Network
  /// Firewall provides a <code>NextToken</code> value that you can use in a
  /// subsequent call to get the next batch of objects.
  ///
  /// Parameter [nextToken] :
  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds
  /// the maximum you requested, Network Firewall returns a
  /// <code>NextToken</code> value in the response. To retrieve the next batch
  /// of objects, use the token returned from the prior request in your next
  /// request.
  Future<ListProxyRuleGroupsResponse> listProxyRuleGroups({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.ListProxyRuleGroups'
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

    return ListProxyRuleGroupsResponse.fromJson(jsonResponse.body);
  }

  /// Retrieves the metadata for the rule groups that you have defined.
  /// Depending on your setting for max results and the number of rule groups, a
  /// single call might not return the full list.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [managedType] :
  /// Indicates the general category of the Amazon Web Services managed rule
  /// group.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of objects that you want Network Firewall to return for
  /// this request. If more objects are available, in the response, Network
  /// Firewall provides a <code>NextToken</code> value that you can use in a
  /// subsequent call to get the next batch of objects.
  ///
  /// Parameter [nextToken] :
  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds
  /// the maximum you requested, Network Firewall returns a
  /// <code>NextToken</code> value in the response. To retrieve the next batch
  /// of objects, use the token returned from the prior request in your next
  /// request.
  ///
  /// Parameter [scope] :
  /// The scope of the request. The default setting of <code>ACCOUNT</code> or a
  /// setting of <code>NULL</code> returns all of the rule groups in your
  /// account. A setting of <code>MANAGED</code> returns all available managed
  /// rule groups.
  ///
  /// Parameter [subscriptionStatus] :
  /// Filters the results to show only rule groups with the specified
  /// subscription status. Use this to find subscribed or unsubscribed rule
  /// groups.
  ///
  /// Parameter [type] :
  /// Indicates whether the rule group is stateless or stateful. If the rule
  /// group is stateless, it contains stateless rules. If it is stateful, it
  /// contains stateful rules.
  Future<ListRuleGroupsResponse> listRuleGroups({
    ResourceManagedType? managedType,
    int? maxResults,
    String? nextToken,
    ResourceManagedStatus? scope,
    SubscriptionStatus? subscriptionStatus,
    RuleGroupType? type,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.ListRuleGroups'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (managedType != null) 'ManagedType': managedType.value,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
        if (scope != null) 'Scope': scope.value,
        if (subscriptionStatus != null)
          'SubscriptionStatus': subscriptionStatus.value,
        if (type != null) 'Type': type.value,
      },
    );

    return ListRuleGroupsResponse.fromJson(jsonResponse.body);
  }

  /// Retrieves the tags associated with the specified resource. Tags are
  /// key:value pairs that you can use to categorize and manage your resources,
  /// for purposes like billing. For example, you might set the tag key to
  /// "customer" and the value to the customer name or ID. You can specify one
  /// or more tags to add to each Amazon Web Services resource, up to 50 tags
  /// for a resource.
  ///
  /// You can tag the Amazon Web Services resources that you manage through
  /// Network Firewall: firewalls, firewall policies, and rule groups.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) of the resource.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of objects that you want Network Firewall to return for
  /// this request. If more objects are available, in the response, Network
  /// Firewall provides a <code>NextToken</code> value that you can use in a
  /// subsequent call to get the next batch of objects.
  ///
  /// Parameter [nextToken] :
  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds
  /// the maximum you requested, Network Firewall returns a
  /// <code>NextToken</code> value in the response. To retrieve the next batch
  /// of objects, use the token returned from the prior request in your next
  /// request.
  Future<ListTagsForResourceResponse> listTagsForResource({
    required String resourceArn,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      0,
      100,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.ListTagsForResource'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceArn': resourceArn,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListTagsForResourceResponse.fromJson(jsonResponse.body);
  }

  /// Retrieves the metadata for the TLS inspection configurations that you have
  /// defined. Depending on your setting for max results and the number of TLS
  /// inspection configurations, a single call might not return the full list.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of objects that you want Network Firewall to return for
  /// this request. If more objects are available, in the response, Network
  /// Firewall provides a <code>NextToken</code> value that you can use in a
  /// subsequent call to get the next batch of objects.
  ///
  /// Parameter [nextToken] :
  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds
  /// the maximum you requested, Network Firewall returns a
  /// <code>NextToken</code> value in the response. To retrieve the next batch
  /// of objects, use the token returned from the prior request in your next
  /// request.
  Future<ListTLSInspectionConfigurationsResponse>
      listTLSInspectionConfigurations({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.ListTLSInspectionConfigurations'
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

    return ListTLSInspectionConfigurationsResponse.fromJson(jsonResponse.body);
  }

  /// Retrieves the metadata for the VPC endpoint associations that you have
  /// defined. If you specify a fireawll, this returns only the endpoint
  /// associations for that firewall.
  ///
  /// Depending on your setting for max results and the number of associations,
  /// a single call might not return the full list.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// If you don't specify this, Network Firewall retrieves all VPC endpoint
  /// associations that you have defined.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of objects that you want Network Firewall to return for
  /// this request. If more objects are available, in the response, Network
  /// Firewall provides a <code>NextToken</code> value that you can use in a
  /// subsequent call to get the next batch of objects.
  ///
  /// Parameter [nextToken] :
  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds
  /// the maximum you requested, Network Firewall returns a
  /// <code>NextToken</code> value in the response. To retrieve the next batch
  /// of objects, use the token returned from the prior request in your next
  /// request.
  Future<ListVpcEndpointAssociationsResponse> listVpcEndpointAssociations({
    String? firewallArn,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.ListVpcEndpointAssociations'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (firewallArn != null) 'FirewallArn': firewallArn,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListVpcEndpointAssociationsResponse.fromJson(jsonResponse.body);
  }

  /// Creates or updates an IAM policy for your rule group, firewall policy, or
  /// firewall. Use this to share these resources between accounts. This
  /// operation works in conjunction with the Amazon Web Services Resource
  /// Access Manager (RAM) service to manage resource sharing for Network
  /// Firewall.
  ///
  /// For information about using sharing with Network Firewall resources, see
  /// <a
  /// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/sharing.html">Sharing
  /// Network Firewall resources</a> in the <i>Network Firewall Developer
  /// Guide</i>.
  ///
  /// Use this operation to create or update a resource policy for your Network
  /// Firewall rule group, firewall policy, or firewall. In the resource policy,
  /// you specify the accounts that you want to share the Network Firewall
  /// resource with and the operations that you want the accounts to be able to
  /// perform.
  ///
  /// When you add an account in the resource policy, you then run the following
  /// Resource Access Manager (RAM) operations to access and accept the shared
  /// resource.
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/ram/latest/APIReference/API_GetResourceShareInvitations.html">GetResourceShareInvitations</a>
  /// - Returns the Amazon Resource Names (ARNs) of the resource share
  /// invitations.
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/ram/latest/APIReference/API_AcceptResourceShareInvitation.html">AcceptResourceShareInvitation</a>
  /// - Accepts the share invitation for a specified resource share.
  /// </li>
  /// </ul>
  /// For additional information about resource sharing using RAM, see <a
  /// href="https://docs.aws.amazon.com/ram/latest/userguide/what-is.html">Resource
  /// Access Manager User Guide</a>.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [InvalidResourcePolicyException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [policy] :
  /// The IAM policy statement that lists the accounts that you want to share
  /// your Network Firewall resources with and the operations that you want the
  /// accounts to be able to perform.
  ///
  /// For a rule group resource, you can specify the following operations in the
  /// Actions section of the statement:
  ///
  /// <ul>
  /// <li>
  /// network-firewall:CreateFirewallPolicy
  /// </li>
  /// <li>
  /// network-firewall:UpdateFirewallPolicy
  /// </li>
  /// <li>
  /// network-firewall:ListRuleGroups
  /// </li>
  /// </ul>
  /// For a firewall policy resource, you can specify the following operations
  /// in the Actions section of the statement:
  ///
  /// <ul>
  /// <li>
  /// network-firewall:AssociateFirewallPolicy
  /// </li>
  /// <li>
  /// network-firewall:ListFirewallPolicies
  /// </li>
  /// </ul>
  /// For a firewall resource, you can specify the following operations in the
  /// Actions section of the statement:
  ///
  /// <ul>
  /// <li>
  /// network-firewall:CreateVpcEndpointAssociation
  /// </li>
  /// <li>
  /// network-firewall:DescribeFirewallMetadata
  /// </li>
  /// <li>
  /// network-firewall:ListFirewalls
  /// </li>
  /// </ul>
  /// In the Resource section of the statement, you specify the ARNs for the
  /// Network Firewall resources that you want to share with the account that
  /// you specified in <code>Arn</code>.
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) of the account that you want to share your
  /// Network Firewall resources with.
  Future<void> putResourcePolicy({
    required String policy,
    required String resourceArn,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.PutResourcePolicy'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Policy': policy,
        'ResourceArn': resourceArn,
      },
    );
  }

  /// Rejects a transit gateway attachment request for Network Firewall. When
  /// you reject the attachment request, Network Firewall cancels the creation
  /// of routing components between the transit gateway and firewall endpoints.
  ///
  /// Only the transit gateway owner can reject the attachment. After rejection,
  /// no traffic will flow through the firewall endpoints for this attachment.
  ///
  /// Use <a>DescribeFirewall</a> to monitor the rejection status. To accept the
  /// attachment instead of rejecting it, use
  /// <a>AcceptNetworkFirewallTransitGatewayAttachment</a>.
  /// <note>
  /// Once rejected, you cannot reverse this action. To establish connectivity,
  /// you must create a new transit gateway-attached firewall.
  /// </note>
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [transitGatewayAttachmentId] :
  /// Required. The unique identifier of the transit gateway attachment to
  /// reject. This ID is returned in the response when creating a transit
  /// gateway-attached firewall.
  Future<RejectNetworkFirewallTransitGatewayAttachmentResponse>
      rejectNetworkFirewallTransitGatewayAttachment({
    required String transitGatewayAttachmentId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target':
          'NetworkFirewall_20201112.RejectNetworkFirewallTransitGatewayAttachment'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'TransitGatewayAttachmentId': transitGatewayAttachmentId,
      },
    );

    return RejectNetworkFirewallTransitGatewayAttachmentResponse.fromJson(
        jsonResponse.body);
  }

  /// Generates a traffic analysis report for the timeframe and traffic type you
  /// specify.
  ///
  /// For information on the contents of a traffic analysis report, see
  /// <a>AnalysisReport</a>.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [analysisType] :
  /// The type of traffic that will be used to generate a report.
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallName] :
  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<StartAnalysisReportResponse> startAnalysisReport({
    required EnabledAnalysisType analysisType,
    String? firewallArn,
    String? firewallName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.StartAnalysisReport'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AnalysisType': analysisType.value,
        if (firewallArn != null) 'FirewallArn': firewallArn,
        if (firewallName != null) 'FirewallName': firewallName,
      },
    );

    return StartAnalysisReportResponse.fromJson(jsonResponse.body);
  }

  /// Begins capturing the flows in a firewall, according to the filters you
  /// define. Captures are similar, but not identical to snapshots. Capture
  /// operations provide visibility into flows that are not closed and are
  /// tracked by a firewall's flow table. Unlike snapshots, captures are a
  /// time-boxed view.
  ///
  /// A flow is network traffic that is monitored by a firewall, either by
  /// stateful or stateless rules. For traffic to be considered part of a flow,
  /// it must share Destination, DestinationPort, Direction, Protocol, Source,
  /// and SourcePort.
  /// <note>
  /// To avoid encountering operation limits, you should avoid starting captures
  /// with broad filters, like wide IP ranges. Instead, we recommend you define
  /// more specific criteria with <code>FlowFilters</code>, like narrow IP
  /// ranges, ports, or protocols.
  /// </note>
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// Parameter [flowFilters] :
  /// Defines the scope a flow operation. You can use up to 20 filters to
  /// configure a single flow operation.
  ///
  /// Parameter [availabilityZone] :
  /// The ID of the Availability Zone where the firewall is located. For
  /// example, <code>us-east-2a</code>.
  ///
  /// Defines the scope a flow operation. You can use up to 20 filters to
  /// configure a single flow operation.
  ///
  /// Parameter [minimumFlowAgeInSeconds] :
  /// The reqested <code>FlowOperation</code> ignores flows with an age (in
  /// seconds) lower than <code>MinimumFlowAgeInSeconds</code>. You provide this
  /// for start commands.
  /// <note>
  /// We recommend setting this value to at least 1 minute (60 seconds) to
  /// reduce chance of capturing flows that are not yet established.
  /// </note>
  ///
  /// Parameter [vpcEndpointAssociationArn] :
  /// The Amazon Resource Name (ARN) of a VPC endpoint association.
  ///
  /// Parameter [vpcEndpointId] :
  /// A unique identifier for the primary endpoint associated with a firewall.
  Future<StartFlowCaptureResponse> startFlowCapture({
    required String firewallArn,
    required List<FlowFilter> flowFilters,
    String? availabilityZone,
    int? minimumFlowAgeInSeconds,
    String? vpcEndpointAssociationArn,
    String? vpcEndpointId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.StartFlowCapture'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'FirewallArn': firewallArn,
        'FlowFilters': flowFilters,
        if (availabilityZone != null) 'AvailabilityZone': availabilityZone,
        if (minimumFlowAgeInSeconds != null)
          'MinimumFlowAgeInSeconds': minimumFlowAgeInSeconds,
        if (vpcEndpointAssociationArn != null)
          'VpcEndpointAssociationArn': vpcEndpointAssociationArn,
        if (vpcEndpointId != null) 'VpcEndpointId': vpcEndpointId,
      },
    );

    return StartFlowCaptureResponse.fromJson(jsonResponse.body);
  }

  /// Begins the flushing of traffic from the firewall, according to the filters
  /// you define. When the operation starts, impacted flows are temporarily
  /// marked as timed out before the Suricata engine prunes, or flushes, the
  /// flows from the firewall table.
  /// <important>
  /// While the flush completes, impacted flows are processed as midstream
  /// traffic. This may result in a temporary increase in midstream traffic
  /// metrics. We recommend that you double check your stream exception policy
  /// before you perform a flush operation.
  /// </important>
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// Parameter [flowFilters] :
  /// Defines the scope a flow operation. You can use up to 20 filters to
  /// configure a single flow operation.
  ///
  /// Parameter [availabilityZone] :
  /// The ID of the Availability Zone where the firewall is located. For
  /// example, <code>us-east-2a</code>.
  ///
  /// Defines the scope a flow operation. You can use up to 20 filters to
  /// configure a single flow operation.
  ///
  /// Parameter [minimumFlowAgeInSeconds] :
  /// The reqested <code>FlowOperation</code> ignores flows with an age (in
  /// seconds) lower than <code>MinimumFlowAgeInSeconds</code>. You provide this
  /// for start commands.
  ///
  /// Parameter [vpcEndpointAssociationArn] :
  /// The Amazon Resource Name (ARN) of a VPC endpoint association.
  ///
  /// Parameter [vpcEndpointId] :
  /// A unique identifier for the primary endpoint associated with a firewall.
  Future<StartFlowFlushResponse> startFlowFlush({
    required String firewallArn,
    required List<FlowFilter> flowFilters,
    String? availabilityZone,
    int? minimumFlowAgeInSeconds,
    String? vpcEndpointAssociationArn,
    String? vpcEndpointId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.StartFlowFlush'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'FirewallArn': firewallArn,
        'FlowFilters': flowFilters,
        if (availabilityZone != null) 'AvailabilityZone': availabilityZone,
        if (minimumFlowAgeInSeconds != null)
          'MinimumFlowAgeInSeconds': minimumFlowAgeInSeconds,
        if (vpcEndpointAssociationArn != null)
          'VpcEndpointAssociationArn': vpcEndpointAssociationArn,
        if (vpcEndpointId != null) 'VpcEndpointId': vpcEndpointId,
      },
    );

    return StartFlowFlushResponse.fromJson(jsonResponse.body);
  }

  /// Adds the specified tags to the specified resource. Tags are key:value
  /// pairs that you can use to categorize and manage your resources, for
  /// purposes like billing. For example, you might set the tag key to
  /// "customer" and the value to the customer name or ID. You can specify one
  /// or more tags to add to each Amazon Web Services resource, up to 50 tags
  /// for a resource.
  ///
  /// You can tag the Amazon Web Services resources that you manage through
  /// Network Firewall: firewalls, firewall policies, and rule groups.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) of the resource.
  ///
  /// Parameter [tags] :
  ///
  Future<void> tagResource({
    required String resourceArn,
    required List<Tag> tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.TagResource'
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

  /// Removes the tags with the specified keys from the specified resource. Tags
  /// are key:value pairs that you can use to categorize and manage your
  /// resources, for purposes like billing. For example, you might set the tag
  /// key to "customer" and the value to the customer name or ID. You can
  /// specify one or more tags to add to each Amazon Web Services resource, up
  /// to 50 tags for a resource.
  ///
  /// You can manage tags for the Amazon Web Services resources that you manage
  /// through Network Firewall: firewalls, firewall policies, and rule groups.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) of the resource.
  ///
  /// Parameter [tagKeys] :
  ///
  Future<void> untagResource({
    required String resourceArn,
    required List<String> tagKeys,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.UntagResource'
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

  /// Modifies the <code>AvailabilityZoneChangeProtection</code> setting for a
  /// transit gateway-attached firewall. When enabled, this setting prevents
  /// accidental changes to the firewall's Availability Zone configuration. This
  /// helps protect against disrupting traffic flow in production environments.
  ///
  /// When enabled, you must disable this protection before using
  /// <a>AssociateAvailabilityZones</a> or <a>DisassociateAvailabilityZones</a>
  /// to modify the firewall's Availability Zone configuration.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [InvalidTokenException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ResourceOwnerCheckException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [availabilityZoneChangeProtection] :
  /// A setting indicating whether the firewall is protected against changes to
  /// the subnet associations. Use this setting to protect against accidentally
  /// modifying the subnet associations for a firewall that is in use. When you
  /// create a firewall, the operation initializes this setting to
  /// <code>TRUE</code>.
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallName] :
  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [updateToken] :
  /// An optional token that you can use for optimistic locking. Network
  /// Firewall returns a token to your requests that access the firewall. The
  /// token marks the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved
  /// it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the
  /// firewall hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the firewall again to get a current copy of it with a
  /// new token. Reapply your changes as needed, then try the operation again
  /// using the new token.
  Future<UpdateAvailabilityZoneChangeProtectionResponse>
      updateAvailabilityZoneChangeProtection({
    required bool availabilityZoneChangeProtection,
    String? firewallArn,
    String? firewallName,
    String? updateToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target':
          'NetworkFirewall_20201112.UpdateAvailabilityZoneChangeProtection'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AvailabilityZoneChangeProtection': availabilityZoneChangeProtection,
        if (firewallArn != null) 'FirewallArn': firewallArn,
        if (firewallName != null) 'FirewallName': firewallName,
        if (updateToken != null) 'UpdateToken': updateToken,
      },
    );

    return UpdateAvailabilityZoneChangeProtectionResponse.fromJson(
        jsonResponse.body);
  }

  /// Updates the monitoring configurations and description of a container
  /// association. You can't change the container type after creation. Provide
  /// an update token to enable optimistic concurrency control.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [InvalidTokenException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [containerMonitoringConfigurations] :
  /// The updated monitoring configurations for the container association. Each
  /// configuration specifies an Amazon ECS or Amazon EKS cluster to monitor and
  /// optional attribute filters.
  ///
  /// Parameter [type] :
  /// The container type. This value must match the existing type and can't be
  /// changed. Valid values:
  ///
  /// <ul>
  /// <li>
  /// <code>ECS</code> - Amazon Elastic Container Service
  /// </li>
  /// <li>
  /// <code>EKS</code> - Amazon Elastic Kubernetes Service
  /// </li>
  /// </ul>
  ///
  /// Parameter [updateToken] :
  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the container association. The token marks the
  /// state of the container association resource at the time of the request.
  ///
  /// To make changes to the container association, you provide the token in
  /// your request. Network Firewall uses the token to ensure that the container
  /// association hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the container association again to get a current copy of
  /// it with a current token. Reapply your changes as needed, then try the
  /// operation again using the new token.
  ///
  /// Parameter [containerAssociationArn] :
  /// The Amazon Resource Name (ARN) of the container association.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [containerAssociationName] :
  /// The descriptive name of the container association.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [description] :
  /// A description of the container association. When omitted, the existing
  /// description remains unchanged. To clear the description, pass an empty
  /// string.
  ///
  /// Parameter [tags] :
  /// The key:value pairs to associate with the resource.
  Future<UpdateContainerAssociationResponse> updateContainerAssociation({
    required List<ContainerMonitoringConfiguration>
        containerMonitoringConfigurations,
    required ContainerMonitoringType type,
    required String updateToken,
    String? containerAssociationArn,
    String? containerAssociationName,
    String? description,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.UpdateContainerAssociation'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ContainerMonitoringConfigurations': containerMonitoringConfigurations,
        'Type': type.value,
        'UpdateToken': updateToken,
        if (containerAssociationArn != null)
          'ContainerAssociationArn': containerAssociationArn,
        if (containerAssociationName != null)
          'ContainerAssociationName': containerAssociationName,
        if (description != null) 'Description': description,
        if (tags != null) 'Tags': tags,
      },
    );

    return UpdateContainerAssociationResponse.fromJson(jsonResponse.body);
  }

  /// Enables specific types of firewall analysis on a specific firewall you
  /// define.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [InvalidTokenException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [enabledAnalysisTypes] :
  /// An optional setting indicating the specific traffic analysis types to
  /// enable on the firewall.
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallName] :
  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [updateToken] :
  /// An optional token that you can use for optimistic locking. Network
  /// Firewall returns a token to your requests that access the firewall. The
  /// token marks the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved
  /// it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the
  /// firewall hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the firewall again to get a current copy of it with a
  /// new token. Reapply your changes as needed, then try the operation again
  /// using the new token.
  Future<UpdateFirewallAnalysisSettingsResponse>
      updateFirewallAnalysisSettings({
    List<EnabledAnalysisType>? enabledAnalysisTypes,
    String? firewallArn,
    String? firewallName,
    String? updateToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.UpdateFirewallAnalysisSettings'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (enabledAnalysisTypes != null)
          'EnabledAnalysisTypes':
              enabledAnalysisTypes.map((e) => e.value).toList(),
        if (firewallArn != null) 'FirewallArn': firewallArn,
        if (firewallName != null) 'FirewallName': firewallName,
        if (updateToken != null) 'UpdateToken': updateToken,
      },
    );

    return UpdateFirewallAnalysisSettingsResponse.fromJson(jsonResponse.body);
  }

  /// Modifies the flag, <code>DeleteProtection</code>, which indicates whether
  /// it is possible to delete the firewall. If the flag is set to
  /// <code>TRUE</code>, the firewall is protected against deletion. This
  /// setting helps protect against accidentally deleting a firewall that's in
  /// use.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [InvalidTokenException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ResourceOwnerCheckException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [deleteProtection] :
  /// A flag indicating whether it is possible to delete the firewall. A setting
  /// of <code>TRUE</code> indicates that the firewall is protected against
  /// deletion. Use this setting to protect against accidentally deleting a
  /// firewall that is in use. When you create a firewall, the operation
  /// initializes this flag to <code>TRUE</code>.
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallName] :
  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [updateToken] :
  /// An optional token that you can use for optimistic locking. Network
  /// Firewall returns a token to your requests that access the firewall. The
  /// token marks the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved
  /// it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the
  /// firewall hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the firewall again to get a current copy of it with a
  /// new token. Reapply your changes as needed, then try the operation again
  /// using the new token.
  Future<UpdateFirewallDeleteProtectionResponse>
      updateFirewallDeleteProtection({
    required bool deleteProtection,
    String? firewallArn,
    String? firewallName,
    String? updateToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.UpdateFirewallDeleteProtection'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'DeleteProtection': deleteProtection,
        if (firewallArn != null) 'FirewallArn': firewallArn,
        if (firewallName != null) 'FirewallName': firewallName,
        if (updateToken != null) 'UpdateToken': updateToken,
      },
    );

    return UpdateFirewallDeleteProtectionResponse.fromJson(jsonResponse.body);
  }

  /// Modifies the description for the specified firewall. Use the description
  /// to help you identify the firewall when you're working with it.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [InvalidTokenException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [description] :
  /// The new description for the firewall. If you omit this setting, Network
  /// Firewall removes the description for the firewall.
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallName] :
  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [updateToken] :
  /// An optional token that you can use for optimistic locking. Network
  /// Firewall returns a token to your requests that access the firewall. The
  /// token marks the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved
  /// it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the
  /// firewall hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the firewall again to get a current copy of it with a
  /// new token. Reapply your changes as needed, then try the operation again
  /// using the new token.
  Future<UpdateFirewallDescriptionResponse> updateFirewallDescription({
    String? description,
    String? firewallArn,
    String? firewallName,
    String? updateToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.UpdateFirewallDescription'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (description != null) 'Description': description,
        if (firewallArn != null) 'FirewallArn': firewallArn,
        if (firewallName != null) 'FirewallName': firewallName,
        if (updateToken != null) 'UpdateToken': updateToken,
      },
    );

    return UpdateFirewallDescriptionResponse.fromJson(jsonResponse.body);
  }

  /// A complex type that contains settings for encryption of your firewall
  /// resources.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [InvalidTokenException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ResourceOwnerCheckException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// Parameter [firewallName] :
  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// Parameter [updateToken] :
  /// An optional token that you can use for optimistic locking. Network
  /// Firewall returns a token to your requests that access the firewall. The
  /// token marks the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved
  /// it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the
  /// firewall hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the firewall again to get a current copy of it with a
  /// new token. Reapply your changes as needed, then try the operation again
  /// using the new token.
  Future<UpdateFirewallEncryptionConfigurationResponse>
      updateFirewallEncryptionConfiguration({
    EncryptionConfiguration? encryptionConfiguration,
    String? firewallArn,
    String? firewallName,
    String? updateToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target':
          'NetworkFirewall_20201112.UpdateFirewallEncryptionConfiguration'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (encryptionConfiguration != null)
          'EncryptionConfiguration': encryptionConfiguration,
        if (firewallArn != null) 'FirewallArn': firewallArn,
        if (firewallName != null) 'FirewallName': firewallName,
        if (updateToken != null) 'UpdateToken': updateToken,
      },
    );

    return UpdateFirewallEncryptionConfigurationResponse.fromJson(
        jsonResponse.body);
  }

  /// Updates the properties of the specified firewall policy.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [InvalidTokenException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [firewallPolicy] :
  /// The updated firewall policy to use for the firewall. You can't add or
  /// remove a <a>TLSInspectionConfiguration</a> after you create a firewall
  /// policy. However, you can replace an existing TLS inspection configuration
  /// with another <code>TLSInspectionConfiguration</code>.
  ///
  /// Parameter [updateToken] :
  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the firewall policy. The token marks the state
  /// of the policy resource at the time of the request.
  ///
  /// To make changes to the policy, you provide the token in your request.
  /// Network Firewall uses the token to ensure that the policy hasn't changed
  /// since you last retrieved it. If it has changed, the operation fails with
  /// an <code>InvalidTokenException</code>. If this happens, retrieve the
  /// firewall policy again to get a current copy of it with current token.
  /// Reapply your changes as needed, then try the operation again using the new
  /// token.
  ///
  /// Parameter [description] :
  /// A description of the firewall policy.
  ///
  /// Parameter [dryRun] :
  /// Indicates whether you want Network Firewall to just check the validity of
  /// the request, rather than run the request.
  ///
  /// If set to <code>TRUE</code>, Network Firewall checks whether the request
  /// can run successfully, but doesn't actually make the requested changes. The
  /// call returns the value that the request would return if you ran it with
  /// dry run set to <code>FALSE</code>, but doesn't make additions or changes
  /// to your resources. This option allows you to make sure that you have the
  /// required permissions to run the request and that your request parameters
  /// are valid.
  ///
  /// If set to <code>FALSE</code>, Network Firewall makes the requested changes
  /// to your resources.
  ///
  /// Parameter [encryptionConfiguration] :
  /// A complex type that contains settings for encryption of your firewall
  /// policy resources.
  ///
  /// Parameter [firewallPolicyArn] :
  /// The Amazon Resource Name (ARN) of the firewall policy.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallPolicyName] :
  /// The descriptive name of the firewall policy. You can't change the name of
  /// a firewall policy after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<UpdateFirewallPolicyResponse> updateFirewallPolicy({
    required FirewallPolicy firewallPolicy,
    required String updateToken,
    String? description,
    bool? dryRun,
    EncryptionConfiguration? encryptionConfiguration,
    String? firewallPolicyArn,
    String? firewallPolicyName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.UpdateFirewallPolicy'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'FirewallPolicy': firewallPolicy,
        'UpdateToken': updateToken,
        if (description != null) 'Description': description,
        if (dryRun != null) 'DryRun': dryRun,
        if (encryptionConfiguration != null)
          'EncryptionConfiguration': encryptionConfiguration,
        if (firewallPolicyArn != null) 'FirewallPolicyArn': firewallPolicyArn,
        if (firewallPolicyName != null)
          'FirewallPolicyName': firewallPolicyName,
      },
    );

    return UpdateFirewallPolicyResponse.fromJson(jsonResponse.body);
  }

  /// Modifies the flag, <code>ChangeProtection</code>, which indicates whether
  /// it is possible to change the firewall. If the flag is set to
  /// <code>TRUE</code>, the firewall is protected from changes. This setting
  /// helps protect against accidentally changing a firewall that's in use.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [InvalidTokenException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ResourceOwnerCheckException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [firewallPolicyChangeProtection] :
  /// A setting indicating whether the firewall is protected against a change to
  /// the firewall policy association. Use this setting to protect against
  /// accidentally modifying the firewall policy for a firewall that is in use.
  /// When you create a firewall, the operation initializes this setting to
  /// <code>TRUE</code>.
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallName] :
  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [updateToken] :
  /// An optional token that you can use for optimistic locking. Network
  /// Firewall returns a token to your requests that access the firewall. The
  /// token marks the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved
  /// it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the
  /// firewall hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the firewall again to get a current copy of it with a
  /// new token. Reapply your changes as needed, then try the operation again
  /// using the new token.
  Future<UpdateFirewallPolicyChangeProtectionResponse>
      updateFirewallPolicyChangeProtection({
    required bool firewallPolicyChangeProtection,
    String? firewallArn,
    String? firewallName,
    String? updateToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target':
          'NetworkFirewall_20201112.UpdateFirewallPolicyChangeProtection'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'FirewallPolicyChangeProtection': firewallPolicyChangeProtection,
        if (firewallArn != null) 'FirewallArn': firewallArn,
        if (firewallName != null) 'FirewallName': firewallName,
        if (updateToken != null) 'UpdateToken': updateToken,
      },
    );

    return UpdateFirewallPolicyChangeProtectionResponse.fromJson(
        jsonResponse.body);
  }

  /// Sets the logging configuration for the specified firewall.
  ///
  /// To change the logging configuration, retrieve the
  /// <a>LoggingConfiguration</a> by calling
  /// <a>DescribeLoggingConfiguration</a>, then change it and provide the
  /// modified object to this update call. You must change the logging
  /// configuration one <a>LogDestinationConfig</a> at a time inside the
  /// retrieved <a>LoggingConfiguration</a> object.
  ///
  /// You can perform only one of the following actions in any call to
  /// <code>UpdateLoggingConfiguration</code>:
  ///
  /// <ul>
  /// <li>
  /// Create a new log destination object by adding a single
  /// <code>LogDestinationConfig</code> array element to
  /// <code>LogDestinationConfigs</code>.
  /// </li>
  /// <li>
  /// Delete a log destination object by removing a single
  /// <code>LogDestinationConfig</code> array element from
  /// <code>LogDestinationConfigs</code>.
  /// </li>
  /// <li>
  /// Change the <code>LogDestination</code> setting in a single
  /// <code>LogDestinationConfig</code> array element.
  /// </li>
  /// </ul>
  /// You can't change the <code>LogDestinationType</code> or
  /// <code>LogType</code> in a <code>LogDestinationConfig</code>. To change
  /// these settings, delete the existing <code>LogDestinationConfig</code>
  /// object and create a new one, using two separate calls to this update
  /// operation.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [InvalidTokenException].
  /// May throw [LogDestinationPermissionException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [enableMonitoringDashboard] :
  /// A boolean that lets you enable or disable the detailed firewall monitoring
  /// dashboard on the firewall.
  ///
  /// The monitoring dashboard provides comprehensive visibility into your
  /// firewall's flow logs and alert logs. After you enable detailed monitoring,
  /// you can access these dashboards directly from the <b>Monitoring</b> page
  /// of the Network Firewall console.
  ///
  /// Specify <code>TRUE</code> to enable the the detailed monitoring dashboard
  /// on the firewall. Specify <code>FALSE</code> to disable the the detailed
  /// monitoring dashboard on the firewall.
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallName] :
  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [loggingConfiguration] :
  /// Defines how Network Firewall performs logging for a firewall. If you omit
  /// this setting, Network Firewall disables logging for the firewall.
  Future<UpdateLoggingConfigurationResponse> updateLoggingConfiguration({
    bool? enableMonitoringDashboard,
    String? firewallArn,
    String? firewallName,
    LoggingConfiguration? loggingConfiguration,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.UpdateLoggingConfiguration'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (enableMonitoringDashboard != null)
          'EnableMonitoringDashboard': enableMonitoringDashboard,
        if (firewallArn != null) 'FirewallArn': firewallArn,
        if (firewallName != null) 'FirewallName': firewallName,
        if (loggingConfiguration != null)
          'LoggingConfiguration': loggingConfiguration,
      },
    );

    return UpdateLoggingConfigurationResponse.fromJson(jsonResponse.body);
  }

  /// Updates the properties of the specified proxy.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [natGatewayId] :
  /// The NAT Gateway the proxy is attached to.
  ///
  /// Parameter [updateToken] :
  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy. The token marks the state of the
  /// proxy resource at the time of the request.
  ///
  /// To make changes to the proxy, you provide the token in your request.
  /// Network Firewall uses the token to ensure that the proxy hasn't changed
  /// since you last retrieved it. If it has changed, the operation fails with
  /// an <code>InvalidTokenException</code>. If this happens, retrieve the proxy
  /// again to get a current copy of it with a current token. Reapply your
  /// changes as needed, then try the operation again using the new token.
  ///
  /// Parameter [listenerPropertiesToAdd] :
  /// Listener properties for HTTP and HTTPS traffic to add.
  ///
  /// Parameter [listenerPropertiesToRemove] :
  /// Listener properties for HTTP and HTTPS traffic to remove.
  ///
  /// Parameter [proxyArn] :
  /// The Amazon Resource Name (ARN) of a proxy.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [proxyName] :
  /// The descriptive name of the proxy. You can't change the name of a proxy
  /// after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [tlsInterceptProperties] :
  /// TLS decryption on traffic to filter on attributes in the HTTP header.
  Future<UpdateProxyResponse> updateProxy({
    required String natGatewayId,
    required String updateToken,
    List<ListenerPropertyRequest>? listenerPropertiesToAdd,
    List<ListenerPropertyRequest>? listenerPropertiesToRemove,
    String? proxyArn,
    String? proxyName,
    TlsInterceptPropertiesRequest? tlsInterceptProperties,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.UpdateProxy'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'NatGatewayId': natGatewayId,
        'UpdateToken': updateToken,
        if (listenerPropertiesToAdd != null)
          'ListenerPropertiesToAdd': listenerPropertiesToAdd,
        if (listenerPropertiesToRemove != null)
          'ListenerPropertiesToRemove': listenerPropertiesToRemove,
        if (proxyArn != null) 'ProxyArn': proxyArn,
        if (proxyName != null) 'ProxyName': proxyName,
        if (tlsInterceptProperties != null)
          'TlsInterceptProperties': tlsInterceptProperties,
      },
    );

    return UpdateProxyResponse.fromJson(jsonResponse.body);
  }

  /// Updates the properties of the specified proxy configuration.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [defaultRulePhaseActions] :
  /// Evaluation points in the traffic flow where rules are applied. There are
  /// three phases in a traffic where the rule match is applied.
  ///
  /// Parameter [updateToken] :
  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy configuration. The token marks the
  /// state of the proxy configuration resource at the time of the request.
  ///
  /// To make changes to the proxy configuration, you provide the token in your
  /// request. Network Firewall uses the token to ensure that the proxy
  /// configuration hasn't changed since you last retrieved it. If it has
  /// changed, the operation fails with an <code>InvalidTokenException</code>.
  /// If this happens, retrieve the proxy configuration again to get a current
  /// copy of it with a current token. Reapply your changes as needed, then try
  /// the operation again using the new token.
  ///
  /// Parameter [proxyConfigurationArn] :
  /// The Amazon Resource Name (ARN) of a proxy configuration.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [proxyConfigurationName] :
  /// The descriptive name of the proxy configuration. You can't change the name
  /// of a proxy configuration after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<UpdateProxyConfigurationResponse> updateProxyConfiguration({
    required ProxyConfigDefaultRulePhaseActionsRequest defaultRulePhaseActions,
    required String updateToken,
    String? proxyConfigurationArn,
    String? proxyConfigurationName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.UpdateProxyConfiguration'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'DefaultRulePhaseActions': defaultRulePhaseActions,
        'UpdateToken': updateToken,
        if (proxyConfigurationArn != null)
          'ProxyConfigurationArn': proxyConfigurationArn,
        if (proxyConfigurationName != null)
          'ProxyConfigurationName': proxyConfigurationName,
      },
    );

    return UpdateProxyConfigurationResponse.fromJson(jsonResponse.body);
  }

  /// Updates the properties of the specified proxy rule.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [proxyRuleName] :
  /// The descriptive name of the proxy rule. You can't change the name of a
  /// proxy rule after you create it.
  ///
  /// Parameter [updateToken] :
  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy rule. The token marks the state of the
  /// proxy rule resource at the time of the request.
  ///
  /// To make changes to the proxy rule, you provide the token in your request.
  /// Network Firewall uses the token to ensure that the proxy rule hasn't
  /// changed since you last retrieved it. If it has changed, the operation
  /// fails with an <code>InvalidTokenException</code>. If this happens,
  /// retrieve the proxy rule again to get a current copy of it with a current
  /// token. Reapply your changes as needed, then try the operation again using
  /// the new token.
  ///
  /// Parameter [action] :
  /// Depending on the match action, the proxy either stops the evaluation (if
  /// the action is terminal - allow or deny), or continues it (if the action is
  /// alert) until it matches a rule with a terminal action.
  ///
  /// Parameter [addConditions] :
  /// Proxy rule conditions to add. Match criteria that specify what traffic
  /// attributes to examine. Conditions include operators (StringEquals,
  /// StringLike) and values to match against.
  ///
  /// Parameter [description] :
  /// A description of the proxy rule.
  ///
  /// Parameter [proxyRuleGroupArn] :
  /// The Amazon Resource Name (ARN) of a proxy rule group.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [proxyRuleGroupName] :
  /// The descriptive name of the proxy rule group. You can't change the name of
  /// a proxy rule group after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [removeConditions] :
  /// Proxy rule conditions to remove. Match criteria that specify what traffic
  /// attributes to examine. Conditions include operators (StringEquals,
  /// StringLike) and values to match against.
  Future<UpdateProxyRuleResponse> updateProxyRule({
    required String proxyRuleName,
    required String updateToken,
    ProxyRulePhaseAction? action,
    List<ProxyRuleCondition>? addConditions,
    String? description,
    String? proxyRuleGroupArn,
    String? proxyRuleGroupName,
    List<ProxyRuleCondition>? removeConditions,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.UpdateProxyRule'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ProxyRuleName': proxyRuleName,
        'UpdateToken': updateToken,
        if (action != null) 'Action': action.value,
        if (addConditions != null) 'AddConditions': addConditions,
        if (description != null) 'Description': description,
        if (proxyRuleGroupArn != null) 'ProxyRuleGroupArn': proxyRuleGroupArn,
        if (proxyRuleGroupName != null)
          'ProxyRuleGroupName': proxyRuleGroupName,
        if (removeConditions != null) 'RemoveConditions': removeConditions,
      },
    );

    return UpdateProxyRuleResponse.fromJson(jsonResponse.body);
  }

  /// Updates proxy rule group priorities within a proxy configuration.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [ruleGroups] :
  /// proxy rule group resources to update to new positions.
  ///
  /// Parameter [updateToken] :
  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy configuration. The token marks the
  /// state of the proxy configuration resource at the time of the request.
  ///
  /// To make changes to the proxy configuration, you provide the token in your
  /// request. Network Firewall uses the token to ensure that the proxy
  /// configuration hasn't changed since you last retrieved it. If it has
  /// changed, the operation fails with an <code>InvalidTokenException</code>.
  /// If this happens, retrieve the proxy configuration again to get a current
  /// copy of it with a current token. Reapply your changes as needed, then try
  /// the operation again using the new token.
  ///
  /// Parameter [proxyConfigurationArn] :
  /// The Amazon Resource Name (ARN) of a proxy configuration.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [proxyConfigurationName] :
  /// The descriptive name of the proxy configuration. You can't change the name
  /// of a proxy configuration after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<UpdateProxyRuleGroupPrioritiesResponse>
      updateProxyRuleGroupPriorities({
    required List<ProxyRuleGroupPriority> ruleGroups,
    required String updateToken,
    String? proxyConfigurationArn,
    String? proxyConfigurationName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.UpdateProxyRuleGroupPriorities'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'RuleGroups': ruleGroups,
        'UpdateToken': updateToken,
        if (proxyConfigurationArn != null)
          'ProxyConfigurationArn': proxyConfigurationArn,
        if (proxyConfigurationName != null)
          'ProxyConfigurationName': proxyConfigurationName,
      },
    );

    return UpdateProxyRuleGroupPrioritiesResponse.fromJson(jsonResponse.body);
  }

  /// Updates proxy rule priorities within a proxy rule group.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [ruleGroupRequestPhase] :
  /// Evaluation points in the traffic flow where rules are applied. There are
  /// three phases in a traffic where the rule match is applied.
  ///
  /// Parameter [rules] :
  /// proxy rule resources to update to new positions.
  ///
  /// Parameter [updateToken] :
  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy rule group. The token marks the state
  /// of the proxy rule group resource at the time of the request.
  ///
  /// To make changes to the proxy rule group, you provide the token in your
  /// request. Network Firewall uses the token to ensure that the proxy rule
  /// group hasn't changed since you last retrieved it. If it has changed, the
  /// operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the proxy rule group again to get a current copy of it
  /// with a current token. Reapply your changes as needed, then try the
  /// operation again using the new token.
  ///
  /// Parameter [proxyRuleGroupArn] :
  /// The Amazon Resource Name (ARN) of a proxy rule group.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [proxyRuleGroupName] :
  /// The descriptive name of the proxy rule group. You can't change the name of
  /// a proxy rule group after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  Future<UpdateProxyRulePrioritiesResponse> updateProxyRulePriorities({
    required RuleGroupRequestPhase ruleGroupRequestPhase,
    required List<ProxyRulePriority> rules,
    required String updateToken,
    String? proxyRuleGroupArn,
    String? proxyRuleGroupName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.UpdateProxyRulePriorities'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'RuleGroupRequestPhase': ruleGroupRequestPhase.value,
        'Rules': rules,
        'UpdateToken': updateToken,
        if (proxyRuleGroupArn != null) 'ProxyRuleGroupArn': proxyRuleGroupArn,
        if (proxyRuleGroupName != null)
          'ProxyRuleGroupName': proxyRuleGroupName,
      },
    );

    return UpdateProxyRulePrioritiesResponse.fromJson(jsonResponse.body);
  }

  /// Modifies the proxy listener configuration of a proxy mode firewall. Proxy
  /// mode firewalls are created with <code>NoSourcePreservation</code> set to
  /// <code>TRUE</code>. Use this operation to change the ports and protocols on
  /// which the firewall's proxy listens for traffic.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidOperationException].
  /// May throw [InvalidRequestException].
  /// May throw [InvalidTokenException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ResourceOwnerCheckException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallName] :
  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [proxySettings] :
  /// The proxy listener configuration to set on the firewall. This specifies
  /// the ports and protocols on which the firewall's proxy listens for traffic.
  ///
  /// Parameter [updateToken] :
  /// An optional token that you can use for optimistic locking. Network
  /// Firewall returns a token to your requests that access the firewall. The
  /// token marks the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved
  /// it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the
  /// firewall hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the firewall again to get a current copy of it with a
  /// new token. Reapply your changes as needed, then try the operation again
  /// using the new token.
  Future<UpdateProxySettingsResponse> updateProxySettings({
    String? firewallArn,
    String? firewallName,
    ProxySettings? proxySettings,
    String? updateToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.UpdateProxySettings'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (firewallArn != null) 'FirewallArn': firewallArn,
        if (firewallName != null) 'FirewallName': firewallName,
        if (proxySettings != null) 'ProxySettings': proxySettings,
        if (updateToken != null) 'UpdateToken': updateToken,
      },
    );

    return UpdateProxySettingsResponse.fromJson(jsonResponse.body);
  }

  /// Updates the rule settings for the specified rule group. You use a rule
  /// group by reference in one or more firewall policies. When you modify a
  /// rule group, you modify all firewall policies that use the rule group.
  ///
  /// To update a rule group, first call <a>DescribeRuleGroup</a> to retrieve
  /// the current <a>RuleGroup</a> object, update the object as needed, and then
  /// provide the updated object to this call.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [InvalidTokenException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [updateToken] :
  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the rule group. The token marks the state of the
  /// rule group resource at the time of the request.
  ///
  /// To make changes to the rule group, you provide the token in your request.
  /// Network Firewall uses the token to ensure that the rule group hasn't
  /// changed since you last retrieved it. If it has changed, the operation
  /// fails with an <code>InvalidTokenException</code>. If this happens,
  /// retrieve the rule group again to get a current copy of it with a current
  /// token. Reapply your changes as needed, then try the operation again using
  /// the new token.
  ///
  /// Parameter [analyzeRuleGroup] :
  /// Indicates whether you want Network Firewall to analyze the stateless rules
  /// in the rule group for rule behavior such as asymmetric routing. If set to
  /// <code>TRUE</code>, Network Firewall runs the analysis and then updates the
  /// rule group for you. To run the stateless rule group analyzer without
  /// updating the rule group, set <code>DryRun</code> to <code>TRUE</code>.
  ///
  /// Parameter [description] :
  /// A description of the rule group.
  ///
  /// Parameter [dryRun] :
  /// Indicates whether you want Network Firewall to just check the validity of
  /// the request, rather than run the request.
  ///
  /// If set to <code>TRUE</code>, Network Firewall checks whether the request
  /// can run successfully, but doesn't actually make the requested changes. The
  /// call returns the value that the request would return if you ran it with
  /// dry run set to <code>FALSE</code>, but doesn't make additions or changes
  /// to your resources. This option allows you to make sure that you have the
  /// required permissions to run the request and that your request parameters
  /// are valid.
  ///
  /// If set to <code>FALSE</code>, Network Firewall makes the requested changes
  /// to your resources.
  ///
  /// Parameter [encryptionConfiguration] :
  /// A complex type that contains settings for encryption of your rule group
  /// resources.
  ///
  /// Parameter [ruleGroup] :
  /// An object that defines the rule group rules.
  /// <note>
  /// You must provide either this rule group setting or a <code>Rules</code>
  /// setting, but not both.
  /// </note>
  ///
  /// Parameter [ruleGroupArn] :
  /// The Amazon Resource Name (ARN) of the rule group.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [ruleGroupName] :
  /// The descriptive name of the rule group. You can't change the name of a
  /// rule group after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [rules] :
  /// A string containing stateful rule group rules specifications in Suricata
  /// flat format, with one rule per line. Use this to import your existing
  /// Suricata compatible rule groups.
  /// <note>
  /// You must provide either this rules setting or a populated
  /// <code>RuleGroup</code> setting, but not both.
  /// </note>
  /// You can provide your rule group specification in Suricata flat format
  /// through this setting when you create or update your rule group. The call
  /// response returns a <a>RuleGroup</a> object that Network Firewall has
  /// populated from your string.
  ///
  /// Parameter [sourceMetadata] :
  /// A complex type that contains metadata about the rule group that your own
  /// rule group is copied from. You can use the metadata to keep track of
  /// updates made to the originating rule group.
  ///
  /// Parameter [summaryConfiguration] :
  /// Updates the selected summary configuration for a rule group.
  ///
  /// Changes affect subsequent responses from <a>DescribeRuleGroupSummary</a>.
  ///
  /// Parameter [type] :
  /// Indicates whether the rule group is stateless or stateful. If the rule
  /// group is stateless, it contains stateless rules. If it is stateful, it
  /// contains stateful rules.
  /// <note>
  /// This setting is required for requests that do not include the
  /// <code>RuleGroupARN</code>.
  /// </note>
  Future<UpdateRuleGroupResponse> updateRuleGroup({
    required String updateToken,
    bool? analyzeRuleGroup,
    String? description,
    bool? dryRun,
    EncryptionConfiguration? encryptionConfiguration,
    RuleGroup? ruleGroup,
    String? ruleGroupArn,
    String? ruleGroupName,
    String? rules,
    SourceMetadata? sourceMetadata,
    SummaryConfiguration? summaryConfiguration,
    RuleGroupType? type,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.UpdateRuleGroup'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'UpdateToken': updateToken,
        if (analyzeRuleGroup != null) 'AnalyzeRuleGroup': analyzeRuleGroup,
        if (description != null) 'Description': description,
        if (dryRun != null) 'DryRun': dryRun,
        if (encryptionConfiguration != null)
          'EncryptionConfiguration': encryptionConfiguration,
        if (ruleGroup != null) 'RuleGroup': ruleGroup,
        if (ruleGroupArn != null) 'RuleGroupArn': ruleGroupArn,
        if (ruleGroupName != null) 'RuleGroupName': ruleGroupName,
        if (rules != null) 'Rules': rules,
        if (sourceMetadata != null) 'SourceMetadata': sourceMetadata,
        if (summaryConfiguration != null)
          'SummaryConfiguration': summaryConfiguration,
        if (type != null) 'Type': type.value,
      },
    );

    return UpdateRuleGroupResponse.fromJson(jsonResponse.body);
  }

  ///
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [InvalidTokenException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ResourceOwnerCheckException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [subnetChangeProtection] :
  /// A setting indicating whether the firewall is protected against changes to
  /// the subnet associations. Use this setting to protect against accidentally
  /// modifying the subnet associations for a firewall that is in use. When you
  /// create a firewall, the operation initializes this setting to
  /// <code>TRUE</code>.
  ///
  /// Parameter [firewallArn] :
  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [firewallName] :
  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  ///
  /// Parameter [updateToken] :
  /// An optional token that you can use for optimistic locking. Network
  /// Firewall returns a token to your requests that access the firewall. The
  /// token marks the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved
  /// it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the
  /// firewall hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the firewall again to get a current copy of it with a
  /// new token. Reapply your changes as needed, then try the operation again
  /// using the new token.
  Future<UpdateSubnetChangeProtectionResponse> updateSubnetChangeProtection({
    required bool subnetChangeProtection,
    String? firewallArn,
    String? firewallName,
    String? updateToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'NetworkFirewall_20201112.UpdateSubnetChangeProtection'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'SubnetChangeProtection': subnetChangeProtection,
        if (firewallArn != null) 'FirewallArn': firewallArn,
        if (firewallName != null) 'FirewallName': firewallName,
        if (updateToken != null) 'UpdateToken': updateToken,
      },
    );

    return UpdateSubnetChangeProtectionResponse.fromJson(jsonResponse.body);
  }

  /// Updates the TLS inspection configuration settings for the specified TLS
  /// inspection configuration. You use a TLS inspection configuration by
  /// referencing it in one or more firewall policies. When you modify a TLS
  /// inspection configuration, you modify all firewall policies that use the
  /// TLS inspection configuration.
  ///
  /// To update a TLS inspection configuration, first call
  /// <a>DescribeTLSInspectionConfiguration</a> to retrieve the current
  /// <a>TLSInspectionConfiguration</a> object, update the object as needed, and
  /// then provide the updated object to this call.
  ///
  /// May throw [InternalServerError].
  /// May throw [InvalidRequestException].
  /// May throw [InvalidTokenException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [tLSInspectionConfiguration] :
  /// The object that defines a TLS inspection configuration. This, along with
  /// <a>TLSInspectionConfigurationResponse</a>, define the TLS inspection
  /// configuration. You can retrieve all objects for a TLS inspection
  /// configuration by calling <a>DescribeTLSInspectionConfiguration</a>.
  ///
  /// Network Firewall uses a TLS inspection configuration to decrypt traffic.
  /// Network Firewall re-encrypts the traffic before sending it to its
  /// destination.
  ///
  /// To use a TLS inspection configuration, you add it to a new Network
  /// Firewall firewall policy, then you apply the firewall policy to a
  /// firewall. Network Firewall acts as a proxy service to decrypt and inspect
  /// the traffic traveling through your firewalls. You can reference a TLS
  /// inspection configuration from more than one firewall policy, and you can
  /// use a firewall policy in more than one firewall. For more information
  /// about using TLS inspection configurations, see <a
  /// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/tls-inspection.html">Inspecting
  /// SSL/TLS traffic with TLS inspection configurations</a> in the <i>Network
  /// Firewall Developer Guide</i>.
  ///
  /// Parameter [updateToken] :
  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the TLS inspection configuration. The token
  /// marks the state of the TLS inspection configuration resource at the time
  /// of the request.
  ///
  /// To make changes to the TLS inspection configuration, you provide the token
  /// in your request. Network Firewall uses the token to ensure that the TLS
  /// inspection configuration hasn't changed since you last retrieved it. If it
  /// has changed, the operation fails with an
  /// <code>InvalidTokenException</code>. If this happens, retrieve the TLS
  /// inspection configuration again to get a current copy of it with a current
  /// token. Reapply your changes as needed, then try the operation again using
  /// the new token.
  ///
  /// Parameter [description] :
  /// A description of the TLS inspection configuration.
  ///
  /// Parameter [encryptionConfiguration] :
  /// A complex type that contains the Amazon Web Services KMS encryption
  /// configuration settings for your TLS inspection configuration.
  ///
  /// Parameter [tLSInspectionConfigurationArn] :
  /// The Amazon Resource Name (ARN) of the TLS inspection configuration.
  ///
  /// Parameter [tLSInspectionConfigurationName] :
  /// The descriptive name of the TLS inspection configuration. You can't change
  /// the name of a TLS inspection configuration after you create it.
  Future<UpdateTLSInspectionConfigurationResponse>
      updateTLSInspectionConfiguration({
    required TLSInspectionConfiguration tLSInspectionConfiguration,
    required String updateToken,
    String? description,
    EncryptionConfiguration? encryptionConfiguration,
    String? tLSInspectionConfigurationArn,
    String? tLSInspectionConfigurationName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target':
          'NetworkFirewall_20201112.UpdateTLSInspectionConfiguration'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'TLSInspectionConfiguration': tLSInspectionConfiguration,
        'UpdateToken': updateToken,
        if (description != null) 'Description': description,
        if (encryptionConfiguration != null)
          'EncryptionConfiguration': encryptionConfiguration,
        if (tLSInspectionConfigurationArn != null)
          'TLSInspectionConfigurationArn': tLSInspectionConfigurationArn,
        if (tLSInspectionConfigurationName != null)
          'TLSInspectionConfigurationName': tLSInspectionConfigurationName,
      },
    );

    return UpdateTLSInspectionConfigurationResponse.fromJson(jsonResponse.body);
  }
}

/// @nodoc
class AcceptNetworkFirewallTransitGatewayAttachmentResponse {
  /// The unique identifier of the transit gateway attachment that was accepted.
  final String transitGatewayAttachmentId;

  /// The current status of the transit gateway attachment. Valid values are:
  ///
  /// <ul>
  /// <li>
  /// <code>CREATING</code> - The attachment is being created
  /// </li>
  /// <li>
  /// <code>DELETING</code> - The attachment is being deleted
  /// </li>
  /// <li>
  /// <code>DELETED</code> - The attachment has been deleted
  /// </li>
  /// <li>
  /// <code>FAILED</code> - The attachment creation has failed and cannot be
  /// recovered
  /// </li>
  /// <li>
  /// <code>ERROR</code> - The attachment is in an error state that might be
  /// recoverable
  /// </li>
  /// <li>
  /// <code>READY</code> - The attachment is active and processing traffic
  /// </li>
  /// <li>
  /// <code>PENDING_ACCEPTANCE</code> - The attachment is waiting to be accepted
  /// </li>
  /// <li>
  /// <code>REJECTING</code> - The attachment is in the process of being rejected
  /// </li>
  /// <li>
  /// <code>REJECTED</code> - The attachment has been rejected
  /// </li>
  /// </ul>
  final TransitGatewayAttachmentStatus transitGatewayAttachmentStatus;

  AcceptNetworkFirewallTransitGatewayAttachmentResponse({
    required this.transitGatewayAttachmentId,
    required this.transitGatewayAttachmentStatus,
  });

  factory AcceptNetworkFirewallTransitGatewayAttachmentResponse.fromJson(
      Map<String, dynamic> json) {
    return AcceptNetworkFirewallTransitGatewayAttachmentResponse(
      transitGatewayAttachmentId:
          (json['TransitGatewayAttachmentId'] as String?) ?? '',
      transitGatewayAttachmentStatus: TransitGatewayAttachmentStatus.fromString(
          (json['TransitGatewayAttachmentStatus'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final transitGatewayAttachmentId = this.transitGatewayAttachmentId;
    final transitGatewayAttachmentStatus = this.transitGatewayAttachmentStatus;
    return {
      'TransitGatewayAttachmentId': transitGatewayAttachmentId,
      'TransitGatewayAttachmentStatus': transitGatewayAttachmentStatus.value,
    };
  }
}

/// @nodoc
class AssociateAvailabilityZonesResponse {
  /// The Availability Zones where Network Firewall created firewall endpoints.
  /// Each mapping specifies an Availability Zone where the firewall processes
  /// traffic.
  final List<AvailabilityZoneMapping>? availabilityZoneMappings;

  /// The Amazon Resource Name (ARN) of the firewall.
  final String? firewallArn;

  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  final String? firewallName;

  /// An optional token that you can use for optimistic locking. Network Firewall
  /// returns a token to your requests that access the firewall. The token marks
  /// the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the firewall
  /// hasn't changed since you last retrieved it. If it has changed, the operation
  /// fails with an <code>InvalidTokenException</code>. If this happens, retrieve
  /// the firewall again to get a current copy of it with a new token. Reapply
  /// your changes as needed, then try the operation again using the new token.
  final String? updateToken;

  AssociateAvailabilityZonesResponse({
    this.availabilityZoneMappings,
    this.firewallArn,
    this.firewallName,
    this.updateToken,
  });

  factory AssociateAvailabilityZonesResponse.fromJson(
      Map<String, dynamic> json) {
    return AssociateAvailabilityZonesResponse(
      availabilityZoneMappings: (json['AvailabilityZoneMappings'] as List?)
          ?.nonNulls
          .map((e) =>
              AvailabilityZoneMapping.fromJson(e as Map<String, dynamic>))
          .toList(),
      firewallArn: json['FirewallArn'] as String?,
      firewallName: json['FirewallName'] as String?,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final availabilityZoneMappings = this.availabilityZoneMappings;
    final firewallArn = this.firewallArn;
    final firewallName = this.firewallName;
    final updateToken = this.updateToken;
    return {
      if (availabilityZoneMappings != null)
        'AvailabilityZoneMappings': availabilityZoneMappings,
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (firewallName != null) 'FirewallName': firewallName,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class AssociateFirewallPolicyResponse {
  /// The Amazon Resource Name (ARN) of the firewall.
  final String? firewallArn;

  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  final String? firewallName;

  /// The Amazon Resource Name (ARN) of the firewall policy.
  final String? firewallPolicyArn;

  /// An optional token that you can use for optimistic locking. Network Firewall
  /// returns a token to your requests that access the firewall. The token marks
  /// the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the firewall
  /// hasn't changed since you last retrieved it. If it has changed, the operation
  /// fails with an <code>InvalidTokenException</code>. If this happens, retrieve
  /// the firewall again to get a current copy of it with a new token. Reapply
  /// your changes as needed, then try the operation again using the new token.
  final String? updateToken;

  AssociateFirewallPolicyResponse({
    this.firewallArn,
    this.firewallName,
    this.firewallPolicyArn,
    this.updateToken,
  });

  factory AssociateFirewallPolicyResponse.fromJson(Map<String, dynamic> json) {
    return AssociateFirewallPolicyResponse(
      firewallArn: json['FirewallArn'] as String?,
      firewallName: json['FirewallName'] as String?,
      firewallPolicyArn: json['FirewallPolicyArn'] as String?,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final firewallArn = this.firewallArn;
    final firewallName = this.firewallName;
    final firewallPolicyArn = this.firewallPolicyArn;
    final updateToken = this.updateToken;
    return {
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (firewallName != null) 'FirewallName': firewallName,
      if (firewallPolicyArn != null) 'FirewallPolicyArn': firewallPolicyArn,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class AssociateSubnetsResponse {
  /// The Amazon Resource Name (ARN) of the firewall.
  final String? firewallArn;

  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  final String? firewallName;

  /// The IDs of the subnets that are associated with the firewall.
  final List<SubnetMapping>? subnetMappings;

  /// An optional token that you can use for optimistic locking. Network Firewall
  /// returns a token to your requests that access the firewall. The token marks
  /// the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the firewall
  /// hasn't changed since you last retrieved it. If it has changed, the operation
  /// fails with an <code>InvalidTokenException</code>. If this happens, retrieve
  /// the firewall again to get a current copy of it with a new token. Reapply
  /// your changes as needed, then try the operation again using the new token.
  final String? updateToken;

  AssociateSubnetsResponse({
    this.firewallArn,
    this.firewallName,
    this.subnetMappings,
    this.updateToken,
  });

  factory AssociateSubnetsResponse.fromJson(Map<String, dynamic> json) {
    return AssociateSubnetsResponse(
      firewallArn: json['FirewallArn'] as String?,
      firewallName: json['FirewallName'] as String?,
      subnetMappings: (json['SubnetMappings'] as List?)
          ?.nonNulls
          .map((e) => SubnetMapping.fromJson(e as Map<String, dynamic>))
          .toList(),
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final firewallArn = this.firewallArn;
    final firewallName = this.firewallName;
    final subnetMappings = this.subnetMappings;
    final updateToken = this.updateToken;
    return {
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (firewallName != null) 'FirewallName': firewallName,
      if (subnetMappings != null) 'SubnetMappings': subnetMappings,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class AttachRuleGroupsToProxyConfigurationResponse {
  /// The updated proxy configuration resource that reflects the updates from the
  /// request.
  final ProxyConfiguration? proxyConfiguration;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy configuration. The token marks the state
  /// of the proxy configuration resource at the time of the request.
  ///
  /// To make changes to the proxy configuration, you provide the token in your
  /// request. Network Firewall uses the token to ensure that the proxy
  /// configuration hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the proxy configuration again to get a current copy of it
  /// with a current token. Reapply your changes as needed, then try the operation
  /// again using the new token.
  final String? updateToken;

  AttachRuleGroupsToProxyConfigurationResponse({
    this.proxyConfiguration,
    this.updateToken,
  });

  factory AttachRuleGroupsToProxyConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return AttachRuleGroupsToProxyConfigurationResponse(
      proxyConfiguration: json['ProxyConfiguration'] != null
          ? ProxyConfiguration.fromJson(
              json['ProxyConfiguration'] as Map<String, dynamic>)
          : null,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final proxyConfiguration = this.proxyConfiguration;
    final updateToken = this.updateToken;
    return {
      if (proxyConfiguration != null) 'ProxyConfiguration': proxyConfiguration,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class CreateContainerAssociationResponse {
  /// The Amazon Resource Name (ARN) of the container association.
  final String? containerAssociationArn;

  /// The descriptive name of the container association.
  final String? containerAssociationName;

  /// The monitoring configurations for the container association.
  final List<ContainerMonitoringConfiguration>?
      containerMonitoringConfigurations;

  /// A description of the container association.
  final String? description;

  /// The current status of the container association. For a new container
  /// association, the status is <code>CREATING</code>.
  final ContainerAssociationStatus? status;

  /// The key:value pairs to associate with the resource.
  final List<Tag>? tags;

  /// The container type. Valid values:
  ///
  /// <ul>
  /// <li>
  /// <code>ECS</code> - Amazon Elastic Container Service
  /// </li>
  /// <li>
  /// <code>EKS</code> - Amazon Elastic Kubernetes Service
  /// </li>
  /// </ul>
  final ContainerMonitoringType? type;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the container association. The token marks the
  /// state of the container association resource at the time of the request.
  ///
  /// To make changes to the container association, you provide the token in your
  /// request. Network Firewall uses the token to ensure that the container
  /// association hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the container association again to get a current copy of
  /// it with a current token. Reapply your changes as needed, then try the
  /// operation again using the new token.
  final String? updateToken;

  CreateContainerAssociationResponse({
    this.containerAssociationArn,
    this.containerAssociationName,
    this.containerMonitoringConfigurations,
    this.description,
    this.status,
    this.tags,
    this.type,
    this.updateToken,
  });

  factory CreateContainerAssociationResponse.fromJson(
      Map<String, dynamic> json) {
    return CreateContainerAssociationResponse(
      containerAssociationArn: json['ContainerAssociationArn'] as String?,
      containerAssociationName: json['ContainerAssociationName'] as String?,
      containerMonitoringConfigurations:
          (json['ContainerMonitoringConfigurations'] as List?)
              ?.nonNulls
              .map((e) => ContainerMonitoringConfiguration.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      description: json['Description'] as String?,
      status: (json['Status'] as String?)
          ?.let(ContainerAssociationStatus.fromString),
      tags: (json['Tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
      type: (json['Type'] as String?)?.let(ContainerMonitoringType.fromString),
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final containerAssociationArn = this.containerAssociationArn;
    final containerAssociationName = this.containerAssociationName;
    final containerMonitoringConfigurations =
        this.containerMonitoringConfigurations;
    final description = this.description;
    final status = this.status;
    final tags = this.tags;
    final type = this.type;
    final updateToken = this.updateToken;
    return {
      if (containerAssociationArn != null)
        'ContainerAssociationArn': containerAssociationArn,
      if (containerAssociationName != null)
        'ContainerAssociationName': containerAssociationName,
      if (containerMonitoringConfigurations != null)
        'ContainerMonitoringConfigurations': containerMonitoringConfigurations,
      if (description != null) 'Description': description,
      if (status != null) 'Status': status.value,
      if (tags != null) 'Tags': tags,
      if (type != null) 'Type': type.value,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class CreateFirewallResponse {
  /// The configuration settings for the firewall. These settings include the
  /// firewall policy and the subnets in your VPC to use for the firewall
  /// endpoints.
  final Firewall? firewall;

  /// Detailed information about the current status of a <a>Firewall</a>. You can
  /// retrieve this for a firewall by calling <a>DescribeFirewall</a> and
  /// providing the firewall name and ARN.
  ///
  /// The firewall status indicates a combined status. It indicates whether all
  /// subnets are up-to-date with the latest firewall configurations, which is
  /// based on the sync states config values, and also whether all subnets have
  /// their endpoints fully enabled, based on their sync states attachment values.
  final FirewallStatus? firewallStatus;

  CreateFirewallResponse({
    this.firewall,
    this.firewallStatus,
  });

  factory CreateFirewallResponse.fromJson(Map<String, dynamic> json) {
    return CreateFirewallResponse(
      firewall: json['Firewall'] != null
          ? Firewall.fromJson(json['Firewall'] as Map<String, dynamic>)
          : null,
      firewallStatus: json['FirewallStatus'] != null
          ? FirewallStatus.fromJson(
              json['FirewallStatus'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final firewall = this.firewall;
    final firewallStatus = this.firewallStatus;
    return {
      if (firewall != null) 'Firewall': firewall,
      if (firewallStatus != null) 'FirewallStatus': firewallStatus,
    };
  }
}

/// @nodoc
class CreateFirewallPolicyResponse {
  /// The high-level properties of a firewall policy. This, along with the
  /// <a>FirewallPolicy</a>, define the policy. You can retrieve all objects for a
  /// firewall policy by calling <a>DescribeFirewallPolicy</a>.
  final FirewallPolicyResponse firewallPolicyResponse;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the firewall policy. The token marks the state of
  /// the policy resource at the time of the request.
  ///
  /// To make changes to the policy, you provide the token in your request.
  /// Network Firewall uses the token to ensure that the policy hasn't changed
  /// since you last retrieved it. If it has changed, the operation fails with an
  /// <code>InvalidTokenException</code>. If this happens, retrieve the firewall
  /// policy again to get a current copy of it with current token. Reapply your
  /// changes as needed, then try the operation again using the new token.
  final String updateToken;

  CreateFirewallPolicyResponse({
    required this.firewallPolicyResponse,
    required this.updateToken,
  });

  factory CreateFirewallPolicyResponse.fromJson(Map<String, dynamic> json) {
    return CreateFirewallPolicyResponse(
      firewallPolicyResponse: FirewallPolicyResponse.fromJson(
          (json['FirewallPolicyResponse'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      updateToken: (json['UpdateToken'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final firewallPolicyResponse = this.firewallPolicyResponse;
    final updateToken = this.updateToken;
    return {
      'FirewallPolicyResponse': firewallPolicyResponse,
      'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class CreateProxyResponse {
  /// Proxy attached to a NAT gateway.
  final Proxy? proxy;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy. The token marks the state of the proxy
  /// resource at the time of the request.
  ///
  /// To make changes to the proxy, you provide the token in your request. Network
  /// Firewall uses the token to ensure that the proxy hasn't changed since you
  /// last retrieved it. If it has changed, the operation fails with an
  /// <code>InvalidTokenException</code>. If this happens, retrieve the proxy
  /// again to get a current copy of it with a current token. Reapply your changes
  /// as needed, then try the operation again using the new token.
  final String? updateToken;

  CreateProxyResponse({
    this.proxy,
    this.updateToken,
  });

  factory CreateProxyResponse.fromJson(Map<String, dynamic> json) {
    return CreateProxyResponse(
      proxy: json['Proxy'] != null
          ? Proxy.fromJson(json['Proxy'] as Map<String, dynamic>)
          : null,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final proxy = this.proxy;
    final updateToken = this.updateToken;
    return {
      if (proxy != null) 'Proxy': proxy,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class CreateProxyConfigurationResponse {
  /// The properties that define the proxy configuration.
  final ProxyConfiguration? proxyConfiguration;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy configuration. The token marks the state
  /// of the proxy configuration resource at the time of the request.
  ///
  /// To make changes to the proxy configuration, you provide the token in your
  /// request. Network Firewall uses the token to ensure that the proxy
  /// configuration hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the proxy configuration again to get a current copy of it
  /// with a current token. Reapply your changes as needed, then try the operation
  /// again using the new token.
  final String? updateToken;

  CreateProxyConfigurationResponse({
    this.proxyConfiguration,
    this.updateToken,
  });

  factory CreateProxyConfigurationResponse.fromJson(Map<String, dynamic> json) {
    return CreateProxyConfigurationResponse(
      proxyConfiguration: json['ProxyConfiguration'] != null
          ? ProxyConfiguration.fromJson(
              json['ProxyConfiguration'] as Map<String, dynamic>)
          : null,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final proxyConfiguration = this.proxyConfiguration;
    final updateToken = this.updateToken;
    return {
      if (proxyConfiguration != null) 'ProxyConfiguration': proxyConfiguration,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class CreateProxyRuleGroupResponse {
  /// The properties that define the proxy rule group.
  final ProxyRuleGroup? proxyRuleGroup;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy rule group. The token marks the state of
  /// the proxy rule group resource at the time of the request.
  ///
  /// To make changes to the proxy rule group, you provide the token in your
  /// request. Network Firewall uses the token to ensure that the proxy rule group
  /// hasn't changed since you last retrieved it. If it has changed, the operation
  /// fails with an <code>InvalidTokenException</code>. If this happens, retrieve
  /// the proxy rule group again to get a current copy of it with a current token.
  /// Reapply your changes as needed, then try the operation again using the new
  /// token.
  final String? updateToken;

  CreateProxyRuleGroupResponse({
    this.proxyRuleGroup,
    this.updateToken,
  });

  factory CreateProxyRuleGroupResponse.fromJson(Map<String, dynamic> json) {
    return CreateProxyRuleGroupResponse(
      proxyRuleGroup: json['ProxyRuleGroup'] != null
          ? ProxyRuleGroup.fromJson(
              json['ProxyRuleGroup'] as Map<String, dynamic>)
          : null,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final proxyRuleGroup = this.proxyRuleGroup;
    final updateToken = this.updateToken;
    return {
      if (proxyRuleGroup != null) 'ProxyRuleGroup': proxyRuleGroup,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class CreateProxyRulesResponse {
  /// The properties that define the proxy rule group with the newly created proxy
  /// rule(s).
  final ProxyRuleGroup? proxyRuleGroup;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy rule. The token marks the state of the
  /// proxy rule resource at the time of the request.
  ///
  /// To make changes to the proxy rule, you provide the token in your request.
  /// Network Firewall uses the token to ensure that the proxy rule hasn't changed
  /// since you last retrieved it. If it has changed, the operation fails with an
  /// <code>InvalidTokenException</code>. If this happens, retrieve the proxy rule
  /// again to get a current copy of it with a current token. Reapply your changes
  /// as needed, then try the operation again using the new token.
  final String? updateToken;

  CreateProxyRulesResponse({
    this.proxyRuleGroup,
    this.updateToken,
  });

  factory CreateProxyRulesResponse.fromJson(Map<String, dynamic> json) {
    return CreateProxyRulesResponse(
      proxyRuleGroup: json['ProxyRuleGroup'] != null
          ? ProxyRuleGroup.fromJson(
              json['ProxyRuleGroup'] as Map<String, dynamic>)
          : null,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final proxyRuleGroup = this.proxyRuleGroup;
    final updateToken = this.updateToken;
    return {
      if (proxyRuleGroup != null) 'ProxyRuleGroup': proxyRuleGroup,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class CreateRuleGroupResponse {
  /// The high-level properties of a rule group. This, along with the
  /// <a>RuleGroup</a>, define the rule group. You can retrieve all objects for a
  /// rule group by calling <a>DescribeRuleGroup</a>.
  final RuleGroupResponse ruleGroupResponse;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the rule group. The token marks the state of the
  /// rule group resource at the time of the request.
  ///
  /// To make changes to the rule group, you provide the token in your request.
  /// Network Firewall uses the token to ensure that the rule group hasn't changed
  /// since you last retrieved it. If it has changed, the operation fails with an
  /// <code>InvalidTokenException</code>. If this happens, retrieve the rule group
  /// again to get a current copy of it with a current token. Reapply your changes
  /// as needed, then try the operation again using the new token.
  final String updateToken;

  CreateRuleGroupResponse({
    required this.ruleGroupResponse,
    required this.updateToken,
  });

  factory CreateRuleGroupResponse.fromJson(Map<String, dynamic> json) {
    return CreateRuleGroupResponse(
      ruleGroupResponse: RuleGroupResponse.fromJson(
          (json['RuleGroupResponse'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      updateToken: (json['UpdateToken'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final ruleGroupResponse = this.ruleGroupResponse;
    final updateToken = this.updateToken;
    return {
      'RuleGroupResponse': ruleGroupResponse,
      'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class CreateTLSInspectionConfigurationResponse {
  /// The high-level properties of a TLS inspection configuration. This, along
  /// with the <a>TLSInspectionConfiguration</a>, define the TLS inspection
  /// configuration. You can retrieve all objects for a TLS inspection
  /// configuration by calling <a>DescribeTLSInspectionConfiguration</a>.
  final TLSInspectionConfigurationResponse tLSInspectionConfigurationResponse;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the TLS inspection configuration. The token marks
  /// the state of the TLS inspection configuration resource at the time of the
  /// request.
  ///
  /// To make changes to the TLS inspection configuration, you provide the token
  /// in your request. Network Firewall uses the token to ensure that the TLS
  /// inspection configuration hasn't changed since you last retrieved it. If it
  /// has changed, the operation fails with an <code>InvalidTokenException</code>.
  /// If this happens, retrieve the TLS inspection configuration again to get a
  /// current copy of it with a current token. Reapply your changes as needed,
  /// then try the operation again using the new token.
  final String updateToken;

  CreateTLSInspectionConfigurationResponse({
    required this.tLSInspectionConfigurationResponse,
    required this.updateToken,
  });

  factory CreateTLSInspectionConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return CreateTLSInspectionConfigurationResponse(
      tLSInspectionConfigurationResponse:
          TLSInspectionConfigurationResponse.fromJson(
              (json['TLSInspectionConfigurationResponse']
                      as Map<String, dynamic>?) ??
                  const <String, dynamic>{}),
      updateToken: (json['UpdateToken'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final tLSInspectionConfigurationResponse =
        this.tLSInspectionConfigurationResponse;
    final updateToken = this.updateToken;
    return {
      'TLSInspectionConfigurationResponse': tLSInspectionConfigurationResponse,
      'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class CreateVpcEndpointAssociationResponse {
  /// The configuration settings for the VPC endpoint association. These settings
  /// include the firewall and the VPC and subnet to use for the firewall
  /// endpoint.
  final VpcEndpointAssociation? vpcEndpointAssociation;

  /// Detailed information about the current status of a
  /// <a>VpcEndpointAssociation</a>. You can retrieve this by calling
  /// <a>DescribeVpcEndpointAssociation</a> and providing the VPC endpoint
  /// association ARN.
  final VpcEndpointAssociationStatus? vpcEndpointAssociationStatus;

  CreateVpcEndpointAssociationResponse({
    this.vpcEndpointAssociation,
    this.vpcEndpointAssociationStatus,
  });

  factory CreateVpcEndpointAssociationResponse.fromJson(
      Map<String, dynamic> json) {
    return CreateVpcEndpointAssociationResponse(
      vpcEndpointAssociation: json['VpcEndpointAssociation'] != null
          ? VpcEndpointAssociation.fromJson(
              json['VpcEndpointAssociation'] as Map<String, dynamic>)
          : null,
      vpcEndpointAssociationStatus: json['VpcEndpointAssociationStatus'] != null
          ? VpcEndpointAssociationStatus.fromJson(
              json['VpcEndpointAssociationStatus'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final vpcEndpointAssociation = this.vpcEndpointAssociation;
    final vpcEndpointAssociationStatus = this.vpcEndpointAssociationStatus;
    return {
      if (vpcEndpointAssociation != null)
        'VpcEndpointAssociation': vpcEndpointAssociation,
      if (vpcEndpointAssociationStatus != null)
        'VpcEndpointAssociationStatus': vpcEndpointAssociationStatus,
    };
  }
}

/// @nodoc
class DeleteContainerAssociationResponse {
  /// The Amazon Resource Name (ARN) of the container association.
  final String? containerAssociationArn;

  /// The descriptive name of the container association.
  final String? containerAssociationName;

  /// The current status of the container association. After deletion is
  /// initiated, the status is <code>DELETING</code>.
  final ContainerAssociationStatus? status;

  DeleteContainerAssociationResponse({
    this.containerAssociationArn,
    this.containerAssociationName,
    this.status,
  });

  factory DeleteContainerAssociationResponse.fromJson(
      Map<String, dynamic> json) {
    return DeleteContainerAssociationResponse(
      containerAssociationArn: json['ContainerAssociationArn'] as String?,
      containerAssociationName: json['ContainerAssociationName'] as String?,
      status: (json['Status'] as String?)
          ?.let(ContainerAssociationStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final containerAssociationArn = this.containerAssociationArn;
    final containerAssociationName = this.containerAssociationName;
    final status = this.status;
    return {
      if (containerAssociationArn != null)
        'ContainerAssociationArn': containerAssociationArn,
      if (containerAssociationName != null)
        'ContainerAssociationName': containerAssociationName,
      if (status != null) 'Status': status.value,
    };
  }
}

/// @nodoc
class DeleteFirewallResponse {
  final Firewall? firewall;
  final FirewallStatus? firewallStatus;

  DeleteFirewallResponse({
    this.firewall,
    this.firewallStatus,
  });

  factory DeleteFirewallResponse.fromJson(Map<String, dynamic> json) {
    return DeleteFirewallResponse(
      firewall: json['Firewall'] != null
          ? Firewall.fromJson(json['Firewall'] as Map<String, dynamic>)
          : null,
      firewallStatus: json['FirewallStatus'] != null
          ? FirewallStatus.fromJson(
              json['FirewallStatus'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final firewall = this.firewall;
    final firewallStatus = this.firewallStatus;
    return {
      if (firewall != null) 'Firewall': firewall,
      if (firewallStatus != null) 'FirewallStatus': firewallStatus,
    };
  }
}

/// @nodoc
class DeleteFirewallPolicyResponse {
  /// The object containing the definition of the <a>FirewallPolicyResponse</a>
  /// that you asked to delete.
  final FirewallPolicyResponse firewallPolicyResponse;

  DeleteFirewallPolicyResponse({
    required this.firewallPolicyResponse,
  });

  factory DeleteFirewallPolicyResponse.fromJson(Map<String, dynamic> json) {
    return DeleteFirewallPolicyResponse(
      firewallPolicyResponse: FirewallPolicyResponse.fromJson(
          (json['FirewallPolicyResponse'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final firewallPolicyResponse = this.firewallPolicyResponse;
    return {
      'FirewallPolicyResponse': firewallPolicyResponse,
    };
  }
}

/// @nodoc
class DeleteNetworkFirewallTransitGatewayAttachmentResponse {
  /// The ID of the transit gateway attachment that was deleted.
  final String transitGatewayAttachmentId;

  /// The current status of the transit gateway attachment deletion process.
  ///
  /// Valid values are:
  ///
  /// <ul>
  /// <li>
  /// <code>CREATING</code> - The attachment is being created
  /// </li>
  /// <li>
  /// <code>DELETING</code> - The attachment is being deleted
  /// </li>
  /// <li>
  /// <code>DELETED</code> - The attachment has been deleted
  /// </li>
  /// <li>
  /// <code>FAILED</code> - The attachment creation has failed and cannot be
  /// recovered
  /// </li>
  /// <li>
  /// <code>ERROR</code> - The attachment is in an error state that might be
  /// recoverable
  /// </li>
  /// <li>
  /// <code>READY</code> - The attachment is active and processing traffic
  /// </li>
  /// <li>
  /// <code>PENDING_ACCEPTANCE</code> - The attachment is waiting to be accepted
  /// </li>
  /// <li>
  /// <code>REJECTING</code> - The attachment is in the process of being rejected
  /// </li>
  /// <li>
  /// <code>REJECTED</code> - The attachment has been rejected
  /// </li>
  /// </ul>
  final TransitGatewayAttachmentStatus transitGatewayAttachmentStatus;

  DeleteNetworkFirewallTransitGatewayAttachmentResponse({
    required this.transitGatewayAttachmentId,
    required this.transitGatewayAttachmentStatus,
  });

  factory DeleteNetworkFirewallTransitGatewayAttachmentResponse.fromJson(
      Map<String, dynamic> json) {
    return DeleteNetworkFirewallTransitGatewayAttachmentResponse(
      transitGatewayAttachmentId:
          (json['TransitGatewayAttachmentId'] as String?) ?? '',
      transitGatewayAttachmentStatus: TransitGatewayAttachmentStatus.fromString(
          (json['TransitGatewayAttachmentStatus'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final transitGatewayAttachmentId = this.transitGatewayAttachmentId;
    final transitGatewayAttachmentStatus = this.transitGatewayAttachmentStatus;
    return {
      'TransitGatewayAttachmentId': transitGatewayAttachmentId,
      'TransitGatewayAttachmentStatus': transitGatewayAttachmentStatus.value,
    };
  }
}

/// @nodoc
class DeleteProxyResponse {
  /// The NAT Gateway the Proxy was attached to.
  final String? natGatewayId;

  /// The Amazon Resource Name (ARN) of a proxy.
  final String? proxyArn;

  /// The descriptive name of the proxy. You can't change the name of a proxy
  /// after you create it.
  final String? proxyName;

  DeleteProxyResponse({
    this.natGatewayId,
    this.proxyArn,
    this.proxyName,
  });

  factory DeleteProxyResponse.fromJson(Map<String, dynamic> json) {
    return DeleteProxyResponse(
      natGatewayId: json['NatGatewayId'] as String?,
      proxyArn: json['ProxyArn'] as String?,
      proxyName: json['ProxyName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final natGatewayId = this.natGatewayId;
    final proxyArn = this.proxyArn;
    final proxyName = this.proxyName;
    return {
      if (natGatewayId != null) 'NatGatewayId': natGatewayId,
      if (proxyArn != null) 'ProxyArn': proxyArn,
      if (proxyName != null) 'ProxyName': proxyName,
    };
  }
}

/// @nodoc
class DeleteProxyConfigurationResponse {
  /// The Amazon Resource Name (ARN) of a proxy configuration.
  final String? proxyConfigurationArn;

  /// The descriptive name of the proxy configuration. You can't change the name
  /// of a proxy configuration after you create it.
  final String? proxyConfigurationName;

  DeleteProxyConfigurationResponse({
    this.proxyConfigurationArn,
    this.proxyConfigurationName,
  });

  factory DeleteProxyConfigurationResponse.fromJson(Map<String, dynamic> json) {
    return DeleteProxyConfigurationResponse(
      proxyConfigurationArn: json['ProxyConfigurationArn'] as String?,
      proxyConfigurationName: json['ProxyConfigurationName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final proxyConfigurationArn = this.proxyConfigurationArn;
    final proxyConfigurationName = this.proxyConfigurationName;
    return {
      if (proxyConfigurationArn != null)
        'ProxyConfigurationArn': proxyConfigurationArn,
      if (proxyConfigurationName != null)
        'ProxyConfigurationName': proxyConfigurationName,
    };
  }
}

/// @nodoc
class DeleteProxyRuleGroupResponse {
  /// The Amazon Resource Name (ARN) of a proxy rule group.
  final String? proxyRuleGroupArn;

  /// The descriptive name of the proxy rule group. You can't change the name of a
  /// proxy rule group after you create it.
  final String? proxyRuleGroupName;

  DeleteProxyRuleGroupResponse({
    this.proxyRuleGroupArn,
    this.proxyRuleGroupName,
  });

  factory DeleteProxyRuleGroupResponse.fromJson(Map<String, dynamic> json) {
    return DeleteProxyRuleGroupResponse(
      proxyRuleGroupArn: json['ProxyRuleGroupArn'] as String?,
      proxyRuleGroupName: json['ProxyRuleGroupName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final proxyRuleGroupArn = this.proxyRuleGroupArn;
    final proxyRuleGroupName = this.proxyRuleGroupName;
    return {
      if (proxyRuleGroupArn != null) 'ProxyRuleGroupArn': proxyRuleGroupArn,
      if (proxyRuleGroupName != null) 'ProxyRuleGroupName': proxyRuleGroupName,
    };
  }
}

/// @nodoc
class DeleteProxyRulesResponse {
  /// The properties that define the proxy rule group with the newly created proxy
  /// rule(s).
  final ProxyRuleGroup? proxyRuleGroup;

  DeleteProxyRulesResponse({
    this.proxyRuleGroup,
  });

  factory DeleteProxyRulesResponse.fromJson(Map<String, dynamic> json) {
    return DeleteProxyRulesResponse(
      proxyRuleGroup: json['ProxyRuleGroup'] != null
          ? ProxyRuleGroup.fromJson(
              json['ProxyRuleGroup'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final proxyRuleGroup = this.proxyRuleGroup;
    return {
      if (proxyRuleGroup != null) 'ProxyRuleGroup': proxyRuleGroup,
    };
  }
}

/// @nodoc
class DeleteResourcePolicyResponse {
  DeleteResourcePolicyResponse();

  factory DeleteResourcePolicyResponse.fromJson(Map<String, dynamic> _) {
    return DeleteResourcePolicyResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteRuleGroupResponse {
  /// The high-level properties of a rule group. This, along with the
  /// <a>RuleGroup</a>, define the rule group. You can retrieve all objects for a
  /// rule group by calling <a>DescribeRuleGroup</a>.
  final RuleGroupResponse ruleGroupResponse;

  DeleteRuleGroupResponse({
    required this.ruleGroupResponse,
  });

  factory DeleteRuleGroupResponse.fromJson(Map<String, dynamic> json) {
    return DeleteRuleGroupResponse(
      ruleGroupResponse: RuleGroupResponse.fromJson(
          (json['RuleGroupResponse'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final ruleGroupResponse = this.ruleGroupResponse;
    return {
      'RuleGroupResponse': ruleGroupResponse,
    };
  }
}

/// @nodoc
class DeleteTLSInspectionConfigurationResponse {
  /// The high-level properties of a TLS inspection configuration. This, along
  /// with the <a>TLSInspectionConfiguration</a>, define the TLS inspection
  /// configuration. You can retrieve all objects for a TLS inspection
  /// configuration by calling <a>DescribeTLSInspectionConfiguration</a>.
  final TLSInspectionConfigurationResponse tLSInspectionConfigurationResponse;

  DeleteTLSInspectionConfigurationResponse({
    required this.tLSInspectionConfigurationResponse,
  });

  factory DeleteTLSInspectionConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return DeleteTLSInspectionConfigurationResponse(
      tLSInspectionConfigurationResponse:
          TLSInspectionConfigurationResponse.fromJson(
              (json['TLSInspectionConfigurationResponse']
                      as Map<String, dynamic>?) ??
                  const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final tLSInspectionConfigurationResponse =
        this.tLSInspectionConfigurationResponse;
    return {
      'TLSInspectionConfigurationResponse': tLSInspectionConfigurationResponse,
    };
  }
}

/// @nodoc
class DeleteVpcEndpointAssociationResponse {
  /// The configuration settings for the VPC endpoint association. These settings
  /// include the firewall and the VPC and subnet to use for the firewall
  /// endpoint.
  final VpcEndpointAssociation? vpcEndpointAssociation;

  /// Detailed information about the current status of a
  /// <a>VpcEndpointAssociation</a>. You can retrieve this by calling
  /// <a>DescribeVpcEndpointAssociation</a> and providing the VPC endpoint
  /// association ARN.
  final VpcEndpointAssociationStatus? vpcEndpointAssociationStatus;

  DeleteVpcEndpointAssociationResponse({
    this.vpcEndpointAssociation,
    this.vpcEndpointAssociationStatus,
  });

  factory DeleteVpcEndpointAssociationResponse.fromJson(
      Map<String, dynamic> json) {
    return DeleteVpcEndpointAssociationResponse(
      vpcEndpointAssociation: json['VpcEndpointAssociation'] != null
          ? VpcEndpointAssociation.fromJson(
              json['VpcEndpointAssociation'] as Map<String, dynamic>)
          : null,
      vpcEndpointAssociationStatus: json['VpcEndpointAssociationStatus'] != null
          ? VpcEndpointAssociationStatus.fromJson(
              json['VpcEndpointAssociationStatus'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final vpcEndpointAssociation = this.vpcEndpointAssociation;
    final vpcEndpointAssociationStatus = this.vpcEndpointAssociationStatus;
    return {
      if (vpcEndpointAssociation != null)
        'VpcEndpointAssociation': vpcEndpointAssociation,
      if (vpcEndpointAssociationStatus != null)
        'VpcEndpointAssociationStatus': vpcEndpointAssociationStatus,
    };
  }
}

/// @nodoc
class DescribeContainerAssociationResponse {
  /// The Amazon Resource Name (ARN) of the container association.
  final String? containerAssociationArn;

  /// The descriptive name of the container association.
  final String? containerAssociationName;

  /// The monitoring configurations for the container association.
  final List<ContainerMonitoringConfiguration>?
      containerMonitoringConfigurations;

  /// A description of the container association.
  final String? description;

  /// The most recent time that Network Firewall updated the container
  /// association.
  final DateTime? lastUpdatedTime;

  /// The number of CIDR blocks resolved from the monitored containers.
  final int? resolvedCidrCount;

  /// The current status of the container association.
  final ContainerAssociationStatus? status;

  /// The key:value pairs to associate with the resource.
  final List<Tag>? tags;

  /// The container type. Valid values:
  ///
  /// <ul>
  /// <li>
  /// <code>ECS</code> - Amazon Elastic Container Service
  /// </li>
  /// <li>
  /// <code>EKS</code> - Amazon Elastic Kubernetes Service
  /// </li>
  /// </ul>
  final ContainerMonitoringType? type;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the container association. The token marks the
  /// state of the container association resource at the time of the request.
  ///
  /// To make changes to the container association, you provide the token in your
  /// request. Network Firewall uses the token to ensure that the container
  /// association hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the container association again to get a current copy of
  /// it with a current token. Reapply your changes as needed, then try the
  /// operation again using the new token.
  final String? updateToken;

  DescribeContainerAssociationResponse({
    this.containerAssociationArn,
    this.containerAssociationName,
    this.containerMonitoringConfigurations,
    this.description,
    this.lastUpdatedTime,
    this.resolvedCidrCount,
    this.status,
    this.tags,
    this.type,
    this.updateToken,
  });

  factory DescribeContainerAssociationResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeContainerAssociationResponse(
      containerAssociationArn: json['ContainerAssociationArn'] as String?,
      containerAssociationName: json['ContainerAssociationName'] as String?,
      containerMonitoringConfigurations:
          (json['ContainerMonitoringConfigurations'] as List?)
              ?.nonNulls
              .map((e) => ContainerMonitoringConfiguration.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      description: json['Description'] as String?,
      lastUpdatedTime: timeStampFromJson(json['LastUpdatedTime']),
      resolvedCidrCount: json['ResolvedCidrCount'] as int?,
      status: (json['Status'] as String?)
          ?.let(ContainerAssociationStatus.fromString),
      tags: (json['Tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
      type: (json['Type'] as String?)?.let(ContainerMonitoringType.fromString),
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final containerAssociationArn = this.containerAssociationArn;
    final containerAssociationName = this.containerAssociationName;
    final containerMonitoringConfigurations =
        this.containerMonitoringConfigurations;
    final description = this.description;
    final lastUpdatedTime = this.lastUpdatedTime;
    final resolvedCidrCount = this.resolvedCidrCount;
    final status = this.status;
    final tags = this.tags;
    final type = this.type;
    final updateToken = this.updateToken;
    return {
      if (containerAssociationArn != null)
        'ContainerAssociationArn': containerAssociationArn,
      if (containerAssociationName != null)
        'ContainerAssociationName': containerAssociationName,
      if (containerMonitoringConfigurations != null)
        'ContainerMonitoringConfigurations': containerMonitoringConfigurations,
      if (description != null) 'Description': description,
      if (lastUpdatedTime != null)
        'LastUpdatedTime': unixTimestampToJson(lastUpdatedTime),
      if (resolvedCidrCount != null) 'ResolvedCidrCount': resolvedCidrCount,
      if (status != null) 'Status': status.value,
      if (tags != null) 'Tags': tags,
      if (type != null) 'Type': type.value,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class DescribeFirewallResponse {
  /// The configuration settings for the firewall. These settings include the
  /// firewall policy and the subnets in your VPC to use for the firewall
  /// endpoints.
  final Firewall? firewall;

  /// Detailed information about the current status of a <a>Firewall</a>. You can
  /// retrieve this for a firewall by calling <a>DescribeFirewall</a> and
  /// providing the firewall name and ARN.
  ///
  /// The firewall status indicates a combined status. It indicates whether all
  /// subnets are up-to-date with the latest firewall configurations, which is
  /// based on the sync states config values, and also whether all subnets have
  /// their endpoints fully enabled, based on their sync states attachment values.
  final FirewallStatus? firewallStatus;

  /// An optional token that you can use for optimistic locking. Network Firewall
  /// returns a token to your requests that access the firewall. The token marks
  /// the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the firewall
  /// hasn't changed since you last retrieved it. If it has changed, the operation
  /// fails with an <code>InvalidTokenException</code>. If this happens, retrieve
  /// the firewall again to get a current copy of it with a new token. Reapply
  /// your changes as needed, then try the operation again using the new token.
  final String? updateToken;

  DescribeFirewallResponse({
    this.firewall,
    this.firewallStatus,
    this.updateToken,
  });

  factory DescribeFirewallResponse.fromJson(Map<String, dynamic> json) {
    return DescribeFirewallResponse(
      firewall: json['Firewall'] != null
          ? Firewall.fromJson(json['Firewall'] as Map<String, dynamic>)
          : null,
      firewallStatus: json['FirewallStatus'] != null
          ? FirewallStatus.fromJson(
              json['FirewallStatus'] as Map<String, dynamic>)
          : null,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final firewall = this.firewall;
    final firewallStatus = this.firewallStatus;
    final updateToken = this.updateToken;
    return {
      if (firewall != null) 'Firewall': firewall,
      if (firewallStatus != null) 'FirewallStatus': firewallStatus,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class DescribeFirewallMetadataResponse {
  /// A description of the firewall.
  final String? description;

  /// The Amazon Resource Name (ARN) of the firewall.
  final String? firewallArn;

  /// The Amazon Resource Name (ARN) of the firewall policy.
  final String? firewallPolicyArn;

  /// The readiness of the configured firewall to handle network traffic across
  /// all of the Availability Zones where you have it configured. This setting is
  /// <code>READY</code> only when the <code>ConfigurationSyncStateSummary</code>
  /// value is <code>IN_SYNC</code> and the <code>Attachment</code>
  /// <code>Status</code> values for all of the configured subnets are
  /// <code>READY</code>.
  final FirewallStatusValue? status;

  /// The Availability Zones that the firewall currently supports. This includes
  /// all Availability Zones for which the firewall has a subnet defined.
  final Map<String, AvailabilityZoneMetadata>? supportedAvailabilityZones;

  /// The unique identifier of the transit gateway attachment associated with this
  /// firewall. This field is only present for transit gateway-attached firewalls.
  final String? transitGatewayAttachmentId;

  DescribeFirewallMetadataResponse({
    this.description,
    this.firewallArn,
    this.firewallPolicyArn,
    this.status,
    this.supportedAvailabilityZones,
    this.transitGatewayAttachmentId,
  });

  factory DescribeFirewallMetadataResponse.fromJson(Map<String, dynamic> json) {
    return DescribeFirewallMetadataResponse(
      description: json['Description'] as String?,
      firewallArn: json['FirewallArn'] as String?,
      firewallPolicyArn: json['FirewallPolicyArn'] as String?,
      status: (json['Status'] as String?)?.let(FirewallStatusValue.fromString),
      supportedAvailabilityZones: (json['SupportedAvailabilityZones']
              as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(
              k, AvailabilityZoneMetadata.fromJson(e as Map<String, dynamic>))),
      transitGatewayAttachmentId: json['TransitGatewayAttachmentId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final description = this.description;
    final firewallArn = this.firewallArn;
    final firewallPolicyArn = this.firewallPolicyArn;
    final status = this.status;
    final supportedAvailabilityZones = this.supportedAvailabilityZones;
    final transitGatewayAttachmentId = this.transitGatewayAttachmentId;
    return {
      if (description != null) 'Description': description,
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (firewallPolicyArn != null) 'FirewallPolicyArn': firewallPolicyArn,
      if (status != null) 'Status': status.value,
      if (supportedAvailabilityZones != null)
        'SupportedAvailabilityZones': supportedAvailabilityZones,
      if (transitGatewayAttachmentId != null)
        'TransitGatewayAttachmentId': transitGatewayAttachmentId,
    };
  }
}

/// @nodoc
class DescribeFirewallPolicyResponse {
  /// The high-level properties of a firewall policy. This, along with the
  /// <a>FirewallPolicy</a>, define the policy. You can retrieve all objects for a
  /// firewall policy by calling <a>DescribeFirewallPolicy</a>.
  final FirewallPolicyResponse firewallPolicyResponse;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the firewall policy. The token marks the state of
  /// the policy resource at the time of the request.
  ///
  /// To make changes to the policy, you provide the token in your request.
  /// Network Firewall uses the token to ensure that the policy hasn't changed
  /// since you last retrieved it. If it has changed, the operation fails with an
  /// <code>InvalidTokenException</code>. If this happens, retrieve the firewall
  /// policy again to get a current copy of it with current token. Reapply your
  /// changes as needed, then try the operation again using the new token.
  final String updateToken;

  /// The policy for the specified firewall policy.
  final FirewallPolicy? firewallPolicy;

  DescribeFirewallPolicyResponse({
    required this.firewallPolicyResponse,
    required this.updateToken,
    this.firewallPolicy,
  });

  factory DescribeFirewallPolicyResponse.fromJson(Map<String, dynamic> json) {
    return DescribeFirewallPolicyResponse(
      firewallPolicyResponse: FirewallPolicyResponse.fromJson(
          (json['FirewallPolicyResponse'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      updateToken: (json['UpdateToken'] as String?) ?? '',
      firewallPolicy: json['FirewallPolicy'] != null
          ? FirewallPolicy.fromJson(
              json['FirewallPolicy'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final firewallPolicyResponse = this.firewallPolicyResponse;
    final updateToken = this.updateToken;
    final firewallPolicy = this.firewallPolicy;
    return {
      'FirewallPolicyResponse': firewallPolicyResponse,
      'UpdateToken': updateToken,
      if (firewallPolicy != null) 'FirewallPolicy': firewallPolicy,
    };
  }
}

/// @nodoc
class DescribeFlowOperationResponse {
  /// The ID of the Availability Zone where the firewall is located. For example,
  /// <code>us-east-2a</code>.
  ///
  /// Defines the scope a flow operation. You can use up to 20 filters to
  /// configure a single flow operation.
  final String? availabilityZone;

  /// The Amazon Resource Name (ARN) of the firewall.
  final String? firewallArn;

  /// Returns key information about a flow operation, such as related statuses,
  /// unique identifiers, and all filters defined in the operation.
  final FlowOperation? flowOperation;

  /// A unique identifier for the flow operation. This ID is returned in the
  /// responses to start and list commands. You provide to describe commands.
  final String? flowOperationId;

  /// Returns the status of the flow operation. This string is returned in the
  /// responses to start, list, and describe commands.
  ///
  /// If the status is <code>COMPLETED_WITH_ERRORS</code>, results may be returned
  /// with any number of <code>Flows</code> missing from the response. If the
  /// status is <code>FAILED</code>, <code>Flows</code> returned will be empty.
  final FlowOperationStatus? flowOperationStatus;

  /// Defines the type of <code>FlowOperation</code>.
  final FlowOperationType? flowOperationType;

  /// A timestamp indicating when the Suricata engine identified flows impacted by
  /// an operation.
  final DateTime? flowRequestTimestamp;

  /// If the asynchronous operation fails, Network Firewall populates this with
  /// the reason for the error or failure. Options include <code>Flow operation
  /// error</code> and <code>Flow timeout</code>.
  final String? statusMessage;

  /// The Amazon Resource Name (ARN) of a VPC endpoint association.
  final String? vpcEndpointAssociationArn;

  /// A unique identifier for the primary endpoint associated with a firewall.
  final String? vpcEndpointId;

  DescribeFlowOperationResponse({
    this.availabilityZone,
    this.firewallArn,
    this.flowOperation,
    this.flowOperationId,
    this.flowOperationStatus,
    this.flowOperationType,
    this.flowRequestTimestamp,
    this.statusMessage,
    this.vpcEndpointAssociationArn,
    this.vpcEndpointId,
  });

  factory DescribeFlowOperationResponse.fromJson(Map<String, dynamic> json) {
    return DescribeFlowOperationResponse(
      availabilityZone: json['AvailabilityZone'] as String?,
      firewallArn: json['FirewallArn'] as String?,
      flowOperation: json['FlowOperation'] != null
          ? FlowOperation.fromJson(
              json['FlowOperation'] as Map<String, dynamic>)
          : null,
      flowOperationId: json['FlowOperationId'] as String?,
      flowOperationStatus: (json['FlowOperationStatus'] as String?)
          ?.let(FlowOperationStatus.fromString),
      flowOperationType: (json['FlowOperationType'] as String?)
          ?.let(FlowOperationType.fromString),
      flowRequestTimestamp: timeStampFromJson(json['FlowRequestTimestamp']),
      statusMessage: json['StatusMessage'] as String?,
      vpcEndpointAssociationArn: json['VpcEndpointAssociationArn'] as String?,
      vpcEndpointId: json['VpcEndpointId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final availabilityZone = this.availabilityZone;
    final firewallArn = this.firewallArn;
    final flowOperation = this.flowOperation;
    final flowOperationId = this.flowOperationId;
    final flowOperationStatus = this.flowOperationStatus;
    final flowOperationType = this.flowOperationType;
    final flowRequestTimestamp = this.flowRequestTimestamp;
    final statusMessage = this.statusMessage;
    final vpcEndpointAssociationArn = this.vpcEndpointAssociationArn;
    final vpcEndpointId = this.vpcEndpointId;
    return {
      if (availabilityZone != null) 'AvailabilityZone': availabilityZone,
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (flowOperation != null) 'FlowOperation': flowOperation,
      if (flowOperationId != null) 'FlowOperationId': flowOperationId,
      if (flowOperationStatus != null)
        'FlowOperationStatus': flowOperationStatus.value,
      if (flowOperationType != null)
        'FlowOperationType': flowOperationType.value,
      if (flowRequestTimestamp != null)
        'FlowRequestTimestamp': unixTimestampToJson(flowRequestTimestamp),
      if (statusMessage != null) 'StatusMessage': statusMessage,
      if (vpcEndpointAssociationArn != null)
        'VpcEndpointAssociationArn': vpcEndpointAssociationArn,
      if (vpcEndpointId != null) 'VpcEndpointId': vpcEndpointId,
    };
  }
}

/// @nodoc
class DescribeLoggingConfigurationResponse {
  /// A boolean that reflects whether or not the firewall monitoring dashboard is
  /// enabled on a firewall.
  ///
  /// Returns <code>TRUE</code> when the firewall monitoring dashboard is enabled
  /// on the firewall. Returns <code>FALSE</code> when the firewall monitoring
  /// dashboard is not enabled on the firewall.
  final bool? enableMonitoringDashboard;

  /// The Amazon Resource Name (ARN) of the firewall.
  final String? firewallArn;
  final LoggingConfiguration? loggingConfiguration;

  DescribeLoggingConfigurationResponse({
    this.enableMonitoringDashboard,
    this.firewallArn,
    this.loggingConfiguration,
  });

  factory DescribeLoggingConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeLoggingConfigurationResponse(
      enableMonitoringDashboard: json['EnableMonitoringDashboard'] as bool?,
      firewallArn: json['FirewallArn'] as String?,
      loggingConfiguration: json['LoggingConfiguration'] != null
          ? LoggingConfiguration.fromJson(
              json['LoggingConfiguration'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final enableMonitoringDashboard = this.enableMonitoringDashboard;
    final firewallArn = this.firewallArn;
    final loggingConfiguration = this.loggingConfiguration;
    return {
      if (enableMonitoringDashboard != null)
        'EnableMonitoringDashboard': enableMonitoringDashboard,
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (loggingConfiguration != null)
        'LoggingConfiguration': loggingConfiguration,
    };
  }
}

/// @nodoc
class DescribeProxyResponse {
  /// Proxy attached to a NAT gateway.
  final DescribeProxyResource? proxy;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy. The token marks the state of the proxy
  /// resource at the time of the request.
  ///
  /// To make changes to the proxy, you provide the token in your request. Network
  /// Firewall uses the token to ensure that the proxy hasn't changed since you
  /// last retrieved it. If it has changed, the operation fails with an
  /// <code>InvalidTokenException</code>. If this happens, retrieve the proxy
  /// again to get a current copy of it with a current token. Reapply your changes
  /// as needed, then try the operation again using the new token.
  final String? updateToken;

  DescribeProxyResponse({
    this.proxy,
    this.updateToken,
  });

  factory DescribeProxyResponse.fromJson(Map<String, dynamic> json) {
    return DescribeProxyResponse(
      proxy: json['Proxy'] != null
          ? DescribeProxyResource.fromJson(
              json['Proxy'] as Map<String, dynamic>)
          : null,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final proxy = this.proxy;
    final updateToken = this.updateToken;
    return {
      if (proxy != null) 'Proxy': proxy,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class DescribeProxyConfigurationResponse {
  /// The configuration for the specified proxy configuration.
  final ProxyConfiguration? proxyConfiguration;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy configuration. The token marks the state
  /// of the proxy configuration resource at the time of the request.
  ///
  /// To make changes to the proxy configuration, you provide the token in your
  /// request. Network Firewall uses the token to ensure that the proxy
  /// configuration hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the proxy configuration again to get a current copy of it
  /// with a current token. Reapply your changes as needed, then try the operation
  /// again using the new token.
  final String? updateToken;

  DescribeProxyConfigurationResponse({
    this.proxyConfiguration,
    this.updateToken,
  });

  factory DescribeProxyConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeProxyConfigurationResponse(
      proxyConfiguration: json['ProxyConfiguration'] != null
          ? ProxyConfiguration.fromJson(
              json['ProxyConfiguration'] as Map<String, dynamic>)
          : null,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final proxyConfiguration = this.proxyConfiguration;
    final updateToken = this.updateToken;
    return {
      if (proxyConfiguration != null) 'ProxyConfiguration': proxyConfiguration,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class DescribeProxyRuleResponse {
  /// The configuration for the specified proxy rule.
  final ProxyRule? proxyRule;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy rule. The token marks the state of the
  /// proxy rule resource at the time of the request.
  ///
  /// To make changes to the proxy rule, you provide the token in your request.
  /// Network Firewall uses the token to ensure that the proxy rule hasn't changed
  /// since you last retrieved it. If it has changed, the operation fails with an
  /// <code>InvalidTokenException</code>. If this happens, retrieve the proxy rule
  /// again to get a current copy of it with a current token. Reapply your changes
  /// as needed, then try the operation again using the new token.
  final String? updateToken;

  DescribeProxyRuleResponse({
    this.proxyRule,
    this.updateToken,
  });

  factory DescribeProxyRuleResponse.fromJson(Map<String, dynamic> json) {
    return DescribeProxyRuleResponse(
      proxyRule: json['ProxyRule'] != null
          ? ProxyRule.fromJson(json['ProxyRule'] as Map<String, dynamic>)
          : null,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final proxyRule = this.proxyRule;
    final updateToken = this.updateToken;
    return {
      if (proxyRule != null) 'ProxyRule': proxyRule,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class DescribeProxyRuleGroupResponse {
  /// The configuration for the specified proxy rule group.
  final ProxyRuleGroup? proxyRuleGroup;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy rule group. The token marks the state of
  /// the proxy rule group resource at the time of the request.
  ///
  /// To make changes to the proxy rule group, you provide the token in your
  /// request. Network Firewall uses the token to ensure that the proxy rule group
  /// hasn't changed since you last retrieved it. If it has changed, the operation
  /// fails with an <code>InvalidTokenException</code>. If this happens, retrieve
  /// the proxy rule group again to get a current copy of it with a current token.
  /// Reapply your changes as needed, then try the operation again using the new
  /// token.
  final String? updateToken;

  DescribeProxyRuleGroupResponse({
    this.proxyRuleGroup,
    this.updateToken,
  });

  factory DescribeProxyRuleGroupResponse.fromJson(Map<String, dynamic> json) {
    return DescribeProxyRuleGroupResponse(
      proxyRuleGroup: json['ProxyRuleGroup'] != null
          ? ProxyRuleGroup.fromJson(
              json['ProxyRuleGroup'] as Map<String, dynamic>)
          : null,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final proxyRuleGroup = this.proxyRuleGroup;
    final updateToken = this.updateToken;
    return {
      if (proxyRuleGroup != null) 'ProxyRuleGroup': proxyRuleGroup,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class DescribeResourcePolicyResponse {
  /// The IAM policy for the resource.
  final String? policy;

  DescribeResourcePolicyResponse({
    this.policy,
  });

  factory DescribeResourcePolicyResponse.fromJson(Map<String, dynamic> json) {
    return DescribeResourcePolicyResponse(
      policy: json['Policy'] as String?,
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
class DescribeRuleGroupResponse {
  /// The high-level properties of a rule group. This, along with the
  /// <a>RuleGroup</a>, define the rule group. You can retrieve all objects for a
  /// rule group by calling <a>DescribeRuleGroup</a>.
  final RuleGroupResponse ruleGroupResponse;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the rule group. The token marks the state of the
  /// rule group resource at the time of the request.
  ///
  /// To make changes to the rule group, you provide the token in your request.
  /// Network Firewall uses the token to ensure that the rule group hasn't changed
  /// since you last retrieved it. If it has changed, the operation fails with an
  /// <code>InvalidTokenException</code>. If this happens, retrieve the rule group
  /// again to get a current copy of it with a current token. Reapply your changes
  /// as needed, then try the operation again using the new token.
  final String updateToken;

  /// The object that defines the rules in a rule group. This, along with
  /// <a>RuleGroupResponse</a>, define the rule group. You can retrieve all
  /// objects for a rule group by calling <a>DescribeRuleGroup</a>.
  ///
  /// Network Firewall uses a rule group to inspect and control network traffic.
  /// You define stateless rule groups to inspect individual packets and you
  /// define stateful rule groups to inspect packets in the context of their
  /// traffic flow.
  ///
  /// To use a rule group, you include it by reference in an Network Firewall
  /// firewall policy, then you use the policy in a firewall. You can reference a
  /// rule group from more than one firewall policy, and you can use a firewall
  /// policy in more than one firewall.
  final RuleGroup? ruleGroup;

  DescribeRuleGroupResponse({
    required this.ruleGroupResponse,
    required this.updateToken,
    this.ruleGroup,
  });

  factory DescribeRuleGroupResponse.fromJson(Map<String, dynamic> json) {
    return DescribeRuleGroupResponse(
      ruleGroupResponse: RuleGroupResponse.fromJson(
          (json['RuleGroupResponse'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      updateToken: (json['UpdateToken'] as String?) ?? '',
      ruleGroup: json['RuleGroup'] != null
          ? RuleGroup.fromJson(json['RuleGroup'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final ruleGroupResponse = this.ruleGroupResponse;
    final updateToken = this.updateToken;
    final ruleGroup = this.ruleGroup;
    return {
      'RuleGroupResponse': ruleGroupResponse,
      'UpdateToken': updateToken,
      if (ruleGroup != null) 'RuleGroup': ruleGroup,
    };
  }
}

/// @nodoc
class DescribeRuleGroupMetadataResponse {
  /// The descriptive name of the rule group. You can't change the name of a rule
  /// group after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  final String ruleGroupArn;

  /// The descriptive name of the rule group. You can't change the name of a rule
  /// group after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  final String ruleGroupName;

  /// The maximum operating resources that this rule group can use. Rule group
  /// capacity is fixed at creation. When you update a rule group, you are limited
  /// to this capacity. When you reference a rule group from a firewall policy,
  /// Network Firewall reserves this capacity for the rule group.
  ///
  /// You can retrieve the capacity that would be required for a rule group before
  /// you create the rule group by calling <a>CreateRuleGroup</a> with
  /// <code>DryRun</code> set to <code>TRUE</code>.
  final int? capacity;

  /// Returns the metadata objects for the specified rule group.
  final String? description;

  /// A timestamp indicating when the rule group was last modified.
  final DateTime? lastModifiedTime;

  /// The display name of the product listing for this rule group.
  final String? listingName;

  /// The unique identifier for the product listing associated with this rule
  /// group.
  final String? productId;
  final StatefulRuleOptions? statefulRuleOptions;

  /// Indicates whether the rule group is stateless or stateful. If the rule group
  /// is stateless, it contains stateless rules. If it is stateful, it contains
  /// stateful rules.
  /// <note>
  /// This setting is required for requests that do not include the
  /// <code>RuleGroupARN</code>.
  /// </note>
  final RuleGroupType? type;

  /// The name of the Amazon Web Services Marketplace vendor that provides this
  /// rule group.
  final String? vendorName;

  DescribeRuleGroupMetadataResponse({
    required this.ruleGroupArn,
    required this.ruleGroupName,
    this.capacity,
    this.description,
    this.lastModifiedTime,
    this.listingName,
    this.productId,
    this.statefulRuleOptions,
    this.type,
    this.vendorName,
  });

  factory DescribeRuleGroupMetadataResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeRuleGroupMetadataResponse(
      ruleGroupArn: (json['RuleGroupArn'] as String?) ?? '',
      ruleGroupName: (json['RuleGroupName'] as String?) ?? '',
      capacity: json['Capacity'] as int?,
      description: json['Description'] as String?,
      lastModifiedTime: timeStampFromJson(json['LastModifiedTime']),
      listingName: json['ListingName'] as String?,
      productId: json['ProductId'] as String?,
      statefulRuleOptions: json['StatefulRuleOptions'] != null
          ? StatefulRuleOptions.fromJson(
              json['StatefulRuleOptions'] as Map<String, dynamic>)
          : null,
      type: (json['Type'] as String?)?.let(RuleGroupType.fromString),
      vendorName: json['VendorName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final ruleGroupArn = this.ruleGroupArn;
    final ruleGroupName = this.ruleGroupName;
    final capacity = this.capacity;
    final description = this.description;
    final lastModifiedTime = this.lastModifiedTime;
    final listingName = this.listingName;
    final productId = this.productId;
    final statefulRuleOptions = this.statefulRuleOptions;
    final type = this.type;
    final vendorName = this.vendorName;
    return {
      'RuleGroupArn': ruleGroupArn,
      'RuleGroupName': ruleGroupName,
      if (capacity != null) 'Capacity': capacity,
      if (description != null) 'Description': description,
      if (lastModifiedTime != null)
        'LastModifiedTime': unixTimestampToJson(lastModifiedTime),
      if (listingName != null) 'ListingName': listingName,
      if (productId != null) 'ProductId': productId,
      if (statefulRuleOptions != null)
        'StatefulRuleOptions': statefulRuleOptions,
      if (type != null) 'Type': type.value,
      if (vendorName != null) 'VendorName': vendorName,
    };
  }
}

/// @nodoc
class DescribeRuleGroupSummaryResponse {
  /// The descriptive name of the rule group. You can't change the name of a rule
  /// group after you create it.
  final String ruleGroupName;

  /// A description of the rule group.
  final String? description;

  /// A complex type that contains rule information based on the rule group's
  /// configured summary settings. The content varies depending on the fields that
  /// you specified to extract in your SummaryConfiguration. When you haven't
  /// configured any summary settings, this returns an empty array. The response
  /// might include:
  ///
  /// <ul>
  /// <li>
  /// Rule identifiers
  /// </li>
  /// <li>
  /// Rule descriptions
  /// </li>
  /// <li>
  /// Any metadata fields that you specified in your SummaryConfiguration
  /// </li>
  /// </ul>
  final Summary? summary;

  DescribeRuleGroupSummaryResponse({
    required this.ruleGroupName,
    this.description,
    this.summary,
  });

  factory DescribeRuleGroupSummaryResponse.fromJson(Map<String, dynamic> json) {
    return DescribeRuleGroupSummaryResponse(
      ruleGroupName: (json['RuleGroupName'] as String?) ?? '',
      description: json['Description'] as String?,
      summary: json['Summary'] != null
          ? Summary.fromJson(json['Summary'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final ruleGroupName = this.ruleGroupName;
    final description = this.description;
    final summary = this.summary;
    return {
      'RuleGroupName': ruleGroupName,
      if (description != null) 'Description': description,
      if (summary != null) 'Summary': summary,
    };
  }
}

/// @nodoc
class DescribeTLSInspectionConfigurationResponse {
  /// The high-level properties of a TLS inspection configuration. This, along
  /// with the <a>TLSInspectionConfiguration</a>, define the TLS inspection
  /// configuration. You can retrieve all objects for a TLS inspection
  /// configuration by calling <a>DescribeTLSInspectionConfiguration</a>.
  final TLSInspectionConfigurationResponse tLSInspectionConfigurationResponse;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the TLS inspection configuration. The token marks
  /// the state of the TLS inspection configuration resource at the time of the
  /// request.
  ///
  /// To make changes to the TLS inspection configuration, you provide the token
  /// in your request. Network Firewall uses the token to ensure that the TLS
  /// inspection configuration hasn't changed since you last retrieved it. If it
  /// has changed, the operation fails with an <code>InvalidTokenException</code>.
  /// If this happens, retrieve the TLS inspection configuration again to get a
  /// current copy of it with a current token. Reapply your changes as needed,
  /// then try the operation again using the new token.
  final String updateToken;

  /// The object that defines a TLS inspection configuration. This, along with
  /// <a>TLSInspectionConfigurationResponse</a>, define the TLS inspection
  /// configuration. You can retrieve all objects for a TLS inspection
  /// configuration by calling <a>DescribeTLSInspectionConfiguration</a>.
  ///
  /// Network Firewall uses a TLS inspection configuration to decrypt traffic.
  /// Network Firewall re-encrypts the traffic before sending it to its
  /// destination.
  ///
  /// To use a TLS inspection configuration, you add it to a new Network Firewall
  /// firewall policy, then you apply the firewall policy to a firewall. Network
  /// Firewall acts as a proxy service to decrypt and inspect the traffic
  /// traveling through your firewalls. You can reference a TLS inspection
  /// configuration from more than one firewall policy, and you can use a firewall
  /// policy in more than one firewall. For more information about using TLS
  /// inspection configurations, see <a
  /// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/tls-inspection.html">Inspecting
  /// SSL/TLS traffic with TLS inspection configurations</a> in the <i>Network
  /// Firewall Developer Guide</i>.
  final TLSInspectionConfiguration? tLSInspectionConfiguration;

  DescribeTLSInspectionConfigurationResponse({
    required this.tLSInspectionConfigurationResponse,
    required this.updateToken,
    this.tLSInspectionConfiguration,
  });

  factory DescribeTLSInspectionConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeTLSInspectionConfigurationResponse(
      tLSInspectionConfigurationResponse:
          TLSInspectionConfigurationResponse.fromJson(
              (json['TLSInspectionConfigurationResponse']
                      as Map<String, dynamic>?) ??
                  const <String, dynamic>{}),
      updateToken: (json['UpdateToken'] as String?) ?? '',
      tLSInspectionConfiguration: json['TLSInspectionConfiguration'] != null
          ? TLSInspectionConfiguration.fromJson(
              json['TLSInspectionConfiguration'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final tLSInspectionConfigurationResponse =
        this.tLSInspectionConfigurationResponse;
    final updateToken = this.updateToken;
    final tLSInspectionConfiguration = this.tLSInspectionConfiguration;
    return {
      'TLSInspectionConfigurationResponse': tLSInspectionConfigurationResponse,
      'UpdateToken': updateToken,
      if (tLSInspectionConfiguration != null)
        'TLSInspectionConfiguration': tLSInspectionConfiguration,
    };
  }
}

/// @nodoc
class DescribeVpcEndpointAssociationResponse {
  /// The configuration settings for the VPC endpoint association. These settings
  /// include the firewall and the VPC and subnet to use for the firewall
  /// endpoint.
  final VpcEndpointAssociation? vpcEndpointAssociation;

  /// Detailed information about the current status of a
  /// <a>VpcEndpointAssociation</a>. You can retrieve this by calling
  /// <a>DescribeVpcEndpointAssociation</a> and providing the VPC endpoint
  /// association ARN.
  final VpcEndpointAssociationStatus? vpcEndpointAssociationStatus;

  DescribeVpcEndpointAssociationResponse({
    this.vpcEndpointAssociation,
    this.vpcEndpointAssociationStatus,
  });

  factory DescribeVpcEndpointAssociationResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeVpcEndpointAssociationResponse(
      vpcEndpointAssociation: json['VpcEndpointAssociation'] != null
          ? VpcEndpointAssociation.fromJson(
              json['VpcEndpointAssociation'] as Map<String, dynamic>)
          : null,
      vpcEndpointAssociationStatus: json['VpcEndpointAssociationStatus'] != null
          ? VpcEndpointAssociationStatus.fromJson(
              json['VpcEndpointAssociationStatus'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final vpcEndpointAssociation = this.vpcEndpointAssociation;
    final vpcEndpointAssociationStatus = this.vpcEndpointAssociationStatus;
    return {
      if (vpcEndpointAssociation != null)
        'VpcEndpointAssociation': vpcEndpointAssociation,
      if (vpcEndpointAssociationStatus != null)
        'VpcEndpointAssociationStatus': vpcEndpointAssociationStatus,
    };
  }
}

/// @nodoc
class DetachRuleGroupsFromProxyConfigurationResponse {
  /// The updated proxy configuration resource that reflects the updates from the
  /// request.
  final ProxyConfiguration? proxyConfiguration;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy configuration. The token marks the state
  /// of the proxy configuration resource at the time of the request.
  ///
  /// To make changes to the proxy configuration, you provide the token in your
  /// request. Network Firewall uses the token to ensure that the proxy
  /// configuration hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the proxy configuration again to get a current copy of it
  /// with a current token. Reapply your changes as needed, then try the operation
  /// again using the new token.
  final String? updateToken;

  DetachRuleGroupsFromProxyConfigurationResponse({
    this.proxyConfiguration,
    this.updateToken,
  });

  factory DetachRuleGroupsFromProxyConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return DetachRuleGroupsFromProxyConfigurationResponse(
      proxyConfiguration: json['ProxyConfiguration'] != null
          ? ProxyConfiguration.fromJson(
              json['ProxyConfiguration'] as Map<String, dynamic>)
          : null,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final proxyConfiguration = this.proxyConfiguration;
    final updateToken = this.updateToken;
    return {
      if (proxyConfiguration != null) 'ProxyConfiguration': proxyConfiguration,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class DisassociateAvailabilityZonesResponse {
  /// The remaining Availability Zones where the firewall has endpoints after the
  /// disassociation.
  final List<AvailabilityZoneMapping>? availabilityZoneMappings;

  /// The Amazon Resource Name (ARN) of the firewall.
  final String? firewallArn;

  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  final String? firewallName;

  /// An optional token that you can use for optimistic locking. Network Firewall
  /// returns a token to your requests that access the firewall. The token marks
  /// the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the firewall
  /// hasn't changed since you last retrieved it. If it has changed, the operation
  /// fails with an <code>InvalidTokenException</code>. If this happens, retrieve
  /// the firewall again to get a current copy of it with a new token. Reapply
  /// your changes as needed, then try the operation again using the new token.
  final String? updateToken;

  DisassociateAvailabilityZonesResponse({
    this.availabilityZoneMappings,
    this.firewallArn,
    this.firewallName,
    this.updateToken,
  });

  factory DisassociateAvailabilityZonesResponse.fromJson(
      Map<String, dynamic> json) {
    return DisassociateAvailabilityZonesResponse(
      availabilityZoneMappings: (json['AvailabilityZoneMappings'] as List?)
          ?.nonNulls
          .map((e) =>
              AvailabilityZoneMapping.fromJson(e as Map<String, dynamic>))
          .toList(),
      firewallArn: json['FirewallArn'] as String?,
      firewallName: json['FirewallName'] as String?,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final availabilityZoneMappings = this.availabilityZoneMappings;
    final firewallArn = this.firewallArn;
    final firewallName = this.firewallName;
    final updateToken = this.updateToken;
    return {
      if (availabilityZoneMappings != null)
        'AvailabilityZoneMappings': availabilityZoneMappings,
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (firewallName != null) 'FirewallName': firewallName,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class DisassociateSubnetsResponse {
  /// The Amazon Resource Name (ARN) of the firewall.
  final String? firewallArn;

  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  final String? firewallName;

  /// The IDs of the subnets that are associated with the firewall.
  final List<SubnetMapping>? subnetMappings;

  /// An optional token that you can use for optimistic locking. Network Firewall
  /// returns a token to your requests that access the firewall. The token marks
  /// the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the firewall
  /// hasn't changed since you last retrieved it. If it has changed, the operation
  /// fails with an <code>InvalidTokenException</code>. If this happens, retrieve
  /// the firewall again to get a current copy of it with a new token. Reapply
  /// your changes as needed, then try the operation again using the new token.
  final String? updateToken;

  DisassociateSubnetsResponse({
    this.firewallArn,
    this.firewallName,
    this.subnetMappings,
    this.updateToken,
  });

  factory DisassociateSubnetsResponse.fromJson(Map<String, dynamic> json) {
    return DisassociateSubnetsResponse(
      firewallArn: json['FirewallArn'] as String?,
      firewallName: json['FirewallName'] as String?,
      subnetMappings: (json['SubnetMappings'] as List?)
          ?.nonNulls
          .map((e) => SubnetMapping.fromJson(e as Map<String, dynamic>))
          .toList(),
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final firewallArn = this.firewallArn;
    final firewallName = this.firewallName;
    final subnetMappings = this.subnetMappings;
    final updateToken = this.updateToken;
    return {
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (firewallName != null) 'FirewallName': firewallName,
      if (subnetMappings != null) 'SubnetMappings': subnetMappings,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class GetAnalysisReportResultsResponse {
  /// Retrieves the results of a traffic analysis report.
  final List<AnalysisTypeReportResult>? analysisReportResults;

  /// The type of traffic that will be used to generate a report.
  final EnabledAnalysisType? analysisType;

  /// The date and time, up to the current date, from which to stop retrieving
  /// analysis data, in UTC format (for example,
  /// <code>YYYY-MM-DDTHH:MM:SSZ</code>).
  final DateTime? endTime;

  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds the
  /// maximum you requested, Network Firewall returns a <code>NextToken</code>
  /// value in the response. To retrieve the next batch of objects, use the token
  /// returned from the prior request in your next request.
  final String? nextToken;

  /// The date and time the analysis report was ran.
  final DateTime? reportTime;

  /// The date and time within the last 30 days from which to start retrieving
  /// analysis data, in UTC format (for example,
  /// <code>YYYY-MM-DDTHH:MM:SSZ</code>.
  final DateTime? startTime;

  /// The status of the analysis report you specify. Statuses include
  /// <code>RUNNING</code>, <code>COMPLETED</code>, or <code>FAILED</code>.
  final String? status;

  GetAnalysisReportResultsResponse({
    this.analysisReportResults,
    this.analysisType,
    this.endTime,
    this.nextToken,
    this.reportTime,
    this.startTime,
    this.status,
  });

  factory GetAnalysisReportResultsResponse.fromJson(Map<String, dynamic> json) {
    return GetAnalysisReportResultsResponse(
      analysisReportResults: (json['AnalysisReportResults'] as List?)
          ?.nonNulls
          .map((e) =>
              AnalysisTypeReportResult.fromJson(e as Map<String, dynamic>))
          .toList(),
      analysisType: (json['AnalysisType'] as String?)
          ?.let(EnabledAnalysisType.fromString),
      endTime: timeStampFromJson(json['EndTime']),
      nextToken: json['NextToken'] as String?,
      reportTime: timeStampFromJson(json['ReportTime']),
      startTime: timeStampFromJson(json['StartTime']),
      status: json['Status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final analysisReportResults = this.analysisReportResults;
    final analysisType = this.analysisType;
    final endTime = this.endTime;
    final nextToken = this.nextToken;
    final reportTime = this.reportTime;
    final startTime = this.startTime;
    final status = this.status;
    return {
      if (analysisReportResults != null)
        'AnalysisReportResults': analysisReportResults,
      if (analysisType != null) 'AnalysisType': analysisType.value,
      if (endTime != null) 'EndTime': unixTimestampToJson(endTime),
      if (nextToken != null) 'NextToken': nextToken,
      if (reportTime != null) 'ReportTime': unixTimestampToJson(reportTime),
      if (startTime != null) 'StartTime': unixTimestampToJson(startTime),
      if (status != null) 'Status': status,
    };
  }
}

/// @nodoc
class ListAnalysisReportsResponse {
  /// The <code>id</code> and <code>ReportTime</code> associated with a requested
  /// analysis report. Does not provide the status of the analysis report.
  final List<AnalysisReport>? analysisReports;

  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds the
  /// maximum you requested, Network Firewall returns a <code>NextToken</code>
  /// value in the response. To retrieve the next batch of objects, use the token
  /// returned from the prior request in your next request.
  final String? nextToken;

  ListAnalysisReportsResponse({
    this.analysisReports,
    this.nextToken,
  });

  factory ListAnalysisReportsResponse.fromJson(Map<String, dynamic> json) {
    return ListAnalysisReportsResponse(
      analysisReports: (json['AnalysisReports'] as List?)
          ?.nonNulls
          .map((e) => AnalysisReport.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final analysisReports = this.analysisReports;
    final nextToken = this.nextToken;
    return {
      if (analysisReports != null) 'AnalysisReports': analysisReports,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListContainerAssociationsResponse {
  /// The container association metadata objects for the account and Region.
  final List<ContainerAssociationSummary>? containerAssociations;

  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds the
  /// maximum you requested, Network Firewall returns a <code>NextToken</code>
  /// value in the response. To retrieve the next batch of objects, use the token
  /// returned from the prior request in your next request.
  final String? nextToken;

  ListContainerAssociationsResponse({
    this.containerAssociations,
    this.nextToken,
  });

  factory ListContainerAssociationsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListContainerAssociationsResponse(
      containerAssociations: (json['ContainerAssociations'] as List?)
          ?.nonNulls
          .map((e) =>
              ContainerAssociationSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final containerAssociations = this.containerAssociations;
    final nextToken = this.nextToken;
    return {
      if (containerAssociations != null)
        'ContainerAssociations': containerAssociations,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListFirewallPoliciesResponse {
  /// The metadata for the firewall policies. Depending on your setting for max
  /// results and the number of firewall policies that you have, this might not be
  /// the full list.
  final List<FirewallPolicyMetadata>? firewallPolicies;

  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds the
  /// maximum you requested, Network Firewall returns a <code>NextToken</code>
  /// value in the response. To retrieve the next batch of objects, use the token
  /// returned from the prior request in your next request.
  final String? nextToken;

  ListFirewallPoliciesResponse({
    this.firewallPolicies,
    this.nextToken,
  });

  factory ListFirewallPoliciesResponse.fromJson(Map<String, dynamic> json) {
    return ListFirewallPoliciesResponse(
      firewallPolicies: (json['FirewallPolicies'] as List?)
          ?.nonNulls
          .map(
              (e) => FirewallPolicyMetadata.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final firewallPolicies = this.firewallPolicies;
    final nextToken = this.nextToken;
    return {
      if (firewallPolicies != null) 'FirewallPolicies': firewallPolicies,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListFirewallsResponse {
  /// The firewall metadata objects for the VPCs that you specified. Depending on
  /// your setting for max results and the number of firewalls you have, a single
  /// call might not be the full list.
  final List<FirewallMetadata>? firewalls;

  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds the
  /// maximum you requested, Network Firewall returns a <code>NextToken</code>
  /// value in the response. To retrieve the next batch of objects, use the token
  /// returned from the prior request in your next request.
  final String? nextToken;

  ListFirewallsResponse({
    this.firewalls,
    this.nextToken,
  });

  factory ListFirewallsResponse.fromJson(Map<String, dynamic> json) {
    return ListFirewallsResponse(
      firewalls: (json['Firewalls'] as List?)
          ?.nonNulls
          .map((e) => FirewallMetadata.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final firewalls = this.firewalls;
    final nextToken = this.nextToken;
    return {
      if (firewalls != null) 'Firewalls': firewalls,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListFlowOperationResultsResponse {
  /// The ID of the Availability Zone where the firewall is located. For example,
  /// <code>us-east-2a</code>.
  ///
  /// Defines the scope a flow operation. You can use up to 20 filters to
  /// configure a single flow operation.
  final String? availabilityZone;

  /// The Amazon Resource Name (ARN) of the firewall.
  final String? firewallArn;

  /// A unique identifier for the flow operation. This ID is returned in the
  /// responses to start and list commands. You provide to describe commands.
  final String? flowOperationId;

  /// Returns the status of the flow operation. This string is returned in the
  /// responses to start, list, and describe commands.
  ///
  /// If the status is <code>COMPLETED_WITH_ERRORS</code>, results may be returned
  /// with any number of <code>Flows</code> missing from the response. If the
  /// status is <code>FAILED</code>, <code>Flows</code> returned will be empty.
  final FlowOperationStatus? flowOperationStatus;

  /// A timestamp indicating when the Suricata engine identified flows impacted by
  /// an operation.
  final DateTime? flowRequestTimestamp;

  /// Any number of arrays, where each array is a single flow identified in the
  /// scope of the operation. If multiple flows were in the scope of the
  /// operation, multiple <code>Flows</code> arrays are returned.
  final List<Flow>? flows;

  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds the
  /// maximum you requested, Network Firewall returns a <code>NextToken</code>
  /// value in the response. To retrieve the next batch of objects, use the token
  /// returned from the prior request in your next request.
  final String? nextToken;

  /// If the asynchronous operation fails, Network Firewall populates this with
  /// the reason for the error or failure. Options include <code>Flow operation
  /// error</code> and <code>Flow timeout</code>.
  final String? statusMessage;

  ///
  final String? vpcEndpointAssociationArn;

  ///
  final String? vpcEndpointId;

  ListFlowOperationResultsResponse({
    this.availabilityZone,
    this.firewallArn,
    this.flowOperationId,
    this.flowOperationStatus,
    this.flowRequestTimestamp,
    this.flows,
    this.nextToken,
    this.statusMessage,
    this.vpcEndpointAssociationArn,
    this.vpcEndpointId,
  });

  factory ListFlowOperationResultsResponse.fromJson(Map<String, dynamic> json) {
    return ListFlowOperationResultsResponse(
      availabilityZone: json['AvailabilityZone'] as String?,
      firewallArn: json['FirewallArn'] as String?,
      flowOperationId: json['FlowOperationId'] as String?,
      flowOperationStatus: (json['FlowOperationStatus'] as String?)
          ?.let(FlowOperationStatus.fromString),
      flowRequestTimestamp: timeStampFromJson(json['FlowRequestTimestamp']),
      flows: (json['Flows'] as List?)
          ?.nonNulls
          .map((e) => Flow.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
      statusMessage: json['StatusMessage'] as String?,
      vpcEndpointAssociationArn: json['VpcEndpointAssociationArn'] as String?,
      vpcEndpointId: json['VpcEndpointId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final availabilityZone = this.availabilityZone;
    final firewallArn = this.firewallArn;
    final flowOperationId = this.flowOperationId;
    final flowOperationStatus = this.flowOperationStatus;
    final flowRequestTimestamp = this.flowRequestTimestamp;
    final flows = this.flows;
    final nextToken = this.nextToken;
    final statusMessage = this.statusMessage;
    final vpcEndpointAssociationArn = this.vpcEndpointAssociationArn;
    final vpcEndpointId = this.vpcEndpointId;
    return {
      if (availabilityZone != null) 'AvailabilityZone': availabilityZone,
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (flowOperationId != null) 'FlowOperationId': flowOperationId,
      if (flowOperationStatus != null)
        'FlowOperationStatus': flowOperationStatus.value,
      if (flowRequestTimestamp != null)
        'FlowRequestTimestamp': unixTimestampToJson(flowRequestTimestamp),
      if (flows != null) 'Flows': flows,
      if (nextToken != null) 'NextToken': nextToken,
      if (statusMessage != null) 'StatusMessage': statusMessage,
      if (vpcEndpointAssociationArn != null)
        'VpcEndpointAssociationArn': vpcEndpointAssociationArn,
      if (vpcEndpointId != null) 'VpcEndpointId': vpcEndpointId,
    };
  }
}

/// @nodoc
class ListFlowOperationsResponse {
  /// Flow operations let you manage the flows tracked in the flow table, also
  /// known as the firewall table.
  ///
  /// A flow is network traffic that is monitored by a firewall, either by
  /// stateful or stateless rules. For traffic to be considered part of a flow, it
  /// must share Destination, DestinationPort, Direction, Protocol, Source, and
  /// SourcePort.
  final List<FlowOperationMetadata>? flowOperations;

  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds the
  /// maximum you requested, Network Firewall returns a <code>NextToken</code>
  /// value in the response. To retrieve the next batch of objects, use the token
  /// returned from the prior request in your next request.
  final String? nextToken;

  ListFlowOperationsResponse({
    this.flowOperations,
    this.nextToken,
  });

  factory ListFlowOperationsResponse.fromJson(Map<String, dynamic> json) {
    return ListFlowOperationsResponse(
      flowOperations: (json['FlowOperations'] as List?)
          ?.nonNulls
          .map((e) => FlowOperationMetadata.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final flowOperations = this.flowOperations;
    final nextToken = this.nextToken;
    return {
      if (flowOperations != null) 'FlowOperations': flowOperations,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListProxiesResponse {
  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds the
  /// maximum you requested, Network Firewall returns a <code>NextToken</code>
  /// value in the response. To retrieve the next batch of objects, use the token
  /// returned from the prior request in your next request.
  final String? nextToken;

  /// The metadata for the proxies. Depending on your setting for max results and
  /// the number of proxies that you have, this might not be the full list.
  final List<ProxyMetadata>? proxies;

  ListProxiesResponse({
    this.nextToken,
    this.proxies,
  });

  factory ListProxiesResponse.fromJson(Map<String, dynamic> json) {
    return ListProxiesResponse(
      nextToken: json['NextToken'] as String?,
      proxies: (json['Proxies'] as List?)
          ?.nonNulls
          .map((e) => ProxyMetadata.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final proxies = this.proxies;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (proxies != null) 'Proxies': proxies,
    };
  }
}

/// @nodoc
class ListProxyConfigurationsResponse {
  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds the
  /// maximum you requested, Network Firewall returns a <code>NextToken</code>
  /// value in the response. To retrieve the next batch of objects, use the token
  /// returned from the prior request in your next request.
  final String? nextToken;

  /// The metadata for the proxy configurations. Depending on your setting for max
  /// results and the number of proxy configurations that you have, this might not
  /// be the full list.
  final List<ProxyConfigurationMetadata>? proxyConfigurations;

  ListProxyConfigurationsResponse({
    this.nextToken,
    this.proxyConfigurations,
  });

  factory ListProxyConfigurationsResponse.fromJson(Map<String, dynamic> json) {
    return ListProxyConfigurationsResponse(
      nextToken: json['NextToken'] as String?,
      proxyConfigurations: (json['ProxyConfigurations'] as List?)
          ?.nonNulls
          .map((e) =>
              ProxyConfigurationMetadata.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final proxyConfigurations = this.proxyConfigurations;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (proxyConfigurations != null)
        'ProxyConfigurations': proxyConfigurations,
    };
  }
}

/// @nodoc
class ListProxyRuleGroupsResponse {
  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds the
  /// maximum you requested, Network Firewall returns a <code>NextToken</code>
  /// value in the response. To retrieve the next batch of objects, use the token
  /// returned from the prior request in your next request.
  final String? nextToken;

  /// The metadata for the proxy rule groups. Depending on your setting for max
  /// results and the number of proxy rule groups that you have, this might not be
  /// the full list.
  final List<ProxyRuleGroupMetadata>? proxyRuleGroups;

  ListProxyRuleGroupsResponse({
    this.nextToken,
    this.proxyRuleGroups,
  });

  factory ListProxyRuleGroupsResponse.fromJson(Map<String, dynamic> json) {
    return ListProxyRuleGroupsResponse(
      nextToken: json['NextToken'] as String?,
      proxyRuleGroups: (json['ProxyRuleGroups'] as List?)
          ?.nonNulls
          .map(
              (e) => ProxyRuleGroupMetadata.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final proxyRuleGroups = this.proxyRuleGroups;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (proxyRuleGroups != null) 'ProxyRuleGroups': proxyRuleGroups,
    };
  }
}

/// @nodoc
class ListRuleGroupsResponse {
  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds the
  /// maximum you requested, Network Firewall returns a <code>NextToken</code>
  /// value in the response. To retrieve the next batch of objects, use the token
  /// returned from the prior request in your next request.
  final String? nextToken;

  /// The rule group metadata objects that you've defined. Depending on your
  /// setting for max results and the number of rule groups, this might not be the
  /// full list.
  final List<RuleGroupMetadata>? ruleGroups;

  ListRuleGroupsResponse({
    this.nextToken,
    this.ruleGroups,
  });

  factory ListRuleGroupsResponse.fromJson(Map<String, dynamic> json) {
    return ListRuleGroupsResponse(
      nextToken: json['NextToken'] as String?,
      ruleGroups: (json['RuleGroups'] as List?)
          ?.nonNulls
          .map((e) => RuleGroupMetadata.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final ruleGroups = this.ruleGroups;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (ruleGroups != null) 'RuleGroups': ruleGroups,
    };
  }
}

/// @nodoc
class ListTagsForResourceResponse {
  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds the
  /// maximum you requested, Network Firewall returns a <code>NextToken</code>
  /// value in the response. To retrieve the next batch of objects, use the token
  /// returned from the prior request in your next request.
  final String? nextToken;

  /// The tags that are associated with the resource.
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
class ListTLSInspectionConfigurationsResponse {
  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds the
  /// maximum you requested, Network Firewall returns a <code>NextToken</code>
  /// value in the response. To retrieve the next batch of objects, use the token
  /// returned from the prior request in your next request.
  final String? nextToken;

  /// The TLS inspection configuration metadata objects that you've defined.
  /// Depending on your setting for max results and the number of TLS inspection
  /// configurations, this might not be the full list.
  final List<TLSInspectionConfigurationMetadata>? tLSInspectionConfigurations;

  ListTLSInspectionConfigurationsResponse({
    this.nextToken,
    this.tLSInspectionConfigurations,
  });

  factory ListTLSInspectionConfigurationsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListTLSInspectionConfigurationsResponse(
      nextToken: json['NextToken'] as String?,
      tLSInspectionConfigurations:
          (json['TLSInspectionConfigurations'] as List?)
              ?.nonNulls
              .map((e) => TLSInspectionConfigurationMetadata.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final tLSInspectionConfigurations = this.tLSInspectionConfigurations;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (tLSInspectionConfigurations != null)
        'TLSInspectionConfigurations': tLSInspectionConfigurations,
    };
  }
}

/// @nodoc
class ListVpcEndpointAssociationsResponse {
  /// When you request a list of objects with a <code>MaxResults</code> setting,
  /// if the number of objects that are still available for retrieval exceeds the
  /// maximum you requested, Network Firewall returns a <code>NextToken</code>
  /// value in the response. To retrieve the next batch of objects, use the token
  /// returned from the prior request in your next request.
  final String? nextToken;

  /// The VPC endpoint assocation metadata objects for the firewall that you
  /// specified. If you didn't specify a firewall, this is all VPC endpoint
  /// associations that you have defined.
  ///
  /// Depending on your setting for max results and the number of firewalls you
  /// have, a single call might not be the full list.
  final List<VpcEndpointAssociationMetadata>? vpcEndpointAssociations;

  ListVpcEndpointAssociationsResponse({
    this.nextToken,
    this.vpcEndpointAssociations,
  });

  factory ListVpcEndpointAssociationsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListVpcEndpointAssociationsResponse(
      nextToken: json['NextToken'] as String?,
      vpcEndpointAssociations: (json['VpcEndpointAssociations'] as List?)
          ?.nonNulls
          .map((e) => VpcEndpointAssociationMetadata.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final vpcEndpointAssociations = this.vpcEndpointAssociations;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (vpcEndpointAssociations != null)
        'VpcEndpointAssociations': vpcEndpointAssociations,
    };
  }
}

/// @nodoc
class PutResourcePolicyResponse {
  PutResourcePolicyResponse();

  factory PutResourcePolicyResponse.fromJson(Map<String, dynamic> _) {
    return PutResourcePolicyResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class RejectNetworkFirewallTransitGatewayAttachmentResponse {
  /// The unique identifier of the transit gateway attachment that was rejected.
  final String transitGatewayAttachmentId;

  /// The current status of the transit gateway attachment. Valid values are:
  ///
  /// <ul>
  /// <li>
  /// <code>CREATING</code> - The attachment is being created
  /// </li>
  /// <li>
  /// <code>DELETING</code> - The attachment is being deleted
  /// </li>
  /// <li>
  /// <code>DELETED</code> - The attachment has been deleted
  /// </li>
  /// <li>
  /// <code>FAILED</code> - The attachment creation has failed and cannot be
  /// recovered
  /// </li>
  /// <li>
  /// <code>ERROR</code> - The attachment is in an error state that might be
  /// recoverable
  /// </li>
  /// <li>
  /// <code>READY</code> - The attachment is active and processing traffic
  /// </li>
  /// <li>
  /// <code>PENDING_ACCEPTANCE</code> - The attachment is waiting to be accepted
  /// </li>
  /// <li>
  /// <code>REJECTING</code> - The attachment is in the process of being rejected
  /// </li>
  /// <li>
  /// <code>REJECTED</code> - The attachment has been rejected
  /// </li>
  /// </ul>
  /// For information about troubleshooting endpoint failures, see <a
  /// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/firewall-troubleshooting-endpoint-failures.html">Troubleshooting
  /// firewall endpoint failures</a> in the <i>Network Firewall Developer
  /// Guide</i>.
  final TransitGatewayAttachmentStatus transitGatewayAttachmentStatus;

  RejectNetworkFirewallTransitGatewayAttachmentResponse({
    required this.transitGatewayAttachmentId,
    required this.transitGatewayAttachmentStatus,
  });

  factory RejectNetworkFirewallTransitGatewayAttachmentResponse.fromJson(
      Map<String, dynamic> json) {
    return RejectNetworkFirewallTransitGatewayAttachmentResponse(
      transitGatewayAttachmentId:
          (json['TransitGatewayAttachmentId'] as String?) ?? '',
      transitGatewayAttachmentStatus: TransitGatewayAttachmentStatus.fromString(
          (json['TransitGatewayAttachmentStatus'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final transitGatewayAttachmentId = this.transitGatewayAttachmentId;
    final transitGatewayAttachmentStatus = this.transitGatewayAttachmentStatus;
    return {
      'TransitGatewayAttachmentId': transitGatewayAttachmentId,
      'TransitGatewayAttachmentStatus': transitGatewayAttachmentStatus.value,
    };
  }
}

/// @nodoc
class StartAnalysisReportResponse {
  /// The unique ID of the query that ran when you requested an analysis report.
  final String analysisReportId;

  StartAnalysisReportResponse({
    required this.analysisReportId,
  });

  factory StartAnalysisReportResponse.fromJson(Map<String, dynamic> json) {
    return StartAnalysisReportResponse(
      analysisReportId: (json['AnalysisReportId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final analysisReportId = this.analysisReportId;
    return {
      'AnalysisReportId': analysisReportId,
    };
  }
}

/// @nodoc
class StartFlowCaptureResponse {
  /// The Amazon Resource Name (ARN) of the firewall.
  final String? firewallArn;

  /// A unique identifier for the flow operation. This ID is returned in the
  /// responses to start and list commands. You provide to describe commands.
  final String? flowOperationId;

  /// Returns the status of the flow operation. This string is returned in the
  /// responses to start, list, and describe commands.
  ///
  /// If the status is <code>COMPLETED_WITH_ERRORS</code>, results may be returned
  /// with any number of <code>Flows</code> missing from the response. If the
  /// status is <code>FAILED</code>, <code>Flows</code> returned will be empty.
  final FlowOperationStatus? flowOperationStatus;

  StartFlowCaptureResponse({
    this.firewallArn,
    this.flowOperationId,
    this.flowOperationStatus,
  });

  factory StartFlowCaptureResponse.fromJson(Map<String, dynamic> json) {
    return StartFlowCaptureResponse(
      firewallArn: json['FirewallArn'] as String?,
      flowOperationId: json['FlowOperationId'] as String?,
      flowOperationStatus: (json['FlowOperationStatus'] as String?)
          ?.let(FlowOperationStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final firewallArn = this.firewallArn;
    final flowOperationId = this.flowOperationId;
    final flowOperationStatus = this.flowOperationStatus;
    return {
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (flowOperationId != null) 'FlowOperationId': flowOperationId,
      if (flowOperationStatus != null)
        'FlowOperationStatus': flowOperationStatus.value,
    };
  }
}

/// @nodoc
class StartFlowFlushResponse {
  /// The Amazon Resource Name (ARN) of the firewall.
  final String? firewallArn;

  /// A unique identifier for the flow operation. This ID is returned in the
  /// responses to start and list commands. You provide to describe commands.
  final String? flowOperationId;

  /// Returns the status of the flow operation. This string is returned in the
  /// responses to start, list, and describe commands.
  ///
  /// If the status is <code>COMPLETED_WITH_ERRORS</code>, results may be returned
  /// with any number of <code>Flows</code> missing from the response. If the
  /// status is <code>FAILED</code>, <code>Flows</code> returned will be empty.
  final FlowOperationStatus? flowOperationStatus;

  StartFlowFlushResponse({
    this.firewallArn,
    this.flowOperationId,
    this.flowOperationStatus,
  });

  factory StartFlowFlushResponse.fromJson(Map<String, dynamic> json) {
    return StartFlowFlushResponse(
      firewallArn: json['FirewallArn'] as String?,
      flowOperationId: json['FlowOperationId'] as String?,
      flowOperationStatus: (json['FlowOperationStatus'] as String?)
          ?.let(FlowOperationStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final firewallArn = this.firewallArn;
    final flowOperationId = this.flowOperationId;
    final flowOperationStatus = this.flowOperationStatus;
    return {
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (flowOperationId != null) 'FlowOperationId': flowOperationId,
      if (flowOperationStatus != null)
        'FlowOperationStatus': flowOperationStatus.value,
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
class UpdateAvailabilityZoneChangeProtectionResponse {
  /// A setting indicating whether the firewall is protected against changes to
  /// the subnet associations. Use this setting to protect against accidentally
  /// modifying the subnet associations for a firewall that is in use. When you
  /// create a firewall, the operation initializes this setting to
  /// <code>TRUE</code>.
  final bool? availabilityZoneChangeProtection;

  /// The Amazon Resource Name (ARN) of the firewall.
  final String? firewallArn;

  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  final String? firewallName;

  /// An optional token that you can use for optimistic locking. Network Firewall
  /// returns a token to your requests that access the firewall. The token marks
  /// the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the firewall
  /// hasn't changed since you last retrieved it. If it has changed, the operation
  /// fails with an <code>InvalidTokenException</code>. If this happens, retrieve
  /// the firewall again to get a current copy of it with a new token. Reapply
  /// your changes as needed, then try the operation again using the new token.
  final String? updateToken;

  UpdateAvailabilityZoneChangeProtectionResponse({
    this.availabilityZoneChangeProtection,
    this.firewallArn,
    this.firewallName,
    this.updateToken,
  });

  factory UpdateAvailabilityZoneChangeProtectionResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdateAvailabilityZoneChangeProtectionResponse(
      availabilityZoneChangeProtection:
          json['AvailabilityZoneChangeProtection'] as bool?,
      firewallArn: json['FirewallArn'] as String?,
      firewallName: json['FirewallName'] as String?,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final availabilityZoneChangeProtection =
        this.availabilityZoneChangeProtection;
    final firewallArn = this.firewallArn;
    final firewallName = this.firewallName;
    final updateToken = this.updateToken;
    return {
      if (availabilityZoneChangeProtection != null)
        'AvailabilityZoneChangeProtection': availabilityZoneChangeProtection,
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (firewallName != null) 'FirewallName': firewallName,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class UpdateContainerAssociationResponse {
  /// The Amazon Resource Name (ARN) of the container association.
  final String? containerAssociationArn;

  /// The descriptive name of the container association.
  final String? containerAssociationName;

  /// The monitoring configurations for the container association.
  final List<ContainerMonitoringConfiguration>?
      containerMonitoringConfigurations;

  /// A description of the container association.
  final String? description;

  /// The current status of the container association.
  final ContainerAssociationStatus? status;

  /// The key:value pairs to associate with the resource.
  final List<Tag>? tags;

  /// The container type. Valid values:
  ///
  /// <ul>
  /// <li>
  /// <code>ECS</code> - Amazon Elastic Container Service
  /// </li>
  /// <li>
  /// <code>EKS</code> - Amazon Elastic Kubernetes Service
  /// </li>
  /// </ul>
  final ContainerMonitoringType? type;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the container association. The token marks the
  /// state of the container association resource at the time of the request.
  ///
  /// To make changes to the container association, you provide the token in your
  /// request. Network Firewall uses the token to ensure that the container
  /// association hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the container association again to get a current copy of
  /// it with a current token. Reapply your changes as needed, then try the
  /// operation again using the new token.
  final String? updateToken;

  UpdateContainerAssociationResponse({
    this.containerAssociationArn,
    this.containerAssociationName,
    this.containerMonitoringConfigurations,
    this.description,
    this.status,
    this.tags,
    this.type,
    this.updateToken,
  });

  factory UpdateContainerAssociationResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdateContainerAssociationResponse(
      containerAssociationArn: json['ContainerAssociationArn'] as String?,
      containerAssociationName: json['ContainerAssociationName'] as String?,
      containerMonitoringConfigurations:
          (json['ContainerMonitoringConfigurations'] as List?)
              ?.nonNulls
              .map((e) => ContainerMonitoringConfiguration.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      description: json['Description'] as String?,
      status: (json['Status'] as String?)
          ?.let(ContainerAssociationStatus.fromString),
      tags: (json['Tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
      type: (json['Type'] as String?)?.let(ContainerMonitoringType.fromString),
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final containerAssociationArn = this.containerAssociationArn;
    final containerAssociationName = this.containerAssociationName;
    final containerMonitoringConfigurations =
        this.containerMonitoringConfigurations;
    final description = this.description;
    final status = this.status;
    final tags = this.tags;
    final type = this.type;
    final updateToken = this.updateToken;
    return {
      if (containerAssociationArn != null)
        'ContainerAssociationArn': containerAssociationArn,
      if (containerAssociationName != null)
        'ContainerAssociationName': containerAssociationName,
      if (containerMonitoringConfigurations != null)
        'ContainerMonitoringConfigurations': containerMonitoringConfigurations,
      if (description != null) 'Description': description,
      if (status != null) 'Status': status.value,
      if (tags != null) 'Tags': tags,
      if (type != null) 'Type': type.value,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class UpdateFirewallAnalysisSettingsResponse {
  /// An optional setting indicating the specific traffic analysis types to enable
  /// on the firewall.
  final List<EnabledAnalysisType>? enabledAnalysisTypes;

  /// The Amazon Resource Name (ARN) of the firewall.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  final String? firewallArn;

  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  ///
  /// You must specify the ARN or the name, and you can specify both.
  final String? firewallName;

  /// An optional token that you can use for optimistic locking. Network Firewall
  /// returns a token to your requests that access the firewall. The token marks
  /// the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the firewall
  /// hasn't changed since you last retrieved it. If it has changed, the operation
  /// fails with an <code>InvalidTokenException</code>. If this happens, retrieve
  /// the firewall again to get a current copy of it with a new token. Reapply
  /// your changes as needed, then try the operation again using the new token.
  final String? updateToken;

  UpdateFirewallAnalysisSettingsResponse({
    this.enabledAnalysisTypes,
    this.firewallArn,
    this.firewallName,
    this.updateToken,
  });

  factory UpdateFirewallAnalysisSettingsResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdateFirewallAnalysisSettingsResponse(
      enabledAnalysisTypes: (json['EnabledAnalysisTypes'] as List?)
          ?.nonNulls
          .map((e) => EnabledAnalysisType.fromString((e as String)))
          .toList(),
      firewallArn: json['FirewallArn'] as String?,
      firewallName: json['FirewallName'] as String?,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final enabledAnalysisTypes = this.enabledAnalysisTypes;
    final firewallArn = this.firewallArn;
    final firewallName = this.firewallName;
    final updateToken = this.updateToken;
    return {
      if (enabledAnalysisTypes != null)
        'EnabledAnalysisTypes':
            enabledAnalysisTypes.map((e) => e.value).toList(),
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (firewallName != null) 'FirewallName': firewallName,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class UpdateFirewallDeleteProtectionResponse {
  /// A flag indicating whether it is possible to delete the firewall. A setting
  /// of <code>TRUE</code> indicates that the firewall is protected against
  /// deletion. Use this setting to protect against accidentally deleting a
  /// firewall that is in use. When you create a firewall, the operation
  /// initializes this flag to <code>TRUE</code>.
  final bool? deleteProtection;

  /// The Amazon Resource Name (ARN) of the firewall.
  final String? firewallArn;

  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  final String? firewallName;

  /// An optional token that you can use for optimistic locking. Network Firewall
  /// returns a token to your requests that access the firewall. The token marks
  /// the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the firewall
  /// hasn't changed since you last retrieved it. If it has changed, the operation
  /// fails with an <code>InvalidTokenException</code>. If this happens, retrieve
  /// the firewall again to get a current copy of it with a new token. Reapply
  /// your changes as needed, then try the operation again using the new token.
  final String? updateToken;

  UpdateFirewallDeleteProtectionResponse({
    this.deleteProtection,
    this.firewallArn,
    this.firewallName,
    this.updateToken,
  });

  factory UpdateFirewallDeleteProtectionResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdateFirewallDeleteProtectionResponse(
      deleteProtection: json['DeleteProtection'] as bool?,
      firewallArn: json['FirewallArn'] as String?,
      firewallName: json['FirewallName'] as String?,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final deleteProtection = this.deleteProtection;
    final firewallArn = this.firewallArn;
    final firewallName = this.firewallName;
    final updateToken = this.updateToken;
    return {
      if (deleteProtection != null) 'DeleteProtection': deleteProtection,
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (firewallName != null) 'FirewallName': firewallName,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class UpdateFirewallDescriptionResponse {
  /// A description of the firewall.
  final String? description;

  /// The Amazon Resource Name (ARN) of the firewall.
  final String? firewallArn;

  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  final String? firewallName;

  /// An optional token that you can use for optimistic locking. Network Firewall
  /// returns a token to your requests that access the firewall. The token marks
  /// the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the firewall
  /// hasn't changed since you last retrieved it. If it has changed, the operation
  /// fails with an <code>InvalidTokenException</code>. If this happens, retrieve
  /// the firewall again to get a current copy of it with a new token. Reapply
  /// your changes as needed, then try the operation again using the new token.
  final String? updateToken;

  UpdateFirewallDescriptionResponse({
    this.description,
    this.firewallArn,
    this.firewallName,
    this.updateToken,
  });

  factory UpdateFirewallDescriptionResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdateFirewallDescriptionResponse(
      description: json['Description'] as String?,
      firewallArn: json['FirewallArn'] as String?,
      firewallName: json['FirewallName'] as String?,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final description = this.description;
    final firewallArn = this.firewallArn;
    final firewallName = this.firewallName;
    final updateToken = this.updateToken;
    return {
      if (description != null) 'Description': description,
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (firewallName != null) 'FirewallName': firewallName,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class UpdateFirewallEncryptionConfigurationResponse {
  final EncryptionConfiguration? encryptionConfiguration;

  /// The Amazon Resource Name (ARN) of the firewall.
  final String? firewallArn;

  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  final String? firewallName;

  /// An optional token that you can use for optimistic locking. Network Firewall
  /// returns a token to your requests that access the firewall. The token marks
  /// the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the firewall
  /// hasn't changed since you last retrieved it. If it has changed, the operation
  /// fails with an <code>InvalidTokenException</code>. If this happens, retrieve
  /// the firewall again to get a current copy of it with a new token. Reapply
  /// your changes as needed, then try the operation again using the new token.
  final String? updateToken;

  UpdateFirewallEncryptionConfigurationResponse({
    this.encryptionConfiguration,
    this.firewallArn,
    this.firewallName,
    this.updateToken,
  });

  factory UpdateFirewallEncryptionConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdateFirewallEncryptionConfigurationResponse(
      encryptionConfiguration: json['EncryptionConfiguration'] != null
          ? EncryptionConfiguration.fromJson(
              json['EncryptionConfiguration'] as Map<String, dynamic>)
          : null,
      firewallArn: json['FirewallArn'] as String?,
      firewallName: json['FirewallName'] as String?,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final encryptionConfiguration = this.encryptionConfiguration;
    final firewallArn = this.firewallArn;
    final firewallName = this.firewallName;
    final updateToken = this.updateToken;
    return {
      if (encryptionConfiguration != null)
        'EncryptionConfiguration': encryptionConfiguration,
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (firewallName != null) 'FirewallName': firewallName,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class UpdateFirewallPolicyResponse {
  /// The high-level properties of a firewall policy. This, along with the
  /// <a>FirewallPolicy</a>, define the policy. You can retrieve all objects for a
  /// firewall policy by calling <a>DescribeFirewallPolicy</a>.
  final FirewallPolicyResponse firewallPolicyResponse;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the firewall policy. The token marks the state of
  /// the policy resource at the time of the request.
  ///
  /// To make changes to the policy, you provide the token in your request.
  /// Network Firewall uses the token to ensure that the policy hasn't changed
  /// since you last retrieved it. If it has changed, the operation fails with an
  /// <code>InvalidTokenException</code>. If this happens, retrieve the firewall
  /// policy again to get a current copy of it with current token. Reapply your
  /// changes as needed, then try the operation again using the new token.
  final String updateToken;

  UpdateFirewallPolicyResponse({
    required this.firewallPolicyResponse,
    required this.updateToken,
  });

  factory UpdateFirewallPolicyResponse.fromJson(Map<String, dynamic> json) {
    return UpdateFirewallPolicyResponse(
      firewallPolicyResponse: FirewallPolicyResponse.fromJson(
          (json['FirewallPolicyResponse'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      updateToken: (json['UpdateToken'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final firewallPolicyResponse = this.firewallPolicyResponse;
    final updateToken = this.updateToken;
    return {
      'FirewallPolicyResponse': firewallPolicyResponse,
      'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class UpdateFirewallPolicyChangeProtectionResponse {
  /// The Amazon Resource Name (ARN) of the firewall.
  final String? firewallArn;

  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  final String? firewallName;

  /// A setting indicating whether the firewall is protected against a change to
  /// the firewall policy association. Use this setting to protect against
  /// accidentally modifying the firewall policy for a firewall that is in use.
  /// When you create a firewall, the operation initializes this setting to
  /// <code>TRUE</code>.
  final bool? firewallPolicyChangeProtection;

  /// An optional token that you can use for optimistic locking. Network Firewall
  /// returns a token to your requests that access the firewall. The token marks
  /// the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the firewall
  /// hasn't changed since you last retrieved it. If it has changed, the operation
  /// fails with an <code>InvalidTokenException</code>. If this happens, retrieve
  /// the firewall again to get a current copy of it with a new token. Reapply
  /// your changes as needed, then try the operation again using the new token.
  final String? updateToken;

  UpdateFirewallPolicyChangeProtectionResponse({
    this.firewallArn,
    this.firewallName,
    this.firewallPolicyChangeProtection,
    this.updateToken,
  });

  factory UpdateFirewallPolicyChangeProtectionResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdateFirewallPolicyChangeProtectionResponse(
      firewallArn: json['FirewallArn'] as String?,
      firewallName: json['FirewallName'] as String?,
      firewallPolicyChangeProtection:
          json['FirewallPolicyChangeProtection'] as bool?,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final firewallArn = this.firewallArn;
    final firewallName = this.firewallName;
    final firewallPolicyChangeProtection = this.firewallPolicyChangeProtection;
    final updateToken = this.updateToken;
    return {
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (firewallName != null) 'FirewallName': firewallName,
      if (firewallPolicyChangeProtection != null)
        'FirewallPolicyChangeProtection': firewallPolicyChangeProtection,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class UpdateLoggingConfigurationResponse {
  /// A boolean that reflects whether or not the firewall monitoring dashboard is
  /// enabled on a firewall.
  ///
  /// Returns <code>TRUE</code> when the firewall monitoring dashboard is enabled
  /// on the firewall. Returns <code>FALSE</code> when the firewall monitoring
  /// dashboard is not enabled on the firewall.
  final bool? enableMonitoringDashboard;

  /// The Amazon Resource Name (ARN) of the firewall.
  final String? firewallArn;

  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  final String? firewallName;
  final LoggingConfiguration? loggingConfiguration;

  UpdateLoggingConfigurationResponse({
    this.enableMonitoringDashboard,
    this.firewallArn,
    this.firewallName,
    this.loggingConfiguration,
  });

  factory UpdateLoggingConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdateLoggingConfigurationResponse(
      enableMonitoringDashboard: json['EnableMonitoringDashboard'] as bool?,
      firewallArn: json['FirewallArn'] as String?,
      firewallName: json['FirewallName'] as String?,
      loggingConfiguration: json['LoggingConfiguration'] != null
          ? LoggingConfiguration.fromJson(
              json['LoggingConfiguration'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final enableMonitoringDashboard = this.enableMonitoringDashboard;
    final firewallArn = this.firewallArn;
    final firewallName = this.firewallName;
    final loggingConfiguration = this.loggingConfiguration;
    return {
      if (enableMonitoringDashboard != null)
        'EnableMonitoringDashboard': enableMonitoringDashboard,
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (firewallName != null) 'FirewallName': firewallName,
      if (loggingConfiguration != null)
        'LoggingConfiguration': loggingConfiguration,
    };
  }
}

/// @nodoc
class UpdateProxyResponse {
  /// The updated proxy resource that reflects the updates from the request.
  final Proxy? proxy;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy. The token marks the state of the proxy
  /// resource at the time of the request.
  ///
  /// To make changes to the proxy, you provide the token in your request. Network
  /// Firewall uses the token to ensure that the proxy hasn't changed since you
  /// last retrieved it. If it has changed, the operation fails with an
  /// <code>InvalidTokenException</code>. If this happens, retrieve the proxy
  /// again to get a current copy of it with a current token. Reapply your changes
  /// as needed, then try the operation again using the new token.
  final String? updateToken;

  UpdateProxyResponse({
    this.proxy,
    this.updateToken,
  });

  factory UpdateProxyResponse.fromJson(Map<String, dynamic> json) {
    return UpdateProxyResponse(
      proxy: json['Proxy'] != null
          ? Proxy.fromJson(json['Proxy'] as Map<String, dynamic>)
          : null,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final proxy = this.proxy;
    final updateToken = this.updateToken;
    return {
      if (proxy != null) 'Proxy': proxy,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class UpdateProxyConfigurationResponse {
  /// The updated proxy configuration resource that reflects the updates from the
  /// request.
  final ProxyConfiguration? proxyConfiguration;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy configuration. The token marks the state
  /// of the proxy configuration resource at the time of the request.
  ///
  /// To make changes to the proxy configuration, you provide the token in your
  /// request. Network Firewall uses the token to ensure that the proxy
  /// configuration hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the proxy configuration again to get a current copy of it
  /// with a current token. Reapply your changes as needed, then try the operation
  /// again using the new token.
  final String? updateToken;

  UpdateProxyConfigurationResponse({
    this.proxyConfiguration,
    this.updateToken,
  });

  factory UpdateProxyConfigurationResponse.fromJson(Map<String, dynamic> json) {
    return UpdateProxyConfigurationResponse(
      proxyConfiguration: json['ProxyConfiguration'] != null
          ? ProxyConfiguration.fromJson(
              json['ProxyConfiguration'] as Map<String, dynamic>)
          : null,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final proxyConfiguration = this.proxyConfiguration;
    final updateToken = this.updateToken;
    return {
      if (proxyConfiguration != null) 'ProxyConfiguration': proxyConfiguration,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class UpdateProxyRuleResponse {
  /// The updated proxy rule resource that reflects the updates from the request.
  final ProxyRule? proxyRule;

  /// Proxy rule conditions removed from the rule.
  final List<ProxyRuleCondition>? removedConditions;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy rule. The token marks the state of the
  /// proxy rule resource at the time of the request.
  ///
  /// To make changes to the proxy rule, you provide the token in your request.
  /// Network Firewall uses the token to ensure that the proxy rule hasn't changed
  /// since you last retrieved it. If it has changed, the operation fails with an
  /// <code>InvalidTokenException</code>. If this happens, retrieve the proxy rule
  /// again to get a current copy of it with a current token. Reapply your changes
  /// as needed, then try the operation again using the new token.
  final String? updateToken;

  UpdateProxyRuleResponse({
    this.proxyRule,
    this.removedConditions,
    this.updateToken,
  });

  factory UpdateProxyRuleResponse.fromJson(Map<String, dynamic> json) {
    return UpdateProxyRuleResponse(
      proxyRule: json['ProxyRule'] != null
          ? ProxyRule.fromJson(json['ProxyRule'] as Map<String, dynamic>)
          : null,
      removedConditions: (json['RemovedConditions'] as List?)
          ?.nonNulls
          .map((e) => ProxyRuleCondition.fromJson(e as Map<String, dynamic>))
          .toList(),
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final proxyRule = this.proxyRule;
    final removedConditions = this.removedConditions;
    final updateToken = this.updateToken;
    return {
      if (proxyRule != null) 'ProxyRule': proxyRule,
      if (removedConditions != null) 'RemovedConditions': removedConditions,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class UpdateProxyRuleGroupPrioritiesResponse {
  /// The updated proxy rule group hierarchy that reflects the updates from the
  /// request.
  final List<ProxyRuleGroupPriorityResult>? proxyRuleGroups;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy configuration. The token marks the state
  /// of the proxy configuration resource at the time of the request.
  ///
  /// To make changes to the proxy configuration, you provide the token in your
  /// request. Network Firewall uses the token to ensure that the proxy
  /// configuration hasn't changed since you last retrieved it. If it has changed,
  /// the operation fails with an <code>InvalidTokenException</code>. If this
  /// happens, retrieve the proxy configuration again to get a current copy of it
  /// with a current token. Reapply your changes as needed, then try the operation
  /// again using the new token.
  final String? updateToken;

  UpdateProxyRuleGroupPrioritiesResponse({
    this.proxyRuleGroups,
    this.updateToken,
  });

  factory UpdateProxyRuleGroupPrioritiesResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdateProxyRuleGroupPrioritiesResponse(
      proxyRuleGroups: (json['ProxyRuleGroups'] as List?)
          ?.nonNulls
          .map((e) =>
              ProxyRuleGroupPriorityResult.fromJson(e as Map<String, dynamic>))
          .toList(),
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final proxyRuleGroups = this.proxyRuleGroups;
    final updateToken = this.updateToken;
    return {
      if (proxyRuleGroups != null) 'ProxyRuleGroups': proxyRuleGroups,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class UpdateProxyRulePrioritiesResponse {
  /// The Amazon Resource Name (ARN) of a proxy rule group.
  final String? proxyRuleGroupArn;

  /// The descriptive name of the proxy rule group. You can't change the name of a
  /// proxy rule group after you create it.
  final String? proxyRuleGroupName;

  /// Evaluation points in the traffic flow where rules are applied. There are
  /// three phases in a traffic where the rule match is applied.
  final RuleGroupRequestPhase? ruleGroupRequestPhase;

  /// The updated proxy rule hierarchy that reflects the updates from the request.
  final List<ProxyRulePriority>? rules;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the proxy rule group. The token marks the state of
  /// the proxy rule group resource at the time of the request.
  ///
  /// To make changes to the proxy rule group, you provide the token in your
  /// request. Network Firewall uses the token to ensure that the proxy rule group
  /// hasn't changed since you last retrieved it. If it has changed, the operation
  /// fails with an <code>InvalidTokenException</code>. If this happens, retrieve
  /// the proxy rule group again to get a current copy of it with a current token.
  /// Reapply your changes as needed, then try the operation again using the new
  /// token.
  final String? updateToken;

  UpdateProxyRulePrioritiesResponse({
    this.proxyRuleGroupArn,
    this.proxyRuleGroupName,
    this.ruleGroupRequestPhase,
    this.rules,
    this.updateToken,
  });

  factory UpdateProxyRulePrioritiesResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdateProxyRulePrioritiesResponse(
      proxyRuleGroupArn: json['ProxyRuleGroupArn'] as String?,
      proxyRuleGroupName: json['ProxyRuleGroupName'] as String?,
      ruleGroupRequestPhase: (json['RuleGroupRequestPhase'] as String?)
          ?.let(RuleGroupRequestPhase.fromString),
      rules: (json['Rules'] as List?)
          ?.nonNulls
          .map((e) => ProxyRulePriority.fromJson(e as Map<String, dynamic>))
          .toList(),
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final proxyRuleGroupArn = this.proxyRuleGroupArn;
    final proxyRuleGroupName = this.proxyRuleGroupName;
    final ruleGroupRequestPhase = this.ruleGroupRequestPhase;
    final rules = this.rules;
    final updateToken = this.updateToken;
    return {
      if (proxyRuleGroupArn != null) 'ProxyRuleGroupArn': proxyRuleGroupArn,
      if (proxyRuleGroupName != null) 'ProxyRuleGroupName': proxyRuleGroupName,
      if (ruleGroupRequestPhase != null)
        'RuleGroupRequestPhase': ruleGroupRequestPhase.value,
      if (rules != null) 'Rules': rules,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class UpdateProxySettingsResponse {
  /// The Amazon Resource Name (ARN) of the firewall.
  final String? firewallArn;

  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  final String? firewallName;

  /// The updated proxy listener configuration on the firewall.
  final ProxySettings? proxySettings;

  /// An optional token that you can use for optimistic locking. Network Firewall
  /// returns a token to your requests that access the firewall. The token marks
  /// the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the firewall
  /// hasn't changed since you last retrieved it. If it has changed, the operation
  /// fails with an <code>InvalidTokenException</code>. If this happens, retrieve
  /// the firewall again to get a current copy of it with a new token. Reapply
  /// your changes as needed, then try the operation again using the new token.
  final String? updateToken;

  UpdateProxySettingsResponse({
    this.firewallArn,
    this.firewallName,
    this.proxySettings,
    this.updateToken,
  });

  factory UpdateProxySettingsResponse.fromJson(Map<String, dynamic> json) {
    return UpdateProxySettingsResponse(
      firewallArn: json['FirewallArn'] as String?,
      firewallName: json['FirewallName'] as String?,
      proxySettings: json['ProxySettings'] != null
          ? ProxySettings.fromJson(
              json['ProxySettings'] as Map<String, dynamic>)
          : null,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final firewallArn = this.firewallArn;
    final firewallName = this.firewallName;
    final proxySettings = this.proxySettings;
    final updateToken = this.updateToken;
    return {
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (firewallName != null) 'FirewallName': firewallName,
      if (proxySettings != null) 'ProxySettings': proxySettings,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class UpdateRuleGroupResponse {
  /// The high-level properties of a rule group. This, along with the
  /// <a>RuleGroup</a>, define the rule group. You can retrieve all objects for a
  /// rule group by calling <a>DescribeRuleGroup</a>.
  final RuleGroupResponse ruleGroupResponse;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the rule group. The token marks the state of the
  /// rule group resource at the time of the request.
  ///
  /// To make changes to the rule group, you provide the token in your request.
  /// Network Firewall uses the token to ensure that the rule group hasn't changed
  /// since you last retrieved it. If it has changed, the operation fails with an
  /// <code>InvalidTokenException</code>. If this happens, retrieve the rule group
  /// again to get a current copy of it with a current token. Reapply your changes
  /// as needed, then try the operation again using the new token.
  final String updateToken;

  UpdateRuleGroupResponse({
    required this.ruleGroupResponse,
    required this.updateToken,
  });

  factory UpdateRuleGroupResponse.fromJson(Map<String, dynamic> json) {
    return UpdateRuleGroupResponse(
      ruleGroupResponse: RuleGroupResponse.fromJson(
          (json['RuleGroupResponse'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      updateToken: (json['UpdateToken'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final ruleGroupResponse = this.ruleGroupResponse;
    final updateToken = this.updateToken;
    return {
      'RuleGroupResponse': ruleGroupResponse,
      'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class UpdateSubnetChangeProtectionResponse {
  /// The Amazon Resource Name (ARN) of the firewall.
  final String? firewallArn;

  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  final String? firewallName;

  /// A setting indicating whether the firewall is protected against changes to
  /// the subnet associations. Use this setting to protect against accidentally
  /// modifying the subnet associations for a firewall that is in use. When you
  /// create a firewall, the operation initializes this setting to
  /// <code>TRUE</code>.
  final bool? subnetChangeProtection;

  /// An optional token that you can use for optimistic locking. Network Firewall
  /// returns a token to your requests that access the firewall. The token marks
  /// the state of the firewall resource at the time of the request.
  ///
  /// To make an unconditional change to the firewall, omit the token in your
  /// update request. Without the token, Network Firewall performs your updates
  /// regardless of whether the firewall has changed since you last retrieved it.
  ///
  /// To make a conditional change to the firewall, provide the token in your
  /// update request. Network Firewall uses the token to ensure that the firewall
  /// hasn't changed since you last retrieved it. If it has changed, the operation
  /// fails with an <code>InvalidTokenException</code>. If this happens, retrieve
  /// the firewall again to get a current copy of it with a new token. Reapply
  /// your changes as needed, then try the operation again using the new token.
  final String? updateToken;

  UpdateSubnetChangeProtectionResponse({
    this.firewallArn,
    this.firewallName,
    this.subnetChangeProtection,
    this.updateToken,
  });

  factory UpdateSubnetChangeProtectionResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdateSubnetChangeProtectionResponse(
      firewallArn: json['FirewallArn'] as String?,
      firewallName: json['FirewallName'] as String?,
      subnetChangeProtection: json['SubnetChangeProtection'] as bool?,
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final firewallArn = this.firewallArn;
    final firewallName = this.firewallName;
    final subnetChangeProtection = this.subnetChangeProtection;
    final updateToken = this.updateToken;
    return {
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (firewallName != null) 'FirewallName': firewallName,
      if (subnetChangeProtection != null)
        'SubnetChangeProtection': subnetChangeProtection,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class UpdateTLSInspectionConfigurationResponse {
  /// The high-level properties of a TLS inspection configuration. This, along
  /// with the <a>TLSInspectionConfiguration</a>, define the TLS inspection
  /// configuration. You can retrieve all objects for a TLS inspection
  /// configuration by calling <a>DescribeTLSInspectionConfiguration</a>.
  final TLSInspectionConfigurationResponse tLSInspectionConfigurationResponse;

  /// A token used for optimistic locking. Network Firewall returns a token to
  /// your requests that access the TLS inspection configuration. The token marks
  /// the state of the TLS inspection configuration resource at the time of the
  /// request.
  ///
  /// To make changes to the TLS inspection configuration, you provide the token
  /// in your request. Network Firewall uses the token to ensure that the TLS
  /// inspection configuration hasn't changed since you last retrieved it. If it
  /// has changed, the operation fails with an <code>InvalidTokenException</code>.
  /// If this happens, retrieve the TLS inspection configuration again to get a
  /// current copy of it with a current token. Reapply your changes as needed,
  /// then try the operation again using the new token.
  final String updateToken;

  UpdateTLSInspectionConfigurationResponse({
    required this.tLSInspectionConfigurationResponse,
    required this.updateToken,
  });

  factory UpdateTLSInspectionConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdateTLSInspectionConfigurationResponse(
      tLSInspectionConfigurationResponse:
          TLSInspectionConfigurationResponse.fromJson(
              (json['TLSInspectionConfigurationResponse']
                      as Map<String, dynamic>?) ??
                  const <String, dynamic>{}),
      updateToken: (json['UpdateToken'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final tLSInspectionConfigurationResponse =
        this.tLSInspectionConfigurationResponse;
    final updateToken = this.updateToken;
    return {
      'TLSInspectionConfigurationResponse': tLSInspectionConfigurationResponse,
      'UpdateToken': updateToken,
    };
  }
}

/// The high-level properties of a TLS inspection configuration. This, along
/// with the <code>TLSInspectionConfiguration</code>, define the TLS inspection
/// configuration. You can retrieve all objects for a TLS inspection
/// configuration by calling <code>DescribeTLSInspectionConfiguration</code>.
///
/// @nodoc
class TLSInspectionConfigurationResponse {
  /// The Amazon Resource Name (ARN) of the TLS inspection configuration.
  final String tLSInspectionConfigurationArn;

  /// A unique identifier for the TLS inspection configuration. This ID is
  /// returned in the responses to create and list commands. You provide it to
  /// operations such as update and delete.
  final String tLSInspectionConfigurationId;

  /// The descriptive name of the TLS inspection configuration. You can't change
  /// the name of a TLS inspection configuration after you create it.
  final String tLSInspectionConfigurationName;
  final TlsCertificateData? certificateAuthority;

  /// A list of the certificates associated with the TLS inspection configuration.
  final List<TlsCertificateData>? certificates;

  /// A description of the TLS inspection configuration.
  final String? description;

  /// A complex type that contains the Amazon Web Services KMS encryption
  /// configuration settings for your TLS inspection configuration.
  final EncryptionConfiguration? encryptionConfiguration;

  /// The last time that the TLS inspection configuration was changed.
  final DateTime? lastModifiedTime;

  /// The number of firewall policies that use this TLS inspection configuration.
  final int? numberOfAssociations;

  /// Detailed information about the current status of a
  /// <a>TLSInspectionConfiguration</a>. You can retrieve this for a TLS
  /// inspection configuration by calling
  /// <a>DescribeTLSInspectionConfiguration</a> and providing the TLS inspection
  /// configuration name and ARN.
  final ResourceStatus? tLSInspectionConfigurationStatus;

  /// The key:value pairs to associate with the resource.
  final List<Tag>? tags;

  TLSInspectionConfigurationResponse({
    required this.tLSInspectionConfigurationArn,
    required this.tLSInspectionConfigurationId,
    required this.tLSInspectionConfigurationName,
    this.certificateAuthority,
    this.certificates,
    this.description,
    this.encryptionConfiguration,
    this.lastModifiedTime,
    this.numberOfAssociations,
    this.tLSInspectionConfigurationStatus,
    this.tags,
  });

  factory TLSInspectionConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return TLSInspectionConfigurationResponse(
      tLSInspectionConfigurationArn:
          (json['TLSInspectionConfigurationArn'] as String?) ?? '',
      tLSInspectionConfigurationId:
          (json['TLSInspectionConfigurationId'] as String?) ?? '',
      tLSInspectionConfigurationName:
          (json['TLSInspectionConfigurationName'] as String?) ?? '',
      certificateAuthority: json['CertificateAuthority'] != null
          ? TlsCertificateData.fromJson(
              json['CertificateAuthority'] as Map<String, dynamic>)
          : null,
      certificates: (json['Certificates'] as List?)
          ?.nonNulls
          .map((e) => TlsCertificateData.fromJson(e as Map<String, dynamic>))
          .toList(),
      description: json['Description'] as String?,
      encryptionConfiguration: json['EncryptionConfiguration'] != null
          ? EncryptionConfiguration.fromJson(
              json['EncryptionConfiguration'] as Map<String, dynamic>)
          : null,
      lastModifiedTime: timeStampFromJson(json['LastModifiedTime']),
      numberOfAssociations: json['NumberOfAssociations'] as int?,
      tLSInspectionConfigurationStatus:
          (json['TLSInspectionConfigurationStatus'] as String?)
              ?.let(ResourceStatus.fromString),
      tags: (json['Tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final tLSInspectionConfigurationArn = this.tLSInspectionConfigurationArn;
    final tLSInspectionConfigurationId = this.tLSInspectionConfigurationId;
    final tLSInspectionConfigurationName = this.tLSInspectionConfigurationName;
    final certificateAuthority = this.certificateAuthority;
    final certificates = this.certificates;
    final description = this.description;
    final encryptionConfiguration = this.encryptionConfiguration;
    final lastModifiedTime = this.lastModifiedTime;
    final numberOfAssociations = this.numberOfAssociations;
    final tLSInspectionConfigurationStatus =
        this.tLSInspectionConfigurationStatus;
    final tags = this.tags;
    return {
      'TLSInspectionConfigurationArn': tLSInspectionConfigurationArn,
      'TLSInspectionConfigurationId': tLSInspectionConfigurationId,
      'TLSInspectionConfigurationName': tLSInspectionConfigurationName,
      if (certificateAuthority != null)
        'CertificateAuthority': certificateAuthority,
      if (certificates != null) 'Certificates': certificates,
      if (description != null) 'Description': description,
      if (encryptionConfiguration != null)
        'EncryptionConfiguration': encryptionConfiguration,
      if (lastModifiedTime != null)
        'LastModifiedTime': unixTimestampToJson(lastModifiedTime),
      if (numberOfAssociations != null)
        'NumberOfAssociations': numberOfAssociations,
      if (tLSInspectionConfigurationStatus != null)
        'TLSInspectionConfigurationStatus':
            tLSInspectionConfigurationStatus.value,
      if (tags != null) 'Tags': tags,
    };
  }
}

/// @nodoc
class ResourceStatus {
  static const active = ResourceStatus._('ACTIVE');
  static const deleting = ResourceStatus._('DELETING');
  static const error = ResourceStatus._('ERROR');

  final String value;

  const ResourceStatus._(this.value);

  static const values = [active, deleting, error];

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

/// A complex type that contains optional Amazon Web Services Key Management
/// Service (KMS) encryption settings for your Network Firewall resources. Your
/// data is encrypted by default with an Amazon Web Services owned key that
/// Amazon Web Services owns and manages for you. You can use either the Amazon
/// Web Services owned key, or provide your own customer managed key. To learn
/// more about KMS encryption of your Network Firewall resources, see <a
/// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-encryption-at-rest.html">Encryption
/// at rest with Amazon Web Services Key Managment Service</a> in the <i>Network
/// Firewall Developer Guide</i>.
///
/// @nodoc
class EncryptionConfiguration {
  /// The type of Amazon Web Services KMS key to use for encryption of your
  /// Network Firewall resources.
  final EncryptionType type;

  /// The ID of the Amazon Web Services Key Management Service (KMS) customer
  /// managed key. You can use any of the key identifiers that KMS supports,
  /// unless you're using a key that's managed by another account. If you're using
  /// a key managed by another account, then specify the key ARN. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id">Key
  /// ID</a> in the <i>Amazon Web Services KMS Developer Guide</i>.
  final String? keyId;

  EncryptionConfiguration({
    required this.type,
    this.keyId,
  });

  factory EncryptionConfiguration.fromJson(Map<String, dynamic> json) {
    return EncryptionConfiguration(
      type: EncryptionType.fromString((json['Type'] as String?) ?? ''),
      keyId: json['KeyId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final type = this.type;
    final keyId = this.keyId;
    return {
      'Type': type.value,
      if (keyId != null) 'KeyId': keyId,
    };
  }
}

/// Contains metadata about an Certificate Manager certificate.
///
/// @nodoc
class TlsCertificateData {
  /// The Amazon Resource Name (ARN) of the certificate.
  final String? certificateArn;

  /// The serial number of the certificate.
  final String? certificateSerial;

  /// The status of the certificate.
  final String? status;

  /// Contains details about the certificate status, including information about
  /// certificate errors.
  final String? statusMessage;

  TlsCertificateData({
    this.certificateArn,
    this.certificateSerial,
    this.status,
    this.statusMessage,
  });

  factory TlsCertificateData.fromJson(Map<String, dynamic> json) {
    return TlsCertificateData(
      certificateArn: json['CertificateArn'] as String?,
      certificateSerial: json['CertificateSerial'] as String?,
      status: json['Status'] as String?,
      statusMessage: json['StatusMessage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final certificateArn = this.certificateArn;
    final certificateSerial = this.certificateSerial;
    final status = this.status;
    final statusMessage = this.statusMessage;
    return {
      if (certificateArn != null) 'CertificateArn': certificateArn,
      if (certificateSerial != null) 'CertificateSerial': certificateSerial,
      if (status != null) 'Status': status,
      if (statusMessage != null) 'StatusMessage': statusMessage,
    };
  }
}

/// @nodoc
class EncryptionType {
  static const customerKms = EncryptionType._('CUSTOMER_KMS');
  static const awsOwnedKmsKey = EncryptionType._('AWS_OWNED_KMS_KEY');

  final String value;

  const EncryptionType._(this.value);

  static const values = [customerKms, awsOwnedKmsKey];

  static EncryptionType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => EncryptionType._(value));

  @override
  bool operator ==(other) => other is EncryptionType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A key:value pair associated with an Amazon Web Services resource. The
/// key:value pair can be anything you define. Typically, the tag key represents
/// a category (such as "environment") and the tag value represents a specific
/// value within that category (such as "test," "development," or "production").
/// You can add up to 50 tags to each Amazon Web Services resource.
///
/// @nodoc
class Tag {
  /// The part of the key:value pair that defines a tag. You can use a tag key to
  /// describe a category of information, such as "customer." Tag keys are
  /// case-sensitive.
  final String key;

  /// The part of the key:value pair that defines a tag. You can use a tag value
  /// to describe a specific value within a category, such as "companyA" or
  /// "companyB." Tag values are case-sensitive.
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

/// The object that defines a TLS inspection configuration. This, along with
/// <a>TLSInspectionConfigurationResponse</a>, define the TLS inspection
/// configuration. You can retrieve all objects for a TLS inspection
/// configuration by calling <a>DescribeTLSInspectionConfiguration</a>.
///
/// Network Firewall uses a TLS inspection configuration to decrypt traffic.
/// Network Firewall re-encrypts the traffic before sending it to its
/// destination.
///
/// To use a TLS inspection configuration, you add it to a new Network Firewall
/// firewall policy, then you apply the firewall policy to a firewall. Network
/// Firewall acts as a proxy service to decrypt and inspect the traffic
/// traveling through your firewalls. You can reference a TLS inspection
/// configuration from more than one firewall policy, and you can use a firewall
/// policy in more than one firewall. For more information about using TLS
/// inspection configurations, see <a
/// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/tls-inspection.html">Inspecting
/// SSL/TLS traffic with TLS inspection configurations</a> in the <i>Network
/// Firewall Developer Guide</i>.
///
/// @nodoc
class TLSInspectionConfiguration {
  /// Lists the server certificate configurations that are associated with the TLS
  /// configuration.
  final List<ServerCertificateConfiguration>? serverCertificateConfigurations;

  TLSInspectionConfiguration({
    this.serverCertificateConfigurations,
  });

  factory TLSInspectionConfiguration.fromJson(Map<String, dynamic> json) {
    return TLSInspectionConfiguration(
      serverCertificateConfigurations:
          (json['ServerCertificateConfigurations'] as List?)
              ?.nonNulls
              .map((e) => ServerCertificateConfiguration.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final serverCertificateConfigurations =
        this.serverCertificateConfigurations;
    return {
      if (serverCertificateConfigurations != null)
        'ServerCertificateConfigurations': serverCertificateConfigurations,
    };
  }
}

/// Configures the Certificate Manager certificates and scope that Network
/// Firewall uses to decrypt and re-encrypt traffic using a
/// <a>TLSInspectionConfiguration</a>. You can configure
/// <code>ServerCertificates</code> for inbound SSL/TLS inspection, a
/// <code>CertificateAuthorityArn</code> for outbound SSL/TLS inspection, or
/// both. For information about working with certificates for TLS inspection,
/// see <a
/// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/tls-inspection-certificate-requirements.html">
/// Using SSL/TLS server certficiates with TLS inspection configurations</a> in
/// the <i>Network Firewall Developer Guide</i>.
/// <note>
/// If a server certificate that's associated with your
/// <a>TLSInspectionConfiguration</a> is revoked, deleted, or expired it can
/// result in client-side TLS errors.
/// </note>
///
/// @nodoc
class ServerCertificateConfiguration {
  /// The Amazon Resource Name (ARN) of the imported certificate authority (CA)
  /// certificate within Certificate Manager (ACM) to use for outbound SSL/TLS
  /// inspection.
  ///
  /// The following limitations apply:
  ///
  /// <ul>
  /// <li>
  /// You can use CA certificates that you imported into ACM, but you can't
  /// generate CA certificates with ACM.
  /// </li>
  /// <li>
  /// You can't use certificates issued by Private Certificate Authority.
  /// </li>
  /// </ul>
  /// For more information about configuring certificates for outbound inspection,
  /// see <a
  /// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/tls-inspection-certificate-requirements.html">Using
  /// SSL/TLS certificates with TLS inspection configurations</a> in the
  /// <i>Network Firewall Developer Guide</i>.
  ///
  /// For information about working with certificates in ACM, see <a
  /// href="https://docs.aws.amazon.com/acm/latest/userguide/import-certificate.html">Importing
  /// certificates</a> in the <i>Certificate Manager User Guide</i>.
  final String? certificateAuthorityArn;

  /// When enabled, Network Firewall checks if the server certificate presented by
  /// the server in the SSL/TLS connection has a revoked or unkown status. If the
  /// certificate has an unknown or revoked status, you must specify the actions
  /// that Network Firewall takes on outbound traffic. To check the certificate
  /// revocation status, you must also specify a
  /// <code>CertificateAuthorityArn</code> in
  /// <a>ServerCertificateConfiguration</a>.
  final CheckCertificateRevocationStatusActions?
      checkCertificateRevocationStatus;

  /// A list of scopes.
  final List<ServerCertificateScope>? scopes;

  /// The list of server certificates to use for inbound SSL/TLS inspection.
  final List<ServerCertificate>? serverCertificates;

  ServerCertificateConfiguration({
    this.certificateAuthorityArn,
    this.checkCertificateRevocationStatus,
    this.scopes,
    this.serverCertificates,
  });

  factory ServerCertificateConfiguration.fromJson(Map<String, dynamic> json) {
    return ServerCertificateConfiguration(
      certificateAuthorityArn: json['CertificateAuthorityArn'] as String?,
      checkCertificateRevocationStatus:
          json['CheckCertificateRevocationStatus'] != null
              ? CheckCertificateRevocationStatusActions.fromJson(
                  json['CheckCertificateRevocationStatus']
                      as Map<String, dynamic>)
              : null,
      scopes: (json['Scopes'] as List?)
          ?.nonNulls
          .map(
              (e) => ServerCertificateScope.fromJson(e as Map<String, dynamic>))
          .toList(),
      serverCertificates: (json['ServerCertificates'] as List?)
          ?.nonNulls
          .map((e) => ServerCertificate.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final certificateAuthorityArn = this.certificateAuthorityArn;
    final checkCertificateRevocationStatus =
        this.checkCertificateRevocationStatus;
    final scopes = this.scopes;
    final serverCertificates = this.serverCertificates;
    return {
      if (certificateAuthorityArn != null)
        'CertificateAuthorityArn': certificateAuthorityArn,
      if (checkCertificateRevocationStatus != null)
        'CheckCertificateRevocationStatus': checkCertificateRevocationStatus,
      if (scopes != null) 'Scopes': scopes,
      if (serverCertificates != null) 'ServerCertificates': serverCertificates,
    };
  }
}

/// Defines the actions to take on the SSL/TLS connection if the certificate
/// presented by the server in the connection has a revoked or unknown status.
///
/// @nodoc
class CheckCertificateRevocationStatusActions {
  /// Configures how Network Firewall processes traffic when it determines that
  /// the certificate presented by the server in the SSL/TLS connection has a
  /// revoked status.
  ///
  /// <ul>
  /// <li>
  /// <b>PASS</b> - Allow the connection to continue, and pass subsequent packets
  /// to the stateful engine for inspection.
  /// </li>
  /// <li>
  /// <b>DROP</b> - Network Firewall closes the connection and drops subsequent
  /// packets for that connection.
  /// </li>
  /// <li>
  /// <b>REJECT</b> - Network Firewall sends a TCP reject packet back to your
  /// client. The service closes the connection and drops subsequent packets for
  /// that connection. <code>REJECT</code> is available only for TCP traffic.
  /// </li>
  /// </ul>
  final RevocationCheckAction? revokedStatusAction;

  /// Configures how Network Firewall processes traffic when it determines that
  /// the certificate presented by the server in the SSL/TLS connection has an
  /// unknown status, or a status that cannot be determined for any other reason,
  /// including when the service is unable to connect to the OCSP and CRL
  /// endpoints for the certificate.
  ///
  /// <ul>
  /// <li>
  /// <b>PASS</b> - Allow the connection to continue, and pass subsequent packets
  /// to the stateful engine for inspection.
  /// </li>
  /// <li>
  /// <b>DROP</b> - Network Firewall closes the connection and drops subsequent
  /// packets for that connection.
  /// </li>
  /// <li>
  /// <b>REJECT</b> - Network Firewall sends a TCP reject packet back to your
  /// client. The service closes the connection and drops subsequent packets for
  /// that connection. <code>REJECT</code> is available only for TCP traffic.
  /// </li>
  /// </ul>
  final RevocationCheckAction? unknownStatusAction;

  CheckCertificateRevocationStatusActions({
    this.revokedStatusAction,
    this.unknownStatusAction,
  });

  factory CheckCertificateRevocationStatusActions.fromJson(
      Map<String, dynamic> json) {
    return CheckCertificateRevocationStatusActions(
      revokedStatusAction: (json['RevokedStatusAction'] as String?)
          ?.let(RevocationCheckAction.fromString),
      unknownStatusAction: (json['UnknownStatusAction'] as String?)
          ?.let(RevocationCheckAction.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final revokedStatusAction = this.revokedStatusAction;
    final unknownStatusAction = this.unknownStatusAction;
    return {
      if (revokedStatusAction != null)
        'RevokedStatusAction': revokedStatusAction.value,
      if (unknownStatusAction != null)
        'UnknownStatusAction': unknownStatusAction.value,
    };
  }
}

/// @nodoc
class RevocationCheckAction {
  static const pass = RevocationCheckAction._('PASS');
  static const drop = RevocationCheckAction._('DROP');
  static const reject = RevocationCheckAction._('REJECT');

  final String value;

  const RevocationCheckAction._(this.value);

  static const values = [pass, drop, reject];

  static RevocationCheckAction fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => RevocationCheckAction._(value));

  @override
  bool operator ==(other) =>
      other is RevocationCheckAction && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Settings that define the Secure Sockets Layer/Transport Layer Security
/// (SSL/TLS) traffic that Network Firewall should decrypt for inspection by the
/// stateful rule engine.
///
/// @nodoc
class ServerCertificateScope {
  /// The destination ports to decrypt for inspection, in Transmission Control
  /// Protocol (TCP) format. If not specified, this matches with any destination
  /// port.
  ///
  /// You can specify individual ports, for example <code>1994</code>, and you can
  /// specify port ranges, such as <code>1990:1994</code>.
  final List<PortRange>? destinationPorts;

  /// The destination IP addresses and address ranges to decrypt for inspection,
  /// in CIDR notation. If not specified, this matches with any destination
  /// address.
  final List<Address>? destinations;

  /// The protocols to inspect for, specified using the assigned internet protocol
  /// number (IANA) for each protocol. If not specified, this matches with any
  /// protocol.
  ///
  /// Network Firewall currently supports only TCP.
  final List<int>? protocols;

  /// The source ports to decrypt for inspection, in Transmission Control Protocol
  /// (TCP) format. If not specified, this matches with any source port.
  ///
  /// You can specify individual ports, for example <code>1994</code>, and you can
  /// specify port ranges, such as <code>1990:1994</code>.
  final List<PortRange>? sourcePorts;

  /// The source IP addresses and address ranges to decrypt for inspection, in
  /// CIDR notation. If not specified, this matches with any source address.
  final List<Address>? sources;

  ServerCertificateScope({
    this.destinationPorts,
    this.destinations,
    this.protocols,
    this.sourcePorts,
    this.sources,
  });

  factory ServerCertificateScope.fromJson(Map<String, dynamic> json) {
    return ServerCertificateScope(
      destinationPorts: (json['DestinationPorts'] as List?)
          ?.nonNulls
          .map((e) => PortRange.fromJson(e as Map<String, dynamic>))
          .toList(),
      destinations: (json['Destinations'] as List?)
          ?.nonNulls
          .map((e) => Address.fromJson(e as Map<String, dynamic>))
          .toList(),
      protocols:
          (json['Protocols'] as List?)?.nonNulls.map((e) => e as int).toList(),
      sourcePorts: (json['SourcePorts'] as List?)
          ?.nonNulls
          .map((e) => PortRange.fromJson(e as Map<String, dynamic>))
          .toList(),
      sources: (json['Sources'] as List?)
          ?.nonNulls
          .map((e) => Address.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final destinationPorts = this.destinationPorts;
    final destinations = this.destinations;
    final protocols = this.protocols;
    final sourcePorts = this.sourcePorts;
    final sources = this.sources;
    return {
      if (destinationPorts != null) 'DestinationPorts': destinationPorts,
      if (destinations != null) 'Destinations': destinations,
      if (protocols != null) 'Protocols': protocols,
      if (sourcePorts != null) 'SourcePorts': sourcePorts,
      if (sources != null) 'Sources': sources,
    };
  }
}

/// A single port range specification. This is used for source and destination
/// port ranges in the stateless rule <a>MatchAttributes</a>,
/// <code>SourcePorts</code>, and <code>DestinationPorts</code> settings.
///
/// @nodoc
class PortRange {
  /// The lower limit of the port range. This must be less than or equal to the
  /// <code>ToPort</code> specification.
  final int fromPort;

  /// The upper limit of the port range. This must be greater than or equal to the
  /// <code>FromPort</code> specification.
  final int toPort;

  PortRange({
    required this.fromPort,
    required this.toPort,
  });

  factory PortRange.fromJson(Map<String, dynamic> json) {
    return PortRange(
      fromPort: (json['FromPort'] as int?) ?? 0,
      toPort: (json['ToPort'] as int?) ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    final fromPort = this.fromPort;
    final toPort = this.toPort;
    return {
      'FromPort': fromPort,
      'ToPort': toPort,
    };
  }
}

/// A single IP address specification. This is used in the
/// <a>MatchAttributes</a> source and destination specifications.
///
/// @nodoc
class Address {
  /// Specify an IP address or a block of IP addresses in Classless Inter-Domain
  /// Routing (CIDR) notation. Network Firewall supports all address ranges for
  /// IPv4 and IPv6.
  ///
  /// Examples:
  ///
  /// <ul>
  /// <li>
  /// To configure Network Firewall to inspect for the IP address 192.0.2.44,
  /// specify <code>192.0.2.44/32</code>.
  /// </li>
  /// <li>
  /// To configure Network Firewall to inspect for IP addresses from 192.0.2.0 to
  /// 192.0.2.255, specify <code>192.0.2.0/24</code>.
  /// </li>
  /// <li>
  /// To configure Network Firewall to inspect for the IP address
  /// 1111:0000:0000:0000:0000:0000:0000:0111, specify
  /// <code>1111:0000:0000:0000:0000:0000:0000:0111/128</code>.
  /// </li>
  /// <li>
  /// To configure Network Firewall to inspect for IP addresses from
  /// 1111:0000:0000:0000:0000:0000:0000:0000 to
  /// 1111:0000:0000:0000:ffff:ffff:ffff:ffff, specify
  /// <code>1111:0000:0000:0000:0000:0000:0000:0000/64</code>.
  /// </li>
  /// </ul>
  /// For more information about CIDR notation, see the Wikipedia entry <a
  /// href="https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing">Classless
  /// Inter-Domain Routing</a>.
  final String addressDefinition;

  Address({
    required this.addressDefinition,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      addressDefinition: (json['AddressDefinition'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final addressDefinition = this.addressDefinition;
    return {
      'AddressDefinition': addressDefinition,
    };
  }
}

/// Any Certificate Manager (ACM) Secure Sockets Layer/Transport Layer Security
/// (SSL/TLS) server certificate that's associated with a
/// <a>ServerCertificateConfiguration</a>. Used in a
/// <a>TLSInspectionConfiguration</a> for inspection of inbound traffic to your
/// firewall. You must request or import a SSL/TLS certificate into ACM for each
/// domain Network Firewall needs to decrypt and inspect. Network Firewall uses
/// the SSL/TLS certificates to decrypt specified inbound SSL/TLS traffic going
/// to your firewall. For information about working with certificates in
/// Certificate Manager, see <a
/// href="https://docs.aws.amazon.com/acm/latest/userguide/gs-acm-request-public.html">Request
/// a public certificate </a> or <a
/// href="https://docs.aws.amazon.com/acm/latest/userguide/import-certificate.html">Importing
/// certificates</a> in the <i>Certificate Manager User Guide</i>.
///
/// @nodoc
class ServerCertificate {
  /// The Amazon Resource Name (ARN) of the Certificate Manager SSL/TLS server
  /// certificate that's used for inbound SSL/TLS inspection.
  final String? resourceArn;

  ServerCertificate({
    this.resourceArn,
  });

  factory ServerCertificate.fromJson(Map<String, dynamic> json) {
    return ServerCertificate(
      resourceArn: json['ResourceArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final resourceArn = this.resourceArn;
    return {
      if (resourceArn != null) 'ResourceArn': resourceArn,
    };
  }
}

/// The high-level properties of a rule group. This, along with the
/// <a>RuleGroup</a>, define the rule group. You can retrieve all objects for a
/// rule group by calling <a>DescribeRuleGroup</a>.
///
/// @nodoc
class RuleGroupResponse {
  /// The Amazon Resource Name (ARN) of the rule group.
  /// <note>
  /// If this response is for a create request that had <code>DryRun</code> set to
  /// <code>TRUE</code>, then this ARN is a placeholder that isn't attached to a
  /// valid resource.
  /// </note>
  final String ruleGroupArn;

  /// The unique identifier for the rule group.
  final String ruleGroupId;

  /// The descriptive name of the rule group. You can't change the name of a rule
  /// group after you create it.
  final String ruleGroupName;

  /// The list of analysis results for <code>AnalyzeRuleGroup</code>. If you set
  /// <code>AnalyzeRuleGroup</code> to <code>TRUE</code> in
  /// <a>CreateRuleGroup</a>, <a>UpdateRuleGroup</a>, or <a>DescribeRuleGroup</a>,
  /// Network Firewall analyzes the rule group and identifies the rules that might
  /// adversely effect your firewall's functionality. For example, if Network
  /// Firewall detects a rule that's routing traffic asymmetrically, which impacts
  /// the service's ability to properly process traffic, the service includes the
  /// rule in the list of analysis results.
  final List<AnalysisResult>? analysisResults;

  /// The maximum operating resources that this rule group can use. Rule group
  /// capacity is fixed at creation. When you update a rule group, you are limited
  /// to this capacity. When you reference a rule group from a firewall policy,
  /// Network Firewall reserves this capacity for the rule group.
  ///
  /// You can retrieve the capacity that would be required for a rule group before
  /// you create the rule group by calling <a>CreateRuleGroup</a> with
  /// <code>DryRun</code> set to <code>TRUE</code>.
  final int? capacity;

  /// The number of capacity units currently consumed by the rule group rules.
  final int? consumedCapacity;

  /// A description of the rule group.
  final String? description;

  /// A complex type that contains the Amazon Web Services KMS encryption
  /// configuration settings for your rule group.
  final EncryptionConfiguration? encryptionConfiguration;

  /// The last time that the rule group was changed.
  final DateTime? lastModifiedTime;

  /// The number of firewall policies that use this rule group.
  final int? numberOfAssociations;

  /// Detailed information about the current status of a rule group.
  final ResourceStatus? ruleGroupStatus;

  /// The Amazon Resource Name (ARN) of the Amazon Simple Notification Service SNS
  /// topic that's used to record changes to the managed rule group. You can
  /// subscribe to the SNS topic to receive notifications when the managed rule
  /// group is modified, such as for new versions and for version expiration. For
  /// more information, see the <a
  /// href="https://docs.aws.amazon.com/sns/latest/dg/welcome.html">Amazon Simple
  /// Notification Service Developer Guide.</a>.
  final String? snsTopic;

  /// A complex type that contains metadata about the rule group that your own
  /// rule group is copied from. You can use the metadata to track the version
  /// updates made to the originating rule group.
  final SourceMetadata? sourceMetadata;

  /// A complex type containing the currently selected rule option fields that
  /// will be displayed for rule summarization returned by
  /// <a>DescribeRuleGroupSummary</a>.
  ///
  /// <ul>
  /// <li>
  /// The <code>RuleOptions</code> specified in <a>SummaryConfiguration</a>
  /// </li>
  /// <li>
  /// Rule metadata organization preferences
  /// </li>
  /// </ul>
  final SummaryConfiguration? summaryConfiguration;

  /// The key:value pairs to associate with the resource.
  final List<Tag>? tags;

  /// Indicates whether the rule group is stateless or stateful. If the rule group
  /// is stateless, it contains stateless rules. If it is stateful, it contains
  /// stateful rules.
  final RuleGroupType? type;

  RuleGroupResponse({
    required this.ruleGroupArn,
    required this.ruleGroupId,
    required this.ruleGroupName,
    this.analysisResults,
    this.capacity,
    this.consumedCapacity,
    this.description,
    this.encryptionConfiguration,
    this.lastModifiedTime,
    this.numberOfAssociations,
    this.ruleGroupStatus,
    this.snsTopic,
    this.sourceMetadata,
    this.summaryConfiguration,
    this.tags,
    this.type,
  });

  factory RuleGroupResponse.fromJson(Map<String, dynamic> json) {
    return RuleGroupResponse(
      ruleGroupArn: (json['RuleGroupArn'] as String?) ?? '',
      ruleGroupId: (json['RuleGroupId'] as String?) ?? '',
      ruleGroupName: (json['RuleGroupName'] as String?) ?? '',
      analysisResults: (json['AnalysisResults'] as List?)
          ?.nonNulls
          .map((e) => AnalysisResult.fromJson(e as Map<String, dynamic>))
          .toList(),
      capacity: json['Capacity'] as int?,
      consumedCapacity: json['ConsumedCapacity'] as int?,
      description: json['Description'] as String?,
      encryptionConfiguration: json['EncryptionConfiguration'] != null
          ? EncryptionConfiguration.fromJson(
              json['EncryptionConfiguration'] as Map<String, dynamic>)
          : null,
      lastModifiedTime: timeStampFromJson(json['LastModifiedTime']),
      numberOfAssociations: json['NumberOfAssociations'] as int?,
      ruleGroupStatus:
          (json['RuleGroupStatus'] as String?)?.let(ResourceStatus.fromString),
      snsTopic: json['SnsTopic'] as String?,
      sourceMetadata: json['SourceMetadata'] != null
          ? SourceMetadata.fromJson(
              json['SourceMetadata'] as Map<String, dynamic>)
          : null,
      summaryConfiguration: json['SummaryConfiguration'] != null
          ? SummaryConfiguration.fromJson(
              json['SummaryConfiguration'] as Map<String, dynamic>)
          : null,
      tags: (json['Tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
      type: (json['Type'] as String?)?.let(RuleGroupType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final ruleGroupArn = this.ruleGroupArn;
    final ruleGroupId = this.ruleGroupId;
    final ruleGroupName = this.ruleGroupName;
    final analysisResults = this.analysisResults;
    final capacity = this.capacity;
    final consumedCapacity = this.consumedCapacity;
    final description = this.description;
    final encryptionConfiguration = this.encryptionConfiguration;
    final lastModifiedTime = this.lastModifiedTime;
    final numberOfAssociations = this.numberOfAssociations;
    final ruleGroupStatus = this.ruleGroupStatus;
    final snsTopic = this.snsTopic;
    final sourceMetadata = this.sourceMetadata;
    final summaryConfiguration = this.summaryConfiguration;
    final tags = this.tags;
    final type = this.type;
    return {
      'RuleGroupArn': ruleGroupArn,
      'RuleGroupId': ruleGroupId,
      'RuleGroupName': ruleGroupName,
      if (analysisResults != null) 'AnalysisResults': analysisResults,
      if (capacity != null) 'Capacity': capacity,
      if (consumedCapacity != null) 'ConsumedCapacity': consumedCapacity,
      if (description != null) 'Description': description,
      if (encryptionConfiguration != null)
        'EncryptionConfiguration': encryptionConfiguration,
      if (lastModifiedTime != null)
        'LastModifiedTime': unixTimestampToJson(lastModifiedTime),
      if (numberOfAssociations != null)
        'NumberOfAssociations': numberOfAssociations,
      if (ruleGroupStatus != null) 'RuleGroupStatus': ruleGroupStatus.value,
      if (snsTopic != null) 'SnsTopic': snsTopic,
      if (sourceMetadata != null) 'SourceMetadata': sourceMetadata,
      if (summaryConfiguration != null)
        'SummaryConfiguration': summaryConfiguration,
      if (tags != null) 'Tags': tags,
      if (type != null) 'Type': type.value,
    };
  }
}

/// @nodoc
class RuleGroupType {
  static const stateless = RuleGroupType._('STATELESS');
  static const stateful = RuleGroupType._('STATEFUL');
  static const statefulDomain = RuleGroupType._('STATEFUL_DOMAIN');

  final String value;

  const RuleGroupType._(this.value);

  static const values = [stateless, stateful, statefulDomain];

  static RuleGroupType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => RuleGroupType._(value));

  @override
  bool operator ==(other) => other is RuleGroupType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// High-level information about the managed rule group that your own rule group
/// is copied from. You can use the the metadata to track version updates made
/// to the originating rule group. You can retrieve all objects for a rule group
/// by calling <a
/// href="https://docs.aws.amazon.com/network-firewall/latest/APIReference/API_DescribeRuleGroup.html">DescribeRuleGroup</a>.
///
/// @nodoc
class SourceMetadata {
  /// The Amazon Resource Name (ARN) of the rule group that your own rule group is
  /// copied from.
  final String? sourceArn;

  /// The update token of the Amazon Web Services managed rule group that your own
  /// rule group is copied from. To determine the update token for the managed
  /// rule group, call <a
  /// href="https://docs.aws.amazon.com/network-firewall/latest/APIReference/API_DescribeRuleGroup.html#networkfirewall-DescribeRuleGroup-response-UpdateToken">DescribeRuleGroup</a>.
  final String? sourceUpdateToken;

  SourceMetadata({
    this.sourceArn,
    this.sourceUpdateToken,
  });

  factory SourceMetadata.fromJson(Map<String, dynamic> json) {
    return SourceMetadata(
      sourceArn: json['SourceArn'] as String?,
      sourceUpdateToken: json['SourceUpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final sourceArn = this.sourceArn;
    final sourceUpdateToken = this.sourceUpdateToken;
    return {
      if (sourceArn != null) 'SourceArn': sourceArn,
      if (sourceUpdateToken != null) 'SourceUpdateToken': sourceUpdateToken,
    };
  }
}

/// A complex type that specifies which Suricata rule metadata fields to use
/// when displaying threat information. Contains:
///
/// <ul>
/// <li>
/// <code>RuleOptions</code> - The Suricata rule options fields to extract and
/// display
/// </li>
/// </ul>
/// These settings affect how threat information appears in both the console and
/// API responses. Summaries are available for rule groups you manage and for
/// active threat defense Amazon Web Services managed rule groups.
///
/// @nodoc
class SummaryConfiguration {
  /// Specifies the selected rule options returned by
  /// <a>DescribeRuleGroupSummary</a>.
  final List<SummaryRuleOption>? ruleOptions;

  SummaryConfiguration({
    this.ruleOptions,
  });

  factory SummaryConfiguration.fromJson(Map<String, dynamic> json) {
    return SummaryConfiguration(
      ruleOptions: (json['RuleOptions'] as List?)
          ?.nonNulls
          .map((e) => SummaryRuleOption.fromString((e as String)))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final ruleOptions = this.ruleOptions;
    return {
      if (ruleOptions != null)
        'RuleOptions': ruleOptions.map((e) => e.value).toList(),
    };
  }
}

/// @nodoc
class SummaryRuleOption {
  static const sid = SummaryRuleOption._('SID');
  static const msg = SummaryRuleOption._('MSG');
  static const metadata = SummaryRuleOption._('METADATA');

  final String value;

  const SummaryRuleOption._(this.value);

  static const values = [sid, msg, metadata];

  static SummaryRuleOption fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => SummaryRuleOption._(value));

  @override
  bool operator ==(other) => other is SummaryRuleOption && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The analysis result for Network Firewall's stateless rule group analyzer.
/// Every time you call <a>CreateRuleGroup</a>, <a>UpdateRuleGroup</a>, or
/// <a>DescribeRuleGroup</a> on a stateless rule group, Network Firewall
/// analyzes the stateless rule groups in your account and identifies the rules
/// that might adversely effect your firewall's functionality. For example, if
/// Network Firewall detects a rule that's routing traffic asymmetrically, which
/// impacts the service's ability to properly process traffic, the service
/// includes the rule in a list of analysis results.
///
/// The <code>AnalysisResult</code> data type is not related to traffic analysis
/// reports you generate using <a>StartAnalysisReport</a>. For information on
/// traffic analysis report results, see <a>AnalysisTypeReportResult</a>.
///
/// @nodoc
class AnalysisResult {
  /// Provides analysis details for the identified rule.
  final String? analysisDetail;

  /// The priority number of the stateless rules identified in the analysis.
  final List<String>? identifiedRuleIds;

  /// The types of rule configurations that Network Firewall analyzes your rule
  /// groups for. Network Firewall analyzes stateless rule groups for the
  /// following types of rule configurations:
  ///
  /// <ul>
  /// <li>
  /// <code>STATELESS_RULE_FORWARDING_ASYMMETRICALLY</code>
  ///
  /// Cause: One or more stateless rules with the action <code>pass</code> or
  /// <code>forward</code> are forwarding traffic asymmetrically. Specifically,
  /// the rule's set of source IP addresses or their associated port numbers,
  /// don't match the set of destination IP addresses or their associated port
  /// numbers.
  ///
  /// To mitigate: Make sure that there's an existing return path. For example, if
  /// the rule allows traffic from source 10.1.0.0/24 to destination 20.1.0.0/24,
  /// you should allow return traffic from source 20.1.0.0/24 to destination
  /// 10.1.0.0/24.
  /// </li>
  /// <li>
  /// <code>STATELESS_RULE_CONTAINS_TCP_FLAGS</code>
  ///
  /// Cause: At least one stateless rule with the action <code>pass</code>
  /// or<code>forward</code> contains TCP flags that are inconsistent in the
  /// forward and return directions.
  ///
  /// To mitigate: Prevent asymmetric routing issues caused by TCP flags by
  /// following these actions:
  ///
  /// <ul>
  /// <li>
  /// Remove unnecessary TCP flag inspections from the rules.
  /// </li>
  /// <li>
  /// If you need to inspect TCP flags, check that the rules correctly account for
  /// changes in TCP flags throughout the TCP connection cycle, for example
  /// <code>SYN</code> and <code>ACK</code> flags used in a 3-way TCP handshake.
  /// </li>
  /// </ul> </li>
  /// </ul>
  final IdentifiedType? identifiedType;

  AnalysisResult({
    this.analysisDetail,
    this.identifiedRuleIds,
    this.identifiedType,
  });

  factory AnalysisResult.fromJson(Map<String, dynamic> json) {
    return AnalysisResult(
      analysisDetail: json['AnalysisDetail'] as String?,
      identifiedRuleIds: (json['IdentifiedRuleIds'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      identifiedType:
          (json['IdentifiedType'] as String?)?.let(IdentifiedType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final analysisDetail = this.analysisDetail;
    final identifiedRuleIds = this.identifiedRuleIds;
    final identifiedType = this.identifiedType;
    return {
      if (analysisDetail != null) 'AnalysisDetail': analysisDetail,
      if (identifiedRuleIds != null) 'IdentifiedRuleIds': identifiedRuleIds,
      if (identifiedType != null) 'IdentifiedType': identifiedType.value,
    };
  }
}

/// @nodoc
class IdentifiedType {
  static const statelessRuleForwardingAsymmetrically =
      IdentifiedType._('STATELESS_RULE_FORWARDING_ASYMMETRICALLY');
  static const statelessRuleContainsTcpFlags =
      IdentifiedType._('STATELESS_RULE_CONTAINS_TCP_FLAGS');

  final String value;

  const IdentifiedType._(this.value);

  static const values = [
    statelessRuleForwardingAsymmetrically,
    statelessRuleContainsTcpFlags
  ];

  static IdentifiedType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => IdentifiedType._(value));

  @override
  bool operator ==(other) => other is IdentifiedType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The object that defines the rules in a rule group. This, along with
/// <a>RuleGroupResponse</a>, define the rule group. You can retrieve all
/// objects for a rule group by calling <a>DescribeRuleGroup</a>.
///
/// Network Firewall uses a rule group to inspect and control network traffic.
/// You define stateless rule groups to inspect individual packets and you
/// define stateful rule groups to inspect packets in the context of their
/// traffic flow.
///
/// To use a rule group, you include it by reference in an Network Firewall
/// firewall policy, then you use the policy in a firewall. You can reference a
/// rule group from more than one firewall policy, and you can use a firewall
/// policy in more than one firewall.
///
/// @nodoc
class RuleGroup {
  /// The stateful rules or stateless rules for the rule group.
  final RulesSource rulesSource;

  /// The list of a rule group's reference sets.
  final ReferenceSets? referenceSets;

  /// Settings that are available for use in the rules in the rule group. You can
  /// only use these for stateful rule groups.
  final RuleVariables? ruleVariables;

  /// Additional options governing how Network Firewall handles stateful rules.
  /// The policies where you use your stateful rule group must have stateful rule
  /// options settings that are compatible with these settings. Some limitations
  /// apply; for more information, see <a
  /// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/suricata-limitations-caveats.html">Strict
  /// evaluation order</a> in the <i>Network Firewall Developer Guide</i>.
  final StatefulRuleOptions? statefulRuleOptions;

  RuleGroup({
    required this.rulesSource,
    this.referenceSets,
    this.ruleVariables,
    this.statefulRuleOptions,
  });

  factory RuleGroup.fromJson(Map<String, dynamic> json) {
    return RuleGroup(
      rulesSource: RulesSource.fromJson(
          (json['RulesSource'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      referenceSets: json['ReferenceSets'] != null
          ? ReferenceSets.fromJson(
              json['ReferenceSets'] as Map<String, dynamic>)
          : null,
      ruleVariables: json['RuleVariables'] != null
          ? RuleVariables.fromJson(
              json['RuleVariables'] as Map<String, dynamic>)
          : null,
      statefulRuleOptions: json['StatefulRuleOptions'] != null
          ? StatefulRuleOptions.fromJson(
              json['StatefulRuleOptions'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final rulesSource = this.rulesSource;
    final referenceSets = this.referenceSets;
    final ruleVariables = this.ruleVariables;
    final statefulRuleOptions = this.statefulRuleOptions;
    return {
      'RulesSource': rulesSource,
      if (referenceSets != null) 'ReferenceSets': referenceSets,
      if (ruleVariables != null) 'RuleVariables': ruleVariables,
      if (statefulRuleOptions != null)
        'StatefulRuleOptions': statefulRuleOptions,
    };
  }
}

/// Settings that are available for use in the rules in the <a>RuleGroup</a>
/// where this is defined. See <a>CreateRuleGroup</a> or <a>UpdateRuleGroup</a>
/// for usage.
///
/// @nodoc
class RuleVariables {
  /// A list of IP addresses and address ranges, in CIDR notation.
  final Map<String, IPSet>? iPSets;

  /// A list of port ranges.
  final Map<String, PortSet>? portSets;

  RuleVariables({
    this.iPSets,
    this.portSets,
  });

  factory RuleVariables.fromJson(Map<String, dynamic> json) {
    return RuleVariables(
      iPSets: (json['IPSets'] as Map<String, dynamic>?)?.map(
          (k, e) => MapEntry(k, IPSet.fromJson(e as Map<String, dynamic>))),
      portSets: (json['PortSets'] as Map<String, dynamic>?)?.map(
          (k, e) => MapEntry(k, PortSet.fromJson(e as Map<String, dynamic>))),
    );
  }

  Map<String, dynamic> toJson() {
    final iPSets = this.iPSets;
    final portSets = this.portSets;
    return {
      if (iPSets != null) 'IPSets': iPSets,
      if (portSets != null) 'PortSets': portSets,
    };
  }
}

/// Contains a set of IP set references.
///
/// @nodoc
class ReferenceSets {
  /// The list of IP set references.
  final Map<String, IPSetReference>? iPSetReferences;

  ReferenceSets({
    this.iPSetReferences,
  });

  factory ReferenceSets.fromJson(Map<String, dynamic> json) {
    return ReferenceSets(
      iPSetReferences: (json['IPSetReferences'] as Map<String, dynamic>?)?.map(
          (k, e) =>
              MapEntry(k, IPSetReference.fromJson(e as Map<String, dynamic>))),
    );
  }

  Map<String, dynamic> toJson() {
    final iPSetReferences = this.iPSetReferences;
    return {
      if (iPSetReferences != null) 'IPSetReferences': iPSetReferences,
    };
  }
}

/// The stateless or stateful rules definitions for use in a single rule group.
/// Each rule group requires a single <code>RulesSource</code>. You can use an
/// instance of this for either stateless rules or stateful rules.
///
/// @nodoc
class RulesSource {
  /// Stateful inspection criteria for a domain list rule group.
  final RulesSourceList? rulesSourceList;

  /// Stateful inspection criteria, provided in Suricata compatible rules.
  /// Suricata is an open-source threat detection framework that includes a
  /// standard rule-based language for network traffic inspection.
  ///
  /// These rules contain the inspection criteria and the action to take for
  /// traffic that matches the criteria, so this type of rule group doesn't have a
  /// separate action setting.
  /// <note>
  /// You can't use the <code>priority</code> keyword if the
  /// <code>RuleOrder</code> option in <a>StatefulRuleOptions</a> is set to
  /// <code>STRICT_ORDER</code>.
  /// </note>
  final String? rulesString;

  /// An array of individual stateful rules inspection criteria to be used
  /// together in a stateful rule group. Use this option to specify simple
  /// Suricata rules with protocol, source and destination, ports, direction, and
  /// rule options. For information about the Suricata <code>Rules</code> format,
  /// see <a
  /// href="https://suricata.readthedocs.io/en/suricata-7.0.8/rules/intro.html">Rules
  /// Format</a>.
  final List<StatefulRule>? statefulRules;

  /// Stateless inspection criteria to be used in a stateless rule group.
  final StatelessRulesAndCustomActions? statelessRulesAndCustomActions;

  RulesSource({
    this.rulesSourceList,
    this.rulesString,
    this.statefulRules,
    this.statelessRulesAndCustomActions,
  });

  factory RulesSource.fromJson(Map<String, dynamic> json) {
    return RulesSource(
      rulesSourceList: json['RulesSourceList'] != null
          ? RulesSourceList.fromJson(
              json['RulesSourceList'] as Map<String, dynamic>)
          : null,
      rulesString: json['RulesString'] as String?,
      statefulRules: (json['StatefulRules'] as List?)
          ?.nonNulls
          .map((e) => StatefulRule.fromJson(e as Map<String, dynamic>))
          .toList(),
      statelessRulesAndCustomActions: json['StatelessRulesAndCustomActions'] !=
              null
          ? StatelessRulesAndCustomActions.fromJson(
              json['StatelessRulesAndCustomActions'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final rulesSourceList = this.rulesSourceList;
    final rulesString = this.rulesString;
    final statefulRules = this.statefulRules;
    final statelessRulesAndCustomActions = this.statelessRulesAndCustomActions;
    return {
      if (rulesSourceList != null) 'RulesSourceList': rulesSourceList,
      if (rulesString != null) 'RulesString': rulesString,
      if (statefulRules != null) 'StatefulRules': statefulRules,
      if (statelessRulesAndCustomActions != null)
        'StatelessRulesAndCustomActions': statelessRulesAndCustomActions,
    };
  }
}

/// Additional options governing how Network Firewall handles the rule group.
/// You can only use these for stateful rule groups.
///
/// @nodoc
class StatefulRuleOptions {
  /// Indicates how to manage the order of the rule evaluation for the rule group.
  /// <code>DEFAULT_ACTION_ORDER</code> is the default behavior. Stateful rules
  /// are provided to the rule engine as Suricata compatible strings, and Suricata
  /// evaluates them based on certain settings. For more information, see <a
  /// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/suricata-rule-evaluation-order.html">Evaluation
  /// order for stateful rules</a> in the <i>Network Firewall Developer Guide</i>.
  final RuleOrder? ruleOrder;

  StatefulRuleOptions({
    this.ruleOrder,
  });

  factory StatefulRuleOptions.fromJson(Map<String, dynamic> json) {
    return StatefulRuleOptions(
      ruleOrder: (json['RuleOrder'] as String?)?.let(RuleOrder.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final ruleOrder = this.ruleOrder;
    return {
      if (ruleOrder != null) 'RuleOrder': ruleOrder.value,
    };
  }
}

/// @nodoc
class RuleOrder {
  static const defaultActionOrder = RuleOrder._('DEFAULT_ACTION_ORDER');
  static const strictOrder = RuleOrder._('STRICT_ORDER');

  final String value;

  const RuleOrder._(this.value);

  static const values = [defaultActionOrder, strictOrder];

  static RuleOrder fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => RuleOrder._(value));

  @override
  bool operator ==(other) => other is RuleOrder && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Stateful inspection criteria for a domain list rule group.
///
/// For HTTPS traffic, domain filtering is SNI-based. It uses the server name
/// indicator extension of the TLS handshake.
///
/// By default, Network Firewall domain list inspection only includes traffic
/// coming from the VPC where you deploy the firewall. To inspect traffic from
/// IP addresses outside of the deployment VPC, you set the
/// <code>HOME_NET</code> rule variable to include the CIDR range of the
/// deployment VPC plus the other CIDR ranges. For more information, see
/// <a>RuleVariables</a> in this guide and <a
/// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/stateful-rule-groups-domain-names.html">Stateful
/// domain list rule groups in Network Firewall</a> in the <i>Network Firewall
/// Developer Guide</i>.
///
/// @nodoc
class RulesSourceList {
  /// Whether you want to apply allow, reject, alert, or drop behavior to the
  /// domains in your target list.
  /// <note>
  /// When logging is enabled and you choose Alert, traffic that matches the
  /// domain specifications generates an alert in the firewall's logs. Then,
  /// traffic either passes, is rejected, or drops based on other rules in the
  /// firewall policy.
  /// </note>
  final GeneratedRulesType generatedRulesType;

  /// The protocols you want to inspect. Specify <code>TLS_SNI</code> for
  /// <code>HTTPS</code>. Specify <code>HTTP_HOST</code> for <code>HTTP</code>.
  /// You can specify either or both.
  final List<TargetType> targetTypes;

  /// The domains that you want to inspect for in your traffic flows. Valid domain
  /// specifications are the following:
  ///
  /// <ul>
  /// <li>
  /// Explicit names. For example, <code>abc.example.com</code> matches only the
  /// domain <code>abc.example.com</code>.
  /// </li>
  /// <li>
  /// Names that use a domain wildcard, which you indicate with an initial
  /// '<code>.</code>'. For example,<code>.example.com</code> matches
  /// <code>example.com</code> and matches all subdomains of
  /// <code>example.com</code>, such as <code>abc.example.com</code> and
  /// <code>www.example.com</code>.
  /// </li>
  /// </ul>
  final List<String> targets;

  RulesSourceList({
    required this.generatedRulesType,
    required this.targetTypes,
    required this.targets,
  });

  factory RulesSourceList.fromJson(Map<String, dynamic> json) {
    return RulesSourceList(
      generatedRulesType: GeneratedRulesType.fromString(
          (json['GeneratedRulesType'] as String?) ?? ''),
      targetTypes: ((json['TargetTypes'] as List?) ?? const [])
          .nonNulls
          .map((e) => TargetType.fromString((e as String)))
          .toList(),
      targets: ((json['Targets'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final generatedRulesType = this.generatedRulesType;
    final targetTypes = this.targetTypes;
    final targets = this.targets;
    return {
      'GeneratedRulesType': generatedRulesType.value,
      'TargetTypes': targetTypes.map((e) => e.value).toList(),
      'Targets': targets,
    };
  }
}

/// Stateless inspection criteria. Each stateless rule group uses exactly one of
/// these data types to define its stateless rules.
///
/// @nodoc
class StatelessRulesAndCustomActions {
  /// Defines the set of stateless rules for use in a stateless rule group.
  final List<StatelessRule> statelessRules;

  /// Defines an array of individual custom action definitions that are available
  /// for use by the stateless rules in this
  /// <code>StatelessRulesAndCustomActions</code> specification. You name each
  /// custom action that you define, and then you can use it by name in your
  /// <a>StatelessRule</a> <a>RuleDefinition</a> <code>Actions</code>
  /// specification.
  final List<CustomAction>? customActions;

  StatelessRulesAndCustomActions({
    required this.statelessRules,
    this.customActions,
  });

  factory StatelessRulesAndCustomActions.fromJson(Map<String, dynamic> json) {
    return StatelessRulesAndCustomActions(
      statelessRules: ((json['StatelessRules'] as List?) ?? const [])
          .nonNulls
          .map((e) => StatelessRule.fromJson(e as Map<String, dynamic>))
          .toList(),
      customActions: (json['CustomActions'] as List?)
          ?.nonNulls
          .map((e) => CustomAction.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final statelessRules = this.statelessRules;
    final customActions = this.customActions;
    return {
      'StatelessRules': statelessRules,
      if (customActions != null) 'CustomActions': customActions,
    };
  }
}

/// An optional, non-standard action to use for stateless packet handling. You
/// can define this in addition to the standard action that you must specify.
///
/// You define and name the custom actions that you want to be able to use, and
/// then you reference them by name in your actions settings.
///
/// You can use custom actions in the following places:
///
/// <ul>
/// <li>
/// In a rule group's <a>StatelessRulesAndCustomActions</a> specification. The
/// custom actions are available for use by name inside the
/// <code>StatelessRulesAndCustomActions</code> where you define them. You can
/// use them for your stateless rule actions to specify what to do with a packet
/// that matches the rule's match attributes.
/// </li>
/// <li>
/// In a <a>FirewallPolicy</a> specification, in
/// <code>StatelessCustomActions</code>. The custom actions are available for
/// use inside the policy where you define them. You can use them for the
/// policy's default stateless actions settings to specify what to do with
/// packets that don't match any of the policy's stateless rules.
/// </li>
/// </ul>
///
/// @nodoc
class CustomAction {
  /// The custom action associated with the action name.
  final ActionDefinition actionDefinition;

  /// The descriptive name of the custom action. You can't change the name of a
  /// custom action after you create it.
  final String actionName;

  CustomAction({
    required this.actionDefinition,
    required this.actionName,
  });

  factory CustomAction.fromJson(Map<String, dynamic> json) {
    return CustomAction(
      actionDefinition: ActionDefinition.fromJson(
          (json['ActionDefinition'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      actionName: (json['ActionName'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final actionDefinition = this.actionDefinition;
    final actionName = this.actionName;
    return {
      'ActionDefinition': actionDefinition,
      'ActionName': actionName,
    };
  }
}

/// A custom action to use in stateless rule actions settings. This is used in
/// <a>CustomAction</a>.
///
/// @nodoc
class ActionDefinition {
  /// Stateless inspection criteria that publishes the specified metrics to Amazon
  /// CloudWatch for the matching packet. This setting defines a CloudWatch
  /// dimension value to be published.
  ///
  /// You can pair this custom action with any of the standard stateless rule
  /// actions. For example, you could pair this in a rule action with the standard
  /// action that forwards the packet for stateful inspection. Then, when a packet
  /// matches the rule, Network Firewall publishes metrics for the packet and
  /// forwards it.
  final PublishMetricAction? publishMetricAction;

  ActionDefinition({
    this.publishMetricAction,
  });

  factory ActionDefinition.fromJson(Map<String, dynamic> json) {
    return ActionDefinition(
      publishMetricAction: json['PublishMetricAction'] != null
          ? PublishMetricAction.fromJson(
              json['PublishMetricAction'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final publishMetricAction = this.publishMetricAction;
    return {
      if (publishMetricAction != null)
        'PublishMetricAction': publishMetricAction,
    };
  }
}

/// Stateless inspection criteria that publishes the specified metrics to Amazon
/// CloudWatch for the matching packet. This setting defines a CloudWatch
/// dimension value to be published.
///
/// @nodoc
class PublishMetricAction {
  ///
  final List<Dimension> dimensions;

  PublishMetricAction({
    required this.dimensions,
  });

  factory PublishMetricAction.fromJson(Map<String, dynamic> json) {
    return PublishMetricAction(
      dimensions: ((json['Dimensions'] as List?) ?? const [])
          .nonNulls
          .map((e) => Dimension.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final dimensions = this.dimensions;
    return {
      'Dimensions': dimensions,
    };
  }
}

/// The value to use in an Amazon CloudWatch custom metric dimension. This is
/// used in the <code>PublishMetrics</code> <a>CustomAction</a>. A CloudWatch
/// custom metric dimension is a name/value pair that's part of the identity of
/// a metric.
///
/// Network Firewall sets the dimension name to <code>CustomAction</code> and
/// you provide the dimension value.
///
/// For more information about CloudWatch custom metric dimensions, see <a
/// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/publishingMetrics.html#usingDimensions">Publishing
/// Custom Metrics</a> in the <a
/// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/WhatIsCloudWatch.html">Amazon
/// CloudWatch User Guide</a>.
///
/// @nodoc
class Dimension {
  /// The value to use in the custom metric dimension.
  final String value;

  Dimension({
    required this.value,
  });

  factory Dimension.fromJson(Map<String, dynamic> json) {
    return Dimension(
      value: (json['Value'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final value = this.value;
    return {
      'Value': value,
    };
  }
}

/// A single stateless rule. This is used in
/// <a>StatelessRulesAndCustomActions</a>.
///
/// @nodoc
class StatelessRule {
  /// Indicates the order in which to run this rule relative to all of the rules
  /// that are defined for a stateless rule group. Network Firewall evaluates the
  /// rules in a rule group starting with the lowest priority setting. You must
  /// ensure that the priority settings are unique for the rule group.
  ///
  /// Each stateless rule group uses exactly one
  /// <code>StatelessRulesAndCustomActions</code> object, and each
  /// <code>StatelessRulesAndCustomActions</code> contains exactly one
  /// <code>StatelessRules</code> object. To ensure unique priority settings for
  /// your rule groups, set unique priorities for the stateless rules that you
  /// define inside any single <code>StatelessRules</code> object.
  ///
  /// You can change the priority settings of your rules at any time. To make it
  /// easier to insert rules later, number them so there's a wide range in
  /// between, for example use 100, 200, and so on.
  final int priority;

  /// Defines the stateless 5-tuple packet inspection criteria and the action to
  /// take on a packet that matches the criteria.
  final RuleDefinition ruleDefinition;

  StatelessRule({
    required this.priority,
    required this.ruleDefinition,
  });

  factory StatelessRule.fromJson(Map<String, dynamic> json) {
    return StatelessRule(
      priority: (json['Priority'] as int?) ?? 0,
      ruleDefinition: RuleDefinition.fromJson(
          (json['RuleDefinition'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final priority = this.priority;
    final ruleDefinition = this.ruleDefinition;
    return {
      'Priority': priority,
      'RuleDefinition': ruleDefinition,
    };
  }
}

/// The inspection criteria and action for a single stateless rule. Network
/// Firewall inspects each packet for the specified matching criteria. When a
/// packet matches the criteria, Network Firewall performs the rule's actions on
/// the packet.
///
/// @nodoc
class RuleDefinition {
  /// The actions to take on a packet that matches one of the stateless rule
  /// definition's match attributes. You must specify a standard action and you
  /// can add custom actions.
  /// <note>
  /// Network Firewall only forwards a packet for stateful rule inspection if you
  /// specify <code>aws:forward_to_sfe</code> for a rule that the packet matches,
  /// or if the packet doesn't match any stateless rule and you specify
  /// <code>aws:forward_to_sfe</code> for the <code>StatelessDefaultActions</code>
  /// setting for the <a>FirewallPolicy</a>.
  /// </note>
  /// For every rule, you must specify exactly one of the following standard
  /// actions.
  ///
  /// <ul>
  /// <li>
  /// <b>aws:pass</b> - Discontinues all inspection of the packet and permits it
  /// to go to its intended destination.
  /// </li>
  /// <li>
  /// <b>aws:drop</b> - Discontinues all inspection of the packet and blocks it
  /// from going to its intended destination.
  /// </li>
  /// <li>
  /// <b>aws:forward_to_sfe</b> - Discontinues stateless inspection of the packet
  /// and forwards it to the stateful rule engine for inspection.
  /// </li>
  /// </ul>
  /// Additionally, you can specify a custom action. To do this, you define a
  /// custom action by name and type, then provide the name you've assigned to the
  /// action in this <code>Actions</code> setting. For information about the
  /// options, see <a>CustomAction</a>.
  ///
  /// To provide more than one action in this setting, separate the settings with
  /// a comma. For example, if you have a custom <code>PublishMetrics</code>
  /// action that you've named <code>MyMetricsAction</code>, then you could
  /// specify the standard action <code>aws:pass</code> and the custom action with
  /// <code>\[“aws:pass”, “MyMetricsAction”\]</code>.
  final List<String> actions;

  /// Criteria for Network Firewall to use to inspect an individual packet in
  /// stateless rule inspection. Each match attributes set can include one or more
  /// items such as IP address, CIDR range, port number, protocol, and TCP flags.
  final MatchAttributes matchAttributes;

  RuleDefinition({
    required this.actions,
    required this.matchAttributes,
  });

  factory RuleDefinition.fromJson(Map<String, dynamic> json) {
    return RuleDefinition(
      actions: ((json['Actions'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
      matchAttributes: MatchAttributes.fromJson(
          (json['MatchAttributes'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final actions = this.actions;
    final matchAttributes = this.matchAttributes;
    return {
      'Actions': actions,
      'MatchAttributes': matchAttributes,
    };
  }
}

/// Criteria for Network Firewall to use to inspect an individual packet in
/// stateless rule inspection. Each match attributes set can include one or more
/// items such as IP address, CIDR range, port number, protocol, and TCP flags.
///
/// @nodoc
class MatchAttributes {
  /// The destination port to inspect for. You can specify an individual port, for
  /// example <code>1994</code> and you can specify a port range, for example
  /// <code>1990:1994</code>. To match with any port, specify <code>ANY</code>.
  ///
  /// This setting is only used for protocols 6 (TCP) and 17 (UDP).
  final List<PortRange>? destinationPorts;

  /// The destination IP addresses and address ranges to inspect for, in CIDR
  /// notation. If not specified, this matches with any destination address.
  final List<Address>? destinations;

  /// The protocols to inspect for, specified using the assigned internet protocol
  /// number (IANA) for each protocol. If not specified, this matches with any
  /// protocol.
  final List<int>? protocols;

  /// The source port to inspect for. You can specify an individual port, for
  /// example <code>1994</code> and you can specify a port range, for example
  /// <code>1990:1994</code>. To match with any port, specify <code>ANY</code>.
  ///
  /// If not specified, this matches with any source port.
  ///
  /// This setting is only used for protocols 6 (TCP) and 17 (UDP).
  final List<PortRange>? sourcePorts;

  /// The source IP addresses and address ranges to inspect for, in CIDR notation.
  /// If not specified, this matches with any source address.
  final List<Address>? sources;

  /// The TCP flags and masks to inspect for. If not specified, this matches with
  /// any settings. This setting is only used for protocol 6 (TCP).
  final List<TCPFlagField>? tCPFlags;

  MatchAttributes({
    this.destinationPorts,
    this.destinations,
    this.protocols,
    this.sourcePorts,
    this.sources,
    this.tCPFlags,
  });

  factory MatchAttributes.fromJson(Map<String, dynamic> json) {
    return MatchAttributes(
      destinationPorts: (json['DestinationPorts'] as List?)
          ?.nonNulls
          .map((e) => PortRange.fromJson(e as Map<String, dynamic>))
          .toList(),
      destinations: (json['Destinations'] as List?)
          ?.nonNulls
          .map((e) => Address.fromJson(e as Map<String, dynamic>))
          .toList(),
      protocols:
          (json['Protocols'] as List?)?.nonNulls.map((e) => e as int).toList(),
      sourcePorts: (json['SourcePorts'] as List?)
          ?.nonNulls
          .map((e) => PortRange.fromJson(e as Map<String, dynamic>))
          .toList(),
      sources: (json['Sources'] as List?)
          ?.nonNulls
          .map((e) => Address.fromJson(e as Map<String, dynamic>))
          .toList(),
      tCPFlags: (json['TCPFlags'] as List?)
          ?.nonNulls
          .map((e) => TCPFlagField.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final destinationPorts = this.destinationPorts;
    final destinations = this.destinations;
    final protocols = this.protocols;
    final sourcePorts = this.sourcePorts;
    final sources = this.sources;
    final tCPFlags = this.tCPFlags;
    return {
      if (destinationPorts != null) 'DestinationPorts': destinationPorts,
      if (destinations != null) 'Destinations': destinations,
      if (protocols != null) 'Protocols': protocols,
      if (sourcePorts != null) 'SourcePorts': sourcePorts,
      if (sources != null) 'Sources': sources,
      if (tCPFlags != null) 'TCPFlags': tCPFlags,
    };
  }
}

/// TCP flags and masks to inspect packets for, used in stateless rules
/// <a>MatchAttributes</a> settings.
///
/// @nodoc
class TCPFlagField {
  /// Used in conjunction with the <code>Masks</code> setting to define the flags
  /// that must be set and flags that must not be set in order for the packet to
  /// match. This setting can only specify values that are also specified in the
  /// <code>Masks</code> setting.
  ///
  /// For the flags that are specified in the masks setting, the following must be
  /// true for the packet to match:
  ///
  /// <ul>
  /// <li>
  /// The ones that are set in this flags setting must be set in the packet.
  /// </li>
  /// <li>
  /// The ones that are not set in this flags setting must also not be set in the
  /// packet.
  /// </li>
  /// </ul>
  final List<TCPFlag> flags;

  /// The set of flags to consider in the inspection. To inspect all flags in the
  /// valid values list, leave this with no setting.
  final List<TCPFlag>? masks;

  TCPFlagField({
    required this.flags,
    this.masks,
  });

  factory TCPFlagField.fromJson(Map<String, dynamic> json) {
    return TCPFlagField(
      flags: ((json['Flags'] as List?) ?? const [])
          .nonNulls
          .map((e) => TCPFlag.fromString((e as String)))
          .toList(),
      masks: (json['Masks'] as List?)
          ?.nonNulls
          .map((e) => TCPFlag.fromString((e as String)))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final flags = this.flags;
    final masks = this.masks;
    return {
      'Flags': flags.map((e) => e.value).toList(),
      if (masks != null) 'Masks': masks.map((e) => e.value).toList(),
    };
  }
}

/// @nodoc
class TCPFlag {
  static const fin = TCPFlag._('FIN');
  static const syn = TCPFlag._('SYN');
  static const rst = TCPFlag._('RST');
  static const psh = TCPFlag._('PSH');
  static const ack = TCPFlag._('ACK');
  static const urg = TCPFlag._('URG');
  static const ece = TCPFlag._('ECE');
  static const cwr = TCPFlag._('CWR');

  final String value;

  const TCPFlag._(this.value);

  static const values = [fin, syn, rst, psh, ack, urg, ece, cwr];

  static TCPFlag fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => TCPFlag._(value));

  @override
  bool operator ==(other) => other is TCPFlag && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A single Suricata rules specification, for use in a stateful rule group. Use
/// this option to specify a simple Suricata rule with protocol, source and
/// destination, ports, direction, and rule options. For information about the
/// Suricata <code>Rules</code> format, see <a
/// href="https://suricata.readthedocs.io/en/suricata-7.0.8/rules/intro.html">Rules
/// Format</a>.
///
/// @nodoc
class StatefulRule {
  /// Defines what Network Firewall should do with the packets in a traffic flow
  /// when the flow matches the stateful rule criteria. For all actions, Network
  /// Firewall performs the specified action and discontinues stateful inspection
  /// of the traffic flow.
  ///
  /// The actions for a stateful rule are defined as follows:
  ///
  /// <ul>
  /// <li>
  /// <b>PASS</b> - Permits the packets to go to the intended destination.
  /// </li>
  /// <li>
  /// <b>DROP</b> - Blocks the packets from going to the intended destination and
  /// sends an alert log message, if alert logging is configured in the
  /// <a>Firewall</a> <a>LoggingConfiguration</a>.
  /// </li>
  /// <li>
  /// <b>ALERT</b> - Sends an alert log message, if alert logging is configured in
  /// the <a>Firewall</a> <a>LoggingConfiguration</a>.
  ///
  /// You can use this action to test a rule that you intend to use to drop
  /// traffic. You can enable the rule with <code>ALERT</code> action, verify in
  /// the logs that the rule is filtering as you want, then change the action to
  /// <code>DROP</code>.
  /// </li>
  /// <li>
  /// <b>REJECT</b> - Drops traffic that matches the conditions of the stateful
  /// rule, and sends a TCP reset packet back to sender of the packet. A TCP reset
  /// packet is a packet with no payload and an RST bit contained in the TCP
  /// header flags. REJECT is available only for TCP traffic. This option doesn't
  /// support FTP or IMAP protocols.
  /// </li>
  /// </ul>
  final StatefulAction action;

  /// The stateful inspection criteria for this rule, used to inspect traffic
  /// flows.
  final Header header;

  /// Additional options for the rule. These are the Suricata
  /// <code>RuleOptions</code> settings.
  final List<RuleOption> ruleOptions;

  StatefulRule({
    required this.action,
    required this.header,
    required this.ruleOptions,
  });

  factory StatefulRule.fromJson(Map<String, dynamic> json) {
    return StatefulRule(
      action: StatefulAction.fromString((json['Action'] as String?) ?? ''),
      header: Header.fromJson((json['Header'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
      ruleOptions: ((json['RuleOptions'] as List?) ?? const [])
          .nonNulls
          .map((e) => RuleOption.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final action = this.action;
    final header = this.header;
    final ruleOptions = this.ruleOptions;
    return {
      'Action': action.value,
      'Header': header,
      'RuleOptions': ruleOptions,
    };
  }
}

/// @nodoc
class StatefulAction {
  static const pass = StatefulAction._('PASS');
  static const drop = StatefulAction._('DROP');
  static const alert = StatefulAction._('ALERT');
  static const reject = StatefulAction._('REJECT');

  final String value;

  const StatefulAction._(this.value);

  static const values = [pass, drop, alert, reject];

  static StatefulAction fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StatefulAction._(value));

  @override
  bool operator ==(other) => other is StatefulAction && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The basic rule criteria for Network Firewall to use to inspect packet
/// headers in stateful traffic flow inspection. Traffic flows that match the
/// criteria are a match for the corresponding <a>StatefulRule</a>.
///
/// @nodoc
class Header {
  /// The destination IP address or address range to inspect for, in CIDR
  /// notation. To match with any address, specify <code>ANY</code>.
  ///
  /// Specify an IP address or a block of IP addresses in Classless Inter-Domain
  /// Routing (CIDR) notation. Network Firewall supports all address ranges for
  /// IPv4 and IPv6.
  ///
  /// Examples:
  ///
  /// <ul>
  /// <li>
  /// To configure Network Firewall to inspect for the IP address 192.0.2.44,
  /// specify <code>192.0.2.44/32</code>.
  /// </li>
  /// <li>
  /// To configure Network Firewall to inspect for IP addresses from 192.0.2.0 to
  /// 192.0.2.255, specify <code>192.0.2.0/24</code>.
  /// </li>
  /// <li>
  /// To configure Network Firewall to inspect for the IP address
  /// 1111:0000:0000:0000:0000:0000:0000:0111, specify
  /// <code>1111:0000:0000:0000:0000:0000:0000:0111/128</code>.
  /// </li>
  /// <li>
  /// To configure Network Firewall to inspect for IP addresses from
  /// 1111:0000:0000:0000:0000:0000:0000:0000 to
  /// 1111:0000:0000:0000:ffff:ffff:ffff:ffff, specify
  /// <code>1111:0000:0000:0000:0000:0000:0000:0000/64</code>.
  /// </li>
  /// </ul>
  /// For more information about CIDR notation, see the Wikipedia entry <a
  /// href="https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing">Classless
  /// Inter-Domain Routing</a>.
  final String destination;

  /// The destination port to inspect for. You can specify an individual port, for
  /// example <code>1994</code> and you can specify a port range, for example
  /// <code>1990:1994</code>. To match with any port, specify <code>ANY</code>.
  final String destinationPort;

  /// The direction of traffic flow to inspect. If set to <code>ANY</code>, the
  /// inspection matches bidirectional traffic, both from the source to the
  /// destination and from the destination to the source. If set to
  /// <code>FORWARD</code>, the inspection only matches traffic going from the
  /// source to the destination.
  final StatefulRuleDirection direction;

  /// The protocol to inspect for. To specify all, you can use <code>IP</code>,
  /// because all traffic on Amazon Web Services and on the internet is IP.
  final StatefulRuleProtocol protocol;

  /// The source IP address or address range to inspect for, in CIDR notation. To
  /// match with any address, specify <code>ANY</code>.
  ///
  /// Specify an IP address or a block of IP addresses in Classless Inter-Domain
  /// Routing (CIDR) notation. Network Firewall supports all address ranges for
  /// IPv4 and IPv6.
  ///
  /// Examples:
  ///
  /// <ul>
  /// <li>
  /// To configure Network Firewall to inspect for the IP address 192.0.2.44,
  /// specify <code>192.0.2.44/32</code>.
  /// </li>
  /// <li>
  /// To configure Network Firewall to inspect for IP addresses from 192.0.2.0 to
  /// 192.0.2.255, specify <code>192.0.2.0/24</code>.
  /// </li>
  /// <li>
  /// To configure Network Firewall to inspect for the IP address
  /// 1111:0000:0000:0000:0000:0000:0000:0111, specify
  /// <code>1111:0000:0000:0000:0000:0000:0000:0111/128</code>.
  /// </li>
  /// <li>
  /// To configure Network Firewall to inspect for IP addresses from
  /// 1111:0000:0000:0000:0000:0000:0000:0000 to
  /// 1111:0000:0000:0000:ffff:ffff:ffff:ffff, specify
  /// <code>1111:0000:0000:0000:0000:0000:0000:0000/64</code>.
  /// </li>
  /// </ul>
  /// For more information about CIDR notation, see the Wikipedia entry <a
  /// href="https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing">Classless
  /// Inter-Domain Routing</a>.
  final String source;

  /// The source port to inspect for. You can specify an individual port, for
  /// example <code>1994</code> and you can specify a port range, for example
  /// <code>1990:1994</code>. To match with any port, specify <code>ANY</code>.
  final String sourcePort;

  Header({
    required this.destination,
    required this.destinationPort,
    required this.direction,
    required this.protocol,
    required this.source,
    required this.sourcePort,
  });

  factory Header.fromJson(Map<String, dynamic> json) {
    return Header(
      destination: (json['Destination'] as String?) ?? '',
      destinationPort: (json['DestinationPort'] as String?) ?? '',
      direction: StatefulRuleDirection.fromString(
          (json['Direction'] as String?) ?? ''),
      protocol:
          StatefulRuleProtocol.fromString((json['Protocol'] as String?) ?? ''),
      source: (json['Source'] as String?) ?? '',
      sourcePort: (json['SourcePort'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final destination = this.destination;
    final destinationPort = this.destinationPort;
    final direction = this.direction;
    final protocol = this.protocol;
    final source = this.source;
    final sourcePort = this.sourcePort;
    return {
      'Destination': destination,
      'DestinationPort': destinationPort,
      'Direction': direction.value,
      'Protocol': protocol.value,
      'Source': source,
      'SourcePort': sourcePort,
    };
  }
}

/// Additional settings for a stateful rule. This is part of the
/// <a>StatefulRule</a> configuration.
///
/// @nodoc
class RuleOption {
  /// The keyword for the Suricata compatible rule option. You must include a
  /// <code>sid</code> (signature ID), and can optionally include other keywords.
  /// For information about Suricata compatible keywords, see <a
  /// href="https://suricata.readthedocs.io/en/suricata-7.0.8/rules/intro.html#rule-options">Rule
  /// options</a> in the Suricata documentation.
  final String keyword;

  /// The settings of the Suricata compatible rule option. Rule options have zero
  /// or more setting values, and the number of possible and required settings
  /// depends on the <code>Keyword</code>. For more information about the settings
  /// for specific options, see <a
  /// href="https://suricata.readthedocs.io/en/suricata-7.0.8/rules/intro.html#rule-options">Rule
  /// options</a>.
  final List<String>? settings;

  RuleOption({
    required this.keyword,
    this.settings,
  });

  factory RuleOption.fromJson(Map<String, dynamic> json) {
    return RuleOption(
      keyword: (json['Keyword'] as String?) ?? '',
      settings: (json['Settings'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final keyword = this.keyword;
    final settings = this.settings;
    return {
      'Keyword': keyword,
      if (settings != null) 'Settings': settings,
    };
  }
}

/// @nodoc
class StatefulRuleProtocol {
  static const ip = StatefulRuleProtocol._('IP');
  static const tcp = StatefulRuleProtocol._('TCP');
  static const udp = StatefulRuleProtocol._('UDP');
  static const icmp = StatefulRuleProtocol._('ICMP');
  static const http = StatefulRuleProtocol._('HTTP');
  static const ftp = StatefulRuleProtocol._('FTP');
  static const tls = StatefulRuleProtocol._('TLS');
  static const smb = StatefulRuleProtocol._('SMB');
  static const dns = StatefulRuleProtocol._('DNS');
  static const dcerpc = StatefulRuleProtocol._('DCERPC');
  static const ssh = StatefulRuleProtocol._('SSH');
  static const smtp = StatefulRuleProtocol._('SMTP');
  static const imap = StatefulRuleProtocol._('IMAP');
  static const msn = StatefulRuleProtocol._('MSN');
  static const krb5 = StatefulRuleProtocol._('KRB5');
  static const ikev2 = StatefulRuleProtocol._('IKEV2');
  static const tftp = StatefulRuleProtocol._('TFTP');
  static const ntp = StatefulRuleProtocol._('NTP');
  static const dhcp = StatefulRuleProtocol._('DHCP');
  static const http2 = StatefulRuleProtocol._('HTTP2');
  static const quic = StatefulRuleProtocol._('QUIC');

  final String value;

  const StatefulRuleProtocol._(this.value);

  static const values = [
    ip,
    tcp,
    udp,
    icmp,
    http,
    ftp,
    tls,
    smb,
    dns,
    dcerpc,
    ssh,
    smtp,
    imap,
    msn,
    krb5,
    ikev2,
    tftp,
    ntp,
    dhcp,
    http2,
    quic
  ];

  static StatefulRuleProtocol fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StatefulRuleProtocol._(value));

  @override
  bool operator ==(other) =>
      other is StatefulRuleProtocol && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class StatefulRuleDirection {
  static const forward = StatefulRuleDirection._('FORWARD');
  static const any = StatefulRuleDirection._('ANY');

  final String value;

  const StatefulRuleDirection._(this.value);

  static const values = [forward, any];

  static StatefulRuleDirection fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StatefulRuleDirection._(value));

  @override
  bool operator ==(other) =>
      other is StatefulRuleDirection && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class GeneratedRulesType {
  static const allowlist = GeneratedRulesType._('ALLOWLIST');
  static const denylist = GeneratedRulesType._('DENYLIST');
  static const rejectlist = GeneratedRulesType._('REJECTLIST');
  static const alertlist = GeneratedRulesType._('ALERTLIST');

  final String value;

  const GeneratedRulesType._(this.value);

  static const values = [allowlist, denylist, rejectlist, alertlist];

  static GeneratedRulesType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => GeneratedRulesType._(value));

  @override
  bool operator ==(other) =>
      other is GeneratedRulesType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class TargetType {
  static const tlsSni = TargetType._('TLS_SNI');
  static const httpHost = TargetType._('HTTP_HOST');

  final String value;

  const TargetType._(this.value);

  static const values = [tlsSni, httpHost];

  static TargetType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => TargetType._(value));

  @override
  bool operator ==(other) => other is TargetType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Configures one or more IP set references for a Suricata-compatible rule
/// group. This is used in <a>CreateRuleGroup</a> or <a>UpdateRuleGroup</a>. An
/// IP set reference is a rule variable that references resources that you
/// create and manage in another Amazon Web Services service, such as an Amazon
/// VPC prefix list. Network Firewall IP set references enable you to
/// dynamically update the contents of your rules. When you create, update, or
/// delete the resource you are referencing in your rule, Network Firewall
/// automatically updates the rule's content with the changes. For more
/// information about IP set references in Network Firewall, see <a
/// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/rule-groups-ip-set-references">Using
/// IP set references</a> in the <i>Network Firewall Developer Guide</i>.
///
/// Network Firewall currently supports <a
/// href="https://docs.aws.amazon.com/vpc/latest/userguide/managed-prefix-lists.html">Amazon
/// VPC prefix lists</a> and <a
/// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/rule-groups-ip-set-references.html#rule-groups-referencing-resource-groups">resource
/// groups</a> in IP set references.
///
/// @nodoc
class IPSetReference {
  /// The Amazon Resource Name (ARN) of the resource that you are referencing in
  /// your rule group.
  final String? referenceArn;

  IPSetReference({
    this.referenceArn,
  });

  factory IPSetReference.fromJson(Map<String, dynamic> json) {
    return IPSetReference(
      referenceArn: json['ReferenceArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final referenceArn = this.referenceArn;
    return {
      if (referenceArn != null) 'ReferenceArn': referenceArn,
    };
  }
}

/// A set of port ranges for use in the rules in a rule group.
///
/// @nodoc
class PortSet {
  /// The set of port ranges.
  final List<String>? definition;

  PortSet({
    this.definition,
  });

  factory PortSet.fromJson(Map<String, dynamic> json) {
    return PortSet(
      definition: (json['Definition'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final definition = this.definition;
    return {
      if (definition != null) 'Definition': definition,
    };
  }
}

/// A list of IP addresses and address ranges, in CIDR notation. This is part of
/// a <a>RuleVariables</a>.
///
/// @nodoc
class IPSet {
  /// The list of IP addresses and address ranges, in CIDR notation.
  final List<String> definition;

  IPSet({
    required this.definition,
  });

  factory IPSet.fromJson(Map<String, dynamic> json) {
    return IPSet(
      definition: ((json['Definition'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final definition = this.definition;
    return {
      'Definition': definition,
    };
  }
}

/// The listener configuration for a proxy mode firewall. This specifies the
/// ports and protocols on which the firewall's proxy listens for traffic.
///
/// @nodoc
class ProxySettings {
  /// Listener properties for HTTP and HTTPS traffic.
  final List<ListenerProperty> listenerProperties;

  ProxySettings({
    required this.listenerProperties,
  });

  factory ProxySettings.fromJson(Map<String, dynamic> json) {
    return ProxySettings(
      listenerProperties: ((json['ListenerProperties'] as List?) ?? const [])
          .nonNulls
          .map((e) => ListenerProperty.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final listenerProperties = this.listenerProperties;
    return {
      'ListenerProperties': listenerProperties,
    };
  }
}

/// Open port for taking HTTP or HTTPS traffic.
///
/// @nodoc
class ListenerProperty {
  /// Port for processing traffic.
  final int? port;

  /// Selection of HTTP or HTTPS traffic.
  final ListenerPropertyType? type;

  ListenerProperty({
    this.port,
    this.type,
  });

  factory ListenerProperty.fromJson(Map<String, dynamic> json) {
    return ListenerProperty(
      port: json['Port'] as int?,
      type: (json['Type'] as String?)?.let(ListenerPropertyType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final port = this.port;
    final type = this.type;
    return {
      if (port != null) 'Port': port,
      if (type != null) 'Type': type.value,
    };
  }
}

/// @nodoc
class ListenerPropertyType {
  static const http = ListenerPropertyType._('HTTP');
  static const https = ListenerPropertyType._('HTTPS');

  final String value;

  const ListenerPropertyType._(this.value);

  static const values = [http, https];

  static ListenerPropertyType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ListenerPropertyType._(value));

  @override
  bool operator ==(other) =>
      other is ListenerPropertyType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class RuleGroupRequestPhase {
  static const preDns = RuleGroupRequestPhase._('PRE_DNS');
  static const preReq = RuleGroupRequestPhase._('PRE_REQ');
  static const postRes = RuleGroupRequestPhase._('POST_RES');

  final String value;

  const RuleGroupRequestPhase._(this.value);

  static const values = [preDns, preReq, postRes];

  static RuleGroupRequestPhase fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => RuleGroupRequestPhase._(value));

  @override
  bool operator ==(other) =>
      other is RuleGroupRequestPhase && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Proxy rule name and new desired position.
///
/// @nodoc
class ProxyRulePriority {
  /// Where to move a proxy rule in a proxy rule group.
  final int? newPosition;

  /// The descriptive name of the proxy rule. You can't change the name of a proxy
  /// rule after you create it.
  final String? proxyRuleName;

  ProxyRulePriority({
    this.newPosition,
    this.proxyRuleName,
  });

  factory ProxyRulePriority.fromJson(Map<String, dynamic> json) {
    return ProxyRulePriority(
      newPosition: json['NewPosition'] as int?,
      proxyRuleName: json['ProxyRuleName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final newPosition = this.newPosition;
    final proxyRuleName = this.proxyRuleName;
    return {
      if (newPosition != null) 'NewPosition': newPosition,
      if (proxyRuleName != null) 'ProxyRuleName': proxyRuleName,
    };
  }
}

/// Proxy rule group along with its priority.
///
/// @nodoc
class ProxyRuleGroupPriorityResult {
  /// Priority of the proxy rule group in the proxy configuration.
  final int? priority;

  /// The descriptive name of the proxy rule group. You can't change the name of a
  /// proxy rule group after you create it.
  final String? proxyRuleGroupName;

  ProxyRuleGroupPriorityResult({
    this.priority,
    this.proxyRuleGroupName,
  });

  factory ProxyRuleGroupPriorityResult.fromJson(Map<String, dynamic> json) {
    return ProxyRuleGroupPriorityResult(
      priority: json['Priority'] as int?,
      proxyRuleGroupName: json['ProxyRuleGroupName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final priority = this.priority;
    final proxyRuleGroupName = this.proxyRuleGroupName;
    return {
      if (priority != null) 'Priority': priority,
      if (proxyRuleGroupName != null) 'ProxyRuleGroupName': proxyRuleGroupName,
    };
  }
}

/// Proxy rule group name and new desired position.
///
/// @nodoc
class ProxyRuleGroupPriority {
  /// Where to move a proxy rule group in a proxy configuration.
  final int? newPosition;

  /// The descriptive name of the proxy rule group. You can't change the name of a
  /// proxy rule group after you create it.
  final String? proxyRuleGroupName;

  ProxyRuleGroupPriority({
    this.newPosition,
    this.proxyRuleGroupName,
  });

  Map<String, dynamic> toJson() {
    final newPosition = this.newPosition;
    final proxyRuleGroupName = this.proxyRuleGroupName;
    return {
      if (newPosition != null) 'NewPosition': newPosition,
      if (proxyRuleGroupName != null) 'ProxyRuleGroupName': proxyRuleGroupName,
    };
  }
}

/// Individual rules that define match conditions and actions for
/// application-layer traffic. Rules specify what to inspect (domains, headers,
/// methods) and what action to take (allow, deny, alert).
///
/// @nodoc
class ProxyRule {
  /// Action to take.
  final ProxyRulePhaseAction? action;

  /// Match criteria that specify what traffic attributes to examine. Conditions
  /// include operators (StringEquals, StringLike) and values to match against.
  final List<ProxyRuleCondition>? conditions;

  /// A description of the proxy rule.
  final String? description;

  /// The descriptive name of the proxy rule. You can't change the name of a proxy
  /// rule after you create it.
  final String? proxyRuleName;

  ProxyRule({
    this.action,
    this.conditions,
    this.description,
    this.proxyRuleName,
  });

  factory ProxyRule.fromJson(Map<String, dynamic> json) {
    return ProxyRule(
      action: (json['Action'] as String?)?.let(ProxyRulePhaseAction.fromString),
      conditions: (json['Conditions'] as List?)
          ?.nonNulls
          .map((e) => ProxyRuleCondition.fromJson(e as Map<String, dynamic>))
          .toList(),
      description: json['Description'] as String?,
      proxyRuleName: json['ProxyRuleName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final action = this.action;
    final conditions = this.conditions;
    final description = this.description;
    final proxyRuleName = this.proxyRuleName;
    return {
      if (action != null) 'Action': action.value,
      if (conditions != null) 'Conditions': conditions,
      if (description != null) 'Description': description,
      if (proxyRuleName != null) 'ProxyRuleName': proxyRuleName,
    };
  }
}

/// Match criteria that specify what traffic attributes to examine.
///
/// @nodoc
class ProxyRuleCondition {
  /// Defines what is to be matched.
  final String? conditionKey;

  /// Defines how to perform a match.
  final String? conditionOperator;

  /// Specifes the exact value that needs to be matched against.
  final List<String>? conditionValues;

  ProxyRuleCondition({
    this.conditionKey,
    this.conditionOperator,
    this.conditionValues,
  });

  factory ProxyRuleCondition.fromJson(Map<String, dynamic> json) {
    return ProxyRuleCondition(
      conditionKey: json['ConditionKey'] as String?,
      conditionOperator: json['ConditionOperator'] as String?,
      conditionValues: (json['ConditionValues'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final conditionKey = this.conditionKey;
    final conditionOperator = this.conditionOperator;
    final conditionValues = this.conditionValues;
    return {
      if (conditionKey != null) 'ConditionKey': conditionKey,
      if (conditionOperator != null) 'ConditionOperator': conditionOperator,
      if (conditionValues != null) 'ConditionValues': conditionValues,
    };
  }
}

/// @nodoc
class ProxyRulePhaseAction {
  static const allow = ProxyRulePhaseAction._('ALLOW');
  static const deny = ProxyRulePhaseAction._('DENY');
  static const alert = ProxyRulePhaseAction._('ALERT');

  final String value;

  const ProxyRulePhaseAction._(this.value);

  static const values = [allow, deny, alert];

  static ProxyRulePhaseAction fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ProxyRulePhaseAction._(value));

  @override
  bool operator ==(other) =>
      other is ProxyRulePhaseAction && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A Proxy Configuration defines the monitoring and protection behavior for a
/// Proxy. The details of the behavior are defined in the rule groups that you
/// add to your configuration.
///
/// @nodoc
class ProxyConfiguration {
  /// Time the Proxy Configuration was created.
  final DateTime? createTime;

  /// Evaluation points in the traffic flow where rules are applied. There are
  /// three phases in a traffic where the rule match is applied.
  ///
  /// Pre-DNS - before domain resolution.
  ///
  /// Pre-Request - after DNS, before request.
  ///
  /// Post-Response - after receiving response.
  final ProxyConfigDefaultRulePhaseActionsRequest? defaultRulePhaseActions;

  /// Time the Proxy Configuration was deleted.
  final DateTime? deleteTime;

  /// A description of the proxy configuration.
  final String? description;

  /// The Amazon Resource Name (ARN) of a proxy configuration.
  final String? proxyConfigurationArn;

  /// The descriptive name of the proxy configuration. You can't change the name
  /// of a proxy configuration after you create it.
  final String? proxyConfigurationName;

  /// Proxy rule groups within the proxy configuration.
  final List<ProxyConfigRuleGroup>? ruleGroups;

  /// The key:value pairs to associate with the resource.
  final List<Tag>? tags;

  ProxyConfiguration({
    this.createTime,
    this.defaultRulePhaseActions,
    this.deleteTime,
    this.description,
    this.proxyConfigurationArn,
    this.proxyConfigurationName,
    this.ruleGroups,
    this.tags,
  });

  factory ProxyConfiguration.fromJson(Map<String, dynamic> json) {
    return ProxyConfiguration(
      createTime: timeStampFromJson(json['CreateTime']),
      defaultRulePhaseActions: json['DefaultRulePhaseActions'] != null
          ? ProxyConfigDefaultRulePhaseActionsRequest.fromJson(
              json['DefaultRulePhaseActions'] as Map<String, dynamic>)
          : null,
      deleteTime: timeStampFromJson(json['DeleteTime']),
      description: json['Description'] as String?,
      proxyConfigurationArn: json['ProxyConfigurationArn'] as String?,
      proxyConfigurationName: json['ProxyConfigurationName'] as String?,
      ruleGroups: (json['RuleGroups'] as List?)
          ?.nonNulls
          .map((e) => ProxyConfigRuleGroup.fromJson(e as Map<String, dynamic>))
          .toList(),
      tags: (json['Tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final createTime = this.createTime;
    final defaultRulePhaseActions = this.defaultRulePhaseActions;
    final deleteTime = this.deleteTime;
    final description = this.description;
    final proxyConfigurationArn = this.proxyConfigurationArn;
    final proxyConfigurationName = this.proxyConfigurationName;
    final ruleGroups = this.ruleGroups;
    final tags = this.tags;
    return {
      if (createTime != null) 'CreateTime': unixTimestampToJson(createTime),
      if (defaultRulePhaseActions != null)
        'DefaultRulePhaseActions': defaultRulePhaseActions,
      if (deleteTime != null) 'DeleteTime': unixTimestampToJson(deleteTime),
      if (description != null) 'Description': description,
      if (proxyConfigurationArn != null)
        'ProxyConfigurationArn': proxyConfigurationArn,
      if (proxyConfigurationName != null)
        'ProxyConfigurationName': proxyConfigurationName,
      if (ruleGroups != null) 'RuleGroups': ruleGroups,
      if (tags != null) 'Tags': tags,
    };
  }
}

/// Evaluation points in the traffic flow where rules are applied. There are
/// three phases in a traffic where the rule match is applied.
///
/// This data type is used specifically for the <a>CreateProxyConfiguration</a>
/// and <a>UpdateProxyConfiguration</a> APIs.
///
/// @nodoc
class ProxyConfigDefaultRulePhaseActionsRequest {
  /// After receiving response.
  final ProxyRulePhaseAction? postRESPONSE;

  /// Before domain resolution.
  final ProxyRulePhaseAction? preDNS;

  /// After DNS, before request.
  final ProxyRulePhaseAction? preREQUEST;

  ProxyConfigDefaultRulePhaseActionsRequest({
    this.postRESPONSE,
    this.preDNS,
    this.preREQUEST,
  });

  factory ProxyConfigDefaultRulePhaseActionsRequest.fromJson(
      Map<String, dynamic> json) {
    return ProxyConfigDefaultRulePhaseActionsRequest(
      postRESPONSE: (json['PostRESPONSE'] as String?)
          ?.let(ProxyRulePhaseAction.fromString),
      preDNS: (json['PreDNS'] as String?)?.let(ProxyRulePhaseAction.fromString),
      preREQUEST:
          (json['PreREQUEST'] as String?)?.let(ProxyRulePhaseAction.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final postRESPONSE = this.postRESPONSE;
    final preDNS = this.preDNS;
    final preREQUEST = this.preREQUEST;
    return {
      if (postRESPONSE != null) 'PostRESPONSE': postRESPONSE.value,
      if (preDNS != null) 'PreDNS': preDNS.value,
      if (preREQUEST != null) 'PreREQUEST': preREQUEST.value,
    };
  }
}

/// Proxy rule group contained within a proxy configuration.
///
/// @nodoc
class ProxyConfigRuleGroup {
  /// Priority of the proxy rule group in the proxy configuration.
  final int? priority;

  /// The Amazon Resource Name (ARN) of a proxy rule group.
  final String? proxyRuleGroupArn;

  /// The descriptive name of the proxy rule group. You can't change the name of a
  /// proxy rule group after you create it.
  final String? proxyRuleGroupName;

  /// Proxy rule group type.
  final String? type;

  ProxyConfigRuleGroup({
    this.priority,
    this.proxyRuleGroupArn,
    this.proxyRuleGroupName,
    this.type,
  });

  factory ProxyConfigRuleGroup.fromJson(Map<String, dynamic> json) {
    return ProxyConfigRuleGroup(
      priority: json['Priority'] as int?,
      proxyRuleGroupArn: json['ProxyRuleGroupArn'] as String?,
      proxyRuleGroupName: json['ProxyRuleGroupName'] as String?,
      type: json['Type'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final priority = this.priority;
    final proxyRuleGroupArn = this.proxyRuleGroupArn;
    final proxyRuleGroupName = this.proxyRuleGroupName;
    final type = this.type;
    return {
      if (priority != null) 'Priority': priority,
      if (proxyRuleGroupArn != null) 'ProxyRuleGroupArn': proxyRuleGroupArn,
      if (proxyRuleGroupName != null) 'ProxyRuleGroupName': proxyRuleGroupName,
      if (type != null) 'Type': type,
    };
  }
}

/// Proxy attached to a NAT gateway.
///
/// @nodoc
class Proxy {
  /// Time the Proxy was created.
  final DateTime? createTime;

  /// Time the Proxy was deleted.
  final DateTime? deleteTime;

  /// Failure code for cases when the Proxy fails to attach or update.
  final String? failureCode;

  /// Failure message for cases when the Proxy fails to attach or update.
  final String? failureMessage;

  /// Listener properties for HTTP and HTTPS traffic.
  final List<ListenerProperty>? listenerProperties;

  /// The NAT Gateway for the proxy.
  final String? natGatewayId;

  /// The Amazon Resource Name (ARN) of a proxy.
  final String? proxyArn;

  /// The Amazon Resource Name (ARN) of a proxy configuration.
  final String? proxyConfigurationArn;

  /// The descriptive name of the proxy configuration. You can't change the name
  /// of a proxy configuration after you create it.
  final String? proxyConfigurationName;

  /// Current modification status of the Proxy.
  final ProxyModifyState? proxyModifyState;

  /// The descriptive name of the proxy. You can't change the name of a proxy
  /// after you create it.
  final String? proxyName;

  /// Current attachment/detachment status of the Proxy.
  final ProxyState? proxyState;

  /// The key:value pairs to associate with the resource.
  final List<Tag>? tags;

  /// TLS decryption on traffic to filter on attributes in the HTTP header.
  final TlsInterceptProperties? tlsInterceptProperties;

  /// Time the Proxy was updated.
  final DateTime? updateTime;

  Proxy({
    this.createTime,
    this.deleteTime,
    this.failureCode,
    this.failureMessage,
    this.listenerProperties,
    this.natGatewayId,
    this.proxyArn,
    this.proxyConfigurationArn,
    this.proxyConfigurationName,
    this.proxyModifyState,
    this.proxyName,
    this.proxyState,
    this.tags,
    this.tlsInterceptProperties,
    this.updateTime,
  });

  factory Proxy.fromJson(Map<String, dynamic> json) {
    return Proxy(
      createTime: timeStampFromJson(json['CreateTime']),
      deleteTime: timeStampFromJson(json['DeleteTime']),
      failureCode: json['FailureCode'] as String?,
      failureMessage: json['FailureMessage'] as String?,
      listenerProperties: (json['ListenerProperties'] as List?)
          ?.nonNulls
          .map((e) => ListenerProperty.fromJson(e as Map<String, dynamic>))
          .toList(),
      natGatewayId: json['NatGatewayId'] as String?,
      proxyArn: json['ProxyArn'] as String?,
      proxyConfigurationArn: json['ProxyConfigurationArn'] as String?,
      proxyConfigurationName: json['ProxyConfigurationName'] as String?,
      proxyModifyState: (json['ProxyModifyState'] as String?)
          ?.let(ProxyModifyState.fromString),
      proxyName: json['ProxyName'] as String?,
      proxyState: (json['ProxyState'] as String?)?.let(ProxyState.fromString),
      tags: (json['Tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
      tlsInterceptProperties: json['TlsInterceptProperties'] != null
          ? TlsInterceptProperties.fromJson(
              json['TlsInterceptProperties'] as Map<String, dynamic>)
          : null,
      updateTime: timeStampFromJson(json['UpdateTime']),
    );
  }

  Map<String, dynamic> toJson() {
    final createTime = this.createTime;
    final deleteTime = this.deleteTime;
    final failureCode = this.failureCode;
    final failureMessage = this.failureMessage;
    final listenerProperties = this.listenerProperties;
    final natGatewayId = this.natGatewayId;
    final proxyArn = this.proxyArn;
    final proxyConfigurationArn = this.proxyConfigurationArn;
    final proxyConfigurationName = this.proxyConfigurationName;
    final proxyModifyState = this.proxyModifyState;
    final proxyName = this.proxyName;
    final proxyState = this.proxyState;
    final tags = this.tags;
    final tlsInterceptProperties = this.tlsInterceptProperties;
    final updateTime = this.updateTime;
    return {
      if (createTime != null) 'CreateTime': unixTimestampToJson(createTime),
      if (deleteTime != null) 'DeleteTime': unixTimestampToJson(deleteTime),
      if (failureCode != null) 'FailureCode': failureCode,
      if (failureMessage != null) 'FailureMessage': failureMessage,
      if (listenerProperties != null) 'ListenerProperties': listenerProperties,
      if (natGatewayId != null) 'NatGatewayId': natGatewayId,
      if (proxyArn != null) 'ProxyArn': proxyArn,
      if (proxyConfigurationArn != null)
        'ProxyConfigurationArn': proxyConfigurationArn,
      if (proxyConfigurationName != null)
        'ProxyConfigurationName': proxyConfigurationName,
      if (proxyModifyState != null) 'ProxyModifyState': proxyModifyState.value,
      if (proxyName != null) 'ProxyName': proxyName,
      if (proxyState != null) 'ProxyState': proxyState.value,
      if (tags != null) 'Tags': tags,
      if (tlsInterceptProperties != null)
        'TlsInterceptProperties': tlsInterceptProperties,
      if (updateTime != null) 'UpdateTime': unixTimestampToJson(updateTime),
    };
  }
}

/// @nodoc
class ProxyState {
  static const attaching = ProxyState._('ATTACHING');
  static const attached = ProxyState._('ATTACHED');
  static const detaching = ProxyState._('DETACHING');
  static const detached = ProxyState._('DETACHED');
  static const attachFailed = ProxyState._('ATTACH_FAILED');
  static const detachFailed = ProxyState._('DETACH_FAILED');

  final String value;

  const ProxyState._(this.value);

  static const values = [
    attaching,
    attached,
    detaching,
    detached,
    attachFailed,
    detachFailed
  ];

  static ProxyState fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ProxyState._(value));

  @override
  bool operator ==(other) => other is ProxyState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ProxyModifyState {
  static const modifying = ProxyModifyState._('MODIFYING');
  static const completed = ProxyModifyState._('COMPLETED');
  static const failed = ProxyModifyState._('FAILED');

  final String value;

  const ProxyModifyState._(this.value);

  static const values = [modifying, completed, failed];

  static ProxyModifyState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ProxyModifyState._(value));

  @override
  bool operator ==(other) => other is ProxyModifyState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// TLS decryption on traffic to filter on attributes in the HTTP header.
///
/// @nodoc
class TlsInterceptProperties {
  /// Private Certificate Authority (PCA) used to issue private TLS certificates
  /// so that the proxy can present PCA-signed certificates which applications
  /// trust through the same root, establishing a secure and consistent trust
  /// model for encrypted communication.
  final String? pcaArn;

  /// Specifies whether to enable or disable TLS Intercept Mode.
  final TlsInterceptMode? tlsInterceptMode;

  TlsInterceptProperties({
    this.pcaArn,
    this.tlsInterceptMode,
  });

  factory TlsInterceptProperties.fromJson(Map<String, dynamic> json) {
    return TlsInterceptProperties(
      pcaArn: json['PcaArn'] as String?,
      tlsInterceptMode: (json['TlsInterceptMode'] as String?)
          ?.let(TlsInterceptMode.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final pcaArn = this.pcaArn;
    final tlsInterceptMode = this.tlsInterceptMode;
    return {
      if (pcaArn != null) 'PcaArn': pcaArn,
      if (tlsInterceptMode != null) 'TlsInterceptMode': tlsInterceptMode.value,
    };
  }
}

/// @nodoc
class TlsInterceptMode {
  static const enabled = TlsInterceptMode._('ENABLED');
  static const disabled = TlsInterceptMode._('DISABLED');

  final String value;

  const TlsInterceptMode._(this.value);

  static const values = [enabled, disabled];

  static TlsInterceptMode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TlsInterceptMode._(value));

  @override
  bool operator ==(other) => other is TlsInterceptMode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// This data type is used specifically for the <a>CreateProxy</a> and
/// <a>UpdateProxy</a> APIs.
///
/// TLS decryption on traffic to filter on attributes in the HTTP header.
///
/// @nodoc
class TlsInterceptPropertiesRequest {
  /// Private Certificate Authority (PCA) used to issue private TLS certificates
  /// so that the proxy can present PCA-signed certificates which applications
  /// trust through the same root, establishing a secure and consistent trust
  /// model for encrypted communication.
  final String? pcaArn;

  /// Specifies whether to enable or disable TLS Intercept Mode.
  final TlsInterceptMode? tlsInterceptMode;

  TlsInterceptPropertiesRequest({
    this.pcaArn,
    this.tlsInterceptMode,
  });

  Map<String, dynamic> toJson() {
    final pcaArn = this.pcaArn;
    final tlsInterceptMode = this.tlsInterceptMode;
    return {
      if (pcaArn != null) 'PcaArn': pcaArn,
      if (tlsInterceptMode != null) 'TlsInterceptMode': tlsInterceptMode.value,
    };
  }
}

/// This data type is used specifically for the <a>CreateProxy</a> and
/// <a>UpdateProxy</a> APIs.
///
/// Open port for taking HTTP or HTTPS traffic.
///
/// @nodoc
class ListenerPropertyRequest {
  /// Port for processing traffic.
  final int port;

  /// Selection of HTTP or HTTPS traffic.
  final ListenerPropertyType type;

  ListenerPropertyRequest({
    required this.port,
    required this.type,
  });

  Map<String, dynamic> toJson() {
    final port = this.port;
    final type = this.type;
    return {
      'Port': port,
      'Type': type.value,
    };
  }
}

/// Defines how Network Firewall performs logging for a <a>Firewall</a>.
///
/// @nodoc
class LoggingConfiguration {
  /// Defines the logging destinations for the logs for a firewall. Network
  /// Firewall generates logs for stateful rule groups.
  final List<LogDestinationConfig> logDestinationConfigs;

  LoggingConfiguration({
    required this.logDestinationConfigs,
  });

  factory LoggingConfiguration.fromJson(Map<String, dynamic> json) {
    return LoggingConfiguration(
      logDestinationConfigs: ((json['LogDestinationConfigs'] as List?) ??
              const [])
          .nonNulls
          .map((e) => LogDestinationConfig.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final logDestinationConfigs = this.logDestinationConfigs;
    return {
      'LogDestinationConfigs': logDestinationConfigs,
    };
  }
}

/// Defines where Network Firewall sends logs for the firewall for one log type.
/// This is used in <a>LoggingConfiguration</a>. You can send each type of log
/// to an Amazon S3 bucket, a CloudWatch log group, or a Firehose delivery
/// stream.
///
/// Network Firewall generates logs for stateful rule groups. You can save
/// alert, flow, and TLS log types.
///
/// @nodoc
class LogDestinationConfig {
  /// The named location for the logs, provided in a key:value mapping that is
  /// specific to the chosen destination type.
  ///
  /// <ul>
  /// <li>
  /// For an Amazon S3 bucket, provide the name of the bucket, with key
  /// <code>bucketName</code>, and optionally provide a prefix, with key
  /// <code>prefix</code>.
  ///
  /// The following example specifies an Amazon S3 bucket named
  /// <code>DOC-EXAMPLE-BUCKET</code> and the prefix <code>alerts</code>:
  ///
  /// <code>"LogDestination": { "bucketName": "DOC-EXAMPLE-BUCKET", "prefix":
  /// "alerts" }</code>
  /// </li>
  /// <li>
  /// For a CloudWatch log group, provide the name of the CloudWatch log group,
  /// with key <code>logGroup</code>. The following example specifies a log group
  /// named <code>alert-log-group</code>:
  ///
  /// <code>"LogDestination": { "logGroup": "alert-log-group" }</code>
  /// </li>
  /// <li>
  /// For a Firehose delivery stream, provide the name of the delivery stream,
  /// with key <code>deliveryStream</code>. The following example specifies a
  /// delivery stream named <code>alert-delivery-stream</code>:
  ///
  /// <code>"LogDestination": { "deliveryStream": "alert-delivery-stream" }</code>
  /// </li>
  /// </ul>
  final Map<String, String> logDestination;

  /// The type of storage destination to send these logs to. You can send logs to
  /// an Amazon S3 bucket, a CloudWatch log group, or a Firehose delivery stream.
  final LogDestinationType logDestinationType;

  /// The type of log to record. You can record the following types of logs from
  /// your Network Firewall stateful engine.
  ///
  /// <ul>
  /// <li>
  /// <code>ALERT</code> - Logs for traffic that matches your stateful rules and
  /// that have an action that sends an alert. A stateful rule sends alerts for
  /// the rule actions DROP, ALERT, and REJECT. For more information, see
  /// <a>StatefulRule</a>.
  /// </li>
  /// <li>
  /// <code>FLOW</code> - Standard network traffic flow logs. The stateful rules
  /// engine records flow logs for all network traffic that it receives. Each flow
  /// log record captures the network flow for a specific standard stateless rule
  /// group.
  /// </li>
  /// <li>
  /// <code>TLS</code> - Logs for events that are related to TLS inspection. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/tls-inspection-configurations.html">Inspecting
  /// SSL/TLS traffic with TLS inspection configurations</a> in the <i>Network
  /// Firewall Developer Guide</i>.
  /// </li>
  /// </ul>
  final LogType logType;

  LogDestinationConfig({
    required this.logDestination,
    required this.logDestinationType,
    required this.logType,
  });

  factory LogDestinationConfig.fromJson(Map<String, dynamic> json) {
    return LogDestinationConfig(
      logDestination: ((json['LogDestination'] as Map<String, dynamic>?) ??
              const <String, dynamic>{})
          .map((k, e) => MapEntry(k, e as String)),
      logDestinationType: LogDestinationType.fromString(
          (json['LogDestinationType'] as String?) ?? ''),
      logType: LogType.fromString((json['LogType'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final logDestination = this.logDestination;
    final logDestinationType = this.logDestinationType;
    final logType = this.logType;
    return {
      'LogDestination': logDestination,
      'LogDestinationType': logDestinationType.value,
      'LogType': logType.value,
    };
  }
}

/// @nodoc
class LogType {
  static const alert = LogType._('ALERT');
  static const flow = LogType._('FLOW');
  static const tls = LogType._('TLS');

  final String value;

  const LogType._(this.value);

  static const values = [alert, flow, tls];

  static LogType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => LogType._(value));

  @override
  bool operator ==(other) => other is LogType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class LogDestinationType {
  static const s3 = LogDestinationType._('S3');
  static const cloudWatchLogs = LogDestinationType._('CloudWatchLogs');
  static const kinesisDataFirehose =
      LogDestinationType._('KinesisDataFirehose');

  final String value;

  const LogDestinationType._(this.value);

  static const values = [s3, cloudWatchLogs, kinesisDataFirehose];

  static LogDestinationType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => LogDestinationType._(value));

  @override
  bool operator ==(other) =>
      other is LogDestinationType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The high-level properties of a firewall policy. This, along with the
/// <a>FirewallPolicy</a>, define the policy. You can retrieve all objects for a
/// firewall policy by calling <a>DescribeFirewallPolicy</a>.
///
/// @nodoc
class FirewallPolicyResponse {
  /// The Amazon Resource Name (ARN) of the firewall policy.
  /// <note>
  /// If this response is for a create request that had <code>DryRun</code> set to
  /// <code>TRUE</code>, then this ARN is a placeholder that isn't attached to a
  /// valid resource.
  /// </note>
  final String firewallPolicyArn;

  /// The unique identifier for the firewall policy.
  final String firewallPolicyId;

  /// The descriptive name of the firewall policy. You can't change the name of a
  /// firewall policy after you create it.
  final String firewallPolicyName;

  /// The total number of domain name specifications across all domain list rule
  /// groups in the firewall policy that use the
  /// <code>stateful-domain-rulegroup</code> resource type.
  final int? consumedStatefulDomainCapacity;

  /// The number of capacity units currently consumed by the policy's stateful
  /// rules.
  final int? consumedStatefulRuleCapacity;

  /// The number of capacity units currently consumed by the policy's stateless
  /// rules.
  final int? consumedStatelessRuleCapacity;

  /// A description of the firewall policy.
  final String? description;

  /// A complex type that contains the Amazon Web Services KMS encryption
  /// configuration settings for your firewall policy.
  final EncryptionConfiguration? encryptionConfiguration;

  /// The current status of the firewall policy. You can retrieve this for a
  /// firewall policy by calling <a>DescribeFirewallPolicy</a> and providing the
  /// firewall policy's name or ARN.
  final ResourceStatus? firewallPolicyStatus;

  /// The last time that the firewall policy was changed.
  final DateTime? lastModifiedTime;

  /// The number of firewalls that are associated with this firewall policy.
  final int? numberOfAssociations;

  /// The key:value pairs to associate with the resource.
  final List<Tag>? tags;

  FirewallPolicyResponse({
    required this.firewallPolicyArn,
    required this.firewallPolicyId,
    required this.firewallPolicyName,
    this.consumedStatefulDomainCapacity,
    this.consumedStatefulRuleCapacity,
    this.consumedStatelessRuleCapacity,
    this.description,
    this.encryptionConfiguration,
    this.firewallPolicyStatus,
    this.lastModifiedTime,
    this.numberOfAssociations,
    this.tags,
  });

  factory FirewallPolicyResponse.fromJson(Map<String, dynamic> json) {
    return FirewallPolicyResponse(
      firewallPolicyArn: (json['FirewallPolicyArn'] as String?) ?? '',
      firewallPolicyId: (json['FirewallPolicyId'] as String?) ?? '',
      firewallPolicyName: (json['FirewallPolicyName'] as String?) ?? '',
      consumedStatefulDomainCapacity:
          json['ConsumedStatefulDomainCapacity'] as int?,
      consumedStatefulRuleCapacity:
          json['ConsumedStatefulRuleCapacity'] as int?,
      consumedStatelessRuleCapacity:
          json['ConsumedStatelessRuleCapacity'] as int?,
      description: json['Description'] as String?,
      encryptionConfiguration: json['EncryptionConfiguration'] != null
          ? EncryptionConfiguration.fromJson(
              json['EncryptionConfiguration'] as Map<String, dynamic>)
          : null,
      firewallPolicyStatus: (json['FirewallPolicyStatus'] as String?)
          ?.let(ResourceStatus.fromString),
      lastModifiedTime: timeStampFromJson(json['LastModifiedTime']),
      numberOfAssociations: json['NumberOfAssociations'] as int?,
      tags: (json['Tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final firewallPolicyArn = this.firewallPolicyArn;
    final firewallPolicyId = this.firewallPolicyId;
    final firewallPolicyName = this.firewallPolicyName;
    final consumedStatefulDomainCapacity = this.consumedStatefulDomainCapacity;
    final consumedStatefulRuleCapacity = this.consumedStatefulRuleCapacity;
    final consumedStatelessRuleCapacity = this.consumedStatelessRuleCapacity;
    final description = this.description;
    final encryptionConfiguration = this.encryptionConfiguration;
    final firewallPolicyStatus = this.firewallPolicyStatus;
    final lastModifiedTime = this.lastModifiedTime;
    final numberOfAssociations = this.numberOfAssociations;
    final tags = this.tags;
    return {
      'FirewallPolicyArn': firewallPolicyArn,
      'FirewallPolicyId': firewallPolicyId,
      'FirewallPolicyName': firewallPolicyName,
      if (consumedStatefulDomainCapacity != null)
        'ConsumedStatefulDomainCapacity': consumedStatefulDomainCapacity,
      if (consumedStatefulRuleCapacity != null)
        'ConsumedStatefulRuleCapacity': consumedStatefulRuleCapacity,
      if (consumedStatelessRuleCapacity != null)
        'ConsumedStatelessRuleCapacity': consumedStatelessRuleCapacity,
      if (description != null) 'Description': description,
      if (encryptionConfiguration != null)
        'EncryptionConfiguration': encryptionConfiguration,
      if (firewallPolicyStatus != null)
        'FirewallPolicyStatus': firewallPolicyStatus.value,
      if (lastModifiedTime != null)
        'LastModifiedTime': unixTimestampToJson(lastModifiedTime),
      if (numberOfAssociations != null)
        'NumberOfAssociations': numberOfAssociations,
      if (tags != null) 'Tags': tags,
    };
  }
}

/// The firewall policy defines the behavior of a firewall using a collection of
/// stateless and stateful rule groups and other settings. You can use one
/// firewall policy for multiple firewalls.
///
/// This, along with <a>FirewallPolicyResponse</a>, define the policy. You can
/// retrieve all objects for a firewall policy by calling
/// <a>DescribeFirewallPolicy</a>.
///
/// @nodoc
class FirewallPolicy {
  /// The actions to take on a packet if it doesn't match any of the stateless
  /// rules in the policy. If you want non-matching packets to be forwarded for
  /// stateful inspection, specify <code>aws:forward_to_sfe</code>.
  ///
  /// You must specify one of the standard actions: <code>aws:pass</code>,
  /// <code>aws:drop</code>, or <code>aws:forward_to_sfe</code>. In addition, you
  /// can specify custom actions that are compatible with your standard section
  /// choice.
  ///
  /// For example, you could specify <code>\["aws:pass"\]</code> or you could
  /// specify <code>\["aws:pass", “customActionName”\]</code>. For information
  /// about compatibility, see the custom action descriptions under
  /// <a>CustomAction</a>.
  final List<String> statelessDefaultActions;

  /// The actions to take on a fragmented UDP packet if it doesn't match any of
  /// the stateless rules in the policy. Network Firewall only manages UDP packet
  /// fragments and silently drops packet fragments for other protocols. If you
  /// want non-matching fragmented UDP packets to be forwarded for stateful
  /// inspection, specify <code>aws:forward_to_sfe</code>.
  ///
  /// You must specify one of the standard actions: <code>aws:pass</code>,
  /// <code>aws:drop</code>, or <code>aws:forward_to_sfe</code>. In addition, you
  /// can specify custom actions that are compatible with your standard section
  /// choice.
  ///
  /// For example, you could specify <code>\["aws:pass"\]</code> or you could
  /// specify <code>\["aws:pass", “customActionName”\]</code>. For information
  /// about compatibility, see the custom action descriptions under
  /// <a>CustomAction</a>.
  final List<String> statelessFragmentDefaultActions;

  /// When true, prevents TCP and TLS packets from reaching destination servers
  /// until TLS Inspection has evaluated Server Name Indication (SNI) rules.
  /// Requires an associated TLS Inspection configuration.
  final bool? enableTLSSessionHolding;

  /// Contains variables that you can use to override default Suricata settings in
  /// your firewall policy.
  final PolicyVariables? policyVariables;

  /// The default actions to take on a packet that doesn't match any stateful
  /// rules. The stateful default action is optional, and is only valid when using
  /// the strict rule order.
  ///
  /// Valid values of the stateful default action:
  ///
  /// <ul>
  /// <li>
  /// aws:drop_strict
  /// </li>
  /// <li>
  /// aws:drop_established
  /// </li>
  /// <li>
  /// aws:alert_strict
  /// </li>
  /// <li>
  /// aws:alert_established
  /// </li>
  /// <li>
  /// aws:drop_established_app_layer
  /// </li>
  /// <li>
  /// aws:alert_established_app_layer
  /// </li>
  /// <li>
  /// aws:drop_established_app_layer_to_server
  /// </li>
  /// <li>
  /// aws:alert_established_app_layer_to_server
  /// </li>
  /// </ul>
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/suricata-rule-evaluation-order.html#suricata-strict-rule-evaluation-order.html">Strict
  /// evaluation order</a> in the <i>Network Firewall Developer Guide</i>.
  final List<String>? statefulDefaultActions;

  /// Additional options governing how Network Firewall handles stateful rules.
  /// The stateful rule groups that you use in your policy must have stateful rule
  /// options settings that are compatible with these settings.
  final StatefulEngineOptions? statefulEngineOptions;

  /// References to the stateful rule groups that are used in the policy. These
  /// define the inspection criteria in stateful rules.
  final List<StatefulRuleGroupReference>? statefulRuleGroupReferences;

  /// The custom action definitions that are available for use in the firewall
  /// policy's <code>StatelessDefaultActions</code> setting. You name each custom
  /// action that you define, and then you can use it by name in your default
  /// actions specifications.
  final List<CustomAction>? statelessCustomActions;

  /// References to the stateless rule groups that are used in the policy. These
  /// define the matching criteria in stateless rules.
  final List<StatelessRuleGroupReference>? statelessRuleGroupReferences;

  /// The Amazon Resource Name (ARN) of the TLS inspection configuration.
  final String? tLSInspectionConfigurationArn;

  FirewallPolicy({
    required this.statelessDefaultActions,
    required this.statelessFragmentDefaultActions,
    this.enableTLSSessionHolding,
    this.policyVariables,
    this.statefulDefaultActions,
    this.statefulEngineOptions,
    this.statefulRuleGroupReferences,
    this.statelessCustomActions,
    this.statelessRuleGroupReferences,
    this.tLSInspectionConfigurationArn,
  });

  factory FirewallPolicy.fromJson(Map<String, dynamic> json) {
    return FirewallPolicy(
      statelessDefaultActions:
          ((json['StatelessDefaultActions'] as List?) ?? const [])
              .nonNulls
              .map((e) => e as String)
              .toList(),
      statelessFragmentDefaultActions:
          ((json['StatelessFragmentDefaultActions'] as List?) ?? const [])
              .nonNulls
              .map((e) => e as String)
              .toList(),
      enableTLSSessionHolding: json['EnableTLSSessionHolding'] as bool?,
      policyVariables: json['PolicyVariables'] != null
          ? PolicyVariables.fromJson(
              json['PolicyVariables'] as Map<String, dynamic>)
          : null,
      statefulDefaultActions: (json['StatefulDefaultActions'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      statefulEngineOptions: json['StatefulEngineOptions'] != null
          ? StatefulEngineOptions.fromJson(
              json['StatefulEngineOptions'] as Map<String, dynamic>)
          : null,
      statefulRuleGroupReferences: (json['StatefulRuleGroupReferences']
              as List?)
          ?.nonNulls
          .map((e) =>
              StatefulRuleGroupReference.fromJson(e as Map<String, dynamic>))
          .toList(),
      statelessCustomActions: (json['StatelessCustomActions'] as List?)
          ?.nonNulls
          .map((e) => CustomAction.fromJson(e as Map<String, dynamic>))
          .toList(),
      statelessRuleGroupReferences: (json['StatelessRuleGroupReferences']
              as List?)
          ?.nonNulls
          .map((e) =>
              StatelessRuleGroupReference.fromJson(e as Map<String, dynamic>))
          .toList(),
      tLSInspectionConfigurationArn:
          json['TLSInspectionConfigurationArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final statelessDefaultActions = this.statelessDefaultActions;
    final statelessFragmentDefaultActions =
        this.statelessFragmentDefaultActions;
    final enableTLSSessionHolding = this.enableTLSSessionHolding;
    final policyVariables = this.policyVariables;
    final statefulDefaultActions = this.statefulDefaultActions;
    final statefulEngineOptions = this.statefulEngineOptions;
    final statefulRuleGroupReferences = this.statefulRuleGroupReferences;
    final statelessCustomActions = this.statelessCustomActions;
    final statelessRuleGroupReferences = this.statelessRuleGroupReferences;
    final tLSInspectionConfigurationArn = this.tLSInspectionConfigurationArn;
    return {
      'StatelessDefaultActions': statelessDefaultActions,
      'StatelessFragmentDefaultActions': statelessFragmentDefaultActions,
      if (enableTLSSessionHolding != null)
        'EnableTLSSessionHolding': enableTLSSessionHolding,
      if (policyVariables != null) 'PolicyVariables': policyVariables,
      if (statefulDefaultActions != null)
        'StatefulDefaultActions': statefulDefaultActions,
      if (statefulEngineOptions != null)
        'StatefulEngineOptions': statefulEngineOptions,
      if (statefulRuleGroupReferences != null)
        'StatefulRuleGroupReferences': statefulRuleGroupReferences,
      if (statelessCustomActions != null)
        'StatelessCustomActions': statelessCustomActions,
      if (statelessRuleGroupReferences != null)
        'StatelessRuleGroupReferences': statelessRuleGroupReferences,
      if (tLSInspectionConfigurationArn != null)
        'TLSInspectionConfigurationArn': tLSInspectionConfigurationArn,
    };
  }
}

/// Configuration settings for the handling of the stateful rule groups in a
/// firewall policy.
/// <important>
/// Updating any setting in <code>StatefulEngineOptions</code> may require a
/// restart of the stateful engine in order to apply the changes. When this
/// occurs, existing connections will be treated according to your stream
/// exception policy configuration.
/// </important>
///
/// @nodoc
class StatefulEngineOptions {
  /// Configures the amount of time that can pass without any traffic sent through
  /// the firewall before the firewall determines that the connection is idle.
  final FlowTimeouts? flowTimeouts;

  /// Indicates how to manage the order of stateful rule evaluation for the
  /// policy. <code>STRICT_ORDER</code> is the recommended option, but
  /// <code>DEFAULT_ACTION_ORDER</code> is the default option. With
  /// <code>STRICT_ORDER</code>, provide your rules in the order that you want
  /// them to be evaluated. You can then choose one or more default actions for
  /// packets that don't match any rules. Choose <code>STRICT_ORDER</code> to have
  /// the stateful rules engine determine the evaluation order of your rules. The
  /// default action for this rule order is <code>PASS</code>, followed by
  /// <code>DROP</code>, <code>REJECT</code>, and <code>ALERT</code> actions.
  /// Stateful rules are provided to the rule engine as Suricata compatible
  /// strings, and Suricata evaluates them based on your settings. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/suricata-rule-evaluation-order.html">Evaluation
  /// order for stateful rules</a> in the <i>Network Firewall Developer Guide</i>.
  final RuleOrder? ruleOrder;

  /// Configures how Network Firewall processes traffic when a network connection
  /// breaks midstream. Network connections can break due to disruptions in
  /// external networks or within the firewall itself.
  ///
  /// <ul>
  /// <li>
  /// <code>DROP</code> - Network Firewall fails closed and drops all subsequent
  /// traffic going to the firewall. This is the default behavior.
  /// </li>
  /// <li>
  /// <code>CONTINUE</code> - Network Firewall continues to apply rules to the
  /// subsequent traffic without context from traffic before the break. This
  /// impacts the behavior of rules that depend on this context. For example, if
  /// you have a stateful rule to <code>drop http</code> traffic, Network Firewall
  /// won't match the traffic for this rule because the service won't have the
  /// context from session initialization defining the application layer protocol
  /// as HTTP. However, this behavior is rule dependent—a TCP-layer rule using a
  /// <code>flow:stateless</code> rule would still match, as would the
  /// <code>aws:drop_strict</code> default action.
  /// </li>
  /// <li>
  /// <code>REJECT</code> - Network Firewall fails closed and drops all subsequent
  /// traffic going to the firewall. Network Firewall also sends a TCP reject
  /// packet back to your client so that the client can immediately establish a
  /// new session. Network Firewall will have context about the new session and
  /// will apply rules to the subsequent traffic.
  /// </li>
  /// </ul>
  final StreamExceptionPolicy? streamExceptionPolicy;

  StatefulEngineOptions({
    this.flowTimeouts,
    this.ruleOrder,
    this.streamExceptionPolicy,
  });

  factory StatefulEngineOptions.fromJson(Map<String, dynamic> json) {
    return StatefulEngineOptions(
      flowTimeouts: json['FlowTimeouts'] != null
          ? FlowTimeouts.fromJson(json['FlowTimeouts'] as Map<String, dynamic>)
          : null,
      ruleOrder: (json['RuleOrder'] as String?)?.let(RuleOrder.fromString),
      streamExceptionPolicy: (json['StreamExceptionPolicy'] as String?)
          ?.let(StreamExceptionPolicy.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final flowTimeouts = this.flowTimeouts;
    final ruleOrder = this.ruleOrder;
    final streamExceptionPolicy = this.streamExceptionPolicy;
    return {
      if (flowTimeouts != null) 'FlowTimeouts': flowTimeouts,
      if (ruleOrder != null) 'RuleOrder': ruleOrder.value,
      if (streamExceptionPolicy != null)
        'StreamExceptionPolicy': streamExceptionPolicy.value,
    };
  }
}

/// Contains variables that you can use to override default Suricata settings in
/// your firewall policy.
///
/// @nodoc
class PolicyVariables {
  /// The IPv4 or IPv6 addresses in CIDR notation to use for the Suricata
  /// <code>HOME_NET</code> variable. If your firewall uses an inspection VPC, you
  /// might want to override the <code>HOME_NET</code> variable with the CIDRs of
  /// your home networks. If you don't override <code>HOME_NET</code> with your
  /// own CIDRs, Network Firewall by default uses the CIDR of your inspection VPC.
  final Map<String, IPSet>? ruleVariables;

  PolicyVariables({
    this.ruleVariables,
  });

  factory PolicyVariables.fromJson(Map<String, dynamic> json) {
    return PolicyVariables(
      ruleVariables: (json['RuleVariables'] as Map<String, dynamic>?)?.map(
          (k, e) => MapEntry(k, IPSet.fromJson(e as Map<String, dynamic>))),
    );
  }

  Map<String, dynamic> toJson() {
    final ruleVariables = this.ruleVariables;
    return {
      if (ruleVariables != null) 'RuleVariables': ruleVariables,
    };
  }
}

/// @nodoc
class StreamExceptionPolicy {
  static const drop = StreamExceptionPolicy._('DROP');
  static const $continue = StreamExceptionPolicy._('CONTINUE');
  static const reject = StreamExceptionPolicy._('REJECT');

  final String value;

  const StreamExceptionPolicy._(this.value);

  static const values = [drop, $continue, reject];

  static StreamExceptionPolicy fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => StreamExceptionPolicy._(value));

  @override
  bool operator ==(other) =>
      other is StreamExceptionPolicy && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the amount of time that can pass without any traffic sent through
/// the firewall before the firewall determines that the connection is idle and
/// Network Firewall removes the flow entry from its flow table. When you update
/// this value, existing connections will be treated according to your stream
/// exception policy configuration.
///
/// @nodoc
class FlowTimeouts {
  /// The number of seconds that can pass without any TCP traffic sent through the
  /// firewall before the firewall determines that the connection is idle. After
  /// the idle timeout passes, data packets are dropped, however, the next TCP SYN
  /// packet is considered a new flow and is processed by the firewall. Clients or
  /// targets can use TCP keepalive packets to reset the idle timeout.
  ///
  /// You can define the <code>TcpIdleTimeoutSeconds</code> value to be between 60
  /// and 6000 seconds. If no value is provided, it defaults to 350 seconds.
  final int? tcpIdleTimeoutSeconds;

  FlowTimeouts({
    this.tcpIdleTimeoutSeconds,
  });

  factory FlowTimeouts.fromJson(Map<String, dynamic> json) {
    return FlowTimeouts(
      tcpIdleTimeoutSeconds: json['TcpIdleTimeoutSeconds'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final tcpIdleTimeoutSeconds = this.tcpIdleTimeoutSeconds;
    return {
      if (tcpIdleTimeoutSeconds != null)
        'TcpIdleTimeoutSeconds': tcpIdleTimeoutSeconds,
    };
  }
}

/// Identifier for a single stateful rule group, used in a firewall policy to
/// refer to a rule group.
///
/// @nodoc
class StatefulRuleGroupReference {
  /// The Amazon Resource Name (ARN) of the stateful rule group.
  final String resourceArn;

  /// Network Firewall plans to augment the active threat defense managed rule
  /// group with an additional deep threat inspection capability. When this
  /// capability is released, Amazon Web Services will analyze service logs of
  /// network traffic processed by these rule groups to identify threat indicators
  /// across customers. Amazon Web Services will use these threat indicators to
  /// improve the active threat defense managed rule groups and protect the
  /// security of Amazon Web Services customers and services.
  /// <note>
  /// Customers can opt-out of deep threat inspection at any time through the
  /// Network Firewall console or API. When customers opt out, Network Firewall
  /// will not use the network traffic processed by those customers' active threat
  /// defense rule groups for rule group improvement.
  /// </note>
  final bool? deepThreatInspection;

  /// The action that allows the policy owner to override the behavior of the rule
  /// group within a policy.
  final StatefulRuleGroupOverride? override;

  /// An integer setting that indicates the order in which to run the stateful
  /// rule groups in a single <a>FirewallPolicy</a>. This setting only applies to
  /// firewall policies that specify the <code>STRICT_ORDER</code> rule order in
  /// the stateful engine options settings.
  ///
  /// Network Firewall evalutes each stateful rule group against a packet starting
  /// with the group that has the lowest priority setting. You must ensure that
  /// the priority settings are unique within each policy.
  ///
  /// You can change the priority settings of your rule groups at any time. To
  /// make it easier to insert rule groups later, number them so there's a wide
  /// range in between, for example use 100, 200, and so on.
  final int? priority;

  StatefulRuleGroupReference({
    required this.resourceArn,
    this.deepThreatInspection,
    this.override,
    this.priority,
  });

  factory StatefulRuleGroupReference.fromJson(Map<String, dynamic> json) {
    return StatefulRuleGroupReference(
      resourceArn: (json['ResourceArn'] as String?) ?? '',
      deepThreatInspection: json['DeepThreatInspection'] as bool?,
      override: json['Override'] != null
          ? StatefulRuleGroupOverride.fromJson(
              json['Override'] as Map<String, dynamic>)
          : null,
      priority: json['Priority'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final resourceArn = this.resourceArn;
    final deepThreatInspection = this.deepThreatInspection;
    final override = this.override;
    final priority = this.priority;
    return {
      'ResourceArn': resourceArn,
      if (deepThreatInspection != null)
        'DeepThreatInspection': deepThreatInspection,
      if (override != null) 'Override': override,
      if (priority != null) 'Priority': priority,
    };
  }
}

/// The setting that allows the policy owner to change the behavior of the rule
/// group within a policy.
///
/// @nodoc
class StatefulRuleGroupOverride {
  /// The action that changes the rule group from <code>DROP</code> to
  /// <code>ALERT</code>. This only applies to managed rule groups.
  final OverrideAction? action;

  StatefulRuleGroupOverride({
    this.action,
  });

  factory StatefulRuleGroupOverride.fromJson(Map<String, dynamic> json) {
    return StatefulRuleGroupOverride(
      action: (json['Action'] as String?)?.let(OverrideAction.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final action = this.action;
    return {
      if (action != null) 'Action': action.value,
    };
  }
}

/// @nodoc
class OverrideAction {
  static const dropToAlert = OverrideAction._('DROP_TO_ALERT');

  final String value;

  const OverrideAction._(this.value);

  static const values = [dropToAlert];

  static OverrideAction fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => OverrideAction._(value));

  @override
  bool operator ==(other) => other is OverrideAction && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Identifier for a single stateless rule group, used in a firewall policy to
/// refer to the rule group.
///
/// @nodoc
class StatelessRuleGroupReference {
  /// An integer setting that indicates the order in which to run the stateless
  /// rule groups in a single <a>FirewallPolicy</a>. Network Firewall applies each
  /// stateless rule group to a packet starting with the group that has the lowest
  /// priority setting. You must ensure that the priority settings are unique
  /// within each policy.
  final int priority;

  /// The Amazon Resource Name (ARN) of the stateless rule group.
  final String resourceArn;

  StatelessRuleGroupReference({
    required this.priority,
    required this.resourceArn,
  });

  factory StatelessRuleGroupReference.fromJson(Map<String, dynamic> json) {
    return StatelessRuleGroupReference(
      priority: (json['Priority'] as int?) ?? 0,
      resourceArn: (json['ResourceArn'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final priority = this.priority;
    final resourceArn = this.resourceArn;
    return {
      'Priority': priority,
      'ResourceArn': resourceArn,
    };
  }
}

/// @nodoc
class EnabledAnalysisType {
  static const tlsSni = EnabledAnalysisType._('TLS_SNI');
  static const httpHost = EnabledAnalysisType._('HTTP_HOST');

  final String value;

  const EnabledAnalysisType._(this.value);

  static const values = [tlsSni, httpHost];

  static EnabledAnalysisType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => EnabledAnalysisType._(value));

  @override
  bool operator ==(other) =>
      other is EnabledAnalysisType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ContainerMonitoringType {
  static const ecs = ContainerMonitoringType._('ECS');
  static const eks = ContainerMonitoringType._('EKS');

  final String value;

  const ContainerMonitoringType._(this.value);

  static const values = [ecs, eks];

  static ContainerMonitoringType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ContainerMonitoringType._(value));

  @override
  bool operator ==(other) =>
      other is ContainerMonitoringType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ContainerAssociationStatus {
  static const active = ContainerAssociationStatus._('ACTIVE');
  static const creating = ContainerAssociationStatus._('CREATING');
  static const deleting = ContainerAssociationStatus._('DELETING');
  static const updating = ContainerAssociationStatus._('UPDATING');

  final String value;

  const ContainerAssociationStatus._(this.value);

  static const values = [active, creating, deleting, updating];

  static ContainerAssociationStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ContainerAssociationStatus._(value));

  @override
  bool operator ==(other) =>
      other is ContainerAssociationStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains the monitoring configuration for a single cluster in a container
/// association. Specifies the cluster ARN and optional attribute filters to
/// narrow which containers are tracked.
///
/// @nodoc
class ContainerMonitoringConfiguration {
  /// The ARN of the Amazon ECS or Amazon EKS cluster to monitor. The cluster must
  /// be in the same Region and account as the container association.
  final String clusterArn;

  /// Key-value pairs that filter which containers are tracked. For Amazon EKS,
  /// you can filter by namespace and Kubernetes labels. For Amazon ECS, you can
  /// filter by container instance attributes (EC2 launch type only).
  final List<ContainerAttribute>? attributeFilters;

  ContainerMonitoringConfiguration({
    required this.clusterArn,
    this.attributeFilters,
  });

  factory ContainerMonitoringConfiguration.fromJson(Map<String, dynamic> json) {
    return ContainerMonitoringConfiguration(
      clusterArn: (json['ClusterArn'] as String?) ?? '',
      attributeFilters: (json['AttributeFilters'] as List?)
          ?.nonNulls
          .map((e) => ContainerAttribute.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final clusterArn = this.clusterArn;
    final attributeFilters = this.attributeFilters;
    return {
      'ClusterArn': clusterArn,
      if (attributeFilters != null) 'AttributeFilters': attributeFilters,
    };
  }
}

/// A key-value filter pair used in container association monitoring
/// configurations to narrow which containers are tracked.
///
/// @nodoc
class ContainerAttribute {
  /// The attribute key to filter on.
  final String key;

  /// The attribute value to match.
  final String value;

  ContainerAttribute({
    required this.key,
    required this.value,
  });

  factory ContainerAttribute.fromJson(Map<String, dynamic> json) {
    return ContainerAttribute(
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

/// @nodoc
class FlowOperationStatus {
  static const completed = FlowOperationStatus._('COMPLETED');
  static const inProgress = FlowOperationStatus._('IN_PROGRESS');
  static const failed = FlowOperationStatus._('FAILED');
  static const completedWithErrors =
      FlowOperationStatus._('COMPLETED_WITH_ERRORS');

  final String value;

  const FlowOperationStatus._(this.value);

  static const values = [completed, inProgress, failed, completedWithErrors];

  static FlowOperationStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => FlowOperationStatus._(value));

  @override
  bool operator ==(other) =>
      other is FlowOperationStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Defines the scope a flow operation. You can use up to 20 filters to
/// configure a single flow operation.
///
/// @nodoc
class FlowFilter {
  final Address? destinationAddress;

  /// The destination port to inspect for. You can specify an individual port, for
  /// example <code>1994</code> and you can specify a port range, for example
  /// <code>1990:1994</code>. To match with any port, specify <code>ANY</code>.
  final String? destinationPort;

  /// The protocols to inspect for, specified using the assigned internet protocol
  /// number (IANA) for each protocol. If not specified, this matches with any
  /// protocol.
  final List<String>? protocols;
  final Address? sourceAddress;

  /// The source port to inspect for. You can specify an individual port, for
  /// example <code>1994</code> and you can specify a port range, for example
  /// <code>1990:1994</code>. To match with any port, specify <code>ANY</code>.
  final String? sourcePort;

  FlowFilter({
    this.destinationAddress,
    this.destinationPort,
    this.protocols,
    this.sourceAddress,
    this.sourcePort,
  });

  factory FlowFilter.fromJson(Map<String, dynamic> json) {
    return FlowFilter(
      destinationAddress: json['DestinationAddress'] != null
          ? Address.fromJson(json['DestinationAddress'] as Map<String, dynamic>)
          : null,
      destinationPort: json['DestinationPort'] as String?,
      protocols: (json['Protocols'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      sourceAddress: json['SourceAddress'] != null
          ? Address.fromJson(json['SourceAddress'] as Map<String, dynamic>)
          : null,
      sourcePort: json['SourcePort'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final destinationAddress = this.destinationAddress;
    final destinationPort = this.destinationPort;
    final protocols = this.protocols;
    final sourceAddress = this.sourceAddress;
    final sourcePort = this.sourcePort;
    return {
      if (destinationAddress != null) 'DestinationAddress': destinationAddress,
      if (destinationPort != null) 'DestinationPort': destinationPort,
      if (protocols != null) 'Protocols': protocols,
      if (sourceAddress != null) 'SourceAddress': sourceAddress,
      if (sourcePort != null) 'SourcePort': sourcePort,
    };
  }
}

/// @nodoc
class TransitGatewayAttachmentStatus {
  static const creating = TransitGatewayAttachmentStatus._('CREATING');
  static const deleting = TransitGatewayAttachmentStatus._('DELETING');
  static const deleted = TransitGatewayAttachmentStatus._('DELETED');
  static const failed = TransitGatewayAttachmentStatus._('FAILED');
  static const error = TransitGatewayAttachmentStatus._('ERROR');
  static const ready = TransitGatewayAttachmentStatus._('READY');
  static const pendingAcceptance =
      TransitGatewayAttachmentStatus._('PENDING_ACCEPTANCE');
  static const rejecting = TransitGatewayAttachmentStatus._('REJECTING');
  static const rejected = TransitGatewayAttachmentStatus._('REJECTED');

  final String value;

  const TransitGatewayAttachmentStatus._(this.value);

  static const values = [
    creating,
    deleting,
    deleted,
    failed,
    error,
    ready,
    pendingAcceptance,
    rejecting,
    rejected
  ];

  static TransitGatewayAttachmentStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TransitGatewayAttachmentStatus._(value));

  @override
  bool operator ==(other) =>
      other is TransitGatewayAttachmentStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// High-level information about a VPC endpoint association, returned by
/// <code>ListVpcEndpointAssociations</code>. You can use the information
/// provided in the metadata to retrieve and manage a VPC endpoint association.
///
/// @nodoc
class VpcEndpointAssociationMetadata {
  /// The Amazon Resource Name (ARN) of a VPC endpoint association.
  final String? vpcEndpointAssociationArn;

  VpcEndpointAssociationMetadata({
    this.vpcEndpointAssociationArn,
  });

  factory VpcEndpointAssociationMetadata.fromJson(Map<String, dynamic> json) {
    return VpcEndpointAssociationMetadata(
      vpcEndpointAssociationArn: json['VpcEndpointAssociationArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final vpcEndpointAssociationArn = this.vpcEndpointAssociationArn;
    return {
      if (vpcEndpointAssociationArn != null)
        'VpcEndpointAssociationArn': vpcEndpointAssociationArn,
    };
  }
}

/// High-level information about a TLS inspection configuration, returned by
/// <code>ListTLSInspectionConfigurations</code>. You can use the information
/// provided in the metadata to retrieve and manage a TLS configuration.
///
/// @nodoc
class TLSInspectionConfigurationMetadata {
  /// The Amazon Resource Name (ARN) of the TLS inspection configuration.
  final String? arn;

  /// The descriptive name of the TLS inspection configuration. You can't change
  /// the name of a TLS inspection configuration after you create it.
  final String? name;

  TLSInspectionConfigurationMetadata({
    this.arn,
    this.name,
  });

  factory TLSInspectionConfigurationMetadata.fromJson(
      Map<String, dynamic> json) {
    return TLSInspectionConfigurationMetadata(
      arn: json['Arn'] as String?,
      name: json['Name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final name = this.name;
    return {
      if (arn != null) 'Arn': arn,
      if (name != null) 'Name': name,
    };
  }
}

/// High-level information about a rule group, returned by
/// <a>ListRuleGroups</a>. You can use the information provided in the metadata
/// to retrieve and manage a rule group.
///
/// @nodoc
class RuleGroupMetadata {
  /// The Amazon Resource Name (ARN) of the rule group.
  final String? arn;

  /// The descriptive name of the rule group. You can't change the name of a rule
  /// group after you create it.
  final String? name;

  /// The name of the Amazon Web Services Marketplace seller that provides this
  /// rule group.
  final String? vendorName;

  RuleGroupMetadata({
    this.arn,
    this.name,
    this.vendorName,
  });

  factory RuleGroupMetadata.fromJson(Map<String, dynamic> json) {
    return RuleGroupMetadata(
      arn: json['Arn'] as String?,
      name: json['Name'] as String?,
      vendorName: json['VendorName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final name = this.name;
    final vendorName = this.vendorName;
    return {
      if (arn != null) 'Arn': arn,
      if (name != null) 'Name': name,
      if (vendorName != null) 'VendorName': vendorName,
    };
  }
}

/// @nodoc
class ResourceManagedStatus {
  static const managed = ResourceManagedStatus._('MANAGED');
  static const account = ResourceManagedStatus._('ACCOUNT');

  final String value;

  const ResourceManagedStatus._(this.value);

  static const values = [managed, account];

  static ResourceManagedStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResourceManagedStatus._(value));

  @override
  bool operator ==(other) =>
      other is ResourceManagedStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ResourceManagedType {
  static const awsManagedThreatSignatures =
      ResourceManagedType._('AWS_MANAGED_THREAT_SIGNATURES');
  static const awsManagedDomainLists =
      ResourceManagedType._('AWS_MANAGED_DOMAIN_LISTS');
  static const activeThreatDefense =
      ResourceManagedType._('ACTIVE_THREAT_DEFENSE');
  static const partnerManaged = ResourceManagedType._('PARTNER_MANAGED');

  final String value;

  const ResourceManagedType._(this.value);

  static const values = [
    awsManagedThreatSignatures,
    awsManagedDomainLists,
    activeThreatDefense,
    partnerManaged
  ];

  static ResourceManagedType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResourceManagedType._(value));

  @override
  bool operator ==(other) =>
      other is ResourceManagedType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class SubscriptionStatus {
  static const notSubscribed = SubscriptionStatus._('NOT_SUBSCRIBED');
  static const subscribed = SubscriptionStatus._('SUBSCRIBED');

  final String value;

  const SubscriptionStatus._(this.value);

  static const values = [notSubscribed, subscribed];

  static SubscriptionStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => SubscriptionStatus._(value));

  @override
  bool operator ==(other) =>
      other is SubscriptionStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// High-level information about a proxy rule group, returned by operations like
/// create and describe. You can use the information provided in the metadata to
/// retrieve and manage a proxy rule group. You can retrieve all objects for a
/// proxy rule group by calling <a>DescribeProxyRuleGroup</a>.
///
/// @nodoc
class ProxyRuleGroupMetadata {
  /// The Amazon Resource Name (ARN) of a proxy rule group.
  final String? arn;

  /// The descriptive name of the proxy rule group. You can't change the name of a
  /// proxy rule group after you create it.
  final String? name;

  ProxyRuleGroupMetadata({
    this.arn,
    this.name,
  });

  factory ProxyRuleGroupMetadata.fromJson(Map<String, dynamic> json) {
    return ProxyRuleGroupMetadata(
      arn: json['Arn'] as String?,
      name: json['Name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final name = this.name;
    return {
      if (arn != null) 'Arn': arn,
      if (name != null) 'Name': name,
    };
  }
}

/// High-level information about a proxy configuration, returned by operations
/// like create and describe. You can use the information provided in the
/// metadata to retrieve and manage a proxy configuration. You can retrieve all
/// objects for a proxy configuration by calling
/// <a>DescribeProxyConfiguration</a>.
///
/// @nodoc
class ProxyConfigurationMetadata {
  /// The Amazon Resource Name (ARN) of a proxy configuration.
  final String? arn;

  /// The descriptive name of the proxy configuration. You can't change the name
  /// of a proxy configuration after you create it.
  final String? name;

  ProxyConfigurationMetadata({
    this.arn,
    this.name,
  });

  factory ProxyConfigurationMetadata.fromJson(Map<String, dynamic> json) {
    return ProxyConfigurationMetadata(
      arn: json['Arn'] as String?,
      name: json['Name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final name = this.name;
    return {
      if (arn != null) 'Arn': arn,
      if (name != null) 'Name': name,
    };
  }
}

/// High-level information about a proxy, returned by operations like create and
/// describe. You can use the information provided in the metadata to retrieve
/// and manage a proxy. You can retrieve all objects for a proxy by calling
/// <a>DescribeProxy</a>.
///
/// @nodoc
class ProxyMetadata {
  /// The Amazon Resource Name (ARN) of a proxy.
  final String? arn;

  /// The descriptive name of the proxy. You can't change the name of a proxy
  /// after you create it.
  final String? name;

  ProxyMetadata({
    this.arn,
    this.name,
  });

  factory ProxyMetadata.fromJson(Map<String, dynamic> json) {
    return ProxyMetadata(
      arn: json['Arn'] as String?,
      name: json['Name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final name = this.name;
    return {
      if (arn != null) 'Arn': arn,
      if (name != null) 'Name': name,
    };
  }
}

/// An array of objects with metadata about the requested
/// <code>FlowOperation</code>.
///
/// @nodoc
class FlowOperationMetadata {
  /// A unique identifier for the flow operation. This ID is returned in the
  /// responses to start and list commands. You provide to describe commands.
  final String? flowOperationId;

  /// Returns the status of the flow operation. This string is returned in the
  /// responses to start, list, and describe commands.
  ///
  /// If the status is <code>COMPLETED_WITH_ERRORS</code>, results may be returned
  /// with any number of <code>Flows</code> missing from the response. If the
  /// status is <code>FAILED</code>, <code>Flows</code> returned will be empty.
  final FlowOperationStatus? flowOperationStatus;

  /// Defines the type of <code>FlowOperation</code>.
  final FlowOperationType? flowOperationType;

  /// A timestamp indicating when the Suricata engine identified flows impacted by
  /// an operation.
  final DateTime? flowRequestTimestamp;

  FlowOperationMetadata({
    this.flowOperationId,
    this.flowOperationStatus,
    this.flowOperationType,
    this.flowRequestTimestamp,
  });

  factory FlowOperationMetadata.fromJson(Map<String, dynamic> json) {
    return FlowOperationMetadata(
      flowOperationId: json['FlowOperationId'] as String?,
      flowOperationStatus: (json['FlowOperationStatus'] as String?)
          ?.let(FlowOperationStatus.fromString),
      flowOperationType: (json['FlowOperationType'] as String?)
          ?.let(FlowOperationType.fromString),
      flowRequestTimestamp: timeStampFromJson(json['FlowRequestTimestamp']),
    );
  }

  Map<String, dynamic> toJson() {
    final flowOperationId = this.flowOperationId;
    final flowOperationStatus = this.flowOperationStatus;
    final flowOperationType = this.flowOperationType;
    final flowRequestTimestamp = this.flowRequestTimestamp;
    return {
      if (flowOperationId != null) 'FlowOperationId': flowOperationId,
      if (flowOperationStatus != null)
        'FlowOperationStatus': flowOperationStatus.value,
      if (flowOperationType != null)
        'FlowOperationType': flowOperationType.value,
      if (flowRequestTimestamp != null)
        'FlowRequestTimestamp': unixTimestampToJson(flowRequestTimestamp),
    };
  }
}

/// @nodoc
class FlowOperationType {
  static const flowFlush = FlowOperationType._('FLOW_FLUSH');
  static const flowCapture = FlowOperationType._('FLOW_CAPTURE');

  final String value;

  const FlowOperationType._(this.value);

  static const values = [flowFlush, flowCapture];

  static FlowOperationType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => FlowOperationType._(value));

  @override
  bool operator ==(other) => other is FlowOperationType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Any number of arrays, where each array is a single flow identified in the
/// scope of the operation. If multiple flows were in the scope of the
/// operation, multiple <code>Flows</code> arrays are returned.
///
/// @nodoc
class Flow {
  /// Returned as info about age of the flows identified by the flow operation.
  final int? age;

  /// Returns the number of bytes received or transmitted in a specific flow.
  final int? byteCount;
  final Address? destinationAddress;

  /// The destination port to inspect for. You can specify an individual port, for
  /// example <code>1994</code> and you can specify a port range, for example
  /// <code>1990:1994</code>. To match with any port, specify <code>ANY</code>.
  final String? destinationPort;

  /// Returns the total number of data packets received or transmitted in a flow.
  final int? packetCount;

  /// The protocols to inspect for, specified using the assigned internet protocol
  /// number (IANA) for each protocol. If not specified, this matches with any
  /// protocol.
  final String? protocol;
  final Address? sourceAddress;

  /// The source port to inspect for. You can specify an individual port, for
  /// example <code>1994</code> and you can specify a port range, for example
  /// <code>1990:1994</code>. To match with any port, specify <code>ANY</code>.
  final String? sourcePort;

  Flow({
    this.age,
    this.byteCount,
    this.destinationAddress,
    this.destinationPort,
    this.packetCount,
    this.protocol,
    this.sourceAddress,
    this.sourcePort,
  });

  factory Flow.fromJson(Map<String, dynamic> json) {
    return Flow(
      age: json['Age'] as int?,
      byteCount: json['ByteCount'] as int?,
      destinationAddress: json['DestinationAddress'] != null
          ? Address.fromJson(json['DestinationAddress'] as Map<String, dynamic>)
          : null,
      destinationPort: json['DestinationPort'] as String?,
      packetCount: json['PacketCount'] as int?,
      protocol: json['Protocol'] as String?,
      sourceAddress: json['SourceAddress'] != null
          ? Address.fromJson(json['SourceAddress'] as Map<String, dynamic>)
          : null,
      sourcePort: json['SourcePort'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final age = this.age;
    final byteCount = this.byteCount;
    final destinationAddress = this.destinationAddress;
    final destinationPort = this.destinationPort;
    final packetCount = this.packetCount;
    final protocol = this.protocol;
    final sourceAddress = this.sourceAddress;
    final sourcePort = this.sourcePort;
    return {
      if (age != null) 'Age': age,
      if (byteCount != null) 'ByteCount': byteCount,
      if (destinationAddress != null) 'DestinationAddress': destinationAddress,
      if (destinationPort != null) 'DestinationPort': destinationPort,
      if (packetCount != null) 'PacketCount': packetCount,
      if (protocol != null) 'Protocol': protocol,
      if (sourceAddress != null) 'SourceAddress': sourceAddress,
      if (sourcePort != null) 'SourcePort': sourcePort,
    };
  }
}

/// High-level information about a firewall, returned by operations like create
/// and describe. You can use the information provided in the metadata to
/// retrieve and manage a firewall.
///
/// @nodoc
class FirewallMetadata {
  /// The Amazon Resource Name (ARN) of the firewall.
  final String? firewallArn;

  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  final String? firewallName;

  /// The unique identifier of the transit gateway attachment associated with this
  /// firewall. This field is only present for transit gateway-attached firewalls.
  final String? transitGatewayAttachmentId;

  FirewallMetadata({
    this.firewallArn,
    this.firewallName,
    this.transitGatewayAttachmentId,
  });

  factory FirewallMetadata.fromJson(Map<String, dynamic> json) {
    return FirewallMetadata(
      firewallArn: json['FirewallArn'] as String?,
      firewallName: json['FirewallName'] as String?,
      transitGatewayAttachmentId: json['TransitGatewayAttachmentId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final firewallArn = this.firewallArn;
    final firewallName = this.firewallName;
    final transitGatewayAttachmentId = this.transitGatewayAttachmentId;
    return {
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (firewallName != null) 'FirewallName': firewallName,
      if (transitGatewayAttachmentId != null)
        'TransitGatewayAttachmentId': transitGatewayAttachmentId,
    };
  }
}

/// High-level information about a firewall policy, returned by operations like
/// create and describe. You can use the information provided in the metadata to
/// retrieve and manage a firewall policy. You can retrieve all objects for a
/// firewall policy by calling <a>DescribeFirewallPolicy</a>.
///
/// @nodoc
class FirewallPolicyMetadata {
  /// The Amazon Resource Name (ARN) of the firewall policy.
  final String? arn;

  /// The descriptive name of the firewall policy. You can't change the name of a
  /// firewall policy after you create it.
  final String? name;

  FirewallPolicyMetadata({
    this.arn,
    this.name,
  });

  factory FirewallPolicyMetadata.fromJson(Map<String, dynamic> json) {
    return FirewallPolicyMetadata(
      arn: json['Arn'] as String?,
      name: json['Name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final name = this.name;
    return {
      if (arn != null) 'Arn': arn,
      if (name != null) 'Name': name,
    };
  }
}

/// The metadata for a container association returned by
/// <code>ListContainerAssociations</code>. Contains the ARN and name that you
/// use to identify the container association in other operations.
///
/// @nodoc
class ContainerAssociationSummary {
  /// The Amazon Resource Name (ARN) of the container association.
  final String? arn;

  /// The descriptive name of the container association.
  final String? name;

  ContainerAssociationSummary({
    this.arn,
    this.name,
  });

  factory ContainerAssociationSummary.fromJson(Map<String, dynamic> json) {
    return ContainerAssociationSummary(
      arn: json['Arn'] as String?,
      name: json['Name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final name = this.name;
    return {
      if (arn != null) 'Arn': arn,
      if (name != null) 'Name': name,
    };
  }
}

/// A report that captures key activity from the last 30 days of network traffic
/// monitored by your firewall.
///
/// You can generate up to one report per traffic type, per 30 day period. For
/// example, when you successfully create an HTTP traffic report, you cannot
/// create another HTTP traffic report until 30 days pass. Alternatively, if you
/// generate a report that combines metrics on both HTTP and HTTPS traffic, you
/// cannot create another report for either traffic type until 30 days pass.
///
/// @nodoc
class AnalysisReport {
  /// The unique ID of the query that ran when you requested an analysis report.
  final String? analysisReportId;

  /// The type of traffic that will be used to generate a report.
  final EnabledAnalysisType? analysisType;

  /// The date and time the analysis report was ran.
  final DateTime? reportTime;

  /// The status of the analysis report you specify. Statuses include
  /// <code>RUNNING</code>, <code>COMPLETED</code>, or <code>FAILED</code>.
  final String? status;

  AnalysisReport({
    this.analysisReportId,
    this.analysisType,
    this.reportTime,
    this.status,
  });

  factory AnalysisReport.fromJson(Map<String, dynamic> json) {
    return AnalysisReport(
      analysisReportId: json['AnalysisReportId'] as String?,
      analysisType: (json['AnalysisType'] as String?)
          ?.let(EnabledAnalysisType.fromString),
      reportTime: timeStampFromJson(json['ReportTime']),
      status: json['Status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final analysisReportId = this.analysisReportId;
    final analysisType = this.analysisType;
    final reportTime = this.reportTime;
    final status = this.status;
    return {
      if (analysisReportId != null) 'AnalysisReportId': analysisReportId,
      if (analysisType != null) 'AnalysisType': analysisType.value,
      if (reportTime != null) 'ReportTime': unixTimestampToJson(reportTime),
      if (status != null) 'Status': status,
    };
  }
}

/// The results of a <code>COMPLETED</code> analysis report generated with
/// <a>StartAnalysisReport</a>.
///
/// For an example of traffic analysis report results, see the response syntax
/// of <a>GetAnalysisReportResults</a>.
///
/// @nodoc
class AnalysisTypeReportResult {
  /// The most frequently accessed domains.
  final String? domain;

  /// The date and time any domain was first accessed (within the last 30 day
  /// period).
  final DateTime? firstAccessed;

  /// The number of attempts made to access a observed domain.
  final Hits? hits;

  /// The date and time any domain was last accessed (within the last 30 day
  /// period).
  final DateTime? lastAccessed;

  /// The type of traffic captured by the analysis report.
  final String? protocol;

  /// The number of unique source IP addresses that connected to a domain.
  final UniqueSources? uniqueSources;

  AnalysisTypeReportResult({
    this.domain,
    this.firstAccessed,
    this.hits,
    this.lastAccessed,
    this.protocol,
    this.uniqueSources,
  });

  factory AnalysisTypeReportResult.fromJson(Map<String, dynamic> json) {
    return AnalysisTypeReportResult(
      domain: json['Domain'] as String?,
      firstAccessed: timeStampFromJson(json['FirstAccessed']),
      hits: json['Hits'] != null
          ? Hits.fromJson(json['Hits'] as Map<String, dynamic>)
          : null,
      lastAccessed: timeStampFromJson(json['LastAccessed']),
      protocol: json['Protocol'] as String?,
      uniqueSources: json['UniqueSources'] != null
          ? UniqueSources.fromJson(
              json['UniqueSources'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final domain = this.domain;
    final firstAccessed = this.firstAccessed;
    final hits = this.hits;
    final lastAccessed = this.lastAccessed;
    final protocol = this.protocol;
    final uniqueSources = this.uniqueSources;
    return {
      if (domain != null) 'Domain': domain,
      if (firstAccessed != null)
        'FirstAccessed': unixTimestampToJson(firstAccessed),
      if (hits != null) 'Hits': hits,
      if (lastAccessed != null)
        'LastAccessed': unixTimestampToJson(lastAccessed),
      if (protocol != null) 'Protocol': protocol,
      if (uniqueSources != null) 'UniqueSources': uniqueSources,
    };
  }
}

/// Attempts made to a access domain.
///
/// @nodoc
class Hits {
  /// The number of attempts made to access a domain.
  final int? count;

  Hits({
    this.count,
  });

  factory Hits.fromJson(Map<String, dynamic> json) {
    return Hits(
      count: json['Count'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final count = this.count;
    return {
      if (count != null) 'Count': count,
    };
  }
}

/// A unique source IP address that connected to a domain.
///
/// @nodoc
class UniqueSources {
  /// The number of unique source IP addresses that connected to a domain.
  final int? count;

  UniqueSources({
    this.count,
  });

  factory UniqueSources.fromJson(Map<String, dynamic> json) {
    return UniqueSources(
      count: json['Count'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final count = this.count;
    return {
      if (count != null) 'Count': count,
    };
  }
}

/// The ID for a subnet that's used in an association with a firewall. This is
/// used in <a>CreateFirewall</a>, <a>AssociateSubnets</a>, and
/// <a>CreateVpcEndpointAssociation</a>. Network Firewall creates an instance of
/// the associated firewall in each subnet that you specify, to filter traffic
/// in the subnet's Availability Zone.
///
/// @nodoc
class SubnetMapping {
  /// The unique identifier for the subnet.
  final String subnetId;

  /// The subnet's IP address type. You can't change the IP address type after you
  /// create the subnet.
  final IPAddressType? iPAddressType;

  SubnetMapping({
    required this.subnetId,
    this.iPAddressType,
  });

  factory SubnetMapping.fromJson(Map<String, dynamic> json) {
    return SubnetMapping(
      subnetId: (json['SubnetId'] as String?) ?? '',
      iPAddressType:
          (json['IPAddressType'] as String?)?.let(IPAddressType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final subnetId = this.subnetId;
    final iPAddressType = this.iPAddressType;
    return {
      'SubnetId': subnetId,
      if (iPAddressType != null) 'IPAddressType': iPAddressType.value,
    };
  }
}

/// @nodoc
class IPAddressType {
  static const dualstack = IPAddressType._('DUALSTACK');
  static const ipv4 = IPAddressType._('IPV4');
  static const ipv6 = IPAddressType._('IPV6');

  final String value;

  const IPAddressType._(this.value);

  static const values = [dualstack, ipv4, ipv6];

  static IPAddressType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => IPAddressType._(value));

  @override
  bool operator ==(other) => other is IPAddressType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Defines the mapping between an Availability Zone and a firewall endpoint for
/// a transit gateway-attached firewall. Each mapping represents where the
/// firewall can process traffic. You use these mappings when calling
/// <a>CreateFirewall</a>, <a>AssociateAvailabilityZones</a>, and
/// <a>DisassociateAvailabilityZones</a>.
///
/// To retrieve the current Availability Zone mappings for a firewall, use
/// <a>DescribeFirewall</a>.
///
/// @nodoc
class AvailabilityZoneMapping {
  /// The ID of the Availability Zone where the firewall endpoint is located. For
  /// example, <code>us-east-2a</code>. The Availability Zone must be in the same
  /// Region as the transit gateway.
  final String availabilityZone;

  AvailabilityZoneMapping({
    required this.availabilityZone,
  });

  factory AvailabilityZoneMapping.fromJson(Map<String, dynamic> json) {
    return AvailabilityZoneMapping(
      availabilityZone: (json['AvailabilityZone'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final availabilityZone = this.availabilityZone;
    return {
      'AvailabilityZone': availabilityZone,
    };
  }
}

/// A VPC endpoint association defines a single subnet to use for a firewall
/// endpoint for a <code>Firewall</code>. You can define VPC endpoint
/// associations only in the Availability Zones that already have a subnet
/// mapping defined in the <code>Firewall</code> resource.
/// <note>
/// You can retrieve the list of Availability Zones that are available for use
/// by calling <code>DescribeFirewallMetadata</code>.
/// </note>
/// To manage firewall endpoints, first, in the <code>Firewall</code>
/// specification, you specify a single VPC and one subnet for each of the
/// Availability Zones where you want to use the firewall. Then you can define
/// additional endpoints as VPC endpoint associations.
///
/// You can use VPC endpoint associations to expand the protections of the
/// firewall as follows:
///
/// <ul>
/// <li>
/// <b>Protect multiple VPCs with a single firewall</b> - You can use the
/// firewall to protect other VPCs, either in your account or in accounts where
/// the firewall is shared. You can only specify Availability Zones that already
/// have a firewall endpoint defined in the <code>Firewall</code> subnet
/// mappings.
/// </li>
/// <li>
/// <b>Define multiple firewall endpoints for a VPC in an Availability Zone</b>
/// - You can create additional firewall endpoints for the VPC that you have
/// defined in the firewall, in any Availability Zone that already has an
/// endpoint defined in the <code>Firewall</code> subnet mappings. You can
/// create multiple VPC endpoint associations for any other VPC where you use
/// the firewall.
/// </li>
/// </ul>
/// You can use Resource Access Manager to share a <code>Firewall</code> that
/// you own with other accounts, which gives them the ability to use the
/// firewall to create VPC endpoint associations. For information about sharing
/// a firewall, see <code>PutResourcePolicy</code> in this guide and see <a
/// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/sharing.html">Sharing
/// Network Firewall resources</a> in the <i>Network Firewall Developer
/// Guide</i>.
///
/// The status of the VPC endpoint association, which indicates whether it's
/// ready to filter network traffic, is provided in the corresponding
/// <a>VpcEndpointAssociationStatus</a>. You can retrieve both the association
/// and its status by calling <a>DescribeVpcEndpointAssociation</a>.
///
/// @nodoc
class VpcEndpointAssociation {
  /// The Amazon Resource Name (ARN) of the firewall.
  final String firewallArn;
  final SubnetMapping subnetMapping;

  /// The Amazon Resource Name (ARN) of a VPC endpoint association.
  final String vpcEndpointAssociationArn;

  /// The unique identifier of the VPC for the endpoint association.
  final String vpcId;

  /// A description of the VPC endpoint association.
  final String? description;

  /// The key:value pairs to associate with the resource.
  final List<Tag>? tags;

  /// The unique identifier of the VPC endpoint association.
  final String? vpcEndpointAssociationId;

  VpcEndpointAssociation({
    required this.firewallArn,
    required this.subnetMapping,
    required this.vpcEndpointAssociationArn,
    required this.vpcId,
    this.description,
    this.tags,
    this.vpcEndpointAssociationId,
  });

  factory VpcEndpointAssociation.fromJson(Map<String, dynamic> json) {
    return VpcEndpointAssociation(
      firewallArn: (json['FirewallArn'] as String?) ?? '',
      subnetMapping: SubnetMapping.fromJson(
          (json['SubnetMapping'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      vpcEndpointAssociationArn:
          (json['VpcEndpointAssociationArn'] as String?) ?? '',
      vpcId: (json['VpcId'] as String?) ?? '',
      description: json['Description'] as String?,
      tags: (json['Tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
      vpcEndpointAssociationId: json['VpcEndpointAssociationId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final firewallArn = this.firewallArn;
    final subnetMapping = this.subnetMapping;
    final vpcEndpointAssociationArn = this.vpcEndpointAssociationArn;
    final vpcId = this.vpcId;
    final description = this.description;
    final tags = this.tags;
    final vpcEndpointAssociationId = this.vpcEndpointAssociationId;
    return {
      'FirewallArn': firewallArn,
      'SubnetMapping': subnetMapping,
      'VpcEndpointAssociationArn': vpcEndpointAssociationArn,
      'VpcId': vpcId,
      if (description != null) 'Description': description,
      if (tags != null) 'Tags': tags,
      if (vpcEndpointAssociationId != null)
        'VpcEndpointAssociationId': vpcEndpointAssociationId,
    };
  }
}

/// Detailed information about the current status of a
/// <a>VpcEndpointAssociation</a>. You can retrieve this by calling
/// <a>DescribeVpcEndpointAssociation</a> and providing the VPC endpoint
/// association ARN.
///
/// @nodoc
class VpcEndpointAssociationStatus {
  /// The readiness of the configured firewall endpoint to handle network traffic.
  final FirewallStatusValue status;

  /// The list of the Availability Zone sync states for all subnets that are
  /// defined by the firewall.
  final Map<String, AZSyncState>? associationSyncState;

  VpcEndpointAssociationStatus({
    required this.status,
    this.associationSyncState,
  });

  factory VpcEndpointAssociationStatus.fromJson(Map<String, dynamic> json) {
    return VpcEndpointAssociationStatus(
      status: FirewallStatusValue.fromString((json['Status'] as String?) ?? ''),
      associationSyncState:
          (json['AssociationSyncState'] as Map<String, dynamic>?)?.map((k, e) =>
              MapEntry(k, AZSyncState.fromJson(e as Map<String, dynamic>))),
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    final associationSyncState = this.associationSyncState;
    return {
      'Status': status.value,
      if (associationSyncState != null)
        'AssociationSyncState': associationSyncState,
    };
  }
}

/// @nodoc
class FirewallStatusValue {
  static const provisioning = FirewallStatusValue._('PROVISIONING');
  static const deleting = FirewallStatusValue._('DELETING');
  static const ready = FirewallStatusValue._('READY');

  final String value;

  const FirewallStatusValue._(this.value);

  static const values = [provisioning, deleting, ready];

  static FirewallStatusValue fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => FirewallStatusValue._(value));

  @override
  bool operator ==(other) =>
      other is FirewallStatusValue && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The status of the firewall endpoint defined by a
/// <code>VpcEndpointAssociation</code>.
///
/// @nodoc
class AZSyncState {
  final Attachment? attachment;

  AZSyncState({
    this.attachment,
  });

  factory AZSyncState.fromJson(Map<String, dynamic> json) {
    return AZSyncState(
      attachment: json['Attachment'] != null
          ? Attachment.fromJson(json['Attachment'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final attachment = this.attachment;
    return {
      if (attachment != null) 'Attachment': attachment,
    };
  }
}

/// The definition and status of the firewall endpoint for a single subnet. In
/// each configured subnet, Network Firewall instantiates a firewall endpoint to
/// handle network traffic.
///
/// This data type is used for any firewall endpoint type:
///
/// <ul>
/// <li>
/// For <code>Firewall.SubnetMappings</code>, this <code>Attachment</code> is
/// part of the <code>FirewallStatus</code> sync states information. You define
/// firewall subnets using <code>CreateFirewall</code> and
/// <code>AssociateSubnets</code>.
/// </li>
/// <li>
/// For <code>VpcEndpointAssociation</code>, this <code>Attachment</code> is
/// part of the <code>VpcEndpointAssociationStatus</code> sync states
/// information. You define these subnets using
/// <code>CreateVpcEndpointAssociation</code>.
/// </li>
/// </ul>
///
/// @nodoc
class Attachment {
  /// The DNS name that resolves to the firewall endpoint in the subnet. This is
  /// populated for proxy mode firewalls, where clients direct traffic to the
  /// firewall's proxy using this name.
  final String? dnsName;

  /// The identifier of the firewall endpoint that Network Firewall has
  /// instantiated in the subnet. You use this to identify the firewall endpoint
  /// in the VPC route tables, when you redirect the VPC traffic through the
  /// endpoint.
  final String? endpointId;

  /// The current status of the firewall endpoint instantiation in the subnet.
  ///
  /// When this value is <code>READY</code>, the endpoint is available to handle
  /// network traffic. Otherwise, this value reflects its state, for example
  /// <code>CREATING</code> or <code>DELETING</code>.
  final AttachmentStatus? status;

  /// If Network Firewall fails to create or delete the firewall endpoint in the
  /// subnet, it populates this with the reason for the error or failure and how
  /// to resolve it. A <code>FAILED</code> status indicates a non-recoverable
  /// state, and a <code>ERROR</code> status indicates an issue that you can fix.
  /// Depending on the error, it can take as many as 15 minutes to populate this
  /// field. For more information about the causes for failiure or errors and
  /// solutions available for this field, see <a
  /// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/firewall-troubleshooting-endpoint-failures.html">Troubleshooting
  /// firewall endpoint failures</a> in the <i>Network Firewall Developer
  /// Guide</i>.
  final String? statusMessage;

  /// The unique identifier of the subnet that you've specified to be used for a
  /// firewall endpoint.
  final String? subnetId;

  Attachment({
    this.dnsName,
    this.endpointId,
    this.status,
    this.statusMessage,
    this.subnetId,
  });

  factory Attachment.fromJson(Map<String, dynamic> json) {
    return Attachment(
      dnsName: json['DnsName'] as String?,
      endpointId: json['EndpointId'] as String?,
      status: (json['Status'] as String?)?.let(AttachmentStatus.fromString),
      statusMessage: json['StatusMessage'] as String?,
      subnetId: json['SubnetId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dnsName = this.dnsName;
    final endpointId = this.endpointId;
    final status = this.status;
    final statusMessage = this.statusMessage;
    final subnetId = this.subnetId;
    return {
      if (dnsName != null) 'DnsName': dnsName,
      if (endpointId != null) 'EndpointId': endpointId,
      if (status != null) 'Status': status.value,
      if (statusMessage != null) 'StatusMessage': statusMessage,
      if (subnetId != null) 'SubnetId': subnetId,
    };
  }
}

/// @nodoc
class AttachmentStatus {
  static const creating = AttachmentStatus._('CREATING');
  static const deleting = AttachmentStatus._('DELETING');
  static const failed = AttachmentStatus._('FAILED');
  static const error = AttachmentStatus._('ERROR');
  static const scaling = AttachmentStatus._('SCALING');
  static const ready = AttachmentStatus._('READY');

  final String value;

  const AttachmentStatus._(this.value);

  static const values = [creating, deleting, failed, error, scaling, ready];

  static AttachmentStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AttachmentStatus._(value));

  @override
  bool operator ==(other) => other is AttachmentStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A complex type containing summaries of security protections provided by a
/// rule group.
///
/// Network Firewall extracts this information from selected fields in the rule
/// group's Suricata rules, based on your <a>SummaryConfiguration</a> settings.
///
/// @nodoc
class Summary {
  /// An array of <a>RuleSummary</a> objects containing individual rule details
  /// that had been configured by the rulegroup's SummaryConfiguration.
  final List<RuleSummary>? ruleSummaries;

  Summary({
    this.ruleSummaries,
  });

  factory Summary.fromJson(Map<String, dynamic> json) {
    return Summary(
      ruleSummaries: (json['RuleSummaries'] as List?)
          ?.nonNulls
          .map((e) => RuleSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final ruleSummaries = this.ruleSummaries;
    return {
      if (ruleSummaries != null) 'RuleSummaries': ruleSummaries,
    };
  }
}

/// A complex type containing details about a Suricata rule. Contains:
///
/// <ul>
/// <li>
/// <code>SID</code>
/// </li>
/// <li>
/// <code>Msg</code>
/// </li>
/// <li>
/// <code>Metadata</code>
/// </li>
/// </ul>
/// Summaries are available for rule groups you manage and for active threat
/// defense Amazon Web Services managed rule groups.
///
/// @nodoc
class RuleSummary {
  /// The contents of the rule's metadata.
  final String? metadata;

  /// The contents taken from the rule's msg field.
  final String? msg;

  /// The unique identifier (Signature ID) of the Suricata rule.
  final String? sid;

  RuleSummary({
    this.metadata,
    this.msg,
    this.sid,
  });

  factory RuleSummary.fromJson(Map<String, dynamic> json) {
    return RuleSummary(
      metadata: json['Metadata'] as String?,
      msg: json['Msg'] as String?,
      sid: json['SID'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final metadata = this.metadata;
    final msg = this.msg;
    final sid = this.sid;
    return {
      if (metadata != null) 'Metadata': metadata,
      if (msg != null) 'Msg': msg,
      if (sid != null) 'SID': sid,
    };
  }
}

/// Collections of related proxy filtering rules. Rule groups help you manage
/// and reuse sets of rules across multiple proxy configurations.
///
/// @nodoc
class ProxyRuleGroup {
  /// Time the Proxy Rule Group was created.
  final DateTime? createTime;

  /// Time the Proxy Rule Group was deleted.
  final DateTime? deleteTime;

  /// A description of the proxy rule group.
  final String? description;

  /// The Amazon Resource Name (ARN) of a proxy rule group.
  final String? proxyRuleGroupArn;

  /// The descriptive name of the proxy rule group. You can't change the name of a
  /// proxy rule group after you create it.
  final String? proxyRuleGroupName;

  /// Individual rules that define match conditions and actions for
  /// application-layer traffic. Rules specify what to inspect (domains, headers,
  /// methods) and what action to take (allow, deny, alert).
  final ProxyRulesByRequestPhase? rules;

  /// The key:value pairs to associate with the resource.
  final List<Tag>? tags;

  ProxyRuleGroup({
    this.createTime,
    this.deleteTime,
    this.description,
    this.proxyRuleGroupArn,
    this.proxyRuleGroupName,
    this.rules,
    this.tags,
  });

  factory ProxyRuleGroup.fromJson(Map<String, dynamic> json) {
    return ProxyRuleGroup(
      createTime: timeStampFromJson(json['CreateTime']),
      deleteTime: timeStampFromJson(json['DeleteTime']),
      description: json['Description'] as String?,
      proxyRuleGroupArn: json['ProxyRuleGroupArn'] as String?,
      proxyRuleGroupName: json['ProxyRuleGroupName'] as String?,
      rules: json['Rules'] != null
          ? ProxyRulesByRequestPhase.fromJson(
              json['Rules'] as Map<String, dynamic>)
          : null,
      tags: (json['Tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final createTime = this.createTime;
    final deleteTime = this.deleteTime;
    final description = this.description;
    final proxyRuleGroupArn = this.proxyRuleGroupArn;
    final proxyRuleGroupName = this.proxyRuleGroupName;
    final rules = this.rules;
    final tags = this.tags;
    return {
      if (createTime != null) 'CreateTime': unixTimestampToJson(createTime),
      if (deleteTime != null) 'DeleteTime': unixTimestampToJson(deleteTime),
      if (description != null) 'Description': description,
      if (proxyRuleGroupArn != null) 'ProxyRuleGroupArn': proxyRuleGroupArn,
      if (proxyRuleGroupName != null) 'ProxyRuleGroupName': proxyRuleGroupName,
      if (rules != null) 'Rules': rules,
      if (tags != null) 'Tags': tags,
    };
  }
}

/// Evaluation points in the traffic flow where rules are applied. There are
/// three phases in a traffic where the rule match is applied.
///
/// @nodoc
class ProxyRulesByRequestPhase {
  /// After receiving response.
  final List<ProxyRule>? postRESPONSE;

  /// Before domain resolution.
  final List<ProxyRule>? preDNS;

  /// After DNS, before request.
  final List<ProxyRule>? preREQUEST;

  ProxyRulesByRequestPhase({
    this.postRESPONSE,
    this.preDNS,
    this.preREQUEST,
  });

  factory ProxyRulesByRequestPhase.fromJson(Map<String, dynamic> json) {
    return ProxyRulesByRequestPhase(
      postRESPONSE: (json['PostRESPONSE'] as List?)
          ?.nonNulls
          .map((e) => ProxyRule.fromJson(e as Map<String, dynamic>))
          .toList(),
      preDNS: (json['PreDNS'] as List?)
          ?.nonNulls
          .map((e) => ProxyRule.fromJson(e as Map<String, dynamic>))
          .toList(),
      preREQUEST: (json['PreREQUEST'] as List?)
          ?.nonNulls
          .map((e) => ProxyRule.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final postRESPONSE = this.postRESPONSE;
    final preDNS = this.preDNS;
    final preREQUEST = this.preREQUEST;
    return {
      if (postRESPONSE != null) 'PostRESPONSE': postRESPONSE,
      if (preDNS != null) 'PreDNS': preDNS,
      if (preREQUEST != null) 'PreREQUEST': preREQUEST,
    };
  }
}

/// Proxy attached to a NAT gateway.
///
/// @nodoc
class DescribeProxyResource {
  /// Time the Proxy was created.
  final DateTime? createTime;

  /// Time the Proxy was deleted.
  final DateTime? deleteTime;

  /// Failure code for cases when the Proxy fails to attach or update.
  final String? failureCode;

  /// Failure message for cases when the Proxy fails to attach or update.
  final String? failureMessage;

  /// Listener properties for HTTP and HTTPS traffic.
  final List<ListenerProperty>? listenerProperties;

  /// The NAT Gateway for the proxy.
  final String? natGatewayId;

  /// The private DNS name of the Proxy.
  final String? privateDNSName;

  /// The Amazon Resource Name (ARN) of a proxy.
  final String? proxyArn;

  /// The Amazon Resource Name (ARN) of a proxy configuration.
  final String? proxyConfigurationArn;

  /// The descriptive name of the proxy configuration. You can't change the name
  /// of a proxy configuration after you create it.
  final String? proxyConfigurationName;

  /// Current modification status of the Proxy.
  final ProxyModifyState? proxyModifyState;

  /// The descriptive name of the proxy. You can't change the name of a proxy
  /// after you create it.
  final String? proxyName;

  /// Current attachment/detachment status of the Proxy.
  final ProxyState? proxyState;

  /// The key:value pairs to associate with the resource.
  final List<Tag>? tags;

  /// TLS decryption on traffic to filter on attributes in the HTTP header.
  final TlsInterceptProperties? tlsInterceptProperties;

  /// Time the Proxy was updated.
  final DateTime? updateTime;

  /// The service endpoint created in the VPC.
  final String? vpcEndpointServiceName;

  DescribeProxyResource({
    this.createTime,
    this.deleteTime,
    this.failureCode,
    this.failureMessage,
    this.listenerProperties,
    this.natGatewayId,
    this.privateDNSName,
    this.proxyArn,
    this.proxyConfigurationArn,
    this.proxyConfigurationName,
    this.proxyModifyState,
    this.proxyName,
    this.proxyState,
    this.tags,
    this.tlsInterceptProperties,
    this.updateTime,
    this.vpcEndpointServiceName,
  });

  factory DescribeProxyResource.fromJson(Map<String, dynamic> json) {
    return DescribeProxyResource(
      createTime: timeStampFromJson(json['CreateTime']),
      deleteTime: timeStampFromJson(json['DeleteTime']),
      failureCode: json['FailureCode'] as String?,
      failureMessage: json['FailureMessage'] as String?,
      listenerProperties: (json['ListenerProperties'] as List?)
          ?.nonNulls
          .map((e) => ListenerProperty.fromJson(e as Map<String, dynamic>))
          .toList(),
      natGatewayId: json['NatGatewayId'] as String?,
      privateDNSName: json['PrivateDNSName'] as String?,
      proxyArn: json['ProxyArn'] as String?,
      proxyConfigurationArn: json['ProxyConfigurationArn'] as String?,
      proxyConfigurationName: json['ProxyConfigurationName'] as String?,
      proxyModifyState: (json['ProxyModifyState'] as String?)
          ?.let(ProxyModifyState.fromString),
      proxyName: json['ProxyName'] as String?,
      proxyState: (json['ProxyState'] as String?)?.let(ProxyState.fromString),
      tags: (json['Tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
      tlsInterceptProperties: json['TlsInterceptProperties'] != null
          ? TlsInterceptProperties.fromJson(
              json['TlsInterceptProperties'] as Map<String, dynamic>)
          : null,
      updateTime: timeStampFromJson(json['UpdateTime']),
      vpcEndpointServiceName: json['VpcEndpointServiceName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final createTime = this.createTime;
    final deleteTime = this.deleteTime;
    final failureCode = this.failureCode;
    final failureMessage = this.failureMessage;
    final listenerProperties = this.listenerProperties;
    final natGatewayId = this.natGatewayId;
    final privateDNSName = this.privateDNSName;
    final proxyArn = this.proxyArn;
    final proxyConfigurationArn = this.proxyConfigurationArn;
    final proxyConfigurationName = this.proxyConfigurationName;
    final proxyModifyState = this.proxyModifyState;
    final proxyName = this.proxyName;
    final proxyState = this.proxyState;
    final tags = this.tags;
    final tlsInterceptProperties = this.tlsInterceptProperties;
    final updateTime = this.updateTime;
    final vpcEndpointServiceName = this.vpcEndpointServiceName;
    return {
      if (createTime != null) 'CreateTime': unixTimestampToJson(createTime),
      if (deleteTime != null) 'DeleteTime': unixTimestampToJson(deleteTime),
      if (failureCode != null) 'FailureCode': failureCode,
      if (failureMessage != null) 'FailureMessage': failureMessage,
      if (listenerProperties != null) 'ListenerProperties': listenerProperties,
      if (natGatewayId != null) 'NatGatewayId': natGatewayId,
      if (privateDNSName != null) 'PrivateDNSName': privateDNSName,
      if (proxyArn != null) 'ProxyArn': proxyArn,
      if (proxyConfigurationArn != null)
        'ProxyConfigurationArn': proxyConfigurationArn,
      if (proxyConfigurationName != null)
        'ProxyConfigurationName': proxyConfigurationName,
      if (proxyModifyState != null) 'ProxyModifyState': proxyModifyState.value,
      if (proxyName != null) 'ProxyName': proxyName,
      if (proxyState != null) 'ProxyState': proxyState.value,
      if (tags != null) 'Tags': tags,
      if (tlsInterceptProperties != null)
        'TlsInterceptProperties': tlsInterceptProperties,
      if (updateTime != null) 'UpdateTime': unixTimestampToJson(updateTime),
      if (vpcEndpointServiceName != null)
        'VpcEndpointServiceName': vpcEndpointServiceName,
    };
  }
}

/// Contains information about a flow operation, such as related statuses,
/// unique identifiers, and all filters defined in the operation.
///
/// Flow operations let you manage the flows tracked in the flow table, also
/// known as the firewall table.
///
/// A flow is network traffic that is monitored by a firewall, either by
/// stateful or stateless rules. For traffic to be considered part of a flow, it
/// must share Destination, DestinationPort, Direction, Protocol, Source, and
/// SourcePort.
///
/// @nodoc
class FlowOperation {
  /// Defines the scope a flow operation. You can use up to 20 filters to
  /// configure a single flow operation.
  final List<FlowFilter>? flowFilters;

  /// The reqested <code>FlowOperation</code> ignores flows with an age (in
  /// seconds) lower than <code>MinimumFlowAgeInSeconds</code>. You provide this
  /// for start commands.
  final int? minimumFlowAgeInSeconds;

  FlowOperation({
    this.flowFilters,
    this.minimumFlowAgeInSeconds,
  });

  factory FlowOperation.fromJson(Map<String, dynamic> json) {
    return FlowOperation(
      flowFilters: (json['FlowFilters'] as List?)
          ?.nonNulls
          .map((e) => FlowFilter.fromJson(e as Map<String, dynamic>))
          .toList(),
      minimumFlowAgeInSeconds: json['MinimumFlowAgeInSeconds'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final flowFilters = this.flowFilters;
    final minimumFlowAgeInSeconds = this.minimumFlowAgeInSeconds;
    return {
      if (flowFilters != null) 'FlowFilters': flowFilters,
      if (minimumFlowAgeInSeconds != null)
        'MinimumFlowAgeInSeconds': minimumFlowAgeInSeconds,
    };
  }
}

/// High-level information about an Availability Zone where the firewall has an
/// endpoint defined.
///
/// @nodoc
class AvailabilityZoneMetadata {
  /// The IP address type of the Firewall subnet in the Availability Zone. You
  /// can't change the IP address type after you create the subnet.
  final IPAddressType? iPAddressType;

  AvailabilityZoneMetadata({
    this.iPAddressType,
  });

  factory AvailabilityZoneMetadata.fromJson(Map<String, dynamic> json) {
    return AvailabilityZoneMetadata(
      iPAddressType:
          (json['IPAddressType'] as String?)?.let(IPAddressType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final iPAddressType = this.iPAddressType;
    return {
      if (iPAddressType != null) 'IPAddressType': iPAddressType.value,
    };
  }
}

/// A firewall defines the behavior of a firewall, the main VPC where the
/// firewall is used, the Availability Zones where the firewall can be used, and
/// one subnet to use for a firewall endpoint within each of the Availability
/// Zones. The Availability Zones are defined implicitly in the subnet
/// specifications.
///
/// In addition to the firewall endpoints that you define in this
/// <code>Firewall</code> specification, you can create firewall endpoints in
/// <code>VpcEndpointAssociation</code> resources for any VPC, in any
/// Availability Zone where the firewall is already in use.
///
/// The status of the firewall, for example whether it's ready to filter network
/// traffic, is provided in the corresponding <a>FirewallStatus</a>. You can
/// retrieve both the firewall and firewall status by calling
/// <a>DescribeFirewall</a>.
///
/// @nodoc
class Firewall {
  /// The unique identifier for the firewall.
  final String firewallId;

  /// The Amazon Resource Name (ARN) of the firewall policy.
  ///
  /// The relationship of firewall to firewall policy is many to one. Each
  /// firewall requires one firewall policy association, and you can use the same
  /// firewall policy for multiple firewalls.
  final String firewallPolicyArn;

  /// The primary public subnets that Network Firewall is using for the firewall.
  /// Network Firewall creates a firewall endpoint in each subnet. Create a subnet
  /// mapping for each Availability Zone where you want to use the firewall.
  ///
  /// These subnets are all defined for a single, primary VPC, and each must
  /// belong to a different Availability Zone. Each of these subnets establishes
  /// the availability of the firewall in its Availability Zone.
  ///
  /// In addition to these subnets, you can define other endpoints for the
  /// firewall in <code>VpcEndpointAssociation</code> resources. You can define
  /// these additional endpoints for any VPC, and for any of the Availability
  /// Zones where the firewall resource already has a subnet mapping. VPC endpoint
  /// associations give you the ability to protect multiple VPCs using a single
  /// firewall, and to define multiple firewall endpoints for a VPC in a single
  /// Availability Zone.
  final List<SubnetMapping> subnetMappings;

  /// The unique identifier of the VPC where the firewall is in use.
  final String vpcId;

  /// A setting indicating whether the firewall is protected against changes to
  /// its Availability Zone configuration. When set to <code>TRUE</code>, you must
  /// first disable this protection before adding or removing Availability Zones.
  final bool? availabilityZoneChangeProtection;

  /// The Availability Zones where the firewall endpoints are created for a
  /// transit gateway-attached firewall. Each mapping specifies an Availability
  /// Zone where the firewall processes traffic.
  final List<AvailabilityZoneMapping>? availabilityZoneMappings;

  /// A flag indicating whether it is possible to delete the firewall. A setting
  /// of <code>TRUE</code> indicates that the firewall is protected against
  /// deletion. Use this setting to protect against accidentally deleting a
  /// firewall that is in use. When you create a firewall, the operation
  /// initializes this flag to <code>TRUE</code>.
  final bool? deleteProtection;

  /// A description of the firewall.
  final String? description;

  /// An optional setting indicating the specific traffic analysis types to enable
  /// on the firewall.
  final List<EnabledAnalysisType>? enabledAnalysisTypes;

  /// A complex type that contains the Amazon Web Services KMS encryption
  /// configuration settings for your firewall.
  final EncryptionConfiguration? encryptionConfiguration;

  /// The Amazon Resource Name (ARN) of the firewall.
  final String? firewallArn;

  /// The descriptive name of the firewall. You can't change the name of a
  /// firewall after you create it.
  final String? firewallName;

  /// A setting indicating whether the firewall is protected against a change to
  /// the firewall policy association. Use this setting to protect against
  /// accidentally modifying the firewall policy for a firewall that is in use.
  /// When you create a firewall, the operation initializes this setting to
  /// <code>TRUE</code>.
  final bool? firewallPolicyChangeProtection;

  /// The NAT gateways that the firewall uses to proxy traffic. This is set for
  /// proxy mode firewalls, where <code>NoSourcePreservation</code> is
  /// <code>TRUE</code>.
  final List<NatGatewayMapping>? natGatewayMappings;

  /// Indicates whether the firewall operates in proxy mode, in which the source
  /// IP address of the traffic is not preserved. When this value is
  /// <code>TRUE</code>, the firewall proxies traffic through a NAT gateway and
  /// uses the NAT gateway's IP address as the source for traffic reaching the
  /// destination.
  final bool? noSourcePreservation;

  /// The number of <code>VpcEndpointAssociation</code> resources that use this
  /// firewall.
  final int? numberOfAssociations;

  /// The listener configuration for the firewall's proxy. This is set for proxy
  /// mode firewalls, where <code>NoSourcePreservation</code> is
  /// <code>TRUE</code>.
  final ProxySettings? proxySettings;

  /// A setting indicating whether the firewall is protected against changes to
  /// the subnet associations. Use this setting to protect against accidentally
  /// modifying the subnet associations for a firewall that is in use. When you
  /// create a firewall, the operation initializes this setting to
  /// <code>TRUE</code>.
  final bool? subnetChangeProtection;

  ///
  final List<Tag>? tags;

  /// The unique identifier of the transit gateway associated with this firewall.
  /// This field is only present for transit gateway-attached firewalls.
  final String? transitGatewayId;

  /// The Amazon Web Services account ID that owns the transit gateway. This may
  /// be different from the firewall owner's account ID when using a shared
  /// transit gateway.
  final String? transitGatewayOwnerAccountId;

  /// The VPC and subnets for the firewall endpoint. This is set for proxy mode
  /// firewalls, where <code>NoSourcePreservation</code> is <code>TRUE</code>.
  final VpcEndpoint? vpcEndpoint;

  Firewall({
    required this.firewallId,
    required this.firewallPolicyArn,
    required this.subnetMappings,
    required this.vpcId,
    this.availabilityZoneChangeProtection,
    this.availabilityZoneMappings,
    this.deleteProtection,
    this.description,
    this.enabledAnalysisTypes,
    this.encryptionConfiguration,
    this.firewallArn,
    this.firewallName,
    this.firewallPolicyChangeProtection,
    this.natGatewayMappings,
    this.noSourcePreservation,
    this.numberOfAssociations,
    this.proxySettings,
    this.subnetChangeProtection,
    this.tags,
    this.transitGatewayId,
    this.transitGatewayOwnerAccountId,
    this.vpcEndpoint,
  });

  factory Firewall.fromJson(Map<String, dynamic> json) {
    return Firewall(
      firewallId: (json['FirewallId'] as String?) ?? '',
      firewallPolicyArn: (json['FirewallPolicyArn'] as String?) ?? '',
      subnetMappings: ((json['SubnetMappings'] as List?) ?? const [])
          .nonNulls
          .map((e) => SubnetMapping.fromJson(e as Map<String, dynamic>))
          .toList(),
      vpcId: (json['VpcId'] as String?) ?? '',
      availabilityZoneChangeProtection:
          json['AvailabilityZoneChangeProtection'] as bool?,
      availabilityZoneMappings: (json['AvailabilityZoneMappings'] as List?)
          ?.nonNulls
          .map((e) =>
              AvailabilityZoneMapping.fromJson(e as Map<String, dynamic>))
          .toList(),
      deleteProtection: json['DeleteProtection'] as bool?,
      description: json['Description'] as String?,
      enabledAnalysisTypes: (json['EnabledAnalysisTypes'] as List?)
          ?.nonNulls
          .map((e) => EnabledAnalysisType.fromString((e as String)))
          .toList(),
      encryptionConfiguration: json['EncryptionConfiguration'] != null
          ? EncryptionConfiguration.fromJson(
              json['EncryptionConfiguration'] as Map<String, dynamic>)
          : null,
      firewallArn: json['FirewallArn'] as String?,
      firewallName: json['FirewallName'] as String?,
      firewallPolicyChangeProtection:
          json['FirewallPolicyChangeProtection'] as bool?,
      natGatewayMappings: (json['NatGatewayMappings'] as List?)
          ?.nonNulls
          .map((e) => NatGatewayMapping.fromJson(e as Map<String, dynamic>))
          .toList(),
      noSourcePreservation: json['NoSourcePreservation'] as bool?,
      numberOfAssociations: json['NumberOfAssociations'] as int?,
      proxySettings: json['ProxySettings'] != null
          ? ProxySettings.fromJson(
              json['ProxySettings'] as Map<String, dynamic>)
          : null,
      subnetChangeProtection: json['SubnetChangeProtection'] as bool?,
      tags: (json['Tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
      transitGatewayId: json['TransitGatewayId'] as String?,
      transitGatewayOwnerAccountId:
          json['TransitGatewayOwnerAccountId'] as String?,
      vpcEndpoint: json['VpcEndpoint'] != null
          ? VpcEndpoint.fromJson(json['VpcEndpoint'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final firewallId = this.firewallId;
    final firewallPolicyArn = this.firewallPolicyArn;
    final subnetMappings = this.subnetMappings;
    final vpcId = this.vpcId;
    final availabilityZoneChangeProtection =
        this.availabilityZoneChangeProtection;
    final availabilityZoneMappings = this.availabilityZoneMappings;
    final deleteProtection = this.deleteProtection;
    final description = this.description;
    final enabledAnalysisTypes = this.enabledAnalysisTypes;
    final encryptionConfiguration = this.encryptionConfiguration;
    final firewallArn = this.firewallArn;
    final firewallName = this.firewallName;
    final firewallPolicyChangeProtection = this.firewallPolicyChangeProtection;
    final natGatewayMappings = this.natGatewayMappings;
    final noSourcePreservation = this.noSourcePreservation;
    final numberOfAssociations = this.numberOfAssociations;
    final proxySettings = this.proxySettings;
    final subnetChangeProtection = this.subnetChangeProtection;
    final tags = this.tags;
    final transitGatewayId = this.transitGatewayId;
    final transitGatewayOwnerAccountId = this.transitGatewayOwnerAccountId;
    final vpcEndpoint = this.vpcEndpoint;
    return {
      'FirewallId': firewallId,
      'FirewallPolicyArn': firewallPolicyArn,
      'SubnetMappings': subnetMappings,
      'VpcId': vpcId,
      if (availabilityZoneChangeProtection != null)
        'AvailabilityZoneChangeProtection': availabilityZoneChangeProtection,
      if (availabilityZoneMappings != null)
        'AvailabilityZoneMappings': availabilityZoneMappings,
      if (deleteProtection != null) 'DeleteProtection': deleteProtection,
      if (description != null) 'Description': description,
      if (enabledAnalysisTypes != null)
        'EnabledAnalysisTypes':
            enabledAnalysisTypes.map((e) => e.value).toList(),
      if (encryptionConfiguration != null)
        'EncryptionConfiguration': encryptionConfiguration,
      if (firewallArn != null) 'FirewallArn': firewallArn,
      if (firewallName != null) 'FirewallName': firewallName,
      if (firewallPolicyChangeProtection != null)
        'FirewallPolicyChangeProtection': firewallPolicyChangeProtection,
      if (natGatewayMappings != null) 'NatGatewayMappings': natGatewayMappings,
      if (noSourcePreservation != null)
        'NoSourcePreservation': noSourcePreservation,
      if (numberOfAssociations != null)
        'NumberOfAssociations': numberOfAssociations,
      if (proxySettings != null) 'ProxySettings': proxySettings,
      if (subnetChangeProtection != null)
        'SubnetChangeProtection': subnetChangeProtection,
      if (tags != null) 'Tags': tags,
      if (transitGatewayId != null) 'TransitGatewayId': transitGatewayId,
      if (transitGatewayOwnerAccountId != null)
        'TransitGatewayOwnerAccountId': transitGatewayOwnerAccountId,
      if (vpcEndpoint != null) 'VpcEndpoint': vpcEndpoint,
    };
  }
}

/// Detailed information about the current status of a <a>Firewall</a>. You can
/// retrieve this for a firewall by calling <a>DescribeFirewall</a> and
/// providing the firewall name and ARN.
///
/// The firewall status indicates a combined status. It indicates whether all
/// subnets are up-to-date with the latest firewall configurations, which is
/// based on the sync states config values, and also whether all subnets have
/// their endpoints fully enabled, based on their sync states attachment values.
///
/// @nodoc
class FirewallStatus {
  /// The configuration sync state for the firewall. This summarizes the
  /// <code>Config</code> settings in the <code>SyncStates</code> for this
  /// firewall status object.
  ///
  /// When you create a firewall or update its configuration, for example by
  /// adding a rule group to its firewall policy, Network Firewall distributes the
  /// configuration changes to all Availability Zones that have subnets defined
  /// for the firewall. This summary indicates whether the configuration changes
  /// have been applied everywhere.
  ///
  /// This status must be <code>IN_SYNC</code> for the firewall to be ready for
  /// use, but it doesn't indicate that the firewall is ready. The
  /// <code>Status</code> setting indicates firewall readiness. It's based on this
  /// setting and the readiness of the firewall endpoints to take traffic.
  final ConfigurationSyncState configurationSyncStateSummary;

  /// The readiness of the configured firewall to handle network traffic across
  /// all of the Availability Zones where you have it configured. This setting is
  /// <code>READY</code> only when the <code>ConfigurationSyncStateSummary</code>
  /// value is <code>IN_SYNC</code> and the <code>Attachment</code>
  /// <code>Status</code> values for all of the configured subnets are
  /// <code>READY</code>.
  final FirewallStatusValue status;

  /// Describes the capacity usage of the resources contained in a firewall's
  /// reference sets. Network Firewall calculates the capacity usage by taking an
  /// aggregated count of all of the resources used by all of the reference sets
  /// in a firewall.
  final CapacityUsageSummary? capacityUsageSummary;

  /// Status for the subnets that you've configured in the firewall. This contains
  /// one array element per Availability Zone where you've configured a subnet in
  /// the firewall.
  ///
  /// These objects provide detailed information for the settings
  /// <code>ConfigurationSyncStateSummary</code> and <code>Status</code>.
  final Map<String, SyncState>? syncStates;

  /// The synchronization state of the transit gateway attachment. This indicates
  /// whether the firewall's transit gateway configuration is properly
  /// synchronized and operational. Use this to verify that your transit gateway
  /// configuration changes have been applied.
  final TransitGatewayAttachmentSyncState? transitGatewayAttachmentSyncState;

  FirewallStatus({
    required this.configurationSyncStateSummary,
    required this.status,
    this.capacityUsageSummary,
    this.syncStates,
    this.transitGatewayAttachmentSyncState,
  });

  factory FirewallStatus.fromJson(Map<String, dynamic> json) {
    return FirewallStatus(
      configurationSyncStateSummary: ConfigurationSyncState.fromString(
          (json['ConfigurationSyncStateSummary'] as String?) ?? ''),
      status: FirewallStatusValue.fromString((json['Status'] as String?) ?? ''),
      capacityUsageSummary: json['CapacityUsageSummary'] != null
          ? CapacityUsageSummary.fromJson(
              json['CapacityUsageSummary'] as Map<String, dynamic>)
          : null,
      syncStates: (json['SyncStates'] as Map<String, dynamic>?)?.map(
          (k, e) => MapEntry(k, SyncState.fromJson(e as Map<String, dynamic>))),
      transitGatewayAttachmentSyncState:
          json['TransitGatewayAttachmentSyncState'] != null
              ? TransitGatewayAttachmentSyncState.fromJson(
                  json['TransitGatewayAttachmentSyncState']
                      as Map<String, dynamic>)
              : null,
    );
  }

  Map<String, dynamic> toJson() {
    final configurationSyncStateSummary = this.configurationSyncStateSummary;
    final status = this.status;
    final capacityUsageSummary = this.capacityUsageSummary;
    final syncStates = this.syncStates;
    final transitGatewayAttachmentSyncState =
        this.transitGatewayAttachmentSyncState;
    return {
      'ConfigurationSyncStateSummary': configurationSyncStateSummary.value,
      'Status': status.value,
      if (capacityUsageSummary != null)
        'CapacityUsageSummary': capacityUsageSummary,
      if (syncStates != null) 'SyncStates': syncStates,
      if (transitGatewayAttachmentSyncState != null)
        'TransitGatewayAttachmentSyncState': transitGatewayAttachmentSyncState,
    };
  }
}

/// @nodoc
class ConfigurationSyncState {
  static const pending = ConfigurationSyncState._('PENDING');
  static const inSync = ConfigurationSyncState._('IN_SYNC');
  static const capacityConstrained =
      ConfigurationSyncState._('CAPACITY_CONSTRAINED');

  final String value;

  const ConfigurationSyncState._(this.value);

  static const values = [pending, inSync, capacityConstrained];

  static ConfigurationSyncState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ConfigurationSyncState._(value));

  @override
  bool operator ==(other) =>
      other is ConfigurationSyncState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The capacity usage summary of the resources used by the <a>ReferenceSets</a>
/// in a firewall.
///
/// @nodoc
class CapacityUsageSummary {
  /// Describes the capacity usage of the CIDR blocks used by the IP set
  /// references in a firewall.
  final CIDRSummary? cIDRs;

  CapacityUsageSummary({
    this.cIDRs,
  });

  factory CapacityUsageSummary.fromJson(Map<String, dynamic> json) {
    return CapacityUsageSummary(
      cIDRs: json['CIDRs'] != null
          ? CIDRSummary.fromJson(json['CIDRs'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final cIDRs = this.cIDRs;
    return {
      if (cIDRs != null) 'CIDRs': cIDRs,
    };
  }
}

/// Contains information about the synchronization state of a transit gateway
/// attachment, including its current status and any error messages. Network
/// Firewall uses this to track the state of your transit gateway configuration
/// changes.
///
/// @nodoc
class TransitGatewayAttachmentSyncState {
  /// The unique identifier of the transit gateway attachment.
  final String? attachmentId;

  /// A message providing additional information about the current status,
  /// particularly useful when the transit gateway attachment is in a
  /// non-<code>READY</code> state.
  ///
  /// Valid values are:
  ///
  /// <ul>
  /// <li>
  /// <code>CREATING</code> - The attachment is being created
  /// </li>
  /// <li>
  /// <code>DELETING</code> - The attachment is being deleted
  /// </li>
  /// <li>
  /// <code>DELETED</code> - The attachment has been deleted
  /// </li>
  /// <li>
  /// <code>FAILED</code> - The attachment creation has failed and cannot be
  /// recovered
  /// </li>
  /// <li>
  /// <code>ERROR</code> - The attachment is in an error state that might be
  /// recoverable
  /// </li>
  /// <li>
  /// <code>READY</code> - The attachment is active and processing traffic
  /// </li>
  /// <li>
  /// <code>PENDING_ACCEPTANCE</code> - The attachment is waiting to be accepted
  /// </li>
  /// <li>
  /// <code>REJECTING</code> - The attachment is in the process of being rejected
  /// </li>
  /// <li>
  /// <code>REJECTED</code> - The attachment has been rejected
  /// </li>
  /// </ul>
  /// For information about troubleshooting endpoint failures, see <a
  /// href="https://docs.aws.amazon.com/network-firewall/latest/developerguide/firewall-troubleshooting-endpoint-failures.html">Troubleshooting
  /// firewall endpoint failures</a> in the <i>Network Firewall Developer
  /// Guide</i>.
  final String? statusMessage;

  /// The current status of the transit gateway attachment.
  ///
  /// Valid values are:
  ///
  /// <ul>
  /// <li>
  /// <code>CREATING</code> - The attachment is being created
  /// </li>
  /// <li>
  /// <code>DELETING</code> - The attachment is being deleted
  /// </li>
  /// <li>
  /// <code>DELETED</code> - The attachment has been deleted
  /// </li>
  /// <li>
  /// <code>FAILED</code> - The attachment creation has failed and cannot be
  /// recovered
  /// </li>
  /// <li>
  /// <code>ERROR</code> - The attachment is in an error state that might be
  /// recoverable
  /// </li>
  /// <li>
  /// <code>READY</code> - The attachment is active and processing traffic
  /// </li>
  /// <li>
  /// <code>PENDING_ACCEPTANCE</code> - The attachment is waiting to be accepted
  /// </li>
  /// <li>
  /// <code>REJECTING</code> - The attachment is in the process of being rejected
  /// </li>
  /// <li>
  /// <code>REJECTED</code> - The attachment has been rejected
  /// </li>
  /// </ul>
  final TransitGatewayAttachmentStatus? transitGatewayAttachmentStatus;

  TransitGatewayAttachmentSyncState({
    this.attachmentId,
    this.statusMessage,
    this.transitGatewayAttachmentStatus,
  });

  factory TransitGatewayAttachmentSyncState.fromJson(
      Map<String, dynamic> json) {
    return TransitGatewayAttachmentSyncState(
      attachmentId: json['AttachmentId'] as String?,
      statusMessage: json['StatusMessage'] as String?,
      transitGatewayAttachmentStatus:
          (json['TransitGatewayAttachmentStatus'] as String?)
              ?.let(TransitGatewayAttachmentStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final attachmentId = this.attachmentId;
    final statusMessage = this.statusMessage;
    final transitGatewayAttachmentStatus = this.transitGatewayAttachmentStatus;
    return {
      if (attachmentId != null) 'AttachmentId': attachmentId,
      if (statusMessage != null) 'StatusMessage': statusMessage,
      if (transitGatewayAttachmentStatus != null)
        'TransitGatewayAttachmentStatus': transitGatewayAttachmentStatus.value,
    };
  }
}

/// Summarizes the CIDR blocks used by the IP set references in a firewall.
/// Network Firewall calculates the number of CIDRs by taking an aggregated
/// count of all CIDRs used by the IP sets you are referencing.
///
/// @nodoc
class CIDRSummary {
  /// The number of CIDR blocks available for use by the IP set references in a
  /// firewall.
  final int? availableCIDRCount;

  /// The list of the IP set references used by a firewall.
  final Map<String, IPSetMetadata>? iPSetReferences;

  /// The number of CIDR blocks used by the IP set references in a firewall.
  final int? utilizedCIDRCount;

  CIDRSummary({
    this.availableCIDRCount,
    this.iPSetReferences,
    this.utilizedCIDRCount,
  });

  factory CIDRSummary.fromJson(Map<String, dynamic> json) {
    return CIDRSummary(
      availableCIDRCount: json['AvailableCIDRCount'] as int?,
      iPSetReferences: (json['IPSetReferences'] as Map<String, dynamic>?)?.map(
          (k, e) =>
              MapEntry(k, IPSetMetadata.fromJson(e as Map<String, dynamic>))),
      utilizedCIDRCount: json['UtilizedCIDRCount'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final availableCIDRCount = this.availableCIDRCount;
    final iPSetReferences = this.iPSetReferences;
    final utilizedCIDRCount = this.utilizedCIDRCount;
    return {
      if (availableCIDRCount != null) 'AvailableCIDRCount': availableCIDRCount,
      if (iPSetReferences != null) 'IPSetReferences': iPSetReferences,
      if (utilizedCIDRCount != null) 'UtilizedCIDRCount': utilizedCIDRCount,
    };
  }
}

/// General information about the IP set.
///
/// @nodoc
class IPSetMetadata {
  /// Describes the total number of CIDR blocks currently in use by the IP set
  /// references in a firewall. To determine how many CIDR blocks are available
  /// for you to use in a firewall, you can call <code>AvailableCIDRCount</code>.
  final int? resolvedCIDRCount;

  IPSetMetadata({
    this.resolvedCIDRCount,
  });

  factory IPSetMetadata.fromJson(Map<String, dynamic> json) {
    return IPSetMetadata(
      resolvedCIDRCount: json['ResolvedCIDRCount'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final resolvedCIDRCount = this.resolvedCIDRCount;
    return {
      if (resolvedCIDRCount != null) 'ResolvedCIDRCount': resolvedCIDRCount,
    };
  }
}

/// The status of the firewall endpoint and firewall policy configuration for a
/// single VPC subnet. This is part of the <a>FirewallStatus</a>.
///
/// For each VPC subnet that you associate with a firewall, Network Firewall
/// does the following:
///
/// <ul>
/// <li>
/// Instantiates a firewall endpoint in the subnet, ready to take traffic.
/// </li>
/// <li>
/// Configures the endpoint with the current firewall policy settings, to
/// provide the filtering behavior for the endpoint.
/// </li>
/// </ul>
/// When you update a firewall, for example to add a subnet association or
/// change a rule group in the firewall policy, the affected sync states reflect
/// out-of-sync or not ready status until the changes are complete.
///
/// @nodoc
class SyncState {
  /// The configuration and status for a single firewall subnet. For each
  /// configured subnet, Network Firewall creates the attachment by instantiating
  /// the firewall endpoint in the subnet so that it's ready to take traffic.
  final Attachment? attachment;

  /// The configuration status of the firewall endpoint in a single VPC subnet.
  /// Network Firewall provides each endpoint with the rules that are configured
  /// in the firewall policy. Each time you add a subnet or modify the associated
  /// firewall policy, Network Firewall synchronizes the rules in the endpoint, so
  /// it can properly filter network traffic.
  final Map<String, PerObjectStatus>? config;

  /// The status of the NAT gateway attachments for a proxy mode firewall in the
  /// Availability Zone. This reflects the attachment of the firewall to each NAT
  /// gateway that proxies its traffic.
  final List<NatGatewayAttachment>? natGatewayAttachments;

  SyncState({
    this.attachment,
    this.config,
    this.natGatewayAttachments,
  });

  factory SyncState.fromJson(Map<String, dynamic> json) {
    return SyncState(
      attachment: json['Attachment'] != null
          ? Attachment.fromJson(json['Attachment'] as Map<String, dynamic>)
          : null,
      config: (json['Config'] as Map<String, dynamic>?)?.map((k, e) =>
          MapEntry(k, PerObjectStatus.fromJson(e as Map<String, dynamic>))),
      natGatewayAttachments: (json['NatGatewayAttachments'] as List?)
          ?.nonNulls
          .map((e) => NatGatewayAttachment.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final attachment = this.attachment;
    final config = this.config;
    final natGatewayAttachments = this.natGatewayAttachments;
    return {
      if (attachment != null) 'Attachment': attachment,
      if (config != null) 'Config': config,
      if (natGatewayAttachments != null)
        'NatGatewayAttachments': natGatewayAttachments,
    };
  }
}

/// The definition and status of the attachment between a proxy mode firewall
/// and a NAT gateway that proxies its traffic.
///
/// @nodoc
class NatGatewayAttachment {
  /// A unique identifier for the NAT gateway to use with proxy resources.
  final String natGatewayId;

  /// The current status of the NAT gateway attachment.
  ///
  /// When this value is <code>READY</code>, the attachment is available to proxy
  /// traffic. Otherwise, this value reflects its state, for example
  /// <code>CREATING</code> or <code>DELETING</code>.
  final NatGatewayAttachmentStatus status;

  /// The DNS name that resolves to the firewall's proxy for traffic sent through
  /// this NAT gateway attachment.
  final String? dnsName;

  /// If Network Firewall encounters an issue with the NAT gateway attachment, it
  /// populates this with an explanation of the problem.
  final String? statusMessage;

  NatGatewayAttachment({
    required this.natGatewayId,
    required this.status,
    this.dnsName,
    this.statusMessage,
  });

  factory NatGatewayAttachment.fromJson(Map<String, dynamic> json) {
    return NatGatewayAttachment(
      natGatewayId: (json['NatGatewayId'] as String?) ?? '',
      status: NatGatewayAttachmentStatus.fromString(
          (json['Status'] as String?) ?? ''),
      dnsName: json['DnsName'] as String?,
      statusMessage: json['StatusMessage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final natGatewayId = this.natGatewayId;
    final status = this.status;
    final dnsName = this.dnsName;
    final statusMessage = this.statusMessage;
    return {
      'NatGatewayId': natGatewayId,
      'Status': status.value,
      if (dnsName != null) 'DnsName': dnsName,
      if (statusMessage != null) 'StatusMessage': statusMessage,
    };
  }
}

/// @nodoc
class NatGatewayAttachmentStatus {
  static const creating = NatGatewayAttachmentStatus._('CREATING');
  static const ready = NatGatewayAttachmentStatus._('READY');
  static const updating = NatGatewayAttachmentStatus._('UPDATING');
  static const failed = NatGatewayAttachmentStatus._('FAILED');
  static const deleting = NatGatewayAttachmentStatus._('DELETING');

  final String value;

  const NatGatewayAttachmentStatus._(this.value);

  static const values = [creating, ready, updating, failed, deleting];

  static NatGatewayAttachmentStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => NatGatewayAttachmentStatus._(value));

  @override
  bool operator ==(other) =>
      other is NatGatewayAttachmentStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Provides configuration status for a single policy or rule group that is used
/// for a firewall endpoint. Network Firewall provides each endpoint with the
/// rules that are configured in the firewall policy. Each time you add a subnet
/// or modify the associated firewall policy, Network Firewall synchronizes the
/// rules in the endpoint, so it can properly filter network traffic. This is
/// part of a <a>SyncState</a> for a firewall.
///
/// @nodoc
class PerObjectStatus {
  /// Indicates whether this object is in sync with the version indicated in the
  /// update token.
  final PerObjectSyncStatus? syncStatus;

  /// The current version of the object that is either in sync or pending
  /// synchronization.
  final String? updateToken;

  PerObjectStatus({
    this.syncStatus,
    this.updateToken,
  });

  factory PerObjectStatus.fromJson(Map<String, dynamic> json) {
    return PerObjectStatus(
      syncStatus:
          (json['SyncStatus'] as String?)?.let(PerObjectSyncStatus.fromString),
      updateToken: json['UpdateToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final syncStatus = this.syncStatus;
    final updateToken = this.updateToken;
    return {
      if (syncStatus != null) 'SyncStatus': syncStatus.value,
      if (updateToken != null) 'UpdateToken': updateToken,
    };
  }
}

/// @nodoc
class PerObjectSyncStatus {
  static const pending = PerObjectSyncStatus._('PENDING');
  static const inSync = PerObjectSyncStatus._('IN_SYNC');
  static const capacityConstrained =
      PerObjectSyncStatus._('CAPACITY_CONSTRAINED');
  static const notSubscribed = PerObjectSyncStatus._('NOT_SUBSCRIBED');
  static const deprecated = PerObjectSyncStatus._('DEPRECATED');

  final String value;

  const PerObjectSyncStatus._(this.value);

  static const values = [
    pending,
    inSync,
    capacityConstrained,
    notSubscribed,
    deprecated
  ];

  static PerObjectSyncStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PerObjectSyncStatus._(value));

  @override
  bool operator ==(other) =>
      other is PerObjectSyncStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The VPC and subnets for a proxy mode firewall endpoint. This is used in
/// <a>CreateFirewall</a> when <code>NoSourcePreservation</code> is
/// <code>TRUE</code>, to specify where Network Firewall creates the firewall
/// endpoint.
///
/// This differs from <a>VpcEndpointAssociation</a>, which defines additional
/// secondary endpoints for a firewall in other VPCs.
///
/// @nodoc
class VpcEndpoint {
  /// The subnets in which Network Firewall creates the firewall endpoint for a
  /// proxy mode firewall. Each subnet must belong to a different Availability
  /// Zone in the VPC.
  final List<SubnetMapping> subnetMappings;

  /// The unique identifier of the VPC where Network Firewall creates the proxy
  /// mode firewall endpoint.
  final String vpcId;

  VpcEndpoint({
    required this.subnetMappings,
    required this.vpcId,
  });

  factory VpcEndpoint.fromJson(Map<String, dynamic> json) {
    return VpcEndpoint(
      subnetMappings: ((json['SubnetMappings'] as List?) ?? const [])
          .nonNulls
          .map((e) => SubnetMapping.fromJson(e as Map<String, dynamic>))
          .toList(),
      vpcId: (json['VpcId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final subnetMappings = this.subnetMappings;
    final vpcId = this.vpcId;
    return {
      'SubnetMappings': subnetMappings,
      'VpcId': vpcId,
    };
  }
}

/// A NAT gateway that a proxy mode firewall uses to proxy traffic. This is used
/// in <a>CreateFirewall</a> when <code>NoSourcePreservation</code> is
/// <code>TRUE</code>.
///
/// @nodoc
class NatGatewayMapping {
  /// A unique identifier for the NAT gateway to use with proxy resources.
  final String natGatewayId;

  NatGatewayMapping({
    required this.natGatewayId,
  });

  factory NatGatewayMapping.fromJson(Map<String, dynamic> json) {
    return NatGatewayMapping(
      natGatewayId: (json['NatGatewayId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final natGatewayId = this.natGatewayId;
    return {
      'NatGatewayId': natGatewayId,
    };
  }
}

/// Evaluation points in the traffic flow where rules are applied. There are
/// three phases in a traffic where the rule match is applied.
///
/// This data type is used specifically for the <a>CreateProxyRules</a> API.
///
/// Pre-DNS - before domain resolution.
///
/// Pre-Request - after DNS, before request.
///
/// Post-Response - after receiving response.
///
/// @nodoc
class CreateProxyRulesByRequestPhase {
  /// After receiving response.
  final List<CreateProxyRule>? postRESPONSE;

  /// Before domain resolution.
  final List<CreateProxyRule>? preDNS;

  /// After DNS, before request.
  final List<CreateProxyRule>? preREQUEST;

  CreateProxyRulesByRequestPhase({
    this.postRESPONSE,
    this.preDNS,
    this.preREQUEST,
  });

  Map<String, dynamic> toJson() {
    final postRESPONSE = this.postRESPONSE;
    final preDNS = this.preDNS;
    final preREQUEST = this.preREQUEST;
    return {
      if (postRESPONSE != null) 'PostRESPONSE': postRESPONSE,
      if (preDNS != null) 'PreDNS': preDNS,
      if (preREQUEST != null) 'PreREQUEST': preREQUEST,
    };
  }
}

/// Individual rules that define match conditions and actions for
/// application-layer traffic. Rules specify what to inspect (domains, headers,
/// methods) and what action to take (allow, deny, alert).
///
/// @nodoc
class CreateProxyRule {
  /// Action to take.
  final ProxyRulePhaseAction? action;

  /// Match criteria that specify what traffic attributes to examine. Conditions
  /// include operators (StringEquals, StringLike) and values to match against.
  final List<ProxyRuleCondition>? conditions;

  /// A description of the proxy rule.
  final String? description;

  /// Where to insert a proxy rule in a proxy rule group.
  final int? insertPosition;

  /// The descriptive name of the proxy rule. You can't change the name of a proxy
  /// rule after you create it.
  final String? proxyRuleName;

  CreateProxyRule({
    this.action,
    this.conditions,
    this.description,
    this.insertPosition,
    this.proxyRuleName,
  });

  Map<String, dynamic> toJson() {
    final action = this.action;
    final conditions = this.conditions;
    final description = this.description;
    final insertPosition = this.insertPosition;
    final proxyRuleName = this.proxyRuleName;
    return {
      if (action != null) 'Action': action.value,
      if (conditions != null) 'Conditions': conditions,
      if (description != null) 'Description': description,
      if (insertPosition != null) 'InsertPosition': insertPosition,
      if (proxyRuleName != null) 'ProxyRuleName': proxyRuleName,
    };
  }
}

/// The proxy rule group(s) to attach to the proxy configuration
///
/// @nodoc
class ProxyRuleGroupAttachment {
  /// Where to insert a proxy rule group in a proxy configuration.
  final int? insertPosition;

  /// The descriptive name of the proxy rule group. You can't change the name of a
  /// proxy rule group after you create it.
  final String? proxyRuleGroupName;

  ProxyRuleGroupAttachment({
    this.insertPosition,
    this.proxyRuleGroupName,
  });

  Map<String, dynamic> toJson() {
    final insertPosition = this.insertPosition;
    final proxyRuleGroupName = this.proxyRuleGroupName;
    return {
      if (insertPosition != null) 'InsertPosition': insertPosition,
      if (proxyRuleGroupName != null) 'ProxyRuleGroupName': proxyRuleGroupName,
    };
  }
}

/// @nodoc
class InsufficientCapacityException extends _s.GenericAwsException {
  InsufficientCapacityException({String? type, String? message})
      : super(
            type: type,
            code: 'InsufficientCapacityException',
            message: message);
}

/// @nodoc
class InternalServerError extends _s.GenericAwsException {
  InternalServerError({String? type, String? message})
      : super(type: type, code: 'InternalServerError', message: message);
}

/// @nodoc
class InvalidOperationException extends _s.GenericAwsException {
  InvalidOperationException({String? type, String? message})
      : super(type: type, code: 'InvalidOperationException', message: message);
}

/// @nodoc
class InvalidRequestException extends _s.GenericAwsException {
  InvalidRequestException({String? type, String? message})
      : super(type: type, code: 'InvalidRequestException', message: message);
}

/// @nodoc
class InvalidResourcePolicyException extends _s.GenericAwsException {
  InvalidResourcePolicyException({String? type, String? message})
      : super(
            type: type,
            code: 'InvalidResourcePolicyException',
            message: message);
}

/// @nodoc
class InvalidTokenException extends _s.GenericAwsException {
  InvalidTokenException({String? type, String? message})
      : super(type: type, code: 'InvalidTokenException', message: message);
}

/// @nodoc
class LimitExceededException extends _s.GenericAwsException {
  LimitExceededException({String? type, String? message})
      : super(type: type, code: 'LimitExceededException', message: message);
}

/// @nodoc
class LogDestinationPermissionException extends _s.GenericAwsException {
  LogDestinationPermissionException({String? type, String? message})
      : super(
            type: type,
            code: 'LogDestinationPermissionException',
            message: message);
}

/// @nodoc
class ResourceNotFoundException extends _s.GenericAwsException {
  ResourceNotFoundException({String? type, String? message})
      : super(type: type, code: 'ResourceNotFoundException', message: message);
}

/// @nodoc
class ResourceOwnerCheckException extends _s.GenericAwsException {
  ResourceOwnerCheckException({String? type, String? message})
      : super(
            type: type, code: 'ResourceOwnerCheckException', message: message);
}

/// @nodoc
class ThrottlingException extends _s.GenericAwsException {
  ThrottlingException({String? type, String? message})
      : super(type: type, code: 'ThrottlingException', message: message);
}

/// @nodoc
class UnsupportedOperationException extends _s.GenericAwsException {
  UnsupportedOperationException({String? type, String? message})
      : super(
            type: type,
            code: 'UnsupportedOperationException',
            message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'InsufficientCapacityException': (type, message) =>
      InsufficientCapacityException(type: type, message: message),
  'InternalServerError': (type, message) =>
      InternalServerError(type: type, message: message),
  'InvalidOperationException': (type, message) =>
      InvalidOperationException(type: type, message: message),
  'InvalidRequestException': (type, message) =>
      InvalidRequestException(type: type, message: message),
  'InvalidResourcePolicyException': (type, message) =>
      InvalidResourcePolicyException(type: type, message: message),
  'InvalidTokenException': (type, message) =>
      InvalidTokenException(type: type, message: message),
  'LimitExceededException': (type, message) =>
      LimitExceededException(type: type, message: message),
  'LogDestinationPermissionException': (type, message) =>
      LogDestinationPermissionException(type: type, message: message),
  'ResourceNotFoundException': (type, message) =>
      ResourceNotFoundException(type: type, message: message),
  'ResourceOwnerCheckException': (type, message) =>
      ResourceOwnerCheckException(type: type, message: message),
  'ThrottlingException': (type, message) =>
      ThrottlingException(type: type, message: message),
  'UnsupportedOperationException': (type, message) =>
      UnsupportedOperationException(type: type, message: message),
};
