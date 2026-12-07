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

import 'v2017_11_28.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// Amazon GuardDuty is a continuous security monitoring service that analyzes
/// and processes the following foundational data sources - VPC flow logs,
/// Amazon Web Services CloudTrail management event logs, CloudTrail S3 data
/// event logs, EKS audit logs, DNS logs, Amazon EBS volume data, runtime
/// activity belonging to container workloads, such as Amazon EKS, Amazon ECS
/// (including Amazon Web Services Fargate), and Amazon EC2 instances. It uses
/// threat intelligence feeds, such as lists of malicious IPs and domains, and
/// machine learning to identify unexpected, potentially unauthorized, and
/// malicious activity within your Amazon Web Services environment. This can
/// include issues like escalations of privileges, uses of exposed credentials,
/// or communication with malicious IPs, domains, or presence of malware on your
/// Amazon EC2 instances and container workloads. For example, GuardDuty can
/// detect compromised EC2 instances and container workloads serving malware, or
/// mining bitcoin.
///
/// GuardDuty also monitors Amazon Web Services account access behavior for
/// signs of compromise, such as unauthorized infrastructure deployments like
/// EC2 instances deployed in a Region that has never been used, or unusual API
/// calls like a password policy change to reduce password strength.
///
/// GuardDuty informs you about the status of your Amazon Web Services
/// environment by producing security findings that you can view in the
/// GuardDuty console or through Amazon EventBridge. For more information, see
/// the <i> <a
/// href="https://docs.aws.amazon.com/guardduty/latest/ug/what-is-guardduty.html">Amazon
/// GuardDuty User Guide</a> </i>.
class GuardDuty {
  final _s.RestJsonProtocol _protocol;
  factory GuardDuty({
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
      endpointPrefix: 'guardduty',
    );
    return GuardDuty._(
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
  GuardDuty._({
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

  /// Accepts the invitation to be a member account and get monitored by a
  /// GuardDuty administrator account that sent the invitation.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [administratorId] :
  /// The account ID of the GuardDuty administrator account whose invitation
  /// you're accepting.
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector of the GuardDuty member account.
  ///
  /// Parameter [invitationId] :
  /// The value that is used to validate the administrator account to the member
  /// account.
  Future<void> acceptAdministratorInvitation({
    required String administratorId,
    required String detectorId,
    required String invitationId,
  }) async {
    final $payload = <String, dynamic>{
      'administratorId': administratorId,
      'invitationId': invitationId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/administrator',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Accepts the invitation to be monitored by a GuardDuty administrator
  /// account.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector of the GuardDuty member account.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [invitationId] :
  /// The value that is used to validate the administrator account to the member
  /// account.
  ///
  /// Parameter [masterId] :
  /// The account ID of the GuardDuty administrator account whose invitation
  /// you're accepting.
  Future<void> acceptInvitation({
    required String detectorId,
    required String invitationId,
    required String masterId,
  }) async {
    final $payload = <String, dynamic>{
      'invitationId': invitationId,
      'masterId': masterId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/master',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Archives GuardDuty findings that are specified by the list of finding IDs.
  /// <note>
  /// Only the administrator account can archive findings. Member accounts don't
  /// have permission to archive findings from their accounts.
  /// </note>
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The ID of the detector that specifies the GuardDuty service whose findings
  /// you want to archive.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [findingIds] :
  /// The IDs of the findings that you want to archive.
  Future<void> archiveFindings({
    required String detectorId,
    required List<String> findingIds,
  }) async {
    final $payload = <String, dynamic>{
      'findingIds': findingIds,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/findings/archive',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Creates a single GuardDuty detector. A detector is a resource that
  /// represents the GuardDuty service. To start using GuardDuty, you must
  /// create a detector in each Region where you enable the service. You can
  /// have only one detector per account per Region. All data sources are
  /// enabled in a new detector by default.
  ///
  /// <ul>
  /// <li>
  /// When you don't specify any <code>features</code>, with an exception to
  /// <code>RUNTIME_MONITORING</code>, all the optional features are enabled by
  /// default.
  /// </li>
  /// <li>
  /// When you specify some of the <code>features</code>, any feature that is
  /// not specified in the API call gets enabled by default, with an exception
  /// to <code>RUNTIME_MONITORING</code>.
  /// </li>
  /// </ul>
  /// Specifying both EKS Runtime Monitoring
  /// (<code>EKS_RUNTIME_MONITORING</code>) and Runtime Monitoring
  /// (<code>RUNTIME_MONITORING</code>) will cause an error. You can add only
  /// one of these two features because Runtime Monitoring already includes the
  /// threat detection for Amazon EKS resources. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/runtime-monitoring.html">Runtime
  /// Monitoring</a>.
  ///
  /// There might be regional differences because some data sources might not be
  /// available in all the Amazon Web Services Regions where GuardDuty is
  /// presently supported. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html">Regions
  /// and endpoints</a>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [enable] :
  /// A Boolean value that specifies whether the detector is to be enabled.
  ///
  /// Parameter [clientToken] :
  /// The idempotency token for the create request.
  ///
  /// Parameter [dataSources] :
  /// Describes which data sources will be enabled for the detector.
  ///
  /// There might be regional differences because some data sources might not be
  /// available in all the Amazon Web Services Regions where GuardDuty is
  /// presently supported. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html">Regions
  /// and endpoints</a>.
  ///
  /// Parameter [features] :
  /// A list of features that will be configured for the detector.
  ///
  /// Parameter [findingPublishingFrequency] :
  /// A value that specifies how frequently updated findings are exported.
  ///
  /// Parameter [tags] :
  /// The tags to be added to a new detector resource.
  Future<CreateDetectorResponse> createDetector({
    required bool enable,
    String? clientToken,
    DataSourceConfigurations? dataSources,
    List<DetectorFeatureConfiguration>? features,
    FindingPublishingFrequency? findingPublishingFrequency,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'enable': enable,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (dataSources != null) 'dataSources': dataSources,
      if (features != null) 'features': features,
      if (findingPublishingFrequency != null)
        'findingPublishingFrequency': findingPublishingFrequency.value,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/detector',
      exceptionFnMap: _exceptionFns,
    );
    return CreateDetectorResponse.fromJson(response);
  }

  /// Creates a filter using the specified finding criteria. The maximum number
  /// of saved filters per Amazon Web Services account per Region is 100. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_limits.html">Quotas
  /// for GuardDuty</a>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The detector ID associated with the GuardDuty account for which you want
  /// to create a filter.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [findingCriteria] :
  /// Represents the criteria to be used in the filter for querying findings.
  /// The following fields are available for filtering:
  ///
  /// <ul>
  /// <li>
  /// accountId
  /// </li>
  /// <li>
  /// arn
  /// </li>
  /// <li>
  /// associatedAttackSequenceArn
  /// </li>
  /// <li>
  /// confidence
  /// </li>
  /// <li>
  /// createdAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// id
  /// </li>
  /// <li>
  /// partition
  /// </li>
  /// <li>
  /// region
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.accessKeyId
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.principalId
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.accessKeyId
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.accountId
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.arn
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.principalId
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.attributes.mfaAuthenticated
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.ec2RoleDelivery
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.invokedBy
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.sessionIssuer.accountId
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.sessionIssuer.arn
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.sessionIssuer.principalId
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.sessionIssuer.type
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.sessionIssuer.userName
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.sourceIdentity
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.webIdFederationData.attributes
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.webIdFederationData.federatedProvider
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.type
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.userName
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userName
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userType
  /// </li>
  /// <li>
  /// resource.bedrockGuardrailDetails.guardrailArn
  /// </li>
  /// <li>
  /// resource.bedrockGuardrailDetails.guardrailVersion
  /// </li>
  /// <li>
  /// resource.containerDetails.containerRuntime
  /// </li>
  /// <li>
  /// resource.containerDetails.id
  /// </li>
  /// <li>
  /// resource.containerDetails.image
  /// </li>
  /// <li>
  /// resource.containerDetails.imagePrefix
  /// </li>
  /// <li>
  /// resource.containerDetails.name
  /// </li>
  /// <li>
  /// resource.containerDetails.securityContext.allowPrivilegeEscalation
  /// </li>
  /// <li>
  /// resource.containerDetails.securityContext.privileged
  /// </li>
  /// <li>
  /// resource.containerDetails.volumeMounts.mountPath
  /// </li>
  /// <li>
  /// resource.containerDetails.volumeMounts.name
  /// </li>
  /// <li>
  /// resource.ebsSnapshotDetails.snapshotArn
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.scannedVolumeDetails.deviceName
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.scannedVolumeDetails.encryptionType
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.scannedVolumeDetails.kmsKeyArn
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.scannedVolumeDetails.snapshotArn
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.scannedVolumeDetails.volumeArn
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.scannedVolumeDetails.volumeSizeInGB
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.scannedVolumeDetails.volumeType
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.skippedVolumeDetails.deviceName
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.skippedVolumeDetails.encryptionType
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.skippedVolumeDetails.kmsKeyArn
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.skippedVolumeDetails.snapshotArn
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.skippedVolumeDetails.volumeArn
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.skippedVolumeDetails.volumeSizeInGB
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.skippedVolumeDetails.volumeType
  /// </li>
  /// <li>
  /// resource.ec2ImageDetails.imageArn
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.activeServicesCount
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.arn
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.name
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.registeredContainerInstancesCount
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.runningTasksCount
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.status
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.tags.key
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.tags.value
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.arn
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.containers.containerRuntime
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.containers.id
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.containers.image
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.containers.imagePrefix
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.containers.name
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.containers.securityContext.allowPrivilegeEscalation
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.containers.securityContext.privileged
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.containers.volumeMounts.mountPath
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.containers.volumeMounts.name
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.createdAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.definitionArn
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.group
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.launchType
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.startedAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.startedBy
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.tags.key
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.tags.value
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.version
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.volumes.hostPath.path
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.volumes.name
  /// </li>
  /// <li>
  /// resource.eksClusterDetails.arn
  /// </li>
  /// <li>
  /// resource.eksClusterDetails.createdAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// resource.eksClusterDetails.name
  /// </li>
  /// <li>
  /// resource.eksClusterDetails.status
  /// </li>
  /// <li>
  /// resource.eksClusterDetails.tags.key
  /// </li>
  /// <li>
  /// resource.eksClusterDetails.tags.value
  /// </li>
  /// <li>
  /// resource.eksClusterDetails.vpcId
  /// </li>
  /// <li>
  /// resource.instanceDetails.availabilityZone
  /// </li>
  /// <li>
  /// resource.instanceDetails.iamInstanceProfile.arn
  /// </li>
  /// <li>
  /// resource.instanceDetails.iamInstanceProfile.id
  /// </li>
  /// <li>
  /// resource.instanceDetails.imageDescription
  /// </li>
  /// <li>
  /// resource.instanceDetails.imageId
  /// </li>
  /// <li>
  /// resource.instanceDetails.instanceId
  /// </li>
  /// <li>
  /// resource.instanceDetails.instanceState
  /// </li>
  /// <li>
  /// resource.instanceDetails.instanceType
  /// </li>
  /// <li>
  /// resource.instanceDetails.launchTime
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.ipv6Addresses
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.networkInterfaceId
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.privateDnsName
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.privateIpAddress
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.privateIpAddresses.privateDnsName
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.privateIpAddresses.privateIpAddress
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.publicDnsName
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.publicIp
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.securityGroups.groupId
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.securityGroups.groupName
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.subnetId
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.vpcId
  /// </li>
  /// <li>
  /// resource.instanceDetails.outpostArn
  /// </li>
  /// <li>
  /// resource.instanceDetails.platform
  /// </li>
  /// <li>
  /// resource.instanceDetails.productCodes.productCodeId
  /// </li>
  /// <li>
  /// resource.instanceDetails.productCodes.productCodeType
  /// </li>
  /// <li>
  /// resource.instanceDetails.tags.key
  /// </li>
  /// <li>
  /// resource.instanceDetails.tags.value
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesUserDetails.groups
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesUserDetails.impersonatedUser.groups
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesUserDetails.impersonatedUser.username
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesUserDetails.sessionName
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesUserDetails.uid
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesUserDetails.username
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.containers.containerRuntime
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.containers.id
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.containers.image
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.containers.imagePrefix
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.containers.name
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.containers.securityContext.allowPrivilegeEscalation
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.containers.securityContext.privileged
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.containers.volumeMounts.mountPath
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.containers.volumeMounts.name
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.hostIpc
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.hostNetwork
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.hostPid
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.name
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.namespace
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.serviceAccountName
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.type
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.uid
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.volumes.hostPath.path
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.volumes.name
  /// </li>
  /// <li>
  /// resource.lambdaDetails.description
  /// </li>
  /// <li>
  /// resource.lambdaDetails.functionArn
  /// </li>
  /// <li>
  /// resource.lambdaDetails.functionName
  /// </li>
  /// <li>
  /// resource.lambdaDetails.functionVersion
  /// </li>
  /// <li>
  /// resource.lambdaDetails.lastModifiedAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// resource.lambdaDetails.revisionId
  /// </li>
  /// <li>
  /// resource.lambdaDetails.role
  /// </li>
  /// <li>
  /// resource.lambdaDetails.tags.key
  /// </li>
  /// <li>
  /// resource.lambdaDetails.tags.value
  /// </li>
  /// <li>
  /// resource.lambdaDetails.vpcConfig.securityGroups.groupId
  /// </li>
  /// <li>
  /// resource.lambdaDetails.vpcConfig.securityGroups.groupName
  /// </li>
  /// <li>
  /// resource.lambdaDetails.vpcConfig.subnetIds
  /// </li>
  /// <li>
  /// resource.lambdaDetails.vpcConfig.vpcId
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.dbClusterIdentifier
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.dbInstanceArn
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.dbInstanceIdentifier
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.dbSecurityGroups.name
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.dbSecurityGroups.status
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.dbiResourceId
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.engine
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.engineVersion
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.iamDatabaseAuthenticationEnabled
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.publiclyAccessible
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.vpcId
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.vpcSecurityGroups.status
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.vpcSecurityGroups.vpcSecurityGroupId
  /// </li>
  /// <li>
  /// resource.rdsDbUserDetails.application
  /// </li>
  /// <li>
  /// resource.rdsDbUserDetails.authMethod
  /// </li>
  /// <li>
  /// resource.rdsDbUserDetails.database
  /// </li>
  /// <li>
  /// resource.rdsDbUserDetails.ssl
  /// </li>
  /// <li>
  /// resource.rdsDbUserDetails.user
  /// </li>
  /// <li>
  /// resource.rdsLimitlessDbDetails.dbClusterIdentifier
  /// </li>
  /// <li>
  /// resource.rdsLimitlessDbDetails.dbShardGroupArn
  /// </li>
  /// <li>
  /// resource.rdsLimitlessDbDetails.dbShardGroupIdentifier
  /// </li>
  /// <li>
  /// resource.rdsLimitlessDbDetails.dbShardGroupResourceId
  /// </li>
  /// <li>
  /// resource.rdsLimitlessDbDetails.engine
  /// </li>
  /// <li>
  /// resource.rdsLimitlessDbDetails.engineVersion
  /// </li>
  /// <li>
  /// resource.rdsLimitlessDbDetails.tags.key
  /// </li>
  /// <li>
  /// resource.rdsLimitlessDbDetails.tags.value
  /// </li>
  /// <li>
  /// resource.recoveryPointDetails.backupVaultName
  /// </li>
  /// <li>
  /// resource.recoveryPointDetails.recoveryPointArn
  /// </li>
  /// <li>
  /// resource.resourceType
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.arn
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.createdAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.defaultServerSideEncryption.encryptionType
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.defaultServerSideEncryption.kmsMasterKeyArn
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.name
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.owner.id
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.effectivePermission
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.accountLevelPermissions.blockPublicAccess.blockPublicAcls
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.accountLevelPermissions.blockPublicAccess.blockPublicPolicy
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.accountLevelPermissions.blockPublicAccess.ignorePublicAcls
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.accountLevelPermissions.blockPublicAccess.restrictPublicBuckets
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.accessControlList.allowsPublicReadAccess
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.accessControlList.allowsPublicWriteAccess
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.blockPublicAccess.blockPublicAcls
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.blockPublicAccess.blockPublicPolicy
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.blockPublicAccess.ignorePublicAcls
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.blockPublicAccess.restrictPublicBuckets
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.bucketPolicy.allowsPublicReadAccess
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.bucketPolicy.allowsPublicWriteAccess
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.s3ObjectDetails.eTag
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.s3ObjectDetails.hash
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.s3ObjectDetails.key
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.s3ObjectDetails.objectArn
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.s3ObjectDetails.versionId
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.tags.key
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.tags.value
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.type
  /// </li>
  /// <li>
  /// schemaVersion
  /// </li>
  /// <li>
  /// service.action.actionType
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.api
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.callerType
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.domainDetails.domain
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.errorCode
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteAccountDetails.accountId
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteAccountDetails.affiliated
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteAccountDetails.awsServiceName
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.city.cityName
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.country.countryCode
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.country.countryName
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.geoLocation.lat
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.geoLocation.lon
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.ipAddressV4
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.ipAddressV6
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.organization.asn
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.organization.asnOrg
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.organization.isp
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.organization.org
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.serviceName
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.userAgent
  /// </li>
  /// <li>
  /// service.action.dnsRequestAction.blocked
  /// </li>
  /// <li>
  /// service.action.dnsRequestAction.domain
  /// </li>
  /// <li>
  /// service.action.dnsRequestAction.domainWithSuffix
  /// </li>
  /// <li>
  /// service.action.dnsRequestAction.protocol
  /// </li>
  /// <li>
  /// service.action.dnsRequestAction.vpcOwnerAccountId
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.namespace
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.parameters
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.city.cityName
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.country.countryCode
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.country.countryName
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.geoLocation.lat
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.geoLocation.lon
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.ipAddressV4
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.ipAddressV6
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.organization.asn
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.organization.asnOrg
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.organization.isp
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.organization.org
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.requestUri
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.resource
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.resourceName
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.sourceIPs
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.statusCode
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.subresource
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.userAgent
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.verb
  /// </li>
  /// <li>
  /// service.action.kubernetesPermissionCheckedDetails.allowed
  /// </li>
  /// <li>
  /// service.action.kubernetesPermissionCheckedDetails.namespace
  /// </li>
  /// <li>
  /// service.action.kubernetesPermissionCheckedDetails.resource
  /// </li>
  /// <li>
  /// service.action.kubernetesPermissionCheckedDetails.verb
  /// </li>
  /// <li>
  /// service.action.kubernetesRoleBindingDetails.kind
  /// </li>
  /// <li>
  /// service.action.kubernetesRoleBindingDetails.name
  /// </li>
  /// <li>
  /// service.action.kubernetesRoleBindingDetails.roleRefKind
  /// </li>
  /// <li>
  /// service.action.kubernetesRoleBindingDetails.roleRefName
  /// </li>
  /// <li>
  /// service.action.kubernetesRoleBindingDetails.uid
  /// </li>
  /// <li>
  /// service.action.kubernetesRoleDetails.kind
  /// </li>
  /// <li>
  /// service.action.kubernetesRoleDetails.name
  /// </li>
  /// <li>
  /// service.action.kubernetesRoleDetails.uid
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.blocked
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.connectionDirection
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.localIpDetails.ipAddressV4
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.localIpDetails.ipAddressV6
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.localNetworkInterface
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.localPortDetails.port
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.localPortDetails.portName
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.protocol
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.city.cityName
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.country.countryCode
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.country.countryName
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.geoLocation.lat
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.geoLocation.lon
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.ipAddressV4
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.ipAddressV6
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.organization.asn
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.organization.asnOrg
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.organization.isp
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.organization.org
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remotePortDetails.port
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remotePortDetails.portName
  /// </li>
  /// <li>
  /// service.action.portProbeAction.blocked
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.localIpDetails.ipAddressV4
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.localIpDetails.ipAddressV6
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.localPortDetails.port
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.localPortDetails.portName
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.city.cityName
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.country.countryCode
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.country.countryName
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.geoLocation.lat
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.geoLocation.lon
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.ipAddressV4
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.ipAddressV6
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.organization.asn
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.organization.asnOrg
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.organization.isp
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.organization.org
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.loginAttributes.application
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.loginAttributes.failedLoginAttempts
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.loginAttributes.successfulLoginAttempts
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.loginAttributes.user
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.city.cityName
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.country.countryCode
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.country.countryName
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.geoLocation.lat
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.geoLocation.lon
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.ipAddressV4
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.ipAddressV6
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.organization.asn
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.organization.asnOrg
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.organization.isp
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.organization.org
  /// </li>
  /// <li>
  /// service.additionalInfo.agentDetails.agentId
  /// </li>
  /// <li>
  /// service.additionalInfo.agentDetails.agentVersion
  /// </li>
  /// <li>
  /// service.additionalInfo.anomalies.anomalousAPIs
  /// </li>
  /// <li>
  /// service.additionalInfo.authenticationMethod
  /// </li>
  /// <li>
  /// service.additionalInfo.averagePacketSizeIn
  /// </li>
  /// <li>
  /// service.additionalInfo.averagePacketSizeOut
  /// </li>
  /// <li>
  /// service.additionalInfo.context
  /// </li>
  /// <li>
  /// service.additionalInfo.domain
  /// </li>
  /// <li>
  /// service.additionalInfo.inBytes
  /// </li>
  /// <li>
  /// service.additionalInfo.localNetworkInterfaceOwner
  /// </li>
  /// <li>
  /// service.additionalInfo.localPort
  /// </li>
  /// <li>
  /// service.additionalInfo.outBytes
  /// </li>
  /// <li>
  /// service.additionalInfo.packetsIn
  /// </li>
  /// <li>
  /// service.additionalInfo.packetsOut
  /// </li>
  /// <li>
  /// service.additionalInfo.policyArn
  /// </li>
  /// <li>
  /// service.additionalInfo.policyName
  /// </li>
  /// <li>
  /// service.additionalInfo.remotePort
  /// </li>
  /// <li>
  /// service.additionalInfo.sample
  /// </li>
  /// <li>
  /// service.additionalInfo.scannedPort
  /// </li>
  /// <li>
  /// service.additionalInfo.threatFileSha256
  /// </li>
  /// <li>
  /// service.additionalInfo.threatListName
  /// </li>
  /// <li>
  /// service.additionalInfo.threatName
  /// </li>
  /// <li>
  /// service.additionalInfo.totalBytesIn
  /// </li>
  /// <li>
  /// service.additionalInfo.totalBytesOut
  /// </li>
  /// <li>
  /// service.additionalInfo.type
  /// </li>
  /// <li>
  /// service.additionalInfo.unusual.asnOrg
  /// </li>
  /// <li>
  /// service.additionalInfo.unusual.port
  /// </li>
  /// <li>
  /// service.additionalInfo.unusualProtocol
  /// </li>
  /// <li>
  /// service.additionalInfo.userAgent.fullUserAgent
  /// </li>
  /// <li>
  /// service.additionalInfo.userAgent.userAgentCategory
  /// </li>
  /// <li>
  /// service.additionalInfo.value
  /// </li>
  /// <li>
  /// service.additionalInfo.vpcOwnerAccountId
  /// </li>
  /// <li>
  /// service.archived
  /// </li>
  /// <li>
  /// service.count
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.id
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.process.name
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.process.path
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.process.sha256
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.session.createdTime
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.session.issuer
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.session.mfaStatus
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.session.uid
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.user.account.account
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.user.account.uid
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.user.credentialUid
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.user.name
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.user.type
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.user.uid
  /// </li>
  /// <li>
  /// service.detection.sequence.additionalSequenceTypes
  /// </li>
  /// <li>
  /// service.detection.sequence.description
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.autonomousSystem.name
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.autonomousSystem.number
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.connection.direction
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.domain
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.id
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.ip
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.location.city
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.location.country
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.location.lat
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.location.lon
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.port
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.accountId
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.cloudPartition
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.accessKey.principalId
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.accessKey.userName
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.accessKey.userType
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.autoscalingAutoScalingGroup.ec2InstanceUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.cloudformationStack.ec2InstanceUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.container.image
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.container.imageUid
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Image.ec2InstanceUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.availabilityZone
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.ec2NetworkInterfaceUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.iamInstanceProfile.arn
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.iamInstanceProfile.id
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.imageDescription
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.instanceState
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.instanceType
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.outpostArn
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.platform
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.productCodes.productCodeId
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.productCodes.productCodeType
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2LaunchTemplate.ec2InstanceUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2LaunchTemplate.version
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2NetworkInterface.ipv6Addresses
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2NetworkInterface.privateIpAddresses.privateDnsName
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2NetworkInterface.privateIpAddresses.privateIpAddress
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2NetworkInterface.publicIp
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2NetworkInterface.securityGroups.groupId
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2NetworkInterface.securityGroups.groupName
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2NetworkInterface.subNetId
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2NetworkInterface.vpcId
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Vpc.ec2InstanceUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ecsCluster.ec2InstanceUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ecsCluster.status
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ecsTask.containerUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ecsTask.createdAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ecsTask.launchType
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ecsTask.taskDefinitionArn
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.eksCluster.arn
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.eksCluster.createdAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.eksCluster.ec2InstanceUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.eksCluster.status
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.eksCluster.vpcId
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.iamInstanceProfile.ec2InstanceUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.iamInstanceProfile.id
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.kubernetesWorkload.containerUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.kubernetesWorkload.namespace
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.kubernetesWorkload.type
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.accountPublicAccess.publicAclAccess
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.accountPublicAccess.publicAclIgnoreBehavior
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.accountPublicAccess.publicBucketRestrictBehavior
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.accountPublicAccess.publicPolicyAccess
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.bucketPublicAccess.publicAclAccess
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.bucketPublicAccess.publicAclIgnoreBehavior
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.bucketPublicAccess.publicBucketRestrictBehavior
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.bucketPublicAccess.publicPolicyAccess
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.createdAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.effectivePermission
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.encryptionKeyArn
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.encryptionType
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.ownerId
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.publicReadAccess
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.publicWriteAccess
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.s3ObjectUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Object.eTag
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Object.key
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Object.versionId
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.name
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.region
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.resourceType
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.service
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.tags.key
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.tags.value
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.uid
  /// </li>
  /// <li>
  /// service.detection.sequence.sequenceIndicators.key
  /// </li>
  /// <li>
  /// service.detection.sequence.sequenceIndicators.title
  /// </li>
  /// <li>
  /// service.detection.sequence.sequenceIndicators.values
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.actorIds
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.count
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.createdAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.description
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.endpointIds
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.firstSeenAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.lastSeenAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.name
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.resourceUids
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.severity
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.signalIndicators.key
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.signalIndicators.title
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.signalIndicators.values
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.type
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.uid
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.updatedAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.detection.sequence.uid
  /// </li>
  /// <li>
  /// service.detectorId
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanCompletedAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.highestSeverityThreatDetails.count
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.highestSeverityThreatDetails.severity
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.highestSeverityThreatDetails.threatName
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.scannedItemCount.files
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.scannedItemCount.totalGb
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.scannedItemCount.volumes
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.itemCount
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.shortened
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.filePaths.fileName
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.filePaths.filePath
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.filePaths.hash
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.filePaths.volumeArn
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.itemCount
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.name
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.severity
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.uniqueThreatNameCount
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatsDetectedItemCount.files
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanId
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanStartedAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanType
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.sources
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.triggerFindingId
  /// </li>
  /// <li>
  /// service.eventFirstSeen
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.eventLastSeen
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.evidence.threatIntelligenceDetails.threatFileSha256
  /// </li>
  /// <li>
  /// service.evidence.threatIntelligenceDetails.threatListName
  /// </li>
  /// <li>
  /// service.evidence.threatIntelligenceDetails.threatNames
  /// </li>
  /// <li>
  /// service.featureName
  /// </li>
  /// <li>
  /// service.malwareScanDetails.scanCategory
  /// </li>
  /// <li>
  /// service.malwareScanDetails.scanConfiguration.incrementalScanDetails.baselineResourceArn
  /// </li>
  /// <li>
  /// service.malwareScanDetails.scanConfiguration.triggerType
  /// </li>
  /// <li>
  /// service.malwareScanDetails.scanId
  /// </li>
  /// <li>
  /// service.malwareScanDetails.scanType
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.count
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.hash
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.itemDetails.additionalInfo.deviceName
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.itemDetails.additionalInfo.versionId
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.itemDetails.hash
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.itemDetails.itemPath
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.itemDetails.resourceArn
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.itemPaths.hash
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.itemPaths.nestedItemPath
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.name
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.source
  /// </li>
  /// <li>
  /// service.malwareScanDetails.uniqueThreatCount
  /// </li>
  /// <li>
  /// service.resourceRole
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.addressFamily
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.commandLineExample
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.fileOperation
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.filePath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.fileSystemType
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.flags
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.ianaProtocolNumber
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.ldPreloadValue
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.libraryPath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.memoryRegions
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifiedAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.euid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.executablePath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.executableSha256
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.lineage.euid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.lineage.executablePath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.lineage.name
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.lineage.namespacePid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.lineage.parentUuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.lineage.pid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.lineage.startTime
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.lineage.userId
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.lineage.uuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.name
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.namespacePid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.parentUuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.pid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.pwd
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.startTime
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.user
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.userId
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.uuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.moduleFilePath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.moduleName
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.moduleSha256
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.mountSource
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.mountTarget
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.relatedFilePaths
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.releaseAgentPath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.runcBinaryPath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.scriptPath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.serviceName
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.shellHistoryFilePath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.socketPath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.euid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.executablePath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.executableSha256
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.lineage.euid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.lineage.executablePath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.lineage.name
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.lineage.namespacePid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.lineage.parentUuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.lineage.pid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.lineage.startTime
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.lineage.userId
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.lineage.uuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.name
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.namespacePid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.parentUuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.pid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.pwd
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.startTime
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.user
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.userId
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.uuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.threatFilePath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.toolCategory
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.toolName
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.euid
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.executablePath
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.executableSha256
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.lineage.euid
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.lineage.executablePath
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.lineage.name
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.lineage.namespacePid
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.lineage.parentUuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.lineage.pid
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.lineage.startTime
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.lineage.userId
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.lineage.uuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.name
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.namespacePid
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.parentUuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.pid
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.pwd
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.startTime
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.user
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.userId
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.uuid
  /// </li>
  /// <li>
  /// service.serviceName
  /// </li>
  /// <li>
  /// service.userFeedback
  /// </li>
  /// <li>
  /// severity
  ///
  /// To configure severity based filters, use the following for the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_FindingCriteria.html">FindingCriteria</a>
  /// condition:
  ///
  /// <ul>
  /// <li>
  /// <b>Low</b>: <code>\["1", "2", "3"\]</code>
  /// </li>
  /// <li>
  /// <b>Medium</b>: <code>\["4", "5", "6"\]</code>
  /// </li>
  /// <li>
  /// <b>High</b>: <code>\["7", "8"\]</code>
  /// </li>
  /// <li>
  /// <b>Critical</b>: <code>\["9", "10"\]</code>
  /// </li>
  /// </ul>
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_findings-severity.html">Findings
  /// severity levels</a> in the <i>Amazon GuardDuty User Guide</i>.
  /// </li>
  /// <li>
  /// type
  /// </li>
  /// <li>
  /// updatedAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// </ul>
  ///
  /// Parameter [name] :
  /// The name of the filter. Valid characters include period (.), underscore
  /// (_), dash (-), and alphanumeric characters. A whitespace is considered to
  /// be an invalid character.
  ///
  /// Parameter [action] :
  /// Specifies the action that is to be applied to the findings that match the
  /// filter.
  ///
  /// Default: NOOP
  ///
  /// Parameter [clientToken] :
  /// The idempotency token for the create request.
  ///
  /// Parameter [description] :
  /// The description of the filter. Valid characters include alphanumeric
  /// characters, and special characters such as hyphen, period, colon,
  /// underscore, parentheses (<code>{ }</code>, <code>\[ \]</code>, and <code>(
  /// )</code>), forward slash, horizontal tab, vertical tab, newline, form
  /// feed, return, and whitespace.
  ///
  /// Parameter [rank] :
  /// Specifies the position of the filter in the list of current filters. Also
  /// specifies the order in which this filter is applied to the findings.
  ///
  /// Parameter [tags] :
  /// The tags to be added to a new filter resource.
  Future<CreateFilterResponse> createFilter({
    required String detectorId,
    required FindingCriteria findingCriteria,
    required String name,
    FilterAction? action,
    String? clientToken,
    String? description,
    int? rank,
    Map<String, String>? tags,
  }) async {
    _s.validateNumRange(
      'rank',
      rank,
      1,
      100,
    );
    final $payload = <String, dynamic>{
      'findingCriteria': findingCriteria,
      'name': name,
      if (action != null) 'action': action.value,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (description != null) 'description': description,
      if (rank != null) 'rank': rank,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/filter',
      exceptionFnMap: _exceptionFns,
    );
    return CreateFilterResponse.fromJson(response);
  }

  /// This API is currently available as a preview. During the preview, you can
  /// initiate up to 10 investigations per account per day, with a total limit
  /// of 100 investigations per account. This feature is available in the
  /// following Amazon Web Services Regions: US East (N. Virginia), US East
  /// (Ohio), US West (Oregon), Canada (Central), Europe (Frankfurt), Europe
  /// (Ireland), Europe (London), Europe (Paris), Europe (Stockholm), and Asia
  /// Pacific (Tokyo).
  ///
  /// Initiates a GuardDuty investigation that automatically analyzes security
  /// findings, correlates related activity, performs account-level analysis,
  /// and produces a structured investigation summary with recommended next
  /// steps.
  ///
  /// Only the administrator account can create an investigation. Member
  /// accounts don't have permission to create investigations from their
  /// accounts.
  ///
  /// To use this operation, the <code>AI_ANALYST</code> feature must be enabled
  /// on your detector.
  ///
  /// This feature uses Amazon Bedrock models that leverage Cross-Region
  /// Inference (CRIS), which automatically selects the optimal Amazon Web
  /// Services Region within your geography to process the investigation
  /// analysis and generate the investigation report. This maximizes available
  /// compute resources, model availability, and delivers the best customer
  /// experience. Your data remains stored only in the Region where the
  /// investigation request originates, however, investigation data and summary
  /// results may be processed outside that Region. All data is transmitted
  /// encrypted across Amazon's secure network. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty-investigation.html">GuardDuty
  /// Investigation</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the GuardDuty detector for the account in which the
  /// investigation is created.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [triggerPrompt] :
  /// A natural-language description of what to investigate. For example:
  ///
  /// <ul>
  /// <li>
  /// <code>"Investigate finding 1ab2c3d4e5f6a7b8c9d0e1f2a3b4c5d6 in account
  /// 123456789012"</code>
  /// </li>
  /// <li>
  /// <code>"Analyze findings in account with id 123456789012"</code>
  /// </li>
  /// <li>
  /// <code>"Analyze findings in my organization"</code>
  /// </li>
  /// </ul>
  ///
  /// Parameter [clientToken] :
  /// The idempotency token for the create request.
  Future<CreateInvestigationResponse> createInvestigation({
    required String detectorId,
    required String triggerPrompt,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'triggerPrompt': triggerPrompt,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/investigation',
      exceptionFnMap: _exceptionFns,
    );
    return CreateInvestigationResponse.fromJson(response);
  }

  /// Creates a new IPSet, which is called a trusted IP list in the console user
  /// interface. An IPSet is a list of IP addresses that are trusted for secure
  /// communication with Amazon Web Services infrastructure and applications.
  /// GuardDuty doesn't generate findings for IP addresses that are included in
  /// IPSets. Only users from the administrator account can use this operation.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [activate] :
  /// A Boolean value that indicates whether GuardDuty is to start using the
  /// uploaded IPSet.
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector of the GuardDuty account for which you want
  /// to create an IPSet.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [format] :
  /// The format of the file that contains the IPSet.
  ///
  /// Parameter [location] :
  /// The URI of the file that contains the IPSet.
  ///
  /// Parameter [name] :
  /// The user-friendly name to identify the IPSet.
  ///
  /// Allowed characters are alphanumeric, whitespace, dash (-), and underscores
  /// (_).
  ///
  /// Parameter [clientToken] :
  /// The idempotency token for the create request.
  ///
  /// Parameter [expectedBucketOwner] :
  /// The Amazon Web Services account ID that owns the Amazon S3 bucket
  /// specified in the <b>location</b> parameter.
  ///
  /// Parameter [tags] :
  /// The tags to be added to a new IP set resource.
  Future<CreateIPSetResponse> createIPSet({
    required bool activate,
    required String detectorId,
    required IpSetFormat format,
    required String location,
    required String name,
    String? clientToken,
    String? expectedBucketOwner,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'activate': activate,
      'format': format.value,
      'location': location,
      'name': name,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (expectedBucketOwner != null)
        'expectedBucketOwner': expectedBucketOwner,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/ipset',
      exceptionFnMap: _exceptionFns,
    );
    return CreateIPSetResponse.fromJson(response);
  }

  /// Creates a new Malware Protection plan for the protected resource.
  ///
  /// When you create a Malware Protection plan, the Amazon Web Services service
  /// terms for GuardDuty Malware Protection apply. For more information, see <a
  /// href="http://aws.amazon.com/service-terms/#87._Amazon_GuardDuty">Amazon
  /// Web Services service terms for GuardDuty Malware Protection</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [protectedResource] :
  /// Information about the protected resource that is associated with the
  /// created Malware Protection plan. Presently, <code>S3Bucket</code> is the
  /// only supported protected resource.
  ///
  /// Parameter [role] :
  /// Amazon Resource Name (ARN) of the IAM role that has the permissions to
  /// scan and add tags to the associated protected resource.
  ///
  /// Parameter [actions] :
  /// Information about whether the tags will be added to the S3 object after
  /// scanning.
  ///
  /// Parameter [clientToken] :
  /// The idempotency token for the create request.
  ///
  /// Parameter [tags] :
  /// Tags added to the Malware Protection plan resource.
  Future<CreateMalwareProtectionPlanResponse> createMalwareProtectionPlan({
    required CreateProtectedResource protectedResource,
    required String role,
    MalwareProtectionPlanActions? actions,
    String? clientToken,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'protectedResource': protectedResource,
      'role': role,
      if (actions != null) 'actions': actions,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/malware-protection-plan',
      exceptionFnMap: _exceptionFns,
    );
    return CreateMalwareProtectionPlanResponse.fromJson(response);
  }

  /// Creates member accounts of the current Amazon Web Services account by
  /// specifying a list of Amazon Web Services account IDs. This step is a
  /// prerequisite for managing the associated member accounts either by
  /// invitation or through an organization.
  ///
  /// As a delegated administrator, using <code>CreateMembers</code> will enable
  /// GuardDuty in the added member accounts, with the exception of the
  /// organization delegated administrator account. A delegated administrator
  /// must enable GuardDuty prior to being added as a member.
  ///
  /// When you use CreateMembers as an Organizations delegated administrator,
  /// GuardDuty applies your organization's auto-enable settings to the member
  /// accounts in this request, irrespective of the accounts being new or
  /// existing members. For more information about the existing auto-enable
  /// settings for your organization, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_DescribeOrganizationConfiguration.html">DescribeOrganizationConfiguration</a>.
  ///
  /// If you disassociate a member account that was added by invitation, the
  /// member account details obtained from this API, including the associated
  /// email addresses, will be retained. This is done so that the delegated
  /// administrator can invoke the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_InviteMembers.html">InviteMembers</a>
  /// API without the need to invoke the CreateMembers API again. To remove the
  /// details associated with a member account, the delegated administrator must
  /// invoke the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_DeleteMembers.html">DeleteMembers</a>
  /// API.
  ///
  /// When the member accounts added through Organizations are later
  /// disassociated, you (administrator) can't invite them by calling the
  /// InviteMembers API. You can create an association with these member
  /// accounts again only by calling the CreateMembers API.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [accountDetails] :
  /// A list of account ID and email address pairs of the accounts that you want
  /// to associate with the GuardDuty administrator account.
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector of the GuardDuty account for which you want
  /// to associate member accounts.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  Future<CreateMembersResponse> createMembers({
    required List<AccountDetail> accountDetails,
    required String detectorId,
  }) async {
    final $payload = <String, dynamic>{
      'accountDetails': accountDetails,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/member',
      exceptionFnMap: _exceptionFns,
    );
    return CreateMembersResponse.fromJson(response);
  }

  /// Creates a publishing destination where you can export your GuardDuty
  /// findings. Before you start exporting the findings, the destination
  /// resource must exist.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [destinationProperties] :
  /// The properties of the publishing destination, including the ARNs for the
  /// destination and the KMS key used for encryption.
  ///
  /// Parameter [destinationType] :
  /// The type of resource for the publishing destination. Currently only Amazon
  /// S3 buckets are supported.
  ///
  /// Parameter [detectorId] :
  /// The ID of the GuardDuty detector associated with the publishing
  /// destination.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [clientToken] :
  /// The idempotency token for the request.
  ///
  /// Parameter [tags] :
  /// The tags to be added to a new publishing destination resource.
  Future<CreatePublishingDestinationResponse> createPublishingDestination({
    required DestinationProperties destinationProperties,
    required DestinationType destinationType,
    required String detectorId,
    String? clientToken,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'destinationProperties': destinationProperties,
      'destinationType': destinationType.value,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/publishingDestination',
      exceptionFnMap: _exceptionFns,
    );
    return CreatePublishingDestinationResponse.fromJson(response);
  }

  /// Generates sample findings of types specified by the list of finding types.
  /// If 'NULL' is specified for <code>findingTypes</code>, the API generates
  /// sample findings of all supported finding types.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The ID of the detector for which you need to create sample findings.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [findingTypes] :
  /// The types of sample findings to generate.
  Future<void> createSampleFindings({
    required String detectorId,
    List<String>? findingTypes,
  }) async {
    final $payload = <String, dynamic>{
      if (findingTypes != null) 'findingTypes': findingTypes,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/findings/create',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Creates a new threat entity set. In a threat entity set, you can provide
  /// known malicious threat entities for your Amazon Web Services environment.
  /// GuardDuty generates findings based on the entries in the threat entity
  /// sets. Only users of the administrator account can manage entity sets,
  /// which automatically apply to member accounts.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [activate] :
  /// A boolean value that indicates whether GuardDuty should start using the
  /// uploaded threat entity set to generate findings.
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector of the GuardDuty account for which you want
  /// to create a threat entity set.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [format] :
  /// The format of the file that contains the threat entity set.
  ///
  /// Parameter [location] :
  /// The URI of the file that contains the threat entity set. The format of the
  /// <code>Location</code> URL must be a valid Amazon S3 URL format. Invalid
  /// URL formats will result in an error, regardless of whether you activate
  /// the entity set or not. For more information about format of the location
  /// URLs, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty-lists-create-activate.html">Format
  /// of location URL under Step 2: Adding trusted or threat intelligence
  /// data</a> in the <i>Amazon GuardDuty User Guide</i>.
  ///
  /// Parameter [name] :
  /// A user-friendly name to identify the threat entity set.
  ///
  /// The name of your list can include lowercase letters, uppercase letters,
  /// numbers, dash (-), and underscore (_).
  ///
  /// Parameter [clientToken] :
  /// The idempotency token for the create request.
  ///
  /// Parameter [expectedBucketOwner] :
  /// The Amazon Web Services account ID that owns the Amazon S3 bucket
  /// specified in the <b>location</b> parameter.
  ///
  /// Parameter [tags] :
  /// The tags to be added to a new threat entity set resource.
  Future<CreateThreatEntitySetResponse> createThreatEntitySet({
    required bool activate,
    required String detectorId,
    required ThreatEntitySetFormat format,
    required String location,
    required String name,
    String? clientToken,
    String? expectedBucketOwner,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'activate': activate,
      'format': format.value,
      'location': location,
      'name': name,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (expectedBucketOwner != null)
        'expectedBucketOwner': expectedBucketOwner,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/threatentityset',
      exceptionFnMap: _exceptionFns,
    );
    return CreateThreatEntitySetResponse.fromJson(response);
  }

  /// Creates a new ThreatIntelSet. ThreatIntelSets consist of known malicious
  /// IP addresses. GuardDuty generates findings based on ThreatIntelSets. Only
  /// users of the administrator account can use this operation.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [activate] :
  /// A Boolean value that indicates whether GuardDuty is to start using the
  /// uploaded ThreatIntelSet.
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector of the GuardDuty account for which you want
  /// to create a <code>threatIntelSet</code>.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [format] :
  /// The format of the file that contains the ThreatIntelSet.
  ///
  /// Parameter [location] :
  /// The URI of the file that contains the ThreatIntelSet.
  ///
  /// Parameter [name] :
  /// A user-friendly ThreatIntelSet name displayed in all findings that are
  /// generated by activity that involves IP addresses included in this
  /// ThreatIntelSet.
  ///
  /// Parameter [clientToken] :
  /// The idempotency token for the create request.
  ///
  /// Parameter [expectedBucketOwner] :
  /// The Amazon Web Services account ID that owns the Amazon S3 bucket
  /// specified in the <b>location</b> parameter.
  ///
  /// Parameter [tags] :
  /// The tags to be added to a new threat list resource.
  Future<CreateThreatIntelSetResponse> createThreatIntelSet({
    required bool activate,
    required String detectorId,
    required ThreatIntelSetFormat format,
    required String location,
    required String name,
    String? clientToken,
    String? expectedBucketOwner,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'activate': activate,
      'format': format.value,
      'location': location,
      'name': name,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (expectedBucketOwner != null)
        'expectedBucketOwner': expectedBucketOwner,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/threatintelset',
      exceptionFnMap: _exceptionFns,
    );
    return CreateThreatIntelSetResponse.fromJson(response);
  }

  /// Creates a new trusted entity set. In the trusted entity set, you can
  /// provide IP addresses and domains that you believe are secure for
  /// communication in your Amazon Web Services environment. GuardDuty will not
  /// generate findings for the entries that are specified in a trusted entity
  /// set. At any given time, you can have only one trusted entity set.
  ///
  /// Only users of the administrator account can manage the entity sets, which
  /// automatically apply to member accounts.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [activate] :
  /// A boolean value that indicates whether GuardDuty is to start using the
  /// uploaded trusted entity set.
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector of the GuardDuty account for which you want
  /// to create a trusted entity set.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [format] :
  /// The format of the file that contains the trusted entity set.
  ///
  /// Parameter [location] :
  /// The URI of the file that contains the threat entity set. The format of the
  /// <code>Location</code> URL must be a valid Amazon S3 URL format. Invalid
  /// URL formats will result in an error, regardless of whether you activate
  /// the entity set or not. For more information about format of the location
  /// URLs, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty-lists-create-activate.html">Format
  /// of location URL under Step 2: Adding trusted or threat intelligence
  /// data</a> in the <i>Amazon GuardDuty User Guide</i>.
  ///
  /// Parameter [name] :
  /// A user-friendly name to identify the trusted entity set.
  ///
  /// The name of your list can include lowercase letters, uppercase letters,
  /// numbers, dash (-), and underscore (_).
  ///
  /// Parameter [clientToken] :
  /// The idempotency token for the create request.
  ///
  /// Parameter [expectedBucketOwner] :
  /// The Amazon Web Services account ID that owns the Amazon S3 bucket
  /// specified in the <b>location</b> parameter.
  ///
  /// Parameter [tags] :
  /// The tags to be added to a new trusted entity set resource.
  Future<CreateTrustedEntitySetResponse> createTrustedEntitySet({
    required bool activate,
    required String detectorId,
    required TrustedEntitySetFormat format,
    required String location,
    required String name,
    String? clientToken,
    String? expectedBucketOwner,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'activate': activate,
      'format': format.value,
      'location': location,
      'name': name,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (expectedBucketOwner != null)
        'expectedBucketOwner': expectedBucketOwner,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/trustedentityset',
      exceptionFnMap: _exceptionFns,
    );
    return CreateTrustedEntitySetResponse.fromJson(response);
  }

  /// Declines invitations sent to the current member account by Amazon Web
  /// Services accounts specified by their account IDs.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [accountIds] :
  /// A list of account IDs of the Amazon Web Services accounts that sent
  /// invitations to the current member account that you want to decline
  /// invitations from.
  Future<DeclineInvitationsResponse> declineInvitations({
    required List<String> accountIds,
  }) async {
    final $payload = <String, dynamic>{
      'accountIds': accountIds,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/invitation/decline',
      exceptionFnMap: _exceptionFns,
    );
    return DeclineInvitationsResponse.fromJson(response);
  }

  /// Deletes an Amazon GuardDuty detector that is specified by the detector ID.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector that you want to delete.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  Future<void> deleteDetector({
    required String detectorId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes the filter specified by the filter name.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector that is associated with the filter.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [filterName] :
  /// The name of the filter that you want to delete.
  Future<void> deleteFilter({
    required String detectorId,
    required String filterName,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/filter/${Uri.encodeComponent(filterName)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes invitations sent to the current member account by Amazon Web
  /// Services accounts specified by their account IDs.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [accountIds] :
  /// A list of account IDs of the Amazon Web Services accounts that sent
  /// invitations to the current member account that you want to delete
  /// invitations from.
  Future<DeleteInvitationsResponse> deleteInvitations({
    required List<String> accountIds,
  }) async {
    final $payload = <String, dynamic>{
      'accountIds': accountIds,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/invitation/delete',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteInvitationsResponse.fromJson(response);
  }

  /// Deletes the IPSet specified by the <code>ipSetId</code>. IPSets are called
  /// trusted IP lists in the console user interface.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector associated with the IPSet.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [ipSetId] :
  /// The unique ID of the IPSet to delete.
  Future<void> deleteIPSet({
    required String detectorId,
    required String ipSetId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/ipset/${Uri.encodeComponent(ipSetId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes the Malware Protection plan ID associated with the Malware
  /// Protection plan resource. Use this API only when you no longer want to
  /// protect the resource associated with this Malware Protection plan ID.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [malwareProtectionPlanId] :
  /// A unique identifier associated with Malware Protection plan resource.
  Future<void> deleteMalwareProtectionPlan({
    required String malwareProtectionPlanId,
  }) async {
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/malware-protection-plan/${Uri.encodeComponent(malwareProtectionPlanId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes GuardDuty member accounts (to the current GuardDuty administrator
  /// account) specified by the account IDs.
  ///
  /// With <code>autoEnableOrganizationMembers</code> configuration for your
  /// organization set to <code>ALL</code>, you'll receive an error if you
  /// attempt to disable GuardDuty for a member account in your organization.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [accountIds] :
  /// A list of account IDs of the GuardDuty member accounts that you want to
  /// delete.
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector of the GuardDuty account whose members you
  /// want to delete.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  Future<DeleteMembersResponse> deleteMembers({
    required List<String> accountIds,
    required String detectorId,
  }) async {
    final $payload = <String, dynamic>{
      'accountIds': accountIds,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/member/delete',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteMembersResponse.fromJson(response);
  }

  /// Deletes the publishing definition with the specified
  /// <code>destinationId</code>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [destinationId] :
  /// The ID of the publishing destination to delete.
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector associated with the publishing destination
  /// to delete.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  Future<void> deletePublishingDestination({
    required String destinationId,
    required String detectorId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/publishingDestination/${Uri.encodeComponent(destinationId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes the threat entity set that is associated with the specified
  /// <code>threatEntitySetId</code>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector associated with the threat entity set
  /// resource.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [threatEntitySetId] :
  /// The unique ID that helps GuardDuty identify which threat entity set needs
  /// to be deleted.
  Future<void> deleteThreatEntitySet({
    required String detectorId,
    required String threatEntitySetId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/threatentityset/${Uri.encodeComponent(threatEntitySetId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes the ThreatIntelSet specified by the ThreatIntelSet ID.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector that is associated with the threatIntelSet.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [threatIntelSetId] :
  /// The unique ID of the threatIntelSet that you want to delete.
  Future<void> deleteThreatIntelSet({
    required String detectorId,
    required String threatIntelSetId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/threatintelset/${Uri.encodeComponent(threatIntelSetId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes the trusted entity set that is associated with the specified
  /// <code>trustedEntitySetId</code>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector associated with the trusted entity set
  /// resource.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [trustedEntitySetId] :
  /// The unique ID that helps GuardDuty identify which trusted entity set needs
  /// to be deleted.
  Future<void> deleteTrustedEntitySet({
    required String detectorId,
    required String trustedEntitySetId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/trustedentityset/${Uri.encodeComponent(trustedEntitySetId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Returns a list of malware scans. Each member account can view the malware
  /// scans for their own accounts. An administrator can view the malware scans
  /// for all the member accounts.
  ///
  /// There might be regional differences because some data sources might not be
  /// available in all the Amazon Web Services Regions where GuardDuty is
  /// presently supported. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html">Regions
  /// and endpoints</a>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector that the request is associated with.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [filterCriteria] :
  /// Represents the criteria to be used in the filter for describing scan
  /// entries.
  ///
  /// Parameter [maxResults] :
  /// You can use this parameter to indicate the maximum number of items that
  /// you want in the response. The default value is 50. The maximum value is
  /// 50.
  ///
  /// Parameter [nextToken] :
  /// You can use this parameter when paginating results. Set the value of this
  /// parameter to null on your first call to the list action. For subsequent
  /// calls to the action, fill nextToken in the request with the value of
  /// NextToken from the previous response to continue listing data.
  ///
  /// Parameter [sortCriteria] :
  /// Represents the criteria used for sorting scan entries. The <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_SortCriteria.html#guardduty-Type-SortCriteria-attributeName">
  /// <code>attributeName</code> </a> is required and it must be
  /// <code>scanStartTime</code>.
  Future<DescribeMalwareScansResponse> describeMalwareScans({
    required String detectorId,
    FilterCriteria? filterCriteria,
    int? maxResults,
    String? nextToken,
    SortCriteria? sortCriteria,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      50,
    );
    final $payload = <String, dynamic>{
      if (filterCriteria != null) 'filterCriteria': filterCriteria,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
      if (sortCriteria != null) 'sortCriteria': sortCriteria,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/malware-scans',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeMalwareScansResponse.fromJson(response);
  }

  /// Returns information about the account selected as the delegated
  /// administrator for GuardDuty.
  ///
  /// There might be regional differences because some data sources might not be
  /// available in all the Amazon Web Services Regions where GuardDuty is
  /// presently supported. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html">Regions
  /// and endpoints</a>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The detector ID of the delegated administrator for which you need to
  /// retrieve the information.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [maxResults] :
  /// You can use this parameter to indicate the maximum number of items that
  /// you want in the response.
  ///
  /// Parameter [nextToken] :
  /// You can use this parameter when paginating results. Set the value of this
  /// parameter to null on your first call to the list action. For subsequent
  /// calls to the action, fill <code>nextToken</code> in the request with the
  /// value of <code>NextToken</code> from the previous response to continue
  /// listing data.
  Future<DescribeOrganizationConfigurationResponse>
      describeOrganizationConfiguration({
    required String detectorId,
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
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/admin',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return DescribeOrganizationConfigurationResponse.fromJson(response);
  }

  /// Returns information about the publishing destination specified by the
  /// provided <code>destinationId</code>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [destinationId] :
  /// The ID of the publishing destination to retrieve.
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector associated with the publishing destination
  /// to retrieve.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  Future<DescribePublishingDestinationResponse> describePublishingDestination({
    required String destinationId,
    required String detectorId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/publishingDestination/${Uri.encodeComponent(destinationId)}',
      exceptionFnMap: _exceptionFns,
    );
    return DescribePublishingDestinationResponse.fromJson(response);
  }

  /// Removes the existing GuardDuty delegated administrator of the
  /// organization. Only the organization's management account can run this API
  /// operation.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [adminAccountId] :
  /// The Amazon Web Services Account ID for the organizations account to be
  /// disabled as a GuardDuty delegated administrator.
  Future<void> disableOrganizationAdminAccount({
    required String adminAccountId,
  }) async {
    final $payload = <String, dynamic>{
      'adminAccountId': adminAccountId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/admin/disable',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Disassociates the current GuardDuty member account from its administrator
  /// account.
  ///
  /// When you disassociate an invited member from a GuardDuty delegated
  /// administrator, the member account details obtained from the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_CreateMembers.html">CreateMembers</a>
  /// API, including the associated email addresses, are retained. This is done
  /// so that the delegated administrator can invoke the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_InviteMembers.html">InviteMembers</a>
  /// API without the need to invoke the CreateMembers API again. To remove the
  /// details associated with a member account, the delegated administrator must
  /// invoke the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_DeleteMembers.html">DeleteMembers</a>
  /// API.
  ///
  /// With <code>autoEnableOrganizationMembers</code> configuration for your
  /// organization set to <code>ALL</code>, you'll receive an error if you
  /// attempt to disable GuardDuty in a member account.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector of the GuardDuty member account.
  Future<void> disassociateFromAdministratorAccount({
    required String detectorId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/administrator/disassociate',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Disassociates the current GuardDuty member account from its administrator
  /// account.
  ///
  /// When you disassociate an invited member from a GuardDuty delegated
  /// administrator, the member account details obtained from the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_CreateMembers.html">CreateMembers</a>
  /// API, including the associated email addresses, are retained. This is done
  /// so that the delegated administrator can invoke the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_InviteMembers.html">InviteMembers</a>
  /// API without the need to invoke the CreateMembers API again. To remove the
  /// details associated with a member account, the delegated administrator must
  /// invoke the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_DeleteMembers.html">DeleteMembers</a>
  /// API.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector of the GuardDuty member account.
  Future<void> disassociateFromMasterAccount({
    required String detectorId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/master/disassociate',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Disassociates GuardDuty member accounts (from the current administrator
  /// account) specified by the account IDs.
  ///
  /// When you disassociate an invited member from a GuardDuty delegated
  /// administrator, the member account details obtained from the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_CreateMembers.html">CreateMembers</a>
  /// API, including the associated email addresses, are retained. This is done
  /// so that the delegated administrator can invoke the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_InviteMembers.html">InviteMembers</a>
  /// API without the need to invoke the CreateMembers API again. To remove the
  /// details associated with a member account, the delegated administrator must
  /// invoke the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_DeleteMembers.html">DeleteMembers</a>
  /// API.
  ///
  /// With <code>autoEnableOrganizationMembers</code> configuration for your
  /// organization set to <code>ALL</code>, you'll receive an error if you
  /// attempt to disassociate a member account before removing them from your
  /// organization.
  ///
  /// If you disassociate a member account that was added by invitation, the
  /// member account details obtained from this API, including the associated
  /// email addresses, will be retained. This is done so that the delegated
  /// administrator can invoke the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_InviteMembers.html">InviteMembers</a>
  /// API without the need to invoke the CreateMembers API again. To remove the
  /// details associated with a member account, the delegated administrator must
  /// invoke the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_DeleteMembers.html">DeleteMembers</a>
  /// API.
  ///
  /// When the member accounts added through Organizations are later
  /// disassociated, you (administrator) can't invite them by calling the
  /// InviteMembers API. You can create an association with these member
  /// accounts again only by calling the CreateMembers API.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [accountIds] :
  /// A list of account IDs of the GuardDuty member accounts that you want to
  /// disassociate from the administrator account.
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector of the GuardDuty account whose members you
  /// want to disassociate from the administrator account.
  Future<DisassociateMembersResponse> disassociateMembers({
    required List<String> accountIds,
    required String detectorId,
  }) async {
    final $payload = <String, dynamic>{
      'accountIds': accountIds,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/member/disassociate',
      exceptionFnMap: _exceptionFns,
    );
    return DisassociateMembersResponse.fromJson(response);
  }

  /// Designates an Amazon Web Services account within the organization as your
  /// GuardDuty delegated administrator. Only the organization's management
  /// account can run this API operation.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [adminAccountId] :
  /// The Amazon Web Services account ID for the organization account to be
  /// enabled as a GuardDuty delegated administrator.
  Future<void> enableOrganizationAdminAccount({
    required String adminAccountId,
  }) async {
    final $payload = <String, dynamic>{
      'adminAccountId': adminAccountId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/admin/enable',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Provides the details of the GuardDuty administrator account associated
  /// with the current GuardDuty member account.
  ///
  /// Based on the type of account that runs this API, the following list shows
  /// how the API behavior varies:
  ///
  /// <ul>
  /// <li>
  /// When the GuardDuty administrator account runs this API, it will return
  /// success (<code>HTTP 200</code>) but no content.
  /// </li>
  /// <li>
  /// When a member account runs this API, it will return the details of the
  /// GuardDuty administrator account that is associated with this calling
  /// member account.
  /// </li>
  /// <li>
  /// When an individual account (not associated with an organization) runs this
  /// API, it will return success (<code>HTTP 200</code>) but no content.
  /// </li>
  /// </ul>
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector of the GuardDuty member account.
  Future<GetAdministratorAccountResponse> getAdministratorAccount({
    required String detectorId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/administrator',
      exceptionFnMap: _exceptionFns,
    );
    return GetAdministratorAccountResponse.fromJson(response);
  }

  /// Retrieves aggregated statistics for your account. If you are a GuardDuty
  /// administrator, you can retrieve the statistics for all the resources
  /// associated with the active member accounts in your organization who have
  /// enabled Runtime Monitoring and have the GuardDuty security agent running
  /// on their resources.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the GuardDuty detector.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [statisticsType] :
  /// Represents the statistics type used to aggregate the coverage details.
  ///
  /// Parameter [filterCriteria] :
  /// Represents the criteria used to filter the coverage statistics.
  Future<GetCoverageStatisticsResponse> getCoverageStatistics({
    required String detectorId,
    required List<CoverageStatisticsType> statisticsType,
    CoverageFilterCriteria? filterCriteria,
  }) async {
    final $payload = <String, dynamic>{
      'statisticsType': statisticsType.map((e) => e.value).toList(),
      if (filterCriteria != null) 'filterCriteria': filterCriteria,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/coverage/statistics',
      exceptionFnMap: _exceptionFns,
    );
    return GetCoverageStatisticsResponse.fromJson(response);
  }

  /// Retrieves a GuardDuty detector specified by the detectorId.
  ///
  /// There might be regional differences because some data sources might not be
  /// available in all the Amazon Web Services Regions where GuardDuty is
  /// presently supported. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html">Regions
  /// and endpoints</a>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector that you want to get.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  Future<GetDetectorResponse> getDetector({
    required String detectorId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetDetectorResponse.fromJson(response);
  }

  /// Returns the details of the filter specified by the filter name.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector that is associated with this filter.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [filterName] :
  /// The name of the filter you want to get.
  Future<GetFilterResponse> getFilter({
    required String detectorId,
    required String filterName,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/filter/${Uri.encodeComponent(filterName)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetFilterResponse.fromJson(response);
  }

  /// Describes Amazon GuardDuty findings specified by finding IDs.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The ID of the detector that specifies the GuardDuty service whose findings
  /// you want to retrieve.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [findingIds] :
  /// The IDs of the findings that you want to retrieve.
  ///
  /// Parameter [sortCriteria] :
  /// Represents the criteria used for sorting findings.
  Future<GetFindingsResponse> getFindings({
    required String detectorId,
    required List<String> findingIds,
    SortCriteria? sortCriteria,
  }) async {
    final $payload = <String, dynamic>{
      'findingIds': findingIds,
      if (sortCriteria != null) 'sortCriteria': sortCriteria,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/findings/get',
      exceptionFnMap: _exceptionFns,
    );
    return GetFindingsResponse.fromJson(response);
  }

  /// Lists GuardDuty findings statistics for the specified detector ID.
  ///
  /// You must provide either <code>findingStatisticTypes</code> or
  /// <code>groupBy</code> parameter, and not both. You can use the
  /// <code>maxResults</code> and <code>orderBy</code> parameters only when
  /// using <code>groupBy</code>.
  ///
  /// There might be regional differences because some flags might not be
  /// available in all the Regions where GuardDuty is currently supported. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html">Regions
  /// and endpoints</a>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The ID of the detector whose findings statistics you want to retrieve.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [findingCriteria] :
  /// Represents the criteria that is used for querying findings.
  ///
  /// Parameter [findingStatisticTypes] :
  /// The types of finding statistics to retrieve.
  ///
  /// Parameter [groupBy] :
  /// Displays the findings statistics grouped by one of the listed valid
  /// values.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to be returned in the response. The default
  /// value is 25.
  ///
  /// You can use this parameter only with the <code>groupBy</code> parameter.
  ///
  /// Parameter [orderBy] :
  /// Displays the sorted findings in the requested order. The default value of
  /// <code>orderBy</code> is <code>DESC</code>.
  ///
  /// You can use this parameter only with the <code>groupBy</code> parameter.
  Future<GetFindingsStatisticsResponse> getFindingsStatistics({
    required String detectorId,
    FindingCriteria? findingCriteria,
    List<FindingStatisticType>? findingStatisticTypes,
    GroupByType? groupBy,
    int? maxResults,
    OrderBy? orderBy,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $payload = <String, dynamic>{
      if (findingCriteria != null) 'findingCriteria': findingCriteria,
      if (findingStatisticTypes != null)
        'findingStatisticTypes':
            findingStatisticTypes.map((e) => e.value).toList(),
      if (groupBy != null) 'groupBy': groupBy.value,
      if (maxResults != null) 'maxResults': maxResults,
      if (orderBy != null) 'orderBy': orderBy.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/findings/statistics',
      exceptionFnMap: _exceptionFns,
    );
    return GetFindingsStatisticsResponse.fromJson(response);
  }

  /// This API is currently available as a preview. This feature is available in
  /// the following Amazon Web Services Regions: US East (N. Virginia), US East
  /// (Ohio), US West (Oregon), Canada (Central), Europe (Frankfurt), Europe
  /// (Ireland), Europe (London), Europe (Paris), Europe (Stockholm), and Asia
  /// Pacific (Tokyo).
  ///
  /// Retrieves the results and status of a specific GuardDuty investigation.
  ///
  /// An administrator account can retrieve any investigation within the
  /// organization. Member accounts can only retrieve investigations that belong
  /// to them.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the GuardDuty detector associated with the investigation.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [investigationId] :
  /// The unique identifier of the investigation to retrieve.
  Future<GetInvestigationResponse> getInvestigation({
    required String detectorId,
    required String investigationId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/investigation/${Uri.encodeComponent(investigationId)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetInvestigationResponse.fromJson(response);
  }

  /// Returns the count of all GuardDuty membership invitations that were sent
  /// to the current member account except the currently accepted invitation.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  Future<GetInvitationsCountResponse> getInvitationsCount() async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/invitation/count',
      exceptionFnMap: _exceptionFns,
    );
    return GetInvitationsCountResponse.fromJson(response);
  }

  /// Retrieves the IPSet specified by the <code>ipSetId</code>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector that is associated with the IPSet.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [ipSetId] :
  /// The unique ID of the IPSet to retrieve.
  Future<GetIPSetResponse> getIPSet({
    required String detectorId,
    required String ipSetId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/ipset/${Uri.encodeComponent(ipSetId)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetIPSetResponse.fromJson(response);
  }

  /// Retrieves the Malware Protection plan details associated with a Malware
  /// Protection plan ID.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [malwareProtectionPlanId] :
  /// A unique identifier associated with Malware Protection plan resource.
  Future<GetMalwareProtectionPlanResponse> getMalwareProtectionPlan({
    required String malwareProtectionPlanId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/malware-protection-plan/${Uri.encodeComponent(malwareProtectionPlanId)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetMalwareProtectionPlanResponse.fromJson(response);
  }

  /// Retrieves the detailed information for a specific malware scan. Each
  /// member account can view the malware scan details for their own account. An
  /// administrator can view malware scan details for all accounts in the
  /// organization.
  ///
  /// There might be regional differences because some data sources might not be
  /// available in all the Amazon Web Services Regions where GuardDuty is
  /// presently supported. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html">Regions
  /// and endpoints</a>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [scanId] :
  /// A unique identifier that gets generated when you invoke the API without
  /// any error. Each malware scan has a corresponding scan ID. Using this scan
  /// ID, you can monitor the status of your malware scan.
  Future<GetMalwareScanResponse> getMalwareScan({
    required String scanId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/malware-scan/${Uri.encodeComponent(scanId)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetMalwareScanResponse.fromJson(response);
  }

  /// Returns the details of the malware scan settings.
  ///
  /// There might be regional differences because some data sources might not be
  /// available in all the Amazon Web Services Regions where GuardDuty is
  /// presently supported. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html">Regions
  /// and endpoints</a>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector that is associated with this scan.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  Future<GetMalwareScanSettingsResponse> getMalwareScanSettings({
    required String detectorId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/malware-scan-settings',
      exceptionFnMap: _exceptionFns,
    );
    return GetMalwareScanSettingsResponse.fromJson(response);
  }

  /// Provides the details for the GuardDuty administrator account associated
  /// with the current GuardDuty member account.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector of the GuardDuty member account.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  Future<GetMasterAccountResponse> getMasterAccount({
    required String detectorId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/master',
      exceptionFnMap: _exceptionFns,
    );
    return GetMasterAccountResponse.fromJson(response);
  }

  /// Describes which data sources are enabled for the member account's
  /// detector.
  ///
  /// There might be regional differences because some data sources might not be
  /// available in all the Amazon Web Services Regions where GuardDuty is
  /// presently supported. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html">Regions
  /// and endpoints</a>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [accountIds] :
  /// A list of member account IDs.
  ///
  /// Parameter [detectorId] :
  /// The detector ID for the administrator account.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  Future<GetMemberDetectorsResponse> getMemberDetectors({
    required List<String> accountIds,
    required String detectorId,
  }) async {
    final $payload = <String, dynamic>{
      'accountIds': accountIds,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/member/detector/get',
      exceptionFnMap: _exceptionFns,
    );
    return GetMemberDetectorsResponse.fromJson(response);
  }

  /// Retrieves GuardDuty member accounts (of the current GuardDuty
  /// administrator account) specified by the account IDs.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [accountIds] :
  /// A list of account IDs of the GuardDuty member accounts that you want to
  /// describe.
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector of the GuardDuty account whose members you
  /// want to retrieve.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  Future<GetMembersResponse> getMembers({
    required List<String> accountIds,
    required String detectorId,
  }) async {
    final $payload = <String, dynamic>{
      'accountIds': accountIds,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/member/get',
      exceptionFnMap: _exceptionFns,
    );
    return GetMembersResponse.fromJson(response);
  }

  /// Retrieves how many active member accounts have each feature enabled within
  /// GuardDuty. Only a delegated GuardDuty administrator of an organization can
  /// run this API.
  ///
  /// When you create a new organization, it might take up to 24 hours to
  /// generate the statistics for the entire organization.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  Future<GetOrganizationStatisticsResponse> getOrganizationStatistics() async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/organization/statistics',
      exceptionFnMap: _exceptionFns,
    );
    return GetOrganizationStatisticsResponse.fromJson(response);
  }

  /// Provides the number of days left for each data source used in the free
  /// trial period.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [accountIds] :
  /// A list of account identifiers of the GuardDuty member account.
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector of the GuardDuty member account.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  Future<GetRemainingFreeTrialDaysResponse> getRemainingFreeTrialDays({
    required List<String> accountIds,
    required String detectorId,
  }) async {
    final $payload = <String, dynamic>{
      'accountIds': accountIds,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/freeTrial/daysRemaining',
      exceptionFnMap: _exceptionFns,
    );
    return GetRemainingFreeTrialDaysResponse.fromJson(response);
  }

  /// Retrieves the threat entity set associated with the specified
  /// <code>threatEntitySetId</code>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector associated with the threat entity set
  /// resource.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [threatEntitySetId] :
  /// The unique ID that helps GuardDuty identify the threat entity set.
  Future<GetThreatEntitySetResponse> getThreatEntitySet({
    required String detectorId,
    required String threatEntitySetId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/threatentityset/${Uri.encodeComponent(threatEntitySetId)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetThreatEntitySetResponse.fromJson(response);
  }

  /// Retrieves the ThreatIntelSet that is specified by the ThreatIntelSet ID.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector that is associated with the threatIntelSet.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [threatIntelSetId] :
  /// The unique ID of the threatIntelSet that you want to get.
  Future<GetThreatIntelSetResponse> getThreatIntelSet({
    required String detectorId,
    required String threatIntelSetId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/threatintelset/${Uri.encodeComponent(threatIntelSetId)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetThreatIntelSetResponse.fromJson(response);
  }

  /// Retrieves the trusted entity set associated with the specified
  /// <code>trustedEntitySetId</code>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the GuardDuty detector associated with this trusted
  /// entity set.
  ///
  /// Parameter [trustedEntitySetId] :
  /// The unique ID that helps GuardDuty identify the trusted entity set.
  Future<GetTrustedEntitySetResponse> getTrustedEntitySet({
    required String detectorId,
    required String trustedEntitySetId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/trustedentityset/${Uri.encodeComponent(trustedEntitySetId)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetTrustedEntitySetResponse.fromJson(response);
  }

  /// Lists Amazon GuardDuty usage statistics over the last 30 days for the
  /// specified detector ID. For newly enabled detectors or data sources, the
  /// cost returned will include only the usage so far under 30 days. This may
  /// differ from the cost metrics in the console, which project usage over 30
  /// days to provide a monthly cost estimate. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/monitoring_costs.html#usage-calculations">Understanding
  /// How Usage Costs are Calculated</a>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The ID of the detector that specifies the GuardDuty service whose usage
  /// statistics you want to retrieve.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [usageCriteria] :
  /// Represents the criteria used for querying usage.
  ///
  /// Parameter [usageStatisticType] :
  /// The type of usage statistics to retrieve.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return in the response.
  ///
  /// Parameter [nextToken] :
  /// A token to use for paginating results that are returned in the response.
  /// Set the value of this parameter to null for the first request to a list
  /// action. For subsequent calls, use the NextToken value returned from the
  /// previous request to continue listing results after the first page.
  ///
  /// Parameter [unit] :
  /// The currency unit you would like to view your usage statistics in. Current
  /// valid values are USD.
  Future<GetUsageStatisticsResponse> getUsageStatistics({
    required String detectorId,
    required UsageCriteria usageCriteria,
    required UsageStatisticType usageStatisticType,
    int? maxResults,
    String? nextToken,
    String? unit,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      50,
    );
    final $payload = <String, dynamic>{
      'usageCriteria': usageCriteria,
      'usageStatisticsType': usageStatisticType.value,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
      if (unit != null) 'unit': unit,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/usage/statistics',
      exceptionFnMap: _exceptionFns,
    );
    return GetUsageStatisticsResponse.fromJson(response);
  }

  /// Invites Amazon Web Services accounts to become members of an organization
  /// administered by the Amazon Web Services account that invokes this API. If
  /// you are using Amazon Web Services Organizations to manage your GuardDuty
  /// environment, this step is not needed. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_organizations.html">Managing
  /// accounts with organizations</a>.
  ///
  /// To invite Amazon Web Services accounts, the first step is to ensure that
  /// GuardDuty has been enabled in the potential member accounts. You can now
  /// invoke this API to add accounts by invitation. The invited accounts can
  /// either accept or decline the invitation from their GuardDuty accounts.
  /// Each invited Amazon Web Services account can choose to accept the
  /// invitation from only one Amazon Web Services account. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_invitations.html">Managing
  /// GuardDuty accounts by invitation</a>.
  ///
  /// After the invite has been accepted and you choose to disassociate a member
  /// account (by using <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_DisassociateMembers.html">DisassociateMembers</a>)
  /// from your account, the details of the member account obtained by invoking
  /// <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_CreateMembers.html">CreateMembers</a>,
  /// including the associated email addresses, will be retained. This is done
  /// so that you can invoke InviteMembers without the need to invoke <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_CreateMembers.html">CreateMembers</a>
  /// again. To remove the details associated with a member account, you must
  /// also invoke <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_DeleteMembers.html">DeleteMembers</a>.
  ///
  /// If you disassociate a member account that was added by invitation, the
  /// member account details obtained from this API, including the associated
  /// email addresses, will be retained. This is done so that the delegated
  /// administrator can invoke the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_InviteMembers.html">InviteMembers</a>
  /// API without the need to invoke the CreateMembers API again. To remove the
  /// details associated with a member account, the delegated administrator must
  /// invoke the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_DeleteMembers.html">DeleteMembers</a>
  /// API.
  ///
  /// When the member accounts added through Organizations are later
  /// disassociated, you (administrator) can't invite them by calling the
  /// InviteMembers API. You can create an association with these member
  /// accounts again only by calling the CreateMembers API.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [accountIds] :
  /// A list of account IDs of the accounts that you want to invite to GuardDuty
  /// as members.
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector of the GuardDuty account with which you want
  /// to invite members.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [disableEmailNotification] :
  /// A Boolean value that specifies whether you want to disable email
  /// notification to the accounts that you are inviting to GuardDuty as
  /// members.
  ///
  /// Parameter [message] :
  /// The invitation message that you want to send to the accounts that you're
  /// inviting to GuardDuty as members.
  Future<InviteMembersResponse> inviteMembers({
    required List<String> accountIds,
    required String detectorId,
    bool? disableEmailNotification,
    String? message,
  }) async {
    final $payload = <String, dynamic>{
      'accountIds': accountIds,
      if (disableEmailNotification != null)
        'disableEmailNotification': disableEmailNotification,
      if (message != null) 'message': message,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/member/invite',
      exceptionFnMap: _exceptionFns,
    );
    return InviteMembersResponse.fromJson(response);
  }

  /// Lists coverage details for your GuardDuty account. If you're a GuardDuty
  /// administrator, you can retrieve all resources associated with the active
  /// member accounts in your organization.
  ///
  /// Make sure the accounts have Runtime Monitoring enabled and GuardDuty agent
  /// running on their resources.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector whose coverage details you want to retrieve.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [filterCriteria] :
  /// Represents the criteria used to filter the coverage details.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return in the response.
  ///
  /// Parameter [nextToken] :
  /// A token to use for paginating results that are returned in the response.
  /// Set the value of this parameter to null for the first request to a list
  /// action. For subsequent calls, use the NextToken value returned from the
  /// previous request to continue listing results after the first page.
  ///
  /// Parameter [sortCriteria] :
  /// Represents the criteria used to sort the coverage details.
  Future<ListCoverageResponse> listCoverage({
    required String detectorId,
    CoverageFilterCriteria? filterCriteria,
    int? maxResults,
    String? nextToken,
    CoverageSortCriteria? sortCriteria,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      50,
    );
    final $payload = <String, dynamic>{
      if (filterCriteria != null) 'filterCriteria': filterCriteria,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
      if (sortCriteria != null) 'sortCriteria': sortCriteria,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/coverage',
      exceptionFnMap: _exceptionFns,
    );
    return ListCoverageResponse.fromJson(response);
  }

  /// Lists detectorIds of all the existing Amazon GuardDuty detector resources.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [maxResults] :
  /// You can use this parameter to indicate the maximum number of items that
  /// you want in the response. The default value is 50. The maximum value is
  /// 50.
  ///
  /// Parameter [nextToken] :
  /// You can use this parameter when paginating results. Set the value of this
  /// parameter to null on your first call to the list action. For subsequent
  /// calls to the action, fill nextToken in the request with the value of
  /// NextToken from the previous response to continue listing data.
  Future<ListDetectorsResponse> listDetectors({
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
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/detector',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListDetectorsResponse.fromJson(response);
  }

  /// Returns a paginated list of the current filters.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector that is associated with the filter.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [maxResults] :
  /// You can use this parameter to indicate the maximum number of items that
  /// you want in the response. The default value is 50. The maximum value is
  /// 50.
  ///
  /// Parameter [nextToken] :
  /// You can use this parameter when paginating results. Set the value of this
  /// parameter to null on your first call to the list action. For subsequent
  /// calls to the action, fill nextToken in the request with the value of
  /// NextToken from the previous response to continue listing data.
  Future<ListFiltersResponse> listFilters({
    required String detectorId,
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
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/filter',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListFiltersResponse.fromJson(response);
  }

  /// Lists GuardDuty findings for the specified detector ID.
  ///
  /// There might be regional differences because some flags might not be
  /// available in all the Regions where GuardDuty is currently supported. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html">Regions
  /// and endpoints</a>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The ID of the detector that specifies the GuardDuty service whose findings
  /// you want to list.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [findingCriteria] :
  /// Represents the criteria used for querying findings. Valid values include:
  ///
  /// <ul>
  /// <li>
  /// JSON field name
  /// </li>
  /// <li>
  /// accountId
  /// </li>
  /// <li>
  /// region
  /// </li>
  /// <li>
  /// confidence
  /// </li>
  /// <li>
  /// id
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.accessKeyId
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.principalId
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userName
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userType
  /// </li>
  /// <li>
  /// resource.instanceDetails.iamInstanceProfile.id
  /// </li>
  /// <li>
  /// resource.instanceDetails.imageId
  /// </li>
  /// <li>
  /// resource.instanceDetails.instanceId
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.ipv6Addresses
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.privateIpAddresses.privateIpAddress
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.publicDnsName
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.publicIp
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.securityGroups.groupId
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.securityGroups.groupName
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.subnetId
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.vpcId
  /// </li>
  /// <li>
  /// resource.instanceDetails.tags.key
  /// </li>
  /// <li>
  /// resource.instanceDetails.tags.value
  /// </li>
  /// <li>
  /// resource.resourceType
  /// </li>
  /// <li>
  /// service.action.actionType
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.api
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.callerType
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.city.cityName
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.country.countryName
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.ipAddressV4
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.organization.asn
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.organization.asnOrg
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.serviceName
  /// </li>
  /// <li>
  /// service.action.dnsRequestAction.domain
  /// </li>
  /// <li>
  /// service.action.dnsRequestAction.domainWithSuffix
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.blocked
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.connectionDirection
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.localPortDetails.port
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.protocol
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.country.countryName
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.ipAddressV4
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.organization.asn
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.organization.asnOrg
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remotePortDetails.port
  /// </li>
  /// <li>
  /// service.additionalInfo.threatListName
  /// </li>
  /// <li>
  /// service.archived
  ///
  /// When this attribute is set to 'true', only archived findings are listed.
  /// When it's set to 'false', only unarchived findings are listed. When this
  /// attribute is not set, all existing findings are listed.
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanId
  /// </li>
  /// <li>
  /// service.resourceRole
  /// </li>
  /// <li>
  /// severity
  /// </li>
  /// <li>
  /// type
  /// </li>
  /// <li>
  /// updatedAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format: 1486685375000
  /// </li>
  /// </ul>
  ///
  /// Parameter [maxResults] :
  /// You can use this parameter to indicate the maximum number of items you
  /// want in the response. The default value is 50. The maximum value is 50.
  ///
  /// Parameter [nextToken] :
  /// You can use this parameter when paginating results. Set the value of this
  /// parameter to null on your first call to the list action. For subsequent
  /// calls to the action, fill nextToken in the request with the value of
  /// NextToken from the previous response to continue listing data.
  ///
  /// Parameter [sortCriteria] :
  /// Represents the criteria used for sorting findings.
  Future<ListFindingsResponse> listFindings({
    required String detectorId,
    FindingCriteria? findingCriteria,
    int? maxResults,
    String? nextToken,
    SortCriteria? sortCriteria,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      50,
    );
    final $payload = <String, dynamic>{
      if (findingCriteria != null) 'findingCriteria': findingCriteria,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
      if (sortCriteria != null) 'sortCriteria': sortCriteria,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/findings',
      exceptionFnMap: _exceptionFns,
    );
    return ListFindingsResponse.fromJson(response);
  }

  /// This API is currently available as a preview. This feature is available in
  /// the following Amazon Web Services Regions: US East (N. Virginia), US East
  /// (Ohio), US West (Oregon), Canada (Central), Europe (Frankfurt), Europe
  /// (Ireland), Europe (London), Europe (Paris), Europe (Stockholm), and Asia
  /// Pacific (Tokyo).
  ///
  /// Returns a list of investigations associated with the specified GuardDuty
  /// detector.
  ///
  /// An administrator account sees all investigations across the organization.
  /// Member accounts see only the investigations that belong to them.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the GuardDuty detector whose investigations you want to
  /// list.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [maxResults] :
  /// You can use this parameter to indicate the maximum number of items you
  /// want in the response. The default value is 50.
  ///
  /// Parameter [nextToken] :
  /// You can use this parameter when paginating results. Set the value of this
  /// parameter to null on your first call to the list action. For subsequent
  /// calls to the action, fill nextToken in the request with the value of
  /// NextToken from the previous response to continue listing data.
  ///
  /// Parameter [sortCriteria] :
  /// Represents the criteria used for sorting investigations.
  Future<ListInvestigationsResponse> listInvestigations({
    required String detectorId,
    int? maxResults,
    String? nextToken,
    InvestigationSortCriteria? sortCriteria,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      50,
    );
    final $payload = <String, dynamic>{
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
      if (sortCriteria != null) 'sortCriteria': sortCriteria,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/investigation/list',
      exceptionFnMap: _exceptionFns,
    );
    return ListInvestigationsResponse.fromJson(response);
  }

  /// Lists all GuardDuty membership invitations that were sent to the current
  /// Amazon Web Services account.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [maxResults] :
  /// You can use this parameter to indicate the maximum number of items that
  /// you want in the response. The default value is 50. The maximum value is
  /// 50.
  ///
  /// Parameter [nextToken] :
  /// You can use this parameter when paginating results. Set the value of this
  /// parameter to null on your first call to the list action. For subsequent
  /// calls to the action, fill nextToken in the request with the value of
  /// NextToken from the previous response to continue listing data.
  Future<ListInvitationsResponse> listInvitations({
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
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/invitation',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListInvitationsResponse.fromJson(response);
  }

  /// Lists the IPSets of the GuardDuty service specified by the detector ID. If
  /// you use this operation from a member account, the IPSets returned are the
  /// IPSets from the associated administrator account.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector that is associated with IPSet.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [maxResults] :
  /// You can use this parameter to indicate the maximum number of items you
  /// want in the response. The default value is 50. The maximum value is 50.
  ///
  /// Parameter [nextToken] :
  /// You can use this parameter when paginating results. Set the value of this
  /// parameter to null on your first call to the list action. For subsequent
  /// calls to the action, fill nextToken in the request with the value of
  /// NextToken from the previous response to continue listing data.
  Future<ListIPSetsResponse> listIPSets({
    required String detectorId,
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
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/ipset',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListIPSetsResponse.fromJson(response);
  }

  /// Lists the Malware Protection plan IDs associated with the protected
  /// resources in your Amazon Web Services account.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [nextToken] :
  /// You can use this parameter when paginating results. Set the value of this
  /// parameter to null on your first call to the list action. For subsequent
  /// calls to the action, fill nextToken in the request with the value of
  /// <code>NextToken</code> from the previous response to continue listing
  /// data. The default page size is 100 plans.
  Future<ListMalwareProtectionPlansResponse> listMalwareProtectionPlans({
    String? nextToken,
  }) async {
    final $query = <String, List<String>>{
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/malware-protection-plan',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListMalwareProtectionPlansResponse.fromJson(response);
  }

  /// Returns a list of malware scans. Each member account can view the malware
  /// scans for their own accounts. An administrator can view the malware scans
  /// for all of its members' accounts.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [filterCriteria] :
  /// Represents the criteria used to filter the malware scan entries.
  ///
  /// Parameter [maxResults] :
  /// You can use this parameter to indicate the maximum number of items that
  /// you want in the response. The default value is 50. The maximum value is
  /// 50.
  ///
  /// Parameter [nextToken] :
  /// You can use this parameter when paginating results. Set the value of this
  /// parameter to null on your first call to the list action. For subsequent
  /// calls to the action, fill nextToken in the request with the value of
  /// NextToken from the previous response to continue listing results.
  ///
  /// Parameter [sortCriteria] :
  /// Represents the criteria used for sorting malware scan entries.
  Future<ListMalwareScansResponse> listMalwareScans({
    ListMalwareScansFilterCriteria? filterCriteria,
    int? maxResults,
    String? nextToken,
    SortCriteria? sortCriteria,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      50,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final $payload = <String, dynamic>{
      if (filterCriteria != null) 'filterCriteria': filterCriteria,
      if (sortCriteria != null) 'sortCriteria': sortCriteria,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/malware-scan',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListMalwareScansResponse.fromJson(response);
  }

  /// Lists details about all member accounts for the current GuardDuty
  /// administrator account.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector that is associated with the member.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [maxResults] :
  /// You can use this parameter to indicate the maximum number of items you
  /// want in the response. The default value is 50. The maximum value is 50.
  ///
  /// Parameter [nextToken] :
  /// You can use this parameter when paginating results. Set the value of this
  /// parameter to null on your first call to the list action. For subsequent
  /// calls to the action, fill nextToken in the request with the value of
  /// NextToken from the previous response to continue listing data.
  ///
  /// Parameter [onlyAssociated] :
  /// Specifies whether to only return associated members or to return all
  /// members (including members who haven't been invited yet or have been
  /// disassociated). Member accounts must have been previously associated with
  /// the GuardDuty administrator account using <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_CreateMembers.html">
  /// <code>Create Members</code> </a>.
  Future<ListMembersResponse> listMembers({
    required String detectorId,
    int? maxResults,
    String? nextToken,
    String? onlyAssociated,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      50,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
      if (onlyAssociated != null) 'onlyAssociated': [onlyAssociated],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/member',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListMembersResponse.fromJson(response);
  }

  /// Lists the accounts designated as GuardDuty delegated administrators. Only
  /// the organization's management account can run this API operation.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return in the response.
  ///
  /// Parameter [nextToken] :
  /// A token to use for paginating results that are returned in the response.
  /// Set the value of this parameter to null for the first request to a list
  /// action. For subsequent calls, use the <code>NextToken</code> value
  /// returned from the previous request to continue listing results after the
  /// first page.
  Future<ListOrganizationAdminAccountsResponse> listOrganizationAdminAccounts({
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
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/admin',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListOrganizationAdminAccountsResponse.fromJson(response);
  }

  /// Returns a list of publishing destinations associated with the specified
  /// <code>detectorId</code>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The detector ID for which you want to retrieve the publishing destination.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return in the response.
  ///
  /// Parameter [nextToken] :
  /// A token to use for paginating results that are returned in the response.
  /// Set the value of this parameter to null for the first request to a list
  /// action. For subsequent calls, use the <code>NextToken</code> value
  /// returned from the previous request to continue listing results after the
  /// first page.
  Future<ListPublishingDestinationsResponse> listPublishingDestinations({
    required String detectorId,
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
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/publishingDestination',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListPublishingDestinationsResponse.fromJson(response);
  }

  /// Lists tags for a resource. Tagging is currently supported for detectors,
  /// finding filters, IP sets, threat intel sets, and publishing destination,
  /// with a limit of 50 tags per resource. When invoked, this operation returns
  /// all assigned tags for a given resource.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) for the given GuardDuty resource.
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

  /// Lists the threat entity sets associated with the specified GuardDuty
  /// detector ID. If you use this operation from a member account, the threat
  /// entity sets that are returned as a response, belong to the administrator
  /// account.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the GuardDuty detector that is associated with this
  /// threat entity set.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [maxResults] :
  /// You can use this parameter to indicate the maximum number of items you
  /// want in the response. The default value is 50.
  ///
  /// Parameter [nextToken] :
  /// You can use this parameter when paginating results. Set the value of this
  /// parameter to null on your first call to the list action. For subsequent
  /// calls to the action, fill nextToken in the request with the value of
  /// NextToken from the previous response to continue listing data.
  Future<ListThreatEntitySetsResponse> listThreatEntitySets({
    required String detectorId,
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
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/threatentityset',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListThreatEntitySetsResponse.fromJson(response);
  }

  /// Lists the ThreatIntelSets of the GuardDuty service specified by the
  /// detector ID. If you use this operation from a member account, the
  /// ThreatIntelSets associated with the administrator account are returned.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector that is associated with the threatIntelSet.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [maxResults] :
  /// You can use this parameter to indicate the maximum number of items that
  /// you want in the response. The default value is 50. The maximum value is
  /// 50.
  ///
  /// Parameter [nextToken] :
  /// You can use this parameter to paginate results in the response. Set the
  /// value of this parameter to null on your first call to the list action. For
  /// subsequent calls to the action, fill nextToken in the request with the
  /// value of NextToken from the previous response to continue listing data.
  Future<ListThreatIntelSetsResponse> listThreatIntelSets({
    required String detectorId,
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
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/threatintelset',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListThreatIntelSetsResponse.fromJson(response);
  }

  /// Lists the trusted entity sets associated with the specified GuardDuty
  /// detector ID. If you use this operation from a member account, the trusted
  /// entity sets that are returned as a response, belong to the administrator
  /// account.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the GuardDuty detector that is associated with this
  /// threat entity set.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [maxResults] :
  /// You can use this parameter to indicate the maximum number of items you
  /// want in the response. The default value is 50.
  ///
  /// Parameter [nextToken] :
  /// You can use this parameter when paginating results. Set the value of this
  /// parameter to null on your first call to the list action. For subsequent
  /// calls to the action, fill nextToken in the request with the value of
  /// NextToken from the previous response to continue listing data.
  Future<ListTrustedEntitySetsResponse> listTrustedEntitySets({
    required String detectorId,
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
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/trustedentityset',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListTrustedEntitySetsResponse.fromJson(response);
  }

  /// Initiates a malware scan for a specific S3 object. This API allows you to
  /// perform on-demand malware scanning of individual objects in S3 buckets
  /// that have Malware Protection for S3 enabled.
  ///
  /// When you use this API, the Amazon Web Services service terms for GuardDuty
  /// Malware Protection apply. For more information, see <a
  /// href="http://aws.amazon.com/service-terms/#87._Amazon_GuardDuty">Amazon
  /// Web Services service terms for GuardDuty Malware Protection</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [s3Object] :
  /// The S3 object information for the object you want to scan. The bucket must
  /// have a Malware Protection plan configured to use this API.
  Future<void> sendObjectMalwareScan({
    S3ObjectForSendObjectMalwareScan? s3Object,
  }) async {
    final $payload = <String, dynamic>{
      if (s3Object != null) 's3Object': s3Object,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/object-malware-scan/send',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Initiates the malware scan. Invoking this API will automatically create
  /// the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/slr-permissions-malware-protection.html">Service-linked
  /// role</a> in the corresponding account if the resourceArn belongs to an EC2
  /// instance.
  ///
  /// When the malware scan starts, you can use the associated scan ID to track
  /// the status of the scan. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListMalwareScans.html">ListMalwareScans</a>
  /// and <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_GetMalwareScan.html">GetMalwareScan</a>.
  ///
  /// When you use this API, the Amazon Web Services service terms for GuardDuty
  /// Malware Protection apply. For more information, see <a
  /// href="http://aws.amazon.com/service-terms/#87._Amazon_GuardDuty">Amazon
  /// Web Services service terms for GuardDuty Malware Protection</a>.
  ///
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [resourceArn] :
  /// Amazon Resource Name (ARN) of the resource for which you invoked the API.
  ///
  /// Parameter [clientToken] :
  /// The idempotency token for the create request.
  ///
  /// Parameter [scanConfiguration] :
  /// Contains information about the configuration to be used for the malware
  /// scan.
  Future<StartMalwareScanResponse> startMalwareScan({
    required String resourceArn,
    String? clientToken,
    StartMalwareScanConfiguration? scanConfiguration,
  }) async {
    final $payload = <String, dynamic>{
      'resourceArn': resourceArn,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (scanConfiguration != null) 'scanConfiguration': scanConfiguration,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/malware-scan/start',
      exceptionFnMap: _exceptionFns,
    );
    return StartMalwareScanResponse.fromJson(response);
  }

  /// Turns on GuardDuty monitoring of the specified member accounts. Use this
  /// operation to restart monitoring of accounts that you stopped monitoring
  /// with the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_StopMonitoringMembers.html">StopMonitoringMembers</a>
  /// operation.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [accountIds] :
  /// A list of account IDs of the GuardDuty member accounts to start
  /// monitoring.
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector of the GuardDuty administrator account
  /// associated with the member accounts to monitor.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  Future<StartMonitoringMembersResponse> startMonitoringMembers({
    required List<String> accountIds,
    required String detectorId,
  }) async {
    final $payload = <String, dynamic>{
      'accountIds': accountIds,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/member/start',
      exceptionFnMap: _exceptionFns,
    );
    return StartMonitoringMembersResponse.fromJson(response);
  }

  /// Stops GuardDuty monitoring for the specified member accounts. Use the
  /// <code>StartMonitoringMembers</code> operation to restart monitoring for
  /// those accounts.
  ///
  /// With <code>autoEnableOrganizationMembers</code> configuration for your
  /// organization set to <code>ALL</code>, you'll receive an error if you
  /// attempt to stop monitoring the member accounts in your organization.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [accountIds] :
  /// A list of account IDs for the member accounts to stop monitoring.
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector associated with the GuardDuty administrator
  /// account that is monitoring member accounts.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  Future<StopMonitoringMembersResponse> stopMonitoringMembers({
    required List<String> accountIds,
    required String detectorId,
  }) async {
    final $payload = <String, dynamic>{
      'accountIds': accountIds,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/member/stop',
      exceptionFnMap: _exceptionFns,
    );
    return StopMonitoringMembersResponse.fromJson(response);
  }

  /// Adds tags to a resource.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) for the GuardDuty resource to apply a tag
  /// to.
  ///
  /// Parameter [tags] :
  /// The tags to be added to a resource.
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

  /// Unarchives GuardDuty findings specified by the <code>findingIds</code>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The ID of the detector associated with the findings to unarchive.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [findingIds] :
  /// The IDs of the findings to unarchive.
  Future<void> unarchiveFindings({
    required String detectorId,
    required List<String> findingIds,
  }) async {
    final $payload = <String, dynamic>{
      'findingIds': findingIds,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/findings/unarchive',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Removes tags from a resource.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) for the resource to remove tags from.
  ///
  /// Parameter [tagKeys] :
  /// The tag keys to remove from the resource.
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

  /// Updates the GuardDuty detector specified by the detector ID.
  ///
  /// Specifying both EKS Runtime Monitoring
  /// (<code>EKS_RUNTIME_MONITORING</code>) and Runtime Monitoring
  /// (<code>RUNTIME_MONITORING</code>) will cause an error. You can add only
  /// one of these two features because Runtime Monitoring already includes the
  /// threat detection for Amazon EKS resources. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/runtime-monitoring.html">Runtime
  /// Monitoring</a>.
  ///
  /// There might be regional differences because some data sources might not be
  /// available in all the Amazon Web Services Regions where GuardDuty is
  /// presently supported. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html">Regions
  /// and endpoints</a>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector to update.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [dataSources] :
  /// Describes which data sources will be updated.
  ///
  /// There might be regional differences because some data sources might not be
  /// available in all the Amazon Web Services Regions where GuardDuty is
  /// presently supported. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html">Regions
  /// and endpoints</a>.
  ///
  /// Parameter [enable] :
  /// Specifies whether the detector is enabled or not enabled.
  ///
  /// Parameter [features] :
  /// Provides the features that will be updated for the detector.
  ///
  /// Parameter [findingPublishingFrequency] :
  /// An enum value that specifies how frequently findings are exported, such as
  /// to CloudWatch Events.
  Future<void> updateDetector({
    required String detectorId,
    DataSourceConfigurations? dataSources,
    bool? enable,
    List<DetectorFeatureConfiguration>? features,
    FindingPublishingFrequency? findingPublishingFrequency,
  }) async {
    final $payload = <String, dynamic>{
      if (dataSources != null) 'dataSources': dataSources,
      if (enable != null) 'enable': enable,
      if (features != null) 'features': features,
      if (findingPublishingFrequency != null)
        'findingPublishingFrequency': findingPublishingFrequency.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Updates the filter specified by the filter name.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector that specifies the GuardDuty service where
  /// you want to update a filter.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [filterName] :
  /// The name of the filter.
  ///
  /// Parameter [action] :
  /// Specifies the action that is to be applied to the findings that match the
  /// filter.
  ///
  /// Default: NOOP
  ///
  /// Parameter [description] :
  /// The description of the filter. Valid characters include alphanumeric
  /// characters, and special characters such as hyphen, period, colon,
  /// underscore, parentheses (<code>{ }</code>, <code>\[ \]</code>, and <code>(
  /// )</code>), forward slash, horizontal tab, vertical tab, newline, form
  /// feed, return, and whitespace.
  ///
  /// Parameter [findingCriteria] :
  /// Represents the criteria to be used in the filter for querying findings.
  /// The following fields are available for filtering:
  ///
  /// <ul>
  /// <li>
  /// accountId
  /// </li>
  /// <li>
  /// arn
  /// </li>
  /// <li>
  /// associatedAttackSequenceArn
  /// </li>
  /// <li>
  /// confidence
  /// </li>
  /// <li>
  /// createdAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// id
  /// </li>
  /// <li>
  /// partition
  /// </li>
  /// <li>
  /// region
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.accessKeyId
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.principalId
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.accessKeyId
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.accountId
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.arn
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.principalId
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.attributes.mfaAuthenticated
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.ec2RoleDelivery
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.invokedBy
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.sessionIssuer.accountId
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.sessionIssuer.arn
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.sessionIssuer.principalId
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.sessionIssuer.type
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.sessionIssuer.userName
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.sourceIdentity
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.webIdFederationData.attributes
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.sessionContext.webIdFederationData.federatedProvider
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.type
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userIdentity.userName
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userName
  /// </li>
  /// <li>
  /// resource.accessKeyDetails.userType
  /// </li>
  /// <li>
  /// resource.bedrockGuardrailDetails.guardrailArn
  /// </li>
  /// <li>
  /// resource.bedrockGuardrailDetails.guardrailVersion
  /// </li>
  /// <li>
  /// resource.containerDetails.containerRuntime
  /// </li>
  /// <li>
  /// resource.containerDetails.id
  /// </li>
  /// <li>
  /// resource.containerDetails.image
  /// </li>
  /// <li>
  /// resource.containerDetails.imagePrefix
  /// </li>
  /// <li>
  /// resource.containerDetails.name
  /// </li>
  /// <li>
  /// resource.containerDetails.securityContext.allowPrivilegeEscalation
  /// </li>
  /// <li>
  /// resource.containerDetails.securityContext.privileged
  /// </li>
  /// <li>
  /// resource.containerDetails.volumeMounts.mountPath
  /// </li>
  /// <li>
  /// resource.containerDetails.volumeMounts.name
  /// </li>
  /// <li>
  /// resource.ebsSnapshotDetails.snapshotArn
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.scannedVolumeDetails.deviceName
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.scannedVolumeDetails.encryptionType
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.scannedVolumeDetails.kmsKeyArn
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.scannedVolumeDetails.snapshotArn
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.scannedVolumeDetails.volumeArn
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.scannedVolumeDetails.volumeSizeInGB
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.scannedVolumeDetails.volumeType
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.skippedVolumeDetails.deviceName
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.skippedVolumeDetails.encryptionType
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.skippedVolumeDetails.kmsKeyArn
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.skippedVolumeDetails.snapshotArn
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.skippedVolumeDetails.volumeArn
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.skippedVolumeDetails.volumeSizeInGB
  /// </li>
  /// <li>
  /// resource.ebsVolumeDetails.skippedVolumeDetails.volumeType
  /// </li>
  /// <li>
  /// resource.ec2ImageDetails.imageArn
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.activeServicesCount
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.arn
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.name
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.registeredContainerInstancesCount
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.runningTasksCount
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.status
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.tags.key
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.tags.value
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.arn
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.containers.containerRuntime
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.containers.id
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.containers.image
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.containers.imagePrefix
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.containers.name
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.containers.securityContext.allowPrivilegeEscalation
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.containers.securityContext.privileged
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.containers.volumeMounts.mountPath
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.containers.volumeMounts.name
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.createdAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.definitionArn
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.group
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.launchType
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.startedAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.startedBy
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.tags.key
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.tags.value
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.version
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.volumes.hostPath.path
  /// </li>
  /// <li>
  /// resource.ecsClusterDetails.taskDetails.volumes.name
  /// </li>
  /// <li>
  /// resource.eksClusterDetails.arn
  /// </li>
  /// <li>
  /// resource.eksClusterDetails.createdAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// resource.eksClusterDetails.name
  /// </li>
  /// <li>
  /// resource.eksClusterDetails.status
  /// </li>
  /// <li>
  /// resource.eksClusterDetails.tags.key
  /// </li>
  /// <li>
  /// resource.eksClusterDetails.tags.value
  /// </li>
  /// <li>
  /// resource.eksClusterDetails.vpcId
  /// </li>
  /// <li>
  /// resource.instanceDetails.availabilityZone
  /// </li>
  /// <li>
  /// resource.instanceDetails.iamInstanceProfile.arn
  /// </li>
  /// <li>
  /// resource.instanceDetails.iamInstanceProfile.id
  /// </li>
  /// <li>
  /// resource.instanceDetails.imageDescription
  /// </li>
  /// <li>
  /// resource.instanceDetails.imageId
  /// </li>
  /// <li>
  /// resource.instanceDetails.instanceId
  /// </li>
  /// <li>
  /// resource.instanceDetails.instanceState
  /// </li>
  /// <li>
  /// resource.instanceDetails.instanceType
  /// </li>
  /// <li>
  /// resource.instanceDetails.launchTime
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.ipv6Addresses
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.networkInterfaceId
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.privateDnsName
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.privateIpAddress
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.privateIpAddresses.privateDnsName
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.privateIpAddresses.privateIpAddress
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.publicDnsName
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.publicIp
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.securityGroups.groupId
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.securityGroups.groupName
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.subnetId
  /// </li>
  /// <li>
  /// resource.instanceDetails.networkInterfaces.vpcId
  /// </li>
  /// <li>
  /// resource.instanceDetails.outpostArn
  /// </li>
  /// <li>
  /// resource.instanceDetails.platform
  /// </li>
  /// <li>
  /// resource.instanceDetails.productCodes.productCodeId
  /// </li>
  /// <li>
  /// resource.instanceDetails.productCodes.productCodeType
  /// </li>
  /// <li>
  /// resource.instanceDetails.tags.key
  /// </li>
  /// <li>
  /// resource.instanceDetails.tags.value
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesUserDetails.groups
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesUserDetails.impersonatedUser.groups
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesUserDetails.impersonatedUser.username
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesUserDetails.sessionName
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesUserDetails.uid
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesUserDetails.username
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.containers.containerRuntime
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.containers.id
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.containers.image
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.containers.imagePrefix
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.containers.name
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.containers.securityContext.allowPrivilegeEscalation
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.containers.securityContext.privileged
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.containers.volumeMounts.mountPath
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.containers.volumeMounts.name
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.hostIpc
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.hostNetwork
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.hostPid
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.name
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.namespace
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.serviceAccountName
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.type
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.uid
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.volumes.hostPath.path
  /// </li>
  /// <li>
  /// resource.kubernetesDetails.kubernetesWorkloadDetails.volumes.name
  /// </li>
  /// <li>
  /// resource.lambdaDetails.description
  /// </li>
  /// <li>
  /// resource.lambdaDetails.functionArn
  /// </li>
  /// <li>
  /// resource.lambdaDetails.functionName
  /// </li>
  /// <li>
  /// resource.lambdaDetails.functionVersion
  /// </li>
  /// <li>
  /// resource.lambdaDetails.lastModifiedAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// resource.lambdaDetails.revisionId
  /// </li>
  /// <li>
  /// resource.lambdaDetails.role
  /// </li>
  /// <li>
  /// resource.lambdaDetails.tags.key
  /// </li>
  /// <li>
  /// resource.lambdaDetails.tags.value
  /// </li>
  /// <li>
  /// resource.lambdaDetails.vpcConfig.securityGroups.groupId
  /// </li>
  /// <li>
  /// resource.lambdaDetails.vpcConfig.securityGroups.groupName
  /// </li>
  /// <li>
  /// resource.lambdaDetails.vpcConfig.subnetIds
  /// </li>
  /// <li>
  /// resource.lambdaDetails.vpcConfig.vpcId
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.dbClusterIdentifier
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.dbInstanceArn
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.dbInstanceIdentifier
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.dbSecurityGroups.name
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.dbSecurityGroups.status
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.dbiResourceId
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.engine
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.engineVersion
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.iamDatabaseAuthenticationEnabled
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.publiclyAccessible
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.vpcId
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.vpcSecurityGroups.status
  /// </li>
  /// <li>
  /// resource.rdsDbInstanceDetails.vpcSecurityGroups.vpcSecurityGroupId
  /// </li>
  /// <li>
  /// resource.rdsDbUserDetails.application
  /// </li>
  /// <li>
  /// resource.rdsDbUserDetails.authMethod
  /// </li>
  /// <li>
  /// resource.rdsDbUserDetails.database
  /// </li>
  /// <li>
  /// resource.rdsDbUserDetails.ssl
  /// </li>
  /// <li>
  /// resource.rdsDbUserDetails.user
  /// </li>
  /// <li>
  /// resource.rdsLimitlessDbDetails.dbClusterIdentifier
  /// </li>
  /// <li>
  /// resource.rdsLimitlessDbDetails.dbShardGroupArn
  /// </li>
  /// <li>
  /// resource.rdsLimitlessDbDetails.dbShardGroupIdentifier
  /// </li>
  /// <li>
  /// resource.rdsLimitlessDbDetails.dbShardGroupResourceId
  /// </li>
  /// <li>
  /// resource.rdsLimitlessDbDetails.engine
  /// </li>
  /// <li>
  /// resource.rdsLimitlessDbDetails.engineVersion
  /// </li>
  /// <li>
  /// resource.rdsLimitlessDbDetails.tags.key
  /// </li>
  /// <li>
  /// resource.rdsLimitlessDbDetails.tags.value
  /// </li>
  /// <li>
  /// resource.recoveryPointDetails.backupVaultName
  /// </li>
  /// <li>
  /// resource.recoveryPointDetails.recoveryPointArn
  /// </li>
  /// <li>
  /// resource.resourceType
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.arn
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.createdAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.defaultServerSideEncryption.encryptionType
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.defaultServerSideEncryption.kmsMasterKeyArn
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.name
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.owner.id
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.effectivePermission
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.accountLevelPermissions.blockPublicAccess.blockPublicAcls
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.accountLevelPermissions.blockPublicAccess.blockPublicPolicy
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.accountLevelPermissions.blockPublicAccess.ignorePublicAcls
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.accountLevelPermissions.blockPublicAccess.restrictPublicBuckets
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.accessControlList.allowsPublicReadAccess
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.accessControlList.allowsPublicWriteAccess
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.blockPublicAccess.blockPublicAcls
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.blockPublicAccess.blockPublicPolicy
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.blockPublicAccess.ignorePublicAcls
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.blockPublicAccess.restrictPublicBuckets
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.bucketPolicy.allowsPublicReadAccess
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.publicAccess.permissionConfiguration.bucketLevelPermissions.bucketPolicy.allowsPublicWriteAccess
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.s3ObjectDetails.eTag
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.s3ObjectDetails.hash
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.s3ObjectDetails.key
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.s3ObjectDetails.objectArn
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.s3ObjectDetails.versionId
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.tags.key
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.tags.value
  /// </li>
  /// <li>
  /// resource.s3BucketDetails.type
  /// </li>
  /// <li>
  /// schemaVersion
  /// </li>
  /// <li>
  /// service.action.actionType
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.api
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.callerType
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.domainDetails.domain
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.errorCode
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteAccountDetails.accountId
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteAccountDetails.affiliated
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteAccountDetails.awsServiceName
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.city.cityName
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.country.countryCode
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.country.countryName
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.geoLocation.lat
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.geoLocation.lon
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.ipAddressV4
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.ipAddressV6
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.organization.asn
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.organization.asnOrg
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.organization.isp
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.remoteIpDetails.organization.org
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.serviceName
  /// </li>
  /// <li>
  /// service.action.awsApiCallAction.userAgent
  /// </li>
  /// <li>
  /// service.action.dnsRequestAction.blocked
  /// </li>
  /// <li>
  /// service.action.dnsRequestAction.domain
  /// </li>
  /// <li>
  /// service.action.dnsRequestAction.domainWithSuffix
  /// </li>
  /// <li>
  /// service.action.dnsRequestAction.protocol
  /// </li>
  /// <li>
  /// service.action.dnsRequestAction.vpcOwnerAccountId
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.namespace
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.parameters
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.city.cityName
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.country.countryCode
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.country.countryName
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.geoLocation.lat
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.geoLocation.lon
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.ipAddressV4
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.ipAddressV6
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.organization.asn
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.organization.asnOrg
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.organization.isp
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.remoteIpDetails.organization.org
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.requestUri
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.resource
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.resourceName
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.sourceIPs
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.statusCode
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.subresource
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.userAgent
  /// </li>
  /// <li>
  /// service.action.kubernetesApiCallAction.verb
  /// </li>
  /// <li>
  /// service.action.kubernetesPermissionCheckedDetails.allowed
  /// </li>
  /// <li>
  /// service.action.kubernetesPermissionCheckedDetails.namespace
  /// </li>
  /// <li>
  /// service.action.kubernetesPermissionCheckedDetails.resource
  /// </li>
  /// <li>
  /// service.action.kubernetesPermissionCheckedDetails.verb
  /// </li>
  /// <li>
  /// service.action.kubernetesRoleBindingDetails.kind
  /// </li>
  /// <li>
  /// service.action.kubernetesRoleBindingDetails.name
  /// </li>
  /// <li>
  /// service.action.kubernetesRoleBindingDetails.roleRefKind
  /// </li>
  /// <li>
  /// service.action.kubernetesRoleBindingDetails.roleRefName
  /// </li>
  /// <li>
  /// service.action.kubernetesRoleBindingDetails.uid
  /// </li>
  /// <li>
  /// service.action.kubernetesRoleDetails.kind
  /// </li>
  /// <li>
  /// service.action.kubernetesRoleDetails.name
  /// </li>
  /// <li>
  /// service.action.kubernetesRoleDetails.uid
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.blocked
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.connectionDirection
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.localIpDetails.ipAddressV4
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.localIpDetails.ipAddressV6
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.localNetworkInterface
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.localPortDetails.port
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.localPortDetails.portName
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.protocol
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.city.cityName
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.country.countryCode
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.country.countryName
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.geoLocation.lat
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.geoLocation.lon
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.ipAddressV4
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.ipAddressV6
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.organization.asn
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.organization.asnOrg
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.organization.isp
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remoteIpDetails.organization.org
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remotePortDetails.port
  /// </li>
  /// <li>
  /// service.action.networkConnectionAction.remotePortDetails.portName
  /// </li>
  /// <li>
  /// service.action.portProbeAction.blocked
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.localIpDetails.ipAddressV4
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.localIpDetails.ipAddressV6
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.localPortDetails.port
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.localPortDetails.portName
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.city.cityName
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.country.countryCode
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.country.countryName
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.geoLocation.lat
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.geoLocation.lon
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.ipAddressV4
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.ipAddressV6
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.organization.asn
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.organization.asnOrg
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.organization.isp
  /// </li>
  /// <li>
  /// service.action.portProbeAction.portProbeDetails.remoteIpDetails.organization.org
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.loginAttributes.application
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.loginAttributes.failedLoginAttempts
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.loginAttributes.successfulLoginAttempts
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.loginAttributes.user
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.city.cityName
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.country.countryCode
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.country.countryName
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.geoLocation.lat
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.geoLocation.lon
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.ipAddressV4
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.ipAddressV6
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.organization.asn
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.organization.asnOrg
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.organization.isp
  /// </li>
  /// <li>
  /// service.action.rdsLoginAttemptAction.remoteIpDetails.organization.org
  /// </li>
  /// <li>
  /// service.additionalInfo.agentDetails.agentId
  /// </li>
  /// <li>
  /// service.additionalInfo.agentDetails.agentVersion
  /// </li>
  /// <li>
  /// service.additionalInfo.anomalies.anomalousAPIs
  /// </li>
  /// <li>
  /// service.additionalInfo.authenticationMethod
  /// </li>
  /// <li>
  /// service.additionalInfo.averagePacketSizeIn
  /// </li>
  /// <li>
  /// service.additionalInfo.averagePacketSizeOut
  /// </li>
  /// <li>
  /// service.additionalInfo.context
  /// </li>
  /// <li>
  /// service.additionalInfo.domain
  /// </li>
  /// <li>
  /// service.additionalInfo.inBytes
  /// </li>
  /// <li>
  /// service.additionalInfo.localNetworkInterfaceOwner
  /// </li>
  /// <li>
  /// service.additionalInfo.localPort
  /// </li>
  /// <li>
  /// service.additionalInfo.outBytes
  /// </li>
  /// <li>
  /// service.additionalInfo.packetsIn
  /// </li>
  /// <li>
  /// service.additionalInfo.packetsOut
  /// </li>
  /// <li>
  /// service.additionalInfo.policyArn
  /// </li>
  /// <li>
  /// service.additionalInfo.policyName
  /// </li>
  /// <li>
  /// service.additionalInfo.remotePort
  /// </li>
  /// <li>
  /// service.additionalInfo.sample
  /// </li>
  /// <li>
  /// service.additionalInfo.scannedPort
  /// </li>
  /// <li>
  /// service.additionalInfo.threatFileSha256
  /// </li>
  /// <li>
  /// service.additionalInfo.threatListName
  /// </li>
  /// <li>
  /// service.additionalInfo.threatName
  /// </li>
  /// <li>
  /// service.additionalInfo.totalBytesIn
  /// </li>
  /// <li>
  /// service.additionalInfo.totalBytesOut
  /// </li>
  /// <li>
  /// service.additionalInfo.type
  /// </li>
  /// <li>
  /// service.additionalInfo.unusual.asnOrg
  /// </li>
  /// <li>
  /// service.additionalInfo.unusual.port
  /// </li>
  /// <li>
  /// service.additionalInfo.unusualProtocol
  /// </li>
  /// <li>
  /// service.additionalInfo.userAgent.fullUserAgent
  /// </li>
  /// <li>
  /// service.additionalInfo.userAgent.userAgentCategory
  /// </li>
  /// <li>
  /// service.additionalInfo.value
  /// </li>
  /// <li>
  /// service.additionalInfo.vpcOwnerAccountId
  /// </li>
  /// <li>
  /// service.archived
  /// </li>
  /// <li>
  /// service.count
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.id
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.process.name
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.process.path
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.process.sha256
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.session.createdTime
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.session.issuer
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.session.mfaStatus
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.session.uid
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.user.account.account
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.user.account.uid
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.user.credentialUid
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.user.name
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.user.type
  /// </li>
  /// <li>
  /// service.detection.sequence.actors.user.uid
  /// </li>
  /// <li>
  /// service.detection.sequence.additionalSequenceTypes
  /// </li>
  /// <li>
  /// service.detection.sequence.description
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.autonomousSystem.name
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.autonomousSystem.number
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.connection.direction
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.domain
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.id
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.ip
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.location.city
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.location.country
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.location.lat
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.location.lon
  /// </li>
  /// <li>
  /// service.detection.sequence.endpoints.port
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.accountId
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.cloudPartition
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.accessKey.principalId
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.accessKey.userName
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.accessKey.userType
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.autoscalingAutoScalingGroup.ec2InstanceUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.cloudformationStack.ec2InstanceUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.container.image
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.container.imageUid
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Image.ec2InstanceUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.availabilityZone
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.ec2NetworkInterfaceUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.iamInstanceProfile.arn
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.iamInstanceProfile.id
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.imageDescription
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.instanceState
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.instanceType
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.outpostArn
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.platform
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.productCodes.productCodeId
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Instance.productCodes.productCodeType
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2LaunchTemplate.ec2InstanceUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2LaunchTemplate.version
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2NetworkInterface.ipv6Addresses
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2NetworkInterface.privateIpAddresses.privateDnsName
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2NetworkInterface.privateIpAddresses.privateIpAddress
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2NetworkInterface.publicIp
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2NetworkInterface.securityGroups.groupId
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2NetworkInterface.securityGroups.groupName
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2NetworkInterface.subNetId
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2NetworkInterface.vpcId
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ec2Vpc.ec2InstanceUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ecsCluster.ec2InstanceUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ecsCluster.status
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ecsTask.containerUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ecsTask.createdAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ecsTask.launchType
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.ecsTask.taskDefinitionArn
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.eksCluster.arn
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.eksCluster.createdAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.eksCluster.ec2InstanceUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.eksCluster.status
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.eksCluster.vpcId
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.iamInstanceProfile.ec2InstanceUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.iamInstanceProfile.id
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.kubernetesWorkload.containerUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.kubernetesWorkload.namespace
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.kubernetesWorkload.type
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.accountPublicAccess.publicAclAccess
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.accountPublicAccess.publicAclIgnoreBehavior
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.accountPublicAccess.publicBucketRestrictBehavior
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.accountPublicAccess.publicPolicyAccess
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.bucketPublicAccess.publicAclAccess
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.bucketPublicAccess.publicAclIgnoreBehavior
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.bucketPublicAccess.publicBucketRestrictBehavior
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.bucketPublicAccess.publicPolicyAccess
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.createdAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.effectivePermission
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.encryptionKeyArn
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.encryptionType
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.ownerId
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.publicReadAccess
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.publicWriteAccess
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Bucket.s3ObjectUids
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Object.eTag
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Object.key
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.data.s3Object.versionId
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.name
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.region
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.resourceType
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.service
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.tags.key
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.tags.value
  /// </li>
  /// <li>
  /// service.detection.sequence.resources.uid
  /// </li>
  /// <li>
  /// service.detection.sequence.sequenceIndicators.key
  /// </li>
  /// <li>
  /// service.detection.sequence.sequenceIndicators.title
  /// </li>
  /// <li>
  /// service.detection.sequence.sequenceIndicators.values
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.actorIds
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.count
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.createdAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.description
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.endpointIds
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.firstSeenAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.lastSeenAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.name
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.resourceUids
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.severity
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.signalIndicators.key
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.signalIndicators.title
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.signalIndicators.values
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.type
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.uid
  /// </li>
  /// <li>
  /// service.detection.sequence.signals.updatedAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.detection.sequence.uid
  /// </li>
  /// <li>
  /// service.detectorId
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanCompletedAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.highestSeverityThreatDetails.count
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.highestSeverityThreatDetails.severity
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.highestSeverityThreatDetails.threatName
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.scannedItemCount.files
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.scannedItemCount.totalGb
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.scannedItemCount.volumes
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.itemCount
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.shortened
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.filePaths.fileName
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.filePaths.filePath
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.filePaths.hash
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.filePaths.volumeArn
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.itemCount
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.name
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.threatNames.severity
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatDetectedByName.uniqueThreatNameCount
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanDetections.threatsDetectedItemCount.files
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanId
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanStartedAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.scanType
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.sources
  /// </li>
  /// <li>
  /// service.ebsVolumeScanDetails.triggerFindingId
  /// </li>
  /// <li>
  /// service.eventFirstSeen
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.eventLastSeen
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.evidence.threatIntelligenceDetails.threatFileSha256
  /// </li>
  /// <li>
  /// service.evidence.threatIntelligenceDetails.threatListName
  /// </li>
  /// <li>
  /// service.evidence.threatIntelligenceDetails.threatNames
  /// </li>
  /// <li>
  /// service.featureName
  /// </li>
  /// <li>
  /// service.malwareScanDetails.scanCategory
  /// </li>
  /// <li>
  /// service.malwareScanDetails.scanConfiguration.incrementalScanDetails.baselineResourceArn
  /// </li>
  /// <li>
  /// service.malwareScanDetails.scanConfiguration.triggerType
  /// </li>
  /// <li>
  /// service.malwareScanDetails.scanId
  /// </li>
  /// <li>
  /// service.malwareScanDetails.scanType
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.count
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.hash
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.itemDetails.additionalInfo.deviceName
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.itemDetails.additionalInfo.versionId
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.itemDetails.hash
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.itemDetails.itemPath
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.itemDetails.resourceArn
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.itemPaths.hash
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.itemPaths.nestedItemPath
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.name
  /// </li>
  /// <li>
  /// service.malwareScanDetails.threats.source
  /// </li>
  /// <li>
  /// service.malwareScanDetails.uniqueThreatCount
  /// </li>
  /// <li>
  /// service.resourceRole
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.addressFamily
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.commandLineExample
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.fileOperation
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.filePath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.fileSystemType
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.flags
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.ianaProtocolNumber
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.ldPreloadValue
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.libraryPath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.memoryRegions
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifiedAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.euid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.executablePath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.executableSha256
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.lineage.euid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.lineage.executablePath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.lineage.name
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.lineage.namespacePid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.lineage.parentUuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.lineage.pid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.lineage.startTime
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.lineage.userId
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.lineage.uuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.name
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.namespacePid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.parentUuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.pid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.pwd
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.startTime
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.user
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.userId
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.modifyingProcess.uuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.moduleFilePath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.moduleName
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.moduleSha256
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.mountSource
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.mountTarget
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.relatedFilePaths
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.releaseAgentPath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.runcBinaryPath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.scriptPath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.serviceName
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.shellHistoryFilePath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.socketPath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.euid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.executablePath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.executableSha256
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.lineage.euid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.lineage.executablePath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.lineage.name
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.lineage.namespacePid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.lineage.parentUuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.lineage.pid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.lineage.startTime
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.lineage.userId
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.lineage.uuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.name
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.namespacePid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.parentUuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.pid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.pwd
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.startTime
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.user
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.userId
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.targetProcess.uuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.threatFilePath
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.toolCategory
  /// </li>
  /// <li>
  /// service.runtimeDetails.context.toolName
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.euid
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.executablePath
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.executableSha256
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.lineage.euid
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.lineage.executablePath
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.lineage.name
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.lineage.namespacePid
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.lineage.parentUuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.lineage.pid
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.lineage.startTime
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.lineage.userId
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.lineage.uuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.name
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.namespacePid
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.parentUuid
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.pid
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.pwd
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.startTime
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.user
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.userId
  /// </li>
  /// <li>
  /// service.runtimeDetails.process.uuid
  /// </li>
  /// <li>
  /// service.serviceName
  /// </li>
  /// <li>
  /// service.userFeedback
  /// </li>
  /// <li>
  /// severity
  ///
  /// To configure severity based filters, use the following for the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_FindingCriteria.html">FindingCriteria</a>
  /// condition:
  ///
  /// <ul>
  /// <li>
  /// <b>Low</b>: <code>\["1", "2", "3"\]</code>
  /// </li>
  /// <li>
  /// <b>Medium</b>: <code>\["4", "5", "6"\]</code>
  /// </li>
  /// <li>
  /// <b>High</b>: <code>\["7", "8"\]</code>
  /// </li>
  /// <li>
  /// <b>Critical</b>: <code>\["9", "10"\]</code>
  /// </li>
  /// </ul>
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_findings-severity.html">Findings
  /// severity levels</a> in the <i>Amazon GuardDuty User Guide</i>.
  /// </li>
  /// <li>
  /// type
  /// </li>
  /// <li>
  /// updatedAt
  ///
  /// Type: Timestamp in Unix Epoch millisecond format. Ex: 1486685375000
  /// </li>
  /// </ul>
  ///
  /// Parameter [rank] :
  /// Specifies the position of the filter in the list of current filters. Also
  /// specifies the order in which this filter is applied to the findings.
  Future<UpdateFilterResponse> updateFilter({
    required String detectorId,
    required String filterName,
    FilterAction? action,
    String? description,
    FindingCriteria? findingCriteria,
    int? rank,
  }) async {
    _s.validateNumRange(
      'rank',
      rank,
      1,
      100,
    );
    final $payload = <String, dynamic>{
      if (action != null) 'action': action.value,
      if (description != null) 'description': description,
      if (findingCriteria != null) 'findingCriteria': findingCriteria,
      if (rank != null) 'rank': rank,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/filter/${Uri.encodeComponent(filterName)}',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateFilterResponse.fromJson(response);
  }

  /// Marks the specified GuardDuty findings as useful or not useful.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The ID of the detector that is associated with the findings for which you
  /// want to update the feedback.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [feedback] :
  /// The feedback for the finding.
  ///
  /// Parameter [findingIds] :
  /// The IDs of the findings that you want to mark as useful or not useful.
  ///
  /// Parameter [comments] :
  /// Additional feedback about the GuardDuty findings.
  Future<void> updateFindingsFeedback({
    required String detectorId,
    required Feedback feedback,
    required List<String> findingIds,
    String? comments,
  }) async {
    final $payload = <String, dynamic>{
      'feedback': feedback.value,
      'findingIds': findingIds,
      if (comments != null) 'comments': comments,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/findings/feedback',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Updates the IPSet specified by the IPSet ID.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The detectorID that specifies the GuardDuty service whose IPSet you want
  /// to update.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [ipSetId] :
  /// The unique ID that specifies the IPSet that you want to update.
  ///
  /// Parameter [activate] :
  /// The updated Boolean value that specifies whether the IPSet is active or
  /// not.
  ///
  /// Parameter [expectedBucketOwner] :
  /// The Amazon Web Services account ID that owns the Amazon S3 bucket
  /// specified in the <b>location</b> parameter.
  ///
  /// Parameter [location] :
  /// The updated URI of the file that contains the IPSet.
  ///
  /// Parameter [name] :
  /// The unique ID that specifies the IPSet that you want to update.
  Future<void> updateIPSet({
    required String detectorId,
    required String ipSetId,
    bool? activate,
    String? expectedBucketOwner,
    String? location,
    String? name,
  }) async {
    final $payload = <String, dynamic>{
      if (activate != null) 'activate': activate,
      if (expectedBucketOwner != null)
        'expectedBucketOwner': expectedBucketOwner,
      if (location != null) 'location': location,
      if (name != null) 'name': name,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/ipset/${Uri.encodeComponent(ipSetId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Updates an existing Malware Protection plan resource.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [malwareProtectionPlanId] :
  /// A unique identifier associated with the Malware Protection plan.
  ///
  /// Parameter [actions] :
  /// Information about whether the tags will be added to the S3 object after
  /// scanning.
  ///
  /// Parameter [protectedResource] :
  /// Information about the protected resource that is associated with the
  /// created Malware Protection plan. Presently, <code>S3Bucket</code> is the
  /// only supported protected resource.
  ///
  /// Parameter [role] :
  /// Amazon Resource Name (ARN) of the IAM role with permissions to scan and
  /// add tags to the associated protected resource.
  Future<void> updateMalwareProtectionPlan({
    required String malwareProtectionPlanId,
    MalwareProtectionPlanActions? actions,
    UpdateProtectedResource? protectedResource,
    String? role,
  }) async {
    final $payload = <String, dynamic>{
      if (actions != null) 'actions': actions,
      if (protectedResource != null) 'protectedResource': protectedResource,
      if (role != null) 'role': role,
    };
    await _protocol.send(
      payload: $payload,
      method: 'PATCH',
      requestUri:
          '/malware-protection-plan/${Uri.encodeComponent(malwareProtectionPlanId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Updates the malware scan settings.
  ///
  /// There might be regional differences because some data sources might not be
  /// available in all the Amazon Web Services Regions where GuardDuty is
  /// presently supported. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html">Regions
  /// and endpoints</a>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the detector that specifies the GuardDuty service where
  /// you want to update scan settings.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [ebsSnapshotPreservation] :
  /// An enum value representing possible snapshot preservation settings.
  ///
  /// Parameter [scanResourceCriteria] :
  /// Represents the criteria to be used in the filter for selecting resources
  /// to scan.
  Future<void> updateMalwareScanSettings({
    required String detectorId,
    EbsSnapshotPreservation? ebsSnapshotPreservation,
    ScanResourceCriteria? scanResourceCriteria,
  }) async {
    final $payload = <String, dynamic>{
      if (ebsSnapshotPreservation != null)
        'ebsSnapshotPreservation': ebsSnapshotPreservation.value,
      if (scanResourceCriteria != null)
        'scanResourceCriteria': scanResourceCriteria,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/malware-scan-settings',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Contains information on member accounts to be updated.
  ///
  /// Specifying both EKS Runtime Monitoring
  /// (<code>EKS_RUNTIME_MONITORING</code>) and Runtime Monitoring
  /// (<code>RUNTIME_MONITORING</code>) will cause an error. You can add only
  /// one of these two features because Runtime Monitoring already includes the
  /// threat detection for Amazon EKS resources. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/runtime-monitoring.html">Runtime
  /// Monitoring</a>.
  ///
  /// There might be regional differences because some data sources might not be
  /// available in all the Amazon Web Services Regions where GuardDuty is
  /// presently supported. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html">Regions
  /// and endpoints</a>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [accountIds] :
  /// A list of member account IDs to be updated.
  ///
  /// Parameter [detectorId] :
  /// The detector ID of the administrator account.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [dataSources] :
  /// Describes which data sources will be updated.
  ///
  /// Parameter [features] :
  /// A list of features that will be updated for the specified member accounts.
  Future<UpdateMemberDetectorsResponse> updateMemberDetectors({
    required List<String> accountIds,
    required String detectorId,
    DataSourceConfigurations? dataSources,
    List<MemberFeaturesConfiguration>? features,
  }) async {
    final $payload = <String, dynamic>{
      'accountIds': accountIds,
      if (dataSources != null) 'dataSources': dataSources,
      if (features != null) 'features': features,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/member/detector/update',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateMemberDetectorsResponse.fromJson(response);
  }

  /// Configures the delegated administrator account with the provided values.
  /// You must provide a value for either
  /// <code>autoEnableOrganizationMembers</code> or <code>autoEnable</code>, but
  /// not both.
  ///
  /// Specifying both EKS Runtime Monitoring
  /// (<code>EKS_RUNTIME_MONITORING</code>) and Runtime Monitoring
  /// (<code>RUNTIME_MONITORING</code>) will cause an error. You can add only
  /// one of these two features because Runtime Monitoring already includes the
  /// threat detection for Amazon EKS resources. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/runtime-monitoring.html">Runtime
  /// Monitoring</a>.
  ///
  /// There might be regional differences because some data sources might not be
  /// available in all the Amazon Web Services Regions where GuardDuty is
  /// presently supported. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_regions.html">Regions
  /// and endpoints</a>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The ID of the detector that configures the delegated administrator.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [autoEnable] :
  /// Represents whether to automatically enable member accounts in the
  /// organization. This applies to only new member accounts, not the existing
  /// member accounts. When a new account joins the organization, the chosen
  /// features will be enabled for them by default.
  ///
  /// Even though this is still supported, we recommend using
  /// <code>AutoEnableOrganizationMembers</code> to achieve the similar results.
  /// You must provide a value for either
  /// <code>autoEnableOrganizationMembers</code> or <code>autoEnable</code>.
  ///
  /// Parameter [autoEnableOrganizationMembers] :
  /// Indicates the auto-enablement configuration of GuardDuty for the member
  /// accounts in the organization. You must provide a value for either
  /// <code>autoEnableOrganizationMembers</code> or <code>autoEnable</code>.
  ///
  /// Use one of the following configuration values for
  /// <code>autoEnableOrganizationMembers</code>:
  ///
  /// <ul>
  /// <li>
  /// <code>NEW</code>: Indicates that when a new account joins the
  /// organization, they will have GuardDuty enabled automatically.
  /// </li>
  /// <li>
  /// <code>ALL</code>: Indicates that all accounts in the organization have
  /// GuardDuty enabled automatically. This includes <code>NEW</code> accounts
  /// that join the organization and accounts that may have been suspended or
  /// removed from the organization in GuardDuty.
  ///
  /// It may take up to 24 hours to update the configuration for all the member
  /// accounts.
  /// </li>
  /// <li>
  /// <code>NONE</code>: Indicates that GuardDuty will not be automatically
  /// enabled for any account in the organization. The administrator must manage
  /// GuardDuty for each account in the organization individually.
  ///
  /// When you update the auto-enable setting from <code>ALL</code> or
  /// <code>NEW</code> to <code>NONE</code>, this action doesn't disable the
  /// corresponding option for your existing accounts. This configuration will
  /// apply to the new accounts that join the organization. After you update the
  /// auto-enable settings, no new account will have the corresponding option as
  /// enabled.
  /// </li>
  /// </ul>
  ///
  /// Parameter [dataSources] :
  /// Describes which data sources will be updated.
  ///
  /// Parameter [features] :
  /// A list of features that will be configured for the organization.
  Future<void> updateOrganizationConfiguration({
    required String detectorId,
    bool? autoEnable,
    AutoEnableMembers? autoEnableOrganizationMembers,
    OrganizationDataSourceConfigurations? dataSources,
    List<OrganizationFeatureConfiguration>? features,
  }) async {
    final $payload = <String, dynamic>{
      if (autoEnable != null) 'autoEnable': autoEnable,
      if (autoEnableOrganizationMembers != null)
        'autoEnableOrganizationMembers': autoEnableOrganizationMembers.value,
      if (dataSources != null) 'dataSources': dataSources,
      if (features != null) 'features': features,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/detector/${Uri.encodeComponent(detectorId)}/admin',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Updates information about the publishing destination specified by the
  /// <code>destinationId</code>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [destinationId] :
  /// The ID of the publishing destination to update.
  ///
  /// Parameter [detectorId] :
  /// The ID of the detector associated with the publishing destinations to
  /// update.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [destinationProperties] :
  /// A <code>DestinationProperties</code> object that includes the
  /// <code>DestinationArn</code> and <code>KmsKeyArn</code> of the publishing
  /// destination.
  Future<void> updatePublishingDestination({
    required String destinationId,
    required String detectorId,
    DestinationProperties? destinationProperties,
  }) async {
    final $payload = <String, dynamic>{
      if (destinationProperties != null)
        'destinationProperties': destinationProperties,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/publishingDestination/${Uri.encodeComponent(destinationId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Updates the threat entity set associated with the specified
  /// <code>threatEntitySetId</code>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the GuardDuty detector associated with the threat entity
  /// set that you want to update.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [threatEntitySetId] :
  /// The ID returned by GuardDuty after updating the threat entity set
  /// resource.
  ///
  /// Parameter [activate] :
  /// A boolean value that indicates whether GuardDuty is to start using this
  /// updated threat entity set. After you update an entity set, you will need
  /// to activate it again. It might take up to 15 minutes for the updated
  /// entity set to be effective.
  ///
  /// Parameter [expectedBucketOwner] :
  /// The Amazon Web Services account ID that owns the Amazon S3 bucket
  /// specified in the <b>location</b> parameter.
  ///
  /// Parameter [location] :
  /// The URI of the file that contains the trusted entity set.
  ///
  /// Parameter [name] :
  /// A user-friendly name to identify the trusted entity set.
  ///
  /// The name of your list can include lowercase letters, uppercase letters,
  /// numbers, dash (-), and underscore (_).
  Future<void> updateThreatEntitySet({
    required String detectorId,
    required String threatEntitySetId,
    bool? activate,
    String? expectedBucketOwner,
    String? location,
    String? name,
  }) async {
    final $payload = <String, dynamic>{
      if (activate != null) 'activate': activate,
      if (expectedBucketOwner != null)
        'expectedBucketOwner': expectedBucketOwner,
      if (location != null) 'location': location,
      if (name != null) 'name': name,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/threatentityset/${Uri.encodeComponent(threatEntitySetId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Updates the ThreatIntelSet specified by the ThreatIntelSet ID.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The detectorID that specifies the GuardDuty service whose ThreatIntelSet
  /// you want to update.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [threatIntelSetId] :
  /// The unique ID that specifies the ThreatIntelSet that you want to update.
  ///
  /// Parameter [activate] :
  /// The updated Boolean value that specifies whether the ThreateIntelSet is
  /// active or not.
  ///
  /// Parameter [expectedBucketOwner] :
  /// The Amazon Web Services account ID that owns the Amazon S3 bucket
  /// specified in the <b>location</b> parameter.
  ///
  /// Parameter [location] :
  /// The updated URI of the file that contains the ThreateIntelSet.
  ///
  /// Parameter [name] :
  /// The unique ID that specifies the ThreatIntelSet that you want to update.
  Future<void> updateThreatIntelSet({
    required String detectorId,
    required String threatIntelSetId,
    bool? activate,
    String? expectedBucketOwner,
    String? location,
    String? name,
  }) async {
    final $payload = <String, dynamic>{
      if (activate != null) 'activate': activate,
      if (expectedBucketOwner != null)
        'expectedBucketOwner': expectedBucketOwner,
      if (location != null) 'location': location,
      if (name != null) 'name': name,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/threatintelset/${Uri.encodeComponent(threatIntelSetId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Updates the trusted entity set associated with the specified
  /// <code>trustedEntitySetId</code>.
  ///
  /// May throw [BadRequestException].
  /// May throw [InternalServerErrorException].
  ///
  /// Parameter [detectorId] :
  /// The unique ID of the GuardDuty detector associated with the threat entity
  /// set that you want to update.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the
  /// Settings page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  ///
  /// Parameter [trustedEntitySetId] :
  /// The ID returned by GuardDuty after updating the trusted entity set
  /// resource.
  ///
  /// Parameter [activate] :
  /// A boolean value that indicates whether GuardDuty is to start using this
  /// updated trusted entity set. After you update an entity set, you will need
  /// to activate it again. It might take up to 15 minutes for the updated
  /// entity set to be effective.
  ///
  /// Parameter [expectedBucketOwner] :
  /// The Amazon Web Services account ID that owns the Amazon S3 bucket
  /// specified in the <b>location</b> parameter.
  ///
  /// Parameter [location] :
  /// The URI of the file that contains the trusted entity set.
  ///
  /// Parameter [name] :
  /// A user-friendly name to identify the trusted entity set.
  ///
  /// The name of your list can include lowercase letters, uppercase letters,
  /// numbers, dash (-), and underscore (_).
  Future<void> updateTrustedEntitySet({
    required String detectorId,
    required String trustedEntitySetId,
    bool? activate,
    String? expectedBucketOwner,
    String? location,
    String? name,
  }) async {
    final $payload = <String, dynamic>{
      if (activate != null) 'activate': activate,
      if (expectedBucketOwner != null)
        'expectedBucketOwner': expectedBucketOwner,
      if (location != null) 'location': location,
      if (name != null) 'name': name,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/detector/${Uri.encodeComponent(detectorId)}/trustedentityset/${Uri.encodeComponent(trustedEntitySetId)}',
      exceptionFnMap: _exceptionFns,
    );
  }
}

/// @nodoc
class AcceptAdministratorInvitationResponse {
  AcceptAdministratorInvitationResponse();

  factory AcceptAdministratorInvitationResponse.fromJson(
      Map<String, dynamic> _) {
    return AcceptAdministratorInvitationResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class AcceptInvitationResponse {
  AcceptInvitationResponse();

  factory AcceptInvitationResponse.fromJson(Map<String, dynamic> _) {
    return AcceptInvitationResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class ArchiveFindingsResponse {
  ArchiveFindingsResponse();

  factory ArchiveFindingsResponse.fromJson(Map<String, dynamic> _) {
    return ArchiveFindingsResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class CreateDetectorResponse {
  /// The unique ID of the created detector.
  final String? detectorId;

  /// Specifies the data sources that couldn't be enabled when GuardDuty was
  /// enabled for the first time.
  final UnprocessedDataSourcesResult? unprocessedDataSources;

  CreateDetectorResponse({
    this.detectorId,
    this.unprocessedDataSources,
  });

  factory CreateDetectorResponse.fromJson(Map<String, dynamic> json) {
    return CreateDetectorResponse(
      detectorId: json['detectorId'] as String?,
      unprocessedDataSources: json['unprocessedDataSources'] != null
          ? UnprocessedDataSourcesResult.fromJson(
              json['unprocessedDataSources'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final detectorId = this.detectorId;
    final unprocessedDataSources = this.unprocessedDataSources;
    return {
      if (detectorId != null) 'detectorId': detectorId,
      if (unprocessedDataSources != null)
        'unprocessedDataSources': unprocessedDataSources,
    };
  }
}

/// @nodoc
class CreateFilterResponse {
  /// The name of the successfully created filter.
  final String name;

  CreateFilterResponse({
    required this.name,
  });

  factory CreateFilterResponse.fromJson(Map<String, dynamic> json) {
    return CreateFilterResponse(
      name: (json['name'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    return {
      'name': name,
    };
  }
}

/// @nodoc
class CreateInvestigationResponse {
  /// The unique identifier of the newly created investigation.
  final String investigationId;

  CreateInvestigationResponse({
    required this.investigationId,
  });

  factory CreateInvestigationResponse.fromJson(Map<String, dynamic> json) {
    return CreateInvestigationResponse(
      investigationId: (json['investigationId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final investigationId = this.investigationId;
    return {
      'investigationId': investigationId,
    };
  }
}

/// @nodoc
class CreateIPSetResponse {
  /// The ID of the IPSet resource.
  final String ipSetId;

  CreateIPSetResponse({
    required this.ipSetId,
  });

  factory CreateIPSetResponse.fromJson(Map<String, dynamic> json) {
    return CreateIPSetResponse(
      ipSetId: (json['ipSetId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final ipSetId = this.ipSetId;
    return {
      'ipSetId': ipSetId,
    };
  }
}

/// @nodoc
class CreateMalwareProtectionPlanResponse {
  /// A unique identifier associated with the Malware Protection plan resource.
  final String? malwareProtectionPlanId;

  CreateMalwareProtectionPlanResponse({
    this.malwareProtectionPlanId,
  });

  factory CreateMalwareProtectionPlanResponse.fromJson(
      Map<String, dynamic> json) {
    return CreateMalwareProtectionPlanResponse(
      malwareProtectionPlanId: json['malwareProtectionPlanId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final malwareProtectionPlanId = this.malwareProtectionPlanId;
    return {
      if (malwareProtectionPlanId != null)
        'malwareProtectionPlanId': malwareProtectionPlanId,
    };
  }
}

/// @nodoc
class CreateMembersResponse {
  /// A list of objects that include the <code>accountIds</code> of the
  /// unprocessed accounts and a result string that explains why each was
  /// unprocessed.
  final List<UnprocessedAccount> unprocessedAccounts;

  CreateMembersResponse({
    required this.unprocessedAccounts,
  });

  factory CreateMembersResponse.fromJson(Map<String, dynamic> json) {
    return CreateMembersResponse(
      unprocessedAccounts: ((json['unprocessedAccounts'] as List?) ?? const [])
          .nonNulls
          .map((e) => UnprocessedAccount.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final unprocessedAccounts = this.unprocessedAccounts;
    return {
      'unprocessedAccounts': unprocessedAccounts,
    };
  }
}

/// @nodoc
class CreatePublishingDestinationResponse {
  /// The ID of the publishing destination that is created.
  final String destinationId;

  CreatePublishingDestinationResponse({
    required this.destinationId,
  });

  factory CreatePublishingDestinationResponse.fromJson(
      Map<String, dynamic> json) {
    return CreatePublishingDestinationResponse(
      destinationId: (json['destinationId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final destinationId = this.destinationId;
    return {
      'destinationId': destinationId,
    };
  }
}

/// @nodoc
class CreateSampleFindingsResponse {
  CreateSampleFindingsResponse();

  factory CreateSampleFindingsResponse.fromJson(Map<String, dynamic> _) {
    return CreateSampleFindingsResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class CreateThreatEntitySetResponse {
  /// The ID returned by GuardDuty after creation of the threat entity set
  /// resource.
  final String threatEntitySetId;

  CreateThreatEntitySetResponse({
    required this.threatEntitySetId,
  });

  factory CreateThreatEntitySetResponse.fromJson(Map<String, dynamic> json) {
    return CreateThreatEntitySetResponse(
      threatEntitySetId: (json['threatEntitySetId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final threatEntitySetId = this.threatEntitySetId;
    return {
      'threatEntitySetId': threatEntitySetId,
    };
  }
}

/// @nodoc
class CreateThreatIntelSetResponse {
  /// The ID of the ThreatIntelSet resource.
  final String threatIntelSetId;

  CreateThreatIntelSetResponse({
    required this.threatIntelSetId,
  });

  factory CreateThreatIntelSetResponse.fromJson(Map<String, dynamic> json) {
    return CreateThreatIntelSetResponse(
      threatIntelSetId: (json['threatIntelSetId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final threatIntelSetId = this.threatIntelSetId;
    return {
      'threatIntelSetId': threatIntelSetId,
    };
  }
}

/// @nodoc
class CreateTrustedEntitySetResponse {
  /// The ID returned by GuardDuty after creation of the trusted entity set
  /// resource.
  final String trustedEntitySetId;

  CreateTrustedEntitySetResponse({
    required this.trustedEntitySetId,
  });

  factory CreateTrustedEntitySetResponse.fromJson(Map<String, dynamic> json) {
    return CreateTrustedEntitySetResponse(
      trustedEntitySetId: (json['trustedEntitySetId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final trustedEntitySetId = this.trustedEntitySetId;
    return {
      'trustedEntitySetId': trustedEntitySetId,
    };
  }
}

/// @nodoc
class DeclineInvitationsResponse {
  /// A list of objects that contain the unprocessed account and a result string
  /// that explains why it was unprocessed.
  final List<UnprocessedAccount> unprocessedAccounts;

  DeclineInvitationsResponse({
    required this.unprocessedAccounts,
  });

  factory DeclineInvitationsResponse.fromJson(Map<String, dynamic> json) {
    return DeclineInvitationsResponse(
      unprocessedAccounts: ((json['unprocessedAccounts'] as List?) ?? const [])
          .nonNulls
          .map((e) => UnprocessedAccount.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final unprocessedAccounts = this.unprocessedAccounts;
    return {
      'unprocessedAccounts': unprocessedAccounts,
    };
  }
}

/// @nodoc
class DeleteDetectorResponse {
  DeleteDetectorResponse();

  factory DeleteDetectorResponse.fromJson(Map<String, dynamic> _) {
    return DeleteDetectorResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteFilterResponse {
  DeleteFilterResponse();

  factory DeleteFilterResponse.fromJson(Map<String, dynamic> _) {
    return DeleteFilterResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteInvitationsResponse {
  /// A list of objects that contain the unprocessed account and a result string
  /// that explains why it was unprocessed.
  final List<UnprocessedAccount> unprocessedAccounts;

  DeleteInvitationsResponse({
    required this.unprocessedAccounts,
  });

  factory DeleteInvitationsResponse.fromJson(Map<String, dynamic> json) {
    return DeleteInvitationsResponse(
      unprocessedAccounts: ((json['unprocessedAccounts'] as List?) ?? const [])
          .nonNulls
          .map((e) => UnprocessedAccount.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final unprocessedAccounts = this.unprocessedAccounts;
    return {
      'unprocessedAccounts': unprocessedAccounts,
    };
  }
}

/// @nodoc
class DeleteIPSetResponse {
  DeleteIPSetResponse();

  factory DeleteIPSetResponse.fromJson(Map<String, dynamic> _) {
    return DeleteIPSetResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteMembersResponse {
  /// The accounts that could not be processed.
  final List<UnprocessedAccount> unprocessedAccounts;

  DeleteMembersResponse({
    required this.unprocessedAccounts,
  });

  factory DeleteMembersResponse.fromJson(Map<String, dynamic> json) {
    return DeleteMembersResponse(
      unprocessedAccounts: ((json['unprocessedAccounts'] as List?) ?? const [])
          .nonNulls
          .map((e) => UnprocessedAccount.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final unprocessedAccounts = this.unprocessedAccounts;
    return {
      'unprocessedAccounts': unprocessedAccounts,
    };
  }
}

/// @nodoc
class DeletePublishingDestinationResponse {
  DeletePublishingDestinationResponse();

  factory DeletePublishingDestinationResponse.fromJson(Map<String, dynamic> _) {
    return DeletePublishingDestinationResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteThreatEntitySetResponse {
  DeleteThreatEntitySetResponse();

  factory DeleteThreatEntitySetResponse.fromJson(Map<String, dynamic> _) {
    return DeleteThreatEntitySetResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteThreatIntelSetResponse {
  DeleteThreatIntelSetResponse();

  factory DeleteThreatIntelSetResponse.fromJson(Map<String, dynamic> _) {
    return DeleteThreatIntelSetResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteTrustedEntitySetResponse {
  DeleteTrustedEntitySetResponse();

  factory DeleteTrustedEntitySetResponse.fromJson(Map<String, dynamic> _) {
    return DeleteTrustedEntitySetResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DescribeMalwareScansResponse {
  /// Contains information about malware scans associated with GuardDuty Malware
  /// Protection for EC2.
  final List<Scan> scans;

  /// The pagination parameter to be used on the next list operation to retrieve
  /// more items.
  final String? nextToken;

  DescribeMalwareScansResponse({
    required this.scans,
    this.nextToken,
  });

  factory DescribeMalwareScansResponse.fromJson(Map<String, dynamic> json) {
    return DescribeMalwareScansResponse(
      scans: ((json['scans'] as List?) ?? const [])
          .nonNulls
          .map((e) => Scan.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final scans = this.scans;
    final nextToken = this.nextToken;
    return {
      'scans': scans,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeOrganizationConfigurationResponse {
  /// Indicates whether the maximum number of allowed member accounts are already
  /// associated with the delegated administrator account for your organization.
  final bool memberAccountLimitReached;

  /// Indicates whether GuardDuty is automatically enabled for accounts added to
  /// the organization.
  ///
  /// Even though this is still supported, we recommend using
  /// <code>AutoEnableOrganizationMembers</code> to achieve the similar results.
  final bool? autoEnable;

  /// Indicates the auto-enablement configuration of GuardDuty or any of the
  /// corresponding protection plans for the member accounts in the organization.
  ///
  /// <ul>
  /// <li>
  /// <code>NEW</code>: Indicates that when a new account joins the organization,
  /// they will have GuardDuty or any of the corresponding protection plans
  /// enabled automatically.
  /// </li>
  /// <li>
  /// <code>ALL</code>: Indicates that all accounts in the organization have
  /// GuardDuty and any of the corresponding protection plans enabled
  /// automatically. This includes <code>NEW</code> accounts that join the
  /// organization and accounts that may have been suspended or removed from the
  /// organization in GuardDuty.
  /// </li>
  /// <li>
  /// <code>NONE</code>: Indicates that GuardDuty or any of the corresponding
  /// protection plans will not be automatically enabled for any account in the
  /// organization. The administrator must manage GuardDuty for each account in
  /// the organization individually.
  ///
  /// When you update the auto-enable setting from <code>ALL</code> or
  /// <code>NEW</code> to <code>NONE</code>, this action doesn't disable the
  /// corresponding option for your existing accounts. This configuration will
  /// apply to the new accounts that join the organization. After you update the
  /// auto-enable settings, no new account will have the corresponding option as
  /// enabled.
  /// </li>
  /// </ul>
  final AutoEnableMembers? autoEnableOrganizationMembers;

  /// Describes which data sources are enabled automatically for member accounts.
  final OrganizationDataSourceConfigurationsResult? dataSources;

  /// A list of features that are configured for this organization.
  final List<OrganizationFeatureConfigurationResult>? features;

  /// The pagination parameter to be used on the next list operation to retrieve
  /// more items.
  final String? nextToken;

  DescribeOrganizationConfigurationResponse({
    required this.memberAccountLimitReached,
    this.autoEnable,
    this.autoEnableOrganizationMembers,
    this.dataSources,
    this.features,
    this.nextToken,
  });

  factory DescribeOrganizationConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeOrganizationConfigurationResponse(
      memberAccountLimitReached:
          (json['memberAccountLimitReached'] as bool?) ?? false,
      autoEnable: json['autoEnable'] as bool?,
      autoEnableOrganizationMembers:
          (json['autoEnableOrganizationMembers'] as String?)
              ?.let(AutoEnableMembers.fromString),
      dataSources: json['dataSources'] != null
          ? OrganizationDataSourceConfigurationsResult.fromJson(
              json['dataSources'] as Map<String, dynamic>)
          : null,
      features: (json['features'] as List?)
          ?.nonNulls
          .map((e) => OrganizationFeatureConfigurationResult.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final memberAccountLimitReached = this.memberAccountLimitReached;
    final autoEnable = this.autoEnable;
    final autoEnableOrganizationMembers = this.autoEnableOrganizationMembers;
    final dataSources = this.dataSources;
    final features = this.features;
    final nextToken = this.nextToken;
    return {
      'memberAccountLimitReached': memberAccountLimitReached,
      if (autoEnable != null) 'autoEnable': autoEnable,
      if (autoEnableOrganizationMembers != null)
        'autoEnableOrganizationMembers': autoEnableOrganizationMembers.value,
      if (dataSources != null) 'dataSources': dataSources,
      if (features != null) 'features': features,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribePublishingDestinationResponse {
  /// The ID of the publishing destination.
  final String destinationId;

  /// A <code>DestinationProperties</code> object that includes the
  /// <code>DestinationArn</code> and <code>KmsKeyArn</code> of the publishing
  /// destination.
  final DestinationProperties destinationProperties;

  /// The type of publishing destination. Currently, only Amazon S3 buckets are
  /// supported.
  final DestinationType destinationType;

  /// The time, in epoch millisecond format, at which GuardDuty was first unable
  /// to publish findings to the destination.
  final int publishingFailureStartTimestamp;

  /// The status of the publishing destination.
  final PublishingStatus status;

  /// The tags of the publishing destination resource.
  final Map<String, String>? tags;

  DescribePublishingDestinationResponse({
    required this.destinationId,
    required this.destinationProperties,
    required this.destinationType,
    required this.publishingFailureStartTimestamp,
    required this.status,
    this.tags,
  });

  factory DescribePublishingDestinationResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribePublishingDestinationResponse(
      destinationId: (json['destinationId'] as String?) ?? '',
      destinationProperties: DestinationProperties.fromJson(
          (json['destinationProperties'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      destinationType: DestinationType.fromString(
          (json['destinationType'] as String?) ?? ''),
      publishingFailureStartTimestamp:
          (json['publishingFailureStartTimestamp'] as int?) ?? 0,
      status: PublishingStatus.fromString((json['status'] as String?) ?? ''),
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final destinationId = this.destinationId;
    final destinationProperties = this.destinationProperties;
    final destinationType = this.destinationType;
    final publishingFailureStartTimestamp =
        this.publishingFailureStartTimestamp;
    final status = this.status;
    final tags = this.tags;
    return {
      'destinationId': destinationId,
      'destinationProperties': destinationProperties,
      'destinationType': destinationType.value,
      'publishingFailureStartTimestamp': publishingFailureStartTimestamp,
      'status': status.value,
      if (tags != null) 'tags': tags,
    };
  }
}

/// @nodoc
class DisableOrganizationAdminAccountResponse {
  DisableOrganizationAdminAccountResponse();

  factory DisableOrganizationAdminAccountResponse.fromJson(
      Map<String, dynamic> _) {
    return DisableOrganizationAdminAccountResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DisassociateFromAdministratorAccountResponse {
  DisassociateFromAdministratorAccountResponse();

  factory DisassociateFromAdministratorAccountResponse.fromJson(
      Map<String, dynamic> _) {
    return DisassociateFromAdministratorAccountResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DisassociateFromMasterAccountResponse {
  DisassociateFromMasterAccountResponse();

  factory DisassociateFromMasterAccountResponse.fromJson(
      Map<String, dynamic> _) {
    return DisassociateFromMasterAccountResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DisassociateMembersResponse {
  /// A list of objects that contain the unprocessed account and a result string
  /// that explains why it was unprocessed.
  final List<UnprocessedAccount> unprocessedAccounts;

  DisassociateMembersResponse({
    required this.unprocessedAccounts,
  });

  factory DisassociateMembersResponse.fromJson(Map<String, dynamic> json) {
    return DisassociateMembersResponse(
      unprocessedAccounts: ((json['unprocessedAccounts'] as List?) ?? const [])
          .nonNulls
          .map((e) => UnprocessedAccount.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final unprocessedAccounts = this.unprocessedAccounts;
    return {
      'unprocessedAccounts': unprocessedAccounts,
    };
  }
}

/// @nodoc
class EnableOrganizationAdminAccountResponse {
  EnableOrganizationAdminAccountResponse();

  factory EnableOrganizationAdminAccountResponse.fromJson(
      Map<String, dynamic> _) {
    return EnableOrganizationAdminAccountResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class GetAdministratorAccountResponse {
  /// The administrator account details.
  final Administrator administrator;

  GetAdministratorAccountResponse({
    required this.administrator,
  });

  factory GetAdministratorAccountResponse.fromJson(Map<String, dynamic> json) {
    return GetAdministratorAccountResponse(
      administrator: Administrator.fromJson(
          (json['administrator'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final administrator = this.administrator;
    return {
      'administrator': administrator,
    };
  }
}

/// @nodoc
class GetCoverageStatisticsResponse {
  /// Represents the count aggregated by the <code>statusCode</code> and
  /// <code>resourceType</code>.
  final CoverageStatistics? coverageStatistics;

  GetCoverageStatisticsResponse({
    this.coverageStatistics,
  });

  factory GetCoverageStatisticsResponse.fromJson(Map<String, dynamic> json) {
    return GetCoverageStatisticsResponse(
      coverageStatistics: json['coverageStatistics'] != null
          ? CoverageStatistics.fromJson(
              json['coverageStatistics'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final coverageStatistics = this.coverageStatistics;
    return {
      if (coverageStatistics != null) 'coverageStatistics': coverageStatistics,
    };
  }
}

/// @nodoc
class GetDetectorResponse {
  /// The GuardDuty service role.
  final String serviceRole;

  /// The detector status.
  final DetectorStatus status;

  /// The timestamp of when the detector was created.
  final String? createdAt;

  /// Describes which data sources are enabled for the detector.
  final DataSourceConfigurationsResult? dataSources;

  /// Describes the features that have been enabled for the detector.
  final List<DetectorFeatureConfigurationResult>? features;

  /// The publishing frequency of the finding.
  final FindingPublishingFrequency? findingPublishingFrequency;

  /// The tags of the detector resource.
  final Map<String, String>? tags;

  /// The last-updated timestamp for the detector.
  final String? updatedAt;

  GetDetectorResponse({
    required this.serviceRole,
    required this.status,
    this.createdAt,
    this.dataSources,
    this.features,
    this.findingPublishingFrequency,
    this.tags,
    this.updatedAt,
  });

  factory GetDetectorResponse.fromJson(Map<String, dynamic> json) {
    return GetDetectorResponse(
      serviceRole: (json['serviceRole'] as String?) ?? '',
      status: DetectorStatus.fromString((json['status'] as String?) ?? ''),
      createdAt: json['createdAt'] as String?,
      dataSources: json['dataSources'] != null
          ? DataSourceConfigurationsResult.fromJson(
              json['dataSources'] as Map<String, dynamic>)
          : null,
      features: (json['features'] as List?)
          ?.nonNulls
          .map((e) => DetectorFeatureConfigurationResult.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      findingPublishingFrequency:
          (json['findingPublishingFrequency'] as String?)
              ?.let(FindingPublishingFrequency.fromString),
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      updatedAt: json['updatedAt'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final serviceRole = this.serviceRole;
    final status = this.status;
    final createdAt = this.createdAt;
    final dataSources = this.dataSources;
    final features = this.features;
    final findingPublishingFrequency = this.findingPublishingFrequency;
    final tags = this.tags;
    final updatedAt = this.updatedAt;
    return {
      'serviceRole': serviceRole,
      'status': status.value,
      if (createdAt != null) 'createdAt': createdAt,
      if (dataSources != null) 'dataSources': dataSources,
      if (features != null) 'features': features,
      if (findingPublishingFrequency != null)
        'findingPublishingFrequency': findingPublishingFrequency.value,
      if (tags != null) 'tags': tags,
      if (updatedAt != null) 'updatedAt': updatedAt,
    };
  }
}

/// @nodoc
class GetFilterResponse {
  /// Specifies the action that is to be applied to the findings that match the
  /// filter.
  final FilterAction action;

  /// Represents the criteria to be used in the filter for querying findings.
  final FindingCriteria findingCriteria;

  /// The name of the filter.
  final String name;

  /// The timestamp when the filter was created. This field is not available for
  /// filters that were created before the lifecycle metadata feature was enabled
  /// (legacy filters).
  final DateTime? createdAt;

  /// The description of the filter.
  final String? description;

  /// Specifies the position of the filter in the list of current filters. Also
  /// specifies the order in which this filter is applied to the findings.
  final int? rank;

  /// The tags of the filter resource.
  final Map<String, String>? tags;

  /// The timestamp when the filter was last updated. For legacy filters, this
  /// field is present only after the filter has been updated at least once since
  /// the lifecycle metadata feature was enabled.
  final DateTime? updatedAt;

  /// The version of the filter. Every time the filter is updated, the version
  /// increments by 1. This field is not available for legacy filters that were
  /// created before the lifecycle metadata feature was enabled.
  final int? version;

  GetFilterResponse({
    required this.action,
    required this.findingCriteria,
    required this.name,
    this.createdAt,
    this.description,
    this.rank,
    this.tags,
    this.updatedAt,
    this.version,
  });

  factory GetFilterResponse.fromJson(Map<String, dynamic> json) {
    return GetFilterResponse(
      action: FilterAction.fromString((json['action'] as String?) ?? ''),
      findingCriteria: FindingCriteria.fromJson(
          (json['findingCriteria'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      name: (json['name'] as String?) ?? '',
      createdAt: timeStampFromJson(json['createdAt']),
      description: json['description'] as String?,
      rank: json['rank'] as int?,
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      updatedAt: timeStampFromJson(json['updatedAt']),
      version: json['version'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final action = this.action;
    final findingCriteria = this.findingCriteria;
    final name = this.name;
    final createdAt = this.createdAt;
    final description = this.description;
    final rank = this.rank;
    final tags = this.tags;
    final updatedAt = this.updatedAt;
    final version = this.version;
    return {
      'action': action.value,
      'findingCriteria': findingCriteria,
      'name': name,
      if (createdAt != null) 'createdAt': unixTimestampToJson(createdAt),
      if (description != null) 'description': description,
      if (rank != null) 'rank': rank,
      if (tags != null) 'tags': tags,
      if (updatedAt != null) 'updatedAt': unixTimestampToJson(updatedAt),
      if (version != null) 'version': version,
    };
  }
}

/// @nodoc
class GetFindingsResponse {
  /// A list of findings.
  final List<Finding> findings;

  GetFindingsResponse({
    required this.findings,
  });

  factory GetFindingsResponse.fromJson(Map<String, dynamic> json) {
    return GetFindingsResponse(
      findings: ((json['findings'] as List?) ?? const [])
          .nonNulls
          .map((e) => Finding.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final findings = this.findings;
    return {
      'findings': findings,
    };
  }
}

/// @nodoc
class GetFindingsStatisticsResponse {
  /// The finding statistics object.
  final FindingStatistics findingStatistics;

  /// The pagination parameter to be used on the next list operation to retrieve
  /// more items.
  ///
  /// This parameter is currently not supported.
  final String? nextToken;

  GetFindingsStatisticsResponse({
    required this.findingStatistics,
    this.nextToken,
  });

  factory GetFindingsStatisticsResponse.fromJson(Map<String, dynamic> json) {
    return GetFindingsStatisticsResponse(
      findingStatistics: FindingStatistics.fromJson(
          (json['findingStatistics'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final findingStatistics = this.findingStatistics;
    final nextToken = this.nextToken;
    return {
      'findingStatistics': findingStatistics,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class GetInvestigationResponse {
  /// The details and results of the requested investigation.
  final Investigation investigation;

  GetInvestigationResponse({
    required this.investigation,
  });

  factory GetInvestigationResponse.fromJson(Map<String, dynamic> json) {
    return GetInvestigationResponse(
      investigation: Investigation.fromJson(
          (json['investigation'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final investigation = this.investigation;
    return {
      'investigation': investigation,
    };
  }
}

/// @nodoc
class GetInvitationsCountResponse {
  /// The number of received invitations.
  final int? invitationsCount;

  GetInvitationsCountResponse({
    this.invitationsCount,
  });

  factory GetInvitationsCountResponse.fromJson(Map<String, dynamic> json) {
    return GetInvitationsCountResponse(
      invitationsCount: json['invitationsCount'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final invitationsCount = this.invitationsCount;
    return {
      if (invitationsCount != null) 'invitationsCount': invitationsCount,
    };
  }
}

/// @nodoc
class GetIPSetResponse {
  /// The format of the file that contains the IPSet.
  final IpSetFormat format;

  /// The URI of the file that contains the IPSet.
  final String location;

  /// The user-friendly name for the IPSet.
  final String name;

  /// The status of IPSet file that was uploaded.
  final IpSetStatus status;

  /// The Amazon Web Services account ID that owns the Amazon S3 bucket specified
  /// in the <b>location</b> parameter. This field appears in the response only if
  /// it was provided during IPSet creation or update.
  final String? expectedBucketOwner;

  /// The tags of the IPSet resource.
  final Map<String, String>? tags;

  GetIPSetResponse({
    required this.format,
    required this.location,
    required this.name,
    required this.status,
    this.expectedBucketOwner,
    this.tags,
  });

  factory GetIPSetResponse.fromJson(Map<String, dynamic> json) {
    return GetIPSetResponse(
      format: IpSetFormat.fromString((json['format'] as String?) ?? ''),
      location: (json['location'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      status: IpSetStatus.fromString((json['status'] as String?) ?? ''),
      expectedBucketOwner: json['expectedBucketOwner'] as String?,
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final format = this.format;
    final location = this.location;
    final name = this.name;
    final status = this.status;
    final expectedBucketOwner = this.expectedBucketOwner;
    final tags = this.tags;
    return {
      'format': format.value,
      'location': location,
      'name': name,
      'status': status.value,
      if (expectedBucketOwner != null)
        'expectedBucketOwner': expectedBucketOwner,
      if (tags != null) 'tags': tags,
    };
  }
}

/// @nodoc
class GetMalwareProtectionPlanResponse {
  /// Information about whether the tags will be added to the S3 object after
  /// scanning.
  final MalwareProtectionPlanActions? actions;

  /// Amazon Resource Name (ARN) of the protected resource.
  final String? arn;

  /// The timestamp when the Malware Protection plan resource was created.
  final DateTime? createdAt;

  /// Information about the protected resource that is associated with the created
  /// Malware Protection plan. Presently, <code>S3Bucket</code> is the only
  /// supported protected resource.
  final CreateProtectedResource? protectedResource;

  /// Amazon Resource Name (ARN) of the IAM role that includes the permissions to
  /// scan and add tags to the associated protected resource.
  final String? role;

  /// Malware Protection plan status.
  final MalwareProtectionPlanStatus? status;

  /// Information about the issue code and message associated to the status of
  /// your Malware Protection plan.
  final List<MalwareProtectionPlanStatusReason>? statusReasons;

  /// Tags added to the Malware Protection plan resource.
  final Map<String, String>? tags;

  GetMalwareProtectionPlanResponse({
    this.actions,
    this.arn,
    this.createdAt,
    this.protectedResource,
    this.role,
    this.status,
    this.statusReasons,
    this.tags,
  });

  factory GetMalwareProtectionPlanResponse.fromJson(Map<String, dynamic> json) {
    return GetMalwareProtectionPlanResponse(
      actions: json['actions'] != null
          ? MalwareProtectionPlanActions.fromJson(
              json['actions'] as Map<String, dynamic>)
          : null,
      arn: json['arn'] as String?,
      createdAt: timeStampFromJson(json['createdAt']),
      protectedResource: json['protectedResource'] != null
          ? CreateProtectedResource.fromJson(
              json['protectedResource'] as Map<String, dynamic>)
          : null,
      role: json['role'] as String?,
      status: (json['status'] as String?)
          ?.let(MalwareProtectionPlanStatus.fromString),
      statusReasons: (json['statusReasons'] as List?)
          ?.nonNulls
          .map((e) => MalwareProtectionPlanStatusReason.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final actions = this.actions;
    final arn = this.arn;
    final createdAt = this.createdAt;
    final protectedResource = this.protectedResource;
    final role = this.role;
    final status = this.status;
    final statusReasons = this.statusReasons;
    final tags = this.tags;
    return {
      if (actions != null) 'actions': actions,
      if (arn != null) 'arn': arn,
      if (createdAt != null) 'createdAt': unixTimestampToJson(createdAt),
      if (protectedResource != null) 'protectedResource': protectedResource,
      if (role != null) 'role': role,
      if (status != null) 'status': status.value,
      if (statusReasons != null) 'statusReasons': statusReasons,
      if (tags != null) 'tags': tags,
    };
  }
}

/// @nodoc
class GetMalwareScanResponse {
  /// The unique detector ID of the administrator account that the request is
  /// associated with. If the account is an administrator, the
  /// <code>AdminDetectorId</code> will be the same as the one used for
  /// <code>DetectorId. If the customer is not a GuardDuty customer, this field
  /// will not be present.</code>.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the Settings
  /// page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  final String? adminDetectorId;

  /// The unique ID of the detector that is associated with the request, if it
  /// belongs to an account which is a GuardDuty customer.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the Settings
  /// page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  final String? detectorId;

  /// The total number of resources that failed to be scanned.
  final int? failedResourcesCount;

  /// Amazon Resource Name (ARN) of the resource on which a malware scan was
  /// invoked.
  final String? resourceArn;

  /// The type of resource that was scanned for malware.
  final MalwareProtectionResourceType? resourceType;

  /// The category of the malware scan, indicating the type of scan performed.
  final ScanCategory? scanCategory;

  /// The timestamp representing when the malware scan was completed.
  final DateTime? scanCompletedAt;

  /// Information about the scan configuration used for the malware scan.
  final ScanConfiguration? scanConfiguration;

  /// A unique identifier associated with the malware scan. Each malware scan has
  /// a corresponding scan ID. Using this scan ID, you can monitor the status of
  /// your malware scan.
  final String? scanId;

  /// Detailed information about the results of the malware scan, if the scan
  /// completed.
  final GetMalwareScanResultDetails? scanResultDetails;

  /// The timestamp representing when the malware scan was started.
  final DateTime? scanStartedAt;

  /// A value representing the current status of the malware scan.
  final MalwareProtectionScanStatus? scanStatus;

  /// Represents the reason for the current scan status, if applicable.
  final ScanStatusReason? scanStatusReason;

  /// A value representing the initiator of the scan.
  final MalwareProtectionScanType? scanType;

  /// A list of resources along with their metadata that were scanned as part of
  /// the malware scan operation.
  final List<ScannedResource>? scannedResources;

  /// The total number of resources that were successfully scanned. This is
  /// dependent on the resource type.
  final int? scannedResourcesCount;

  /// The total number of resources that were skipped during the scan.
  final int? skippedResourcesCount;

  GetMalwareScanResponse({
    this.adminDetectorId,
    this.detectorId,
    this.failedResourcesCount,
    this.resourceArn,
    this.resourceType,
    this.scanCategory,
    this.scanCompletedAt,
    this.scanConfiguration,
    this.scanId,
    this.scanResultDetails,
    this.scanStartedAt,
    this.scanStatus,
    this.scanStatusReason,
    this.scanType,
    this.scannedResources,
    this.scannedResourcesCount,
    this.skippedResourcesCount,
  });

  factory GetMalwareScanResponse.fromJson(Map<String, dynamic> json) {
    return GetMalwareScanResponse(
      adminDetectorId: json['adminDetectorId'] as String?,
      detectorId: json['detectorId'] as String?,
      failedResourcesCount: json['failedResourcesCount'] as int?,
      resourceArn: json['resourceArn'] as String?,
      resourceType: (json['resourceType'] as String?)
          ?.let(MalwareProtectionResourceType.fromString),
      scanCategory:
          (json['scanCategory'] as String?)?.let(ScanCategory.fromString),
      scanCompletedAt: timeStampFromJson(json['scanCompletedAt']),
      scanConfiguration: json['scanConfiguration'] != null
          ? ScanConfiguration.fromJson(
              json['scanConfiguration'] as Map<String, dynamic>)
          : null,
      scanId: json['scanId'] as String?,
      scanResultDetails: json['scanResultDetails'] != null
          ? GetMalwareScanResultDetails.fromJson(
              json['scanResultDetails'] as Map<String, dynamic>)
          : null,
      scanStartedAt: timeStampFromJson(json['scanStartedAt']),
      scanStatus: (json['scanStatus'] as String?)
          ?.let(MalwareProtectionScanStatus.fromString),
      scanStatusReason: (json['scanStatusReason'] as String?)
          ?.let(ScanStatusReason.fromString),
      scanType: (json['scanType'] as String?)
          ?.let(MalwareProtectionScanType.fromString),
      scannedResources: (json['scannedResources'] as List?)
          ?.nonNulls
          .map((e) => ScannedResource.fromJson(e as Map<String, dynamic>))
          .toList(),
      scannedResourcesCount: json['scannedResourcesCount'] as int?,
      skippedResourcesCount: json['skippedResourcesCount'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final adminDetectorId = this.adminDetectorId;
    final detectorId = this.detectorId;
    final failedResourcesCount = this.failedResourcesCount;
    final resourceArn = this.resourceArn;
    final resourceType = this.resourceType;
    final scanCategory = this.scanCategory;
    final scanCompletedAt = this.scanCompletedAt;
    final scanConfiguration = this.scanConfiguration;
    final scanId = this.scanId;
    final scanResultDetails = this.scanResultDetails;
    final scanStartedAt = this.scanStartedAt;
    final scanStatus = this.scanStatus;
    final scanStatusReason = this.scanStatusReason;
    final scanType = this.scanType;
    final scannedResources = this.scannedResources;
    final scannedResourcesCount = this.scannedResourcesCount;
    final skippedResourcesCount = this.skippedResourcesCount;
    return {
      if (adminDetectorId != null) 'adminDetectorId': adminDetectorId,
      if (detectorId != null) 'detectorId': detectorId,
      if (failedResourcesCount != null)
        'failedResourcesCount': failedResourcesCount,
      if (resourceArn != null) 'resourceArn': resourceArn,
      if (resourceType != null) 'resourceType': resourceType.value,
      if (scanCategory != null) 'scanCategory': scanCategory.value,
      if (scanCompletedAt != null)
        'scanCompletedAt': unixTimestampToJson(scanCompletedAt),
      if (scanConfiguration != null) 'scanConfiguration': scanConfiguration,
      if (scanId != null) 'scanId': scanId,
      if (scanResultDetails != null) 'scanResultDetails': scanResultDetails,
      if (scanStartedAt != null)
        'scanStartedAt': unixTimestampToJson(scanStartedAt),
      if (scanStatus != null) 'scanStatus': scanStatus.value,
      if (scanStatusReason != null) 'scanStatusReason': scanStatusReason.value,
      if (scanType != null) 'scanType': scanType.value,
      if (scannedResources != null) 'scannedResources': scannedResources,
      if (scannedResourcesCount != null)
        'scannedResourcesCount': scannedResourcesCount,
      if (skippedResourcesCount != null)
        'skippedResourcesCount': skippedResourcesCount,
    };
  }
}

/// @nodoc
class GetMalwareScanSettingsResponse {
  /// An enum value representing possible snapshot preservation settings.
  final EbsSnapshotPreservation? ebsSnapshotPreservation;

  /// Represents the criteria to be used in the filter for scanning resources.
  final ScanResourceCriteria? scanResourceCriteria;

  GetMalwareScanSettingsResponse({
    this.ebsSnapshotPreservation,
    this.scanResourceCriteria,
  });

  factory GetMalwareScanSettingsResponse.fromJson(Map<String, dynamic> json) {
    return GetMalwareScanSettingsResponse(
      ebsSnapshotPreservation: (json['ebsSnapshotPreservation'] as String?)
          ?.let(EbsSnapshotPreservation.fromString),
      scanResourceCriteria: json['scanResourceCriteria'] != null
          ? ScanResourceCriteria.fromJson(
              json['scanResourceCriteria'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final ebsSnapshotPreservation = this.ebsSnapshotPreservation;
    final scanResourceCriteria = this.scanResourceCriteria;
    return {
      if (ebsSnapshotPreservation != null)
        'ebsSnapshotPreservation': ebsSnapshotPreservation.value,
      if (scanResourceCriteria != null)
        'scanResourceCriteria': scanResourceCriteria,
    };
  }
}

/// @nodoc
class GetMasterAccountResponse {
  /// The administrator account details.
  final Master master;

  GetMasterAccountResponse({
    required this.master,
  });

  factory GetMasterAccountResponse.fromJson(Map<String, dynamic> json) {
    return GetMasterAccountResponse(
      master: Master.fromJson((json['master'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final master = this.master;
    return {
      'master': master,
    };
  }
}

/// @nodoc
class GetMemberDetectorsResponse {
  /// An object that describes which data sources are enabled for a member
  /// account.
  final List<MemberDataSourceConfiguration> memberDataSourceConfigurations;

  /// A list of member account IDs that were unable to be processed along with an
  /// explanation for why they were not processed.
  final List<UnprocessedAccount> unprocessedAccounts;

  GetMemberDetectorsResponse({
    required this.memberDataSourceConfigurations,
    required this.unprocessedAccounts,
  });

  factory GetMemberDetectorsResponse.fromJson(Map<String, dynamic> json) {
    return GetMemberDetectorsResponse(
      memberDataSourceConfigurations: ((json['members'] as List?) ?? const [])
          .nonNulls
          .map((e) =>
              MemberDataSourceConfiguration.fromJson(e as Map<String, dynamic>))
          .toList(),
      unprocessedAccounts: ((json['unprocessedAccounts'] as List?) ?? const [])
          .nonNulls
          .map((e) => UnprocessedAccount.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final memberDataSourceConfigurations = this.memberDataSourceConfigurations;
    final unprocessedAccounts = this.unprocessedAccounts;
    return {
      'members': memberDataSourceConfigurations,
      'unprocessedAccounts': unprocessedAccounts,
    };
  }
}

/// @nodoc
class GetMembersResponse {
  /// A list of members.
  final List<Member> members;

  /// A list of objects that contain the unprocessed account and a result string
  /// that explains why it was unprocessed.
  final List<UnprocessedAccount> unprocessedAccounts;

  GetMembersResponse({
    required this.members,
    required this.unprocessedAccounts,
  });

  factory GetMembersResponse.fromJson(Map<String, dynamic> json) {
    return GetMembersResponse(
      members: ((json['members'] as List?) ?? const [])
          .nonNulls
          .map((e) => Member.fromJson(e as Map<String, dynamic>))
          .toList(),
      unprocessedAccounts: ((json['unprocessedAccounts'] as List?) ?? const [])
          .nonNulls
          .map((e) => UnprocessedAccount.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final members = this.members;
    final unprocessedAccounts = this.unprocessedAccounts;
    return {
      'members': members,
      'unprocessedAccounts': unprocessedAccounts,
    };
  }
}

/// @nodoc
class GetOrganizationStatisticsResponse {
  /// Information about the statistics report for your organization.
  final OrganizationDetails? organizationDetails;

  GetOrganizationStatisticsResponse({
    this.organizationDetails,
  });

  factory GetOrganizationStatisticsResponse.fromJson(
      Map<String, dynamic> json) {
    return GetOrganizationStatisticsResponse(
      organizationDetails: json['organizationDetails'] != null
          ? OrganizationDetails.fromJson(
              json['organizationDetails'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final organizationDetails = this.organizationDetails;
    return {
      if (organizationDetails != null)
        'organizationDetails': organizationDetails,
    };
  }
}

/// @nodoc
class GetRemainingFreeTrialDaysResponse {
  /// The member accounts which were included in a request and were processed
  /// successfully.
  final List<AccountFreeTrialInfo>? accounts;

  /// The member account that was included in a request but for which the request
  /// could not be processed.
  final List<UnprocessedAccount>? unprocessedAccounts;

  GetRemainingFreeTrialDaysResponse({
    this.accounts,
    this.unprocessedAccounts,
  });

  factory GetRemainingFreeTrialDaysResponse.fromJson(
      Map<String, dynamic> json) {
    return GetRemainingFreeTrialDaysResponse(
      accounts: (json['accounts'] as List?)
          ?.nonNulls
          .map((e) => AccountFreeTrialInfo.fromJson(e as Map<String, dynamic>))
          .toList(),
      unprocessedAccounts: (json['unprocessedAccounts'] as List?)
          ?.nonNulls
          .map((e) => UnprocessedAccount.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final accounts = this.accounts;
    final unprocessedAccounts = this.unprocessedAccounts;
    return {
      if (accounts != null) 'accounts': accounts,
      if (unprocessedAccounts != null)
        'unprocessedAccounts': unprocessedAccounts,
    };
  }
}

/// @nodoc
class GetThreatEntitySetResponse {
  /// The format of the file that contains the threat entity set.
  final ThreatEntitySetFormat format;

  /// The URI of the file that contains the threat entity set.
  final String location;

  /// The name of the threat entity set associated with the specified
  /// <code>threatEntitySetId</code>.
  final String name;

  /// The status of the associated threat entity set.
  final ThreatEntitySetStatus status;

  /// The timestamp when the associated threat entity set was created.
  final DateTime? createdAt;

  /// The error details when the status is shown as <code>ERROR</code>.
  final String? errorDetails;

  /// The Amazon Web Services account ID that owns the Amazon S3 bucket specified
  /// in the <b>location</b> parameter.
  final String? expectedBucketOwner;

  /// The tags associated with the threat entity set resource.
  final Map<String, String>? tags;

  /// The timestamp when the associated threat entity set was updated.
  final DateTime? updatedAt;

  GetThreatEntitySetResponse({
    required this.format,
    required this.location,
    required this.name,
    required this.status,
    this.createdAt,
    this.errorDetails,
    this.expectedBucketOwner,
    this.tags,
    this.updatedAt,
  });

  factory GetThreatEntitySetResponse.fromJson(Map<String, dynamic> json) {
    return GetThreatEntitySetResponse(
      format:
          ThreatEntitySetFormat.fromString((json['format'] as String?) ?? ''),
      location: (json['location'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      status:
          ThreatEntitySetStatus.fromString((json['status'] as String?) ?? ''),
      createdAt: timeStampFromJson(json['createdAt']),
      errorDetails: json['errorDetails'] as String?,
      expectedBucketOwner: json['expectedBucketOwner'] as String?,
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      updatedAt: timeStampFromJson(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final format = this.format;
    final location = this.location;
    final name = this.name;
    final status = this.status;
    final createdAt = this.createdAt;
    final errorDetails = this.errorDetails;
    final expectedBucketOwner = this.expectedBucketOwner;
    final tags = this.tags;
    final updatedAt = this.updatedAt;
    return {
      'format': format.value,
      'location': location,
      'name': name,
      'status': status.value,
      if (createdAt != null) 'createdAt': unixTimestampToJson(createdAt),
      if (errorDetails != null) 'errorDetails': errorDetails,
      if (expectedBucketOwner != null)
        'expectedBucketOwner': expectedBucketOwner,
      if (tags != null) 'tags': tags,
      if (updatedAt != null) 'updatedAt': unixTimestampToJson(updatedAt),
    };
  }
}

/// @nodoc
class GetThreatIntelSetResponse {
  /// The format of the threatIntelSet.
  final ThreatIntelSetFormat format;

  /// The URI of the file that contains the ThreatIntelSet.
  final String location;

  /// A user-friendly ThreatIntelSet name displayed in all findings that are
  /// generated by activity that involves IP addresses included in this
  /// ThreatIntelSet.
  final String name;

  /// The status of threatIntelSet file uploaded.
  final ThreatIntelSetStatus status;

  /// The Amazon Web Services account ID that owns the Amazon S3 bucket specified
  /// in the <b>location</b> parameter. This field appears in the response only if
  /// it was provided during ThreatIntelSet creation or update.
  final String? expectedBucketOwner;

  /// The tags of the threat list resource.
  final Map<String, String>? tags;

  GetThreatIntelSetResponse({
    required this.format,
    required this.location,
    required this.name,
    required this.status,
    this.expectedBucketOwner,
    this.tags,
  });

  factory GetThreatIntelSetResponse.fromJson(Map<String, dynamic> json) {
    return GetThreatIntelSetResponse(
      format:
          ThreatIntelSetFormat.fromString((json['format'] as String?) ?? ''),
      location: (json['location'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      status:
          ThreatIntelSetStatus.fromString((json['status'] as String?) ?? ''),
      expectedBucketOwner: json['expectedBucketOwner'] as String?,
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final format = this.format;
    final location = this.location;
    final name = this.name;
    final status = this.status;
    final expectedBucketOwner = this.expectedBucketOwner;
    final tags = this.tags;
    return {
      'format': format.value,
      'location': location,
      'name': name,
      'status': status.value,
      if (expectedBucketOwner != null)
        'expectedBucketOwner': expectedBucketOwner,
      if (tags != null) 'tags': tags,
    };
  }
}

/// @nodoc
class GetTrustedEntitySetResponse {
  /// The format of the file that contains the trusted entity set.
  final TrustedEntitySetFormat format;

  /// The URI of the file that contains the trusted entity set.
  final String location;

  /// The name of the threat entity set associated with the specified
  /// <code>trustedEntitySetId</code>.
  final String name;

  /// The status of the associated trusted entity set.
  final TrustedEntitySetStatus status;

  /// The timestamp when the associated trusted entity set was created.
  final DateTime? createdAt;

  /// The error details when the status is shown as <code>ERROR</code>.
  final String? errorDetails;

  /// The Amazon Web Services account ID that owns the Amazon S3 bucket specified
  /// in the <b>location</b> parameter.
  final String? expectedBucketOwner;

  /// The tags associated with trusted entity set resource.
  final Map<String, String>? tags;

  /// The timestamp when the associated trusted entity set was updated.
  final DateTime? updatedAt;

  GetTrustedEntitySetResponse({
    required this.format,
    required this.location,
    required this.name,
    required this.status,
    this.createdAt,
    this.errorDetails,
    this.expectedBucketOwner,
    this.tags,
    this.updatedAt,
  });

  factory GetTrustedEntitySetResponse.fromJson(Map<String, dynamic> json) {
    return GetTrustedEntitySetResponse(
      format:
          TrustedEntitySetFormat.fromString((json['format'] as String?) ?? ''),
      location: (json['location'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      status:
          TrustedEntitySetStatus.fromString((json['status'] as String?) ?? ''),
      createdAt: timeStampFromJson(json['createdAt']),
      errorDetails: json['errorDetails'] as String?,
      expectedBucketOwner: json['expectedBucketOwner'] as String?,
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      updatedAt: timeStampFromJson(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final format = this.format;
    final location = this.location;
    final name = this.name;
    final status = this.status;
    final createdAt = this.createdAt;
    final errorDetails = this.errorDetails;
    final expectedBucketOwner = this.expectedBucketOwner;
    final tags = this.tags;
    final updatedAt = this.updatedAt;
    return {
      'format': format.value,
      'location': location,
      'name': name,
      'status': status.value,
      if (createdAt != null) 'createdAt': unixTimestampToJson(createdAt),
      if (errorDetails != null) 'errorDetails': errorDetails,
      if (expectedBucketOwner != null)
        'expectedBucketOwner': expectedBucketOwner,
      if (tags != null) 'tags': tags,
      if (updatedAt != null) 'updatedAt': unixTimestampToJson(updatedAt),
    };
  }
}

/// @nodoc
class GetUsageStatisticsResponse {
  /// The pagination parameter to be used on the next list operation to retrieve
  /// more items.
  final String? nextToken;

  /// The usage statistics object. If a UsageStatisticType was provided, the
  /// objects representing other types will be null.
  final UsageStatistics? usageStatistics;

  GetUsageStatisticsResponse({
    this.nextToken,
    this.usageStatistics,
  });

  factory GetUsageStatisticsResponse.fromJson(Map<String, dynamic> json) {
    return GetUsageStatisticsResponse(
      nextToken: json['nextToken'] as String?,
      usageStatistics: json['usageStatistics'] != null
          ? UsageStatistics.fromJson(
              json['usageStatistics'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final usageStatistics = this.usageStatistics;
    return {
      if (nextToken != null) 'nextToken': nextToken,
      if (usageStatistics != null) 'usageStatistics': usageStatistics,
    };
  }
}

/// @nodoc
class InviteMembersResponse {
  /// A list of objects that contain the unprocessed account and a result string
  /// that explains why it was unprocessed.
  final List<UnprocessedAccount> unprocessedAccounts;

  InviteMembersResponse({
    required this.unprocessedAccounts,
  });

  factory InviteMembersResponse.fromJson(Map<String, dynamic> json) {
    return InviteMembersResponse(
      unprocessedAccounts: ((json['unprocessedAccounts'] as List?) ?? const [])
          .nonNulls
          .map((e) => UnprocessedAccount.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final unprocessedAccounts = this.unprocessedAccounts;
    return {
      'unprocessedAccounts': unprocessedAccounts,
    };
  }
}

/// @nodoc
class ListCoverageResponse {
  /// A list of resources and their attributes providing cluster details.
  final List<CoverageResource> resources;

  /// The pagination parameter to be used on the next list operation to retrieve
  /// more items.
  final String? nextToken;

  ListCoverageResponse({
    required this.resources,
    this.nextToken,
  });

  factory ListCoverageResponse.fromJson(Map<String, dynamic> json) {
    return ListCoverageResponse(
      resources: ((json['resources'] as List?) ?? const [])
          .nonNulls
          .map((e) => CoverageResource.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final resources = this.resources;
    final nextToken = this.nextToken;
    return {
      'resources': resources,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListDetectorsResponse {
  /// A list of detector IDs.
  final List<String> detectorIds;

  /// The pagination parameter to be used on the next list operation to retrieve
  /// more items.
  final String? nextToken;

  ListDetectorsResponse({
    required this.detectorIds,
    this.nextToken,
  });

  factory ListDetectorsResponse.fromJson(Map<String, dynamic> json) {
    return ListDetectorsResponse(
      detectorIds: ((json['detectorIds'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final detectorIds = this.detectorIds;
    final nextToken = this.nextToken;
    return {
      'detectorIds': detectorIds,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListFiltersResponse {
  /// A list of filter names.
  final List<String> filterNames;

  /// The pagination parameter to be used on the next list operation to retrieve
  /// more items.
  final String? nextToken;

  ListFiltersResponse({
    required this.filterNames,
    this.nextToken,
  });

  factory ListFiltersResponse.fromJson(Map<String, dynamic> json) {
    return ListFiltersResponse(
      filterNames: ((json['filterNames'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final filterNames = this.filterNames;
    final nextToken = this.nextToken;
    return {
      'filterNames': filterNames,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListFindingsResponse {
  /// The IDs of the findings that you're listing.
  final List<String> findingIds;

  /// The pagination parameter to be used on the next list operation to retrieve
  /// more items.
  final String? nextToken;

  ListFindingsResponse({
    required this.findingIds,
    this.nextToken,
  });

  factory ListFindingsResponse.fromJson(Map<String, dynamic> json) {
    return ListFindingsResponse(
      findingIds: ((json['findingIds'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final findingIds = this.findingIds;
    final nextToken = this.nextToken;
    return {
      'findingIds': findingIds,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListInvestigationsResponse {
  /// A list of investigation summaries associated with the specified detector.
  final List<InvestigationSummary> investigations;

  /// The pagination parameter to be used on the next list operation to retrieve
  /// more items.
  final String? nextToken;

  ListInvestigationsResponse({
    required this.investigations,
    this.nextToken,
  });

  factory ListInvestigationsResponse.fromJson(Map<String, dynamic> json) {
    return ListInvestigationsResponse(
      investigations: ((json['investigations'] as List?) ?? const [])
          .nonNulls
          .map((e) => InvestigationSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final investigations = this.investigations;
    final nextToken = this.nextToken;
    return {
      'investigations': investigations,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListInvitationsResponse {
  /// A list of invitation descriptions.
  final List<Invitation>? invitations;

  /// The pagination parameter to be used on the next list operation to retrieve
  /// more items.
  final String? nextToken;

  ListInvitationsResponse({
    this.invitations,
    this.nextToken,
  });

  factory ListInvitationsResponse.fromJson(Map<String, dynamic> json) {
    return ListInvitationsResponse(
      invitations: (json['invitations'] as List?)
          ?.nonNulls
          .map((e) => Invitation.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final invitations = this.invitations;
    final nextToken = this.nextToken;
    return {
      if (invitations != null) 'invitations': invitations,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListIPSetsResponse {
  /// The IDs of the IPSet resources.
  final List<String> ipSetIds;

  /// The pagination parameter to be used on the next list operation to retrieve
  /// more items.
  final String? nextToken;

  ListIPSetsResponse({
    required this.ipSetIds,
    this.nextToken,
  });

  factory ListIPSetsResponse.fromJson(Map<String, dynamic> json) {
    return ListIPSetsResponse(
      ipSetIds: ((json['ipSetIds'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final ipSetIds = this.ipSetIds;
    final nextToken = this.nextToken;
    return {
      'ipSetIds': ipSetIds,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListMalwareProtectionPlansResponse {
  /// A list of unique identifiers associated with each Malware Protection plan.
  final List<MalwareProtectionPlanSummary>? malwareProtectionPlans;

  /// You can use this parameter when paginating results. Set the value of this
  /// parameter to null on your first call to the list action. For subsequent
  /// calls to the action, fill nextToken in the request with the value of
  /// <code>NextToken</code> from the previous response to continue listing data.
  final String? nextToken;

  ListMalwareProtectionPlansResponse({
    this.malwareProtectionPlans,
    this.nextToken,
  });

  factory ListMalwareProtectionPlansResponse.fromJson(
      Map<String, dynamic> json) {
    return ListMalwareProtectionPlansResponse(
      malwareProtectionPlans: (json['malwareProtectionPlans'] as List?)
          ?.nonNulls
          .map((e) =>
              MalwareProtectionPlanSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final malwareProtectionPlans = this.malwareProtectionPlans;
    final nextToken = this.nextToken;
    return {
      if (malwareProtectionPlans != null)
        'malwareProtectionPlans': malwareProtectionPlans,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListMalwareScansResponse {
  /// The list of malware scans associated with the provided input parameters.
  final List<MalwareScan> scans;

  /// The pagination parameter to be used on the next list operation to retrieve
  /// more scans.
  final String? nextToken;

  ListMalwareScansResponse({
    required this.scans,
    this.nextToken,
  });

  factory ListMalwareScansResponse.fromJson(Map<String, dynamic> json) {
    return ListMalwareScansResponse(
      scans: ((json['scans'] as List?) ?? const [])
          .nonNulls
          .map((e) => MalwareScan.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final scans = this.scans;
    final nextToken = this.nextToken;
    return {
      'scans': scans,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListMembersResponse {
  /// A list of members.
  /// <note>
  /// The values for <code>email</code> and <code>invitedAt</code> are available
  /// only if the member accounts are added by invitation.
  /// </note>
  final List<Member>? members;

  /// The pagination parameter to be used on the next list operation to retrieve
  /// more items.
  final String? nextToken;

  ListMembersResponse({
    this.members,
    this.nextToken,
  });

  factory ListMembersResponse.fromJson(Map<String, dynamic> json) {
    return ListMembersResponse(
      members: (json['members'] as List?)
          ?.nonNulls
          .map((e) => Member.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final members = this.members;
    final nextToken = this.nextToken;
    return {
      if (members != null) 'members': members,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListOrganizationAdminAccountsResponse {
  /// A list of accounts configured as GuardDuty delegated administrators.
  final List<AdminAccount>? adminAccounts;

  /// The pagination parameter to be used on the next list operation to retrieve
  /// more items.
  final String? nextToken;

  ListOrganizationAdminAccountsResponse({
    this.adminAccounts,
    this.nextToken,
  });

  factory ListOrganizationAdminAccountsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListOrganizationAdminAccountsResponse(
      adminAccounts: (json['adminAccounts'] as List?)
          ?.nonNulls
          .map((e) => AdminAccount.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final adminAccounts = this.adminAccounts;
    final nextToken = this.nextToken;
    return {
      if (adminAccounts != null) 'adminAccounts': adminAccounts,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListPublishingDestinationsResponse {
  /// A <code>Destinations</code> object that includes information about each
  /// publishing destination returned.
  final List<Destination> destinations;

  /// A token to use for paginating results that are returned in the response. Set
  /// the value of this parameter to null for the first request to a list action.
  /// For subsequent calls, use the <code>NextToken</code> value returned from the
  /// previous request to continue listing results after the first page.
  final String? nextToken;

  ListPublishingDestinationsResponse({
    required this.destinations,
    this.nextToken,
  });

  factory ListPublishingDestinationsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListPublishingDestinationsResponse(
      destinations: ((json['destinations'] as List?) ?? const [])
          .nonNulls
          .map((e) => Destination.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final destinations = this.destinations;
    final nextToken = this.nextToken;
    return {
      'destinations': destinations,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListTagsForResourceResponse {
  /// The tags associated with the resource.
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
class ListThreatEntitySetsResponse {
  /// The IDs of the threat entity set resources.
  final List<String> threatEntitySetIds;

  /// The pagination parameter to be used on the next list operation to retrieve
  /// more items.
  final String? nextToken;

  ListThreatEntitySetsResponse({
    required this.threatEntitySetIds,
    this.nextToken,
  });

  factory ListThreatEntitySetsResponse.fromJson(Map<String, dynamic> json) {
    return ListThreatEntitySetsResponse(
      threatEntitySetIds: ((json['threatEntitySetIds'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final threatEntitySetIds = this.threatEntitySetIds;
    final nextToken = this.nextToken;
    return {
      'threatEntitySetIds': threatEntitySetIds,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListThreatIntelSetsResponse {
  /// The IDs of the ThreatIntelSet resources.
  final List<String> threatIntelSetIds;

  /// The pagination parameter to be used on the next list operation to retrieve
  /// more items.
  final String? nextToken;

  ListThreatIntelSetsResponse({
    required this.threatIntelSetIds,
    this.nextToken,
  });

  factory ListThreatIntelSetsResponse.fromJson(Map<String, dynamic> json) {
    return ListThreatIntelSetsResponse(
      threatIntelSetIds: ((json['threatIntelSetIds'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final threatIntelSetIds = this.threatIntelSetIds;
    final nextToken = this.nextToken;
    return {
      'threatIntelSetIds': threatIntelSetIds,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListTrustedEntitySetsResponse {
  /// The IDs of the trusted entity set resources.
  final List<String> trustedEntitySetIds;

  /// The pagination parameter to be used on the next list operation to retrieve
  /// more items.
  final String? nextToken;

  ListTrustedEntitySetsResponse({
    required this.trustedEntitySetIds,
    this.nextToken,
  });

  factory ListTrustedEntitySetsResponse.fromJson(Map<String, dynamic> json) {
    return ListTrustedEntitySetsResponse(
      trustedEntitySetIds: ((json['trustedEntitySetIds'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final trustedEntitySetIds = this.trustedEntitySetIds;
    final nextToken = this.nextToken;
    return {
      'trustedEntitySetIds': trustedEntitySetIds,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class SendObjectMalwareScanResponse {
  SendObjectMalwareScanResponse();

  factory SendObjectMalwareScanResponse.fromJson(Map<String, dynamic> _) {
    return SendObjectMalwareScanResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class StartMalwareScanResponse {
  /// A unique identifier that gets generated when you invoke the API without any
  /// error. Each malware scan has a corresponding scan ID. Using this scan ID,
  /// you can monitor the status of your malware scan.
  final String? scanId;

  StartMalwareScanResponse({
    this.scanId,
  });

  factory StartMalwareScanResponse.fromJson(Map<String, dynamic> json) {
    return StartMalwareScanResponse(
      scanId: json['scanId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final scanId = this.scanId;
    return {
      if (scanId != null) 'scanId': scanId,
    };
  }
}

/// @nodoc
class StartMonitoringMembersResponse {
  /// A list of objects that contain the unprocessed account and a result string
  /// that explains why it was unprocessed.
  final List<UnprocessedAccount> unprocessedAccounts;

  StartMonitoringMembersResponse({
    required this.unprocessedAccounts,
  });

  factory StartMonitoringMembersResponse.fromJson(Map<String, dynamic> json) {
    return StartMonitoringMembersResponse(
      unprocessedAccounts: ((json['unprocessedAccounts'] as List?) ?? const [])
          .nonNulls
          .map((e) => UnprocessedAccount.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final unprocessedAccounts = this.unprocessedAccounts;
    return {
      'unprocessedAccounts': unprocessedAccounts,
    };
  }
}

/// @nodoc
class StopMonitoringMembersResponse {
  /// A list of objects that contain an accountId for each account that could not
  /// be processed, and a result string that indicates why the account was not
  /// processed.
  final List<UnprocessedAccount> unprocessedAccounts;

  StopMonitoringMembersResponse({
    required this.unprocessedAccounts,
  });

  factory StopMonitoringMembersResponse.fromJson(Map<String, dynamic> json) {
    return StopMonitoringMembersResponse(
      unprocessedAccounts: ((json['unprocessedAccounts'] as List?) ?? const [])
          .nonNulls
          .map((e) => UnprocessedAccount.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final unprocessedAccounts = this.unprocessedAccounts;
    return {
      'unprocessedAccounts': unprocessedAccounts,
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
class UnarchiveFindingsResponse {
  UnarchiveFindingsResponse();

  factory UnarchiveFindingsResponse.fromJson(Map<String, dynamic> _) {
    return UnarchiveFindingsResponse();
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
class UpdateDetectorResponse {
  UpdateDetectorResponse();

  factory UpdateDetectorResponse.fromJson(Map<String, dynamic> _) {
    return UpdateDetectorResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdateFilterResponse {
  /// The name of the filter.
  final String name;

  UpdateFilterResponse({
    required this.name,
  });

  factory UpdateFilterResponse.fromJson(Map<String, dynamic> json) {
    return UpdateFilterResponse(
      name: (json['name'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    return {
      'name': name,
    };
  }
}

/// @nodoc
class UpdateFindingsFeedbackResponse {
  UpdateFindingsFeedbackResponse();

  factory UpdateFindingsFeedbackResponse.fromJson(Map<String, dynamic> _) {
    return UpdateFindingsFeedbackResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdateIPSetResponse {
  UpdateIPSetResponse();

  factory UpdateIPSetResponse.fromJson(Map<String, dynamic> _) {
    return UpdateIPSetResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdateMalwareScanSettingsResponse {
  UpdateMalwareScanSettingsResponse();

  factory UpdateMalwareScanSettingsResponse.fromJson(Map<String, dynamic> _) {
    return UpdateMalwareScanSettingsResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdateMemberDetectorsResponse {
  /// A list of member account IDs that were unable to be processed along with an
  /// explanation for why they were not processed.
  final List<UnprocessedAccount> unprocessedAccounts;

  UpdateMemberDetectorsResponse({
    required this.unprocessedAccounts,
  });

  factory UpdateMemberDetectorsResponse.fromJson(Map<String, dynamic> json) {
    return UpdateMemberDetectorsResponse(
      unprocessedAccounts: ((json['unprocessedAccounts'] as List?) ?? const [])
          .nonNulls
          .map((e) => UnprocessedAccount.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final unprocessedAccounts = this.unprocessedAccounts;
    return {
      'unprocessedAccounts': unprocessedAccounts,
    };
  }
}

/// @nodoc
class UpdateOrganizationConfigurationResponse {
  UpdateOrganizationConfigurationResponse();

  factory UpdateOrganizationConfigurationResponse.fromJson(
      Map<String, dynamic> _) {
    return UpdateOrganizationConfigurationResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdatePublishingDestinationResponse {
  UpdatePublishingDestinationResponse();

  factory UpdatePublishingDestinationResponse.fromJson(Map<String, dynamic> _) {
    return UpdatePublishingDestinationResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdateThreatEntitySetResponse {
  UpdateThreatEntitySetResponse();

  factory UpdateThreatEntitySetResponse.fromJson(Map<String, dynamic> _) {
    return UpdateThreatEntitySetResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdateThreatIntelSetResponse {
  UpdateThreatIntelSetResponse();

  factory UpdateThreatIntelSetResponse.fromJson(Map<String, dynamic> _) {
    return UpdateThreatIntelSetResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdateTrustedEntitySetResponse {
  UpdateTrustedEntitySetResponse();

  factory UpdateTrustedEntitySetResponse.fromJson(Map<String, dynamic> _) {
    return UpdateTrustedEntitySetResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// Contains the Amazon Resource Name (ARN) of the resource to publish to, such
/// as an S3 bucket, and the ARN of the KMS key to use to encrypt published
/// findings.
///
/// @nodoc
class DestinationProperties {
  /// The ARN of the resource to publish to.
  ///
  /// To specify an S3 bucket folder use the following format:
  /// <code>arn:aws:s3:::DOC-EXAMPLE-BUCKET/myFolder/</code>
  final String? destinationArn;

  /// The ARN of the KMS key to use for encryption.
  final String? kmsKeyArn;

  DestinationProperties({
    this.destinationArn,
    this.kmsKeyArn,
  });

  factory DestinationProperties.fromJson(Map<String, dynamic> json) {
    return DestinationProperties(
      destinationArn: json['destinationArn'] as String?,
      kmsKeyArn: json['kmsKeyArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final destinationArn = this.destinationArn;
    final kmsKeyArn = this.kmsKeyArn;
    return {
      if (destinationArn != null) 'destinationArn': destinationArn,
      if (kmsKeyArn != null) 'kmsKeyArn': kmsKeyArn,
    };
  }
}

/// An object that contains information on which data sources will be configured
/// to be automatically enabled for new members within the organization.
///
/// @nodoc
class OrganizationDataSourceConfigurations {
  /// Describes the configuration of Kubernetes data sources for new members of
  /// the organization.
  final OrganizationKubernetesConfiguration? kubernetes;

  /// Describes the configuration of Malware Protection for new members of the
  /// organization.
  final OrganizationMalwareProtectionConfiguration? malwareProtection;

  /// Describes whether S3 data event logs are enabled for new members of the
  /// organization.
  final OrganizationS3LogsConfiguration? s3Logs;

  OrganizationDataSourceConfigurations({
    this.kubernetes,
    this.malwareProtection,
    this.s3Logs,
  });

  Map<String, dynamic> toJson() {
    final kubernetes = this.kubernetes;
    final malwareProtection = this.malwareProtection;
    final s3Logs = this.s3Logs;
    return {
      if (kubernetes != null) 'kubernetes': kubernetes,
      if (malwareProtection != null) 'malwareProtection': malwareProtection,
      if (s3Logs != null) 's3Logs': s3Logs,
    };
  }
}

/// @nodoc
class AutoEnableMembers {
  static const $new = AutoEnableMembers._('NEW');
  static const all = AutoEnableMembers._('ALL');
  static const none = AutoEnableMembers._('NONE');

  final String value;

  const AutoEnableMembers._(this.value);

  static const values = [$new, all, none];

  static AutoEnableMembers fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AutoEnableMembers._(value));

  @override
  bool operator ==(other) => other is AutoEnableMembers && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A list of features which will be configured for the organization.
///
/// @nodoc
class OrganizationFeatureConfiguration {
  /// The additional information that will be configured for the organization.
  final List<OrganizationAdditionalConfiguration>? additionalConfiguration;

  /// Describes the status of the feature that is configured for the member
  /// accounts within the organization. One of the following values is the status
  /// for the entire organization:
  ///
  /// <ul>
  /// <li>
  /// <code>NEW</code>: Indicates that when a new account joins the organization,
  /// they will have the feature enabled automatically.
  /// </li>
  /// <li>
  /// <code>ALL</code>: Indicates that all accounts in the organization have the
  /// feature enabled automatically. This includes <code>NEW</code> accounts that
  /// join the organization and accounts that may have been suspended or removed
  /// from the organization in GuardDuty.
  ///
  /// It may take up to 24 hours to update the configuration for all the member
  /// accounts.
  /// </li>
  /// <li>
  /// <code>NONE</code>: Indicates that the feature will not be automatically
  /// enabled for any account in the organization. The administrator must manage
  /// the feature for each account individually.
  /// </li>
  /// </ul>
  final OrgFeatureStatus? autoEnable;

  /// The name of the feature that will be configured for the organization.
  final OrgFeature? name;

  OrganizationFeatureConfiguration({
    this.additionalConfiguration,
    this.autoEnable,
    this.name,
  });

  Map<String, dynamic> toJson() {
    final additionalConfiguration = this.additionalConfiguration;
    final autoEnable = this.autoEnable;
    final name = this.name;
    return {
      if (additionalConfiguration != null)
        'additionalConfiguration': additionalConfiguration,
      if (autoEnable != null) 'autoEnable': autoEnable.value,
      if (name != null) 'name': name.value,
    };
  }
}

/// @nodoc
class OrgFeature {
  static const s3DataEvents = OrgFeature._('S3_DATA_EVENTS');
  static const eksAuditLogs = OrgFeature._('EKS_AUDIT_LOGS');
  static const ebsMalwareProtection = OrgFeature._('EBS_MALWARE_PROTECTION');
  static const rdsLoginEvents = OrgFeature._('RDS_LOGIN_EVENTS');
  static const lambdaNetworkLogs = OrgFeature._('LAMBDA_NETWORK_LOGS');
  static const eksRuntimeMonitoring = OrgFeature._('EKS_RUNTIME_MONITORING');
  static const runtimeMonitoring = OrgFeature._('RUNTIME_MONITORING');
  static const aiProtection = OrgFeature._('AI_PROTECTION');

  final String value;

  const OrgFeature._(this.value);

  static const values = [
    s3DataEvents,
    eksAuditLogs,
    ebsMalwareProtection,
    rdsLoginEvents,
    lambdaNetworkLogs,
    eksRuntimeMonitoring,
    runtimeMonitoring,
    aiProtection
  ];

  static OrgFeature fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => OrgFeature._(value));

  @override
  bool operator ==(other) => other is OrgFeature && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class OrgFeatureStatus {
  static const $new = OrgFeatureStatus._('NEW');
  static const none = OrgFeatureStatus._('NONE');
  static const all = OrgFeatureStatus._('ALL');

  final String value;

  const OrgFeatureStatus._(this.value);

  static const values = [$new, none, all];

  static OrgFeatureStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => OrgFeatureStatus._(value));

  @override
  bool operator ==(other) => other is OrgFeatureStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A list of additional configurations which will be configured for the
/// organization.
///
/// Additional configuration applies to only GuardDuty Runtime Monitoring
/// protection plan.
///
/// @nodoc
class OrganizationAdditionalConfiguration {
  /// The status of the additional configuration that will be configured for the
  /// organization. Use one of the following values to configure the feature
  /// status for the entire organization:
  ///
  /// <ul>
  /// <li>
  /// <code>NEW</code>: Indicates that when a new account joins the organization,
  /// they will have the additional configuration enabled automatically.
  /// </li>
  /// <li>
  /// <code>ALL</code>: Indicates that all accounts in the organization have the
  /// additional configuration enabled automatically. This includes
  /// <code>NEW</code> accounts that join the organization and accounts that may
  /// have been suspended or removed from the organization in GuardDuty.
  ///
  /// It may take up to 24 hours to update the configuration for all the member
  /// accounts.
  /// </li>
  /// <li>
  /// <code>NONE</code>: Indicates that the additional configuration will not be
  /// automatically enabled for any account in the organization. The administrator
  /// must manage the additional configuration for each account individually.
  /// </li>
  /// </ul>
  final OrgFeatureStatus? autoEnable;

  /// The name of the additional configuration that will be configured for the
  /// organization. These values are applicable to only Runtime Monitoring
  /// protection plan.
  final OrgFeatureAdditionalConfiguration? name;

  OrganizationAdditionalConfiguration({
    this.autoEnable,
    this.name,
  });

  Map<String, dynamic> toJson() {
    final autoEnable = this.autoEnable;
    final name = this.name;
    return {
      if (autoEnable != null) 'autoEnable': autoEnable.value,
      if (name != null) 'name': name.value,
    };
  }
}

/// @nodoc
class OrgFeatureAdditionalConfiguration {
  static const eksAddonManagement =
      OrgFeatureAdditionalConfiguration._('EKS_ADDON_MANAGEMENT');
  static const ecsFargateAgentManagement =
      OrgFeatureAdditionalConfiguration._('ECS_FARGATE_AGENT_MANAGEMENT');
  static const ec2AgentManagement =
      OrgFeatureAdditionalConfiguration._('EC2_AGENT_MANAGEMENT');

  final String value;

  const OrgFeatureAdditionalConfiguration._(this.value);

  static const values = [
    eksAddonManagement,
    ecsFargateAgentManagement,
    ec2AgentManagement
  ];

  static OrgFeatureAdditionalConfiguration fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => OrgFeatureAdditionalConfiguration._(value));

  @override
  bool operator ==(other) =>
      other is OrgFeatureAdditionalConfiguration && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes whether S3 data event logs will be automatically enabled for new
/// members of the organization.
///
/// @nodoc
class OrganizationS3LogsConfiguration {
  /// A value that contains information on whether S3 data event logs will be
  /// enabled automatically as a data source for the organization.
  final bool autoEnable;

  OrganizationS3LogsConfiguration({
    required this.autoEnable,
  });

  Map<String, dynamic> toJson() {
    final autoEnable = this.autoEnable;
    return {
      'autoEnable': autoEnable,
    };
  }
}

/// Organization-wide Kubernetes data sources configurations.
///
/// @nodoc
class OrganizationKubernetesConfiguration {
  /// Whether Kubernetes audit logs data source should be auto-enabled for new
  /// members joining the organization.
  final OrganizationKubernetesAuditLogsConfiguration auditLogs;

  OrganizationKubernetesConfiguration({
    required this.auditLogs,
  });

  Map<String, dynamic> toJson() {
    final auditLogs = this.auditLogs;
    return {
      'auditLogs': auditLogs,
    };
  }
}

/// Organization-wide Malware Protection configurations.
///
/// @nodoc
class OrganizationMalwareProtectionConfiguration {
  /// Whether Malware Protection for EC2 instances with findings should be
  /// auto-enabled for new members joining the organization.
  final OrganizationScanEc2InstanceWithFindings? scanEc2InstanceWithFindings;

  OrganizationMalwareProtectionConfiguration({
    this.scanEc2InstanceWithFindings,
  });

  Map<String, dynamic> toJson() {
    final scanEc2InstanceWithFindings = this.scanEc2InstanceWithFindings;
    return {
      if (scanEc2InstanceWithFindings != null)
        'scanEc2InstanceWithFindings': scanEc2InstanceWithFindings,
    };
  }
}

/// Organization-wide EC2 instances with findings scan configuration.
///
/// @nodoc
class OrganizationScanEc2InstanceWithFindings {
  /// Whether scanning EBS volumes should be auto-enabled for new members joining
  /// the organization.
  final OrganizationEbsVolumes? ebsVolumes;

  OrganizationScanEc2InstanceWithFindings({
    this.ebsVolumes,
  });

  Map<String, dynamic> toJson() {
    final ebsVolumes = this.ebsVolumes;
    return {
      if (ebsVolumes != null) 'ebsVolumes': ebsVolumes,
    };
  }
}

/// Organization-wide EBS volumes scan configuration.
///
/// @nodoc
class OrganizationEbsVolumes {
  /// Whether scanning EBS volumes should be auto-enabled for new members joining
  /// the organization.
  final bool? autoEnable;

  OrganizationEbsVolumes({
    this.autoEnable,
  });

  Map<String, dynamic> toJson() {
    final autoEnable = this.autoEnable;
    return {
      if (autoEnable != null) 'autoEnable': autoEnable,
    };
  }
}

/// Organization-wide Kubernetes audit logs configuration.
///
/// @nodoc
class OrganizationKubernetesAuditLogsConfiguration {
  /// A value that contains information on whether Kubernetes audit logs should be
  /// enabled automatically as a data source for the organization.
  final bool autoEnable;

  OrganizationKubernetesAuditLogsConfiguration({
    required this.autoEnable,
  });

  Map<String, dynamic> toJson() {
    final autoEnable = this.autoEnable;
    return {
      'autoEnable': autoEnable,
    };
  }
}

/// Contains information about the accounts that weren't processed.
///
/// @nodoc
class UnprocessedAccount {
  /// The Amazon Web Services account ID.
  final String accountId;

  /// A reason why the account hasn't been processed.
  final String result;

  UnprocessedAccount({
    required this.accountId,
    required this.result,
  });

  factory UnprocessedAccount.fromJson(Map<String, dynamic> json) {
    return UnprocessedAccount(
      accountId: (json['accountId'] as String?) ?? '',
      result: (json['result'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final accountId = this.accountId;
    final result = this.result;
    return {
      'accountId': accountId,
      'result': result,
    };
  }
}

/// Contains information about which data sources are enabled.
///
/// @nodoc
class DataSourceConfigurations {
  /// Describes whether any Kubernetes logs are enabled as data sources.
  final KubernetesConfiguration? kubernetes;

  /// Describes whether Malware Protection is enabled as a data source.
  final MalwareProtectionConfiguration? malwareProtection;

  /// Describes whether S3 data event logs are enabled as a data source.
  final S3LogsConfiguration? s3Logs;

  DataSourceConfigurations({
    this.kubernetes,
    this.malwareProtection,
    this.s3Logs,
  });

  Map<String, dynamic> toJson() {
    final kubernetes = this.kubernetes;
    final malwareProtection = this.malwareProtection;
    final s3Logs = this.s3Logs;
    return {
      if (kubernetes != null) 'kubernetes': kubernetes,
      if (malwareProtection != null) 'malwareProtection': malwareProtection,
      if (s3Logs != null) 's3Logs': s3Logs,
    };
  }
}

/// Contains information about the features for the member account.
///
/// @nodoc
class MemberFeaturesConfiguration {
  /// Additional configuration of the feature for the member account.
  final List<MemberAdditionalConfiguration>? additionalConfiguration;

  /// The name of the feature.
  final OrgFeature? name;

  /// The status of the feature.
  final FeatureStatus? status;

  MemberFeaturesConfiguration({
    this.additionalConfiguration,
    this.name,
    this.status,
  });

  Map<String, dynamic> toJson() {
    final additionalConfiguration = this.additionalConfiguration;
    final name = this.name;
    final status = this.status;
    return {
      if (additionalConfiguration != null)
        'additionalConfiguration': additionalConfiguration,
      if (name != null) 'name': name.value,
      if (status != null) 'status': status.value,
    };
  }
}

/// @nodoc
class FeatureStatus {
  static const enabled = FeatureStatus._('ENABLED');
  static const disabled = FeatureStatus._('DISABLED');

  final String value;

  const FeatureStatus._(this.value);

  static const values = [enabled, disabled];

  static FeatureStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => FeatureStatus._(value));

  @override
  bool operator ==(other) => other is FeatureStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information about the additional configuration for the member account.
///
/// @nodoc
class MemberAdditionalConfiguration {
  /// Name of the additional configuration.
  final OrgFeatureAdditionalConfiguration? name;

  /// Status of the additional configuration.
  final FeatureStatus? status;

  MemberAdditionalConfiguration({
    this.name,
    this.status,
  });

  Map<String, dynamic> toJson() {
    final name = this.name;
    final status = this.status;
    return {
      if (name != null) 'name': name.value,
      if (status != null) 'status': status.value,
    };
  }
}

/// Describes whether S3 data event logs will be enabled as a data source.
///
/// @nodoc
class S3LogsConfiguration {
  /// The status of S3 data event logs as a data source.
  final bool enable;

  S3LogsConfiguration({
    required this.enable,
  });

  Map<String, dynamic> toJson() {
    final enable = this.enable;
    return {
      'enable': enable,
    };
  }
}

/// Describes whether any Kubernetes data sources are enabled.
///
/// @nodoc
class KubernetesConfiguration {
  /// The status of Kubernetes audit logs as a data source.
  final KubernetesAuditLogsConfiguration auditLogs;

  KubernetesConfiguration({
    required this.auditLogs,
  });

  Map<String, dynamic> toJson() {
    final auditLogs = this.auditLogs;
    return {
      'auditLogs': auditLogs,
    };
  }
}

/// Describes whether Malware Protection will be enabled as a data source.
///
/// @nodoc
class MalwareProtectionConfiguration {
  /// Describes the configuration of Malware Protection for EC2 instances with
  /// findings.
  final ScanEc2InstanceWithFindings? scanEc2InstanceWithFindings;

  MalwareProtectionConfiguration({
    this.scanEc2InstanceWithFindings,
  });

  Map<String, dynamic> toJson() {
    final scanEc2InstanceWithFindings = this.scanEc2InstanceWithFindings;
    return {
      if (scanEc2InstanceWithFindings != null)
        'scanEc2InstanceWithFindings': scanEc2InstanceWithFindings,
    };
  }
}

/// Describes whether Malware Protection for EC2 instances with findings will be
/// enabled as a data source.
///
/// @nodoc
class ScanEc2InstanceWithFindings {
  /// Describes the configuration for scanning EBS volumes as data source.
  final bool? ebsVolumes;

  ScanEc2InstanceWithFindings({
    this.ebsVolumes,
  });

  Map<String, dynamic> toJson() {
    final ebsVolumes = this.ebsVolumes;
    return {
      if (ebsVolumes != null) 'ebsVolumes': ebsVolumes,
    };
  }
}

/// Describes whether Kubernetes audit logs are enabled as a data source.
///
/// @nodoc
class KubernetesAuditLogsConfiguration {
  /// The status of Kubernetes audit logs as a data source.
  final bool enable;

  KubernetesAuditLogsConfiguration({
    required this.enable,
  });

  Map<String, dynamic> toJson() {
    final enable = this.enable;
    return {
      'enable': enable,
    };
  }
}

/// Contains information about criteria used to filter resources before
/// triggering malware scan.
///
/// @nodoc
class ScanResourceCriteria {
  /// Represents condition that when matched will prevent a malware scan for a
  /// certain resource.
  final Map<ScanCriterionKey, ScanCondition>? exclude;

  /// Represents condition that when matched will allow a malware scan for a
  /// certain resource.
  final Map<ScanCriterionKey, ScanCondition>? include;

  ScanResourceCriteria({
    this.exclude,
    this.include,
  });

  factory ScanResourceCriteria.fromJson(Map<String, dynamic> json) {
    return ScanResourceCriteria(
      exclude: (json['exclude'] as Map<String, dynamic>?)?.map((k, e) =>
          MapEntry(ScanCriterionKey.fromString(k),
              ScanCondition.fromJson(e as Map<String, dynamic>))),
      include: (json['include'] as Map<String, dynamic>?)?.map((k, e) =>
          MapEntry(ScanCriterionKey.fromString(k),
              ScanCondition.fromJson(e as Map<String, dynamic>))),
    );
  }

  Map<String, dynamic> toJson() {
    final exclude = this.exclude;
    final include = this.include;
    return {
      if (exclude != null)
        'exclude': exclude.map((k, e) => MapEntry(k.value, e)),
      if (include != null)
        'include': include.map((k, e) => MapEntry(k.value, e)),
    };
  }
}

/// @nodoc
class EbsSnapshotPreservation {
  static const noRetention = EbsSnapshotPreservation._('NO_RETENTION');
  static const retentionWithFinding =
      EbsSnapshotPreservation._('RETENTION_WITH_FINDING');

  final String value;

  const EbsSnapshotPreservation._(this.value);

  static const values = [noRetention, retentionWithFinding];

  static EbsSnapshotPreservation fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => EbsSnapshotPreservation._(value));

  @override
  bool operator ==(other) =>
      other is EbsSnapshotPreservation && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// An enum value representing possible resource properties to match with given
/// scan condition.
///
/// @nodoc
class ScanCriterionKey {
  static const ec2InstanceTag = ScanCriterionKey._('EC2_INSTANCE_TAG');

  final String value;

  const ScanCriterionKey._(this.value);

  static const values = [ec2InstanceTag];

  static ScanCriterionKey fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ScanCriterionKey._(value));

  @override
  bool operator ==(other) => other is ScanCriterionKey && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the condition.
///
/// @nodoc
class ScanCondition {
  /// Represents an <i>mapEqual</i> <b/> condition to be applied to a single field
  /// when triggering for malware scan.
  final List<ScanConditionPair> mapEquals;

  ScanCondition({
    required this.mapEquals,
  });

  factory ScanCondition.fromJson(Map<String, dynamic> json) {
    return ScanCondition(
      mapEquals: ((json['mapEquals'] as List?) ?? const [])
          .nonNulls
          .map((e) => ScanConditionPair.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final mapEquals = this.mapEquals;
    return {
      'mapEquals': mapEquals,
    };
  }
}

/// Represents the <code>key:value</code> pair to be matched against given
/// resource property.
///
/// @nodoc
class ScanConditionPair {
  /// Represents the <b>key</b> in the map condition.
  final String key;

  /// Represents optional <b>value</b> in the map condition. If not specified,
  /// only the <b>key</b> will be matched.
  final String? value;

  ScanConditionPair({
    required this.key,
    this.value,
  });

  factory ScanConditionPair.fromJson(Map<String, dynamic> json) {
    return ScanConditionPair(
      key: (json['key'] as String?) ?? '',
      value: json['value'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final key = this.key;
    final value = this.value;
    return {
      'key': key,
      if (value != null) 'value': value,
    };
  }
}

/// Information about whether the tags will be added to the S3 object after
/// scanning.
///
/// @nodoc
class MalwareProtectionPlanActions {
  /// Indicates whether the scanned S3 object will have tags about the scan
  /// result.
  final MalwareProtectionPlanTaggingAction? tagging;

  MalwareProtectionPlanActions({
    this.tagging,
  });

  factory MalwareProtectionPlanActions.fromJson(Map<String, dynamic> json) {
    return MalwareProtectionPlanActions(
      tagging: json['tagging'] != null
          ? MalwareProtectionPlanTaggingAction.fromJson(
              json['tagging'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final tagging = this.tagging;
    return {
      if (tagging != null) 'tagging': tagging,
    };
  }
}

/// Information about the protected resource that is associated with the created
/// Malware Protection plan. Presently, <code>S3Bucket</code> is the only
/// supported protected resource.
///
/// @nodoc
class UpdateProtectedResource {
  /// Information about the protected S3 bucket resource.
  final UpdateS3BucketResource? s3Bucket;

  UpdateProtectedResource({
    this.s3Bucket,
  });

  Map<String, dynamic> toJson() {
    final s3Bucket = this.s3Bucket;
    return {
      if (s3Bucket != null) 's3Bucket': s3Bucket,
    };
  }
}

/// Information about the protected S3 bucket resource.
///
/// @nodoc
class UpdateS3BucketResource {
  /// Information about the specified object prefixes. The S3 object will be
  /// scanned only if it belongs to any of the specified object prefixes.
  final List<String>? objectPrefixes;

  UpdateS3BucketResource({
    this.objectPrefixes,
  });

  Map<String, dynamic> toJson() {
    final objectPrefixes = this.objectPrefixes;
    return {
      if (objectPrefixes != null) 'objectPrefixes': objectPrefixes,
    };
  }
}

/// Information about adding tags to the scanned S3 object after the scan
/// result.
///
/// @nodoc
class MalwareProtectionPlanTaggingAction {
  /// Indicates whether or not the tags will added.
  final MalwareProtectionPlanTaggingActionStatus? status;

  MalwareProtectionPlanTaggingAction({
    this.status,
  });

  factory MalwareProtectionPlanTaggingAction.fromJson(
      Map<String, dynamic> json) {
    return MalwareProtectionPlanTaggingAction(
      status: (json['status'] as String?)
          ?.let(MalwareProtectionPlanTaggingActionStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    return {
      if (status != null) 'status': status.value,
    };
  }
}

/// @nodoc
class MalwareProtectionPlanTaggingActionStatus {
  static const enabled = MalwareProtectionPlanTaggingActionStatus._('ENABLED');
  static const disabled =
      MalwareProtectionPlanTaggingActionStatus._('DISABLED');

  final String value;

  const MalwareProtectionPlanTaggingActionStatus._(this.value);

  static const values = [enabled, disabled];

  static MalwareProtectionPlanTaggingActionStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => MalwareProtectionPlanTaggingActionStatus._(value));

  @override
  bool operator ==(other) =>
      other is MalwareProtectionPlanTaggingActionStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class Feedback {
  static const useful = Feedback._('USEFUL');
  static const notUseful = Feedback._('NOT_USEFUL');

  final String value;

  const Feedback._(this.value);

  static const values = [useful, notUseful];

  static Feedback fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => Feedback._(value));

  @override
  bool operator ==(other) => other is Feedback && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class FilterAction {
  static const noop = FilterAction._('NOOP');
  static const archive = FilterAction._('ARCHIVE');

  final String value;

  const FilterAction._(this.value);

  static const values = [noop, archive];

  static FilterAction fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => FilterAction._(value));

  @override
  bool operator ==(other) => other is FilterAction && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the criteria used for querying findings.
///
/// @nodoc
class FindingCriteria {
  /// Represents a map of finding properties that match specified conditions and
  /// values when querying findings.
  final Map<String, Condition>? criterion;

  FindingCriteria({
    this.criterion,
  });

  factory FindingCriteria.fromJson(Map<String, dynamic> json) {
    return FindingCriteria(
      criterion: (json['criterion'] as Map<String, dynamic>?)?.map(
          (k, e) => MapEntry(k, Condition.fromJson(e as Map<String, dynamic>))),
    );
  }

  Map<String, dynamic> toJson() {
    final criterion = this.criterion;
    return {
      if (criterion != null) 'criterion': criterion,
    };
  }
}

/// Contains information about the condition.
///
/// @nodoc
class Condition {
  /// Represents the <i>equal</i> condition to be applied to a single field when
  /// querying for findings.
  ///
  /// Max values: 50
  final List<String>? eq;

  /// Represents an <i>equal</i> <b/> condition to be applied to a single field
  /// when querying for findings.
  ///
  /// Max values: 50
  final List<String>? equals;

  /// Represents a <i>greater than</i> condition to be applied to a single field
  /// when querying for findings.
  final int? greaterThan;

  /// Represents a <i>greater than or equal</i> condition to be applied to a
  /// single field when querying for findings.
  final int? greaterThanOrEqual;

  /// Represents a <i>greater than</i> condition to be applied to a single field
  /// when querying for findings.
  final int? gt;

  /// Represents a <i>greater than or equal</i> condition to be applied to a
  /// single field when querying for findings.
  final int? gte;

  /// Represents a <i>less than</i> condition to be applied to a single field when
  /// querying for findings.
  final int? lessThan;

  /// Represents a <i>less than or equal</i> condition to be applied to a single
  /// field when querying for findings.
  final int? lessThanOrEqual;

  /// Represents a <i>less than</i> condition to be applied to a single field when
  /// querying for findings.
  final int? lt;

  /// Represents a <i>less than or equal</i> condition to be applied to a single
  /// field when querying for findings.
  final int? lte;

  /// Represents the <i>match</i> condition to be applied to a single field when
  /// querying for findings.
  /// <note>
  /// The <i>matches</i> condition is available only for create-filter and
  /// update-filter APIs.
  /// </note>
  final List<String>? matches;

  /// Represents the <i>not equal</i> condition to be applied to a single field
  /// when querying for findings.
  ///
  /// Max values: 50
  final List<String>? neq;

  /// Represents a <i>not equal</i> <b/> condition to be applied to a single field
  /// when querying for findings.
  ///
  /// Max values: 50
  final List<String>? notEquals;

  /// Represents the <i>not match</i> condition to be applied to a single field
  /// when querying for findings.
  /// <note>
  /// The <i>not-matches</i> condition is available only for create-filter and
  /// update-filter APIs.
  /// </note>
  final List<String>? notMatches;

  Condition({
    this.eq,
    this.equals,
    this.greaterThan,
    this.greaterThanOrEqual,
    this.gt,
    this.gte,
    this.lessThan,
    this.lessThanOrEqual,
    this.lt,
    this.lte,
    this.matches,
    this.neq,
    this.notEquals,
    this.notMatches,
  });

  factory Condition.fromJson(Map<String, dynamic> json) {
    return Condition(
      eq: (json['eq'] as List?)?.nonNulls.map((e) => e as String).toList(),
      equals:
          (json['equals'] as List?)?.nonNulls.map((e) => e as String).toList(),
      greaterThan: json['greaterThan'] as int?,
      greaterThanOrEqual: json['greaterThanOrEqual'] as int?,
      gt: json['gt'] as int?,
      gte: json['gte'] as int?,
      lessThan: json['lessThan'] as int?,
      lessThanOrEqual: json['lessThanOrEqual'] as int?,
      lt: json['lt'] as int?,
      lte: json['lte'] as int?,
      matches:
          (json['matches'] as List?)?.nonNulls.map((e) => e as String).toList(),
      neq: (json['neq'] as List?)?.nonNulls.map((e) => e as String).toList(),
      notEquals: (json['notEquals'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      notMatches: (json['notMatches'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final eq = this.eq;
    final equals = this.equals;
    final greaterThan = this.greaterThan;
    final greaterThanOrEqual = this.greaterThanOrEqual;
    final gt = this.gt;
    final gte = this.gte;
    final lessThan = this.lessThan;
    final lessThanOrEqual = this.lessThanOrEqual;
    final lt = this.lt;
    final lte = this.lte;
    final matches = this.matches;
    final neq = this.neq;
    final notEquals = this.notEquals;
    final notMatches = this.notMatches;
    return {
      if (eq != null) 'eq': eq,
      if (equals != null) 'equals': equals,
      if (greaterThan != null) 'greaterThan': greaterThan,
      if (greaterThanOrEqual != null) 'greaterThanOrEqual': greaterThanOrEqual,
      if (gt != null) 'gt': gt,
      if (gte != null) 'gte': gte,
      if (lessThan != null) 'lessThan': lessThan,
      if (lessThanOrEqual != null) 'lessThanOrEqual': lessThanOrEqual,
      if (lt != null) 'lt': lt,
      if (lte != null) 'lte': lte,
      if (matches != null) 'matches': matches,
      if (neq != null) 'neq': neq,
      if (notEquals != null) 'notEquals': notEquals,
      if (notMatches != null) 'notMatches': notMatches,
    };
  }
}

/// @nodoc
class FindingPublishingFrequency {
  static const fifteenMinutes = FindingPublishingFrequency._('FIFTEEN_MINUTES');
  static const oneHour = FindingPublishingFrequency._('ONE_HOUR');
  static const sixHours = FindingPublishingFrequency._('SIX_HOURS');

  final String value;

  const FindingPublishingFrequency._(this.value);

  static const values = [fifteenMinutes, oneHour, sixHours];

  static FindingPublishingFrequency fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => FindingPublishingFrequency._(value));

  @override
  bool operator ==(other) =>
      other is FindingPublishingFrequency && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about a GuardDuty feature.
///
/// Specifying both EKS Runtime Monitoring (<code>EKS_RUNTIME_MONITORING</code>)
/// and Runtime Monitoring (<code>RUNTIME_MONITORING</code>) will cause an
/// error. You can add only one of these two features because Runtime Monitoring
/// already includes the threat detection for Amazon EKS resources. For more
/// information, see <a
/// href="https://docs.aws.amazon.com/guardduty/latest/ug/runtime-monitoring.html">Runtime
/// Monitoring</a>.
///
/// @nodoc
class DetectorFeatureConfiguration {
  /// Additional configuration for a resource.
  final List<DetectorAdditionalConfiguration>? additionalConfiguration;

  /// The name of the feature.
  final DetectorFeature? name;

  /// The status of the feature.
  final FeatureStatus? status;

  DetectorFeatureConfiguration({
    this.additionalConfiguration,
    this.name,
    this.status,
  });

  Map<String, dynamic> toJson() {
    final additionalConfiguration = this.additionalConfiguration;
    final name = this.name;
    final status = this.status;
    return {
      if (additionalConfiguration != null)
        'additionalConfiguration': additionalConfiguration,
      if (name != null) 'name': name.value,
      if (status != null) 'status': status.value,
    };
  }
}

/// @nodoc
class DetectorFeature {
  static const s3DataEvents = DetectorFeature._('S3_DATA_EVENTS');
  static const eksAuditLogs = DetectorFeature._('EKS_AUDIT_LOGS');
  static const ebsMalwareProtection =
      DetectorFeature._('EBS_MALWARE_PROTECTION');
  static const rdsLoginEvents = DetectorFeature._('RDS_LOGIN_EVENTS');
  static const lambdaNetworkLogs = DetectorFeature._('LAMBDA_NETWORK_LOGS');
  static const eksRuntimeMonitoring =
      DetectorFeature._('EKS_RUNTIME_MONITORING');
  static const runtimeMonitoring = DetectorFeature._('RUNTIME_MONITORING');
  static const aiProtection = DetectorFeature._('AI_PROTECTION');
  static const aiAnalyst = DetectorFeature._('AI_ANALYST');

  final String value;

  const DetectorFeature._(this.value);

  static const values = [
    s3DataEvents,
    eksAuditLogs,
    ebsMalwareProtection,
    rdsLoginEvents,
    lambdaNetworkLogs,
    eksRuntimeMonitoring,
    runtimeMonitoring,
    aiProtection,
    aiAnalyst
  ];

  static DetectorFeature fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DetectorFeature._(value));

  @override
  bool operator ==(other) => other is DetectorFeature && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information about the additional configuration for a feature in your
/// GuardDuty account.
///
/// @nodoc
class DetectorAdditionalConfiguration {
  /// Name of the additional configuration.
  final FeatureAdditionalConfiguration? name;

  /// Status of the additional configuration.
  final FeatureStatus? status;

  DetectorAdditionalConfiguration({
    this.name,
    this.status,
  });

  Map<String, dynamic> toJson() {
    final name = this.name;
    final status = this.status;
    return {
      if (name != null) 'name': name.value,
      if (status != null) 'status': status.value,
    };
  }
}

/// @nodoc
class FeatureAdditionalConfiguration {
  static const eksAddonManagement =
      FeatureAdditionalConfiguration._('EKS_ADDON_MANAGEMENT');
  static const ecsFargateAgentManagement =
      FeatureAdditionalConfiguration._('ECS_FARGATE_AGENT_MANAGEMENT');
  static const ec2AgentManagement =
      FeatureAdditionalConfiguration._('EC2_AGENT_MANAGEMENT');

  final String value;

  const FeatureAdditionalConfiguration._(this.value);

  static const values = [
    eksAddonManagement,
    ecsFargateAgentManagement,
    ec2AgentManagement
  ];

  static FeatureAdditionalConfiguration fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => FeatureAdditionalConfiguration._(value));

  @override
  bool operator ==(other) =>
      other is FeatureAdditionalConfiguration && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the configuration to be used for the malware
/// scan.
///
/// @nodoc
class StartMalwareScanConfiguration {
  /// Amazon Resource Name (ARN) of the IAM role that is used for scanning the
  /// resource.
  final String role;

  /// Contains information about the incremental scan configuration. When
  /// specified, the scan will only process changes since the baseline resource.
  final IncrementalScanDetails? incrementalScanDetails;

  /// Contains information about the recovery point configuration for the
  /// requested scan.
  final RecoveryPoint? recoveryPoint;

  StartMalwareScanConfiguration({
    required this.role,
    this.incrementalScanDetails,
    this.recoveryPoint,
  });

  Map<String, dynamic> toJson() {
    final role = this.role;
    final incrementalScanDetails = this.incrementalScanDetails;
    final recoveryPoint = this.recoveryPoint;
    return {
      'role': role,
      if (incrementalScanDetails != null)
        'incrementalScanDetails': incrementalScanDetails,
      if (recoveryPoint != null) 'recoveryPoint': recoveryPoint,
    };
  }
}

/// Contains information about the incremental scan configuration.
///
/// @nodoc
class IncrementalScanDetails {
  /// Amazon Resource Name (ARN) of the baseline resource used for incremental
  /// scanning. The scan will only process changes since this baseline resource
  /// was created.
  final String baselineResourceArn;

  IncrementalScanDetails({
    required this.baselineResourceArn,
  });

  factory IncrementalScanDetails.fromJson(Map<String, dynamic> json) {
    return IncrementalScanDetails(
      baselineResourceArn: (json['baselineResourceArn'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final baselineResourceArn = this.baselineResourceArn;
    return {
      'baselineResourceArn': baselineResourceArn,
    };
  }
}

/// Contains information about the recovery point configuration for scanning
/// backup data from Amazon Web Services Backup.
///
/// @nodoc
class RecoveryPoint {
  /// The name of the Amazon Web Services Backup vault that contains the name of
  /// the recovery point to be scanned.
  final String backupVaultName;

  /// Contains information about the time range within the continuous backup in
  /// Amazon Web Services Backup to scan.
  final ContinuousScanDetails? continuousScanDetails;

  RecoveryPoint({
    required this.backupVaultName,
    this.continuousScanDetails,
  });

  Map<String, dynamic> toJson() {
    final backupVaultName = this.backupVaultName;
    final continuousScanDetails = this.continuousScanDetails;
    return {
      'backupVaultName': backupVaultName,
      if (continuousScanDetails != null)
        'continuousScanDetails': continuousScanDetails,
    };
  }
}

/// Contains information about the time range within the continuous backup in
/// Amazon Web Services Backup to scan for a point-in-time recovery resource.
///
/// @nodoc
class ContinuousScanDetails {
  /// The timestamp representing the end of the time range to scan.
  final DateTime endTime;

  /// The timestamp representing the start of the time range to scan. Reserved for
  /// internal use.
  final DateTime? startTime;

  ContinuousScanDetails({
    required this.endTime,
    this.startTime,
  });

  Map<String, dynamic> toJson() {
    final endTime = this.endTime;
    final startTime = this.startTime;
    return {
      'endTime': unixTimestampToJson(endTime),
      if (startTime != null) 'startTime': unixTimestampToJson(startTime),
    };
  }
}

/// The S3 object path to initiate a scan, including bucket name, object key,
/// and optional version ID.
///
/// @nodoc
class S3ObjectForSendObjectMalwareScan {
  /// The name of the S3 bucket containing the object to scan. The bucket must
  /// have GuardDuty Malware Protection enabled.
  final String? bucket;

  /// The key (name) of the S3 object to scan for malware. This must be the full
  /// key path of the object within the bucket.
  final String? key;

  /// The version ID of the S3 object to scan. If not specified, the latest
  /// version of the object is scanned.
  final String? versionId;

  S3ObjectForSendObjectMalwareScan({
    this.bucket,
    this.key,
    this.versionId,
  });

  Map<String, dynamic> toJson() {
    final bucket = this.bucket;
    final key = this.key;
    final versionId = this.versionId;
    return {
      if (bucket != null) 'bucket': bucket,
      if (key != null) 'key': key,
      if (versionId != null) 'versionId': versionId,
    };
  }
}

/// Contains information about the publishing destination, including the ID,
/// type, and status.
///
/// @nodoc
class Destination {
  /// The unique ID of the publishing destination.
  final String destinationId;

  /// The type of resource used for the publishing destination. Currently, only
  /// Amazon S3 buckets are supported.
  final DestinationType destinationType;

  /// The status of the publishing destination.
  final PublishingStatus status;

  Destination({
    required this.destinationId,
    required this.destinationType,
    required this.status,
  });

  factory Destination.fromJson(Map<String, dynamic> json) {
    return Destination(
      destinationId: (json['destinationId'] as String?) ?? '',
      destinationType: DestinationType.fromString(
          (json['destinationType'] as String?) ?? ''),
      status: PublishingStatus.fromString((json['status'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final destinationId = this.destinationId;
    final destinationType = this.destinationType;
    final status = this.status;
    return {
      'destinationId': destinationId,
      'destinationType': destinationType.value,
      'status': status.value,
    };
  }
}

/// @nodoc
class DestinationType {
  static const s3 = DestinationType._('S3');

  final String value;

  const DestinationType._(this.value);

  static const values = [s3];

  static DestinationType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DestinationType._(value));

  @override
  bool operator ==(other) => other is DestinationType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class PublishingStatus {
  static const pendingVerification = PublishingStatus._('PENDING_VERIFICATION');
  static const publishing = PublishingStatus._('PUBLISHING');
  static const unableToPublishFixDestinationProperty =
      PublishingStatus._('UNABLE_TO_PUBLISH_FIX_DESTINATION_PROPERTY');
  static const stopped = PublishingStatus._('STOPPED');

  final String value;

  const PublishingStatus._(this.value);

  static const values = [
    pendingVerification,
    publishing,
    unableToPublishFixDestinationProperty,
    stopped
  ];

  static PublishingStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PublishingStatus._(value));

  @override
  bool operator ==(other) => other is PublishingStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The account within the organization specified as the GuardDuty delegated
/// administrator.
///
/// @nodoc
class AdminAccount {
  /// The Amazon Web Services account ID for the account.
  final String? adminAccountId;

  /// Indicates whether the account is enabled as the delegated administrator.
  final AdminStatus? adminStatus;

  AdminAccount({
    this.adminAccountId,
    this.adminStatus,
  });

  factory AdminAccount.fromJson(Map<String, dynamic> json) {
    return AdminAccount(
      adminAccountId: json['adminAccountId'] as String?,
      adminStatus:
          (json['adminStatus'] as String?)?.let(AdminStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final adminAccountId = this.adminAccountId;
    final adminStatus = this.adminStatus;
    return {
      if (adminAccountId != null) 'adminAccountId': adminAccountId,
      if (adminStatus != null) 'adminStatus': adminStatus.value,
    };
  }
}

/// @nodoc
class AdminStatus {
  static const enabled = AdminStatus._('ENABLED');
  static const disableInProgress = AdminStatus._('DISABLE_IN_PROGRESS');

  final String value;

  const AdminStatus._(this.value);

  static const values = [enabled, disableInProgress];

  static AdminStatus fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => AdminStatus._(value));

  @override
  bool operator ==(other) => other is AdminStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the member account.
///
/// @nodoc
class Member {
  /// The ID of the member account.
  final String accountId;

  /// The email address of the member account.
  final String email;

  /// The administrator account ID.
  final String masterId;

  /// The status of the relationship between the member and the administrator.
  final String relationshipStatus;

  /// The last-updated timestamp of the member.
  final String updatedAt;

  /// The administrator account ID.
  final String? administratorId;

  /// The detector ID of the member account.
  final String? detectorId;

  /// The timestamp when the invitation was sent.
  final String? invitedAt;

  Member({
    required this.accountId,
    required this.email,
    required this.masterId,
    required this.relationshipStatus,
    required this.updatedAt,
    this.administratorId,
    this.detectorId,
    this.invitedAt,
  });

  factory Member.fromJson(Map<String, dynamic> json) {
    return Member(
      accountId: (json['accountId'] as String?) ?? '',
      email: (json['email'] as String?) ?? '',
      masterId: (json['masterId'] as String?) ?? '',
      relationshipStatus: (json['relationshipStatus'] as String?) ?? '',
      updatedAt: (json['updatedAt'] as String?) ?? '',
      administratorId: json['administratorId'] as String?,
      detectorId: json['detectorId'] as String?,
      invitedAt: json['invitedAt'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accountId = this.accountId;
    final email = this.email;
    final masterId = this.masterId;
    final relationshipStatus = this.relationshipStatus;
    final updatedAt = this.updatedAt;
    final administratorId = this.administratorId;
    final detectorId = this.detectorId;
    final invitedAt = this.invitedAt;
    return {
      'accountId': accountId,
      'email': email,
      'masterId': masterId,
      'relationshipStatus': relationshipStatus,
      'updatedAt': updatedAt,
      if (administratorId != null) 'administratorId': administratorId,
      if (detectorId != null) 'detectorId': detectorId,
      if (invitedAt != null) 'invitedAt': invitedAt,
    };
  }
}

/// Contains information about a particular malware scan.
///
/// @nodoc
class MalwareScan {
  /// Amazon Resource Name (ARN) of the resource for the given malware scan.
  final String? resourceArn;

  /// The type of resource that was scanned for malware.
  final MalwareProtectionResourceType? resourceType;

  /// The timestamp representing when the malware scan was completed.
  final DateTime? scanCompletedAt;

  /// A unique identifier that gets generated when you invoke the API without any
  /// error. Each malware scan has a corresponding scan ID. Using this scan ID,
  /// you can monitor the status of your malware scan.
  final String? scanId;

  /// An enum value representing the result of the malware scan.
  final ScanResultStatus? scanResultStatus;

  /// The timestamp representing when the malware scan was started.
  final DateTime? scanStartedAt;

  /// An enum value representing the current status of the malware scan.
  final MalwareProtectionScanStatus? scanStatus;

  /// An enum value representing the type of scan that was initiated.
  final MalwareProtectionScanType? scanType;

  MalwareScan({
    this.resourceArn,
    this.resourceType,
    this.scanCompletedAt,
    this.scanId,
    this.scanResultStatus,
    this.scanStartedAt,
    this.scanStatus,
    this.scanType,
  });

  factory MalwareScan.fromJson(Map<String, dynamic> json) {
    return MalwareScan(
      resourceArn: json['resourceArn'] as String?,
      resourceType: (json['resourceType'] as String?)
          ?.let(MalwareProtectionResourceType.fromString),
      scanCompletedAt: timeStampFromJson(json['scanCompletedAt']),
      scanId: json['scanId'] as String?,
      scanResultStatus: (json['scanResultStatus'] as String?)
          ?.let(ScanResultStatus.fromString),
      scanStartedAt: timeStampFromJson(json['scanStartedAt']),
      scanStatus: (json['scanStatus'] as String?)
          ?.let(MalwareProtectionScanStatus.fromString),
      scanType: (json['scanType'] as String?)
          ?.let(MalwareProtectionScanType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final resourceArn = this.resourceArn;
    final resourceType = this.resourceType;
    final scanCompletedAt = this.scanCompletedAt;
    final scanId = this.scanId;
    final scanResultStatus = this.scanResultStatus;
    final scanStartedAt = this.scanStartedAt;
    final scanStatus = this.scanStatus;
    final scanType = this.scanType;
    return {
      if (resourceArn != null) 'resourceArn': resourceArn,
      if (resourceType != null) 'resourceType': resourceType.value,
      if (scanCompletedAt != null)
        'scanCompletedAt': unixTimestampToJson(scanCompletedAt),
      if (scanId != null) 'scanId': scanId,
      if (scanResultStatus != null) 'scanResultStatus': scanResultStatus.value,
      if (scanStartedAt != null)
        'scanStartedAt': unixTimestampToJson(scanStartedAt),
      if (scanStatus != null) 'scanStatus': scanStatus.value,
      if (scanType != null) 'scanType': scanType.value,
    };
  }
}

/// @nodoc
class MalwareProtectionResourceType {
  static const ebsRecoveryPoint =
      MalwareProtectionResourceType._('EBS_RECOVERY_POINT');
  static const ebsSnapshot = MalwareProtectionResourceType._('EBS_SNAPSHOT');
  static const ebsVolume = MalwareProtectionResourceType._('EBS_VOLUME');
  static const ec2Ami = MalwareProtectionResourceType._('EC2_AMI');
  static const ec2Instance = MalwareProtectionResourceType._('EC2_INSTANCE');
  static const ec2RecoveryPoint =
      MalwareProtectionResourceType._('EC2_RECOVERY_POINT');
  static const s3RecoveryPoint =
      MalwareProtectionResourceType._('S3_RECOVERY_POINT');
  static const s3Bucket = MalwareProtectionResourceType._('S3_BUCKET');
  static const s3PointInTimeRecovery =
      MalwareProtectionResourceType._('S3_POINT_IN_TIME_RECOVERY');

  final String value;

  const MalwareProtectionResourceType._(this.value);

  static const values = [
    ebsRecoveryPoint,
    ebsSnapshot,
    ebsVolume,
    ec2Ami,
    ec2Instance,
    ec2RecoveryPoint,
    s3RecoveryPoint,
    s3Bucket,
    s3PointInTimeRecovery
  ];

  static MalwareProtectionResourceType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => MalwareProtectionResourceType._(value));

  @override
  bool operator ==(other) =>
      other is MalwareProtectionResourceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class MalwareProtectionScanStatus {
  static const running = MalwareProtectionScanStatus._('RUNNING');
  static const completed = MalwareProtectionScanStatus._('COMPLETED');
  static const completedWithIssues =
      MalwareProtectionScanStatus._('COMPLETED_WITH_ISSUES');
  static const failed = MalwareProtectionScanStatus._('FAILED');
  static const skipped = MalwareProtectionScanStatus._('SKIPPED');

  final String value;

  const MalwareProtectionScanStatus._(this.value);

  static const values = [
    running,
    completed,
    completedWithIssues,
    failed,
    skipped
  ];

  static MalwareProtectionScanStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => MalwareProtectionScanStatus._(value));

  @override
  bool operator ==(other) =>
      other is MalwareProtectionScanStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ScanResultStatus {
  static const noThreatsFound = ScanResultStatus._('NO_THREATS_FOUND');
  static const threatsFound = ScanResultStatus._('THREATS_FOUND');

  final String value;

  const ScanResultStatus._(this.value);

  static const values = [noThreatsFound, threatsFound];

  static ScanResultStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ScanResultStatus._(value));

  @override
  bool operator ==(other) => other is ScanResultStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class MalwareProtectionScanType {
  static const backupInitiated =
      MalwareProtectionScanType._('BACKUP_INITIATED');
  static const onDemand = MalwareProtectionScanType._('ON_DEMAND');
  static const guarddutyInitiated =
      MalwareProtectionScanType._('GUARDDUTY_INITIATED');

  final String value;

  const MalwareProtectionScanType._(this.value);

  static const values = [backupInitiated, onDemand, guarddutyInitiated];

  static MalwareProtectionScanType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => MalwareProtectionScanType._(value));

  @override
  bool operator ==(other) =>
      other is MalwareProtectionScanType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Represents the criteria used to filter the malware scan entries.
///
/// @nodoc
class ListMalwareScansFilterCriteria {
  /// Represents a condition that when matched will be added to the response of
  /// the operation.
  final List<ListMalwareScansFilterCriterion>? listMalwareScansFilterCriterion;

  ListMalwareScansFilterCriteria({
    this.listMalwareScansFilterCriterion,
  });

  Map<String, dynamic> toJson() {
    final listMalwareScansFilterCriterion =
        this.listMalwareScansFilterCriterion;
    return {
      if (listMalwareScansFilterCriterion != null)
        'filterCriterion': listMalwareScansFilterCriterion,
    };
  }
}

/// Contains information about the criteria used for sorting findings.
///
/// @nodoc
class SortCriteria {
  /// Represents the finding attribute, such as <code>accountId</code>, that sorts
  /// the findings.
  final String? attributeName;

  /// The order by which the sorted findings are to be displayed.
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

/// Represents a condition that when matched will be added to the response of
/// the operation. Irrespective of using any filter criteria, an administrator
/// account can view the scan entries for all of its member accounts. However,
/// each member account can view the scan entries only for their own account.
///
/// @nodoc
class ListMalwareScansFilterCriterion {
  /// Contains information about the condition.
  final FilterCondition? filterCondition;

  /// An enum value representing possible scan properties to match with given scan
  /// entries.
  final ListMalwareScansCriterionKey? listMalwareScansCriterionKey;

  ListMalwareScansFilterCriterion({
    this.filterCondition,
    this.listMalwareScansCriterionKey,
  });

  Map<String, dynamic> toJson() {
    final filterCondition = this.filterCondition;
    final listMalwareScansCriterionKey = this.listMalwareScansCriterionKey;
    return {
      if (filterCondition != null) 'filterCondition': filterCondition,
      if (listMalwareScansCriterionKey != null)
        'criterionKey': listMalwareScansCriterionKey.value,
    };
  }
}

/// @nodoc
class ListMalwareScansCriterionKey {
  static const resourceArn = ListMalwareScansCriterionKey._('RESOURCE_ARN');
  static const scanId = ListMalwareScansCriterionKey._('SCAN_ID');
  static const accountId = ListMalwareScansCriterionKey._('ACCOUNT_ID');
  static const guarddutyFindingId =
      ListMalwareScansCriterionKey._('GUARDDUTY_FINDING_ID');
  static const resourceType = ListMalwareScansCriterionKey._('RESOURCE_TYPE');
  static const scanStartTime =
      ListMalwareScansCriterionKey._('SCAN_START_TIME');
  static const scanStatus = ListMalwareScansCriterionKey._('SCAN_STATUS');
  static const scanType = ListMalwareScansCriterionKey._('SCAN_TYPE');

  final String value;

  const ListMalwareScansCriterionKey._(this.value);

  static const values = [
    resourceArn,
    scanId,
    accountId,
    guarddutyFindingId,
    resourceType,
    scanStartTime,
    scanStatus,
    scanType
  ];

  static ListMalwareScansCriterionKey fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ListMalwareScansCriterionKey._(value));

  @override
  bool operator ==(other) =>
      other is ListMalwareScansCriterionKey && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the condition.
///
/// @nodoc
class FilterCondition {
  /// Represents an <i>equal</i> <b/> condition to be applied to a single field
  /// when querying for scan entries.
  final String? equalsValue;

  /// Represents a <i>greater than</i> condition to be applied to a single field
  /// when querying for scan entries.
  final int? greaterThan;

  /// Represents a <i>less than</i> condition to be applied to a single field when
  /// querying for scan entries.
  final int? lessThan;

  FilterCondition({
    this.equalsValue,
    this.greaterThan,
    this.lessThan,
  });

  Map<String, dynamic> toJson() {
    final equalsValue = this.equalsValue;
    final greaterThan = this.greaterThan;
    final lessThan = this.lessThan;
    return {
      if (equalsValue != null) 'equalsValue': equalsValue,
      if (greaterThan != null) 'greaterThan': greaterThan,
      if (lessThan != null) 'lessThan': lessThan,
    };
  }
}

/// Information about the Malware Protection plan resource.
///
/// @nodoc
class MalwareProtectionPlanSummary {
  /// A unique identifier associated with Malware Protection plan.
  final String? malwareProtectionPlanId;

  MalwareProtectionPlanSummary({
    this.malwareProtectionPlanId,
  });

  factory MalwareProtectionPlanSummary.fromJson(Map<String, dynamic> json) {
    return MalwareProtectionPlanSummary(
      malwareProtectionPlanId: json['malwareProtectionPlanId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final malwareProtectionPlanId = this.malwareProtectionPlanId;
    return {
      if (malwareProtectionPlanId != null)
        'malwareProtectionPlanId': malwareProtectionPlanId,
    };
  }
}

/// Contains information about the invitation to become a member account.
///
/// @nodoc
class Invitation {
  /// The ID of the account that the invitation was sent from.
  final String? accountId;

  /// The ID of the invitation. This value is used to validate the inviter account
  /// to the member account.
  final String? invitationId;

  /// The timestamp when the invitation was sent.
  final String? invitedAt;

  /// The status of the relationship between the inviter and invitee accounts.
  final String? relationshipStatus;

  Invitation({
    this.accountId,
    this.invitationId,
    this.invitedAt,
    this.relationshipStatus,
  });

  factory Invitation.fromJson(Map<String, dynamic> json) {
    return Invitation(
      accountId: json['accountId'] as String?,
      invitationId: json['invitationId'] as String?,
      invitedAt: json['invitedAt'] as String?,
      relationshipStatus: json['relationshipStatus'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accountId = this.accountId;
    final invitationId = this.invitationId;
    final invitedAt = this.invitedAt;
    final relationshipStatus = this.relationshipStatus;
    return {
      if (accountId != null) 'accountId': accountId,
      if (invitationId != null) 'invitationId': invitationId,
      if (invitedAt != null) 'invitedAt': invitedAt,
      if (relationshipStatus != null) 'relationshipStatus': relationshipStatus,
    };
  }
}

/// Contains summary information about a GuardDuty investigation.
///
/// @nodoc
class InvestigationSummary {
  /// The Amazon Web Services account ID associated with the investigation.
  final String? accountId;

  /// The confidence level of the investigation's assessment.
  final Confidence? confidence;

  /// The timestamp at which the investigation completed.
  final DateTime? endTime;

  /// The unique identifier of the investigation.
  final String? investigationId;

  /// The assessed risk level of the investigated threat.
  final RiskLevel? riskLevel;

  /// The timestamp at which the investigation started.
  final DateTime? startTime;

  /// The current status of the investigation.
  final InvestigationStatus? status;

  /// A short title summarizing the investigation.
  final String? title;

  /// The natural-language prompt that initiated this investigation.
  final String? triggerPrompt;

  InvestigationSummary({
    this.accountId,
    this.confidence,
    this.endTime,
    this.investigationId,
    this.riskLevel,
    this.startTime,
    this.status,
    this.title,
    this.triggerPrompt,
  });

  factory InvestigationSummary.fromJson(Map<String, dynamic> json) {
    return InvestigationSummary(
      accountId: json['accountId'] as String?,
      confidence: (json['confidence'] as String?)?.let(Confidence.fromString),
      endTime: timeStampFromJson(json['endTime']),
      investigationId: json['investigationId'] as String?,
      riskLevel: (json['riskLevel'] as String?)?.let(RiskLevel.fromString),
      startTime: timeStampFromJson(json['startTime']),
      status: (json['status'] as String?)?.let(InvestigationStatus.fromString),
      title: json['title'] as String?,
      triggerPrompt: json['triggerPrompt'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accountId = this.accountId;
    final confidence = this.confidence;
    final endTime = this.endTime;
    final investigationId = this.investigationId;
    final riskLevel = this.riskLevel;
    final startTime = this.startTime;
    final status = this.status;
    final title = this.title;
    final triggerPrompt = this.triggerPrompt;
    return {
      if (accountId != null) 'accountId': accountId,
      if (confidence != null) 'confidence': confidence.value,
      if (endTime != null) 'endTime': unixTimestampToJson(endTime),
      if (investigationId != null) 'investigationId': investigationId,
      if (riskLevel != null) 'riskLevel': riskLevel.value,
      if (startTime != null) 'startTime': unixTimestampToJson(startTime),
      if (status != null) 'status': status.value,
      if (title != null) 'title': title,
      if (triggerPrompt != null) 'triggerPrompt': triggerPrompt,
    };
  }
}

/// @nodoc
class InvestigationStatus {
  static const running = InvestigationStatus._('RUNNING');
  static const completed = InvestigationStatus._('COMPLETED');
  static const failed = InvestigationStatus._('FAILED');

  final String value;

  const InvestigationStatus._(this.value);

  static const values = [running, completed, failed];

  static InvestigationStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => InvestigationStatus._(value));

  @override
  bool operator ==(other) =>
      other is InvestigationStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class RiskLevel {
  static const info = RiskLevel._('Info');
  static const low = RiskLevel._('Low');
  static const medium = RiskLevel._('Medium');
  static const high = RiskLevel._('High');
  static const critical = RiskLevel._('Critical');

  final String value;

  const RiskLevel._(this.value);

  static const values = [info, low, medium, high, critical];

  static RiskLevel fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => RiskLevel._(value));

  @override
  bool operator ==(other) => other is RiskLevel && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class Confidence {
  static const unknown = Confidence._('Unknown');
  static const low = Confidence._('Low');
  static const medium = Confidence._('Medium');
  static const high = Confidence._('High');

  final String value;

  const Confidence._(this.value);

  static const values = [unknown, low, medium, high];

  static Confidence fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => Confidence._(value));

  @override
  bool operator ==(other) => other is Confidence && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the criteria used for sorting investigations.
///
/// @nodoc
class InvestigationSortCriteria {
  /// The attribute by which to sort investigations.
  final InvestigationSortField? attributeName;

  /// The order in which the sorted results are to be displayed.
  final OrderBy? orderBy;

  InvestigationSortCriteria({
    this.attributeName,
    this.orderBy,
  });

  Map<String, dynamic> toJson() {
    final attributeName = this.attributeName;
    final orderBy = this.orderBy;
    return {
      if (attributeName != null) 'attributeName': attributeName.value,
      if (orderBy != null) 'orderBy': orderBy.value,
    };
  }
}

/// @nodoc
class InvestigationSortField {
  static const startTime = InvestigationSortField._('START_TIME');
  static const endTime = InvestigationSortField._('END_TIME');
  static const status = InvestigationSortField._('STATUS');
  static const riskLevel = InvestigationSortField._('RISK_LEVEL');
  static const confidence = InvestigationSortField._('CONFIDENCE');

  final String value;

  const InvestigationSortField._(this.value);

  static const values = [startTime, endTime, status, riskLevel, confidence];

  static InvestigationSortField fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => InvestigationSortField._(value));

  @override
  bool operator ==(other) =>
      other is InvestigationSortField && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information about the resource of the GuardDuty account.
///
/// @nodoc
class CoverageResource {
  /// The unique ID of the Amazon Web Services account.
  final String? accountId;

  /// Represents the status of the EKS cluster coverage.
  final CoverageStatus? coverageStatus;

  /// The unique ID of the GuardDuty detector associated with the resource.
  final String? detectorId;

  /// Represents the reason why a coverage status was <code>UNHEALTHY</code> for
  /// the EKS cluster.
  final String? issue;

  /// Information about the resource for which the coverage statistics are
  /// retrieved.
  final CoverageResourceDetails? resourceDetails;

  /// The unique ID of the resource.
  final String? resourceId;

  /// The timestamp at which the coverage details for the resource were last
  /// updated. This is in UTC format.
  final DateTime? updatedAt;

  CoverageResource({
    this.accountId,
    this.coverageStatus,
    this.detectorId,
    this.issue,
    this.resourceDetails,
    this.resourceId,
    this.updatedAt,
  });

  factory CoverageResource.fromJson(Map<String, dynamic> json) {
    return CoverageResource(
      accountId: json['accountId'] as String?,
      coverageStatus:
          (json['coverageStatus'] as String?)?.let(CoverageStatus.fromString),
      detectorId: json['detectorId'] as String?,
      issue: json['issue'] as String?,
      resourceDetails: json['resourceDetails'] != null
          ? CoverageResourceDetails.fromJson(
              json['resourceDetails'] as Map<String, dynamic>)
          : null,
      resourceId: json['resourceId'] as String?,
      updatedAt: timeStampFromJson(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final accountId = this.accountId;
    final coverageStatus = this.coverageStatus;
    final detectorId = this.detectorId;
    final issue = this.issue;
    final resourceDetails = this.resourceDetails;
    final resourceId = this.resourceId;
    final updatedAt = this.updatedAt;
    return {
      if (accountId != null) 'accountId': accountId,
      if (coverageStatus != null) 'coverageStatus': coverageStatus.value,
      if (detectorId != null) 'detectorId': detectorId,
      if (issue != null) 'issue': issue,
      if (resourceDetails != null) 'resourceDetails': resourceDetails,
      if (resourceId != null) 'resourceId': resourceId,
      if (updatedAt != null) 'updatedAt': unixTimestampToJson(updatedAt),
    };
  }
}

/// Information about the resource for each individual EKS cluster.
///
/// @nodoc
class CoverageResourceDetails {
  /// Information about the Amazon EC2 instance assessed for runtime coverage.
  final CoverageEc2InstanceDetails? ec2InstanceDetails;

  /// Information about the Amazon ECS cluster that is assessed for runtime
  /// coverage.
  final CoverageEcsClusterDetails? ecsClusterDetails;

  /// EKS cluster details involved in the coverage statistics.
  final CoverageEksClusterDetails? eksClusterDetails;

  /// The type of Amazon Web Services resource.
  final ResourceType? resourceType;

  CoverageResourceDetails({
    this.ec2InstanceDetails,
    this.ecsClusterDetails,
    this.eksClusterDetails,
    this.resourceType,
  });

  factory CoverageResourceDetails.fromJson(Map<String, dynamic> json) {
    return CoverageResourceDetails(
      ec2InstanceDetails: json['ec2InstanceDetails'] != null
          ? CoverageEc2InstanceDetails.fromJson(
              json['ec2InstanceDetails'] as Map<String, dynamic>)
          : null,
      ecsClusterDetails: json['ecsClusterDetails'] != null
          ? CoverageEcsClusterDetails.fromJson(
              json['ecsClusterDetails'] as Map<String, dynamic>)
          : null,
      eksClusterDetails: json['eksClusterDetails'] != null
          ? CoverageEksClusterDetails.fromJson(
              json['eksClusterDetails'] as Map<String, dynamic>)
          : null,
      resourceType:
          (json['resourceType'] as String?)?.let(ResourceType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final ec2InstanceDetails = this.ec2InstanceDetails;
    final ecsClusterDetails = this.ecsClusterDetails;
    final eksClusterDetails = this.eksClusterDetails;
    final resourceType = this.resourceType;
    return {
      if (ec2InstanceDetails != null) 'ec2InstanceDetails': ec2InstanceDetails,
      if (ecsClusterDetails != null) 'ecsClusterDetails': ecsClusterDetails,
      if (eksClusterDetails != null) 'eksClusterDetails': eksClusterDetails,
      if (resourceType != null) 'resourceType': resourceType.value,
    };
  }
}

/// @nodoc
class CoverageStatus {
  static const healthy = CoverageStatus._('HEALTHY');
  static const unhealthy = CoverageStatus._('UNHEALTHY');

  final String value;

  const CoverageStatus._(this.value);

  static const values = [healthy, unhealthy];

  static CoverageStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => CoverageStatus._(value));

  @override
  bool operator ==(other) => other is CoverageStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information about the EKS cluster that has a coverage status.
///
/// @nodoc
class CoverageEksClusterDetails {
  /// Information about the installed EKS add-on.
  final AddonDetails? addonDetails;

  /// Name of the EKS cluster.
  final String? clusterName;

  /// Represents all the nodes within the EKS cluster in your account.
  final int? compatibleNodes;

  /// Represents the nodes within the EKS cluster that have a <code>HEALTHY</code>
  /// coverage status.
  final int? coveredNodes;

  /// Indicates how the Amazon EKS add-on GuardDuty agent is managed for this EKS
  /// cluster.
  ///
  /// <code>AUTO_MANAGED</code> indicates GuardDuty deploys and manages updates
  /// for this resource.
  ///
  /// <code>MANUAL</code> indicates that you are responsible to deploy, update,
  /// and manage the Amazon EKS add-on GuardDuty agent for this resource.
  final ManagementType? managementType;

  CoverageEksClusterDetails({
    this.addonDetails,
    this.clusterName,
    this.compatibleNodes,
    this.coveredNodes,
    this.managementType,
  });

  factory CoverageEksClusterDetails.fromJson(Map<String, dynamic> json) {
    return CoverageEksClusterDetails(
      addonDetails: json['addonDetails'] != null
          ? AddonDetails.fromJson(json['addonDetails'] as Map<String, dynamic>)
          : null,
      clusterName: json['clusterName'] as String?,
      compatibleNodes: json['compatibleNodes'] as int?,
      coveredNodes: json['coveredNodes'] as int?,
      managementType:
          (json['managementType'] as String?)?.let(ManagementType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final addonDetails = this.addonDetails;
    final clusterName = this.clusterName;
    final compatibleNodes = this.compatibleNodes;
    final coveredNodes = this.coveredNodes;
    final managementType = this.managementType;
    return {
      if (addonDetails != null) 'addonDetails': addonDetails,
      if (clusterName != null) 'clusterName': clusterName,
      if (compatibleNodes != null) 'compatibleNodes': compatibleNodes,
      if (coveredNodes != null) 'coveredNodes': coveredNodes,
      if (managementType != null) 'managementType': managementType.value,
    };
  }
}

/// Contains information about Amazon ECS cluster runtime coverage details.
///
/// @nodoc
class CoverageEcsClusterDetails {
  /// The name of the Amazon ECS cluster.
  final String? clusterName;

  /// Information about the Amazon ECS container running on Amazon EC2 instance.
  final ContainerInstanceDetails? containerInstanceDetails;

  /// Information about the Fargate details associated with the Amazon ECS
  /// cluster.
  final FargateDetails? fargateDetails;

  CoverageEcsClusterDetails({
    this.clusterName,
    this.containerInstanceDetails,
    this.fargateDetails,
  });

  factory CoverageEcsClusterDetails.fromJson(Map<String, dynamic> json) {
    return CoverageEcsClusterDetails(
      clusterName: json['clusterName'] as String?,
      containerInstanceDetails: json['containerInstanceDetails'] != null
          ? ContainerInstanceDetails.fromJson(
              json['containerInstanceDetails'] as Map<String, dynamic>)
          : null,
      fargateDetails: json['fargateDetails'] != null
          ? FargateDetails.fromJson(
              json['fargateDetails'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final clusterName = this.clusterName;
    final containerInstanceDetails = this.containerInstanceDetails;
    final fargateDetails = this.fargateDetails;
    return {
      if (clusterName != null) 'clusterName': clusterName,
      if (containerInstanceDetails != null)
        'containerInstanceDetails': containerInstanceDetails,
      if (fargateDetails != null) 'fargateDetails': fargateDetails,
    };
  }
}

/// Contains information about the Amazon EC2 instance runtime coverage details.
///
/// @nodoc
class CoverageEc2InstanceDetails {
  /// Information about the installed security agent.
  final AgentDetails? agentDetails;

  /// The cluster ARN of the Amazon ECS cluster running on the Amazon EC2
  /// instance.
  final String? clusterArn;

  /// The Amazon EC2 instance ID.
  final String? instanceId;

  /// The instance type of the Amazon EC2 instance.
  final String? instanceType;

  /// Indicates how the GuardDuty security agent is managed for this resource.
  ///
  /// <ul>
  /// <li>
  /// <code>AUTO_MANAGED</code> indicates that GuardDuty deploys and manages
  /// updates for this resource.
  /// </li>
  /// <li>
  /// <code>MANUAL</code> indicates that you are responsible to deploy, update,
  /// and manage the GuardDuty security agent updates for this resource.
  /// </li>
  /// </ul> <note>
  /// The <code>DISABLED</code> status doesn't apply to Amazon EC2 instances and
  /// Amazon EKS clusters.
  /// </note>
  final ManagementType? managementType;

  CoverageEc2InstanceDetails({
    this.agentDetails,
    this.clusterArn,
    this.instanceId,
    this.instanceType,
    this.managementType,
  });

  factory CoverageEc2InstanceDetails.fromJson(Map<String, dynamic> json) {
    return CoverageEc2InstanceDetails(
      agentDetails: json['agentDetails'] != null
          ? AgentDetails.fromJson(json['agentDetails'] as Map<String, dynamic>)
          : null,
      clusterArn: json['clusterArn'] as String?,
      instanceId: json['instanceId'] as String?,
      instanceType: json['instanceType'] as String?,
      managementType:
          (json['managementType'] as String?)?.let(ManagementType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final agentDetails = this.agentDetails;
    final clusterArn = this.clusterArn;
    final instanceId = this.instanceId;
    final instanceType = this.instanceType;
    final managementType = this.managementType;
    return {
      if (agentDetails != null) 'agentDetails': agentDetails,
      if (clusterArn != null) 'clusterArn': clusterArn,
      if (instanceId != null) 'instanceId': instanceId,
      if (instanceType != null) 'instanceType': instanceType,
      if (managementType != null) 'managementType': managementType.value,
    };
  }
}

/// @nodoc
class ResourceType {
  static const eks = ResourceType._('EKS');
  static const ecs = ResourceType._('ECS');
  static const ec2 = ResourceType._('EC2');

  final String value;

  const ResourceType._(this.value);

  static const values = [eks, ecs, ec2];

  static ResourceType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ResourceType._(value));

  @override
  bool operator ==(other) => other is ResourceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information about the installed GuardDuty security agent.
///
/// @nodoc
class AgentDetails {
  /// Version of the installed GuardDuty security agent.
  final String? version;

  AgentDetails({
    this.version,
  });

  factory AgentDetails.fromJson(Map<String, dynamic> json) {
    return AgentDetails(
      version: json['version'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final version = this.version;
    return {
      if (version != null) 'version': version,
    };
  }
}

/// @nodoc
class ManagementType {
  static const autoManaged = ManagementType._('AUTO_MANAGED');
  static const manual = ManagementType._('MANUAL');
  static const disabled = ManagementType._('DISABLED');

  final String value;

  const ManagementType._(this.value);

  static const values = [autoManaged, manual, disabled];

  static ManagementType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ManagementType._(value));

  @override
  bool operator ==(other) => other is ManagementType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about Amazon Web Services Fargate details associated
/// with an Amazon ECS cluster.
///
/// @nodoc
class FargateDetails {
  /// Runtime coverage issues identified for the resource running on Amazon Web
  /// Services Fargate.
  final List<String>? issues;

  /// Indicates how the GuardDuty security agent is managed for this resource.
  ///
  /// <ul>
  /// <li>
  /// <code>AUTO_MANAGED</code> indicates that GuardDuty deploys and manages
  /// updates for this resource.
  /// </li>
  /// <li>
  /// <code>DISABLED</code> indicates that the deployment of the GuardDuty
  /// security agent is disabled for this resource.
  /// </li>
  /// </ul> <note>
  /// The <code>MANUAL</code> status doesn't apply to the Amazon Web Services
  /// Fargate (Amazon ECS only) woprkloads.
  /// </note>
  final ManagementType? managementType;

  FargateDetails({
    this.issues,
    this.managementType,
  });

  factory FargateDetails.fromJson(Map<String, dynamic> json) {
    return FargateDetails(
      issues:
          (json['issues'] as List?)?.nonNulls.map((e) => e as String).toList(),
      managementType:
          (json['managementType'] as String?)?.let(ManagementType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final issues = this.issues;
    final managementType = this.managementType;
    return {
      if (issues != null) 'issues': issues,
      if (managementType != null) 'managementType': managementType.value,
    };
  }
}

/// Contains information about the Amazon EC2 instance that is running the
/// Amazon ECS container.
///
/// @nodoc
class ContainerInstanceDetails {
  /// Represents total number of nodes in the Amazon ECS cluster.
  final int? compatibleContainerInstances;

  /// Represents the nodes in the Amazon ECS cluster that has a
  /// <code>HEALTHY</code> coverage status.
  final int? coveredContainerInstances;

  ContainerInstanceDetails({
    this.compatibleContainerInstances,
    this.coveredContainerInstances,
  });

  factory ContainerInstanceDetails.fromJson(Map<String, dynamic> json) {
    return ContainerInstanceDetails(
      compatibleContainerInstances:
          json['compatibleContainerInstances'] as int?,
      coveredContainerInstances: json['coveredContainerInstances'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final compatibleContainerInstances = this.compatibleContainerInstances;
    final coveredContainerInstances = this.coveredContainerInstances;
    return {
      if (compatibleContainerInstances != null)
        'compatibleContainerInstances': compatibleContainerInstances,
      if (coveredContainerInstances != null)
        'coveredContainerInstances': coveredContainerInstances,
    };
  }
}

/// Information about the installed EKS add-on (GuardDuty security agent).
///
/// @nodoc
class AddonDetails {
  /// Status of the installed EKS add-on.
  final String? addonStatus;

  /// Version of the installed EKS add-on.
  final String? addonVersion;

  AddonDetails({
    this.addonStatus,
    this.addonVersion,
  });

  factory AddonDetails.fromJson(Map<String, dynamic> json) {
    return AddonDetails(
      addonStatus: json['addonStatus'] as String?,
      addonVersion: json['addonVersion'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final addonStatus = this.addonStatus;
    final addonVersion = this.addonVersion;
    return {
      if (addonStatus != null) 'addonStatus': addonStatus,
      if (addonVersion != null) 'addonVersion': addonVersion,
    };
  }
}

/// Represents the criteria used in the filter.
///
/// @nodoc
class CoverageFilterCriteria {
  /// Represents a condition that when matched will be added to the response of
  /// the operation.
  final List<CoverageFilterCriterion>? filterCriterion;

  CoverageFilterCriteria({
    this.filterCriterion,
  });

  Map<String, dynamic> toJson() {
    final filterCriterion = this.filterCriterion;
    return {
      if (filterCriterion != null) 'filterCriterion': filterCriterion,
    };
  }
}

/// Information about the sorting criteria used in the coverage statistics.
///
/// @nodoc
class CoverageSortCriteria {
  /// Represents the field name used to sort the coverage details.
  /// <note>
  /// Replace the enum value <code>CLUSTER_NAME</code> with
  /// <code>EKS_CLUSTER_NAME</code>. <code>CLUSTER_NAME</code> has been
  /// deprecated.
  /// </note>
  final CoverageSortKey? attributeName;

  /// The order in which the sorted findings are to be displayed.
  final OrderBy? orderBy;

  CoverageSortCriteria({
    this.attributeName,
    this.orderBy,
  });

  Map<String, dynamic> toJson() {
    final attributeName = this.attributeName;
    final orderBy = this.orderBy;
    return {
      if (attributeName != null) 'attributeName': attributeName.value,
      if (orderBy != null) 'orderBy': orderBy.value,
    };
  }
}

/// @nodoc
class CoverageSortKey {
  static const accountId = CoverageSortKey._('ACCOUNT_ID');
  static const coverageStatus = CoverageSortKey._('COVERAGE_STATUS');
  static const issue = CoverageSortKey._('ISSUE');
  static const addonVersion = CoverageSortKey._('ADDON_VERSION');
  static const updatedAt = CoverageSortKey._('UPDATED_AT');
  static const clusterName = CoverageSortKey._('CLUSTER_NAME');
  static const eksClusterName = CoverageSortKey._('EKS_CLUSTER_NAME');
  static const ecsClusterName = CoverageSortKey._('ECS_CLUSTER_NAME');
  static const instanceId = CoverageSortKey._('INSTANCE_ID');

  final String value;

  const CoverageSortKey._(this.value);

  static const values = [
    accountId,
    coverageStatus,
    issue,
    addonVersion,
    updatedAt,
    clusterName,
    eksClusterName,
    ecsClusterName,
    instanceId
  ];

  static CoverageSortKey fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => CoverageSortKey._(value));

  @override
  bool operator ==(other) => other is CoverageSortKey && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Represents a condition that when matched will be added to the response of
/// the operation.
///
/// @nodoc
class CoverageFilterCriterion {
  /// An enum value representing possible filter fields.
  /// <note>
  /// Replace the enum value <code>CLUSTER_NAME</code> with
  /// <code>EKS_CLUSTER_NAME</code>. <code>CLUSTER_NAME</code> has been
  /// deprecated.
  /// </note>
  final CoverageFilterCriterionKey? criterionKey;

  /// Contains information about the condition.
  final CoverageFilterCondition? filterCondition;

  CoverageFilterCriterion({
    this.criterionKey,
    this.filterCondition,
  });

  Map<String, dynamic> toJson() {
    final criterionKey = this.criterionKey;
    final filterCondition = this.filterCondition;
    return {
      if (criterionKey != null) 'criterionKey': criterionKey.value,
      if (filterCondition != null) 'filterCondition': filterCondition,
    };
  }
}

/// @nodoc
class CoverageFilterCriterionKey {
  static const accountId = CoverageFilterCriterionKey._('ACCOUNT_ID');
  static const resourceType = CoverageFilterCriterionKey._('RESOURCE_TYPE');
  static const coverageStatus = CoverageFilterCriterionKey._('COVERAGE_STATUS');
  static const addonVersion = CoverageFilterCriterionKey._('ADDON_VERSION');
  static const clusterName = CoverageFilterCriterionKey._('CLUSTER_NAME');
  static const ecsClusterName =
      CoverageFilterCriterionKey._('ECS_CLUSTER_NAME');
  static const managementType = CoverageFilterCriterionKey._('MANAGEMENT_TYPE');
  static const eksClusterName =
      CoverageFilterCriterionKey._('EKS_CLUSTER_NAME');
  static const agentVersion = CoverageFilterCriterionKey._('AGENT_VERSION');
  static const instanceId = CoverageFilterCriterionKey._('INSTANCE_ID');
  static const clusterArn = CoverageFilterCriterionKey._('CLUSTER_ARN');

  final String value;

  const CoverageFilterCriterionKey._(this.value);

  static const values = [
    accountId,
    resourceType,
    coverageStatus,
    addonVersion,
    clusterName,
    ecsClusterName,
    managementType,
    eksClusterName,
    agentVersion,
    instanceId,
    clusterArn
  ];

  static CoverageFilterCriterionKey fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => CoverageFilterCriterionKey._(value));

  @override
  bool operator ==(other) =>
      other is CoverageFilterCriterionKey && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Represents a condition that when matched will be added to the response of
/// the operation.
///
/// @nodoc
class CoverageFilterCondition {
  /// Represents an equal condition that is applied to a single field while
  /// retrieving the coverage details.
  final List<String>? equals;

  /// Represents a not equal condition that is applied to a single field while
  /// retrieving the coverage details.
  final List<String>? notEquals;

  CoverageFilterCondition({
    this.equals,
    this.notEquals,
  });

  Map<String, dynamic> toJson() {
    final equals = this.equals;
    final notEquals = this.notEquals;
    return {
      if (equals != null) 'equals': equals,
      if (notEquals != null) 'notEquals': notEquals,
    };
  }
}

/// Contains the result of GuardDuty usage. If a UsageStatisticType is provided
/// the result for other types will be null.
///
/// @nodoc
class UsageStatistics {
  /// The usage statistic sum organized by account ID.
  final List<UsageAccountResult>? sumByAccount;

  /// The usage statistic sum organized by on data source.
  final List<UsageDataSourceResult>? sumByDataSource;

  /// The usage statistic sum organized by feature.
  final List<UsageFeatureResult>? sumByFeature;

  /// The usage statistic sum organized by resource.
  final List<UsageResourceResult>? sumByResource;

  /// Lists the top 50 accounts by feature that have generated the most GuardDuty
  /// usage, in the order from most to least expensive.
  ///
  /// Currently, this doesn't support <code>RDS_LOGIN_EVENTS</code>.
  final List<UsageTopAccountsResult>? topAccountsByFeature;

  /// Lists the top 50 resources that have generated the most GuardDuty usage, in
  /// order from most to least expensive.
  final List<UsageResourceResult>? topResources;

  UsageStatistics({
    this.sumByAccount,
    this.sumByDataSource,
    this.sumByFeature,
    this.sumByResource,
    this.topAccountsByFeature,
    this.topResources,
  });

  factory UsageStatistics.fromJson(Map<String, dynamic> json) {
    return UsageStatistics(
      sumByAccount: (json['sumByAccount'] as List?)
          ?.nonNulls
          .map((e) => UsageAccountResult.fromJson(e as Map<String, dynamic>))
          .toList(),
      sumByDataSource: (json['sumByDataSource'] as List?)
          ?.nonNulls
          .map((e) => UsageDataSourceResult.fromJson(e as Map<String, dynamic>))
          .toList(),
      sumByFeature: (json['sumByFeature'] as List?)
          ?.nonNulls
          .map((e) => UsageFeatureResult.fromJson(e as Map<String, dynamic>))
          .toList(),
      sumByResource: (json['sumByResource'] as List?)
          ?.nonNulls
          .map((e) => UsageResourceResult.fromJson(e as Map<String, dynamic>))
          .toList(),
      topAccountsByFeature: (json['topAccountsByFeature'] as List?)
          ?.nonNulls
          .map(
              (e) => UsageTopAccountsResult.fromJson(e as Map<String, dynamic>))
          .toList(),
      topResources: (json['topResources'] as List?)
          ?.nonNulls
          .map((e) => UsageResourceResult.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final sumByAccount = this.sumByAccount;
    final sumByDataSource = this.sumByDataSource;
    final sumByFeature = this.sumByFeature;
    final sumByResource = this.sumByResource;
    final topAccountsByFeature = this.topAccountsByFeature;
    final topResources = this.topResources;
    return {
      if (sumByAccount != null) 'sumByAccount': sumByAccount,
      if (sumByDataSource != null) 'sumByDataSource': sumByDataSource,
      if (sumByFeature != null) 'sumByFeature': sumByFeature,
      if (sumByResource != null) 'sumByResource': sumByResource,
      if (topAccountsByFeature != null)
        'topAccountsByFeature': topAccountsByFeature,
      if (topResources != null) 'topResources': topResources,
    };
  }
}

/// Contains information about the result of the total usage based on the
/// feature.
///
/// @nodoc
class UsageFeatureResult {
  /// The feature that generated the usage cost.
  final UsageFeature? feature;
  final Total? total;

  UsageFeatureResult({
    this.feature,
    this.total,
  });

  factory UsageFeatureResult.fromJson(Map<String, dynamic> json) {
    return UsageFeatureResult(
      feature: (json['feature'] as String?)?.let(UsageFeature.fromString),
      total: json['total'] != null
          ? Total.fromJson(json['total'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final feature = this.feature;
    final total = this.total;
    return {
      if (feature != null) 'feature': feature.value,
      if (total != null) 'total': total,
    };
  }
}

/// @nodoc
class UsageFeature {
  static const flowLogs = UsageFeature._('FLOW_LOGS');
  static const cloudTrail = UsageFeature._('CLOUD_TRAIL');
  static const dnsLogs = UsageFeature._('DNS_LOGS');
  static const s3DataEvents = UsageFeature._('S3_DATA_EVENTS');
  static const eksAuditLogs = UsageFeature._('EKS_AUDIT_LOGS');
  static const ebsMalwareProtection = UsageFeature._('EBS_MALWARE_PROTECTION');
  static const rdsLoginEvents = UsageFeature._('RDS_LOGIN_EVENTS');
  static const lambdaNetworkLogs = UsageFeature._('LAMBDA_NETWORK_LOGS');
  static const eksRuntimeMonitoring = UsageFeature._('EKS_RUNTIME_MONITORING');
  static const ec2RuntimeMonitoring = UsageFeature._('EC2_RUNTIME_MONITORING');
  static const fargateRuntimeMonitoring =
      UsageFeature._('FARGATE_RUNTIME_MONITORING');
  static const rdsDbiProtectionProvisioned =
      UsageFeature._('RDS_DBI_PROTECTION_PROVISIONED');
  static const rdsDbiProtectionServerless =
      UsageFeature._('RDS_DBI_PROTECTION_SERVERLESS');
  static const aiProtection = UsageFeature._('AI_PROTECTION');

  final String value;

  const UsageFeature._(this.value);

  static const values = [
    flowLogs,
    cloudTrail,
    dnsLogs,
    s3DataEvents,
    eksAuditLogs,
    ebsMalwareProtection,
    rdsLoginEvents,
    lambdaNetworkLogs,
    eksRuntimeMonitoring,
    ec2RuntimeMonitoring,
    fargateRuntimeMonitoring,
    rdsDbiProtectionProvisioned,
    rdsDbiProtectionServerless,
    aiProtection
  ];

  static UsageFeature fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => UsageFeature._(value));

  @override
  bool operator ==(other) => other is UsageFeature && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains the total usage with the corresponding currency unit for that
/// value.
///
/// @nodoc
class Total {
  /// The total usage.
  final String? amount;

  /// The currency unit that the amount is given in.
  final String? unit;

  Total({
    this.amount,
    this.unit,
  });

  factory Total.fromJson(Map<String, dynamic> json) {
    return Total(
      amount: json['amount'] as String?,
      unit: json['unit'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final amount = this.amount;
    final unit = this.unit;
    return {
      if (amount != null) 'amount': amount,
      if (unit != null) 'unit': unit,
    };
  }
}

/// Contains information on the sum of usage based on an Amazon Web Services
/// resource.
///
/// @nodoc
class UsageResourceResult {
  /// The Amazon Web Services resource that generated usage.
  final String? resource;

  /// Represents the sum total of usage for the specified resource type.
  final Total? total;

  UsageResourceResult({
    this.resource,
    this.total,
  });

  factory UsageResourceResult.fromJson(Map<String, dynamic> json) {
    return UsageResourceResult(
      resource: json['resource'] as String?,
      total: json['total'] != null
          ? Total.fromJson(json['total'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final resource = this.resource;
    final total = this.total;
    return {
      if (resource != null) 'resource': resource,
      if (total != null) 'total': total,
    };
  }
}

/// Contains information on the result of usage based on data source type.
///
/// @nodoc
class UsageDataSourceResult {
  /// The data source type that generated usage.
  final DataSource? dataSource;

  /// Represents the total of usage for the specified data source.
  final Total? total;

  UsageDataSourceResult({
    this.dataSource,
    this.total,
  });

  factory UsageDataSourceResult.fromJson(Map<String, dynamic> json) {
    return UsageDataSourceResult(
      dataSource: (json['dataSource'] as String?)?.let(DataSource.fromString),
      total: json['total'] != null
          ? Total.fromJson(json['total'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final dataSource = this.dataSource;
    final total = this.total;
    return {
      if (dataSource != null) 'dataSource': dataSource.value,
      if (total != null) 'total': total,
    };
  }
}

/// @nodoc
class DataSource {
  static const flowLogs = DataSource._('FLOW_LOGS');
  static const cloudTrail = DataSource._('CLOUD_TRAIL');
  static const dnsLogs = DataSource._('DNS_LOGS');
  static const s3Logs = DataSource._('S3_LOGS');
  static const kubernetesAuditLogs = DataSource._('KUBERNETES_AUDIT_LOGS');
  static const ec2MalwareScan = DataSource._('EC2_MALWARE_SCAN');

  final String value;

  const DataSource._(this.value);

  static const values = [
    flowLogs,
    cloudTrail,
    dnsLogs,
    s3Logs,
    kubernetesAuditLogs,
    ec2MalwareScan
  ];

  static DataSource fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => DataSource._(value));

  @override
  bool operator ==(other) => other is DataSource && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information about the usage statistics, calculated by top accounts by
/// feature.
///
/// @nodoc
class UsageTopAccountsResult {
  /// The accounts that contributed to the total usage cost.
  final List<UsageTopAccountResult>? accounts;

  /// Features by which you can generate the usage statistics.
  ///
  /// <code>RDS_LOGIN_EVENTS</code> is currently not supported with
  /// <code>topAccountsByFeature</code>.
  final UsageFeature? feature;

  UsageTopAccountsResult({
    this.accounts,
    this.feature,
  });

  factory UsageTopAccountsResult.fromJson(Map<String, dynamic> json) {
    return UsageTopAccountsResult(
      accounts: (json['accounts'] as List?)
          ?.nonNulls
          .map((e) => UsageTopAccountResult.fromJson(e as Map<String, dynamic>))
          .toList(),
      feature: (json['feature'] as String?)?.let(UsageFeature.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final accounts = this.accounts;
    final feature = this.feature;
    return {
      if (accounts != null) 'accounts': accounts,
      if (feature != null) 'feature': feature.value,
    };
  }
}

/// Contains information on the total of usage based on the topmost 50 account
/// IDs.
///
/// @nodoc
class UsageTopAccountResult {
  /// The unique account ID.
  final String? accountId;
  final Total? total;

  UsageTopAccountResult({
    this.accountId,
    this.total,
  });

  factory UsageTopAccountResult.fromJson(Map<String, dynamic> json) {
    return UsageTopAccountResult(
      accountId: json['accountId'] as String?,
      total: json['total'] != null
          ? Total.fromJson(json['total'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final accountId = this.accountId;
    final total = this.total;
    return {
      if (accountId != null) 'accountId': accountId,
      if (total != null) 'total': total,
    };
  }
}

/// Contains information on the total of usage based on account IDs.
///
/// @nodoc
class UsageAccountResult {
  /// The Account ID that generated usage.
  final String? accountId;

  /// Represents the total of usage for the Account ID.
  final Total? total;

  UsageAccountResult({
    this.accountId,
    this.total,
  });

  factory UsageAccountResult.fromJson(Map<String, dynamic> json) {
    return UsageAccountResult(
      accountId: json['accountId'] as String?,
      total: json['total'] != null
          ? Total.fromJson(json['total'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final accountId = this.accountId;
    final total = this.total;
    return {
      if (accountId != null) 'accountId': accountId,
      if (total != null) 'total': total,
    };
  }
}

/// @nodoc
class UsageStatisticType {
  static const sumByAccount = UsageStatisticType._('SUM_BY_ACCOUNT');
  static const sumByDataSource = UsageStatisticType._('SUM_BY_DATA_SOURCE');
  static const sumByResource = UsageStatisticType._('SUM_BY_RESOURCE');
  static const topResources = UsageStatisticType._('TOP_RESOURCES');
  static const sumByFeatures = UsageStatisticType._('SUM_BY_FEATURES');
  static const topAccountsByFeature =
      UsageStatisticType._('TOP_ACCOUNTS_BY_FEATURE');

  final String value;

  const UsageStatisticType._(this.value);

  static const values = [
    sumByAccount,
    sumByDataSource,
    sumByResource,
    topResources,
    sumByFeatures,
    topAccountsByFeature
  ];

  static UsageStatisticType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => UsageStatisticType._(value));

  @override
  bool operator ==(other) =>
      other is UsageStatisticType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the criteria used to query usage statistics.
///
/// @nodoc
class UsageCriteria {
  /// The account IDs to aggregate usage statistics from.
  final List<String>? accountIds;

  /// The data sources to aggregate usage statistics from.
  final List<DataSource>? dataSources;

  /// The features to aggregate usage statistics from.
  final List<UsageFeature>? features;

  /// The resources to aggregate usage statistics from. Only accepts exact
  /// resource names.
  final List<String>? resources;

  UsageCriteria({
    this.accountIds,
    this.dataSources,
    this.features,
    this.resources,
  });

  Map<String, dynamic> toJson() {
    final accountIds = this.accountIds;
    final dataSources = this.dataSources;
    final features = this.features;
    final resources = this.resources;
    return {
      if (accountIds != null) 'accountIds': accountIds,
      if (dataSources != null)
        'dataSources': dataSources.map((e) => e.value).toList(),
      if (features != null) 'features': features.map((e) => e.value).toList(),
      if (resources != null) 'resources': resources,
    };
  }
}

/// @nodoc
class TrustedEntitySetFormat {
  static const txt = TrustedEntitySetFormat._('TXT');
  static const stix = TrustedEntitySetFormat._('STIX');
  static const otxCsv = TrustedEntitySetFormat._('OTX_CSV');
  static const alienVault = TrustedEntitySetFormat._('ALIEN_VAULT');
  static const proofPoint = TrustedEntitySetFormat._('PROOF_POINT');
  static const fireEye = TrustedEntitySetFormat._('FIRE_EYE');

  final String value;

  const TrustedEntitySetFormat._(this.value);

  static const values = [txt, stix, otxCsv, alienVault, proofPoint, fireEye];

  static TrustedEntitySetFormat fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TrustedEntitySetFormat._(value));

  @override
  bool operator ==(other) =>
      other is TrustedEntitySetFormat && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class TrustedEntitySetStatus {
  static const inactive = TrustedEntitySetStatus._('INACTIVE');
  static const activating = TrustedEntitySetStatus._('ACTIVATING');
  static const active = TrustedEntitySetStatus._('ACTIVE');
  static const deactivating = TrustedEntitySetStatus._('DEACTIVATING');
  static const error = TrustedEntitySetStatus._('ERROR');
  static const deletePending = TrustedEntitySetStatus._('DELETE_PENDING');
  static const deleted = TrustedEntitySetStatus._('DELETED');

  final String value;

  const TrustedEntitySetStatus._(this.value);

  static const values = [
    inactive,
    activating,
    active,
    deactivating,
    error,
    deletePending,
    deleted
  ];

  static TrustedEntitySetStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TrustedEntitySetStatus._(value));

  @override
  bool operator ==(other) =>
      other is TrustedEntitySetStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ThreatIntelSetFormat {
  static const txt = ThreatIntelSetFormat._('TXT');
  static const stix = ThreatIntelSetFormat._('STIX');
  static const otxCsv = ThreatIntelSetFormat._('OTX_CSV');
  static const alienVault = ThreatIntelSetFormat._('ALIEN_VAULT');
  static const proofPoint = ThreatIntelSetFormat._('PROOF_POINT');
  static const fireEye = ThreatIntelSetFormat._('FIRE_EYE');

  final String value;

  const ThreatIntelSetFormat._(this.value);

  static const values = [txt, stix, otxCsv, alienVault, proofPoint, fireEye];

  static ThreatIntelSetFormat fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ThreatIntelSetFormat._(value));

  @override
  bool operator ==(other) =>
      other is ThreatIntelSetFormat && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ThreatIntelSetStatus {
  static const inactive = ThreatIntelSetStatus._('INACTIVE');
  static const activating = ThreatIntelSetStatus._('ACTIVATING');
  static const active = ThreatIntelSetStatus._('ACTIVE');
  static const deactivating = ThreatIntelSetStatus._('DEACTIVATING');
  static const error = ThreatIntelSetStatus._('ERROR');
  static const deletePending = ThreatIntelSetStatus._('DELETE_PENDING');
  static const deleted = ThreatIntelSetStatus._('DELETED');

  final String value;

  const ThreatIntelSetStatus._(this.value);

  static const values = [
    inactive,
    activating,
    active,
    deactivating,
    error,
    deletePending,
    deleted
  ];

  static ThreatIntelSetStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ThreatIntelSetStatus._(value));

  @override
  bool operator ==(other) =>
      other is ThreatIntelSetStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ThreatEntitySetFormat {
  static const txt = ThreatEntitySetFormat._('TXT');
  static const stix = ThreatEntitySetFormat._('STIX');
  static const otxCsv = ThreatEntitySetFormat._('OTX_CSV');
  static const alienVault = ThreatEntitySetFormat._('ALIEN_VAULT');
  static const proofPoint = ThreatEntitySetFormat._('PROOF_POINT');
  static const fireEye = ThreatEntitySetFormat._('FIRE_EYE');

  final String value;

  const ThreatEntitySetFormat._(this.value);

  static const values = [txt, stix, otxCsv, alienVault, proofPoint, fireEye];

  static ThreatEntitySetFormat fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ThreatEntitySetFormat._(value));

  @override
  bool operator ==(other) =>
      other is ThreatEntitySetFormat && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ThreatEntitySetStatus {
  static const inactive = ThreatEntitySetStatus._('INACTIVE');
  static const activating = ThreatEntitySetStatus._('ACTIVATING');
  static const active = ThreatEntitySetStatus._('ACTIVE');
  static const deactivating = ThreatEntitySetStatus._('DEACTIVATING');
  static const error = ThreatEntitySetStatus._('ERROR');
  static const deletePending = ThreatEntitySetStatus._('DELETE_PENDING');
  static const deleted = ThreatEntitySetStatus._('DELETED');

  final String value;

  const ThreatEntitySetStatus._(this.value);

  static const values = [
    inactive,
    activating,
    active,
    deactivating,
    error,
    deletePending,
    deleted
  ];

  static ThreatEntitySetStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ThreatEntitySetStatus._(value));

  @override
  bool operator ==(other) =>
      other is ThreatEntitySetStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Provides details of the GuardDuty member account that uses a free trial
/// service.
///
/// @nodoc
class AccountFreeTrialInfo {
  /// The account identifier of the GuardDuty member account.
  final String? accountId;

  /// Describes the data source enabled for the GuardDuty member account.
  final DataSourcesFreeTrial? dataSources;

  /// A list of features enabled for the GuardDuty account.
  final List<FreeTrialFeatureConfigurationResult>? features;

  AccountFreeTrialInfo({
    this.accountId,
    this.dataSources,
    this.features,
  });

  factory AccountFreeTrialInfo.fromJson(Map<String, dynamic> json) {
    return AccountFreeTrialInfo(
      accountId: json['accountId'] as String?,
      dataSources: json['dataSources'] != null
          ? DataSourcesFreeTrial.fromJson(
              json['dataSources'] as Map<String, dynamic>)
          : null,
      features: (json['features'] as List?)
          ?.nonNulls
          .map((e) => FreeTrialFeatureConfigurationResult.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final accountId = this.accountId;
    final dataSources = this.dataSources;
    final features = this.features;
    return {
      if (accountId != null) 'accountId': accountId,
      if (dataSources != null) 'dataSources': dataSources,
      if (features != null) 'features': features,
    };
  }
}

/// Contains information about which data sources are enabled for the GuardDuty
/// member account.
///
/// @nodoc
class DataSourcesFreeTrial {
  /// Describes whether any Amazon Web Services CloudTrail management event logs
  /// are enabled as data sources.
  final DataSourceFreeTrial? cloudTrail;

  /// Describes whether any DNS logs are enabled as data sources.
  final DataSourceFreeTrial? dnsLogs;

  /// Describes whether any VPC Flow logs are enabled as data sources.
  final DataSourceFreeTrial? flowLogs;

  /// Describes whether any Kubernetes logs are enabled as data sources.
  final KubernetesDataSourceFreeTrial? kubernetes;

  /// Describes whether Malware Protection is enabled as a data source.
  final MalwareProtectionDataSourceFreeTrial? malwareProtection;

  /// Describes whether any S3 data event logs are enabled as data sources.
  final DataSourceFreeTrial? s3Logs;

  DataSourcesFreeTrial({
    this.cloudTrail,
    this.dnsLogs,
    this.flowLogs,
    this.kubernetes,
    this.malwareProtection,
    this.s3Logs,
  });

  factory DataSourcesFreeTrial.fromJson(Map<String, dynamic> json) {
    return DataSourcesFreeTrial(
      cloudTrail: json['cloudTrail'] != null
          ? DataSourceFreeTrial.fromJson(
              json['cloudTrail'] as Map<String, dynamic>)
          : null,
      dnsLogs: json['dnsLogs'] != null
          ? DataSourceFreeTrial.fromJson(
              json['dnsLogs'] as Map<String, dynamic>)
          : null,
      flowLogs: json['flowLogs'] != null
          ? DataSourceFreeTrial.fromJson(
              json['flowLogs'] as Map<String, dynamic>)
          : null,
      kubernetes: json['kubernetes'] != null
          ? KubernetesDataSourceFreeTrial.fromJson(
              json['kubernetes'] as Map<String, dynamic>)
          : null,
      malwareProtection: json['malwareProtection'] != null
          ? MalwareProtectionDataSourceFreeTrial.fromJson(
              json['malwareProtection'] as Map<String, dynamic>)
          : null,
      s3Logs: json['s3Logs'] != null
          ? DataSourceFreeTrial.fromJson(json['s3Logs'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final cloudTrail = this.cloudTrail;
    final dnsLogs = this.dnsLogs;
    final flowLogs = this.flowLogs;
    final kubernetes = this.kubernetes;
    final malwareProtection = this.malwareProtection;
    final s3Logs = this.s3Logs;
    return {
      if (cloudTrail != null) 'cloudTrail': cloudTrail,
      if (dnsLogs != null) 'dnsLogs': dnsLogs,
      if (flowLogs != null) 'flowLogs': flowLogs,
      if (kubernetes != null) 'kubernetes': kubernetes,
      if (malwareProtection != null) 'malwareProtection': malwareProtection,
      if (s3Logs != null) 's3Logs': s3Logs,
    };
  }
}

/// Contains information about the free trial period for a feature.
///
/// @nodoc
class FreeTrialFeatureConfigurationResult {
  /// The number of the remaining free trial days for the feature.
  final int? freeTrialDaysRemaining;

  /// The name of the feature for which the free trial is configured.
  final FreeTrialFeatureResult? name;

  FreeTrialFeatureConfigurationResult({
    this.freeTrialDaysRemaining,
    this.name,
  });

  factory FreeTrialFeatureConfigurationResult.fromJson(
      Map<String, dynamic> json) {
    return FreeTrialFeatureConfigurationResult(
      freeTrialDaysRemaining: json['freeTrialDaysRemaining'] as int?,
      name: (json['name'] as String?)?.let(FreeTrialFeatureResult.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final freeTrialDaysRemaining = this.freeTrialDaysRemaining;
    final name = this.name;
    return {
      if (freeTrialDaysRemaining != null)
        'freeTrialDaysRemaining': freeTrialDaysRemaining,
      if (name != null) 'name': name.value,
    };
  }
}

/// @nodoc
class FreeTrialFeatureResult {
  static const flowLogs = FreeTrialFeatureResult._('FLOW_LOGS');
  static const cloudTrail = FreeTrialFeatureResult._('CLOUD_TRAIL');
  static const dnsLogs = FreeTrialFeatureResult._('DNS_LOGS');
  static const s3DataEvents = FreeTrialFeatureResult._('S3_DATA_EVENTS');
  static const eksAuditLogs = FreeTrialFeatureResult._('EKS_AUDIT_LOGS');
  static const ebsMalwareProtection =
      FreeTrialFeatureResult._('EBS_MALWARE_PROTECTION');
  static const rdsLoginEvents = FreeTrialFeatureResult._('RDS_LOGIN_EVENTS');
  static const lambdaNetworkLogs =
      FreeTrialFeatureResult._('LAMBDA_NETWORK_LOGS');
  static const eksRuntimeMonitoring =
      FreeTrialFeatureResult._('EKS_RUNTIME_MONITORING');
  static const ec2RuntimeMonitoring =
      FreeTrialFeatureResult._('EC2_RUNTIME_MONITORING');
  static const fargateRuntimeMonitoring =
      FreeTrialFeatureResult._('FARGATE_RUNTIME_MONITORING');
  static const aiProtection = FreeTrialFeatureResult._('AI_PROTECTION');

  final String value;

  const FreeTrialFeatureResult._(this.value);

  static const values = [
    flowLogs,
    cloudTrail,
    dnsLogs,
    s3DataEvents,
    eksAuditLogs,
    ebsMalwareProtection,
    rdsLoginEvents,
    lambdaNetworkLogs,
    eksRuntimeMonitoring,
    ec2RuntimeMonitoring,
    fargateRuntimeMonitoring,
    aiProtection
  ];

  static FreeTrialFeatureResult fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => FreeTrialFeatureResult._(value));

  @override
  bool operator ==(other) =>
      other is FreeTrialFeatureResult && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about which data sources are enabled for the GuardDuty
/// member account.
///
/// @nodoc
class DataSourceFreeTrial {
  /// A value that specifies the number of days left to use each enabled data
  /// source.
  final int? freeTrialDaysRemaining;

  DataSourceFreeTrial({
    this.freeTrialDaysRemaining,
  });

  factory DataSourceFreeTrial.fromJson(Map<String, dynamic> json) {
    return DataSourceFreeTrial(
      freeTrialDaysRemaining: json['freeTrialDaysRemaining'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final freeTrialDaysRemaining = this.freeTrialDaysRemaining;
    return {
      if (freeTrialDaysRemaining != null)
        'freeTrialDaysRemaining': freeTrialDaysRemaining,
    };
  }
}

/// Provides details about the Kubernetes resources when it is enabled as a data
/// source.
///
/// @nodoc
class KubernetesDataSourceFreeTrial {
  /// Describes whether Kubernetes audit logs are enabled as a data source.
  final DataSourceFreeTrial? auditLogs;

  KubernetesDataSourceFreeTrial({
    this.auditLogs,
  });

  factory KubernetesDataSourceFreeTrial.fromJson(Map<String, dynamic> json) {
    return KubernetesDataSourceFreeTrial(
      auditLogs: json['auditLogs'] != null
          ? DataSourceFreeTrial.fromJson(
              json['auditLogs'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final auditLogs = this.auditLogs;
    return {
      if (auditLogs != null) 'auditLogs': auditLogs,
    };
  }
}

/// Provides details about Malware Protection when it is enabled as a data
/// source.
///
/// @nodoc
class MalwareProtectionDataSourceFreeTrial {
  /// Describes whether Malware Protection for EC2 instances with findings is
  /// enabled as a data source.
  final DataSourceFreeTrial? scanEc2InstanceWithFindings;

  MalwareProtectionDataSourceFreeTrial({
    this.scanEc2InstanceWithFindings,
  });

  factory MalwareProtectionDataSourceFreeTrial.fromJson(
      Map<String, dynamic> json) {
    return MalwareProtectionDataSourceFreeTrial(
      scanEc2InstanceWithFindings: json['scanEc2InstanceWithFindings'] != null
          ? DataSourceFreeTrial.fromJson(
              json['scanEc2InstanceWithFindings'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final scanEc2InstanceWithFindings = this.scanEc2InstanceWithFindings;
    return {
      if (scanEc2InstanceWithFindings != null)
        'scanEc2InstanceWithFindings': scanEc2InstanceWithFindings,
    };
  }
}

/// Information about GuardDuty coverage statistics for members in your Amazon
/// Web Services organization.
///
/// @nodoc
class OrganizationDetails {
  /// Information about the GuardDuty coverage statistics for members in your
  /// Amazon Web Services organization.
  final OrganizationStatistics? organizationStatistics;

  /// The timestamp at which the organization statistics was last updated. This is
  /// in UTC format.
  final DateTime? updatedAt;

  OrganizationDetails({
    this.organizationStatistics,
    this.updatedAt,
  });

  factory OrganizationDetails.fromJson(Map<String, dynamic> json) {
    return OrganizationDetails(
      organizationStatistics: json['organizationStatistics'] != null
          ? OrganizationStatistics.fromJson(
              json['organizationStatistics'] as Map<String, dynamic>)
          : null,
      updatedAt: timeStampFromJson(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final organizationStatistics = this.organizationStatistics;
    final updatedAt = this.updatedAt;
    return {
      if (organizationStatistics != null)
        'organizationStatistics': organizationStatistics,
      if (updatedAt != null) 'updatedAt': unixTimestampToJson(updatedAt),
    };
  }
}

/// Information about the coverage statistics of the features for the entire
/// Amazon Web Services organization.
///
/// When you create a new Amazon Web Services organization, it might take up to
/// 24 hours to generate the statistics summary for this organization.
///
/// @nodoc
class OrganizationStatistics {
  /// Total number of active accounts in your Amazon Web Services organization
  /// that are associated with GuardDuty.
  final int? activeAccountsCount;

  /// Retrieves the coverage statistics for each feature.
  final List<OrganizationFeatureStatistics>? countByFeature;

  /// Total number of accounts that have enabled GuardDuty.
  final int? enabledAccountsCount;

  /// Total number of accounts in your Amazon Web Services organization that are
  /// associated with GuardDuty.
  final int? memberAccountsCount;

  /// Total number of accounts in your Amazon Web Services organization.
  final int? totalAccountsCount;

  OrganizationStatistics({
    this.activeAccountsCount,
    this.countByFeature,
    this.enabledAccountsCount,
    this.memberAccountsCount,
    this.totalAccountsCount,
  });

  factory OrganizationStatistics.fromJson(Map<String, dynamic> json) {
    return OrganizationStatistics(
      activeAccountsCount: json['activeAccountsCount'] as int?,
      countByFeature: (json['countByFeature'] as List?)
          ?.nonNulls
          .map((e) =>
              OrganizationFeatureStatistics.fromJson(e as Map<String, dynamic>))
          .toList(),
      enabledAccountsCount: json['enabledAccountsCount'] as int?,
      memberAccountsCount: json['memberAccountsCount'] as int?,
      totalAccountsCount: json['totalAccountsCount'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final activeAccountsCount = this.activeAccountsCount;
    final countByFeature = this.countByFeature;
    final enabledAccountsCount = this.enabledAccountsCount;
    final memberAccountsCount = this.memberAccountsCount;
    final totalAccountsCount = this.totalAccountsCount;
    return {
      if (activeAccountsCount != null)
        'activeAccountsCount': activeAccountsCount,
      if (countByFeature != null) 'countByFeature': countByFeature,
      if (enabledAccountsCount != null)
        'enabledAccountsCount': enabledAccountsCount,
      if (memberAccountsCount != null)
        'memberAccountsCount': memberAccountsCount,
      if (totalAccountsCount != null) 'totalAccountsCount': totalAccountsCount,
    };
  }
}

/// Information about the number of accounts that have enabled a specific
/// feature.
///
/// @nodoc
class OrganizationFeatureStatistics {
  /// Name of the additional configuration.
  final List<OrganizationFeatureStatisticsAdditionalConfiguration>?
      additionalConfiguration;

  /// Total number of accounts that have enabled a specific feature.
  final int? enabledAccountsCount;

  /// Name of the feature.
  final OrgFeature? name;

  OrganizationFeatureStatistics({
    this.additionalConfiguration,
    this.enabledAccountsCount,
    this.name,
  });

  factory OrganizationFeatureStatistics.fromJson(Map<String, dynamic> json) {
    return OrganizationFeatureStatistics(
      additionalConfiguration: (json['additionalConfiguration'] as List?)
          ?.nonNulls
          .map((e) =>
              OrganizationFeatureStatisticsAdditionalConfiguration.fromJson(
                  e as Map<String, dynamic>))
          .toList(),
      enabledAccountsCount: json['enabledAccountsCount'] as int?,
      name: (json['name'] as String?)?.let(OrgFeature.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final additionalConfiguration = this.additionalConfiguration;
    final enabledAccountsCount = this.enabledAccountsCount;
    final name = this.name;
    return {
      if (additionalConfiguration != null)
        'additionalConfiguration': additionalConfiguration,
      if (enabledAccountsCount != null)
        'enabledAccountsCount': enabledAccountsCount,
      if (name != null) 'name': name.value,
    };
  }
}

/// Information about the coverage statistic for the additional configuration of
/// the feature.
///
/// @nodoc
class OrganizationFeatureStatisticsAdditionalConfiguration {
  /// Total number of accounts that have enabled the additional configuration.
  final int? enabledAccountsCount;

  /// Name of the additional configuration within a feature.
  final OrgFeatureAdditionalConfiguration? name;

  OrganizationFeatureStatisticsAdditionalConfiguration({
    this.enabledAccountsCount,
    this.name,
  });

  factory OrganizationFeatureStatisticsAdditionalConfiguration.fromJson(
      Map<String, dynamic> json) {
    return OrganizationFeatureStatisticsAdditionalConfiguration(
      enabledAccountsCount: json['enabledAccountsCount'] as int?,
      name: (json['name'] as String?)
          ?.let(OrgFeatureAdditionalConfiguration.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final enabledAccountsCount = this.enabledAccountsCount;
    final name = this.name;
    return {
      if (enabledAccountsCount != null)
        'enabledAccountsCount': enabledAccountsCount,
      if (name != null) 'name': name.value,
    };
  }
}

/// Contains information on which data sources are enabled for a member account.
///
/// @nodoc
class MemberDataSourceConfiguration {
  /// The account ID for the member account.
  final String accountId;

  /// Contains information on the status of data sources for the account.
  final DataSourceConfigurationsResult dataSources;

  /// Contains information about the status of the features for the member
  /// account.
  final List<MemberFeaturesConfigurationResult>? features;

  MemberDataSourceConfiguration({
    required this.accountId,
    required this.dataSources,
    this.features,
  });

  factory MemberDataSourceConfiguration.fromJson(Map<String, dynamic> json) {
    return MemberDataSourceConfiguration(
      accountId: (json['accountId'] as String?) ?? '',
      dataSources: DataSourceConfigurationsResult.fromJson(
          (json['dataSources'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      features: (json['features'] as List?)
          ?.nonNulls
          .map((e) => MemberFeaturesConfigurationResult.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final accountId = this.accountId;
    final dataSources = this.dataSources;
    final features = this.features;
    return {
      'accountId': accountId,
      'dataSources': dataSources,
      if (features != null) 'features': features,
    };
  }
}

/// Contains information on the status of data sources for the detector.
///
/// @nodoc
class DataSourceConfigurationsResult {
  /// An object that contains information on the status of CloudTrail as a data
  /// source.
  final CloudTrailConfigurationResult cloudTrail;

  /// An object that contains information on the status of DNS logs as a data
  /// source.
  final DNSLogsConfigurationResult dNSLogs;

  /// An object that contains information on the status of VPC flow logs as a data
  /// source.
  final FlowLogsConfigurationResult flowLogs;

  /// An object that contains information on the status of S3 Data event logs as a
  /// data source.
  final S3LogsConfigurationResult s3Logs;

  /// An object that contains information on the status of all Kubernetes data
  /// sources.
  final KubernetesConfigurationResult? kubernetes;

  /// Describes the configuration of Malware Protection data sources.
  final MalwareProtectionConfigurationResult? malwareProtection;

  DataSourceConfigurationsResult({
    required this.cloudTrail,
    required this.dNSLogs,
    required this.flowLogs,
    required this.s3Logs,
    this.kubernetes,
    this.malwareProtection,
  });

  factory DataSourceConfigurationsResult.fromJson(Map<String, dynamic> json) {
    return DataSourceConfigurationsResult(
      cloudTrail: CloudTrailConfigurationResult.fromJson(
          (json['cloudTrail'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      dNSLogs: DNSLogsConfigurationResult.fromJson(
          (json['dnsLogs'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      flowLogs: FlowLogsConfigurationResult.fromJson(
          (json['flowLogs'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      s3Logs: S3LogsConfigurationResult.fromJson(
          (json['s3Logs'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      kubernetes: json['kubernetes'] != null
          ? KubernetesConfigurationResult.fromJson(
              json['kubernetes'] as Map<String, dynamic>)
          : null,
      malwareProtection: json['malwareProtection'] != null
          ? MalwareProtectionConfigurationResult.fromJson(
              json['malwareProtection'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final cloudTrail = this.cloudTrail;
    final dNSLogs = this.dNSLogs;
    final flowLogs = this.flowLogs;
    final s3Logs = this.s3Logs;
    final kubernetes = this.kubernetes;
    final malwareProtection = this.malwareProtection;
    return {
      'cloudTrail': cloudTrail,
      'dnsLogs': dNSLogs,
      'flowLogs': flowLogs,
      's3Logs': s3Logs,
      if (kubernetes != null) 'kubernetes': kubernetes,
      if (malwareProtection != null) 'malwareProtection': malwareProtection,
    };
  }
}

/// Contains information about the features for the member account.
///
/// @nodoc
class MemberFeaturesConfigurationResult {
  /// Indicates the additional configuration of the feature that is configured for
  /// the member account.
  final List<MemberAdditionalConfigurationResult>? additionalConfiguration;

  /// Indicates the name of the feature that is enabled for the detector.
  final OrgFeature? name;

  /// Indicates the status of the feature that is enabled for the detector.
  final FeatureStatus? status;

  /// The timestamp at which the feature object was updated.
  final DateTime? updatedAt;

  MemberFeaturesConfigurationResult({
    this.additionalConfiguration,
    this.name,
    this.status,
    this.updatedAt,
  });

  factory MemberFeaturesConfigurationResult.fromJson(
      Map<String, dynamic> json) {
    return MemberFeaturesConfigurationResult(
      additionalConfiguration: (json['additionalConfiguration'] as List?)
          ?.nonNulls
          .map((e) => MemberAdditionalConfigurationResult.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      name: (json['name'] as String?)?.let(OrgFeature.fromString),
      status: (json['status'] as String?)?.let(FeatureStatus.fromString),
      updatedAt: timeStampFromJson(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final additionalConfiguration = this.additionalConfiguration;
    final name = this.name;
    final status = this.status;
    final updatedAt = this.updatedAt;
    return {
      if (additionalConfiguration != null)
        'additionalConfiguration': additionalConfiguration,
      if (name != null) 'name': name.value,
      if (status != null) 'status': status.value,
      if (updatedAt != null) 'updatedAt': unixTimestampToJson(updatedAt),
    };
  }
}

/// Information about the additional configuration for the member account.
///
/// @nodoc
class MemberAdditionalConfigurationResult {
  /// Indicates the name of the additional configuration that is set for the
  /// member account.
  final OrgFeatureAdditionalConfiguration? name;

  /// Indicates the status of the additional configuration that is set for the
  /// member account.
  final FeatureStatus? status;

  /// The timestamp at which the additional configuration was set for the member
  /// account. This is in UTC format.
  final DateTime? updatedAt;

  MemberAdditionalConfigurationResult({
    this.name,
    this.status,
    this.updatedAt,
  });

  factory MemberAdditionalConfigurationResult.fromJson(
      Map<String, dynamic> json) {
    return MemberAdditionalConfigurationResult(
      name: (json['name'] as String?)
          ?.let(OrgFeatureAdditionalConfiguration.fromString),
      status: (json['status'] as String?)?.let(FeatureStatus.fromString),
      updatedAt: timeStampFromJson(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final status = this.status;
    final updatedAt = this.updatedAt;
    return {
      if (name != null) 'name': name.value,
      if (status != null) 'status': status.value,
      if (updatedAt != null) 'updatedAt': unixTimestampToJson(updatedAt),
    };
  }
}

/// Contains information on the status of CloudTrail as a data source for the
/// detector.
///
/// @nodoc
class CloudTrailConfigurationResult {
  /// Describes whether CloudTrail is enabled as a data source for the detector.
  final DataSourceStatus status;

  CloudTrailConfigurationResult({
    required this.status,
  });

  factory CloudTrailConfigurationResult.fromJson(Map<String, dynamic> json) {
    return CloudTrailConfigurationResult(
      status: DataSourceStatus.fromString((json['status'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    return {
      'status': status.value,
    };
  }
}

/// Contains information on the status of DNS logs as a data source.
///
/// @nodoc
class DNSLogsConfigurationResult {
  /// Denotes whether DNS logs is enabled as a data source.
  final DataSourceStatus status;

  DNSLogsConfigurationResult({
    required this.status,
  });

  factory DNSLogsConfigurationResult.fromJson(Map<String, dynamic> json) {
    return DNSLogsConfigurationResult(
      status: DataSourceStatus.fromString((json['status'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    return {
      'status': status.value,
    };
  }
}

/// Contains information on the status of VPC flow logs as a data source.
///
/// @nodoc
class FlowLogsConfigurationResult {
  /// Denotes whether VPC flow logs is enabled as a data source.
  final DataSourceStatus status;

  FlowLogsConfigurationResult({
    required this.status,
  });

  factory FlowLogsConfigurationResult.fromJson(Map<String, dynamic> json) {
    return FlowLogsConfigurationResult(
      status: DataSourceStatus.fromString((json['status'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    return {
      'status': status.value,
    };
  }
}

/// Describes whether S3 data event logs will be enabled as a data source.
///
/// @nodoc
class S3LogsConfigurationResult {
  /// A value that describes whether S3 data event logs are automatically enabled
  /// for new members of the organization.
  final DataSourceStatus status;

  S3LogsConfigurationResult({
    required this.status,
  });

  factory S3LogsConfigurationResult.fromJson(Map<String, dynamic> json) {
    return S3LogsConfigurationResult(
      status: DataSourceStatus.fromString((json['status'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    return {
      'status': status.value,
    };
  }
}

/// Describes whether any Kubernetes logs will be enabled as a data source.
///
/// @nodoc
class KubernetesConfigurationResult {
  /// Describes whether Kubernetes audit logs are enabled as a data source.
  final KubernetesAuditLogsConfigurationResult auditLogs;

  KubernetesConfigurationResult({
    required this.auditLogs,
  });

  factory KubernetesConfigurationResult.fromJson(Map<String, dynamic> json) {
    return KubernetesConfigurationResult(
      auditLogs: KubernetesAuditLogsConfigurationResult.fromJson(
          (json['auditLogs'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final auditLogs = this.auditLogs;
    return {
      'auditLogs': auditLogs,
    };
  }
}

/// An object that contains information on the status of all Malware Protection
/// data sources.
///
/// @nodoc
class MalwareProtectionConfigurationResult {
  /// Describes the configuration of Malware Protection for EC2 instances with
  /// findings.
  final ScanEc2InstanceWithFindingsResult? scanEc2InstanceWithFindings;

  /// The GuardDuty Malware Protection service role.
  final String? serviceRole;

  MalwareProtectionConfigurationResult({
    this.scanEc2InstanceWithFindings,
    this.serviceRole,
  });

  factory MalwareProtectionConfigurationResult.fromJson(
      Map<String, dynamic> json) {
    return MalwareProtectionConfigurationResult(
      scanEc2InstanceWithFindings: json['scanEc2InstanceWithFindings'] != null
          ? ScanEc2InstanceWithFindingsResult.fromJson(
              json['scanEc2InstanceWithFindings'] as Map<String, dynamic>)
          : null,
      serviceRole: json['serviceRole'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final scanEc2InstanceWithFindings = this.scanEc2InstanceWithFindings;
    final serviceRole = this.serviceRole;
    return {
      if (scanEc2InstanceWithFindings != null)
        'scanEc2InstanceWithFindings': scanEc2InstanceWithFindings,
      if (serviceRole != null) 'serviceRole': serviceRole,
    };
  }
}

/// An object that contains information on the status of whether Malware
/// Protection for EC2 instances with findings will be enabled as a data source.
///
/// @nodoc
class ScanEc2InstanceWithFindingsResult {
  /// Describes the configuration of scanning EBS volumes as a data source.
  final EbsVolumesResult? ebsVolumes;

  ScanEc2InstanceWithFindingsResult({
    this.ebsVolumes,
  });

  factory ScanEc2InstanceWithFindingsResult.fromJson(
      Map<String, dynamic> json) {
    return ScanEc2InstanceWithFindingsResult(
      ebsVolumes: json['ebsVolumes'] != null
          ? EbsVolumesResult.fromJson(
              json['ebsVolumes'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final ebsVolumes = this.ebsVolumes;
    return {
      if (ebsVolumes != null) 'ebsVolumes': ebsVolumes,
    };
  }
}

/// Describes the configuration of scanning EBS volumes as a data source.
///
/// @nodoc
class EbsVolumesResult {
  /// Specifies the reason why scanning EBS volumes (Malware Protection) was not
  /// enabled as a data source.
  final String? reason;

  /// Describes whether scanning EBS volumes is enabled as a data source.
  final DataSourceStatus? status;

  EbsVolumesResult({
    this.reason,
    this.status,
  });

  factory EbsVolumesResult.fromJson(Map<String, dynamic> json) {
    return EbsVolumesResult(
      reason: json['reason'] as String?,
      status: (json['status'] as String?)?.let(DataSourceStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final reason = this.reason;
    final status = this.status;
    return {
      if (reason != null) 'reason': reason,
      if (status != null) 'status': status.value,
    };
  }
}

/// @nodoc
class DataSourceStatus {
  static const enabled = DataSourceStatus._('ENABLED');
  static const disabled = DataSourceStatus._('DISABLED');

  final String value;

  const DataSourceStatus._(this.value);

  static const values = [enabled, disabled];

  static DataSourceStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DataSourceStatus._(value));

  @override
  bool operator ==(other) => other is DataSourceStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes whether Kubernetes audit logs are enabled as a data source.
///
/// @nodoc
class KubernetesAuditLogsConfigurationResult {
  /// A value that describes whether Kubernetes audit logs are enabled as a data
  /// source.
  final DataSourceStatus status;

  KubernetesAuditLogsConfigurationResult({
    required this.status,
  });

  factory KubernetesAuditLogsConfigurationResult.fromJson(
      Map<String, dynamic> json) {
    return KubernetesAuditLogsConfigurationResult(
      status: DataSourceStatus.fromString((json['status'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    return {
      'status': status.value,
    };
  }
}

/// Contains information about the administrator account and invitation.
///
/// @nodoc
class Master {
  /// The ID of the account used as the administrator account.
  final String? accountId;

  /// The value used to validate the administrator account to the member account.
  final String? invitationId;

  /// The timestamp when the invitation was sent.
  final String? invitedAt;

  /// The status of the relationship between the administrator and member
  /// accounts.
  final String? relationshipStatus;

  Master({
    this.accountId,
    this.invitationId,
    this.invitedAt,
    this.relationshipStatus,
  });

  factory Master.fromJson(Map<String, dynamic> json) {
    return Master(
      accountId: json['accountId'] as String?,
      invitationId: json['invitationId'] as String?,
      invitedAt: json['invitedAt'] as String?,
      relationshipStatus: json['relationshipStatus'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accountId = this.accountId;
    final invitationId = this.invitationId;
    final invitedAt = this.invitedAt;
    final relationshipStatus = this.relationshipStatus;
    return {
      if (accountId != null) 'accountId': accountId,
      if (invitationId != null) 'invitationId': invitationId,
      if (invitedAt != null) 'invitedAt': invitedAt,
      if (relationshipStatus != null) 'relationshipStatus': relationshipStatus,
    };
  }
}

/// Contains information about the configuration used for the malware scan.
///
/// @nodoc
class ScanConfiguration {
  /// Information about the incremental scan configuration, if applicable.
  final IncrementalScanDetails? incrementalScanDetails;

  /// Information about the recovery point configuration used for the scan, if
  /// applicable.
  final ScanConfigurationRecoveryPoint? recoveryPoint;

  /// Amazon Resource Name (ARN) of the IAM role that should contain the required
  /// permissions for the scan.
  final String? role;

  /// Information about the entity that triggered the malware scan.
  final TriggerDetails? triggerDetails;

  ScanConfiguration({
    this.incrementalScanDetails,
    this.recoveryPoint,
    this.role,
    this.triggerDetails,
  });

  factory ScanConfiguration.fromJson(Map<String, dynamic> json) {
    return ScanConfiguration(
      incrementalScanDetails: json['incrementalScanDetails'] != null
          ? IncrementalScanDetails.fromJson(
              json['incrementalScanDetails'] as Map<String, dynamic>)
          : null,
      recoveryPoint: json['recoveryPoint'] != null
          ? ScanConfigurationRecoveryPoint.fromJson(
              json['recoveryPoint'] as Map<String, dynamic>)
          : null,
      role: json['role'] as String?,
      triggerDetails: json['triggerDetails'] != null
          ? TriggerDetails.fromJson(
              json['triggerDetails'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final incrementalScanDetails = this.incrementalScanDetails;
    final recoveryPoint = this.recoveryPoint;
    final role = this.role;
    final triggerDetails = this.triggerDetails;
    return {
      if (incrementalScanDetails != null)
        'incrementalScanDetails': incrementalScanDetails,
      if (recoveryPoint != null) 'recoveryPoint': recoveryPoint,
      if (role != null) 'role': role,
      if (triggerDetails != null) 'triggerDetails': triggerDetails,
    };
  }
}

/// @nodoc
class ScanCategory {
  static const fullScan = ScanCategory._('FULL_SCAN');
  static const incrementalScan = ScanCategory._('INCREMENTAL_SCAN');

  final String value;

  const ScanCategory._(this.value);

  static const values = [fullScan, incrementalScan];

  static ScanCategory fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ScanCategory._(value));

  @override
  bool operator ==(other) => other is ScanCategory && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ScanStatusReason {
  static const accessDenied = ScanStatusReason._('ACCESS_DENIED');
  static const resourceNotFound = ScanStatusReason._('RESOURCE_NOT_FOUND');
  static const snapshotSizeLimitExceeded =
      ScanStatusReason._('SNAPSHOT_SIZE_LIMIT_EXCEEDED');
  static const resourceUnavailable = ScanStatusReason._('RESOURCE_UNAVAILABLE');
  static const inconsistentSource = ScanStatusReason._('INCONSISTENT_SOURCE');
  static const incrementalNoDifference =
      ScanStatusReason._('INCREMENTAL_NO_DIFFERENCE');
  static const noEbsVolumesFound = ScanStatusReason._('NO_EBS_VOLUMES_FOUND');
  static const unsupportedProductCodeType =
      ScanStatusReason._('UNSUPPORTED_PRODUCT_CODE_TYPE');
  static const amiSnapshotLimitExceeded =
      ScanStatusReason._('AMI_SNAPSHOT_LIMIT_EXCEEDED');
  static const unrelatedResources = ScanStatusReason._('UNRELATED_RESOURCES');
  static const baseResourceNotScanned =
      ScanStatusReason._('BASE_RESOURCE_NOT_SCANNED');
  static const baseCreatedAfterTarget =
      ScanStatusReason._('BASE_CREATED_AFTER_TARGET');
  static const unsupportedForIncremental =
      ScanStatusReason._('UNSUPPORTED_FOR_INCREMENTAL');
  static const unsupportedAmi = ScanStatusReason._('UNSUPPORTED_AMI');
  static const unsupportedSnapshot = ScanStatusReason._('UNSUPPORTED_SNAPSHOT');
  static const unsupportedCompositeRecoveryPoint =
      ScanStatusReason._('UNSUPPORTED_COMPOSITE_RECOVERY_POINT');
  static const allFilesSkippedOrFailed =
      ScanStatusReason._('ALL_FILES_SKIPPED_OR_FAILED');

  final String value;

  const ScanStatusReason._(this.value);

  static const values = [
    accessDenied,
    resourceNotFound,
    snapshotSizeLimitExceeded,
    resourceUnavailable,
    inconsistentSource,
    incrementalNoDifference,
    noEbsVolumesFound,
    unsupportedProductCodeType,
    amiSnapshotLimitExceeded,
    unrelatedResources,
    baseResourceNotScanned,
    baseCreatedAfterTarget,
    unsupportedForIncremental,
    unsupportedAmi,
    unsupportedSnapshot,
    unsupportedCompositeRecoveryPoint,
    allFilesSkippedOrFailed
  ];

  static ScanStatusReason fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ScanStatusReason._(value));

  @override
  bool operator ==(other) => other is ScanStatusReason && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the results of the malware scan.
///
/// @nodoc
class GetMalwareScanResultDetails {
  /// The total number of files that failed to be scanned.
  final int? failedFileCount;

  /// Status indicating whether threats were found for a completed scan.
  final ScanResultStatus? scanResultStatus;

  /// The total number of files that were skipped during the scan.
  final int? skippedFileCount;

  /// The total number of files in which threats were detected.
  final int? threatFoundFileCount;

  /// The threats that were detected during the malware scan.
  final List<ScanResultThreat>? threats;

  /// The total number of bytes that were scanned.
  final int? totalBytes;

  /// The total number of files that were processed during the scan.
  final int? totalFileCount;

  /// The total number of unique threats that were detected during the scan.
  final int? uniqueThreatCount;

  GetMalwareScanResultDetails({
    this.failedFileCount,
    this.scanResultStatus,
    this.skippedFileCount,
    this.threatFoundFileCount,
    this.threats,
    this.totalBytes,
    this.totalFileCount,
    this.uniqueThreatCount,
  });

  factory GetMalwareScanResultDetails.fromJson(Map<String, dynamic> json) {
    return GetMalwareScanResultDetails(
      failedFileCount: json['failedFileCount'] as int?,
      scanResultStatus: (json['scanResultStatus'] as String?)
          ?.let(ScanResultStatus.fromString),
      skippedFileCount: json['skippedFileCount'] as int?,
      threatFoundFileCount: json['threatFoundFileCount'] as int?,
      threats: (json['threats'] as List?)
          ?.nonNulls
          .map((e) => ScanResultThreat.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalBytes: json['totalBytes'] as int?,
      totalFileCount: json['totalFileCount'] as int?,
      uniqueThreatCount: json['uniqueThreatCount'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final failedFileCount = this.failedFileCount;
    final scanResultStatus = this.scanResultStatus;
    final skippedFileCount = this.skippedFileCount;
    final threatFoundFileCount = this.threatFoundFileCount;
    final threats = this.threats;
    final totalBytes = this.totalBytes;
    final totalFileCount = this.totalFileCount;
    final uniqueThreatCount = this.uniqueThreatCount;
    return {
      if (failedFileCount != null) 'failedFileCount': failedFileCount,
      if (scanResultStatus != null) 'scanResultStatus': scanResultStatus.value,
      if (skippedFileCount != null) 'skippedFileCount': skippedFileCount,
      if (threatFoundFileCount != null)
        'threatFoundFileCount': threatFoundFileCount,
      if (threats != null) 'threats': threats,
      if (totalBytes != null) 'totalBytes': totalBytes,
      if (totalFileCount != null) 'totalFileCount': totalFileCount,
      if (uniqueThreatCount != null) 'uniqueThreatCount': uniqueThreatCount,
    };
  }
}

/// Contains information about a specific threat that was detected during the
/// malware scan.
///
/// @nodoc
class ScanResultThreat {
  /// The number of instances of this threat that were detected.
  final int? count;

  /// The hash value associated with the detected threat.
  final String? hash;

  /// Additional information about where this threat was detected.
  final List<ItemDetails>? itemDetails;

  /// The name of the detected threat.
  final String? name;

  /// The source that detected this threat.
  final DetectionSource? source;

  ScanResultThreat({
    this.count,
    this.hash,
    this.itemDetails,
    this.name,
    this.source,
  });

  factory ScanResultThreat.fromJson(Map<String, dynamic> json) {
    return ScanResultThreat(
      count: json['count'] as int?,
      hash: json['hash'] as String?,
      itemDetails: (json['itemDetails'] as List?)
          ?.nonNulls
          .map((e) => ItemDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      name: json['name'] as String?,
      source: (json['source'] as String?)?.let(DetectionSource.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final count = this.count;
    final hash = this.hash;
    final itemDetails = this.itemDetails;
    final name = this.name;
    final source = this.source;
    return {
      if (count != null) 'count': count,
      if (hash != null) 'hash': hash,
      if (itemDetails != null) 'itemDetails': itemDetails,
      if (name != null) 'name': name,
      if (source != null) 'source': source.value,
    };
  }
}

/// @nodoc
class DetectionSource {
  static const amazon = DetectionSource._('AMAZON');
  static const bitdefender = DetectionSource._('BITDEFENDER');

  final String value;

  const DetectionSource._(this.value);

  static const values = [amazon, bitdefender];

  static DetectionSource fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DetectionSource._(value));

  @override
  bool operator ==(other) => other is DetectionSource && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains detailed information about where a threat was detected.
///
/// @nodoc
class ItemDetails {
  /// Additional information about the detected threat item.
  final AdditionalInfo? additionalInfo;

  /// The hash value of the infected item.
  final String? hash;

  /// The path where the threat was detected.
  final String? itemPath;

  /// Amazon Resource Name (ARN) of the resource where the threat was detected.
  final String? resourceArn;

  ItemDetails({
    this.additionalInfo,
    this.hash,
    this.itemPath,
    this.resourceArn,
  });

  factory ItemDetails.fromJson(Map<String, dynamic> json) {
    return ItemDetails(
      additionalInfo: json['additionalInfo'] != null
          ? AdditionalInfo.fromJson(
              json['additionalInfo'] as Map<String, dynamic>)
          : null,
      hash: json['hash'] as String?,
      itemPath: json['itemPath'] as String?,
      resourceArn: json['resourceArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final additionalInfo = this.additionalInfo;
    final hash = this.hash;
    final itemPath = this.itemPath;
    final resourceArn = this.resourceArn;
    return {
      if (additionalInfo != null) 'additionalInfo': additionalInfo,
      if (hash != null) 'hash': hash,
      if (itemPath != null) 'itemPath': itemPath,
      if (resourceArn != null) 'resourceArn': resourceArn,
    };
  }
}

/// Contains additional information about the detected threat.
///
/// @nodoc
class AdditionalInfo {
  /// The device name of the EBS volume, if applicable.
  final String? deviceName;

  /// The version ID of the S3 object, if applicable.
  final String? versionId;

  AdditionalInfo({
    this.deviceName,
    this.versionId,
  });

  factory AdditionalInfo.fromJson(Map<String, dynamic> json) {
    return AdditionalInfo(
      deviceName: json['deviceName'] as String?,
      versionId: json['versionId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final deviceName = this.deviceName;
    final versionId = this.versionId;
    return {
      if (deviceName != null) 'deviceName': deviceName,
      if (versionId != null) 'versionId': versionId,
    };
  }
}

/// Represents the reason the scan was triggered.
///
/// @nodoc
class TriggerDetails {
  /// The description of the scan trigger.
  final String? description;

  /// The ID of the GuardDuty finding that triggered the malware scan.
  final String? guardDutyFindingId;

  /// Specifies the trigger type that started the malware scan.
  final TriggerType? triggerType;

  TriggerDetails({
    this.description,
    this.guardDutyFindingId,
    this.triggerType,
  });

  factory TriggerDetails.fromJson(Map<String, dynamic> json) {
    return TriggerDetails(
      description: json['description'] as String?,
      guardDutyFindingId: json['guardDutyFindingId'] as String?,
      triggerType:
          (json['triggerType'] as String?)?.let(TriggerType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final description = this.description;
    final guardDutyFindingId = this.guardDutyFindingId;
    final triggerType = this.triggerType;
    return {
      if (description != null) 'description': description,
      if (guardDutyFindingId != null) 'guardDutyFindingId': guardDutyFindingId,
      if (triggerType != null) 'triggerType': triggerType.value,
    };
  }
}

/// Contains information about the recovery point configuration used in the
/// scan.
///
/// @nodoc
class ScanConfigurationRecoveryPoint {
  /// The name of the Amazon Web Services Backup vault that contains the recovery
  /// point for the scanned.
  final String? backupVaultName;

  /// The time range within the continuous backup in Amazon Web Services Backup
  /// that was scanned for a point-in-time recovery resource.
  final ScanConfigurationContinuousScanDetails? continuousScanDetails;

  ScanConfigurationRecoveryPoint({
    this.backupVaultName,
    this.continuousScanDetails,
  });

  factory ScanConfigurationRecoveryPoint.fromJson(Map<String, dynamic> json) {
    return ScanConfigurationRecoveryPoint(
      backupVaultName: json['backupVaultName'] as String?,
      continuousScanDetails: json['continuousScanDetails'] != null
          ? ScanConfigurationContinuousScanDetails.fromJson(
              json['continuousScanDetails'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final backupVaultName = this.backupVaultName;
    final continuousScanDetails = this.continuousScanDetails;
    return {
      if (backupVaultName != null) 'backupVaultName': backupVaultName,
      if (continuousScanDetails != null)
        'continuousScanDetails': continuousScanDetails,
    };
  }
}

/// Contains information about the time range within the continuous backup in
/// Amazon Web Services Backup that was scanned for a point-in-time recovery
/// resource.
///
/// @nodoc
class ScanConfigurationContinuousScanDetails {
  /// The timestamp representing the end of the time range that was scanned.
  final DateTime endTime;

  /// The timestamp representing the start of the time range that was scanned.
  final DateTime? startTime;

  ScanConfigurationContinuousScanDetails({
    required this.endTime,
    this.startTime,
  });

  factory ScanConfigurationContinuousScanDetails.fromJson(
      Map<String, dynamic> json) {
    return ScanConfigurationContinuousScanDetails(
      endTime: nonNullableTimeStampFromJson(json['endTime'] ?? 0),
      startTime: timeStampFromJson(json['startTime']),
    );
  }

  Map<String, dynamic> toJson() {
    final endTime = this.endTime;
    final startTime = this.startTime;
    return {
      'endTime': unixTimestampToJson(endTime),
      if (startTime != null) 'startTime': unixTimestampToJson(startTime),
    };
  }
}

/// @nodoc
class TriggerType {
  static const backup = TriggerType._('BACKUP');
  static const guardduty = TriggerType._('GUARDDUTY');

  final String value;

  const TriggerType._(this.value);

  static const values = [backup, guardduty];

  static TriggerType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => TriggerType._(value));

  @override
  bool operator ==(other) => other is TriggerType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about a resource that was scanned as part of the
/// malware scan operation.
///
/// @nodoc
class ScannedResource {
  /// Information about the scanned resource.
  final ScannedResourceDetails? resourceDetails;

  /// The reason for the scan status of this particular resource, if applicable.
  final ScanStatusReason? scanStatusReason;

  /// Amazon Resource Name (ARN) of the scanned resource.
  final String? scannedResourceArn;

  /// The status of the scanned resource.
  final MalwareProtectionScanStatus? scannedResourceStatus;

  /// The resource type of the scanned resource.
  final MalwareProtectionResourceType? scannedResourceType;

  ScannedResource({
    this.resourceDetails,
    this.scanStatusReason,
    this.scannedResourceArn,
    this.scannedResourceStatus,
    this.scannedResourceType,
  });

  factory ScannedResource.fromJson(Map<String, dynamic> json) {
    return ScannedResource(
      resourceDetails: json['resourceDetails'] != null
          ? ScannedResourceDetails.fromJson(
              json['resourceDetails'] as Map<String, dynamic>)
          : null,
      scanStatusReason: (json['scanStatusReason'] as String?)
          ?.let(ScanStatusReason.fromString),
      scannedResourceArn: json['scannedResourceArn'] as String?,
      scannedResourceStatus: (json['scannedResourceStatus'] as String?)
          ?.let(MalwareProtectionScanStatus.fromString),
      scannedResourceType: (json['scannedResourceType'] as String?)
          ?.let(MalwareProtectionResourceType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final resourceDetails = this.resourceDetails;
    final scanStatusReason = this.scanStatusReason;
    final scannedResourceArn = this.scannedResourceArn;
    final scannedResourceStatus = this.scannedResourceStatus;
    final scannedResourceType = this.scannedResourceType;
    return {
      if (resourceDetails != null) 'resourceDetails': resourceDetails,
      if (scanStatusReason != null) 'scanStatusReason': scanStatusReason.value,
      if (scannedResourceArn != null) 'scannedResourceArn': scannedResourceArn,
      if (scannedResourceStatus != null)
        'scannedResourceStatus': scannedResourceStatus.value,
      if (scannedResourceType != null)
        'scannedResourceType': scannedResourceType.value,
    };
  }
}

/// Contains additional information about a resource that was scanned.
///
/// @nodoc
class ScannedResourceDetails {
  /// Contains information about the EBS snapshot that was scanned.
  final EbsSnapshot? ebsSnapshot;

  /// Contains information about the EBS volume that was scanned.
  final VolumeDetail? ebsVolume;

  ScannedResourceDetails({
    this.ebsSnapshot,
    this.ebsVolume,
  });

  factory ScannedResourceDetails.fromJson(Map<String, dynamic> json) {
    return ScannedResourceDetails(
      ebsSnapshot: json['ebsSnapshot'] != null
          ? EbsSnapshot.fromJson(json['ebsSnapshot'] as Map<String, dynamic>)
          : null,
      ebsVolume: json['ebsVolume'] != null
          ? VolumeDetail.fromJson(json['ebsVolume'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final ebsSnapshot = this.ebsSnapshot;
    final ebsVolume = this.ebsVolume;
    return {
      if (ebsSnapshot != null) 'ebsSnapshot': ebsSnapshot,
      if (ebsVolume != null) 'ebsVolume': ebsVolume,
    };
  }
}

/// Contains EBS volume details.
///
/// @nodoc
class VolumeDetail {
  /// The device name for the EBS volume.
  final String? deviceName;

  /// EBS volume encryption type.
  final String? encryptionType;

  /// KMS key ARN used to encrypt the EBS volume.
  final String? kmsKeyArn;

  /// Snapshot ARN of the EBS volume.
  final String? snapshotArn;

  /// EBS volume ARN information.
  final String? volumeArn;

  /// EBS volume size in GB.
  final int? volumeSizeInGB;

  /// The EBS volume type.
  final String? volumeType;

  VolumeDetail({
    this.deviceName,
    this.encryptionType,
    this.kmsKeyArn,
    this.snapshotArn,
    this.volumeArn,
    this.volumeSizeInGB,
    this.volumeType,
  });

  factory VolumeDetail.fromJson(Map<String, dynamic> json) {
    return VolumeDetail(
      deviceName: json['deviceName'] as String?,
      encryptionType: json['encryptionType'] as String?,
      kmsKeyArn: json['kmsKeyArn'] as String?,
      snapshotArn: json['snapshotArn'] as String?,
      volumeArn: json['volumeArn'] as String?,
      volumeSizeInGB: json['volumeSizeInGB'] as int?,
      volumeType: json['volumeType'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final deviceName = this.deviceName;
    final encryptionType = this.encryptionType;
    final kmsKeyArn = this.kmsKeyArn;
    final snapshotArn = this.snapshotArn;
    final volumeArn = this.volumeArn;
    final volumeSizeInGB = this.volumeSizeInGB;
    final volumeType = this.volumeType;
    return {
      if (deviceName != null) 'deviceName': deviceName,
      if (encryptionType != null) 'encryptionType': encryptionType,
      if (kmsKeyArn != null) 'kmsKeyArn': kmsKeyArn,
      if (snapshotArn != null) 'snapshotArn': snapshotArn,
      if (volumeArn != null) 'volumeArn': volumeArn,
      if (volumeSizeInGB != null) 'volumeSizeInGB': volumeSizeInGB,
      if (volumeType != null) 'volumeType': volumeType,
    };
  }
}

/// Contains information about an EBS snapshot that was scanned for malware.
///
/// @nodoc
class EbsSnapshot {
  /// The device name of the EBS snapshot that was scanned.
  final String? deviceName;

  EbsSnapshot({
    this.deviceName,
  });

  factory EbsSnapshot.fromJson(Map<String, dynamic> json) {
    return EbsSnapshot(
      deviceName: json['deviceName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final deviceName = this.deviceName;
    return {
      if (deviceName != null) 'deviceName': deviceName,
    };
  }
}

/// Information about the protected resource that is associated with the created
/// Malware Protection plan. Presently, <code>S3Bucket</code> is the only
/// supported protected resource.
///
/// @nodoc
class CreateProtectedResource {
  /// Information about the protected S3 bucket resource.
  final CreateS3BucketResource? s3Bucket;

  CreateProtectedResource({
    this.s3Bucket,
  });

  factory CreateProtectedResource.fromJson(Map<String, dynamic> json) {
    return CreateProtectedResource(
      s3Bucket: json['s3Bucket'] != null
          ? CreateS3BucketResource.fromJson(
              json['s3Bucket'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final s3Bucket = this.s3Bucket;
    return {
      if (s3Bucket != null) 's3Bucket': s3Bucket,
    };
  }
}

/// @nodoc
class MalwareProtectionPlanStatus {
  static const active = MalwareProtectionPlanStatus._('ACTIVE');
  static const warning = MalwareProtectionPlanStatus._('WARNING');
  static const error = MalwareProtectionPlanStatus._('ERROR');

  final String value;

  const MalwareProtectionPlanStatus._(this.value);

  static const values = [active, warning, error];

  static MalwareProtectionPlanStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => MalwareProtectionPlanStatus._(value));

  @override
  bool operator ==(other) =>
      other is MalwareProtectionPlanStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information about the issue code and message associated to the status of
/// your Malware Protection plan.
///
/// @nodoc
class MalwareProtectionPlanStatusReason {
  /// Issue code.
  final String? code;

  /// Issue message that specifies the reason. For information about potential
  /// troubleshooting steps, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/troubleshoot-s3-malware-protection-status-errors.html">Troubleshooting
  /// Malware Protection for S3 status issues</a> in the <i>Amazon GuardDuty User
  /// Guide</i>.
  final String? message;

  MalwareProtectionPlanStatusReason({
    this.code,
    this.message,
  });

  factory MalwareProtectionPlanStatusReason.fromJson(
      Map<String, dynamic> json) {
    return MalwareProtectionPlanStatusReason(
      code: json['code'] as String?,
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final code = this.code;
    final message = this.message;
    return {
      if (code != null) 'code': code,
      if (message != null) 'message': message,
    };
  }
}

/// Information about the protected S3 bucket resource.
///
/// @nodoc
class CreateS3BucketResource {
  /// Name of the S3 bucket.
  final String? bucketName;

  /// Information about the specified object prefixes. The S3 object will be
  /// scanned only if it belongs to any of the specified object prefixes.
  final List<String>? objectPrefixes;

  CreateS3BucketResource({
    this.bucketName,
    this.objectPrefixes,
  });

  factory CreateS3BucketResource.fromJson(Map<String, dynamic> json) {
    return CreateS3BucketResource(
      bucketName: json['bucketName'] as String?,
      objectPrefixes: (json['objectPrefixes'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final bucketName = this.bucketName;
    final objectPrefixes = this.objectPrefixes;
    return {
      if (bucketName != null) 'bucketName': bucketName,
      if (objectPrefixes != null) 'objectPrefixes': objectPrefixes,
    };
  }
}

/// @nodoc
class IpSetFormat {
  static const txt = IpSetFormat._('TXT');
  static const stix = IpSetFormat._('STIX');
  static const otxCsv = IpSetFormat._('OTX_CSV');
  static const alienVault = IpSetFormat._('ALIEN_VAULT');
  static const proofPoint = IpSetFormat._('PROOF_POINT');
  static const fireEye = IpSetFormat._('FIRE_EYE');

  final String value;

  const IpSetFormat._(this.value);

  static const values = [txt, stix, otxCsv, alienVault, proofPoint, fireEye];

  static IpSetFormat fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => IpSetFormat._(value));

  @override
  bool operator ==(other) => other is IpSetFormat && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class IpSetStatus {
  static const inactive = IpSetStatus._('INACTIVE');
  static const activating = IpSetStatus._('ACTIVATING');
  static const active = IpSetStatus._('ACTIVE');
  static const deactivating = IpSetStatus._('DEACTIVATING');
  static const error = IpSetStatus._('ERROR');
  static const deletePending = IpSetStatus._('DELETE_PENDING');
  static const deleted = IpSetStatus._('DELETED');

  final String value;

  const IpSetStatus._(this.value);

  static const values = [
    inactive,
    activating,
    active,
    deactivating,
    error,
    deletePending,
    deleted
  ];

  static IpSetStatus fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => IpSetStatus._(value));

  @override
  bool operator ==(other) => other is IpSetStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains the details and results of a GuardDuty investigation.
///
/// @nodoc
class Investigation {
  /// The unique identifier of the investigation.
  final String investigationId;

  /// The current status of the investigation. Possible values are
  /// <code>RUNNING</code>, <code>COMPLETED</code>, and <code>FAILED</code>.
  final InvestigationStatus status;

  /// The natural-language prompt that initiated this investigation.
  final String triggerPrompt;

  /// The account that initiated the investigation.
  final String triggeredBy;

  /// Details about the cloud environment in which the investigation was
  /// performed, including the provider, region, and account.
  final CloudDetails? cloud;

  /// The confidence level of the investigation's assessment. Possible values are
  /// <code>Unknown</code>, <code>Low</code>, <code>Medium</code>, and
  /// <code>High</code>.
  final Confidence? confidence;

  /// The timestamp at which the investigation completed.
  final DateTime? endTime;

  /// Details about the error if the investigation status is <code>FAILED</code>.
  final String? error;

  /// Metadata about the product and version that produced the investigation.
  final InvestigationMetadata? metadata;

  /// A human-readable description of the assessed risk.
  final String? risk;

  /// The assessed risk level of the investigated threat. Possible values are
  /// <code>Info</code>, <code>Low</code>, <code>Medium</code>, <code>High</code>,
  /// and <code>Critical</code>.
  final RiskLevel? riskLevel;

  /// The timestamp at which the investigation started.
  final DateTime? startTime;

  /// A structured summary of the investigation findings, including affected
  /// resources, threat assessment, and recommended remediation steps.
  final String? summary;

  Investigation({
    required this.investigationId,
    required this.status,
    required this.triggerPrompt,
    required this.triggeredBy,
    this.cloud,
    this.confidence,
    this.endTime,
    this.error,
    this.metadata,
    this.risk,
    this.riskLevel,
    this.startTime,
    this.summary,
  });

  factory Investigation.fromJson(Map<String, dynamic> json) {
    return Investigation(
      investigationId: (json['investigationId'] as String?) ?? '',
      status: InvestigationStatus.fromString((json['status'] as String?) ?? ''),
      triggerPrompt: (json['triggerPrompt'] as String?) ?? '',
      triggeredBy: (json['triggeredBy'] as String?) ?? '',
      cloud: json['cloud'] != null
          ? CloudDetails.fromJson(json['cloud'] as Map<String, dynamic>)
          : null,
      confidence: (json['confidence'] as String?)?.let(Confidence.fromString),
      endTime: timeStampFromJson(json['endTime']),
      error: json['error'] as String?,
      metadata: json['metadata'] != null
          ? InvestigationMetadata.fromJson(
              json['metadata'] as Map<String, dynamic>)
          : null,
      risk: json['risk'] as String?,
      riskLevel: (json['riskLevel'] as String?)?.let(RiskLevel.fromString),
      startTime: timeStampFromJson(json['startTime']),
      summary: json['summary'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final investigationId = this.investigationId;
    final status = this.status;
    final triggerPrompt = this.triggerPrompt;
    final triggeredBy = this.triggeredBy;
    final cloud = this.cloud;
    final confidence = this.confidence;
    final endTime = this.endTime;
    final error = this.error;
    final metadata = this.metadata;
    final risk = this.risk;
    final riskLevel = this.riskLevel;
    final startTime = this.startTime;
    final summary = this.summary;
    return {
      'investigationId': investigationId,
      'status': status.value,
      'triggerPrompt': triggerPrompt,
      'triggeredBy': triggeredBy,
      if (cloud != null) 'cloud': cloud,
      if (confidence != null) 'confidence': confidence.value,
      if (endTime != null) 'endTime': unixTimestampToJson(endTime),
      if (error != null) 'error': error,
      if (metadata != null) 'metadata': metadata,
      if (risk != null) 'risk': risk,
      if (riskLevel != null) 'riskLevel': riskLevel.value,
      if (startTime != null) 'startTime': unixTimestampToJson(startTime),
      if (summary != null) 'summary': summary,
    };
  }
}

/// Contains metadata about the product and version that produced an
/// investigation.
///
/// @nodoc
class InvestigationMetadata {
  /// Information about the product that produced the investigation.
  final Product product;

  /// The version of the investigation engine that produced the results.
  final String version;

  InvestigationMetadata({
    required this.product,
    required this.version,
  });

  factory InvestigationMetadata.fromJson(Map<String, dynamic> json) {
    return InvestigationMetadata(
      product: Product.fromJson((json['product'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
      version: (json['version'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final product = this.product;
    final version = this.version;
    return {
      'product': product,
      'version': version,
    };
  }
}

/// Contains details about the cloud environment associated with an
/// investigation.
///
/// @nodoc
class CloudDetails {
  /// The Amazon Web Services account ID of the investigated resource.
  final String account;

  /// The cloud provider. Currently, only <code>AWS</code> is supported.
  final CloudProvider provider;

  /// The Amazon Web Services Region in which the investigated resource resides.
  final String region;

  CloudDetails({
    required this.account,
    required this.provider,
    required this.region,
  });

  factory CloudDetails.fromJson(Map<String, dynamic> json) {
    return CloudDetails(
      account: (json['account'] as String?) ?? '',
      provider: CloudProvider.fromString((json['provider'] as String?) ?? ''),
      region: (json['region'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final account = this.account;
    final provider = this.provider;
    final region = this.region;
    return {
      'account': account,
      'provider': provider.value,
      'region': region,
    };
  }
}

/// @nodoc
class CloudProvider {
  static const aws = CloudProvider._('AWS');

  final String value;

  const CloudProvider._(this.value);

  static const values = [aws];

  static CloudProvider fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => CloudProvider._(value));

  @override
  bool operator ==(other) => other is CloudProvider && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the product that produced an investigation.
///
/// @nodoc
class Product {
  /// The name of the product.
  final String name;

  /// The specific feature within the product that produced the investigation.
  final String? feature;

  Product({
    required this.name,
    this.feature,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      name: (json['name'] as String?) ?? '',
      feature: json['feature'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final feature = this.feature;
    return {
      'name': name,
      if (feature != null) 'feature': feature,
    };
  }
}

/// Contains information about finding statistics.
///
/// @nodoc
class FindingStatistics {
  /// Represents a list of map of severity to count statistics for a set of
  /// findings.
  final Map<String, int>? countBySeverity;

  /// Represents a list of map of accounts with a findings count associated with
  /// each account.
  final List<AccountStatistics>? groupedByAccount;

  /// Represents a list of map of dates with a count of total findings generated
  /// on each date per severity level.
  final List<DateStatistics>? groupedByDate;

  /// Represents a list of map of finding types with a count of total findings
  /// generated for each type.
  ///
  /// Based on the <code>orderBy</code> parameter, this request returns either the
  /// most occurring finding types or the least occurring finding types. If the
  /// <code>orderBy</code> parameter is <code>ASC</code>, this will represent the
  /// least occurring finding types in your account; otherwise, this will
  /// represent the most occurring finding types. The default value of
  /// <code>orderBy</code> is <code>DESC</code>.
  final List<FindingTypeStatistics>? groupedByFindingType;

  /// Represents a list of map of top resources with a count of total findings.
  final List<ResourceStatistics>? groupedByResource;

  /// Represents a list of map of total findings for each severity level.
  final List<SeverityStatistics>? groupedBySeverity;

  FindingStatistics({
    this.countBySeverity,
    this.groupedByAccount,
    this.groupedByDate,
    this.groupedByFindingType,
    this.groupedByResource,
    this.groupedBySeverity,
  });

  factory FindingStatistics.fromJson(Map<String, dynamic> json) {
    return FindingStatistics(
      countBySeverity: (json['countBySeverity'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as int)),
      groupedByAccount: (json['groupedByAccount'] as List?)
          ?.nonNulls
          .map((e) => AccountStatistics.fromJson(e as Map<String, dynamic>))
          .toList(),
      groupedByDate: (json['groupedByDate'] as List?)
          ?.nonNulls
          .map((e) => DateStatistics.fromJson(e as Map<String, dynamic>))
          .toList(),
      groupedByFindingType: (json['groupedByFindingType'] as List?)
          ?.nonNulls
          .map((e) => FindingTypeStatistics.fromJson(e as Map<String, dynamic>))
          .toList(),
      groupedByResource: (json['groupedByResource'] as List?)
          ?.nonNulls
          .map((e) => ResourceStatistics.fromJson(e as Map<String, dynamic>))
          .toList(),
      groupedBySeverity: (json['groupedBySeverity'] as List?)
          ?.nonNulls
          .map((e) => SeverityStatistics.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final countBySeverity = this.countBySeverity;
    final groupedByAccount = this.groupedByAccount;
    final groupedByDate = this.groupedByDate;
    final groupedByFindingType = this.groupedByFindingType;
    final groupedByResource = this.groupedByResource;
    final groupedBySeverity = this.groupedBySeverity;
    return {
      if (countBySeverity != null) 'countBySeverity': countBySeverity,
      if (groupedByAccount != null) 'groupedByAccount': groupedByAccount,
      if (groupedByDate != null) 'groupedByDate': groupedByDate,
      if (groupedByFindingType != null)
        'groupedByFindingType': groupedByFindingType,
      if (groupedByResource != null) 'groupedByResource': groupedByResource,
      if (groupedBySeverity != null) 'groupedBySeverity': groupedBySeverity,
    };
  }
}

/// Information about severity level for each finding type.
///
/// @nodoc
class SeverityStatistics {
  /// The timestamp at which a finding type for a specific severity was last
  /// generated.
  final DateTime? lastGeneratedAt;

  /// The severity level associated with each finding type.
  final double? severity;

  /// The total number of findings associated with this severity.
  final int? totalFindings;

  SeverityStatistics({
    this.lastGeneratedAt,
    this.severity,
    this.totalFindings,
  });

  factory SeverityStatistics.fromJson(Map<String, dynamic> json) {
    return SeverityStatistics(
      lastGeneratedAt: timeStampFromJson(json['lastGeneratedAt']),
      severity: _s.parseJsonDouble(json['severity']),
      totalFindings: json['totalFindings'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final lastGeneratedAt = this.lastGeneratedAt;
    final severity = this.severity;
    final totalFindings = this.totalFindings;
    return {
      if (lastGeneratedAt != null)
        'lastGeneratedAt': unixTimestampToJson(lastGeneratedAt),
      if (severity != null) 'severity': _s.encodeJsonDouble(severity),
      if (totalFindings != null) 'totalFindings': totalFindings,
    };
  }
}

/// Information about each resource type associated with the
/// <code>groupedByResource</code> statistics.
///
/// @nodoc
class ResourceStatistics {
  /// The ID of the Amazon Web Services account.
  final String? accountId;

  /// The timestamp at which the statistics for this resource was last generated.
  final DateTime? lastGeneratedAt;

  /// ID associated with each resource. The following list provides the mapping of
  /// the resource type and resource ID.
  /// <p class="title"> <b>Mapping of resource and resource ID</b>
  ///
  /// <ul>
  /// <li>
  /// AccessKey - <code>resource.accessKeyDetails.accessKeyId</code>
  /// </li>
  /// <li>
  /// Container - <code>resource.containerDetails.id</code>
  /// </li>
  /// <li>
  /// ECSCluster - <code>resource.ecsClusterDetails.name</code>
  /// </li>
  /// <li>
  /// EKSCluster - <code>resource.eksClusterDetails.name</code>
  /// </li>
  /// <li>
  /// Instance - <code>resource.instanceDetails.instanceId</code>
  /// </li>
  /// <li>
  /// KubernetesCluster -
  /// <code>resource.kubernetesDetails.kubernetesWorkloadDetails.name</code>
  /// </li>
  /// <li>
  /// Lambda - <code>resource.lambdaDetails.functionName</code>
  /// </li>
  /// <li>
  /// RDSDBInstance -
  /// <code>resource.rdsDbInstanceDetails.dbInstanceIdentifier</code>
  /// </li>
  /// <li>
  /// S3Bucket - <code>resource.s3BucketDetails.name</code>
  /// </li>
  /// <li>
  /// S3Object - <code>resource.s3BucketDetails.name</code>
  /// </li>
  /// </ul>
  final String? resourceId;

  /// The type of resource.
  final String? resourceType;

  /// The total number of findings associated with this resource.
  final int? totalFindings;

  ResourceStatistics({
    this.accountId,
    this.lastGeneratedAt,
    this.resourceId,
    this.resourceType,
    this.totalFindings,
  });

  factory ResourceStatistics.fromJson(Map<String, dynamic> json) {
    return ResourceStatistics(
      accountId: json['accountId'] as String?,
      lastGeneratedAt: timeStampFromJson(json['lastGeneratedAt']),
      resourceId: json['resourceId'] as String?,
      resourceType: json['resourceType'] as String?,
      totalFindings: json['totalFindings'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final accountId = this.accountId;
    final lastGeneratedAt = this.lastGeneratedAt;
    final resourceId = this.resourceId;
    final resourceType = this.resourceType;
    final totalFindings = this.totalFindings;
    return {
      if (accountId != null) 'accountId': accountId,
      if (lastGeneratedAt != null)
        'lastGeneratedAt': unixTimestampToJson(lastGeneratedAt),
      if (resourceId != null) 'resourceId': resourceId,
      if (resourceType != null) 'resourceType': resourceType,
      if (totalFindings != null) 'totalFindings': totalFindings,
    };
  }
}

/// Information about each finding type associated with the
/// <code>groupedByFindingType</code> statistics.
///
/// @nodoc
class FindingTypeStatistics {
  /// Name of the finding type.
  final String? findingType;

  /// The timestamp at which this finding type was last generated in your
  /// environment.
  final DateTime? lastGeneratedAt;

  /// The total number of findings associated with generated for each distinct
  /// finding type.
  final int? totalFindings;

  FindingTypeStatistics({
    this.findingType,
    this.lastGeneratedAt,
    this.totalFindings,
  });

  factory FindingTypeStatistics.fromJson(Map<String, dynamic> json) {
    return FindingTypeStatistics(
      findingType: json['findingType'] as String?,
      lastGeneratedAt: timeStampFromJson(json['lastGeneratedAt']),
      totalFindings: json['totalFindings'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final findingType = this.findingType;
    final lastGeneratedAt = this.lastGeneratedAt;
    final totalFindings = this.totalFindings;
    return {
      if (findingType != null) 'findingType': findingType,
      if (lastGeneratedAt != null)
        'lastGeneratedAt': unixTimestampToJson(lastGeneratedAt),
      if (totalFindings != null) 'totalFindings': totalFindings,
    };
  }
}

/// Represents list a map of dates with a count of total findings generated on
/// each date.
///
/// @nodoc
class DateStatistics {
  /// The timestamp when the total findings count is observed.
  ///
  /// For example, <code>Date</code> would look like
  /// <code>"2024-09-05T17:00:00-07:00"</code> whereas
  /// <code>LastGeneratedAt</code> would look like 2024-09-05T17:12:29-07:00".
  final DateTime? date;

  /// The timestamp at which the last finding in the findings count, was
  /// generated.
  final DateTime? lastGeneratedAt;

  /// The severity of the findings generated on each date.
  final double? severity;

  /// The total number of findings that were generated per severity level on each
  /// date.
  final int? totalFindings;

  DateStatistics({
    this.date,
    this.lastGeneratedAt,
    this.severity,
    this.totalFindings,
  });

  factory DateStatistics.fromJson(Map<String, dynamic> json) {
    return DateStatistics(
      date: timeStampFromJson(json['date']),
      lastGeneratedAt: timeStampFromJson(json['lastGeneratedAt']),
      severity: _s.parseJsonDouble(json['severity']),
      totalFindings: json['totalFindings'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final date = this.date;
    final lastGeneratedAt = this.lastGeneratedAt;
    final severity = this.severity;
    final totalFindings = this.totalFindings;
    return {
      if (date != null) 'date': unixTimestampToJson(date),
      if (lastGeneratedAt != null)
        'lastGeneratedAt': unixTimestampToJson(lastGeneratedAt),
      if (severity != null) 'severity': _s.encodeJsonDouble(severity),
      if (totalFindings != null) 'totalFindings': totalFindings,
    };
  }
}

/// Represents a list of map of accounts with the number of findings associated
/// with each account.
///
/// @nodoc
class AccountStatistics {
  /// The ID of the Amazon Web Services account.
  final String? accountId;

  /// The timestamp at which the finding for this account was last generated.
  final DateTime? lastGeneratedAt;

  /// The total number of findings associated with an account.
  final int? totalFindings;

  AccountStatistics({
    this.accountId,
    this.lastGeneratedAt,
    this.totalFindings,
  });

  factory AccountStatistics.fromJson(Map<String, dynamic> json) {
    return AccountStatistics(
      accountId: json['accountId'] as String?,
      lastGeneratedAt: timeStampFromJson(json['lastGeneratedAt']),
      totalFindings: json['totalFindings'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final accountId = this.accountId;
    final lastGeneratedAt = this.lastGeneratedAt;
    final totalFindings = this.totalFindings;
    return {
      if (accountId != null) 'accountId': accountId,
      if (lastGeneratedAt != null)
        'lastGeneratedAt': unixTimestampToJson(lastGeneratedAt),
      if (totalFindings != null) 'totalFindings': totalFindings,
    };
  }
}

/// @nodoc
class GroupByType {
  static const account = GroupByType._('ACCOUNT');
  static const date = GroupByType._('DATE');
  static const findingType = GroupByType._('FINDING_TYPE');
  static const resource = GroupByType._('RESOURCE');
  static const severity = GroupByType._('SEVERITY');

  final String value;

  const GroupByType._(this.value);

  static const values = [account, date, findingType, resource, severity];

  static GroupByType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => GroupByType._(value));

  @override
  bool operator ==(other) => other is GroupByType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class FindingStatisticType {
  static const countBySeverity = FindingStatisticType._('COUNT_BY_SEVERITY');

  final String value;

  const FindingStatisticType._(this.value);

  static const values = [countBySeverity];

  static FindingStatisticType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => FindingStatisticType._(value));

  @override
  bool operator ==(other) =>
      other is FindingStatisticType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the finding that is generated when abnormal or
/// suspicious activity is detected.
///
/// @nodoc
class Finding {
  /// The ID of the account in which the finding was generated.
  final String accountId;

  /// The ARN of the finding.
  final String arn;

  /// The time and date when the finding was created.
  final String createdAt;

  /// The ID of the finding.
  final String id;

  /// The Region where the finding was generated. For findings generated from <a
  /// href="https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-concepts.html#cloudtrail-concepts-global-service-events">Global
  /// Service Events</a>, the Region value in the finding might differ from the
  /// Region where GuardDuty identifies the potential threat. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_data-sources.html#cloudtrail_global">How
  /// GuardDuty handles Amazon Web Services CloudTrail global events</a> in the
  /// <i>Amazon GuardDuty User Guide</i>.
  final String region;
  final Resource resource;

  /// The version of the schema used for the finding.
  final String schemaVersion;

  /// The severity of the finding.
  final double severity;

  /// The type of finding.
  final String type;

  /// The time and date when the finding was last updated.
  final String updatedAt;

  /// Amazon Resource Name (ARN) associated with the attack sequence finding.
  final String? associatedAttackSequenceArn;

  /// The confidence score for the finding.
  final double? confidence;

  /// The description of the finding.
  final String? description;

  /// The partition associated with the finding.
  final String? partition;
  final Service? service;

  /// The title of the finding.
  final String? title;

  Finding({
    required this.accountId,
    required this.arn,
    required this.createdAt,
    required this.id,
    required this.region,
    required this.resource,
    required this.schemaVersion,
    required this.severity,
    required this.type,
    required this.updatedAt,
    this.associatedAttackSequenceArn,
    this.confidence,
    this.description,
    this.partition,
    this.service,
    this.title,
  });

  factory Finding.fromJson(Map<String, dynamic> json) {
    return Finding(
      accountId: (json['accountId'] as String?) ?? '',
      arn: (json['arn'] as String?) ?? '',
      createdAt: (json['createdAt'] as String?) ?? '',
      id: (json['id'] as String?) ?? '',
      region: (json['region'] as String?) ?? '',
      resource: Resource.fromJson((json['resource'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
      schemaVersion: (json['schemaVersion'] as String?) ?? '',
      severity: _s.parseJsonDouble(json['severity']) ?? 0,
      type: (json['type'] as String?) ?? '',
      updatedAt: (json['updatedAt'] as String?) ?? '',
      associatedAttackSequenceArn:
          json['associatedAttackSequenceArn'] as String?,
      confidence: _s.parseJsonDouble(json['confidence']),
      description: json['description'] as String?,
      partition: json['partition'] as String?,
      service: json['service'] != null
          ? Service.fromJson(json['service'] as Map<String, dynamic>)
          : null,
      title: json['title'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accountId = this.accountId;
    final arn = this.arn;
    final createdAt = this.createdAt;
    final id = this.id;
    final region = this.region;
    final resource = this.resource;
    final schemaVersion = this.schemaVersion;
    final severity = this.severity;
    final type = this.type;
    final updatedAt = this.updatedAt;
    final associatedAttackSequenceArn = this.associatedAttackSequenceArn;
    final confidence = this.confidence;
    final description = this.description;
    final partition = this.partition;
    final service = this.service;
    final title = this.title;
    return {
      'accountId': accountId,
      'arn': arn,
      'createdAt': createdAt,
      'id': id,
      'region': region,
      'resource': resource,
      'schemaVersion': schemaVersion,
      'severity': _s.encodeJsonDouble(severity),
      'type': type,
      'updatedAt': updatedAt,
      if (associatedAttackSequenceArn != null)
        'associatedAttackSequenceArn': associatedAttackSequenceArn,
      if (confidence != null) 'confidence': _s.encodeJsonDouble(confidence),
      if (description != null) 'description': description,
      if (partition != null) 'partition': partition,
      if (service != null) 'service': service,
      if (title != null) 'title': title,
    };
  }
}

/// Contains information about the Amazon Web Services resource associated with
/// the activity that prompted GuardDuty to generate a finding.
///
/// @nodoc
class Resource {
  /// The IAM access key details (user information) of a user that engaged in the
  /// activity that prompted GuardDuty to generate a finding.
  final AccessKeyDetails? accessKeyDetails;

  /// Contains information about the Bedrock guardrail that was involved in a
  /// finding.
  final BedrockGuardrailDetails? bedrockGuardrailDetails;
  final Container? containerDetails;

  /// Contains details about the EBS snapshot that was scanned.
  final EbsSnapshotDetails? ebsSnapshotDetails;

  /// Contains list of scanned and skipped EBS volumes with details.
  final EbsVolumeDetails? ebsVolumeDetails;

  /// Contains details about the EC2 image that was scanned.
  final Ec2ImageDetails? ec2ImageDetails;

  /// Contains information about the details of the ECS Cluster.
  final EcsClusterDetails? ecsClusterDetails;

  /// Details about the EKS cluster involved in a Kubernetes finding.
  final EksClusterDetails? eksClusterDetails;

  /// The information about the EC2 instance associated with the activity that
  /// prompted GuardDuty to generate a finding.
  final InstanceDetails? instanceDetails;

  /// Details about the Kubernetes user and workload involved in a Kubernetes
  /// finding.
  final KubernetesDetails? kubernetesDetails;

  /// Contains information about the Lambda function that was involved in a
  /// finding.
  final LambdaDetails? lambdaDetails;

  /// Contains information about the AI models involved in a finding.
  final List<ModelDetail>? modelDetails;

  /// Contains information about the database instance to which an anomalous login
  /// attempt was made.
  final RdsDbInstanceDetails? rdsDbInstanceDetails;

  /// Contains information about the user details through which anomalous login
  /// attempt was made.
  final RdsDbUserDetails? rdsDbUserDetails;

  /// Contains information about the RDS Limitless database that was involved in a
  /// GuardDuty finding.
  final RdsLimitlessDbDetails? rdsLimitlessDbDetails;

  /// Contains details about the backup recovery point that was scanned.
  final RecoveryPointDetails? recoveryPointDetails;

  /// The type of Amazon Web Services resource.
  final String? resourceType;

  /// Contains information on the S3 bucket.
  final List<S3BucketDetail>? s3BucketDetails;

  Resource({
    this.accessKeyDetails,
    this.bedrockGuardrailDetails,
    this.containerDetails,
    this.ebsSnapshotDetails,
    this.ebsVolumeDetails,
    this.ec2ImageDetails,
    this.ecsClusterDetails,
    this.eksClusterDetails,
    this.instanceDetails,
    this.kubernetesDetails,
    this.lambdaDetails,
    this.modelDetails,
    this.rdsDbInstanceDetails,
    this.rdsDbUserDetails,
    this.rdsLimitlessDbDetails,
    this.recoveryPointDetails,
    this.resourceType,
    this.s3BucketDetails,
  });

  factory Resource.fromJson(Map<String, dynamic> json) {
    return Resource(
      accessKeyDetails: json['accessKeyDetails'] != null
          ? AccessKeyDetails.fromJson(
              json['accessKeyDetails'] as Map<String, dynamic>)
          : null,
      bedrockGuardrailDetails: json['bedrockGuardrailDetails'] != null
          ? BedrockGuardrailDetails.fromJson(
              json['bedrockGuardrailDetails'] as Map<String, dynamic>)
          : null,
      containerDetails: json['containerDetails'] != null
          ? Container.fromJson(json['containerDetails'] as Map<String, dynamic>)
          : null,
      ebsSnapshotDetails: json['ebsSnapshotDetails'] != null
          ? EbsSnapshotDetails.fromJson(
              json['ebsSnapshotDetails'] as Map<String, dynamic>)
          : null,
      ebsVolumeDetails: json['ebsVolumeDetails'] != null
          ? EbsVolumeDetails.fromJson(
              json['ebsVolumeDetails'] as Map<String, dynamic>)
          : null,
      ec2ImageDetails: json['ec2ImageDetails'] != null
          ? Ec2ImageDetails.fromJson(
              json['ec2ImageDetails'] as Map<String, dynamic>)
          : null,
      ecsClusterDetails: json['ecsClusterDetails'] != null
          ? EcsClusterDetails.fromJson(
              json['ecsClusterDetails'] as Map<String, dynamic>)
          : null,
      eksClusterDetails: json['eksClusterDetails'] != null
          ? EksClusterDetails.fromJson(
              json['eksClusterDetails'] as Map<String, dynamic>)
          : null,
      instanceDetails: json['instanceDetails'] != null
          ? InstanceDetails.fromJson(
              json['instanceDetails'] as Map<String, dynamic>)
          : null,
      kubernetesDetails: json['kubernetesDetails'] != null
          ? KubernetesDetails.fromJson(
              json['kubernetesDetails'] as Map<String, dynamic>)
          : null,
      lambdaDetails: json['lambdaDetails'] != null
          ? LambdaDetails.fromJson(
              json['lambdaDetails'] as Map<String, dynamic>)
          : null,
      modelDetails: (json['modelDetails'] as List?)
          ?.nonNulls
          .map((e) => ModelDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
      rdsDbInstanceDetails: json['rdsDbInstanceDetails'] != null
          ? RdsDbInstanceDetails.fromJson(
              json['rdsDbInstanceDetails'] as Map<String, dynamic>)
          : null,
      rdsDbUserDetails: json['rdsDbUserDetails'] != null
          ? RdsDbUserDetails.fromJson(
              json['rdsDbUserDetails'] as Map<String, dynamic>)
          : null,
      rdsLimitlessDbDetails: json['rdsLimitlessDbDetails'] != null
          ? RdsLimitlessDbDetails.fromJson(
              json['rdsLimitlessDbDetails'] as Map<String, dynamic>)
          : null,
      recoveryPointDetails: json['recoveryPointDetails'] != null
          ? RecoveryPointDetails.fromJson(
              json['recoveryPointDetails'] as Map<String, dynamic>)
          : null,
      resourceType: json['resourceType'] as String?,
      s3BucketDetails: (json['s3BucketDetails'] as List?)
          ?.nonNulls
          .map((e) => S3BucketDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final accessKeyDetails = this.accessKeyDetails;
    final bedrockGuardrailDetails = this.bedrockGuardrailDetails;
    final containerDetails = this.containerDetails;
    final ebsSnapshotDetails = this.ebsSnapshotDetails;
    final ebsVolumeDetails = this.ebsVolumeDetails;
    final ec2ImageDetails = this.ec2ImageDetails;
    final ecsClusterDetails = this.ecsClusterDetails;
    final eksClusterDetails = this.eksClusterDetails;
    final instanceDetails = this.instanceDetails;
    final kubernetesDetails = this.kubernetesDetails;
    final lambdaDetails = this.lambdaDetails;
    final modelDetails = this.modelDetails;
    final rdsDbInstanceDetails = this.rdsDbInstanceDetails;
    final rdsDbUserDetails = this.rdsDbUserDetails;
    final rdsLimitlessDbDetails = this.rdsLimitlessDbDetails;
    final recoveryPointDetails = this.recoveryPointDetails;
    final resourceType = this.resourceType;
    final s3BucketDetails = this.s3BucketDetails;
    return {
      if (accessKeyDetails != null) 'accessKeyDetails': accessKeyDetails,
      if (bedrockGuardrailDetails != null)
        'bedrockGuardrailDetails': bedrockGuardrailDetails,
      if (containerDetails != null) 'containerDetails': containerDetails,
      if (ebsSnapshotDetails != null) 'ebsSnapshotDetails': ebsSnapshotDetails,
      if (ebsVolumeDetails != null) 'ebsVolumeDetails': ebsVolumeDetails,
      if (ec2ImageDetails != null) 'ec2ImageDetails': ec2ImageDetails,
      if (ecsClusterDetails != null) 'ecsClusterDetails': ecsClusterDetails,
      if (eksClusterDetails != null) 'eksClusterDetails': eksClusterDetails,
      if (instanceDetails != null) 'instanceDetails': instanceDetails,
      if (kubernetesDetails != null) 'kubernetesDetails': kubernetesDetails,
      if (lambdaDetails != null) 'lambdaDetails': lambdaDetails,
      if (modelDetails != null) 'modelDetails': modelDetails,
      if (rdsDbInstanceDetails != null)
        'rdsDbInstanceDetails': rdsDbInstanceDetails,
      if (rdsDbUserDetails != null) 'rdsDbUserDetails': rdsDbUserDetails,
      if (rdsLimitlessDbDetails != null)
        'rdsLimitlessDbDetails': rdsLimitlessDbDetails,
      if (recoveryPointDetails != null)
        'recoveryPointDetails': recoveryPointDetails,
      if (resourceType != null) 'resourceType': resourceType,
      if (s3BucketDetails != null) 's3BucketDetails': s3BucketDetails,
    };
  }
}

/// Contains additional information about the generated finding.
///
/// @nodoc
class Service {
  /// Information about the activity that is described in a finding.
  final Action? action;

  /// Contains additional information about the generated finding.
  final ServiceAdditionalInfo? additionalInfo;

  /// Indicates whether this finding is archived.
  final bool? archived;

  /// The total count of the occurrences of this finding type.
  final int? count;

  /// Contains information about the detected unusual behavior.
  final Detection? detection;

  /// The detector ID for the GuardDuty service.
  final String? detectorId;

  /// Returns details from the malware scan that created a finding.
  final EbsVolumeScanDetails? ebsVolumeScanDetails;

  /// The first-seen timestamp of the activity that prompted GuardDuty to generate
  /// this finding.
  final String? eventFirstSeen;

  /// The last-seen timestamp of the activity that prompted GuardDuty to generate
  /// this finding.
  final String? eventLastSeen;

  /// An evidence object associated with the service.
  final Evidence? evidence;

  /// The name of the feature that generated a finding.
  final String? featureName;

  /// Returns details from the malware scan that generated a GuardDuty finding.
  final MalwareScanDetails? malwareScanDetails;

  /// The resource role information for this finding.
  final String? resourceRole;

  /// Information about the process and any required context values for a specific
  /// finding
  final RuntimeDetails? runtimeDetails;

  /// The name of the Amazon Web Services service (GuardDuty) that generated a
  /// finding.
  final String? serviceName;

  /// Feedback that was submitted about the finding.
  final String? userFeedback;

  Service({
    this.action,
    this.additionalInfo,
    this.archived,
    this.count,
    this.detection,
    this.detectorId,
    this.ebsVolumeScanDetails,
    this.eventFirstSeen,
    this.eventLastSeen,
    this.evidence,
    this.featureName,
    this.malwareScanDetails,
    this.resourceRole,
    this.runtimeDetails,
    this.serviceName,
    this.userFeedback,
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      action: json['action'] != null
          ? Action.fromJson(json['action'] as Map<String, dynamic>)
          : null,
      additionalInfo: json['additionalInfo'] != null
          ? ServiceAdditionalInfo.fromJson(
              json['additionalInfo'] as Map<String, dynamic>)
          : null,
      archived: json['archived'] as bool?,
      count: json['count'] as int?,
      detection: json['detection'] != null
          ? Detection.fromJson(json['detection'] as Map<String, dynamic>)
          : null,
      detectorId: json['detectorId'] as String?,
      ebsVolumeScanDetails: json['ebsVolumeScanDetails'] != null
          ? EbsVolumeScanDetails.fromJson(
              json['ebsVolumeScanDetails'] as Map<String, dynamic>)
          : null,
      eventFirstSeen: json['eventFirstSeen'] as String?,
      eventLastSeen: json['eventLastSeen'] as String?,
      evidence: json['evidence'] != null
          ? Evidence.fromJson(json['evidence'] as Map<String, dynamic>)
          : null,
      featureName: json['featureName'] as String?,
      malwareScanDetails: json['malwareScanDetails'] != null
          ? MalwareScanDetails.fromJson(
              json['malwareScanDetails'] as Map<String, dynamic>)
          : null,
      resourceRole: json['resourceRole'] as String?,
      runtimeDetails: json['runtimeDetails'] != null
          ? RuntimeDetails.fromJson(
              json['runtimeDetails'] as Map<String, dynamic>)
          : null,
      serviceName: json['serviceName'] as String?,
      userFeedback: json['userFeedback'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final action = this.action;
    final additionalInfo = this.additionalInfo;
    final archived = this.archived;
    final count = this.count;
    final detection = this.detection;
    final detectorId = this.detectorId;
    final ebsVolumeScanDetails = this.ebsVolumeScanDetails;
    final eventFirstSeen = this.eventFirstSeen;
    final eventLastSeen = this.eventLastSeen;
    final evidence = this.evidence;
    final featureName = this.featureName;
    final malwareScanDetails = this.malwareScanDetails;
    final resourceRole = this.resourceRole;
    final runtimeDetails = this.runtimeDetails;
    final serviceName = this.serviceName;
    final userFeedback = this.userFeedback;
    return {
      if (action != null) 'action': action,
      if (additionalInfo != null) 'additionalInfo': additionalInfo,
      if (archived != null) 'archived': archived,
      if (count != null) 'count': count,
      if (detection != null) 'detection': detection,
      if (detectorId != null) 'detectorId': detectorId,
      if (ebsVolumeScanDetails != null)
        'ebsVolumeScanDetails': ebsVolumeScanDetails,
      if (eventFirstSeen != null) 'eventFirstSeen': eventFirstSeen,
      if (eventLastSeen != null) 'eventLastSeen': eventLastSeen,
      if (evidence != null) 'evidence': evidence,
      if (featureName != null) 'featureName': featureName,
      if (malwareScanDetails != null) 'malwareScanDetails': malwareScanDetails,
      if (resourceRole != null) 'resourceRole': resourceRole,
      if (runtimeDetails != null) 'runtimeDetails': runtimeDetails,
      if (serviceName != null) 'serviceName': serviceName,
      if (userFeedback != null) 'userFeedback': userFeedback,
    };
  }
}

/// Contains information about actions.
///
/// @nodoc
class Action {
  /// The GuardDuty finding activity type.
  final String? actionType;

  /// Information about the AWS_API_CALL action described in this finding.
  final AwsApiCallAction? awsApiCallAction;

  /// Information about the DNS_REQUEST action described in this finding.
  final DnsRequestAction? dnsRequestAction;

  /// Information about the Kubernetes API call action described in this finding.
  final KubernetesApiCallAction? kubernetesApiCallAction;

  /// Information whether the user has the permission to use a specific Kubernetes
  /// API.
  final KubernetesPermissionCheckedDetails? kubernetesPermissionCheckedDetails;

  /// Information about the role binding that grants the permission defined in a
  /// Kubernetes role.
  final KubernetesRoleBindingDetails? kubernetesRoleBindingDetails;

  /// Information about the Kubernetes role name and role type.
  final KubernetesRoleDetails? kubernetesRoleDetails;

  /// Information about the NETWORK_CONNECTION action described in this finding.
  final NetworkConnectionAction? networkConnectionAction;

  /// Information about the PORT_PROBE action described in this finding.
  final PortProbeAction? portProbeAction;

  /// Information about <code>RDS_LOGIN_ATTEMPT</code> action described in this
  /// finding.
  final RdsLoginAttemptAction? rdsLoginAttemptAction;

  Action({
    this.actionType,
    this.awsApiCallAction,
    this.dnsRequestAction,
    this.kubernetesApiCallAction,
    this.kubernetesPermissionCheckedDetails,
    this.kubernetesRoleBindingDetails,
    this.kubernetesRoleDetails,
    this.networkConnectionAction,
    this.portProbeAction,
    this.rdsLoginAttemptAction,
  });

  factory Action.fromJson(Map<String, dynamic> json) {
    return Action(
      actionType: json['actionType'] as String?,
      awsApiCallAction: json['awsApiCallAction'] != null
          ? AwsApiCallAction.fromJson(
              json['awsApiCallAction'] as Map<String, dynamic>)
          : null,
      dnsRequestAction: json['dnsRequestAction'] != null
          ? DnsRequestAction.fromJson(
              json['dnsRequestAction'] as Map<String, dynamic>)
          : null,
      kubernetesApiCallAction: json['kubernetesApiCallAction'] != null
          ? KubernetesApiCallAction.fromJson(
              json['kubernetesApiCallAction'] as Map<String, dynamic>)
          : null,
      kubernetesPermissionCheckedDetails:
          json['kubernetesPermissionCheckedDetails'] != null
              ? KubernetesPermissionCheckedDetails.fromJson(
                  json['kubernetesPermissionCheckedDetails']
                      as Map<String, dynamic>)
              : null,
      kubernetesRoleBindingDetails: json['kubernetesRoleBindingDetails'] != null
          ? KubernetesRoleBindingDetails.fromJson(
              json['kubernetesRoleBindingDetails'] as Map<String, dynamic>)
          : null,
      kubernetesRoleDetails: json['kubernetesRoleDetails'] != null
          ? KubernetesRoleDetails.fromJson(
              json['kubernetesRoleDetails'] as Map<String, dynamic>)
          : null,
      networkConnectionAction: json['networkConnectionAction'] != null
          ? NetworkConnectionAction.fromJson(
              json['networkConnectionAction'] as Map<String, dynamic>)
          : null,
      portProbeAction: json['portProbeAction'] != null
          ? PortProbeAction.fromJson(
              json['portProbeAction'] as Map<String, dynamic>)
          : null,
      rdsLoginAttemptAction: json['rdsLoginAttemptAction'] != null
          ? RdsLoginAttemptAction.fromJson(
              json['rdsLoginAttemptAction'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final actionType = this.actionType;
    final awsApiCallAction = this.awsApiCallAction;
    final dnsRequestAction = this.dnsRequestAction;
    final kubernetesApiCallAction = this.kubernetesApiCallAction;
    final kubernetesPermissionCheckedDetails =
        this.kubernetesPermissionCheckedDetails;
    final kubernetesRoleBindingDetails = this.kubernetesRoleBindingDetails;
    final kubernetesRoleDetails = this.kubernetesRoleDetails;
    final networkConnectionAction = this.networkConnectionAction;
    final portProbeAction = this.portProbeAction;
    final rdsLoginAttemptAction = this.rdsLoginAttemptAction;
    return {
      if (actionType != null) 'actionType': actionType,
      if (awsApiCallAction != null) 'awsApiCallAction': awsApiCallAction,
      if (dnsRequestAction != null) 'dnsRequestAction': dnsRequestAction,
      if (kubernetesApiCallAction != null)
        'kubernetesApiCallAction': kubernetesApiCallAction,
      if (kubernetesPermissionCheckedDetails != null)
        'kubernetesPermissionCheckedDetails':
            kubernetesPermissionCheckedDetails,
      if (kubernetesRoleBindingDetails != null)
        'kubernetesRoleBindingDetails': kubernetesRoleBindingDetails,
      if (kubernetesRoleDetails != null)
        'kubernetesRoleDetails': kubernetesRoleDetails,
      if (networkConnectionAction != null)
        'networkConnectionAction': networkConnectionAction,
      if (portProbeAction != null) 'portProbeAction': portProbeAction,
      if (rdsLoginAttemptAction != null)
        'rdsLoginAttemptAction': rdsLoginAttemptAction,
    };
  }
}

/// Contains information about the reason that the finding was generated.
///
/// @nodoc
class Evidence {
  /// A list of threat intelligence details related to the evidence.
  final List<ThreatIntelligenceDetail>? threatIntelligenceDetails;

  Evidence({
    this.threatIntelligenceDetails,
  });

  factory Evidence.fromJson(Map<String, dynamic> json) {
    return Evidence(
      threatIntelligenceDetails: (json['threatIntelligenceDetails'] as List?)
          ?.nonNulls
          .map((e) =>
              ThreatIntelligenceDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final threatIntelligenceDetails = this.threatIntelligenceDetails;
    return {
      if (threatIntelligenceDetails != null)
        'threatIntelligenceDetails': threatIntelligenceDetails,
    };
  }
}

/// Additional information about the generated finding.
///
/// @nodoc
class ServiceAdditionalInfo {
  /// Describes the type of the additional information.
  final String? type;

  /// This field specifies the value of the additional information.
  final String? value;

  ServiceAdditionalInfo({
    this.type,
    this.value,
  });

  factory ServiceAdditionalInfo.fromJson(Map<String, dynamic> json) {
    return ServiceAdditionalInfo(
      type: json['type'] as String?,
      value: json['value'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final type = this.type;
    final value = this.value;
    return {
      if (type != null) 'type': type,
      if (value != null) 'value': value,
    };
  }
}

/// Contains details from the malware scan that created a finding.
///
/// @nodoc
class EbsVolumeScanDetails {
  /// Returns the completion date and time of the malware scan.
  final DateTime? scanCompletedAt;

  /// Contains a complete view providing malware scan result details.
  final ScanDetections? scanDetections;

  /// Unique Id of the malware scan that generated the finding.
  final String? scanId;

  /// Returns the start date and time of the malware scan.
  final DateTime? scanStartedAt;

  /// Specifies the scan type that invoked the malware scan.
  final ScanType? scanType;

  /// Contains list of threat intelligence sources used to detect threats.
  final List<String>? sources;

  /// GuardDuty finding ID that triggered a malware scan.
  final String? triggerFindingId;

  EbsVolumeScanDetails({
    this.scanCompletedAt,
    this.scanDetections,
    this.scanId,
    this.scanStartedAt,
    this.scanType,
    this.sources,
    this.triggerFindingId,
  });

  factory EbsVolumeScanDetails.fromJson(Map<String, dynamic> json) {
    return EbsVolumeScanDetails(
      scanCompletedAt: timeStampFromJson(json['scanCompletedAt']),
      scanDetections: json['scanDetections'] != null
          ? ScanDetections.fromJson(
              json['scanDetections'] as Map<String, dynamic>)
          : null,
      scanId: json['scanId'] as String?,
      scanStartedAt: timeStampFromJson(json['scanStartedAt']),
      scanType: (json['scanType'] as String?)?.let(ScanType.fromString),
      sources:
          (json['sources'] as List?)?.nonNulls.map((e) => e as String).toList(),
      triggerFindingId: json['triggerFindingId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final scanCompletedAt = this.scanCompletedAt;
    final scanDetections = this.scanDetections;
    final scanId = this.scanId;
    final scanStartedAt = this.scanStartedAt;
    final scanType = this.scanType;
    final sources = this.sources;
    final triggerFindingId = this.triggerFindingId;
    return {
      if (scanCompletedAt != null)
        'scanCompletedAt': unixTimestampToJson(scanCompletedAt),
      if (scanDetections != null) 'scanDetections': scanDetections,
      if (scanId != null) 'scanId': scanId,
      if (scanStartedAt != null)
        'scanStartedAt': unixTimestampToJson(scanStartedAt),
      if (scanType != null) 'scanType': scanType.value,
      if (sources != null) 'sources': sources,
      if (triggerFindingId != null) 'triggerFindingId': triggerFindingId,
    };
  }
}

/// Information about the process and any required context values for a specific
/// finding.
///
/// @nodoc
class RuntimeDetails {
  /// Additional information about the suspicious activity.
  final RuntimeContext? context;

  /// Information about the observed process.
  final ProcessDetails? process;

  RuntimeDetails({
    this.context,
    this.process,
  });

  factory RuntimeDetails.fromJson(Map<String, dynamic> json) {
    return RuntimeDetails(
      context: json['context'] != null
          ? RuntimeContext.fromJson(json['context'] as Map<String, dynamic>)
          : null,
      process: json['process'] != null
          ? ProcessDetails.fromJson(json['process'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final context = this.context;
    final process = this.process;
    return {
      if (context != null) 'context': context,
      if (process != null) 'process': process,
    };
  }
}

/// Contains information about the detected behavior.
///
/// @nodoc
class Detection {
  /// The details about the anomalous activity that caused GuardDuty to generate
  /// the finding.
  final Anomaly? anomaly;

  /// The details about the attack sequence.
  final Sequence? sequence;

  Detection({
    this.anomaly,
    this.sequence,
  });

  factory Detection.fromJson(Map<String, dynamic> json) {
    return Detection(
      anomaly: json['anomaly'] != null
          ? Anomaly.fromJson(json['anomaly'] as Map<String, dynamic>)
          : null,
      sequence: json['sequence'] != null
          ? Sequence.fromJson(json['sequence'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final anomaly = this.anomaly;
    final sequence = this.sequence;
    return {
      if (anomaly != null) 'anomaly': anomaly,
      if (sequence != null) 'sequence': sequence,
    };
  }
}

/// Information about the malware scan that generated a GuardDuty finding.
///
/// @nodoc
class MalwareScanDetails {
  /// The category of the malware scan.
  final ScanCategory? scanCategory;

  /// The configuration settings used for the malware scan.
  final MalwareProtectionFindingsScanConfiguration? scanConfiguration;

  /// The unique identifier for the malware scan.
  final String? scanId;

  /// The type of malware scan performed.
  final MalwareProtectionScanType? scanType;

  /// Information about the detected threats associated with the generated
  /// GuardDuty finding.
  final List<Threat>? threats;

  /// The number of unique malware threats detected during the scan.
  final int? uniqueThreatCount;

  MalwareScanDetails({
    this.scanCategory,
    this.scanConfiguration,
    this.scanId,
    this.scanType,
    this.threats,
    this.uniqueThreatCount,
  });

  factory MalwareScanDetails.fromJson(Map<String, dynamic> json) {
    return MalwareScanDetails(
      scanCategory:
          (json['scanCategory'] as String?)?.let(ScanCategory.fromString),
      scanConfiguration: json['scanConfiguration'] != null
          ? MalwareProtectionFindingsScanConfiguration.fromJson(
              json['scanConfiguration'] as Map<String, dynamic>)
          : null,
      scanId: json['scanId'] as String?,
      scanType: (json['scanType'] as String?)
          ?.let(MalwareProtectionScanType.fromString),
      threats: (json['threats'] as List?)
          ?.nonNulls
          .map((e) => Threat.fromJson(e as Map<String, dynamic>))
          .toList(),
      uniqueThreatCount: json['uniqueThreatCount'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final scanCategory = this.scanCategory;
    final scanConfiguration = this.scanConfiguration;
    final scanId = this.scanId;
    final scanType = this.scanType;
    final threats = this.threats;
    final uniqueThreatCount = this.uniqueThreatCount;
    return {
      if (scanCategory != null) 'scanCategory': scanCategory.value,
      if (scanConfiguration != null) 'scanConfiguration': scanConfiguration,
      if (scanId != null) 'scanId': scanId,
      if (scanType != null) 'scanType': scanType.value,
      if (threats != null) 'threats': threats,
      if (uniqueThreatCount != null) 'uniqueThreatCount': uniqueThreatCount,
    };
  }
}

/// Contains finding configuration details about the malware scan.
///
/// @nodoc
class MalwareProtectionFindingsScanConfiguration {
  final IncrementalScanDetails? incrementalScanDetails;

  /// The event that triggered the malware scan.
  final TriggerType? triggerType;

  MalwareProtectionFindingsScanConfiguration({
    this.incrementalScanDetails,
    this.triggerType,
  });

  factory MalwareProtectionFindingsScanConfiguration.fromJson(
      Map<String, dynamic> json) {
    return MalwareProtectionFindingsScanConfiguration(
      incrementalScanDetails: json['incrementalScanDetails'] != null
          ? IncrementalScanDetails.fromJson(
              json['incrementalScanDetails'] as Map<String, dynamic>)
          : null,
      triggerType:
          (json['triggerType'] as String?)?.let(TriggerType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final incrementalScanDetails = this.incrementalScanDetails;
    final triggerType = this.triggerType;
    return {
      if (incrementalScanDetails != null)
        'incrementalScanDetails': incrementalScanDetails,
      if (triggerType != null) 'triggerType': triggerType.value,
    };
  }
}

/// Information about the detected threats associated with the generated
/// finding.
///
/// @nodoc
class Threat {
  /// The number of occurrences of this specific threat detected during the scan.
  final int? count;

  /// The hash identifier of the detected malware threat.
  final String? hash;

  /// Detailed information about the detected malware threat.
  final List<ItemDetails>? itemDetails;

  /// Information about the nested item path and hash of the protected resource.
  final List<ItemPath>? itemPaths;

  /// Name of the detected threat that caused GuardDuty to generate this finding.
  final String? name;

  /// Source of the threat that generated this finding.
  final String? source;

  Threat({
    this.count,
    this.hash,
    this.itemDetails,
    this.itemPaths,
    this.name,
    this.source,
  });

  factory Threat.fromJson(Map<String, dynamic> json) {
    return Threat(
      count: json['count'] as int?,
      hash: json['hash'] as String?,
      itemDetails: (json['itemDetails'] as List?)
          ?.nonNulls
          .map((e) => ItemDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      itemPaths: (json['itemPaths'] as List?)
          ?.nonNulls
          .map((e) => ItemPath.fromJson(e as Map<String, dynamic>))
          .toList(),
      name: json['name'] as String?,
      source: json['source'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final count = this.count;
    final hash = this.hash;
    final itemDetails = this.itemDetails;
    final itemPaths = this.itemPaths;
    final name = this.name;
    final source = this.source;
    return {
      if (count != null) 'count': count,
      if (hash != null) 'hash': hash,
      if (itemDetails != null) 'itemDetails': itemDetails,
      if (itemPaths != null) 'itemPaths': itemPaths,
      if (name != null) 'name': name,
      if (source != null) 'source': source,
    };
  }
}

/// Information about the nested item path and hash of the protected resource.
///
/// @nodoc
class ItemPath {
  /// The hash value of the infected resource.
  final String? hash;

  /// The nested item path where the infected file was found.
  final String? nestedItemPath;

  ItemPath({
    this.hash,
    this.nestedItemPath,
  });

  factory ItemPath.fromJson(Map<String, dynamic> json) {
    return ItemPath(
      hash: json['hash'] as String?,
      nestedItemPath: json['nestedItemPath'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final hash = this.hash;
    final nestedItemPath = this.nestedItemPath;
    return {
      if (hash != null) 'hash': hash,
      if (nestedItemPath != null) 'nestedItemPath': nestedItemPath,
    };
  }
}

/// Contains information about the anomalies.
///
/// @nodoc
class Anomaly {
  /// Information about the types of profiles.
  final Map<String, Map<String, List<AnomalyObject>>>? profiles;

  /// Information about the behavior of the anomalies.
  final AnomalyUnusual? unusual;

  Anomaly({
    this.profiles,
    this.unusual,
  });

  factory Anomaly.fromJson(Map<String, dynamic> json) {
    return Anomaly(
      profiles: (json['profiles'] as Map<String, dynamic>?)?.map((k, e) =>
          MapEntry(
              k,
              (e as Map<String, dynamic>).map((k, e) => MapEntry(
                  k,
                  (e as List)
                      .nonNulls
                      .map((e) =>
                          AnomalyObject.fromJson(e as Map<String, dynamic>))
                      .toList())))),
      unusual: json['unusual'] != null
          ? AnomalyUnusual.fromJson(json['unusual'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final profiles = this.profiles;
    final unusual = this.unusual;
    return {
      if (profiles != null) 'profiles': profiles,
      if (unusual != null) 'unusual': unusual,
    };
  }
}

/// Contains information about the GuardDuty attack sequence finding.
///
/// @nodoc
class Sequence {
  /// Description of the attack sequence.
  final String description;

  /// Contains information about the signals involved in the attack sequence.
  final List<Signal> signals;

  /// Unique identifier of the attack sequence.
  final String uid;

  /// Contains information about the actors involved in the attack sequence.
  final List<Actor>? actors;

  /// Additional types of sequences that may be associated with the attack
  /// sequence finding, providing further context about the nature of the detected
  /// threat.
  final List<String>? additionalSequenceTypes;

  /// Contains information about the network endpoints that were used in the
  /// attack sequence.
  final List<NetworkEndpoint>? endpoints;

  /// Contains information about the resources involved in the attack sequence.
  final List<ResourceV2>? resources;

  /// Contains information about the indicators observed in the attack sequence.
  final List<Indicator>? sequenceIndicators;

  Sequence({
    required this.description,
    required this.signals,
    required this.uid,
    this.actors,
    this.additionalSequenceTypes,
    this.endpoints,
    this.resources,
    this.sequenceIndicators,
  });

  factory Sequence.fromJson(Map<String, dynamic> json) {
    return Sequence(
      description: (json['description'] as String?) ?? '',
      signals: ((json['signals'] as List?) ?? const [])
          .nonNulls
          .map((e) => Signal.fromJson(e as Map<String, dynamic>))
          .toList(),
      uid: (json['uid'] as String?) ?? '',
      actors: (json['actors'] as List?)
          ?.nonNulls
          .map((e) => Actor.fromJson(e as Map<String, dynamic>))
          .toList(),
      additionalSequenceTypes: (json['additionalSequenceTypes'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      endpoints: (json['endpoints'] as List?)
          ?.nonNulls
          .map((e) => NetworkEndpoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      resources: (json['resources'] as List?)
          ?.nonNulls
          .map((e) => ResourceV2.fromJson(e as Map<String, dynamic>))
          .toList(),
      sequenceIndicators: (json['sequenceIndicators'] as List?)
          ?.nonNulls
          .map((e) => Indicator.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final description = this.description;
    final signals = this.signals;
    final uid = this.uid;
    final actors = this.actors;
    final additionalSequenceTypes = this.additionalSequenceTypes;
    final endpoints = this.endpoints;
    final resources = this.resources;
    final sequenceIndicators = this.sequenceIndicators;
    return {
      'description': description,
      'signals': signals,
      'uid': uid,
      if (actors != null) 'actors': actors,
      if (additionalSequenceTypes != null)
        'additionalSequenceTypes': additionalSequenceTypes,
      if (endpoints != null) 'endpoints': endpoints,
      if (resources != null) 'resources': resources,
      if (sequenceIndicators != null) 'sequenceIndicators': sequenceIndicators,
    };
  }
}

/// Contains information about the indicators that include a set of signals
/// observed in an attack sequence.
///
/// @nodoc
class Indicator {
  /// Specific indicator keys observed in the attack sequence. For description of
  /// the valid values for key, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_findings-summary.html#guardduty-extended-threat-detection-attack-sequence-finding-details">Attack
  /// sequence finding details</a> in the <i>Amazon GuardDuty User Guide</i>.
  final IndicatorType key;

  /// Title describing the indicator.
  final String? title;

  /// Values associated with each indicator key. For example, if the indicator key
  /// is <code>SUSPICIOUS_NETWORK</code>, then the value will be the name of the
  /// network. If the indicator key is <code>ATTACK_TACTIC</code>, then the value
  /// will be one of the MITRE tactics.
  final List<String>? values;

  Indicator({
    required this.key,
    this.title,
    this.values,
  });

  factory Indicator.fromJson(Map<String, dynamic> json) {
    return Indicator(
      key: IndicatorType.fromString((json['key'] as String?) ?? ''),
      title: json['title'] as String?,
      values:
          (json['values'] as List?)?.nonNulls.map((e) => e as String).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final key = this.key;
    final title = this.title;
    final values = this.values;
    return {
      'key': key.value,
      if (title != null) 'title': title,
      if (values != null) 'values': values,
    };
  }
}

/// @nodoc
class IndicatorType {
  static const suspiciousUserAgent = IndicatorType._('SUSPICIOUS_USER_AGENT');
  static const suspiciousNetwork = IndicatorType._('SUSPICIOUS_NETWORK');
  static const maliciousIp = IndicatorType._('MALICIOUS_IP');
  static const torIp = IndicatorType._('TOR_IP');
  static const attackTactic = IndicatorType._('ATTACK_TACTIC');
  static const highRiskApi = IndicatorType._('HIGH_RISK_API');
  static const attackTechnique = IndicatorType._('ATTACK_TECHNIQUE');
  static const unusualApiForAccount =
      IndicatorType._('UNUSUAL_API_FOR_ACCOUNT');
  static const unusualAsnForAccount =
      IndicatorType._('UNUSUAL_ASN_FOR_ACCOUNT');
  static const unusualAsnForUser = IndicatorType._('UNUSUAL_ASN_FOR_USER');
  static const suspiciousProcess = IndicatorType._('SUSPICIOUS_PROCESS');
  static const maliciousDomain = IndicatorType._('MALICIOUS_DOMAIN');
  static const maliciousProcess = IndicatorType._('MALICIOUS_PROCESS');
  static const cryptominingIp = IndicatorType._('CRYPTOMINING_IP');
  static const cryptominingDomain = IndicatorType._('CRYPTOMINING_DOMAIN');
  static const cryptominingProcess = IndicatorType._('CRYPTOMINING_PROCESS');
  static const maliciousFile = IndicatorType._('MALICIOUS_FILE');
  static const vulnerability = IndicatorType._('VULNERABILITY');
  static const maliciousPackage = IndicatorType._('MALICIOUS_PACKAGE');
  static const misconfiguration = IndicatorType._('MISCONFIGURATION');
  static const reachability = IndicatorType._('REACHABILITY');
  static const sensitiveData = IndicatorType._('SENSITIVE_DATA');

  final String value;

  const IndicatorType._(this.value);

  static const values = [
    suspiciousUserAgent,
    suspiciousNetwork,
    maliciousIp,
    torIp,
    attackTactic,
    highRiskApi,
    attackTechnique,
    unusualApiForAccount,
    unusualAsnForAccount,
    unusualAsnForUser,
    suspiciousProcess,
    maliciousDomain,
    maliciousProcess,
    cryptominingIp,
    cryptominingDomain,
    cryptominingProcess,
    maliciousFile,
    vulnerability,
    maliciousPackage,
    misconfiguration,
    reachability,
    sensitiveData
  ];

  static IndicatorType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => IndicatorType._(value));

  @override
  bool operator ==(other) => other is IndicatorType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the signals involved in the attack sequence.
///
/// @nodoc
class Signal {
  /// The number of times this signal was observed.
  final int count;

  /// The timestamp when the first finding or activity related to this signal was
  /// observed.
  final DateTime createdAt;

  /// The timestamp when the first finding or activity related to this signal was
  /// observed.
  final DateTime firstSeenAt;

  /// The timestamp when the last finding or activity related to this signal was
  /// observed.
  final DateTime lastSeenAt;

  /// The name of the signal. For example, when signal type is
  /// <code>FINDING</code>, the signal name is the name of the finding.
  final String name;

  /// The type of the signal used to identify an attack sequence.
  ///
  /// Signals can be GuardDuty findings or activities observed in data sources
  /// that GuardDuty monitors. For more information, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_data-sources.html">Foundational
  /// data sources</a> in the <i>Amazon GuardDuty User Guide</i>.
  ///
  /// A signal type can be one of the valid values listed in this API. Here are
  /// the related descriptions:
  ///
  /// <ul>
  /// <li>
  /// <code>FINDING</code> - Individually generated GuardDuty finding.
  /// </li>
  /// <li>
  /// <code>CLOUD_TRAIL</code> - Activity observed from CloudTrail logs
  /// </li>
  /// <li>
  /// <code>S3_DATA_EVENTS</code> - Activity observed from CloudTrail data events
  /// for S3. Activities associated with this type will show up only when you have
  /// enabled GuardDuty S3 Protection feature in your account. For more
  /// information about S3 Protection and steps to enable it, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/s3-protection.html">S3
  /// Protection</a> in the <i>Amazon GuardDuty User Guide</i>.
  /// </li>
  /// </ul>
  final SignalType type;

  /// The unique identifier of the signal.
  final String uid;

  /// The timestamp when this signal was last observed.
  final DateTime updatedAt;

  /// Information about the IDs of the threat actors involved in the signal.
  final List<String>? actorIds;

  /// The description of the signal.
  final String? description;

  /// Information about the endpoint IDs associated with this signal.
  final List<String>? endpointIds;

  /// Information about the unique identifiers of the resources involved in the
  /// signal.
  final List<String>? resourceUids;

  /// The severity associated with the signal. For more information about
  /// severity, see <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty_findings-severity.html">Findings
  /// severity levels</a> in the <i>Amazon GuardDuty User Guide</i>.
  final double? severity;

  /// Contains information about the indicators associated with the signals.
  final List<Indicator>? signalIndicators;

  Signal({
    required this.count,
    required this.createdAt,
    required this.firstSeenAt,
    required this.lastSeenAt,
    required this.name,
    required this.type,
    required this.uid,
    required this.updatedAt,
    this.actorIds,
    this.description,
    this.endpointIds,
    this.resourceUids,
    this.severity,
    this.signalIndicators,
  });

  factory Signal.fromJson(Map<String, dynamic> json) {
    return Signal(
      count: (json['count'] as int?) ?? 0,
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      firstSeenAt: nonNullableTimeStampFromJson(json['firstSeenAt'] ?? 0),
      lastSeenAt: nonNullableTimeStampFromJson(json['lastSeenAt'] ?? 0),
      name: (json['name'] as String?) ?? '',
      type: SignalType.fromString((json['type'] as String?) ?? ''),
      uid: (json['uid'] as String?) ?? '',
      updatedAt: nonNullableTimeStampFromJson(json['updatedAt'] ?? 0),
      actorIds: (json['actorIds'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      description: json['description'] as String?,
      endpointIds: (json['endpointIds'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      resourceUids: (json['resourceUids'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      severity: _s.parseJsonDouble(json['severity']),
      signalIndicators: (json['signalIndicators'] as List?)
          ?.nonNulls
          .map((e) => Indicator.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final count = this.count;
    final createdAt = this.createdAt;
    final firstSeenAt = this.firstSeenAt;
    final lastSeenAt = this.lastSeenAt;
    final name = this.name;
    final type = this.type;
    final uid = this.uid;
    final updatedAt = this.updatedAt;
    final actorIds = this.actorIds;
    final description = this.description;
    final endpointIds = this.endpointIds;
    final resourceUids = this.resourceUids;
    final severity = this.severity;
    final signalIndicators = this.signalIndicators;
    return {
      'count': count,
      'createdAt': unixTimestampToJson(createdAt),
      'firstSeenAt': unixTimestampToJson(firstSeenAt),
      'lastSeenAt': unixTimestampToJson(lastSeenAt),
      'name': name,
      'type': type.value,
      'uid': uid,
      'updatedAt': unixTimestampToJson(updatedAt),
      if (actorIds != null) 'actorIds': actorIds,
      if (description != null) 'description': description,
      if (endpointIds != null) 'endpointIds': endpointIds,
      if (resourceUids != null) 'resourceUids': resourceUids,
      if (severity != null) 'severity': _s.encodeJsonDouble(severity),
      if (signalIndicators != null) 'signalIndicators': signalIndicators,
    };
  }
}

/// @nodoc
class SignalType {
  static const finding = SignalType._('FINDING');
  static const cloudTrail = SignalType._('CLOUD_TRAIL');
  static const s3DataEvents = SignalType._('S3_DATA_EVENTS');
  static const eksAuditLogs = SignalType._('EKS_AUDIT_LOGS');
  static const flowLogs = SignalType._('FLOW_LOGS');
  static const dnsLogs = SignalType._('DNS_LOGS');
  static const runtimeMonitoring = SignalType._('RUNTIME_MONITORING');

  final String value;

  const SignalType._(this.value);

  static const values = [
    finding,
    cloudTrail,
    s3DataEvents,
    eksAuditLogs,
    flowLogs,
    dnsLogs,
    runtimeMonitoring
  ];

  static SignalType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => SignalType._(value));

  @override
  bool operator ==(other) => other is SignalType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about network endpoints that were observed in the
/// attack sequence.
///
/// @nodoc
class NetworkEndpoint {
  /// The ID of the network endpoint.
  final String id;

  /// The Autonomous System (AS) of the network endpoint.
  final AutonomousSystem? autonomousSystem;

  /// Information about the network connection.
  final NetworkConnection? connection;

  /// The domain information for the network endpoint.
  final String? domain;

  /// The IP address associated with the network endpoint.
  final String? ip;

  /// Information about the location of the network endpoint.
  final NetworkGeoLocation? location;

  /// The port number associated with the network endpoint.
  final int? port;

  NetworkEndpoint({
    required this.id,
    this.autonomousSystem,
    this.connection,
    this.domain,
    this.ip,
    this.location,
    this.port,
  });

  factory NetworkEndpoint.fromJson(Map<String, dynamic> json) {
    return NetworkEndpoint(
      id: (json['id'] as String?) ?? '',
      autonomousSystem: json['autonomousSystem'] != null
          ? AutonomousSystem.fromJson(
              json['autonomousSystem'] as Map<String, dynamic>)
          : null,
      connection: json['connection'] != null
          ? NetworkConnection.fromJson(
              json['connection'] as Map<String, dynamic>)
          : null,
      domain: json['domain'] as String?,
      ip: json['ip'] as String?,
      location: json['location'] != null
          ? NetworkGeoLocation.fromJson(
              json['location'] as Map<String, dynamic>)
          : null,
      port: json['port'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    final autonomousSystem = this.autonomousSystem;
    final connection = this.connection;
    final domain = this.domain;
    final ip = this.ip;
    final location = this.location;
    final port = this.port;
    return {
      'id': id,
      if (autonomousSystem != null) 'autonomousSystem': autonomousSystem,
      if (connection != null) 'connection': connection,
      if (domain != null) 'domain': domain,
      if (ip != null) 'ip': ip,
      if (location != null) 'location': location,
      if (port != null) 'port': port,
    };
  }
}

/// Contains information about network endpoint location.
///
/// @nodoc
class NetworkGeoLocation {
  /// The name of the city.
  final String city;

  /// The name of the country.
  final String country;

  /// The latitude information of the endpoint location.
  final double latitude;

  /// The longitude information of the endpoint location.
  final double longitude;

  NetworkGeoLocation({
    required this.city,
    required this.country,
    required this.latitude,
    required this.longitude,
  });

  factory NetworkGeoLocation.fromJson(Map<String, dynamic> json) {
    return NetworkGeoLocation(
      city: (json['city'] as String?) ?? '',
      country: (json['country'] as String?) ?? '',
      latitude: _s.parseJsonDouble(json['lat']) ?? 0,
      longitude: _s.parseJsonDouble(json['lon']) ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    final city = this.city;
    final country = this.country;
    final latitude = this.latitude;
    final longitude = this.longitude;
    return {
      'city': city,
      'country': country,
      'lat': _s.encodeJsonDouble(latitude),
      'lon': _s.encodeJsonDouble(longitude),
    };
  }
}

/// Contains information about the Autonomous System (AS) associated with the
/// network endpoints involved in an attack sequence.
///
/// @nodoc
class AutonomousSystem {
  /// Name associated with the Autonomous System (AS).
  final String name;

  /// The unique number that identifies the Autonomous System (AS).
  final int number;

  AutonomousSystem({
    required this.name,
    required this.number,
  });

  factory AutonomousSystem.fromJson(Map<String, dynamic> json) {
    return AutonomousSystem(
      name: (json['name'] as String?) ?? '',
      number: (json['number'] as int?) ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final number = this.number;
    return {
      'name': name,
      'number': number,
    };
  }
}

/// Contains information about the network connection.
///
/// @nodoc
class NetworkConnection {
  /// The direction in which the network traffic is flowing.
  final NetworkDirection direction;

  NetworkConnection({
    required this.direction,
  });

  factory NetworkConnection.fromJson(Map<String, dynamic> json) {
    return NetworkConnection(
      direction:
          NetworkDirection.fromString((json['direction'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final direction = this.direction;
    return {
      'direction': direction.value,
    };
  }
}

/// @nodoc
class NetworkDirection {
  static const inbound = NetworkDirection._('INBOUND');
  static const outbound = NetworkDirection._('OUTBOUND');

  final String value;

  const NetworkDirection._(this.value);

  static const values = [inbound, outbound];

  static NetworkDirection fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => NetworkDirection._(value));

  @override
  bool operator ==(other) => other is NetworkDirection && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the Amazon Web Services resource that is
/// associated with the GuardDuty finding.
///
/// @nodoc
class ResourceV2 {
  /// The type of the Amazon Web Services resource.
  final FindingResourceType resourceType;

  /// The unique identifier of the resource.
  final String uid;

  /// The Amazon Web Services account ID to which the resource belongs.
  final String? accountId;

  /// The cloud partition within the Amazon Web Services Region to which the
  /// resource belongs.
  final String? cloudPartition;

  /// Contains information about the Amazon Web Services resource associated with
  /// the activity that prompted GuardDuty to generate a finding.
  final ResourceData? data;

  /// The name of the resource.
  final String? name;

  /// The Amazon Web Services Region where the resource belongs.
  final String? region;

  /// The Amazon Web Services service of the resource.
  final String? service;

  /// Contains information about the tags associated with the resource.
  final List<Tag>? tags;

  ResourceV2({
    required this.resourceType,
    required this.uid,
    this.accountId,
    this.cloudPartition,
    this.data,
    this.name,
    this.region,
    this.service,
    this.tags,
  });

  factory ResourceV2.fromJson(Map<String, dynamic> json) {
    return ResourceV2(
      resourceType: FindingResourceType.fromString(
          (json['resourceType'] as String?) ?? ''),
      uid: (json['uid'] as String?) ?? '',
      accountId: json['accountId'] as String?,
      cloudPartition: json['cloudPartition'] as String?,
      data: json['data'] != null
          ? ResourceData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
      name: json['name'] as String?,
      region: json['region'] as String?,
      service: json['service'] as String?,
      tags: (json['tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final resourceType = this.resourceType;
    final uid = this.uid;
    final accountId = this.accountId;
    final cloudPartition = this.cloudPartition;
    final data = this.data;
    final name = this.name;
    final region = this.region;
    final service = this.service;
    final tags = this.tags;
    return {
      'resourceType': resourceType.value,
      'uid': uid,
      if (accountId != null) 'accountId': accountId,
      if (cloudPartition != null) 'cloudPartition': cloudPartition,
      if (data != null) 'data': data,
      if (name != null) 'name': name,
      if (region != null) 'region': region,
      if (service != null) 'service': service,
      if (tags != null) 'tags': tags,
    };
  }
}

/// @nodoc
class FindingResourceType {
  static const ec2Instance = FindingResourceType._('EC2_INSTANCE');
  static const ec2NetworkInterface =
      FindingResourceType._('EC2_NETWORK_INTERFACE');
  static const s3Bucket = FindingResourceType._('S3_BUCKET');
  static const s3Object = FindingResourceType._('S3_OBJECT');
  static const accessKey = FindingResourceType._('ACCESS_KEY');
  static const eksCluster = FindingResourceType._('EKS_CLUSTER');
  static const kubernetesWorkload =
      FindingResourceType._('KUBERNETES_WORKLOAD');
  static const container = FindingResourceType._('CONTAINER');
  static const ecsCluster = FindingResourceType._('ECS_CLUSTER');
  static const ecsTask = FindingResourceType._('ECS_TASK');
  static const autoscalingAutoScalingGroup =
      FindingResourceType._('AUTOSCALING_AUTO_SCALING_GROUP');
  static const iamInstanceProfile =
      FindingResourceType._('IAM_INSTANCE_PROFILE');
  static const cloudformationStack =
      FindingResourceType._('CLOUDFORMATION_STACK');
  static const ec2LaunchTemplate = FindingResourceType._('EC2_LAUNCH_TEMPLATE');
  static const ec2Vpc = FindingResourceType._('EC2_VPC');
  static const ec2Image = FindingResourceType._('EC2_IMAGE');

  final String value;

  const FindingResourceType._(this.value);

  static const values = [
    ec2Instance,
    ec2NetworkInterface,
    s3Bucket,
    s3Object,
    accessKey,
    eksCluster,
    kubernetesWorkload,
    container,
    ecsCluster,
    ecsTask,
    autoscalingAutoScalingGroup,
    iamInstanceProfile,
    cloudformationStack,
    ec2LaunchTemplate,
    ec2Vpc,
    ec2Image
  ];

  static FindingResourceType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => FindingResourceType._(value));

  @override
  bool operator ==(other) =>
      other is FindingResourceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the Amazon Web Services resource that is
/// associated with the activity that prompted GuardDuty to generate a finding.
///
/// @nodoc
class ResourceData {
  /// Contains information about the IAM access key details of a user that
  /// involved in the GuardDuty finding.
  final AccessKey? accessKey;

  /// Contains detailed information about the Auto Scaling Group associated with
  /// the activity that prompted GuardDuty to generate a finding.
  final AutoscalingAutoScalingGroup? autoscalingAutoScalingGroup;

  /// Contains detailed information about the CloudFormation stack associated with
  /// the activity that prompted GuardDuty to generate a finding.
  final CloudformationStack? cloudformationStack;

  /// Contains detailed information about the container associated with the
  /// activity that prompted GuardDuty to generate a finding.
  final ContainerFindingResource? container;

  /// Contains detailed information about the EC2 Image associated with the
  /// activity that prompted GuardDuty to generate a finding.
  final Ec2Image? ec2Image;

  /// Contains information about the Amazon EC2 instance.
  final Ec2Instance? ec2Instance;

  /// Contains detailed information about the EC2 launch template associated with
  /// the activity that prompted GuardDuty to generate a finding.
  final Ec2LaunchTemplate? ec2LaunchTemplate;

  /// Contains information about the elastic network interface of the Amazon EC2
  /// instance.
  final Ec2NetworkInterface? ec2NetworkInterface;

  /// Contains detailed information about the EC2 VPC associated with the activity
  /// that prompted GuardDuty to generate a finding.
  final Ec2Vpc? ec2Vpc;

  /// Contains detailed information about the Amazon ECS cluster associated with
  /// the activity that prompted GuardDuty to generate a finding.
  final EcsCluster? ecsCluster;

  /// Contains detailed information about the Amazon ECS task associated with the
  /// activity that prompted GuardDuty to generate a finding.
  final EcsTask? ecsTask;

  /// Contains detailed information about the Amazon EKS cluster associated with
  /// the activity that prompted GuardDuty to generate a finding.
  final EksCluster? eksCluster;

  /// Contains detailed information about the IAM instance profile associated with
  /// the activity that prompted GuardDuty to generate a finding.
  final IamInstanceProfileV2? iamInstanceProfile;

  /// Contains detailed information about the Kubernetes workload associated with
  /// the activity that prompted GuardDuty to generate a finding.
  final KubernetesWorkload? kubernetesWorkload;

  /// Contains information about the Amazon S3 bucket.
  final S3Bucket? s3Bucket;

  /// Contains information about the Amazon S3 object.
  final S3Object? s3Object;

  ResourceData({
    this.accessKey,
    this.autoscalingAutoScalingGroup,
    this.cloudformationStack,
    this.container,
    this.ec2Image,
    this.ec2Instance,
    this.ec2LaunchTemplate,
    this.ec2NetworkInterface,
    this.ec2Vpc,
    this.ecsCluster,
    this.ecsTask,
    this.eksCluster,
    this.iamInstanceProfile,
    this.kubernetesWorkload,
    this.s3Bucket,
    this.s3Object,
  });

  factory ResourceData.fromJson(Map<String, dynamic> json) {
    return ResourceData(
      accessKey: json['accessKey'] != null
          ? AccessKey.fromJson(json['accessKey'] as Map<String, dynamic>)
          : null,
      autoscalingAutoScalingGroup: json['autoscalingAutoScalingGroup'] != null
          ? AutoscalingAutoScalingGroup.fromJson(
              json['autoscalingAutoScalingGroup'] as Map<String, dynamic>)
          : null,
      cloudformationStack: json['cloudformationStack'] != null
          ? CloudformationStack.fromJson(
              json['cloudformationStack'] as Map<String, dynamic>)
          : null,
      container: json['container'] != null
          ? ContainerFindingResource.fromJson(
              json['container'] as Map<String, dynamic>)
          : null,
      ec2Image: json['ec2Image'] != null
          ? Ec2Image.fromJson(json['ec2Image'] as Map<String, dynamic>)
          : null,
      ec2Instance: json['ec2Instance'] != null
          ? Ec2Instance.fromJson(json['ec2Instance'] as Map<String, dynamic>)
          : null,
      ec2LaunchTemplate: json['ec2LaunchTemplate'] != null
          ? Ec2LaunchTemplate.fromJson(
              json['ec2LaunchTemplate'] as Map<String, dynamic>)
          : null,
      ec2NetworkInterface: json['ec2NetworkInterface'] != null
          ? Ec2NetworkInterface.fromJson(
              json['ec2NetworkInterface'] as Map<String, dynamic>)
          : null,
      ec2Vpc: json['ec2Vpc'] != null
          ? Ec2Vpc.fromJson(json['ec2Vpc'] as Map<String, dynamic>)
          : null,
      ecsCluster: json['ecsCluster'] != null
          ? EcsCluster.fromJson(json['ecsCluster'] as Map<String, dynamic>)
          : null,
      ecsTask: json['ecsTask'] != null
          ? EcsTask.fromJson(json['ecsTask'] as Map<String, dynamic>)
          : null,
      eksCluster: json['eksCluster'] != null
          ? EksCluster.fromJson(json['eksCluster'] as Map<String, dynamic>)
          : null,
      iamInstanceProfile: json['iamInstanceProfile'] != null
          ? IamInstanceProfileV2.fromJson(
              json['iamInstanceProfile'] as Map<String, dynamic>)
          : null,
      kubernetesWorkload: json['kubernetesWorkload'] != null
          ? KubernetesWorkload.fromJson(
              json['kubernetesWorkload'] as Map<String, dynamic>)
          : null,
      s3Bucket: json['s3Bucket'] != null
          ? S3Bucket.fromJson(json['s3Bucket'] as Map<String, dynamic>)
          : null,
      s3Object: json['s3Object'] != null
          ? S3Object.fromJson(json['s3Object'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final accessKey = this.accessKey;
    final autoscalingAutoScalingGroup = this.autoscalingAutoScalingGroup;
    final cloudformationStack = this.cloudformationStack;
    final container = this.container;
    final ec2Image = this.ec2Image;
    final ec2Instance = this.ec2Instance;
    final ec2LaunchTemplate = this.ec2LaunchTemplate;
    final ec2NetworkInterface = this.ec2NetworkInterface;
    final ec2Vpc = this.ec2Vpc;
    final ecsCluster = this.ecsCluster;
    final ecsTask = this.ecsTask;
    final eksCluster = this.eksCluster;
    final iamInstanceProfile = this.iamInstanceProfile;
    final kubernetesWorkload = this.kubernetesWorkload;
    final s3Bucket = this.s3Bucket;
    final s3Object = this.s3Object;
    return {
      if (accessKey != null) 'accessKey': accessKey,
      if (autoscalingAutoScalingGroup != null)
        'autoscalingAutoScalingGroup': autoscalingAutoScalingGroup,
      if (cloudformationStack != null)
        'cloudformationStack': cloudformationStack,
      if (container != null) 'container': container,
      if (ec2Image != null) 'ec2Image': ec2Image,
      if (ec2Instance != null) 'ec2Instance': ec2Instance,
      if (ec2LaunchTemplate != null) 'ec2LaunchTemplate': ec2LaunchTemplate,
      if (ec2NetworkInterface != null)
        'ec2NetworkInterface': ec2NetworkInterface,
      if (ec2Vpc != null) 'ec2Vpc': ec2Vpc,
      if (ecsCluster != null) 'ecsCluster': ecsCluster,
      if (ecsTask != null) 'ecsTask': ecsTask,
      if (eksCluster != null) 'eksCluster': eksCluster,
      if (iamInstanceProfile != null) 'iamInstanceProfile': iamInstanceProfile,
      if (kubernetesWorkload != null) 'kubernetesWorkload': kubernetesWorkload,
      if (s3Bucket != null) 's3Bucket': s3Bucket,
      if (s3Object != null) 's3Object': s3Object,
    };
  }
}

/// Contains information about the Amazon S3 bucket policies and encryption.
///
/// @nodoc
class S3Bucket {
  /// Contains information about the public access policies that apply to the
  /// Amazon S3 bucket at the account level.
  final PublicAccessConfiguration? accountPublicAccess;

  /// Contains information about public access policies that apply to the Amazon
  /// S3 bucket.
  final PublicAccessConfiguration? bucketPublicAccess;

  /// The timestamp at which the Amazon S3 bucket was created.
  final DateTime? createdAt;

  /// Describes the effective permissions on this S3 bucket, after factoring all
  /// the attached policies.
  final String? effectivePermission;

  /// The Amazon Resource Name (ARN) of the encryption key that is used to encrypt
  /// the Amazon S3 bucket and its objects.
  final String? encryptionKeyArn;

  /// The type of encryption used for the Amazon S3 buckets and its objects. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/AmazonS3/latest/userguide/serv-side-encryption.html">Protecting
  /// data with server-side encryption</a> in the <i>Amazon S3 User Guide</i>.
  final String? encryptionType;

  /// The owner ID of the associated S3Amazon S3bucket.
  final String? ownerId;

  /// Indicates whether or not the public read access is allowed for an Amazon S3
  /// bucket.
  final PublicAccessStatus? publicReadAccess;

  /// Indicates whether or not the public write access is allowed for an Amazon S3
  /// bucket.
  final PublicAccessStatus? publicWriteAccess;

  /// Represents a list of Amazon S3 object identifiers.
  final List<String>? s3ObjectUids;

  S3Bucket({
    this.accountPublicAccess,
    this.bucketPublicAccess,
    this.createdAt,
    this.effectivePermission,
    this.encryptionKeyArn,
    this.encryptionType,
    this.ownerId,
    this.publicReadAccess,
    this.publicWriteAccess,
    this.s3ObjectUids,
  });

  factory S3Bucket.fromJson(Map<String, dynamic> json) {
    return S3Bucket(
      accountPublicAccess: json['accountPublicAccess'] != null
          ? PublicAccessConfiguration.fromJson(
              json['accountPublicAccess'] as Map<String, dynamic>)
          : null,
      bucketPublicAccess: json['bucketPublicAccess'] != null
          ? PublicAccessConfiguration.fromJson(
              json['bucketPublicAccess'] as Map<String, dynamic>)
          : null,
      createdAt: timeStampFromJson(json['createdAt']),
      effectivePermission: json['effectivePermission'] as String?,
      encryptionKeyArn: json['encryptionKeyArn'] as String?,
      encryptionType: json['encryptionType'] as String?,
      ownerId: json['ownerId'] as String?,
      publicReadAccess: (json['publicReadAccess'] as String?)
          ?.let(PublicAccessStatus.fromString),
      publicWriteAccess: (json['publicWriteAccess'] as String?)
          ?.let(PublicAccessStatus.fromString),
      s3ObjectUids: (json['s3ObjectUids'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final accountPublicAccess = this.accountPublicAccess;
    final bucketPublicAccess = this.bucketPublicAccess;
    final createdAt = this.createdAt;
    final effectivePermission = this.effectivePermission;
    final encryptionKeyArn = this.encryptionKeyArn;
    final encryptionType = this.encryptionType;
    final ownerId = this.ownerId;
    final publicReadAccess = this.publicReadAccess;
    final publicWriteAccess = this.publicWriteAccess;
    final s3ObjectUids = this.s3ObjectUids;
    return {
      if (accountPublicAccess != null)
        'accountPublicAccess': accountPublicAccess,
      if (bucketPublicAccess != null) 'bucketPublicAccess': bucketPublicAccess,
      if (createdAt != null) 'createdAt': unixTimestampToJson(createdAt),
      if (effectivePermission != null)
        'effectivePermission': effectivePermission,
      if (encryptionKeyArn != null) 'encryptionKeyArn': encryptionKeyArn,
      if (encryptionType != null) 'encryptionType': encryptionType,
      if (ownerId != null) 'ownerId': ownerId,
      if (publicReadAccess != null) 'publicReadAccess': publicReadAccess.value,
      if (publicWriteAccess != null)
        'publicWriteAccess': publicWriteAccess.value,
      if (s3ObjectUids != null) 's3ObjectUids': s3ObjectUids,
    };
  }
}

/// Details about the potentially impacted Amazon EC2 instance resource.
///
/// @nodoc
class Ec2Instance {
  /// The availability zone of the Amazon EC2 instance. For more information, see
  /// <a
  /// href="https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-regions-availability-zones.html#concepts-availability-zones">Availability
  /// zones</a> in the <i>Amazon EC2 User Guide</i>.
  final String? availabilityZone;

  /// The ID of the network interface.
  final List<String>? ec2NetworkInterfaceUids;
  final IamInstanceProfile? iamInstanceProfile;

  /// The image description of the Amazon EC2 instance.
  final String? imageDescription;

  /// The state of the Amazon EC2 instance. For more information, see <a
  /// href="https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-lifecycle.html">Amazon
  /// EC2 instance state changes</a> in the <i>Amazon EC2 User Guide</i>.
  final String? instanceState;

  /// Type of the Amazon EC2 instance.
  final String? instanceType;

  /// The Amazon Resource Name (ARN) of the Amazon Web Services Outpost. This
  /// shows applicable Amazon Web Services Outposts instances.
  final String? outpostArn;

  /// The platform of the Amazon EC2 instance.
  final String? platform;

  /// The product code of the Amazon EC2 instance.
  final List<ProductCode>? productCodes;

  Ec2Instance({
    this.availabilityZone,
    this.ec2NetworkInterfaceUids,
    this.iamInstanceProfile,
    this.imageDescription,
    this.instanceState,
    this.instanceType,
    this.outpostArn,
    this.platform,
    this.productCodes,
  });

  factory Ec2Instance.fromJson(Map<String, dynamic> json) {
    return Ec2Instance(
      availabilityZone: json['availabilityZone'] as String?,
      ec2NetworkInterfaceUids: (json['ec2NetworkInterfaceUids'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      iamInstanceProfile: json['IamInstanceProfile'] != null
          ? IamInstanceProfile.fromJson(
              json['IamInstanceProfile'] as Map<String, dynamic>)
          : null,
      imageDescription: json['imageDescription'] as String?,
      instanceState: json['instanceState'] as String?,
      instanceType: json['instanceType'] as String?,
      outpostArn: json['outpostArn'] as String?,
      platform: json['platform'] as String?,
      productCodes: (json['productCodes'] as List?)
          ?.nonNulls
          .map((e) => ProductCode.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final availabilityZone = this.availabilityZone;
    final ec2NetworkInterfaceUids = this.ec2NetworkInterfaceUids;
    final iamInstanceProfile = this.iamInstanceProfile;
    final imageDescription = this.imageDescription;
    final instanceState = this.instanceState;
    final instanceType = this.instanceType;
    final outpostArn = this.outpostArn;
    final platform = this.platform;
    final productCodes = this.productCodes;
    return {
      if (availabilityZone != null) 'availabilityZone': availabilityZone,
      if (ec2NetworkInterfaceUids != null)
        'ec2NetworkInterfaceUids': ec2NetworkInterfaceUids,
      if (iamInstanceProfile != null) 'IamInstanceProfile': iamInstanceProfile,
      if (imageDescription != null) 'imageDescription': imageDescription,
      if (instanceState != null) 'instanceState': instanceState,
      if (instanceType != null) 'instanceType': instanceType,
      if (outpostArn != null) 'outpostArn': outpostArn,
      if (platform != null) 'platform': platform,
      if (productCodes != null) 'productCodes': productCodes,
    };
  }
}

/// Contains information about the access keys.
///
/// @nodoc
class AccessKey {
  /// Principal ID of the user.
  final String? principalId;

  /// Name of the user.
  final String? userName;

  /// Type of the user.
  final String? userType;

  AccessKey({
    this.principalId,
    this.userName,
    this.userType,
  });

  factory AccessKey.fromJson(Map<String, dynamic> json) {
    return AccessKey(
      principalId: json['principalId'] as String?,
      userName: json['userName'] as String?,
      userType: json['userType'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final principalId = this.principalId;
    final userName = this.userName;
    final userType = this.userType;
    return {
      if (principalId != null) 'principalId': principalId,
      if (userName != null) 'userName': userName,
      if (userType != null) 'userType': userType,
    };
  }
}

/// Contains information about the elastic network interface of the Amazon EC2
/// instance.
///
/// @nodoc
class Ec2NetworkInterface {
  /// A list of IPv6 addresses for the Amazon EC2 instance.
  final List<String>? ipv6Addresses;

  /// Other private IP address information of the Amazon EC2 instance.
  final List<PrivateIpAddressDetails>? privateIpAddresses;

  /// The public IP address of the Amazon EC2 instance.
  final String? publicIp;

  /// The security groups associated with the Amazon EC2 instance.
  final List<SecurityGroup>? securityGroups;

  /// The subnet ID of the Amazon EC2 instance.
  final String? subNetId;

  /// The VPC ID of the Amazon EC2 instance.
  final String? vpcId;

  Ec2NetworkInterface({
    this.ipv6Addresses,
    this.privateIpAddresses,
    this.publicIp,
    this.securityGroups,
    this.subNetId,
    this.vpcId,
  });

  factory Ec2NetworkInterface.fromJson(Map<String, dynamic> json) {
    return Ec2NetworkInterface(
      ipv6Addresses: (json['ipv6Addresses'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      privateIpAddresses: (json['privateIpAddresses'] as List?)
          ?.nonNulls
          .map((e) =>
              PrivateIpAddressDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      publicIp: json['publicIp'] as String?,
      securityGroups: (json['securityGroups'] as List?)
          ?.nonNulls
          .map((e) => SecurityGroup.fromJson(e as Map<String, dynamic>))
          .toList(),
      subNetId: json['subNetId'] as String?,
      vpcId: json['vpcId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final ipv6Addresses = this.ipv6Addresses;
    final privateIpAddresses = this.privateIpAddresses;
    final publicIp = this.publicIp;
    final securityGroups = this.securityGroups;
    final subNetId = this.subNetId;
    final vpcId = this.vpcId;
    return {
      if (ipv6Addresses != null) 'ipv6Addresses': ipv6Addresses,
      if (privateIpAddresses != null) 'privateIpAddresses': privateIpAddresses,
      if (publicIp != null) 'publicIp': publicIp,
      if (securityGroups != null) 'securityGroups': securityGroups,
      if (subNetId != null) 'subNetId': subNetId,
      if (vpcId != null) 'vpcId': vpcId,
    };
  }
}

/// Contains information about the Amazon S3 object.
///
/// @nodoc
class S3Object {
  /// The entity tag is a hash of the Amazon S3 object. The ETag reflects changes
  /// only to the contents of an object, and not its metadata.
  final String? eTag;

  /// The key of the Amazon S3 object.
  final String? key;

  /// The version Id of the Amazon S3 object.
  final String? versionId;

  S3Object({
    this.eTag,
    this.key,
    this.versionId,
  });

  factory S3Object.fromJson(Map<String, dynamic> json) {
    return S3Object(
      eTag: json['eTag'] as String?,
      key: json['key'] as String?,
      versionId: json['versionId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final eTag = this.eTag;
    final key = this.key;
    final versionId = this.versionId;
    return {
      if (eTag != null) 'eTag': eTag,
      if (key != null) 'key': key,
      if (versionId != null) 'versionId': versionId,
    };
  }
}

/// Contains information about the Amazon EKS cluster involved in a GuardDuty
/// finding, including cluster identification, status, and network
/// configuration.
///
/// @nodoc
class EksCluster {
  /// The Amazon Resource Name (ARN) that uniquely identifies the Amazon EKS
  /// cluster involved in the finding.
  final String? arn;

  /// The timestamp indicating when the Amazon EKS cluster was created, in UTC
  /// format.
  final DateTime? createdAt;

  /// A list of unique identifiers for the Amazon EC2 instances that serve as
  /// worker nodes in the Amazon EKS cluster.
  final List<String>? ec2InstanceUids;

  /// The current status of the Amazon EKS cluster.
  final ClusterStatus? status;

  /// The ID of the Amazon Virtual Private Cloud (Amazon VPC) associated with the
  /// Amazon EKS cluster.
  final String? vpcId;

  EksCluster({
    this.arn,
    this.createdAt,
    this.ec2InstanceUids,
    this.status,
    this.vpcId,
  });

  factory EksCluster.fromJson(Map<String, dynamic> json) {
    return EksCluster(
      arn: json['arn'] as String?,
      createdAt: timeStampFromJson(json['createdAt']),
      ec2InstanceUids: (json['ec2InstanceUids'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      status: (json['status'] as String?)?.let(ClusterStatus.fromString),
      vpcId: json['vpcId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final createdAt = this.createdAt;
    final ec2InstanceUids = this.ec2InstanceUids;
    final status = this.status;
    final vpcId = this.vpcId;
    return {
      if (arn != null) 'arn': arn,
      if (createdAt != null) 'createdAt': unixTimestampToJson(createdAt),
      if (ec2InstanceUids != null) 'ec2InstanceUids': ec2InstanceUids,
      if (status != null) 'status': status.value,
      if (vpcId != null) 'vpcId': vpcId,
    };
  }
}

/// Contains information about Kubernetes workloads involved in a GuardDuty
/// finding, including pods, deployments, and other Kubernetes resources.
///
/// @nodoc
class KubernetesWorkload {
  /// A list of unique identifiers for the containers that are part of the
  /// Kubernetes workload.
  final List<String>? containerUids;

  /// The types of Kubernetes resources involved in the workload.
  final KubernetesResourcesTypes? kubernetesResourcesTypes;

  /// The Kubernetes namespace in which the workload is running, providing logical
  /// isolation within the cluster.
  final String? namespace;

  KubernetesWorkload({
    this.containerUids,
    this.kubernetesResourcesTypes,
    this.namespace,
  });

  factory KubernetesWorkload.fromJson(Map<String, dynamic> json) {
    return KubernetesWorkload(
      containerUids: (json['containerUids'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      kubernetesResourcesTypes:
          (json['type'] as String?)?.let(KubernetesResourcesTypes.fromString),
      namespace: json['namespace'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final containerUids = this.containerUids;
    final kubernetesResourcesTypes = this.kubernetesResourcesTypes;
    final namespace = this.namespace;
    return {
      if (containerUids != null) 'containerUids': containerUids,
      if (kubernetesResourcesTypes != null)
        'type': kubernetesResourcesTypes.value,
      if (namespace != null) 'namespace': namespace,
    };
  }
}

/// Contains information about container resources involved in a GuardDuty
/// finding. This structure provides details about containers that were
/// identified as part of suspicious or malicious activity.
///
/// @nodoc
class ContainerFindingResource {
  /// The container image information, including the image name and tag used to
  /// run the container that was involved in the finding.
  final String image;

  /// The unique ID associated with the container image.
  final String? imageUid;

  ContainerFindingResource({
    required this.image,
    this.imageUid,
  });

  factory ContainerFindingResource.fromJson(Map<String, dynamic> json) {
    return ContainerFindingResource(
      image: (json['image'] as String?) ?? '',
      imageUid: json['imageUid'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final image = this.image;
    final imageUid = this.imageUid;
    return {
      'image': image,
      if (imageUid != null) 'imageUid': imageUid,
    };
  }
}

/// Contains information about the Amazon ECS cluster involved in a GuardDuty
/// finding, including cluster identification and status.
///
/// @nodoc
class EcsCluster {
  /// A list of unique identifiers for the Amazon EC2 instances that serve as
  /// container instances in the Amazon ECS cluster.
  final List<String>? ec2InstanceUids;

  /// The current status of the Amazon ECS cluster.
  final EcsClusterStatus? status;

  EcsCluster({
    this.ec2InstanceUids,
    this.status,
  });

  factory EcsCluster.fromJson(Map<String, dynamic> json) {
    return EcsCluster(
      ec2InstanceUids: (json['ec2InstanceUids'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      status: (json['status'] as String?)?.let(EcsClusterStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final ec2InstanceUids = this.ec2InstanceUids;
    final status = this.status;
    return {
      if (ec2InstanceUids != null) 'ec2InstanceUids': ec2InstanceUids,
      if (status != null) 'status': status.value,
    };
  }
}

/// Contains information about Amazon ECS task involved in a GuardDuty finding,
/// including task definition and container identifiers.
///
/// @nodoc
class EcsTask {
  /// A list of unique identifiers for the containers associated with the Amazon
  /// ECS task.
  final List<String>? containerUids;

  /// The timestamp indicating when the Amazon ECS task was created, in UTC
  /// format.
  final DateTime? createdAt;

  /// The infrastructure type on which the Amazon ECS task runs.
  final EcsLaunchType? launchType;

  /// The ARN of task definition which describes the container and volume
  /// definitions of the Amazon ECS task.
  final String? taskDefinitionArn;

  EcsTask({
    this.containerUids,
    this.createdAt,
    this.launchType,
    this.taskDefinitionArn,
  });

  factory EcsTask.fromJson(Map<String, dynamic> json) {
    return EcsTask(
      containerUids: (json['containerUids'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      createdAt: timeStampFromJson(json['createdAt']),
      launchType:
          (json['launchType'] as String?)?.let(EcsLaunchType.fromString),
      taskDefinitionArn: json['taskDefinitionArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final containerUids = this.containerUids;
    final createdAt = this.createdAt;
    final launchType = this.launchType;
    final taskDefinitionArn = this.taskDefinitionArn;
    return {
      if (containerUids != null) 'containerUids': containerUids,
      if (createdAt != null) 'createdAt': unixTimestampToJson(createdAt),
      if (launchType != null) 'launchType': launchType.value,
      if (taskDefinitionArn != null) 'taskDefinitionArn': taskDefinitionArn,
    };
  }
}

/// Contains information about the IAM instance profile involved in a GuardDuty
/// finding, including unique identifiers of the Amazon EC2 instances.
///
/// @nodoc
class IamInstanceProfileV2 {
  /// A list of unique identifiers for the compromised Amazon EC2 instances that
  /// share the same IAM instance profile.
  final List<String>? ec2InstanceUids;

  IamInstanceProfileV2({
    this.ec2InstanceUids,
  });

  factory IamInstanceProfileV2.fromJson(Map<String, dynamic> json) {
    return IamInstanceProfileV2(
      ec2InstanceUids: (json['ec2InstanceUids'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final ec2InstanceUids = this.ec2InstanceUids;
    return {
      if (ec2InstanceUids != null) 'ec2InstanceUids': ec2InstanceUids,
    };
  }
}

/// Contains information about the Auto Scaling Group involved in a GuardDuty
/// finding, including unique identifiers of the Amazon EC2 instances.
///
/// @nodoc
class AutoscalingAutoScalingGroup {
  /// A list of unique identifiers for the compromised Amazon EC2 instances that
  /// are part of the same Auto Scaling Group.
  final List<String>? ec2InstanceUids;

  AutoscalingAutoScalingGroup({
    this.ec2InstanceUids,
  });

  factory AutoscalingAutoScalingGroup.fromJson(Map<String, dynamic> json) {
    return AutoscalingAutoScalingGroup(
      ec2InstanceUids: (json['ec2InstanceUids'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final ec2InstanceUids = this.ec2InstanceUids;
    return {
      if (ec2InstanceUids != null) 'ec2InstanceUids': ec2InstanceUids,
    };
  }
}

/// Contains information about the Amazon EC2 launch template involved in a
/// GuardDuty finding, including unique identifiers of the Amazon EC2 instances.
///
/// @nodoc
class Ec2LaunchTemplate {
  /// A list of unique identifiers for the compromised Amazon EC2 instances that
  /// share the same Amazon EC2 launch template.
  final List<String>? ec2InstanceUids;

  /// Version of the EC2 launch template.
  final String? version;

  Ec2LaunchTemplate({
    this.ec2InstanceUids,
    this.version,
  });

  factory Ec2LaunchTemplate.fromJson(Map<String, dynamic> json) {
    return Ec2LaunchTemplate(
      ec2InstanceUids: (json['ec2InstanceUids'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      version: json['version'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final ec2InstanceUids = this.ec2InstanceUids;
    final version = this.version;
    return {
      if (ec2InstanceUids != null) 'ec2InstanceUids': ec2InstanceUids,
      if (version != null) 'version': version,
    };
  }
}

/// Contains information about the Amazon EC2 VPC involved in a GuardDuty
/// finding, including unique identifiers of the Amazon EC2 instances.
///
/// @nodoc
class Ec2Vpc {
  /// A list of unique identifiers for the compromised Amazon EC2 instances that
  /// were launched within the same Virtual Private Cloud (VPC).
  final List<String>? ec2InstanceUids;

  Ec2Vpc({
    this.ec2InstanceUids,
  });

  factory Ec2Vpc.fromJson(Map<String, dynamic> json) {
    return Ec2Vpc(
      ec2InstanceUids: (json['ec2InstanceUids'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final ec2InstanceUids = this.ec2InstanceUids;
    return {
      if (ec2InstanceUids != null) 'ec2InstanceUids': ec2InstanceUids,
    };
  }
}

/// Contains information about the Amazon EC2 Image involved in a GuardDuty
/// finding, including unique identifiers of the Amazon EC2 instances.
///
/// @nodoc
class Ec2Image {
  /// A list of unique identifiers for the compromised Amazon EC2 instances that
  /// were launched with the same Amazon Machine Image (AMI).
  final List<String>? ec2InstanceUids;

  Ec2Image({
    this.ec2InstanceUids,
  });

  factory Ec2Image.fromJson(Map<String, dynamic> json) {
    return Ec2Image(
      ec2InstanceUids: (json['ec2InstanceUids'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final ec2InstanceUids = this.ec2InstanceUids;
    return {
      if (ec2InstanceUids != null) 'ec2InstanceUids': ec2InstanceUids,
    };
  }
}

/// Contains information about the CloudFormation stack involved in a GuardDuty
/// finding, including unique identifiers of the Amazon EC2 instances.
///
/// @nodoc
class CloudformationStack {
  /// A list of unique identifiers for the compromised Amazon EC2 instances that
  /// were created as part of the same CloudFormation stack.
  final List<String>? ec2InstanceUids;

  CloudformationStack({
    this.ec2InstanceUids,
  });

  factory CloudformationStack.fromJson(Map<String, dynamic> json) {
    return CloudformationStack(
      ec2InstanceUids: (json['ec2InstanceUids'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final ec2InstanceUids = this.ec2InstanceUids;
    return {
      if (ec2InstanceUids != null) 'ec2InstanceUids': ec2InstanceUids,
    };
  }
}

/// @nodoc
class EcsLaunchType {
  static const fargate = EcsLaunchType._('FARGATE');
  static const ec2 = EcsLaunchType._('EC2');

  final String value;

  const EcsLaunchType._(this.value);

  static const values = [fargate, ec2];

  static EcsLaunchType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => EcsLaunchType._(value));

  @override
  bool operator ==(other) => other is EcsLaunchType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class EcsClusterStatus {
  static const active = EcsClusterStatus._('ACTIVE');
  static const provisioning = EcsClusterStatus._('PROVISIONING');
  static const deprovisioning = EcsClusterStatus._('DEPROVISIONING');
  static const failed = EcsClusterStatus._('FAILED');
  static const inactive = EcsClusterStatus._('INACTIVE');

  final String value;

  const EcsClusterStatus._(this.value);

  static const values = [
    active,
    provisioning,
    deprovisioning,
    failed,
    inactive
  ];

  static EcsClusterStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => EcsClusterStatus._(value));

  @override
  bool operator ==(other) => other is EcsClusterStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class KubernetesResourcesTypes {
  static const pods = KubernetesResourcesTypes._('PODS');
  static const jobs = KubernetesResourcesTypes._('JOBS');
  static const cronjobs = KubernetesResourcesTypes._('CRONJOBS');
  static const deployments = KubernetesResourcesTypes._('DEPLOYMENTS');
  static const daemonsets = KubernetesResourcesTypes._('DAEMONSETS');
  static const statefulsets = KubernetesResourcesTypes._('STATEFULSETS');
  static const replicasets = KubernetesResourcesTypes._('REPLICASETS');
  static const replicationcontrollers =
      KubernetesResourcesTypes._('REPLICATIONCONTROLLERS');

  final String value;

  const KubernetesResourcesTypes._(this.value);

  static const values = [
    pods,
    jobs,
    cronjobs,
    deployments,
    daemonsets,
    statefulsets,
    replicasets,
    replicationcontrollers
  ];

  static KubernetesResourcesTypes fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => KubernetesResourcesTypes._(value));

  @override
  bool operator ==(other) =>
      other is KubernetesResourcesTypes && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ClusterStatus {
  static const creating = ClusterStatus._('CREATING');
  static const active = ClusterStatus._('ACTIVE');
  static const deleting = ClusterStatus._('DELETING');
  static const failed = ClusterStatus._('FAILED');
  static const updating = ClusterStatus._('UPDATING');
  static const pending = ClusterStatus._('PENDING');

  final String value;

  const ClusterStatus._(this.value);

  static const values = [creating, active, deleting, failed, updating, pending];

  static ClusterStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ClusterStatus._(value));

  @override
  bool operator ==(other) => other is ClusterStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the security groups associated with the EC2
/// instance.
///
/// @nodoc
class SecurityGroup {
  /// The security group ID of the EC2 instance.
  final String? groupId;

  /// The security group name of the EC2 instance.
  final String? groupName;

  SecurityGroup({
    this.groupId,
    this.groupName,
  });

  factory SecurityGroup.fromJson(Map<String, dynamic> json) {
    return SecurityGroup(
      groupId: json['groupId'] as String?,
      groupName: json['groupName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final groupId = this.groupId;
    final groupName = this.groupName;
    return {
      if (groupId != null) 'groupId': groupId,
      if (groupName != null) 'groupName': groupName,
    };
  }
}

/// Contains other private IP address information of the EC2 instance.
///
/// @nodoc
class PrivateIpAddressDetails {
  /// The private DNS name of the EC2 instance.
  final String? privateDnsName;

  /// The private IP address of the EC2 instance.
  final String? privateIpAddress;

  PrivateIpAddressDetails({
    this.privateDnsName,
    this.privateIpAddress,
  });

  factory PrivateIpAddressDetails.fromJson(Map<String, dynamic> json) {
    return PrivateIpAddressDetails(
      privateDnsName: json['privateDnsName'] as String?,
      privateIpAddress: json['privateIpAddress'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final privateDnsName = this.privateDnsName;
    final privateIpAddress = this.privateIpAddress;
    return {
      if (privateDnsName != null) 'privateDnsName': privateDnsName,
      if (privateIpAddress != null) 'privateIpAddress': privateIpAddress,
    };
  }
}

/// Contains information about the EC2 instance profile.
///
/// @nodoc
class IamInstanceProfile {
  /// The profile ARN of the EC2 instance.
  final String? arn;

  /// The profile ID of the EC2 instance.
  final String? id;

  IamInstanceProfile({
    this.arn,
    this.id,
  });

  factory IamInstanceProfile.fromJson(Map<String, dynamic> json) {
    return IamInstanceProfile(
      arn: json['arn'] as String?,
      id: json['id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final id = this.id;
    return {
      if (arn != null) 'arn': arn,
      if (id != null) 'id': id,
    };
  }
}

/// Contains information about the product code for the EC2 instance.
///
/// @nodoc
class ProductCode {
  /// The product code information.
  final String? code;

  /// The product code type.
  final String? productType;

  ProductCode({
    this.code,
    this.productType,
  });

  factory ProductCode.fromJson(Map<String, dynamic> json) {
    return ProductCode(
      code: json['productCodeId'] as String?,
      productType: json['productCodeType'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final code = this.code;
    final productType = this.productType;
    return {
      if (code != null) 'productCodeId': code,
      if (productType != null) 'productCodeType': productType,
    };
  }
}

/// @nodoc
class PublicAccessStatus {
  static const blocked = PublicAccessStatus._('BLOCKED');
  static const allowed = PublicAccessStatus._('ALLOWED');

  final String value;

  const PublicAccessStatus._(this.value);

  static const values = [blocked, allowed];

  static PublicAccessStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PublicAccessStatus._(value));

  @override
  bool operator ==(other) =>
      other is PublicAccessStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes public access policies that apply to the Amazon S3 bucket.
///
/// For information about each of the following settings, see <a
/// href="https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-control-block-public-access.html">Blocking
/// public access to your Amazon S3 storage</a> in the <i>Amazon S3 User
/// Guide</i>.
///
/// @nodoc
class PublicAccessConfiguration {
  /// Indicates whether or not there is a setting that allows public access to the
  /// Amazon S3 buckets through access control lists (ACLs).
  final PublicAccessStatus? publicAclAccess;

  /// Indicates whether or not there is a setting that ignores all public access
  /// control lists (ACLs) on the Amazon S3 bucket and the objects that it
  /// contains.
  final PublicAclIgnoreBehavior? publicAclIgnoreBehavior;

  /// Indicates whether or not there is a setting that restricts access to the
  /// bucket with specified policies.
  final PublicBucketRestrictBehavior? publicBucketRestrictBehavior;

  /// Indicates whether or not there is a setting that allows public access to the
  /// Amazon S3 bucket policy.
  final PublicAccessStatus? publicPolicyAccess;

  PublicAccessConfiguration({
    this.publicAclAccess,
    this.publicAclIgnoreBehavior,
    this.publicBucketRestrictBehavior,
    this.publicPolicyAccess,
  });

  factory PublicAccessConfiguration.fromJson(Map<String, dynamic> json) {
    return PublicAccessConfiguration(
      publicAclAccess: (json['publicAclAccess'] as String?)
          ?.let(PublicAccessStatus.fromString),
      publicAclIgnoreBehavior: (json['publicAclIgnoreBehavior'] as String?)
          ?.let(PublicAclIgnoreBehavior.fromString),
      publicBucketRestrictBehavior:
          (json['publicBucketRestrictBehavior'] as String?)
              ?.let(PublicBucketRestrictBehavior.fromString),
      publicPolicyAccess: (json['publicPolicyAccess'] as String?)
          ?.let(PublicAccessStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final publicAclAccess = this.publicAclAccess;
    final publicAclIgnoreBehavior = this.publicAclIgnoreBehavior;
    final publicBucketRestrictBehavior = this.publicBucketRestrictBehavior;
    final publicPolicyAccess = this.publicPolicyAccess;
    return {
      if (publicAclAccess != null) 'publicAclAccess': publicAclAccess.value,
      if (publicAclIgnoreBehavior != null)
        'publicAclIgnoreBehavior': publicAclIgnoreBehavior.value,
      if (publicBucketRestrictBehavior != null)
        'publicBucketRestrictBehavior': publicBucketRestrictBehavior.value,
      if (publicPolicyAccess != null)
        'publicPolicyAccess': publicPolicyAccess.value,
    };
  }
}

/// @nodoc
class PublicAclIgnoreBehavior {
  static const ignored = PublicAclIgnoreBehavior._('IGNORED');
  static const notIgnored = PublicAclIgnoreBehavior._('NOT_IGNORED');

  final String value;

  const PublicAclIgnoreBehavior._(this.value);

  static const values = [ignored, notIgnored];

  static PublicAclIgnoreBehavior fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PublicAclIgnoreBehavior._(value));

  @override
  bool operator ==(other) =>
      other is PublicAclIgnoreBehavior && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class PublicBucketRestrictBehavior {
  static const restricted = PublicBucketRestrictBehavior._('RESTRICTED');
  static const notRestricted = PublicBucketRestrictBehavior._('NOT_RESTRICTED');

  final String value;

  const PublicBucketRestrictBehavior._(this.value);

  static const values = [restricted, notRestricted];

  static PublicBucketRestrictBehavior fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PublicBucketRestrictBehavior._(value));

  @override
  bool operator ==(other) =>
      other is PublicBucketRestrictBehavior && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about a tag key-value pair.
///
/// @nodoc
class Tag {
  /// Describes the key associated with the tag.
  final String? key;

  /// Describes the value associated with the tag key.
  final String? value;

  Tag({
    this.key,
    this.value,
  });

  factory Tag.fromJson(Map<String, dynamic> json) {
    return Tag(
      key: json['key'] as String?,
      value: json['value'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final key = this.key;
    final value = this.value;
    return {
      if (key != null) 'key': key,
      if (value != null) 'value': value,
    };
  }
}

/// Information about the actors involved in an attack sequence.
///
/// @nodoc
class Actor {
  /// ID of the threat actor.
  final String id;

  /// Contains information about the process associated with the threat actor.
  /// This includes details such as process name, path, execution time, and unique
  /// identifiers that help track the actor's activities within the system.
  final ActorProcess? process;

  /// Contains information about the user session where the activity initiated.
  final Session? session;

  /// Contains information about the user credentials used by the threat actor.
  final User? user;

  Actor({
    required this.id,
    this.process,
    this.session,
    this.user,
  });

  factory Actor.fromJson(Map<String, dynamic> json) {
    return Actor(
      id: (json['id'] as String?) ?? '',
      process: json['process'] != null
          ? ActorProcess.fromJson(json['process'] as Map<String, dynamic>)
          : null,
      session: json['session'] != null
          ? Session.fromJson(json['session'] as Map<String, dynamic>)
          : null,
      user: json['user'] != null
          ? User.fromJson(json['user'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    final process = this.process;
    final session = this.session;
    final user = this.user;
    return {
      'id': id,
      if (process != null) 'process': process,
      if (session != null) 'session': session,
      if (user != null) 'user': user,
    };
  }
}

/// Contains information about the user involved in the attack sequence.
///
/// @nodoc
class User {
  /// The name of the user.
  final String name;

  /// The type of the user.
  final String type;

  /// The unique identifier of the user.
  final String uid;

  /// Contains information about the Amazon Web Services account within which the
  /// activity took place. This is not necessarily the account that owns the user
  /// identity.
  final Account? account;

  /// The credentials of the user ID.
  final String? credentialUid;

  User({
    required this.name,
    required this.type,
    required this.uid,
    this.account,
    this.credentialUid,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: (json['name'] as String?) ?? '',
      type: (json['type'] as String?) ?? '',
      uid: (json['uid'] as String?) ?? '',
      account: json['account'] != null
          ? Account.fromJson(json['account'] as Map<String, dynamic>)
          : null,
      credentialUid: json['credentialUid'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final type = this.type;
    final uid = this.uid;
    final account = this.account;
    final credentialUid = this.credentialUid;
    return {
      'name': name,
      'type': type,
      'uid': uid,
      if (account != null) 'account': account,
      if (credentialUid != null) 'credentialUid': credentialUid,
    };
  }
}

/// Contains information about the authenticated session.
///
/// @nodoc
class Session {
  /// The timestamp for when the session was created.
  ///
  /// In Amazon Web Services CloudTrail, you can find this value as
  /// <code>userIdentity.sessionContext.attributes.creationDate</code>.
  final DateTime? createdTime;

  /// Identifier of the session issuer.
  ///
  /// In Amazon Web Services CloudTrail, you can find this value as
  /// <code>userIdentity.sessionContext.sessionIssuer.arn</code>.
  final String? issuer;

  /// Indicates whether or not multi-factor authencation (MFA) was used during
  /// authentication.
  ///
  /// In Amazon Web Services CloudTrail, you can find this value as
  /// <code>userIdentity.sessionContext.attributes.mfaAuthenticated</code>.
  final MfaStatus? mfaStatus;

  /// The unique identifier of the session.
  final String? uid;

  Session({
    this.createdTime,
    this.issuer,
    this.mfaStatus,
    this.uid,
  });

  factory Session.fromJson(Map<String, dynamic> json) {
    return Session(
      createdTime: timeStampFromJson(json['createdTime']),
      issuer: json['issuer'] as String?,
      mfaStatus: (json['mfaStatus'] as String?)?.let(MfaStatus.fromString),
      uid: json['uid'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final createdTime = this.createdTime;
    final issuer = this.issuer;
    final mfaStatus = this.mfaStatus;
    final uid = this.uid;
    return {
      if (createdTime != null) 'createdTime': unixTimestampToJson(createdTime),
      if (issuer != null) 'issuer': issuer,
      if (mfaStatus != null) 'mfaStatus': mfaStatus.value,
      if (uid != null) 'uid': uid,
    };
  }
}

/// Contains information about a process involved in a GuardDuty finding,
/// including process identification, execution details, and file information.
///
/// @nodoc
class ActorProcess {
  /// The name of the process as it appears in the system.
  final String name;

  /// The full file path to the process executable on the system.
  final String path;

  /// The SHA256 hash of the process executable file, which can be used for
  /// identification and verification purposes.
  final String? sha256;

  ActorProcess({
    required this.name,
    required this.path,
    this.sha256,
  });

  factory ActorProcess.fromJson(Map<String, dynamic> json) {
    return ActorProcess(
      name: (json['name'] as String?) ?? '',
      path: (json['path'] as String?) ?? '',
      sha256: json['sha256'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final path = this.path;
    final sha256 = this.sha256;
    return {
      'name': name,
      'path': path,
      if (sha256 != null) 'sha256': sha256,
    };
  }
}

/// @nodoc
class MfaStatus {
  static const enabled = MfaStatus._('ENABLED');
  static const disabled = MfaStatus._('DISABLED');

  final String value;

  const MfaStatus._(this.value);

  static const values = [enabled, disabled];

  static MfaStatus fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => MfaStatus._(value));

  @override
  bool operator ==(other) => other is MfaStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the Amazon Web Services account within which the
/// activity took place.
///
/// @nodoc
class Account {
  /// The Amazon Web Services account ID within which the activity took place.
  /// This may differ from the account that owns the user identity.
  final String uid;

  /// Name of the member's Amazon Web Services account.
  final String? name;

  Account({
    required this.uid,
    this.name,
  });

  factory Account.fromJson(Map<String, dynamic> json) {
    return Account(
      uid: (json['uid'] as String?) ?? '',
      name: json['account'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final uid = this.uid;
    final name = this.name;
    return {
      'uid': uid,
      if (name != null) 'account': name,
    };
  }
}

/// Contains information about the behavior of the anomaly that is new to
/// GuardDuty.
///
/// @nodoc
class AnomalyUnusual {
  /// The behavior of the anomalous activity that caused GuardDuty to generate the
  /// finding.
  final Map<String, Map<String, AnomalyObject>>? behavior;

  AnomalyUnusual({
    this.behavior,
  });

  factory AnomalyUnusual.fromJson(Map<String, dynamic> json) {
    return AnomalyUnusual(
      behavior: (json['behavior'] as Map<String, dynamic>?)?.map((k, e) =>
          MapEntry(
              k,
              (e as Map<String, dynamic>).map((k, e) => MapEntry(
                  k, AnomalyObject.fromJson(e as Map<String, dynamic>))))),
    );
  }

  Map<String, dynamic> toJson() {
    final behavior = this.behavior;
    return {
      if (behavior != null) 'behavior': behavior,
    };
  }
}

/// Contains information about the unusual anomalies.
///
/// @nodoc
class AnomalyObject {
  /// The recorded value.
  final Observations? observations;

  /// The frequency of the anomaly.
  final ProfileSubtype? profileSubtype;

  /// The type of behavior of the profile.
  final ProfileType? profileType;

  AnomalyObject({
    this.observations,
    this.profileSubtype,
    this.profileType,
  });

  factory AnomalyObject.fromJson(Map<String, dynamic> json) {
    return AnomalyObject(
      observations: json['observations'] != null
          ? Observations.fromJson(json['observations'] as Map<String, dynamic>)
          : null,
      profileSubtype:
          (json['profileSubtype'] as String?)?.let(ProfileSubtype.fromString),
      profileType:
          (json['profileType'] as String?)?.let(ProfileType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final observations = this.observations;
    final profileSubtype = this.profileSubtype;
    final profileType = this.profileType;
    return {
      if (observations != null) 'observations': observations,
      if (profileSubtype != null) 'profileSubtype': profileSubtype.value,
      if (profileType != null) 'profileType': profileType.value,
    };
  }
}

/// @nodoc
class ProfileType {
  static const frequency = ProfileType._('FREQUENCY');
  static const volume = ProfileType._('VOLUME');

  final String value;

  const ProfileType._(this.value);

  static const values = [frequency, volume];

  static ProfileType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ProfileType._(value));

  @override
  bool operator ==(other) => other is ProfileType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ProfileSubtype {
  static const frequent = ProfileSubtype._('FREQUENT');
  static const infrequent = ProfileSubtype._('INFREQUENT');
  static const unseen = ProfileSubtype._('UNSEEN');
  static const rare = ProfileSubtype._('RARE');
  static const count = ProfileSubtype._('COUNT');
  static const average = ProfileSubtype._('AVERAGE');

  final String value;

  const ProfileSubtype._(this.value);

  static const values = [frequent, infrequent, unseen, rare, count, average];

  static ProfileSubtype fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ProfileSubtype._(value));

  @override
  bool operator ==(other) => other is ProfileSubtype && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the observed behavior.
///
/// @nodoc
class Observations {
  /// The numeric values that were unusual.
  final List<int>? number;

  /// The text that was unusual.
  final List<String>? text;

  Observations({
    this.number,
    this.text,
  });

  factory Observations.fromJson(Map<String, dynamic> json) {
    return Observations(
      number: (json['number'] as List?)?.nonNulls.map((e) => e as int).toList(),
      text: (json['text'] as List?)?.nonNulls.map((e) => e as String).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final number = this.number;
    final text = this.text;
    return {
      if (number != null) 'number': number,
      if (text != null) 'text': text,
    };
  }
}

/// Information about the observed process.
///
/// @nodoc
class ProcessDetails {
  /// The effective user ID of the user that executed the process.
  final int? euid;

  /// The absolute path of the process executable file.
  final String? executablePath;

  /// The <code>SHA256</code> hash of the process executable.
  final String? executableSha256;

  /// Information about the process's lineage.
  final List<LineageObject>? lineage;

  /// The name of the process.
  final String? name;

  /// The ID of the child process.
  final int? namespacePid;

  /// The unique ID of the parent process. This ID is assigned to the parent
  /// process by GuardDuty.
  final String? parentUuid;

  /// The ID of the process.
  final int? pid;

  /// The present working directory of the process.
  final String? pwd;

  /// The time when the process started. This is in UTC format.
  final DateTime? startTime;

  /// The user that executed the process.
  final String? user;

  /// The unique ID of the user that executed the process.
  final int? userId;

  /// The unique ID assigned to the process by GuardDuty.
  final String? uuid;

  ProcessDetails({
    this.euid,
    this.executablePath,
    this.executableSha256,
    this.lineage,
    this.name,
    this.namespacePid,
    this.parentUuid,
    this.pid,
    this.pwd,
    this.startTime,
    this.user,
    this.userId,
    this.uuid,
  });

  factory ProcessDetails.fromJson(Map<String, dynamic> json) {
    return ProcessDetails(
      euid: json['euid'] as int?,
      executablePath: json['executablePath'] as String?,
      executableSha256: json['executableSha256'] as String?,
      lineage: (json['lineage'] as List?)
          ?.nonNulls
          .map((e) => LineageObject.fromJson(e as Map<String, dynamic>))
          .toList(),
      name: json['name'] as String?,
      namespacePid: json['namespacePid'] as int?,
      parentUuid: json['parentUuid'] as String?,
      pid: json['pid'] as int?,
      pwd: json['pwd'] as String?,
      startTime: timeStampFromJson(json['startTime']),
      user: json['user'] as String?,
      userId: json['userId'] as int?,
      uuid: json['uuid'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final euid = this.euid;
    final executablePath = this.executablePath;
    final executableSha256 = this.executableSha256;
    final lineage = this.lineage;
    final name = this.name;
    final namespacePid = this.namespacePid;
    final parentUuid = this.parentUuid;
    final pid = this.pid;
    final pwd = this.pwd;
    final startTime = this.startTime;
    final user = this.user;
    final userId = this.userId;
    final uuid = this.uuid;
    return {
      if (euid != null) 'euid': euid,
      if (executablePath != null) 'executablePath': executablePath,
      if (executableSha256 != null) 'executableSha256': executableSha256,
      if (lineage != null) 'lineage': lineage,
      if (name != null) 'name': name,
      if (namespacePid != null) 'namespacePid': namespacePid,
      if (parentUuid != null) 'parentUuid': parentUuid,
      if (pid != null) 'pid': pid,
      if (pwd != null) 'pwd': pwd,
      if (startTime != null) 'startTime': unixTimestampToJson(startTime),
      if (user != null) 'user': user,
      if (userId != null) 'userId': userId,
      if (uuid != null) 'uuid': uuid,
    };
  }
}

/// Additional information about the suspicious activity.
///
/// @nodoc
class RuntimeContext {
  /// Represents the communication protocol associated with the address. For
  /// example, the address family <code>AF_INET</code> is used for IP version of 4
  /// protocol.
  final String? addressFamily;

  /// Example of the command line involved in the suspicious activity.
  final String? commandLineExample;

  /// Represents the type of file operation that triggered the finding, such as
  /// Write, Delete, Rename, Link, or Symlink.
  final String? fileOperation;

  /// The path of the sensitive file that was modified. Modification includes
  /// write, delete, rename, link, or symlink operations. This field is indexed
  /// for filtering.
  final String? filePath;

  /// Represents the type of mounted fileSystem.
  final String? fileSystemType;

  /// Represents options that control the behavior of a runtime operation or
  /// action. For example, a filesystem mount operation may contain a read-only
  /// flag.
  final List<String>? flags;

  /// Specifies a particular protocol within the address family. Usually there is
  /// a single protocol in address families. For example, the address family
  /// <code>AF_INET</code> only has the IP protocol.
  final int? ianaProtocolNumber;

  /// The value of the LD_PRELOAD environment variable.
  final String? ldPreloadValue;

  /// The path to the new library that was loaded.
  final String? libraryPath;

  /// Specifies the Region of a process's address space such as stack and heap.
  final List<String>? memoryRegions;

  /// The timestamp at which the process modified the current process. The
  /// timestamp is in UTC date string format.
  final DateTime? modifiedAt;

  /// Information about the process that modified the current process. This is
  /// available for multiple finding types.
  final ProcessDetails? modifyingProcess;

  /// The path to the module loaded into the kernel.
  final String? moduleFilePath;

  /// The name of the module loaded into the kernel.
  final String? moduleName;

  /// The <code>SHA256</code> hash of the module.
  final String? moduleSha256;

  /// The path on the host that is mounted by the container.
  final String? mountSource;

  /// The path in the container that is mapped to the host directory.
  final String? mountTarget;

  /// All file paths modified by the same process that triggered the finding, up
  /// to a maximum of 25 paths.
  final List<String>? relatedFilePaths;

  /// The path in the container that modified the release agent file.
  final String? releaseAgentPath;

  /// The path to the leveraged <code>runc</code> implementation.
  final String? runcBinaryPath;

  /// The path to the script that was executed.
  final String? scriptPath;

  /// Name of the security service that has been potentially disabled.
  final String? serviceName;

  /// The path to the modified shell history file.
  final String? shellHistoryFilePath;

  /// The path to the docket socket that was accessed.
  final String? socketPath;

  /// Information about the process that had its memory overwritten by the current
  /// process.
  final ProcessDetails? targetProcess;

  /// The suspicious file path for which the threat intelligence details were
  /// found.
  final String? threatFilePath;

  /// Category that the tool belongs to. Some of the examples are Backdoor Tool,
  /// Pentest Tool, Network Scanner, and Network Sniffer.
  final String? toolCategory;

  /// Name of the potentially suspicious tool.
  final String? toolName;

  RuntimeContext({
    this.addressFamily,
    this.commandLineExample,
    this.fileOperation,
    this.filePath,
    this.fileSystemType,
    this.flags,
    this.ianaProtocolNumber,
    this.ldPreloadValue,
    this.libraryPath,
    this.memoryRegions,
    this.modifiedAt,
    this.modifyingProcess,
    this.moduleFilePath,
    this.moduleName,
    this.moduleSha256,
    this.mountSource,
    this.mountTarget,
    this.relatedFilePaths,
    this.releaseAgentPath,
    this.runcBinaryPath,
    this.scriptPath,
    this.serviceName,
    this.shellHistoryFilePath,
    this.socketPath,
    this.targetProcess,
    this.threatFilePath,
    this.toolCategory,
    this.toolName,
  });

  factory RuntimeContext.fromJson(Map<String, dynamic> json) {
    return RuntimeContext(
      addressFamily: json['addressFamily'] as String?,
      commandLineExample: json['commandLineExample'] as String?,
      fileOperation: json['fileOperation'] as String?,
      filePath: json['filePath'] as String?,
      fileSystemType: json['fileSystemType'] as String?,
      flags:
          (json['flags'] as List?)?.nonNulls.map((e) => e as String).toList(),
      ianaProtocolNumber: json['ianaProtocolNumber'] as int?,
      ldPreloadValue: json['ldPreloadValue'] as String?,
      libraryPath: json['libraryPath'] as String?,
      memoryRegions: (json['memoryRegions'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      modifiedAt: timeStampFromJson(json['modifiedAt']),
      modifyingProcess: json['modifyingProcess'] != null
          ? ProcessDetails.fromJson(
              json['modifyingProcess'] as Map<String, dynamic>)
          : null,
      moduleFilePath: json['moduleFilePath'] as String?,
      moduleName: json['moduleName'] as String?,
      moduleSha256: json['moduleSha256'] as String?,
      mountSource: json['mountSource'] as String?,
      mountTarget: json['mountTarget'] as String?,
      relatedFilePaths: (json['relatedFilePaths'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      releaseAgentPath: json['releaseAgentPath'] as String?,
      runcBinaryPath: json['runcBinaryPath'] as String?,
      scriptPath: json['scriptPath'] as String?,
      serviceName: json['serviceName'] as String?,
      shellHistoryFilePath: json['shellHistoryFilePath'] as String?,
      socketPath: json['socketPath'] as String?,
      targetProcess: json['targetProcess'] != null
          ? ProcessDetails.fromJson(
              json['targetProcess'] as Map<String, dynamic>)
          : null,
      threatFilePath: json['threatFilePath'] as String?,
      toolCategory: json['toolCategory'] as String?,
      toolName: json['toolName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final addressFamily = this.addressFamily;
    final commandLineExample = this.commandLineExample;
    final fileOperation = this.fileOperation;
    final filePath = this.filePath;
    final fileSystemType = this.fileSystemType;
    final flags = this.flags;
    final ianaProtocolNumber = this.ianaProtocolNumber;
    final ldPreloadValue = this.ldPreloadValue;
    final libraryPath = this.libraryPath;
    final memoryRegions = this.memoryRegions;
    final modifiedAt = this.modifiedAt;
    final modifyingProcess = this.modifyingProcess;
    final moduleFilePath = this.moduleFilePath;
    final moduleName = this.moduleName;
    final moduleSha256 = this.moduleSha256;
    final mountSource = this.mountSource;
    final mountTarget = this.mountTarget;
    final relatedFilePaths = this.relatedFilePaths;
    final releaseAgentPath = this.releaseAgentPath;
    final runcBinaryPath = this.runcBinaryPath;
    final scriptPath = this.scriptPath;
    final serviceName = this.serviceName;
    final shellHistoryFilePath = this.shellHistoryFilePath;
    final socketPath = this.socketPath;
    final targetProcess = this.targetProcess;
    final threatFilePath = this.threatFilePath;
    final toolCategory = this.toolCategory;
    final toolName = this.toolName;
    return {
      if (addressFamily != null) 'addressFamily': addressFamily,
      if (commandLineExample != null) 'commandLineExample': commandLineExample,
      if (fileOperation != null) 'fileOperation': fileOperation,
      if (filePath != null) 'filePath': filePath,
      if (fileSystemType != null) 'fileSystemType': fileSystemType,
      if (flags != null) 'flags': flags,
      if (ianaProtocolNumber != null) 'ianaProtocolNumber': ianaProtocolNumber,
      if (ldPreloadValue != null) 'ldPreloadValue': ldPreloadValue,
      if (libraryPath != null) 'libraryPath': libraryPath,
      if (memoryRegions != null) 'memoryRegions': memoryRegions,
      if (modifiedAt != null) 'modifiedAt': unixTimestampToJson(modifiedAt),
      if (modifyingProcess != null) 'modifyingProcess': modifyingProcess,
      if (moduleFilePath != null) 'moduleFilePath': moduleFilePath,
      if (moduleName != null) 'moduleName': moduleName,
      if (moduleSha256 != null) 'moduleSha256': moduleSha256,
      if (mountSource != null) 'mountSource': mountSource,
      if (mountTarget != null) 'mountTarget': mountTarget,
      if (relatedFilePaths != null) 'relatedFilePaths': relatedFilePaths,
      if (releaseAgentPath != null) 'releaseAgentPath': releaseAgentPath,
      if (runcBinaryPath != null) 'runcBinaryPath': runcBinaryPath,
      if (scriptPath != null) 'scriptPath': scriptPath,
      if (serviceName != null) 'serviceName': serviceName,
      if (shellHistoryFilePath != null)
        'shellHistoryFilePath': shellHistoryFilePath,
      if (socketPath != null) 'socketPath': socketPath,
      if (targetProcess != null) 'targetProcess': targetProcess,
      if (threatFilePath != null) 'threatFilePath': threatFilePath,
      if (toolCategory != null) 'toolCategory': toolCategory,
      if (toolName != null) 'toolName': toolName,
    };
  }
}

/// Information about the runtime process details.
///
/// @nodoc
class LineageObject {
  /// The effective user ID that was used to execute the process.
  final int? euid;

  /// The absolute path of the process executable file.
  final String? executablePath;

  /// The name of the process.
  final String? name;

  /// The process ID of the child process.
  final int? namespacePid;

  /// The unique ID of the parent process. This ID is assigned to the parent
  /// process by GuardDuty.
  final String? parentUuid;

  /// The ID of the process.
  final int? pid;

  /// The time when the process started. This is in UTC format.
  final DateTime? startTime;

  /// The user ID of the user that executed the process.
  final int? userId;

  /// The unique ID assigned to the process by GuardDuty.
  final String? uuid;

  LineageObject({
    this.euid,
    this.executablePath,
    this.name,
    this.namespacePid,
    this.parentUuid,
    this.pid,
    this.startTime,
    this.userId,
    this.uuid,
  });

  factory LineageObject.fromJson(Map<String, dynamic> json) {
    return LineageObject(
      euid: json['euid'] as int?,
      executablePath: json['executablePath'] as String?,
      name: json['name'] as String?,
      namespacePid: json['namespacePid'] as int?,
      parentUuid: json['parentUuid'] as String?,
      pid: json['pid'] as int?,
      startTime: timeStampFromJson(json['startTime']),
      userId: json['userId'] as int?,
      uuid: json['uuid'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final euid = this.euid;
    final executablePath = this.executablePath;
    final name = this.name;
    final namespacePid = this.namespacePid;
    final parentUuid = this.parentUuid;
    final pid = this.pid;
    final startTime = this.startTime;
    final userId = this.userId;
    final uuid = this.uuid;
    return {
      if (euid != null) 'euid': euid,
      if (executablePath != null) 'executablePath': executablePath,
      if (name != null) 'name': name,
      if (namespacePid != null) 'namespacePid': namespacePid,
      if (parentUuid != null) 'parentUuid': parentUuid,
      if (pid != null) 'pid': pid,
      if (startTime != null) 'startTime': unixTimestampToJson(startTime),
      if (userId != null) 'userId': userId,
      if (uuid != null) 'uuid': uuid,
    };
  }
}

/// Contains a complete view providing malware scan result details.
///
/// @nodoc
class ScanDetections {
  /// Details of the highest severity threat detected during malware scan and
  /// number of infected files.
  final HighestSeverityThreatDetails? highestSeverityThreatDetails;

  /// Total number of scanned files.
  final ScannedItemCount? scannedItemCount;

  /// Contains details about identified threats organized by threat name.
  final ThreatDetectedByName? threatDetectedByName;

  /// Total number of infected files.
  final ThreatsDetectedItemCount? threatsDetectedItemCount;

  ScanDetections({
    this.highestSeverityThreatDetails,
    this.scannedItemCount,
    this.threatDetectedByName,
    this.threatsDetectedItemCount,
  });

  factory ScanDetections.fromJson(Map<String, dynamic> json) {
    return ScanDetections(
      highestSeverityThreatDetails: json['highestSeverityThreatDetails'] != null
          ? HighestSeverityThreatDetails.fromJson(
              json['highestSeverityThreatDetails'] as Map<String, dynamic>)
          : null,
      scannedItemCount: json['scannedItemCount'] != null
          ? ScannedItemCount.fromJson(
              json['scannedItemCount'] as Map<String, dynamic>)
          : null,
      threatDetectedByName: json['threatDetectedByName'] != null
          ? ThreatDetectedByName.fromJson(
              json['threatDetectedByName'] as Map<String, dynamic>)
          : null,
      threatsDetectedItemCount: json['threatsDetectedItemCount'] != null
          ? ThreatsDetectedItemCount.fromJson(
              json['threatsDetectedItemCount'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final highestSeverityThreatDetails = this.highestSeverityThreatDetails;
    final scannedItemCount = this.scannedItemCount;
    final threatDetectedByName = this.threatDetectedByName;
    final threatsDetectedItemCount = this.threatsDetectedItemCount;
    return {
      if (highestSeverityThreatDetails != null)
        'highestSeverityThreatDetails': highestSeverityThreatDetails,
      if (scannedItemCount != null) 'scannedItemCount': scannedItemCount,
      if (threatDetectedByName != null)
        'threatDetectedByName': threatDetectedByName,
      if (threatsDetectedItemCount != null)
        'threatsDetectedItemCount': threatsDetectedItemCount,
    };
  }
}

/// @nodoc
class ScanType {
  static const guarddutyInitiated = ScanType._('GUARDDUTY_INITIATED');
  static const onDemand = ScanType._('ON_DEMAND');

  final String value;

  const ScanType._(this.value);

  static const values = [guarddutyInitiated, onDemand];

  static ScanType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ScanType._(value));

  @override
  bool operator ==(other) => other is ScanType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Total number of scanned files.
///
/// @nodoc
class ScannedItemCount {
  /// Number of files scanned.
  final int? files;

  /// Total GB of files scanned for malware.
  final int? totalGb;

  /// Total number of scanned volumes.
  final int? volumes;

  ScannedItemCount({
    this.files,
    this.totalGb,
    this.volumes,
  });

  factory ScannedItemCount.fromJson(Map<String, dynamic> json) {
    return ScannedItemCount(
      files: json['files'] as int?,
      totalGb: json['totalGb'] as int?,
      volumes: json['volumes'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final files = this.files;
    final totalGb = this.totalGb;
    final volumes = this.volumes;
    return {
      if (files != null) 'files': files,
      if (totalGb != null) 'totalGb': totalGb,
      if (volumes != null) 'volumes': volumes,
    };
  }
}

/// Contains total number of infected files.
///
/// @nodoc
class ThreatsDetectedItemCount {
  /// Total number of infected files.
  final int? files;

  ThreatsDetectedItemCount({
    this.files,
  });

  factory ThreatsDetectedItemCount.fromJson(Map<String, dynamic> json) {
    return ThreatsDetectedItemCount(
      files: json['files'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final files = this.files;
    return {
      if (files != null) 'files': files,
    };
  }
}

/// Contains details of the highest severity threat detected during scan and
/// number of infected files.
///
/// @nodoc
class HighestSeverityThreatDetails {
  /// Total number of infected files with the highest severity threat detected.
  final int? count;

  /// Severity level of the highest severity threat detected.
  final String? severity;

  /// Threat name of the highest severity threat detected as part of the malware
  /// scan.
  final String? threatName;

  HighestSeverityThreatDetails({
    this.count,
    this.severity,
    this.threatName,
  });

  factory HighestSeverityThreatDetails.fromJson(Map<String, dynamic> json) {
    return HighestSeverityThreatDetails(
      count: json['count'] as int?,
      severity: json['severity'] as String?,
      threatName: json['threatName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final count = this.count;
    final severity = this.severity;
    final threatName = this.threatName;
    return {
      if (count != null) 'count': count,
      if (severity != null) 'severity': severity,
      if (threatName != null) 'threatName': threatName,
    };
  }
}

/// Contains details about identified threats organized by threat name.
///
/// @nodoc
class ThreatDetectedByName {
  /// Total number of infected files identified.
  final int? itemCount;

  /// Flag to determine if the finding contains every single infected file-path
  /// and/or every threat.
  final bool? shortened;

  /// List of identified threats with details, organized by threat name.
  final List<ScanThreatName>? threatNames;

  /// Total number of unique threats by name identified, as part of the malware
  /// scan.
  final int? uniqueThreatNameCount;

  ThreatDetectedByName({
    this.itemCount,
    this.shortened,
    this.threatNames,
    this.uniqueThreatNameCount,
  });

  factory ThreatDetectedByName.fromJson(Map<String, dynamic> json) {
    return ThreatDetectedByName(
      itemCount: json['itemCount'] as int?,
      shortened: json['shortened'] as bool?,
      threatNames: (json['threatNames'] as List?)
          ?.nonNulls
          .map((e) => ScanThreatName.fromJson(e as Map<String, dynamic>))
          .toList(),
      uniqueThreatNameCount: json['uniqueThreatNameCount'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final itemCount = this.itemCount;
    final shortened = this.shortened;
    final threatNames = this.threatNames;
    final uniqueThreatNameCount = this.uniqueThreatNameCount;
    return {
      if (itemCount != null) 'itemCount': itemCount,
      if (shortened != null) 'shortened': shortened,
      if (threatNames != null) 'threatNames': threatNames,
      if (uniqueThreatNameCount != null)
        'uniqueThreatNameCount': uniqueThreatNameCount,
    };
  }
}

/// Contains files infected with the given threat providing details of malware
/// name and severity.
///
/// @nodoc
class ScanThreatName {
  /// List of infected files in EBS volume with details.
  final List<ScanFilePath>? filePaths;

  /// Total number of files infected with given threat.
  final int? itemCount;

  /// The name of the identified threat.
  final String? name;

  /// Severity of threat identified as part of the malware scan.
  final String? severity;

  ScanThreatName({
    this.filePaths,
    this.itemCount,
    this.name,
    this.severity,
  });

  factory ScanThreatName.fromJson(Map<String, dynamic> json) {
    return ScanThreatName(
      filePaths: (json['filePaths'] as List?)
          ?.nonNulls
          .map((e) => ScanFilePath.fromJson(e as Map<String, dynamic>))
          .toList(),
      itemCount: json['itemCount'] as int?,
      name: json['name'] as String?,
      severity: json['severity'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final filePaths = this.filePaths;
    final itemCount = this.itemCount;
    final name = this.name;
    final severity = this.severity;
    return {
      if (filePaths != null) 'filePaths': filePaths,
      if (itemCount != null) 'itemCount': itemCount,
      if (name != null) 'name': name,
      if (severity != null) 'severity': severity,
    };
  }
}

/// Contains details of infected file including name, file path and hash.
///
/// @nodoc
class ScanFilePath {
  /// File name of the infected file.
  final String? fileName;

  /// The file path of the infected file.
  final String? filePath;

  /// The hash value of the infected file.
  final String? hash;

  /// EBS volume ARN details of the infected file.
  final String? volumeArn;

  ScanFilePath({
    this.fileName,
    this.filePath,
    this.hash,
    this.volumeArn,
  });

  factory ScanFilePath.fromJson(Map<String, dynamic> json) {
    return ScanFilePath(
      fileName: json['fileName'] as String?,
      filePath: json['filePath'] as String?,
      hash: json['hash'] as String?,
      volumeArn: json['volumeArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final fileName = this.fileName;
    final filePath = this.filePath;
    final hash = this.hash;
    final volumeArn = this.volumeArn;
    return {
      if (fileName != null) 'fileName': fileName,
      if (filePath != null) 'filePath': filePath,
      if (hash != null) 'hash': hash,
      if (volumeArn != null) 'volumeArn': volumeArn,
    };
  }
}

/// An instance of a threat intelligence detail that constitutes evidence for
/// the finding.
///
/// @nodoc
class ThreatIntelligenceDetail {
  /// SHA256 of the file that generated the finding.
  final String? threatFileSha256;

  /// The name of the threat intelligence list that triggered the finding.
  final String? threatListName;

  /// A list of names of the threats in the threat intelligence list that
  /// triggered the finding.
  final List<String>? threatNames;

  ThreatIntelligenceDetail({
    this.threatFileSha256,
    this.threatListName,
    this.threatNames,
  });

  factory ThreatIntelligenceDetail.fromJson(Map<String, dynamic> json) {
    return ThreatIntelligenceDetail(
      threatFileSha256: json['threatFileSha256'] as String?,
      threatListName: json['threatListName'] as String?,
      threatNames: (json['threatNames'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final threatFileSha256 = this.threatFileSha256;
    final threatListName = this.threatListName;
    final threatNames = this.threatNames;
    return {
      if (threatFileSha256 != null) 'threatFileSha256': threatFileSha256,
      if (threatListName != null) 'threatListName': threatListName,
      if (threatNames != null) 'threatNames': threatNames,
    };
  }
}

/// Contains information about the API action.
///
/// @nodoc
class AwsApiCallAction {
  /// The details of the Amazon Web Services account that made the API call. This
  /// field identifies the resources that were affected by this API call.
  final Map<String, String>? affectedResources;

  /// The Amazon Web Services API name.
  final String? api;

  /// The Amazon Web Services API caller type.
  final String? callerType;

  /// The domain information for the Amazon Web Services API call.
  final DomainDetails? domainDetails;

  /// The error code of the failed Amazon Web Services API action.
  final String? errorCode;

  /// The details of the Amazon Web Services account that made the API call. This
  /// field appears if the call was made from outside your account.
  final RemoteAccountDetails? remoteAccountDetails;

  /// The remote IP information of the connection that initiated the Amazon Web
  /// Services API call.
  final RemoteIpDetails? remoteIpDetails;

  /// The Amazon Web Services service name whose API was invoked.
  final String? serviceName;

  /// The agent through which the API request was made.
  final String? userAgent;

  AwsApiCallAction({
    this.affectedResources,
    this.api,
    this.callerType,
    this.domainDetails,
    this.errorCode,
    this.remoteAccountDetails,
    this.remoteIpDetails,
    this.serviceName,
    this.userAgent,
  });

  factory AwsApiCallAction.fromJson(Map<String, dynamic> json) {
    return AwsApiCallAction(
      affectedResources: (json['affectedResources'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      api: json['api'] as String?,
      callerType: json['callerType'] as String?,
      domainDetails: json['domainDetails'] != null
          ? DomainDetails.fromJson(
              json['domainDetails'] as Map<String, dynamic>)
          : null,
      errorCode: json['errorCode'] as String?,
      remoteAccountDetails: json['remoteAccountDetails'] != null
          ? RemoteAccountDetails.fromJson(
              json['remoteAccountDetails'] as Map<String, dynamic>)
          : null,
      remoteIpDetails: json['remoteIpDetails'] != null
          ? RemoteIpDetails.fromJson(
              json['remoteIpDetails'] as Map<String, dynamic>)
          : null,
      serviceName: json['serviceName'] as String?,
      userAgent: json['userAgent'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final affectedResources = this.affectedResources;
    final api = this.api;
    final callerType = this.callerType;
    final domainDetails = this.domainDetails;
    final errorCode = this.errorCode;
    final remoteAccountDetails = this.remoteAccountDetails;
    final remoteIpDetails = this.remoteIpDetails;
    final serviceName = this.serviceName;
    final userAgent = this.userAgent;
    return {
      if (affectedResources != null) 'affectedResources': affectedResources,
      if (api != null) 'api': api,
      if (callerType != null) 'callerType': callerType,
      if (domainDetails != null) 'domainDetails': domainDetails,
      if (errorCode != null) 'errorCode': errorCode,
      if (remoteAccountDetails != null)
        'remoteAccountDetails': remoteAccountDetails,
      if (remoteIpDetails != null) 'remoteIpDetails': remoteIpDetails,
      if (serviceName != null) 'serviceName': serviceName,
      if (userAgent != null) 'userAgent': userAgent,
    };
  }
}

/// Contains information about the DNS_REQUEST action described in this finding.
///
/// @nodoc
class DnsRequestAction {
  /// Indicates whether the targeted port is blocked.
  final bool? blocked;

  /// The domain information for the DNS query.
  final String? domain;

  /// The second and top level domain involved in the activity that potentially
  /// prompted GuardDuty to generate this finding. For a list of top-level and
  /// second-level domains, see <a href="https://publicsuffix.org/">public suffix
  /// list</a>.
  final String? domainWithSuffix;

  /// The network connection protocol observed in the activity that prompted
  /// GuardDuty to generate the finding.
  final String? protocol;

  /// The Amazon Web Services account ID that owns the VPC through which the DNS
  /// request was made.
  final String? vpcOwnerAccountId;

  DnsRequestAction({
    this.blocked,
    this.domain,
    this.domainWithSuffix,
    this.protocol,
    this.vpcOwnerAccountId,
  });

  factory DnsRequestAction.fromJson(Map<String, dynamic> json) {
    return DnsRequestAction(
      blocked: json['blocked'] as bool?,
      domain: json['domain'] as String?,
      domainWithSuffix: json['domainWithSuffix'] as String?,
      protocol: json['protocol'] as String?,
      vpcOwnerAccountId: json['vpcOwnerAccountId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final blocked = this.blocked;
    final domain = this.domain;
    final domainWithSuffix = this.domainWithSuffix;
    final protocol = this.protocol;
    final vpcOwnerAccountId = this.vpcOwnerAccountId;
    return {
      if (blocked != null) 'blocked': blocked,
      if (domain != null) 'domain': domain,
      if (domainWithSuffix != null) 'domainWithSuffix': domainWithSuffix,
      if (protocol != null) 'protocol': protocol,
      if (vpcOwnerAccountId != null) 'vpcOwnerAccountId': vpcOwnerAccountId,
    };
  }
}

/// Contains information about the NETWORK_CONNECTION action described in the
/// finding.
///
/// @nodoc
class NetworkConnectionAction {
  /// Indicates whether EC2 blocked the network connection to your instance.
  final bool? blocked;

  /// The network connection direction.
  final String? connectionDirection;

  /// The local IP information of the connection.
  final LocalIpDetails? localIpDetails;

  /// The EC2 instance's local elastic network interface utilized for the
  /// connection.
  final String? localNetworkInterface;

  /// The local port information of the connection.
  final LocalPortDetails? localPortDetails;

  /// The network connection protocol.
  final String? protocol;

  /// The remote IP information of the connection.
  final RemoteIpDetails? remoteIpDetails;

  /// The remote port information of the connection.
  final RemotePortDetails? remotePortDetails;

  NetworkConnectionAction({
    this.blocked,
    this.connectionDirection,
    this.localIpDetails,
    this.localNetworkInterface,
    this.localPortDetails,
    this.protocol,
    this.remoteIpDetails,
    this.remotePortDetails,
  });

  factory NetworkConnectionAction.fromJson(Map<String, dynamic> json) {
    return NetworkConnectionAction(
      blocked: json['blocked'] as bool?,
      connectionDirection: json['connectionDirection'] as String?,
      localIpDetails: json['localIpDetails'] != null
          ? LocalIpDetails.fromJson(
              json['localIpDetails'] as Map<String, dynamic>)
          : null,
      localNetworkInterface: json['localNetworkInterface'] as String?,
      localPortDetails: json['localPortDetails'] != null
          ? LocalPortDetails.fromJson(
              json['localPortDetails'] as Map<String, dynamic>)
          : null,
      protocol: json['protocol'] as String?,
      remoteIpDetails: json['remoteIpDetails'] != null
          ? RemoteIpDetails.fromJson(
              json['remoteIpDetails'] as Map<String, dynamic>)
          : null,
      remotePortDetails: json['remotePortDetails'] != null
          ? RemotePortDetails.fromJson(
              json['remotePortDetails'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final blocked = this.blocked;
    final connectionDirection = this.connectionDirection;
    final localIpDetails = this.localIpDetails;
    final localNetworkInterface = this.localNetworkInterface;
    final localPortDetails = this.localPortDetails;
    final protocol = this.protocol;
    final remoteIpDetails = this.remoteIpDetails;
    final remotePortDetails = this.remotePortDetails;
    return {
      if (blocked != null) 'blocked': blocked,
      if (connectionDirection != null)
        'connectionDirection': connectionDirection,
      if (localIpDetails != null) 'localIpDetails': localIpDetails,
      if (localNetworkInterface != null)
        'localNetworkInterface': localNetworkInterface,
      if (localPortDetails != null) 'localPortDetails': localPortDetails,
      if (protocol != null) 'protocol': protocol,
      if (remoteIpDetails != null) 'remoteIpDetails': remoteIpDetails,
      if (remotePortDetails != null) 'remotePortDetails': remotePortDetails,
    };
  }
}

/// Contains information about the PORT_PROBE action described in the finding.
///
/// @nodoc
class PortProbeAction {
  /// Indicates whether EC2 blocked the port probe to the instance, such as with
  /// an ACL.
  final bool? blocked;

  /// A list of objects related to port probe details.
  final List<PortProbeDetail>? portProbeDetails;

  PortProbeAction({
    this.blocked,
    this.portProbeDetails,
  });

  factory PortProbeAction.fromJson(Map<String, dynamic> json) {
    return PortProbeAction(
      blocked: json['blocked'] as bool?,
      portProbeDetails: (json['portProbeDetails'] as List?)
          ?.nonNulls
          .map((e) => PortProbeDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final blocked = this.blocked;
    final portProbeDetails = this.portProbeDetails;
    return {
      if (blocked != null) 'blocked': blocked,
      if (portProbeDetails != null) 'portProbeDetails': portProbeDetails,
    };
  }
}

/// Information about the Kubernetes API call action described in this finding.
///
/// @nodoc
class KubernetesApiCallAction {
  /// The name of the namespace where the Kubernetes API call action takes place.
  final String? namespace;

  /// Parameters related to the Kubernetes API call action.
  final String? parameters;
  final RemoteIpDetails? remoteIpDetails;

  /// The Kubernetes API request URI.
  final String? requestUri;

  /// The resource component in the Kubernetes API call action.
  final String? resource;

  /// The name of the resource in the Kubernetes API call action.
  final String? resourceName;

  /// The IP of the Kubernetes API caller and the IPs of any proxies or load
  /// balancers between the caller and the API endpoint.
  final List<String>? sourceIps;

  /// The resulting HTTP response code of the Kubernetes API call action.
  final int? statusCode;

  /// The name of the sub-resource in the Kubernetes API call action.
  final String? subresource;

  /// The user agent of the caller of the Kubernetes API.
  final String? userAgent;

  /// The Kubernetes API request HTTP verb.
  final String? verb;

  KubernetesApiCallAction({
    this.namespace,
    this.parameters,
    this.remoteIpDetails,
    this.requestUri,
    this.resource,
    this.resourceName,
    this.sourceIps,
    this.statusCode,
    this.subresource,
    this.userAgent,
    this.verb,
  });

  factory KubernetesApiCallAction.fromJson(Map<String, dynamic> json) {
    return KubernetesApiCallAction(
      namespace: json['namespace'] as String?,
      parameters: json['parameters'] as String?,
      remoteIpDetails: json['remoteIpDetails'] != null
          ? RemoteIpDetails.fromJson(
              json['remoteIpDetails'] as Map<String, dynamic>)
          : null,
      requestUri: json['requestUri'] as String?,
      resource: json['resource'] as String?,
      resourceName: json['resourceName'] as String?,
      sourceIps: (json['sourceIPs'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      statusCode: json['statusCode'] as int?,
      subresource: json['subresource'] as String?,
      userAgent: json['userAgent'] as String?,
      verb: json['verb'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final namespace = this.namespace;
    final parameters = this.parameters;
    final remoteIpDetails = this.remoteIpDetails;
    final requestUri = this.requestUri;
    final resource = this.resource;
    final resourceName = this.resourceName;
    final sourceIps = this.sourceIps;
    final statusCode = this.statusCode;
    final subresource = this.subresource;
    final userAgent = this.userAgent;
    final verb = this.verb;
    return {
      if (namespace != null) 'namespace': namespace,
      if (parameters != null) 'parameters': parameters,
      if (remoteIpDetails != null) 'remoteIpDetails': remoteIpDetails,
      if (requestUri != null) 'requestUri': requestUri,
      if (resource != null) 'resource': resource,
      if (resourceName != null) 'resourceName': resourceName,
      if (sourceIps != null) 'sourceIPs': sourceIps,
      if (statusCode != null) 'statusCode': statusCode,
      if (subresource != null) 'subresource': subresource,
      if (userAgent != null) 'userAgent': userAgent,
      if (verb != null) 'verb': verb,
    };
  }
}

/// Information about the Kubernetes API for which you check if you have
/// permission to call.
///
/// @nodoc
class KubernetesPermissionCheckedDetails {
  /// Information whether the user has the permission to call the Kubernetes API.
  final bool? allowed;

  /// The namespace where the Kubernetes API action will take place.
  final String? namespace;

  /// The Kubernetes resource with which your Kubernetes API call will interact.
  final String? resource;

  /// The verb component of the Kubernetes API call. For example, when you check
  /// whether or not you have the permission to call the <code>CreatePod</code>
  /// API, the verb component will be <code>Create</code>.
  final String? verb;

  KubernetesPermissionCheckedDetails({
    this.allowed,
    this.namespace,
    this.resource,
    this.verb,
  });

  factory KubernetesPermissionCheckedDetails.fromJson(
      Map<String, dynamic> json) {
    return KubernetesPermissionCheckedDetails(
      allowed: json['allowed'] as bool?,
      namespace: json['namespace'] as String?,
      resource: json['resource'] as String?,
      verb: json['verb'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final allowed = this.allowed;
    final namespace = this.namespace;
    final resource = this.resource;
    final verb = this.verb;
    return {
      if (allowed != null) 'allowed': allowed,
      if (namespace != null) 'namespace': namespace,
      if (resource != null) 'resource': resource,
      if (verb != null) 'verb': verb,
    };
  }
}

/// Contains information about the role binding that grants the permission
/// defined in a Kubernetes role.
///
/// @nodoc
class KubernetesRoleBindingDetails {
  /// The kind of the role. For role binding, this value will be
  /// <code>RoleBinding</code>.
  final String? kind;

  /// The name of the <code>RoleBinding</code>.
  final String? name;

  /// The type of the role being referenced. This could be either
  /// <code>Role</code> or <code>ClusterRole</code>.
  final String? roleRefKind;

  /// The name of the role being referenced. This must match the name of the
  /// <code>Role</code> or <code>ClusterRole</code> that you want to bind to.
  final String? roleRefName;

  /// The unique identifier of the role binding.
  final String? uid;

  KubernetesRoleBindingDetails({
    this.kind,
    this.name,
    this.roleRefKind,
    this.roleRefName,
    this.uid,
  });

  factory KubernetesRoleBindingDetails.fromJson(Map<String, dynamic> json) {
    return KubernetesRoleBindingDetails(
      kind: json['kind'] as String?,
      name: json['name'] as String?,
      roleRefKind: json['roleRefKind'] as String?,
      roleRefName: json['roleRefName'] as String?,
      uid: json['uid'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final kind = this.kind;
    final name = this.name;
    final roleRefKind = this.roleRefKind;
    final roleRefName = this.roleRefName;
    final uid = this.uid;
    return {
      if (kind != null) 'kind': kind,
      if (name != null) 'name': name,
      if (roleRefKind != null) 'roleRefKind': roleRefKind,
      if (roleRefName != null) 'roleRefName': roleRefName,
      if (uid != null) 'uid': uid,
    };
  }
}

/// Information about the Kubernetes role name and role type.
///
/// @nodoc
class KubernetesRoleDetails {
  /// The kind of role. For this API, the value of <code>kind</code> will be
  /// <code>Role</code>.
  final String? kind;

  /// The name of the Kubernetes role.
  final String? name;

  /// The unique identifier of the Kubernetes role name.
  final String? uid;

  KubernetesRoleDetails({
    this.kind,
    this.name,
    this.uid,
  });

  factory KubernetesRoleDetails.fromJson(Map<String, dynamic> json) {
    return KubernetesRoleDetails(
      kind: json['kind'] as String?,
      name: json['name'] as String?,
      uid: json['uid'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final kind = this.kind;
    final name = this.name;
    final uid = this.uid;
    return {
      if (kind != null) 'kind': kind,
      if (name != null) 'name': name,
      if (uid != null) 'uid': uid,
    };
  }
}

/// Indicates that a login attempt was made to the potentially compromised
/// database from a remote IP address.
///
/// @nodoc
class RdsLoginAttemptAction {
  /// Indicates the login attributes used in the login attempt.
  final List<LoginAttribute>? loginAttributes;
  final RemoteIpDetails? remoteIpDetails;

  RdsLoginAttemptAction({
    this.loginAttributes,
    this.remoteIpDetails,
  });

  factory RdsLoginAttemptAction.fromJson(Map<String, dynamic> json) {
    return RdsLoginAttemptAction(
      loginAttributes: (json['LoginAttributes'] as List?)
          ?.nonNulls
          .map((e) => LoginAttribute.fromJson(e as Map<String, dynamic>))
          .toList(),
      remoteIpDetails: json['remoteIpDetails'] != null
          ? RemoteIpDetails.fromJson(
              json['remoteIpDetails'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final loginAttributes = this.loginAttributes;
    final remoteIpDetails = this.remoteIpDetails;
    return {
      if (loginAttributes != null) 'LoginAttributes': loginAttributes,
      if (remoteIpDetails != null) 'remoteIpDetails': remoteIpDetails,
    };
  }
}

/// Contains information about the remote IP address of the connection.
///
/// @nodoc
class RemoteIpDetails {
  /// The city information of the remote IP address.
  final City? city;

  /// The country code of the remote IP address.
  final Country? country;

  /// The location information of the remote IP address.
  final GeoLocation? geoLocation;

  /// The IPv4 remote address of the connection.
  final String? ipAddressV4;

  /// The IPv6 remote address of the connection.
  final String? ipAddressV6;

  /// The ISP organization information of the remote IP address.
  final Organization? organization;

  RemoteIpDetails({
    this.city,
    this.country,
    this.geoLocation,
    this.ipAddressV4,
    this.ipAddressV6,
    this.organization,
  });

  factory RemoteIpDetails.fromJson(Map<String, dynamic> json) {
    return RemoteIpDetails(
      city: json['city'] != null
          ? City.fromJson(json['city'] as Map<String, dynamic>)
          : null,
      country: json['country'] != null
          ? Country.fromJson(json['country'] as Map<String, dynamic>)
          : null,
      geoLocation: json['geoLocation'] != null
          ? GeoLocation.fromJson(json['geoLocation'] as Map<String, dynamic>)
          : null,
      ipAddressV4: json['ipAddressV4'] as String?,
      ipAddressV6: json['ipAddressV6'] as String?,
      organization: json['organization'] != null
          ? Organization.fromJson(json['organization'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final city = this.city;
    final country = this.country;
    final geoLocation = this.geoLocation;
    final ipAddressV4 = this.ipAddressV4;
    final ipAddressV6 = this.ipAddressV6;
    final organization = this.organization;
    return {
      if (city != null) 'city': city,
      if (country != null) 'country': country,
      if (geoLocation != null) 'geoLocation': geoLocation,
      if (ipAddressV4 != null) 'ipAddressV4': ipAddressV4,
      if (ipAddressV6 != null) 'ipAddressV6': ipAddressV6,
      if (organization != null) 'organization': organization,
    };
  }
}

/// Information about the login attempts.
///
/// @nodoc
class LoginAttribute {
  /// Indicates the application name used to attempt log in.
  final String? application;

  /// Represents the sum of failed (unsuccessful) login attempts made to establish
  /// a connection to the database instance.
  final int? failedLoginAttempts;

  /// Represents the sum of successful connections (a correct combination of login
  /// attributes) made to the database instance by the actor.
  final int? successfulLoginAttempts;

  /// Indicates the user name which attempted to log in.
  final String? user;

  LoginAttribute({
    this.application,
    this.failedLoginAttempts,
    this.successfulLoginAttempts,
    this.user,
  });

  factory LoginAttribute.fromJson(Map<String, dynamic> json) {
    return LoginAttribute(
      application: json['application'] as String?,
      failedLoginAttempts: json['failedLoginAttempts'] as int?,
      successfulLoginAttempts: json['successfulLoginAttempts'] as int?,
      user: json['user'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final application = this.application;
    final failedLoginAttempts = this.failedLoginAttempts;
    final successfulLoginAttempts = this.successfulLoginAttempts;
    final user = this.user;
    return {
      if (application != null) 'application': application,
      if (failedLoginAttempts != null)
        'failedLoginAttempts': failedLoginAttempts,
      if (successfulLoginAttempts != null)
        'successfulLoginAttempts': successfulLoginAttempts,
      if (user != null) 'user': user,
    };
  }
}

/// Contains information about the city associated with the IP address.
///
/// @nodoc
class City {
  /// The city name of the remote IP address.
  final String? cityName;

  City({
    this.cityName,
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      cityName: json['cityName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final cityName = this.cityName;
    return {
      if (cityName != null) 'cityName': cityName,
    };
  }
}

/// Contains information about the country where the remote IP address is
/// located.
///
/// @nodoc
class Country {
  /// The country code of the remote IP address.
  final String? countryCode;

  /// The country name of the remote IP address.
  final String? countryName;

  Country({
    this.countryCode,
    this.countryName,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      countryCode: json['countryCode'] as String?,
      countryName: json['countryName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final countryCode = this.countryCode;
    final countryName = this.countryName;
    return {
      if (countryCode != null) 'countryCode': countryCode,
      if (countryName != null) 'countryName': countryName,
    };
  }
}

/// Contains information about the location of the remote IP address. By
/// default, GuardDuty returns <code>Geolocation</code> with <code>Lat</code>
/// and <code>Lon</code> as <code>0.0</code>.
///
/// @nodoc
class GeoLocation {
  /// The latitude information of the remote IP address.
  final double? lat;

  /// The longitude information of the remote IP address.
  final double? lon;

  GeoLocation({
    this.lat,
    this.lon,
  });

  factory GeoLocation.fromJson(Map<String, dynamic> json) {
    return GeoLocation(
      lat: _s.parseJsonDouble(json['lat']),
      lon: _s.parseJsonDouble(json['lon']),
    );
  }

  Map<String, dynamic> toJson() {
    final lat = this.lat;
    final lon = this.lon;
    return {
      if (lat != null) 'lat': _s.encodeJsonDouble(lat),
      if (lon != null) 'lon': _s.encodeJsonDouble(lon),
    };
  }
}

/// Contains information about the ISP organization of the remote IP address.
///
/// @nodoc
class Organization {
  /// The Autonomous System Number (ASN) of the internet provider of the remote IP
  /// address.
  final String? asn;

  /// The organization that registered this ASN.
  final String? asnOrg;

  /// The ISP information for the internet provider.
  final String? isp;

  /// The name of the internet provider.
  final String? org;

  Organization({
    this.asn,
    this.asnOrg,
    this.isp,
    this.org,
  });

  factory Organization.fromJson(Map<String, dynamic> json) {
    return Organization(
      asn: json['asn'] as String?,
      asnOrg: json['asnOrg'] as String?,
      isp: json['isp'] as String?,
      org: json['org'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final asn = this.asn;
    final asnOrg = this.asnOrg;
    final isp = this.isp;
    final org = this.org;
    return {
      if (asn != null) 'asn': asn,
      if (asnOrg != null) 'asnOrg': asnOrg,
      if (isp != null) 'isp': isp,
      if (org != null) 'org': org,
    };
  }
}

/// Contains information about the port probe details.
///
/// @nodoc
class PortProbeDetail {
  /// The local IP information of the connection.
  final LocalIpDetails? localIpDetails;

  /// The local port information of the connection.
  final LocalPortDetails? localPortDetails;

  /// The remote IP information of the connection.
  final RemoteIpDetails? remoteIpDetails;

  PortProbeDetail({
    this.localIpDetails,
    this.localPortDetails,
    this.remoteIpDetails,
  });

  factory PortProbeDetail.fromJson(Map<String, dynamic> json) {
    return PortProbeDetail(
      localIpDetails: json['localIpDetails'] != null
          ? LocalIpDetails.fromJson(
              json['localIpDetails'] as Map<String, dynamic>)
          : null,
      localPortDetails: json['localPortDetails'] != null
          ? LocalPortDetails.fromJson(
              json['localPortDetails'] as Map<String, dynamic>)
          : null,
      remoteIpDetails: json['remoteIpDetails'] != null
          ? RemoteIpDetails.fromJson(
              json['remoteIpDetails'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final localIpDetails = this.localIpDetails;
    final localPortDetails = this.localPortDetails;
    final remoteIpDetails = this.remoteIpDetails;
    return {
      if (localIpDetails != null) 'localIpDetails': localIpDetails,
      if (localPortDetails != null) 'localPortDetails': localPortDetails,
      if (remoteIpDetails != null) 'remoteIpDetails': remoteIpDetails,
    };
  }
}

/// Contains information about the port for the local connection.
///
/// @nodoc
class LocalPortDetails {
  /// The port number of the local connection.
  final int? port;

  /// The port name of the local connection.
  final String? portName;

  LocalPortDetails({
    this.port,
    this.portName,
  });

  factory LocalPortDetails.fromJson(Map<String, dynamic> json) {
    return LocalPortDetails(
      port: json['port'] as int?,
      portName: json['portName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final port = this.port;
    final portName = this.portName;
    return {
      if (port != null) 'port': port,
      if (portName != null) 'portName': portName,
    };
  }
}

/// Contains information about the local IP address of the connection.
///
/// @nodoc
class LocalIpDetails {
  /// The IPv4 local address of the connection.
  final String? ipAddressV4;

  /// The IPv6 local address of the connection.
  final String? ipAddressV6;

  LocalIpDetails({
    this.ipAddressV4,
    this.ipAddressV6,
  });

  factory LocalIpDetails.fromJson(Map<String, dynamic> json) {
    return LocalIpDetails(
      ipAddressV4: json['ipAddressV4'] as String?,
      ipAddressV6: json['ipAddressV6'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final ipAddressV4 = this.ipAddressV4;
    final ipAddressV6 = this.ipAddressV6;
    return {
      if (ipAddressV4 != null) 'ipAddressV4': ipAddressV4,
      if (ipAddressV6 != null) 'ipAddressV6': ipAddressV6,
    };
  }
}

/// Contains information about the remote port.
///
/// @nodoc
class RemotePortDetails {
  /// The port number of the remote connection.
  final int? port;

  /// The port name of the remote connection.
  final String? portName;

  RemotePortDetails({
    this.port,
    this.portName,
  });

  factory RemotePortDetails.fromJson(Map<String, dynamic> json) {
    return RemotePortDetails(
      port: json['port'] as int?,
      portName: json['portName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final port = this.port;
    final portName = this.portName;
    return {
      if (port != null) 'port': port,
      if (portName != null) 'portName': portName,
    };
  }
}

/// Contains information about the domain.
///
/// @nodoc
class DomainDetails {
  /// The domain information for the Amazon Web Services API call.
  final String? domain;

  DomainDetails({
    this.domain,
  });

  factory DomainDetails.fromJson(Map<String, dynamic> json) {
    return DomainDetails(
      domain: json['domain'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final domain = this.domain;
    return {
      if (domain != null) 'domain': domain,
    };
  }
}

/// Contains details about the remote Amazon Web Services account that made the
/// API call.
///
/// @nodoc
class RemoteAccountDetails {
  /// The Amazon Web Services account ID of the remote API caller.
  final String? accountId;

  /// Details on whether the Amazon Web Services account of the remote API caller
  /// is related to your GuardDuty environment. If this value is <code>True</code>
  /// the API caller is affiliated to your account in some way. If it is
  /// <code>False</code> the API caller is from outside your environment.
  final bool? affiliated;

  RemoteAccountDetails({
    this.accountId,
    this.affiliated,
  });

  factory RemoteAccountDetails.fromJson(Map<String, dynamic> json) {
    return RemoteAccountDetails(
      accountId: json['accountId'] as String?,
      affiliated: json['affiliated'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final accountId = this.accountId;
    final affiliated = this.affiliated;
    return {
      if (accountId != null) 'accountId': accountId,
      if (affiliated != null) 'affiliated': affiliated,
    };
  }
}

/// Contains information about the access keys.
///
/// @nodoc
class AccessKeyDetails {
  /// The access key ID of the user.
  final String? accessKeyId;

  /// The principal ID of the user.
  final String? principalId;

  /// The name of the user.
  final String? userName;

  /// The type of the user.
  final String? userType;

  AccessKeyDetails({
    this.accessKeyId,
    this.principalId,
    this.userName,
    this.userType,
  });

  factory AccessKeyDetails.fromJson(Map<String, dynamic> json) {
    return AccessKeyDetails(
      accessKeyId: json['accessKeyId'] as String?,
      principalId: json['principalId'] as String?,
      userName: json['userName'] as String?,
      userType: json['userType'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accessKeyId = this.accessKeyId;
    final principalId = this.principalId;
    final userName = this.userName;
    final userType = this.userType;
    return {
      if (accessKeyId != null) 'accessKeyId': accessKeyId,
      if (principalId != null) 'principalId': principalId,
      if (userName != null) 'userName': userName,
      if (userType != null) 'userType': userType,
    };
  }
}

/// Contains information about the details of an instance.
///
/// @nodoc
class InstanceDetails {
  /// The Availability Zone of the EC2 instance.
  final String? availabilityZone;

  /// The profile information of the EC2 instance.
  final IamInstanceProfile? iamInstanceProfile;

  /// The image description of the EC2 instance.
  final String? imageDescription;

  /// The image ID of the EC2 instance.
  final String? imageId;

  /// The ID of the EC2 instance.
  final String? instanceId;

  /// The state of the EC2 instance.
  final String? instanceState;

  /// The type of the EC2 instance.
  final String? instanceType;

  /// The launch time of the EC2 instance.
  final String? launchTime;

  /// The elastic network interface information of the EC2 instance.
  final List<NetworkInterface>? networkInterfaces;

  /// The Amazon Resource Name (ARN) of the Amazon Web Services Outpost. Only
  /// applicable to Amazon Web Services Outposts instances.
  final String? outpostArn;

  /// The platform of the EC2 instance.
  final String? platform;

  /// The product code of the EC2 instance.
  final List<ProductCode>? productCodes;

  /// The tags of the EC2 instance.
  final List<Tag>? tags;

  InstanceDetails({
    this.availabilityZone,
    this.iamInstanceProfile,
    this.imageDescription,
    this.imageId,
    this.instanceId,
    this.instanceState,
    this.instanceType,
    this.launchTime,
    this.networkInterfaces,
    this.outpostArn,
    this.platform,
    this.productCodes,
    this.tags,
  });

  factory InstanceDetails.fromJson(Map<String, dynamic> json) {
    return InstanceDetails(
      availabilityZone: json['availabilityZone'] as String?,
      iamInstanceProfile: json['iamInstanceProfile'] != null
          ? IamInstanceProfile.fromJson(
              json['iamInstanceProfile'] as Map<String, dynamic>)
          : null,
      imageDescription: json['imageDescription'] as String?,
      imageId: json['imageId'] as String?,
      instanceId: json['instanceId'] as String?,
      instanceState: json['instanceState'] as String?,
      instanceType: json['instanceType'] as String?,
      launchTime: json['launchTime'] as String?,
      networkInterfaces: (json['networkInterfaces'] as List?)
          ?.nonNulls
          .map((e) => NetworkInterface.fromJson(e as Map<String, dynamic>))
          .toList(),
      outpostArn: json['outpostArn'] as String?,
      platform: json['platform'] as String?,
      productCodes: (json['productCodes'] as List?)
          ?.nonNulls
          .map((e) => ProductCode.fromJson(e as Map<String, dynamic>))
          .toList(),
      tags: (json['tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final availabilityZone = this.availabilityZone;
    final iamInstanceProfile = this.iamInstanceProfile;
    final imageDescription = this.imageDescription;
    final imageId = this.imageId;
    final instanceId = this.instanceId;
    final instanceState = this.instanceState;
    final instanceType = this.instanceType;
    final launchTime = this.launchTime;
    final networkInterfaces = this.networkInterfaces;
    final outpostArn = this.outpostArn;
    final platform = this.platform;
    final productCodes = this.productCodes;
    final tags = this.tags;
    return {
      if (availabilityZone != null) 'availabilityZone': availabilityZone,
      if (iamInstanceProfile != null) 'iamInstanceProfile': iamInstanceProfile,
      if (imageDescription != null) 'imageDescription': imageDescription,
      if (imageId != null) 'imageId': imageId,
      if (instanceId != null) 'instanceId': instanceId,
      if (instanceState != null) 'instanceState': instanceState,
      if (instanceType != null) 'instanceType': instanceType,
      if (launchTime != null) 'launchTime': launchTime,
      if (networkInterfaces != null) 'networkInterfaces': networkInterfaces,
      if (outpostArn != null) 'outpostArn': outpostArn,
      if (platform != null) 'platform': platform,
      if (productCodes != null) 'productCodes': productCodes,
      if (tags != null) 'tags': tags,
    };
  }
}

/// Details about the EKS cluster involved in a Kubernetes finding.
///
/// @nodoc
class EksClusterDetails {
  /// EKS cluster ARN.
  final String? arn;

  /// The timestamp when the EKS cluster was created.
  final DateTime? createdAt;

  /// EKS cluster name.
  final String? name;

  /// The EKS cluster status.
  final String? status;

  /// The EKS cluster tags.
  final List<Tag>? tags;

  /// The VPC ID to which the EKS cluster is attached.
  final String? vpcId;

  EksClusterDetails({
    this.arn,
    this.createdAt,
    this.name,
    this.status,
    this.tags,
    this.vpcId,
  });

  factory EksClusterDetails.fromJson(Map<String, dynamic> json) {
    return EksClusterDetails(
      arn: json['arn'] as String?,
      createdAt: timeStampFromJson(json['createdAt']),
      name: json['name'] as String?,
      status: json['status'] as String?,
      tags: (json['tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
      vpcId: json['vpcId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final createdAt = this.createdAt;
    final name = this.name;
    final status = this.status;
    final tags = this.tags;
    final vpcId = this.vpcId;
    return {
      if (arn != null) 'arn': arn,
      if (createdAt != null) 'createdAt': unixTimestampToJson(createdAt),
      if (name != null) 'name': name,
      if (status != null) 'status': status,
      if (tags != null) 'tags': tags,
      if (vpcId != null) 'vpcId': vpcId,
    };
  }
}

/// Details about Kubernetes resources such as a Kubernetes user or workload
/// resource involved in a Kubernetes finding.
///
/// @nodoc
class KubernetesDetails {
  /// Details about the Kubernetes user involved in a Kubernetes finding.
  final KubernetesUserDetails? kubernetesUserDetails;

  /// Details about the Kubernetes workload involved in a Kubernetes finding.
  final KubernetesWorkloadDetails? kubernetesWorkloadDetails;

  KubernetesDetails({
    this.kubernetesUserDetails,
    this.kubernetesWorkloadDetails,
  });

  factory KubernetesDetails.fromJson(Map<String, dynamic> json) {
    return KubernetesDetails(
      kubernetesUserDetails: json['kubernetesUserDetails'] != null
          ? KubernetesUserDetails.fromJson(
              json['kubernetesUserDetails'] as Map<String, dynamic>)
          : null,
      kubernetesWorkloadDetails: json['kubernetesWorkloadDetails'] != null
          ? KubernetesWorkloadDetails.fromJson(
              json['kubernetesWorkloadDetails'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final kubernetesUserDetails = this.kubernetesUserDetails;
    final kubernetesWorkloadDetails = this.kubernetesWorkloadDetails;
    return {
      if (kubernetesUserDetails != null)
        'kubernetesUserDetails': kubernetesUserDetails,
      if (kubernetesWorkloadDetails != null)
        'kubernetesWorkloadDetails': kubernetesWorkloadDetails,
    };
  }
}

/// Contains list of scanned and skipped EBS volumes with details.
///
/// @nodoc
class EbsVolumeDetails {
  /// List of EBS volumes that were scanned.
  final List<VolumeDetail>? scannedVolumeDetails;

  /// List of EBS volumes that were skipped from the malware scan.
  final List<VolumeDetail>? skippedVolumeDetails;

  EbsVolumeDetails({
    this.scannedVolumeDetails,
    this.skippedVolumeDetails,
  });

  factory EbsVolumeDetails.fromJson(Map<String, dynamic> json) {
    return EbsVolumeDetails(
      scannedVolumeDetails: (json['scannedVolumeDetails'] as List?)
          ?.nonNulls
          .map((e) => VolumeDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
      skippedVolumeDetails: (json['skippedVolumeDetails'] as List?)
          ?.nonNulls
          .map((e) => VolumeDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final scannedVolumeDetails = this.scannedVolumeDetails;
    final skippedVolumeDetails = this.skippedVolumeDetails;
    return {
      if (scannedVolumeDetails != null)
        'scannedVolumeDetails': scannedVolumeDetails,
      if (skippedVolumeDetails != null)
        'skippedVolumeDetails': skippedVolumeDetails,
    };
  }
}

/// Contains information about the details of the ECS Cluster.
///
/// @nodoc
class EcsClusterDetails {
  /// The number of services that are running on the cluster in an ACTIVE state.
  final int? activeServicesCount;

  /// The Amazon Resource Name (ARN) that identifies the cluster.
  final String? arn;

  /// The name of the ECS Cluster.
  final String? name;

  /// The number of container instances registered into the cluster.
  final int? registeredContainerInstancesCount;

  /// The number of tasks in the cluster that are in the RUNNING state.
  final int? runningTasksCount;

  /// The status of the ECS cluster.
  final String? status;

  /// The tags of the ECS Cluster.
  final List<Tag>? tags;

  /// Contains information about the details of the ECS Task.
  final EcsTaskDetails? taskDetails;

  EcsClusterDetails({
    this.activeServicesCount,
    this.arn,
    this.name,
    this.registeredContainerInstancesCount,
    this.runningTasksCount,
    this.status,
    this.tags,
    this.taskDetails,
  });

  factory EcsClusterDetails.fromJson(Map<String, dynamic> json) {
    return EcsClusterDetails(
      activeServicesCount: json['activeServicesCount'] as int?,
      arn: json['arn'] as String?,
      name: json['name'] as String?,
      registeredContainerInstancesCount:
          json['registeredContainerInstancesCount'] as int?,
      runningTasksCount: json['runningTasksCount'] as int?,
      status: json['status'] as String?,
      tags: (json['tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
      taskDetails: json['taskDetails'] != null
          ? EcsTaskDetails.fromJson(json['taskDetails'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final activeServicesCount = this.activeServicesCount;
    final arn = this.arn;
    final name = this.name;
    final registeredContainerInstancesCount =
        this.registeredContainerInstancesCount;
    final runningTasksCount = this.runningTasksCount;
    final status = this.status;
    final tags = this.tags;
    final taskDetails = this.taskDetails;
    return {
      if (activeServicesCount != null)
        'activeServicesCount': activeServicesCount,
      if (arn != null) 'arn': arn,
      if (name != null) 'name': name,
      if (registeredContainerInstancesCount != null)
        'registeredContainerInstancesCount': registeredContainerInstancesCount,
      if (runningTasksCount != null) 'runningTasksCount': runningTasksCount,
      if (status != null) 'status': status,
      if (tags != null) 'tags': tags,
      if (taskDetails != null) 'taskDetails': taskDetails,
    };
  }
}

/// Details of a container.
///
/// @nodoc
class Container {
  /// The container runtime (such as, Docker or containerd) used to run the
  /// container.
  final String? containerRuntime;

  /// Container ID.
  final String? id;

  /// Container image.
  final String? image;

  /// Part of the image name before the last slash. For example, imagePrefix for
  /// public.ecr.aws/amazonlinux/amazonlinux:latest would be
  /// public.ecr.aws/amazonlinux. If the image name is relative and does not have
  /// a slash, this field is empty.
  final String? imagePrefix;

  /// Container name.
  final String? name;

  /// Container security context.
  final SecurityContext? securityContext;

  /// Container volume mounts.
  final List<VolumeMount>? volumeMounts;

  Container({
    this.containerRuntime,
    this.id,
    this.image,
    this.imagePrefix,
    this.name,
    this.securityContext,
    this.volumeMounts,
  });

  factory Container.fromJson(Map<String, dynamic> json) {
    return Container(
      containerRuntime: json['containerRuntime'] as String?,
      id: json['id'] as String?,
      image: json['image'] as String?,
      imagePrefix: json['imagePrefix'] as String?,
      name: json['name'] as String?,
      securityContext: json['securityContext'] != null
          ? SecurityContext.fromJson(
              json['securityContext'] as Map<String, dynamic>)
          : null,
      volumeMounts: (json['volumeMounts'] as List?)
          ?.nonNulls
          .map((e) => VolumeMount.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final containerRuntime = this.containerRuntime;
    final id = this.id;
    final image = this.image;
    final imagePrefix = this.imagePrefix;
    final name = this.name;
    final securityContext = this.securityContext;
    final volumeMounts = this.volumeMounts;
    return {
      if (containerRuntime != null) 'containerRuntime': containerRuntime,
      if (id != null) 'id': id,
      if (image != null) 'image': image,
      if (imagePrefix != null) 'imagePrefix': imagePrefix,
      if (name != null) 'name': name,
      if (securityContext != null) 'securityContext': securityContext,
      if (volumeMounts != null) 'volumeMounts': volumeMounts,
    };
  }
}

/// Information about the Lambda function involved in the finding.
///
/// @nodoc
class LambdaDetails {
  /// Description of the Lambda function.
  final String? description;

  /// Amazon Resource Name (ARN) of the Lambda function.
  final String? functionArn;

  /// Name of the Lambda function.
  final String? functionName;

  /// The version of the Lambda function.
  final String? functionVersion;

  /// The timestamp when the Lambda function was last modified. This field is in
  /// the UTC date string format <code>(2023-03-22T19:37:20.168Z)</code>.
  final DateTime? lastModifiedAt;

  /// The revision ID of the Lambda function version.
  final String? revisionId;

  /// The execution role of the Lambda function.
  final String? role;

  /// A list of tags attached to this resource, listed in the format of
  /// <code>key</code>:<code>value</code> pair.
  final List<Tag>? tags;

  /// Amazon Virtual Private Cloud configuration details associated with your
  /// Lambda function.
  final VpcConfig? vpcConfig;

  LambdaDetails({
    this.description,
    this.functionArn,
    this.functionName,
    this.functionVersion,
    this.lastModifiedAt,
    this.revisionId,
    this.role,
    this.tags,
    this.vpcConfig,
  });

  factory LambdaDetails.fromJson(Map<String, dynamic> json) {
    return LambdaDetails(
      description: json['description'] as String?,
      functionArn: json['functionArn'] as String?,
      functionName: json['functionName'] as String?,
      functionVersion: json['functionVersion'] as String?,
      lastModifiedAt: timeStampFromJson(json['lastModifiedAt']),
      revisionId: json['revisionId'] as String?,
      role: json['role'] as String?,
      tags: (json['tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
      vpcConfig: json['vpcConfig'] != null
          ? VpcConfig.fromJson(json['vpcConfig'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final description = this.description;
    final functionArn = this.functionArn;
    final functionName = this.functionName;
    final functionVersion = this.functionVersion;
    final lastModifiedAt = this.lastModifiedAt;
    final revisionId = this.revisionId;
    final role = this.role;
    final tags = this.tags;
    final vpcConfig = this.vpcConfig;
    return {
      if (description != null) 'description': description,
      if (functionArn != null) 'functionArn': functionArn,
      if (functionName != null) 'functionName': functionName,
      if (functionVersion != null) 'functionVersion': functionVersion,
      if (lastModifiedAt != null)
        'lastModifiedAt': unixTimestampToJson(lastModifiedAt),
      if (revisionId != null) 'revisionId': revisionId,
      if (role != null) 'role': role,
      if (tags != null) 'tags': tags,
      if (vpcConfig != null) 'vpcConfig': vpcConfig,
    };
  }
}

/// Contains information about the resource type <code>RDSDBInstance</code>
/// involved in a GuardDuty finding.
///
/// @nodoc
class RdsDbInstanceDetails {
  /// The identifier of the database cluster that contains the database instance
  /// ID involved in the finding.
  final String? dbClusterIdentifier;

  /// The Amazon Resource Name (ARN) that identifies the database instance
  /// involved in the finding.
  final String? dbInstanceArn;

  /// The identifier associated to the database instance that was involved in the
  /// finding.
  final String? dbInstanceIdentifier;

  /// The unique ID of the database resource involved in the activity that
  /// prompted GuardDuty to generate the finding.
  final String? dbiResourceId;

  /// The database engine of the database instance involved in the finding.
  final String? engine;

  /// The version of the database engine that was involved in the finding.
  final String? engineVersion;

  /// Information about the tag key-value pairs.
  final List<Tag>? tags;

  RdsDbInstanceDetails({
    this.dbClusterIdentifier,
    this.dbInstanceArn,
    this.dbInstanceIdentifier,
    this.dbiResourceId,
    this.engine,
    this.engineVersion,
    this.tags,
  });

  factory RdsDbInstanceDetails.fromJson(Map<String, dynamic> json) {
    return RdsDbInstanceDetails(
      dbClusterIdentifier: json['dbClusterIdentifier'] as String?,
      dbInstanceArn: json['dbInstanceArn'] as String?,
      dbInstanceIdentifier: json['dbInstanceIdentifier'] as String?,
      dbiResourceId: json['dbiResourceId'] as String?,
      engine: json['engine'] as String?,
      engineVersion: json['engineVersion'] as String?,
      tags: (json['tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final dbClusterIdentifier = this.dbClusterIdentifier;
    final dbInstanceArn = this.dbInstanceArn;
    final dbInstanceIdentifier = this.dbInstanceIdentifier;
    final dbiResourceId = this.dbiResourceId;
    final engine = this.engine;
    final engineVersion = this.engineVersion;
    final tags = this.tags;
    return {
      if (dbClusterIdentifier != null)
        'dbClusterIdentifier': dbClusterIdentifier,
      if (dbInstanceArn != null) 'dbInstanceArn': dbInstanceArn,
      if (dbInstanceIdentifier != null)
        'dbInstanceIdentifier': dbInstanceIdentifier,
      if (dbiResourceId != null) 'dbiResourceId': dbiResourceId,
      if (engine != null) 'engine': engine,
      if (engineVersion != null) 'engineVersion': engineVersion,
      if (tags != null) 'tags': tags,
    };
  }
}

/// Contains information about the resource type <code>RDSLimitlessDB</code>
/// that is involved in a GuardDuty finding.
///
/// @nodoc
class RdsLimitlessDbDetails {
  /// The name of the database cluster that is a part of the Limitless Database.
  final String? dbClusterIdentifier;

  /// The Amazon Resource Name (ARN) that identifies the DB shard group.
  final String? dbShardGroupArn;

  /// The name associated with the Limitless DB shard group.
  final String? dbShardGroupIdentifier;

  /// The resource identifier of the DB shard group within the Limitless Database.
  final String? dbShardGroupResourceId;

  /// The database engine of the database instance involved in the finding.
  final String? engine;

  /// The version of the database engine.
  final String? engineVersion;

  /// Information about the tag key-value pair.
  final List<Tag>? tags;

  RdsLimitlessDbDetails({
    this.dbClusterIdentifier,
    this.dbShardGroupArn,
    this.dbShardGroupIdentifier,
    this.dbShardGroupResourceId,
    this.engine,
    this.engineVersion,
    this.tags,
  });

  factory RdsLimitlessDbDetails.fromJson(Map<String, dynamic> json) {
    return RdsLimitlessDbDetails(
      dbClusterIdentifier: json['dbClusterIdentifier'] as String?,
      dbShardGroupArn: json['dbShardGroupArn'] as String?,
      dbShardGroupIdentifier: json['dbShardGroupIdentifier'] as String?,
      dbShardGroupResourceId: json['dbShardGroupResourceId'] as String?,
      engine: json['engine'] as String?,
      engineVersion: json['engineVersion'] as String?,
      tags: (json['tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final dbClusterIdentifier = this.dbClusterIdentifier;
    final dbShardGroupArn = this.dbShardGroupArn;
    final dbShardGroupIdentifier = this.dbShardGroupIdentifier;
    final dbShardGroupResourceId = this.dbShardGroupResourceId;
    final engine = this.engine;
    final engineVersion = this.engineVersion;
    final tags = this.tags;
    return {
      if (dbClusterIdentifier != null)
        'dbClusterIdentifier': dbClusterIdentifier,
      if (dbShardGroupArn != null) 'dbShardGroupArn': dbShardGroupArn,
      if (dbShardGroupIdentifier != null)
        'dbShardGroupIdentifier': dbShardGroupIdentifier,
      if (dbShardGroupResourceId != null)
        'dbShardGroupResourceId': dbShardGroupResourceId,
      if (engine != null) 'engine': engine,
      if (engineVersion != null) 'engineVersion': engineVersion,
      if (tags != null) 'tags': tags,
    };
  }
}

/// Contains information about the user and authentication details for a
/// database instance involved in the finding.
///
/// @nodoc
class RdsDbUserDetails {
  /// The application name used in the anomalous login attempt.
  final String? application;

  /// The authentication method used by the user involved in the finding.
  final String? authMethod;

  /// The name of the database instance involved in the anomalous login attempt.
  final String? database;

  /// The version of the Secure Socket Layer (SSL) used for the network.
  final String? ssl;

  /// The user name used in the anomalous login attempt.
  final String? user;

  RdsDbUserDetails({
    this.application,
    this.authMethod,
    this.database,
    this.ssl,
    this.user,
  });

  factory RdsDbUserDetails.fromJson(Map<String, dynamic> json) {
    return RdsDbUserDetails(
      application: json['application'] as String?,
      authMethod: json['authMethod'] as String?,
      database: json['database'] as String?,
      ssl: json['ssl'] as String?,
      user: json['user'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final application = this.application;
    final authMethod = this.authMethod;
    final database = this.database;
    final ssl = this.ssl;
    final user = this.user;
    return {
      if (application != null) 'application': application,
      if (authMethod != null) 'authMethod': authMethod,
      if (database != null) 'database': database,
      if (ssl != null) 'ssl': ssl,
      if (user != null) 'user': user,
    };
  }
}

/// Contains details about the EBS snapshot that was scanned for malware.
///
/// @nodoc
class EbsSnapshotDetails {
  /// The Amazon Resource Name (ARN) of the EBS snapshot.
  final String? snapshotArn;

  EbsSnapshotDetails({
    this.snapshotArn,
  });

  factory EbsSnapshotDetails.fromJson(Map<String, dynamic> json) {
    return EbsSnapshotDetails(
      snapshotArn: json['snapshotArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final snapshotArn = this.snapshotArn;
    return {
      if (snapshotArn != null) 'snapshotArn': snapshotArn,
    };
  }
}

/// Contains details about the EC2 AMI that was scanned.
///
/// @nodoc
class Ec2ImageDetails {
  /// The Amazon Resource Name (ARN) of the EC2 AMI.
  final String? imageArn;

  Ec2ImageDetails({
    this.imageArn,
  });

  factory Ec2ImageDetails.fromJson(Map<String, dynamic> json) {
    return Ec2ImageDetails(
      imageArn: json['imageArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final imageArn = this.imageArn;
    return {
      if (imageArn != null) 'imageArn': imageArn,
    };
  }
}

/// Contains details about the backup recovery point.
///
/// @nodoc
class RecoveryPointDetails {
  /// The name of the backup vault containing the recovery point.
  final String? backupVaultName;
  final ScanConfigurationContinuousScanDetails? continuousScanDetails;

  /// The Amazon Resource Name (ARN) of the recovery point.
  final String? recoveryPointArn;

  RecoveryPointDetails({
    this.backupVaultName,
    this.continuousScanDetails,
    this.recoveryPointArn,
  });

  factory RecoveryPointDetails.fromJson(Map<String, dynamic> json) {
    return RecoveryPointDetails(
      backupVaultName: json['backupVaultName'] as String?,
      continuousScanDetails: json['continuousScanDetails'] != null
          ? ScanConfigurationContinuousScanDetails.fromJson(
              json['continuousScanDetails'] as Map<String, dynamic>)
          : null,
      recoveryPointArn: json['recoveryPointArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final backupVaultName = this.backupVaultName;
    final continuousScanDetails = this.continuousScanDetails;
    final recoveryPointArn = this.recoveryPointArn;
    return {
      if (backupVaultName != null) 'backupVaultName': backupVaultName,
      if (continuousScanDetails != null)
        'continuousScanDetails': continuousScanDetails,
      if (recoveryPointArn != null) 'recoveryPointArn': recoveryPointArn,
    };
  }
}

/// Contains information about the Bedrock guardrail that was involved in a
/// finding.
///
/// @nodoc
class BedrockGuardrailDetails {
  /// The list of content policy filters that matched during the guardrail
  /// evaluation.
  final List<ContentPolicyFilter>? contentPolicyFilters;

  /// Indicates whether the guardrail intervened or not.
  final GuardrailAction? guardrailAction;

  /// The ARN of the Bedrock guardrail. This field is deprecated. Use the
  /// <code>guardrails</code> list instead.
  final String? guardrailArn;

  /// Indicates whether the guardrail was applied on the input or output of the
  /// model invocation.
  final GuardrailSource? guardrailSource;

  /// The version of the Bedrock guardrail. This field is deprecated. Use the
  /// <code>guardrails</code> list instead.
  final String? guardrailVersion;

  /// The list of Bedrock guardrails associated with the finding.
  final List<BedrockGuardrail>? guardrails;

  BedrockGuardrailDetails({
    this.contentPolicyFilters,
    this.guardrailAction,
    this.guardrailArn,
    this.guardrailSource,
    this.guardrailVersion,
    this.guardrails,
  });

  factory BedrockGuardrailDetails.fromJson(Map<String, dynamic> json) {
    return BedrockGuardrailDetails(
      contentPolicyFilters: (json['contentPolicyFilters'] as List?)
          ?.nonNulls
          .map((e) => ContentPolicyFilter.fromJson(e as Map<String, dynamic>))
          .toList(),
      guardrailAction:
          (json['guardrailAction'] as String?)?.let(GuardrailAction.fromString),
      guardrailArn: json['guardrailArn'] as String?,
      guardrailSource:
          (json['guardrailSource'] as String?)?.let(GuardrailSource.fromString),
      guardrailVersion: json['guardrailVersion'] as String?,
      guardrails: (json['guardrails'] as List?)
          ?.nonNulls
          .map((e) => BedrockGuardrail.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final contentPolicyFilters = this.contentPolicyFilters;
    final guardrailAction = this.guardrailAction;
    final guardrailArn = this.guardrailArn;
    final guardrailSource = this.guardrailSource;
    final guardrailVersion = this.guardrailVersion;
    final guardrails = this.guardrails;
    return {
      if (contentPolicyFilters != null)
        'contentPolicyFilters': contentPolicyFilters,
      if (guardrailAction != null) 'guardrailAction': guardrailAction.value,
      if (guardrailArn != null) 'guardrailArn': guardrailArn,
      if (guardrailSource != null) 'guardrailSource': guardrailSource.value,
      if (guardrailVersion != null) 'guardrailVersion': guardrailVersion,
      if (guardrails != null) 'guardrails': guardrails,
    };
  }
}

/// Contains information about the AI model involved in a finding.
///
/// @nodoc
class ModelDetail {
  /// The identifier of the AI model.
  final String? modelId;

  ModelDetail({
    this.modelId,
  });

  factory ModelDetail.fromJson(Map<String, dynamic> json) {
    return ModelDetail(
      modelId: json['modelId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final modelId = this.modelId;
    return {
      if (modelId != null) 'modelId': modelId,
    };
  }
}

/// @nodoc
class GuardrailAction {
  static const guardrailIntervened = GuardrailAction._('GUARDRAIL_INTERVENED');
  static const none = GuardrailAction._('NONE');

  final String value;

  const GuardrailAction._(this.value);

  static const values = [guardrailIntervened, none];

  static GuardrailAction fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => GuardrailAction._(value));

  @override
  bool operator ==(other) => other is GuardrailAction && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class GuardrailSource {
  static const input = GuardrailSource._('INPUT');
  static const output = GuardrailSource._('OUTPUT');

  final String value;

  const GuardrailSource._(this.value);

  static const values = [input, output];

  static GuardrailSource fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => GuardrailSource._(value));

  @override
  bool operator ==(other) => other is GuardrailSource && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about a content policy filter that matched during a
/// guardrail evaluation.
///
/// @nodoc
class ContentPolicyFilter {
  /// The action taken by the guardrail filter.
  final ContentPolicyFilterAction? action;

  /// The confidence level that the content matched the filter.
  final ConfidenceLevel? confidence;

  /// The type of content that was filtered by the guardrail.
  final ContentPolicyFilterType? type;

  ContentPolicyFilter({
    this.action,
    this.confidence,
    this.type,
  });

  factory ContentPolicyFilter.fromJson(Map<String, dynamic> json) {
    return ContentPolicyFilter(
      action: (json['action'] as String?)
          ?.let(ContentPolicyFilterAction.fromString),
      confidence:
          (json['confidence'] as String?)?.let(ConfidenceLevel.fromString),
      type: (json['type'] as String?)?.let(ContentPolicyFilterType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final action = this.action;
    final confidence = this.confidence;
    final type = this.type;
    return {
      if (action != null) 'action': action.value,
      if (confidence != null) 'confidence': confidence.value,
      if (type != null) 'type': type.value,
    };
  }
}

/// @nodoc
class ContentPolicyFilterType {
  static const promptAttack = ContentPolicyFilterType._('PROMPT_ATTACK');
  static const jailbreak = ContentPolicyFilterType._('JAILBREAK');
  static const hate = ContentPolicyFilterType._('HATE');
  static const insults = ContentPolicyFilterType._('INSULTS');
  static const sexual = ContentPolicyFilterType._('SEXUAL');
  static const violence = ContentPolicyFilterType._('VIOLENCE');
  static const misconduct = ContentPolicyFilterType._('MISCONDUCT');

  final String value;

  const ContentPolicyFilterType._(this.value);

  static const values = [
    promptAttack,
    jailbreak,
    hate,
    insults,
    sexual,
    violence,
    misconduct
  ];

  static ContentPolicyFilterType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ContentPolicyFilterType._(value));

  @override
  bool operator ==(other) =>
      other is ContentPolicyFilterType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ConfidenceLevel {
  static const high = ConfidenceLevel._('HIGH');
  static const medium = ConfidenceLevel._('MEDIUM');
  static const low = ConfidenceLevel._('LOW');
  static const none = ConfidenceLevel._('NONE');

  final String value;

  const ConfidenceLevel._(this.value);

  static const values = [high, medium, low, none];

  static ConfidenceLevel fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ConfidenceLevel._(value));

  @override
  bool operator ==(other) => other is ConfidenceLevel && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ContentPolicyFilterAction {
  static const blocked = ContentPolicyFilterAction._('BLOCKED');
  static const none = ContentPolicyFilterAction._('NONE');

  final String value;

  const ContentPolicyFilterAction._(this.value);

  static const values = [blocked, none];

  static ContentPolicyFilterAction fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ContentPolicyFilterAction._(value));

  @override
  bool operator ==(other) =>
      other is ContentPolicyFilterAction && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about a Bedrock guardrail associated with a finding.
///
/// @nodoc
class BedrockGuardrail {
  /// The ARN of the Bedrock guardrail.
  final String? arn;

  /// The version of the Bedrock guardrail.
  final String? version;

  BedrockGuardrail({
    this.arn,
    this.version,
  });

  factory BedrockGuardrail.fromJson(Map<String, dynamic> json) {
    return BedrockGuardrail(
      arn: json['arn'] as String?,
      version: json['version'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final version = this.version;
    return {
      if (arn != null) 'arn': arn,
      if (version != null) 'version': version,
    };
  }
}

/// Amazon Virtual Private Cloud configuration details associated with your
/// Lambda function.
///
/// @nodoc
class VpcConfig {
  /// The identifier of the security group attached to the Lambda function.
  final List<SecurityGroup>? securityGroups;

  /// The identifiers of the subnets that are associated with your Lambda
  /// function.
  final List<String>? subnetIds;

  /// The identifier of the Amazon Virtual Private Cloud.
  final String? vpcId;

  VpcConfig({
    this.securityGroups,
    this.subnetIds,
    this.vpcId,
  });

  factory VpcConfig.fromJson(Map<String, dynamic> json) {
    return VpcConfig(
      securityGroups: (json['securityGroups'] as List?)
          ?.nonNulls
          .map((e) => SecurityGroup.fromJson(e as Map<String, dynamic>))
          .toList(),
      subnetIds: (json['subnetIds'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      vpcId: json['vpcId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final securityGroups = this.securityGroups;
    final subnetIds = this.subnetIds;
    final vpcId = this.vpcId;
    return {
      if (securityGroups != null) 'securityGroups': securityGroups,
      if (subnetIds != null) 'subnetIds': subnetIds,
      if (vpcId != null) 'vpcId': vpcId,
    };
  }
}

/// Container security context.
///
/// @nodoc
class SecurityContext {
  /// Whether or not a container or a Kubernetes pod is allowed to gain more
  /// privileges than its parent process.
  final bool? allowPrivilegeEscalation;

  /// Whether the container is privileged.
  final bool? privileged;

  SecurityContext({
    this.allowPrivilegeEscalation,
    this.privileged,
  });

  factory SecurityContext.fromJson(Map<String, dynamic> json) {
    return SecurityContext(
      allowPrivilegeEscalation: json['allowPrivilegeEscalation'] as bool?,
      privileged: json['privileged'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final allowPrivilegeEscalation = this.allowPrivilegeEscalation;
    final privileged = this.privileged;
    return {
      if (allowPrivilegeEscalation != null)
        'allowPrivilegeEscalation': allowPrivilegeEscalation,
      if (privileged != null) 'privileged': privileged,
    };
  }
}

/// Container volume mount.
///
/// @nodoc
class VolumeMount {
  /// Volume mount path.
  final String? mountPath;

  /// Volume mount name.
  final String? name;

  VolumeMount({
    this.mountPath,
    this.name,
  });

  factory VolumeMount.fromJson(Map<String, dynamic> json) {
    return VolumeMount(
      mountPath: json['mountPath'] as String?,
      name: json['name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final mountPath = this.mountPath;
    final name = this.name;
    return {
      if (mountPath != null) 'mountPath': mountPath,
      if (name != null) 'name': name,
    };
  }
}

/// Contains information about the task in an ECS cluster.
///
/// @nodoc
class EcsTaskDetails {
  /// The Amazon Resource Name (ARN) of the task.
  final String? arn;

  /// The containers that's associated with the task.
  final List<Container>? containers;

  /// The ARN of the task definition that creates the task.
  final String? definitionArn;

  /// The name of the task group that's associated with the task.
  final String? group;

  /// A capacity on which the task is running. For example, <code>Fargate</code>
  /// and <code>EC2</code>.
  final String? launchType;

  /// The Unix timestamp for the time when the task started.
  final DateTime? startedAt;

  /// Contains the tag specified when a task is started.
  final String? startedBy;

  /// The tags of the ECS Task.
  final List<Tag>? tags;

  /// The Unix timestamp for the time when the task was created.
  final DateTime? taskCreatedAt;

  /// The version counter for the task.
  final String? version;

  /// The list of data volume definitions for the task.
  final List<Volume>? volumes;

  EcsTaskDetails({
    this.arn,
    this.containers,
    this.definitionArn,
    this.group,
    this.launchType,
    this.startedAt,
    this.startedBy,
    this.tags,
    this.taskCreatedAt,
    this.version,
    this.volumes,
  });

  factory EcsTaskDetails.fromJson(Map<String, dynamic> json) {
    return EcsTaskDetails(
      arn: json['arn'] as String?,
      containers: (json['containers'] as List?)
          ?.nonNulls
          .map((e) => Container.fromJson(e as Map<String, dynamic>))
          .toList(),
      definitionArn: json['definitionArn'] as String?,
      group: json['group'] as String?,
      launchType: json['launchType'] as String?,
      startedAt: timeStampFromJson(json['startedAt']),
      startedBy: json['startedBy'] as String?,
      tags: (json['tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
      taskCreatedAt: timeStampFromJson(json['createdAt']),
      version: json['version'] as String?,
      volumes: (json['volumes'] as List?)
          ?.nonNulls
          .map((e) => Volume.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final containers = this.containers;
    final definitionArn = this.definitionArn;
    final group = this.group;
    final launchType = this.launchType;
    final startedAt = this.startedAt;
    final startedBy = this.startedBy;
    final tags = this.tags;
    final taskCreatedAt = this.taskCreatedAt;
    final version = this.version;
    final volumes = this.volumes;
    return {
      if (arn != null) 'arn': arn,
      if (containers != null) 'containers': containers,
      if (definitionArn != null) 'definitionArn': definitionArn,
      if (group != null) 'group': group,
      if (launchType != null) 'launchType': launchType,
      if (startedAt != null) 'startedAt': unixTimestampToJson(startedAt),
      if (startedBy != null) 'startedBy': startedBy,
      if (tags != null) 'tags': tags,
      if (taskCreatedAt != null)
        'createdAt': unixTimestampToJson(taskCreatedAt),
      if (version != null) 'version': version,
      if (volumes != null) 'volumes': volumes,
    };
  }
}

/// Volume used by the Kubernetes workload.
///
/// @nodoc
class Volume {
  /// Represents a pre-existing file or directory on the host machine that the
  /// volume maps to.
  final HostPath? hostPath;

  /// Volume name.
  final String? name;

  Volume({
    this.hostPath,
    this.name,
  });

  factory Volume.fromJson(Map<String, dynamic> json) {
    return Volume(
      hostPath: json['hostPath'] != null
          ? HostPath.fromJson(json['hostPath'] as Map<String, dynamic>)
          : null,
      name: json['name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final hostPath = this.hostPath;
    final name = this.name;
    return {
      if (hostPath != null) 'hostPath': hostPath,
      if (name != null) 'name': name,
    };
  }
}

/// Represents a pre-existing file or directory on the host machine that the
/// volume maps to.
///
/// @nodoc
class HostPath {
  /// Path of the file or directory on the host that the volume maps to.
  final String? path;

  HostPath({
    this.path,
  });

  factory HostPath.fromJson(Map<String, dynamic> json) {
    return HostPath(
      path: json['path'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final path = this.path;
    return {
      if (path != null) 'path': path,
    };
  }
}

/// Details about the Kubernetes user involved in a Kubernetes finding.
///
/// @nodoc
class KubernetesUserDetails {
  /// The groups that include the user who called the Kubernetes API.
  final List<String>? groups;

  /// Information about the impersonated user.
  final ImpersonatedUser? impersonatedUser;

  /// Entity that assumes the IAM role when Kubernetes RBAC permissions are
  /// assigned to that role.
  final List<String>? sessionName;

  /// The user ID of the user who called the Kubernetes API.
  final String? uid;

  /// The username of the user who called the Kubernetes API.
  final String? username;

  KubernetesUserDetails({
    this.groups,
    this.impersonatedUser,
    this.sessionName,
    this.uid,
    this.username,
  });

  factory KubernetesUserDetails.fromJson(Map<String, dynamic> json) {
    return KubernetesUserDetails(
      groups:
          (json['groups'] as List?)?.nonNulls.map((e) => e as String).toList(),
      impersonatedUser: json['impersonatedUser'] != null
          ? ImpersonatedUser.fromJson(
              json['impersonatedUser'] as Map<String, dynamic>)
          : null,
      sessionName: (json['sessionName'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      uid: json['uid'] as String?,
      username: json['username'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final groups = this.groups;
    final impersonatedUser = this.impersonatedUser;
    final sessionName = this.sessionName;
    final uid = this.uid;
    final username = this.username;
    return {
      if (groups != null) 'groups': groups,
      if (impersonatedUser != null) 'impersonatedUser': impersonatedUser,
      if (sessionName != null) 'sessionName': sessionName,
      if (uid != null) 'uid': uid,
      if (username != null) 'username': username,
    };
  }
}

/// Details about the Kubernetes workload involved in a Kubernetes finding.
///
/// @nodoc
class KubernetesWorkloadDetails {
  /// Containers running as part of the Kubernetes workload.
  final List<Container>? containers;

  /// Whether the host IPC flag is enabled for the pods in the workload.
  final bool? hostIPC;

  /// Whether the hostNetwork flag is enabled for the pods included in the
  /// workload.
  final bool? hostNetwork;

  /// Whether the host PID flag is enabled for the pods in the workload.
  final bool? hostPID;

  /// Kubernetes workload name.
  final String? name;

  /// Kubernetes namespace that the workload is part of.
  final String? namespace;

  /// The service account name that is associated with a Kubernetes workload.
  final String? serviceAccountName;

  /// Kubernetes workload type (e.g. Pod, Deployment, etc.).
  final String? type;

  /// Kubernetes workload ID.
  final String? uid;

  /// Volumes used by the Kubernetes workload.
  final List<Volume>? volumes;

  KubernetesWorkloadDetails({
    this.containers,
    this.hostIPC,
    this.hostNetwork,
    this.hostPID,
    this.name,
    this.namespace,
    this.serviceAccountName,
    this.type,
    this.uid,
    this.volumes,
  });

  factory KubernetesWorkloadDetails.fromJson(Map<String, dynamic> json) {
    return KubernetesWorkloadDetails(
      containers: (json['containers'] as List?)
          ?.nonNulls
          .map((e) => Container.fromJson(e as Map<String, dynamic>))
          .toList(),
      hostIPC: json['hostIPC'] as bool?,
      hostNetwork: json['hostNetwork'] as bool?,
      hostPID: json['hostPID'] as bool?,
      name: json['name'] as String?,
      namespace: json['namespace'] as String?,
      serviceAccountName: json['serviceAccountName'] as String?,
      type: json['type'] as String?,
      uid: json['uid'] as String?,
      volumes: (json['volumes'] as List?)
          ?.nonNulls
          .map((e) => Volume.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final containers = this.containers;
    final hostIPC = this.hostIPC;
    final hostNetwork = this.hostNetwork;
    final hostPID = this.hostPID;
    final name = this.name;
    final namespace = this.namespace;
    final serviceAccountName = this.serviceAccountName;
    final type = this.type;
    final uid = this.uid;
    final volumes = this.volumes;
    return {
      if (containers != null) 'containers': containers,
      if (hostIPC != null) 'hostIPC': hostIPC,
      if (hostNetwork != null) 'hostNetwork': hostNetwork,
      if (hostPID != null) 'hostPID': hostPID,
      if (name != null) 'name': name,
      if (namespace != null) 'namespace': namespace,
      if (serviceAccountName != null) 'serviceAccountName': serviceAccountName,
      if (type != null) 'type': type,
      if (uid != null) 'uid': uid,
      if (volumes != null) 'volumes': volumes,
    };
  }
}

/// Contains information about the impersonated user.
///
/// @nodoc
class ImpersonatedUser {
  /// The <code>group</code> to which the user name belongs.
  final List<String>? groups;

  /// Information about the <code>username</code> that was being impersonated.
  final String? username;

  ImpersonatedUser({
    this.groups,
    this.username,
  });

  factory ImpersonatedUser.fromJson(Map<String, dynamic> json) {
    return ImpersonatedUser(
      groups:
          (json['groups'] as List?)?.nonNulls.map((e) => e as String).toList(),
      username: json['username'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final groups = this.groups;
    final username = this.username;
    return {
      if (groups != null) 'groups': groups,
      if (username != null) 'username': username,
    };
  }
}

/// Contains information about the elastic network interface of the EC2
/// instance.
///
/// @nodoc
class NetworkInterface {
  /// A list of IPv6 addresses for the EC2 instance.
  final List<String>? ipv6Addresses;

  /// The ID of the network interface.
  final String? networkInterfaceId;

  /// The private DNS name of the EC2 instance.
  final String? privateDnsName;

  /// The private IP address of the EC2 instance.
  final String? privateIpAddress;

  /// Other private IP address information of the EC2 instance.
  final List<PrivateIpAddressDetails>? privateIpAddresses;

  /// The public DNS name of the EC2 instance.
  final String? publicDnsName;

  /// The public IP address of the EC2 instance.
  final String? publicIp;

  /// The security groups associated with the EC2 instance.
  final List<SecurityGroup>? securityGroups;

  /// The subnet ID of the EC2 instance.
  final String? subnetId;

  /// The VPC ID of the EC2 instance.
  final String? vpcId;

  NetworkInterface({
    this.ipv6Addresses,
    this.networkInterfaceId,
    this.privateDnsName,
    this.privateIpAddress,
    this.privateIpAddresses,
    this.publicDnsName,
    this.publicIp,
    this.securityGroups,
    this.subnetId,
    this.vpcId,
  });

  factory NetworkInterface.fromJson(Map<String, dynamic> json) {
    return NetworkInterface(
      ipv6Addresses: (json['ipv6Addresses'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      networkInterfaceId: json['networkInterfaceId'] as String?,
      privateDnsName: json['privateDnsName'] as String?,
      privateIpAddress: json['privateIpAddress'] as String?,
      privateIpAddresses: (json['privateIpAddresses'] as List?)
          ?.nonNulls
          .map((e) =>
              PrivateIpAddressDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      publicDnsName: json['publicDnsName'] as String?,
      publicIp: json['publicIp'] as String?,
      securityGroups: (json['securityGroups'] as List?)
          ?.nonNulls
          .map((e) => SecurityGroup.fromJson(e as Map<String, dynamic>))
          .toList(),
      subnetId: json['subnetId'] as String?,
      vpcId: json['vpcId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final ipv6Addresses = this.ipv6Addresses;
    final networkInterfaceId = this.networkInterfaceId;
    final privateDnsName = this.privateDnsName;
    final privateIpAddress = this.privateIpAddress;
    final privateIpAddresses = this.privateIpAddresses;
    final publicDnsName = this.publicDnsName;
    final publicIp = this.publicIp;
    final securityGroups = this.securityGroups;
    final subnetId = this.subnetId;
    final vpcId = this.vpcId;
    return {
      if (ipv6Addresses != null) 'ipv6Addresses': ipv6Addresses,
      if (networkInterfaceId != null) 'networkInterfaceId': networkInterfaceId,
      if (privateDnsName != null) 'privateDnsName': privateDnsName,
      if (privateIpAddress != null) 'privateIpAddress': privateIpAddress,
      if (privateIpAddresses != null) 'privateIpAddresses': privateIpAddresses,
      if (publicDnsName != null) 'publicDnsName': publicDnsName,
      if (publicIp != null) 'publicIp': publicIp,
      if (securityGroups != null) 'securityGroups': securityGroups,
      if (subnetId != null) 'subnetId': subnetId,
      if (vpcId != null) 'vpcId': vpcId,
    };
  }
}

/// Contains information on the S3 bucket.
///
/// @nodoc
class S3BucketDetail {
  /// The Amazon Resource Name (ARN) of the S3 bucket.
  final String? arn;

  /// The date and time the bucket was created at.
  final DateTime? createdAt;

  /// Describes the server side encryption method used in the S3 bucket.
  final DefaultServerSideEncryption? defaultServerSideEncryption;

  /// The name of the S3 bucket.
  final String? name;

  /// The owner of the S3 bucket.
  final Owner? owner;

  /// Describes the public access policies that apply to the S3 bucket.
  final PublicAccess? publicAccess;

  /// Information about the S3 object that was scanned.
  final List<S3ObjectDetail>? s3ObjectDetails;

  /// All tags attached to the S3 bucket
  final List<Tag>? tags;

  /// Describes whether the bucket is a source or destination bucket.
  final String? type;

  S3BucketDetail({
    this.arn,
    this.createdAt,
    this.defaultServerSideEncryption,
    this.name,
    this.owner,
    this.publicAccess,
    this.s3ObjectDetails,
    this.tags,
    this.type,
  });

  factory S3BucketDetail.fromJson(Map<String, dynamic> json) {
    return S3BucketDetail(
      arn: json['arn'] as String?,
      createdAt: timeStampFromJson(json['createdAt']),
      defaultServerSideEncryption: json['defaultServerSideEncryption'] != null
          ? DefaultServerSideEncryption.fromJson(
              json['defaultServerSideEncryption'] as Map<String, dynamic>)
          : null,
      name: json['name'] as String?,
      owner: json['owner'] != null
          ? Owner.fromJson(json['owner'] as Map<String, dynamic>)
          : null,
      publicAccess: json['publicAccess'] != null
          ? PublicAccess.fromJson(json['publicAccess'] as Map<String, dynamic>)
          : null,
      s3ObjectDetails: (json['s3ObjectDetails'] as List?)
          ?.nonNulls
          .map((e) => S3ObjectDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
      tags: (json['tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
      type: json['type'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final createdAt = this.createdAt;
    final defaultServerSideEncryption = this.defaultServerSideEncryption;
    final name = this.name;
    final owner = this.owner;
    final publicAccess = this.publicAccess;
    final s3ObjectDetails = this.s3ObjectDetails;
    final tags = this.tags;
    final type = this.type;
    return {
      if (arn != null) 'arn': arn,
      if (createdAt != null) 'createdAt': unixTimestampToJson(createdAt),
      if (defaultServerSideEncryption != null)
        'defaultServerSideEncryption': defaultServerSideEncryption,
      if (name != null) 'name': name,
      if (owner != null) 'owner': owner,
      if (publicAccess != null) 'publicAccess': publicAccess,
      if (s3ObjectDetails != null) 's3ObjectDetails': s3ObjectDetails,
      if (tags != null) 'tags': tags,
      if (type != null) 'type': type,
    };
  }
}

/// Contains information on the owner of the bucket.
///
/// @nodoc
class Owner {
  /// The canonical user ID of the bucket owner. For information about locating
  /// your canonical user ID see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/acct-identifiers.html#FindingCanonicalId">Finding
  /// Your Account Canonical User ID.</a>
  final String? id;

  Owner({
    this.id,
  });

  factory Owner.fromJson(Map<String, dynamic> json) {
    return Owner(
      id: json['id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    return {
      if (id != null) 'id': id,
    };
  }
}

/// Contains information on the server side encryption method used in the S3
/// bucket. See <a
/// href="https://docs.aws.amazon.com/AmazonS3/latest/dev/serv-side-encryption.html">S3
/// Server-Side Encryption</a> for more information.
///
/// @nodoc
class DefaultServerSideEncryption {
  /// The type of encryption used for objects within the S3 bucket.
  final String? encryptionType;

  /// The Amazon Resource Name (ARN) of the KMS encryption key. Only available if
  /// the bucket <code>EncryptionType</code> is <code>aws:kms</code>.
  final String? kmsMasterKeyArn;

  DefaultServerSideEncryption({
    this.encryptionType,
    this.kmsMasterKeyArn,
  });

  factory DefaultServerSideEncryption.fromJson(Map<String, dynamic> json) {
    return DefaultServerSideEncryption(
      encryptionType: json['encryptionType'] as String?,
      kmsMasterKeyArn: json['kmsMasterKeyArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final encryptionType = this.encryptionType;
    final kmsMasterKeyArn = this.kmsMasterKeyArn;
    return {
      if (encryptionType != null) 'encryptionType': encryptionType,
      if (kmsMasterKeyArn != null) 'kmsMasterKeyArn': kmsMasterKeyArn,
    };
  }
}

/// Describes the public access policies that apply to the S3 bucket.
///
/// @nodoc
class PublicAccess {
  /// Describes the effective permission on this bucket after factoring all
  /// attached policies.
  final String? effectivePermission;

  /// Contains information about how permissions are configured for the S3 bucket.
  final PermissionConfiguration? permissionConfiguration;

  PublicAccess({
    this.effectivePermission,
    this.permissionConfiguration,
  });

  factory PublicAccess.fromJson(Map<String, dynamic> json) {
    return PublicAccess(
      effectivePermission: json['effectivePermission'] as String?,
      permissionConfiguration: json['permissionConfiguration'] != null
          ? PermissionConfiguration.fromJson(
              json['permissionConfiguration'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final effectivePermission = this.effectivePermission;
    final permissionConfiguration = this.permissionConfiguration;
    return {
      if (effectivePermission != null)
        'effectivePermission': effectivePermission,
      if (permissionConfiguration != null)
        'permissionConfiguration': permissionConfiguration,
    };
  }
}

/// Information about the S3 object that was scanned
///
/// @nodoc
class S3ObjectDetail {
  /// The entity tag is a hash of the S3 object. The ETag reflects changes only to
  /// the contents of an object, and not its metadata.
  final String? eTag;

  /// Hash of the threat detected in this finding.
  final String? hash;

  /// Key of the S3 object.
  final String? key;

  /// Amazon Resource Name (ARN) of the S3 object.
  final String? objectArn;

  /// Version ID of the object.
  final String? versionId;

  S3ObjectDetail({
    this.eTag,
    this.hash,
    this.key,
    this.objectArn,
    this.versionId,
  });

  factory S3ObjectDetail.fromJson(Map<String, dynamic> json) {
    return S3ObjectDetail(
      eTag: json['eTag'] as String?,
      hash: json['hash'] as String?,
      key: json['key'] as String?,
      objectArn: json['objectArn'] as String?,
      versionId: json['versionId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final eTag = this.eTag;
    final hash = this.hash;
    final key = this.key;
    final objectArn = this.objectArn;
    final versionId = this.versionId;
    return {
      if (eTag != null) 'eTag': eTag,
      if (hash != null) 'hash': hash,
      if (key != null) 'key': key,
      if (objectArn != null) 'objectArn': objectArn,
      if (versionId != null) 'versionId': versionId,
    };
  }
}

/// Contains information about how permissions are configured for the S3 bucket.
///
/// @nodoc
class PermissionConfiguration {
  /// Contains information about the account level permissions on the S3 bucket.
  final AccountLevelPermissions? accountLevelPermissions;

  /// Contains information about the bucket level permissions for the S3 bucket.
  final BucketLevelPermissions? bucketLevelPermissions;

  PermissionConfiguration({
    this.accountLevelPermissions,
    this.bucketLevelPermissions,
  });

  factory PermissionConfiguration.fromJson(Map<String, dynamic> json) {
    return PermissionConfiguration(
      accountLevelPermissions: json['accountLevelPermissions'] != null
          ? AccountLevelPermissions.fromJson(
              json['accountLevelPermissions'] as Map<String, dynamic>)
          : null,
      bucketLevelPermissions: json['bucketLevelPermissions'] != null
          ? BucketLevelPermissions.fromJson(
              json['bucketLevelPermissions'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final accountLevelPermissions = this.accountLevelPermissions;
    final bucketLevelPermissions = this.bucketLevelPermissions;
    return {
      if (accountLevelPermissions != null)
        'accountLevelPermissions': accountLevelPermissions,
      if (bucketLevelPermissions != null)
        'bucketLevelPermissions': bucketLevelPermissions,
    };
  }
}

/// Contains information about the bucket level permissions for the S3 bucket.
///
/// @nodoc
class BucketLevelPermissions {
  /// Contains information on how Access Control Policies are applied to the
  /// bucket.
  final AccessControlList? accessControlList;

  /// Contains information on which account level S3 Block Public Access settings
  /// are applied to the S3 bucket.
  final BlockPublicAccess? blockPublicAccess;

  /// Contains information on the bucket policies for the S3 bucket.
  final BucketPolicy? bucketPolicy;

  BucketLevelPermissions({
    this.accessControlList,
    this.blockPublicAccess,
    this.bucketPolicy,
  });

  factory BucketLevelPermissions.fromJson(Map<String, dynamic> json) {
    return BucketLevelPermissions(
      accessControlList: json['accessControlList'] != null
          ? AccessControlList.fromJson(
              json['accessControlList'] as Map<String, dynamic>)
          : null,
      blockPublicAccess: json['blockPublicAccess'] != null
          ? BlockPublicAccess.fromJson(
              json['blockPublicAccess'] as Map<String, dynamic>)
          : null,
      bucketPolicy: json['bucketPolicy'] != null
          ? BucketPolicy.fromJson(json['bucketPolicy'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final accessControlList = this.accessControlList;
    final blockPublicAccess = this.blockPublicAccess;
    final bucketPolicy = this.bucketPolicy;
    return {
      if (accessControlList != null) 'accessControlList': accessControlList,
      if (blockPublicAccess != null) 'blockPublicAccess': blockPublicAccess,
      if (bucketPolicy != null) 'bucketPolicy': bucketPolicy,
    };
  }
}

/// Contains information about the account level permissions on the S3 bucket.
///
/// @nodoc
class AccountLevelPermissions {
  /// Describes the S3 Block Public Access settings of the bucket's parent
  /// account.
  final BlockPublicAccess? blockPublicAccess;

  AccountLevelPermissions({
    this.blockPublicAccess,
  });

  factory AccountLevelPermissions.fromJson(Map<String, dynamic> json) {
    return AccountLevelPermissions(
      blockPublicAccess: json['blockPublicAccess'] != null
          ? BlockPublicAccess.fromJson(
              json['blockPublicAccess'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final blockPublicAccess = this.blockPublicAccess;
    return {
      if (blockPublicAccess != null) 'blockPublicAccess': blockPublicAccess,
    };
  }
}

/// Contains information on how the bucker owner's S3 Block Public Access
/// settings are being applied to the S3 bucket. See <a
/// href="https://docs.aws.amazon.com/AmazonS3/latest/dev/access-control-block-public-access.html">S3
/// Block Public Access</a> for more information.
///
/// @nodoc
class BlockPublicAccess {
  /// Indicates if S3 Block Public Access is set to <code>BlockPublicAcls</code>.
  final bool? blockPublicAcls;

  /// Indicates if S3 Block Public Access is set to
  /// <code>BlockPublicPolicy</code>.
  final bool? blockPublicPolicy;

  /// Indicates if S3 Block Public Access is set to <code>IgnorePublicAcls</code>.
  final bool? ignorePublicAcls;

  /// Indicates if S3 Block Public Access is set to
  /// <code>RestrictPublicBuckets</code>.
  final bool? restrictPublicBuckets;

  BlockPublicAccess({
    this.blockPublicAcls,
    this.blockPublicPolicy,
    this.ignorePublicAcls,
    this.restrictPublicBuckets,
  });

  factory BlockPublicAccess.fromJson(Map<String, dynamic> json) {
    return BlockPublicAccess(
      blockPublicAcls: json['blockPublicAcls'] as bool?,
      blockPublicPolicy: json['blockPublicPolicy'] as bool?,
      ignorePublicAcls: json['ignorePublicAcls'] as bool?,
      restrictPublicBuckets: json['restrictPublicBuckets'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final blockPublicAcls = this.blockPublicAcls;
    final blockPublicPolicy = this.blockPublicPolicy;
    final ignorePublicAcls = this.ignorePublicAcls;
    final restrictPublicBuckets = this.restrictPublicBuckets;
    return {
      if (blockPublicAcls != null) 'blockPublicAcls': blockPublicAcls,
      if (blockPublicPolicy != null) 'blockPublicPolicy': blockPublicPolicy,
      if (ignorePublicAcls != null) 'ignorePublicAcls': ignorePublicAcls,
      if (restrictPublicBuckets != null)
        'restrictPublicBuckets': restrictPublicBuckets,
    };
  }
}

/// Contains information on the current access control policies for the bucket.
///
/// @nodoc
class AccessControlList {
  /// A value that indicates whether public read access for the bucket is enabled
  /// through an Access Control List (ACL).
  final bool? allowsPublicReadAccess;

  /// A value that indicates whether public write access for the bucket is enabled
  /// through an Access Control List (ACL).
  final bool? allowsPublicWriteAccess;

  AccessControlList({
    this.allowsPublicReadAccess,
    this.allowsPublicWriteAccess,
  });

  factory AccessControlList.fromJson(Map<String, dynamic> json) {
    return AccessControlList(
      allowsPublicReadAccess: json['allowsPublicReadAccess'] as bool?,
      allowsPublicWriteAccess: json['allowsPublicWriteAccess'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final allowsPublicReadAccess = this.allowsPublicReadAccess;
    final allowsPublicWriteAccess = this.allowsPublicWriteAccess;
    return {
      if (allowsPublicReadAccess != null)
        'allowsPublicReadAccess': allowsPublicReadAccess,
      if (allowsPublicWriteAccess != null)
        'allowsPublicWriteAccess': allowsPublicWriteAccess,
    };
  }
}

/// Contains information on the current bucket policies for the S3 bucket.
///
/// @nodoc
class BucketPolicy {
  /// A value that indicates whether public read access for the bucket is enabled
  /// through a bucket policy.
  final bool? allowsPublicReadAccess;

  /// A value that indicates whether public write access for the bucket is enabled
  /// through a bucket policy.
  final bool? allowsPublicWriteAccess;

  BucketPolicy({
    this.allowsPublicReadAccess,
    this.allowsPublicWriteAccess,
  });

  factory BucketPolicy.fromJson(Map<String, dynamic> json) {
    return BucketPolicy(
      allowsPublicReadAccess: json['allowsPublicReadAccess'] as bool?,
      allowsPublicWriteAccess: json['allowsPublicWriteAccess'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final allowsPublicReadAccess = this.allowsPublicReadAccess;
    final allowsPublicWriteAccess = this.allowsPublicWriteAccess;
    return {
      if (allowsPublicReadAccess != null)
        'allowsPublicReadAccess': allowsPublicReadAccess,
      if (allowsPublicWriteAccess != null)
        'allowsPublicWriteAccess': allowsPublicWriteAccess,
    };
  }
}

/// @nodoc
class DetectorStatus {
  static const enabled = DetectorStatus._('ENABLED');
  static const disabled = DetectorStatus._('DISABLED');

  final String value;

  const DetectorStatus._(this.value);

  static const values = [enabled, disabled];

  static DetectorStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DetectorStatus._(value));

  @override
  bool operator ==(other) => other is DetectorStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about a GuardDuty feature.
///
/// Specifying both EKS Runtime Monitoring (<code>EKS_RUNTIME_MONITORING</code>)
/// and Runtime Monitoring (<code>RUNTIME_MONITORING</code>) will cause an
/// error. You can add only one of these two features because Runtime Monitoring
/// already includes the threat detection for Amazon EKS resources. For more
/// information, see <a
/// href="https://docs.aws.amazon.com/guardduty/latest/ug/runtime-monitoring.html">Runtime
/// Monitoring</a>.
///
/// @nodoc
class DetectorFeatureConfigurationResult {
  /// Additional configuration for a resource.
  final List<DetectorAdditionalConfigurationResult>? additionalConfiguration;

  /// Indicates the name of the feature that can be enabled for the detector.
  final DetectorFeatureResult? name;

  /// Indicates the status of the feature that is enabled for the detector.
  final FeatureStatus? status;

  /// The timestamp at which the feature object was updated.
  final DateTime? updatedAt;

  DetectorFeatureConfigurationResult({
    this.additionalConfiguration,
    this.name,
    this.status,
    this.updatedAt,
  });

  factory DetectorFeatureConfigurationResult.fromJson(
      Map<String, dynamic> json) {
    return DetectorFeatureConfigurationResult(
      additionalConfiguration: (json['additionalConfiguration'] as List?)
          ?.nonNulls
          .map((e) => DetectorAdditionalConfigurationResult.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      name: (json['name'] as String?)?.let(DetectorFeatureResult.fromString),
      status: (json['status'] as String?)?.let(FeatureStatus.fromString),
      updatedAt: timeStampFromJson(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final additionalConfiguration = this.additionalConfiguration;
    final name = this.name;
    final status = this.status;
    final updatedAt = this.updatedAt;
    return {
      if (additionalConfiguration != null)
        'additionalConfiguration': additionalConfiguration,
      if (name != null) 'name': name.value,
      if (status != null) 'status': status.value,
      if (updatedAt != null) 'updatedAt': unixTimestampToJson(updatedAt),
    };
  }
}

/// @nodoc
class DetectorFeatureResult {
  static const flowLogs = DetectorFeatureResult._('FLOW_LOGS');
  static const cloudTrail = DetectorFeatureResult._('CLOUD_TRAIL');
  static const dnsLogs = DetectorFeatureResult._('DNS_LOGS');
  static const s3DataEvents = DetectorFeatureResult._('S3_DATA_EVENTS');
  static const eksAuditLogs = DetectorFeatureResult._('EKS_AUDIT_LOGS');
  static const ebsMalwareProtection =
      DetectorFeatureResult._('EBS_MALWARE_PROTECTION');
  static const rdsLoginEvents = DetectorFeatureResult._('RDS_LOGIN_EVENTS');
  static const lambdaNetworkLogs =
      DetectorFeatureResult._('LAMBDA_NETWORK_LOGS');
  static const eksRuntimeMonitoring =
      DetectorFeatureResult._('EKS_RUNTIME_MONITORING');
  static const runtimeMonitoring =
      DetectorFeatureResult._('RUNTIME_MONITORING');
  static const aiProtection = DetectorFeatureResult._('AI_PROTECTION');
  static const aiAnalyst = DetectorFeatureResult._('AI_ANALYST');

  final String value;

  const DetectorFeatureResult._(this.value);

  static const values = [
    flowLogs,
    cloudTrail,
    dnsLogs,
    s3DataEvents,
    eksAuditLogs,
    ebsMalwareProtection,
    rdsLoginEvents,
    lambdaNetworkLogs,
    eksRuntimeMonitoring,
    runtimeMonitoring,
    aiProtection,
    aiAnalyst
  ];

  static DetectorFeatureResult fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DetectorFeatureResult._(value));

  @override
  bool operator ==(other) =>
      other is DetectorFeatureResult && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information about the additional configuration.
///
/// @nodoc
class DetectorAdditionalConfigurationResult {
  /// Name of the additional configuration.
  final FeatureAdditionalConfiguration? name;

  /// Status of the additional configuration.
  final FeatureStatus? status;

  /// The timestamp at which the additional configuration was last updated. This
  /// is in UTC format.
  final DateTime? updatedAt;

  DetectorAdditionalConfigurationResult({
    this.name,
    this.status,
    this.updatedAt,
  });

  factory DetectorAdditionalConfigurationResult.fromJson(
      Map<String, dynamic> json) {
    return DetectorAdditionalConfigurationResult(
      name: (json['name'] as String?)
          ?.let(FeatureAdditionalConfiguration.fromString),
      status: (json['status'] as String?)?.let(FeatureStatus.fromString),
      updatedAt: timeStampFromJson(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final status = this.status;
    final updatedAt = this.updatedAt;
    return {
      if (name != null) 'name': name.value,
      if (status != null) 'status': status.value,
      if (updatedAt != null) 'updatedAt': unixTimestampToJson(updatedAt),
    };
  }
}

/// Information about the coverage statistics for a resource.
///
/// @nodoc
class CoverageStatistics {
  /// Represents coverage statistics for EKS clusters aggregated by coverage
  /// status.
  final Map<CoverageStatus, int>? countByCoverageStatus;

  /// Represents coverage statistics for EKS clusters aggregated by resource type.
  final Map<ResourceType, int>? countByResourceType;

  CoverageStatistics({
    this.countByCoverageStatus,
    this.countByResourceType,
  });

  factory CoverageStatistics.fromJson(Map<String, dynamic> json) {
    return CoverageStatistics(
      countByCoverageStatus:
          (json['countByCoverageStatus'] as Map<String, dynamic>?)
              ?.map((k, e) => MapEntry(CoverageStatus.fromString(k), e as int)),
      countByResourceType:
          (json['countByResourceType'] as Map<String, dynamic>?)
              ?.map((k, e) => MapEntry(ResourceType.fromString(k), e as int)),
    );
  }

  Map<String, dynamic> toJson() {
    final countByCoverageStatus = this.countByCoverageStatus;
    final countByResourceType = this.countByResourceType;
    return {
      if (countByCoverageStatus != null)
        'countByCoverageStatus':
            countByCoverageStatus.map((k, e) => MapEntry(k.value, e)),
      if (countByResourceType != null)
        'countByResourceType':
            countByResourceType.map((k, e) => MapEntry(k.value, e)),
    };
  }
}

/// @nodoc
class CoverageStatisticsType {
  static const countByResourceType =
      CoverageStatisticsType._('COUNT_BY_RESOURCE_TYPE');
  static const countByCoverageStatus =
      CoverageStatisticsType._('COUNT_BY_COVERAGE_STATUS');

  final String value;

  const CoverageStatisticsType._(this.value);

  static const values = [countByResourceType, countByCoverageStatus];

  static CoverageStatisticsType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => CoverageStatisticsType._(value));

  @override
  bool operator ==(other) =>
      other is CoverageStatisticsType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the administrator account and invitation.
///
/// @nodoc
class Administrator {
  /// The ID of the account used as the administrator account.
  final String? accountId;

  /// The value that is used to validate the administrator account to the member
  /// account.
  final String? invitationId;

  /// The timestamp when the invitation was sent.
  final String? invitedAt;

  /// The status of the relationship between the administrator and member
  /// accounts.
  final String? relationshipStatus;

  Administrator({
    this.accountId,
    this.invitationId,
    this.invitedAt,
    this.relationshipStatus,
  });

  factory Administrator.fromJson(Map<String, dynamic> json) {
    return Administrator(
      accountId: json['accountId'] as String?,
      invitationId: json['invitationId'] as String?,
      invitedAt: json['invitedAt'] as String?,
      relationshipStatus: json['relationshipStatus'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accountId = this.accountId;
    final invitationId = this.invitationId;
    final invitedAt = this.invitedAt;
    final relationshipStatus = this.relationshipStatus;
    return {
      if (accountId != null) 'accountId': accountId,
      if (invitationId != null) 'invitationId': invitationId,
      if (invitedAt != null) 'invitedAt': invitedAt,
      if (relationshipStatus != null) 'relationshipStatus': relationshipStatus,
    };
  }
}

/// An object that contains information on which data sources are automatically
/// enabled for new members within the organization.
///
/// @nodoc
class OrganizationDataSourceConfigurationsResult {
  /// Describes whether S3 data event logs are enabled as a data source.
  final OrganizationS3LogsConfigurationResult s3Logs;

  /// Describes the configuration of Kubernetes data sources.
  final OrganizationKubernetesConfigurationResult? kubernetes;

  /// Describes the configuration of Malware Protection data source for an
  /// organization.
  final OrganizationMalwareProtectionConfigurationResult? malwareProtection;

  OrganizationDataSourceConfigurationsResult({
    required this.s3Logs,
    this.kubernetes,
    this.malwareProtection,
  });

  factory OrganizationDataSourceConfigurationsResult.fromJson(
      Map<String, dynamic> json) {
    return OrganizationDataSourceConfigurationsResult(
      s3Logs: OrganizationS3LogsConfigurationResult.fromJson(
          (json['s3Logs'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      kubernetes: json['kubernetes'] != null
          ? OrganizationKubernetesConfigurationResult.fromJson(
              json['kubernetes'] as Map<String, dynamic>)
          : null,
      malwareProtection: json['malwareProtection'] != null
          ? OrganizationMalwareProtectionConfigurationResult.fromJson(
              json['malwareProtection'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final s3Logs = this.s3Logs;
    final kubernetes = this.kubernetes;
    final malwareProtection = this.malwareProtection;
    return {
      's3Logs': s3Logs,
      if (kubernetes != null) 'kubernetes': kubernetes,
      if (malwareProtection != null) 'malwareProtection': malwareProtection,
    };
  }
}

/// A list of features which will be configured for the organization.
///
/// @nodoc
class OrganizationFeatureConfigurationResult {
  /// The additional configuration that is configured for the member accounts
  /// within the organization.
  final List<OrganizationAdditionalConfigurationResult>?
      additionalConfiguration;

  /// Describes the status of the feature that is configured for the member
  /// accounts within the organization.
  ///
  /// <ul>
  /// <li>
  /// <code>NEW</code>: Indicates that when a new account joins the organization,
  /// they will have the feature enabled automatically.
  /// </li>
  /// <li>
  /// <code>ALL</code>: Indicates that all accounts in the organization have the
  /// feature enabled automatically. This includes <code>NEW</code> accounts that
  /// join the organization and accounts that may have been suspended or removed
  /// from the organization in GuardDuty.
  /// </li>
  /// <li>
  /// <code>NONE</code>: Indicates that the feature will not be automatically
  /// enabled for any account in the organization. In this case, each account will
  /// be managed individually by the administrator.
  /// </li>
  /// </ul>
  final OrgFeatureStatus? autoEnable;

  /// The name of the feature that is configured for the member accounts within
  /// the organization.
  final OrgFeature? name;

  OrganizationFeatureConfigurationResult({
    this.additionalConfiguration,
    this.autoEnable,
    this.name,
  });

  factory OrganizationFeatureConfigurationResult.fromJson(
      Map<String, dynamic> json) {
    return OrganizationFeatureConfigurationResult(
      additionalConfiguration: (json['additionalConfiguration'] as List?)
          ?.nonNulls
          .map((e) => OrganizationAdditionalConfigurationResult.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      autoEnable:
          (json['autoEnable'] as String?)?.let(OrgFeatureStatus.fromString),
      name: (json['name'] as String?)?.let(OrgFeature.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final additionalConfiguration = this.additionalConfiguration;
    final autoEnable = this.autoEnable;
    final name = this.name;
    return {
      if (additionalConfiguration != null)
        'additionalConfiguration': additionalConfiguration,
      if (autoEnable != null) 'autoEnable': autoEnable.value,
      if (name != null) 'name': name.value,
    };
  }
}

/// A list of additional configuration which will be configured for the
/// organization.
///
/// @nodoc
class OrganizationAdditionalConfigurationResult {
  /// Describes the status of the additional configuration that is configured for
  /// the member accounts within the organization. One of the following values is
  /// the status for the entire organization:
  ///
  /// <ul>
  /// <li>
  /// <code>NEW</code>: Indicates that when a new account joins the organization,
  /// they will have the additional configuration enabled automatically.
  /// </li>
  /// <li>
  /// <code>ALL</code>: Indicates that all accounts in the organization have the
  /// additional configuration enabled automatically. This includes
  /// <code>NEW</code> accounts that join the organization and accounts that may
  /// have been suspended or removed from the organization in GuardDuty.
  ///
  /// It may take up to 24 hours to update the configuration for all the member
  /// accounts.
  /// </li>
  /// <li>
  /// <code>NONE</code>: Indicates that the additional configuration will not be
  /// automatically enabled for any account in the organization. The administrator
  /// must manage the additional configuration for each account individually.
  /// </li>
  /// </ul>
  final OrgFeatureStatus? autoEnable;

  /// The name of the additional configuration that is configured for the member
  /// accounts within the organization. These values are applicable to only
  /// Runtime Monitoring protection plan.
  final OrgFeatureAdditionalConfiguration? name;

  OrganizationAdditionalConfigurationResult({
    this.autoEnable,
    this.name,
  });

  factory OrganizationAdditionalConfigurationResult.fromJson(
      Map<String, dynamic> json) {
    return OrganizationAdditionalConfigurationResult(
      autoEnable:
          (json['autoEnable'] as String?)?.let(OrgFeatureStatus.fromString),
      name: (json['name'] as String?)
          ?.let(OrgFeatureAdditionalConfiguration.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final autoEnable = this.autoEnable;
    final name = this.name;
    return {
      if (autoEnable != null) 'autoEnable': autoEnable.value,
      if (name != null) 'name': name.value,
    };
  }
}

/// The current configuration of S3 data event logs as a data source for the
/// organization.
///
/// @nodoc
class OrganizationS3LogsConfigurationResult {
  /// A value that describes whether S3 data event logs are automatically enabled
  /// for new members of the organization.
  final bool autoEnable;

  OrganizationS3LogsConfigurationResult({
    required this.autoEnable,
  });

  factory OrganizationS3LogsConfigurationResult.fromJson(
      Map<String, dynamic> json) {
    return OrganizationS3LogsConfigurationResult(
      autoEnable: (json['autoEnable'] as bool?) ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    final autoEnable = this.autoEnable;
    return {
      'autoEnable': autoEnable,
    };
  }
}

/// The current configuration of all Kubernetes data sources for the
/// organization.
///
/// @nodoc
class OrganizationKubernetesConfigurationResult {
  /// The current configuration of Kubernetes audit logs as a data source for the
  /// organization.
  final OrganizationKubernetesAuditLogsConfigurationResult auditLogs;

  OrganizationKubernetesConfigurationResult({
    required this.auditLogs,
  });

  factory OrganizationKubernetesConfigurationResult.fromJson(
      Map<String, dynamic> json) {
    return OrganizationKubernetesConfigurationResult(
      auditLogs: OrganizationKubernetesAuditLogsConfigurationResult.fromJson(
          (json['auditLogs'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final auditLogs = this.auditLogs;
    return {
      'auditLogs': auditLogs,
    };
  }
}

/// An object that contains information on the status of all Malware Protection
/// data source for an organization.
///
/// @nodoc
class OrganizationMalwareProtectionConfigurationResult {
  /// Describes the configuration for scanning EC2 instances with findings for an
  /// organization.
  final OrganizationScanEc2InstanceWithFindingsResult?
      scanEc2InstanceWithFindings;

  OrganizationMalwareProtectionConfigurationResult({
    this.scanEc2InstanceWithFindings,
  });

  factory OrganizationMalwareProtectionConfigurationResult.fromJson(
      Map<String, dynamic> json) {
    return OrganizationMalwareProtectionConfigurationResult(
      scanEc2InstanceWithFindings: json['scanEc2InstanceWithFindings'] != null
          ? OrganizationScanEc2InstanceWithFindingsResult.fromJson(
              json['scanEc2InstanceWithFindings'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final scanEc2InstanceWithFindings = this.scanEc2InstanceWithFindings;
    return {
      if (scanEc2InstanceWithFindings != null)
        'scanEc2InstanceWithFindings': scanEc2InstanceWithFindings,
    };
  }
}

/// An object that contains information on the status of scanning EC2 instances
/// with findings for an organization.
///
/// @nodoc
class OrganizationScanEc2InstanceWithFindingsResult {
  /// Describes the configuration for scanning EBS volumes for an organization.
  final OrganizationEbsVolumesResult? ebsVolumes;

  OrganizationScanEc2InstanceWithFindingsResult({
    this.ebsVolumes,
  });

  factory OrganizationScanEc2InstanceWithFindingsResult.fromJson(
      Map<String, dynamic> json) {
    return OrganizationScanEc2InstanceWithFindingsResult(
      ebsVolumes: json['ebsVolumes'] != null
          ? OrganizationEbsVolumesResult.fromJson(
              json['ebsVolumes'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final ebsVolumes = this.ebsVolumes;
    return {
      if (ebsVolumes != null) 'ebsVolumes': ebsVolumes,
    };
  }
}

/// An object that contains information on the status of whether EBS volumes
/// scanning will be enabled as a data source for an organization.
///
/// @nodoc
class OrganizationEbsVolumesResult {
  /// An object that contains the status of whether scanning EBS volumes should be
  /// auto-enabled for new members joining the organization.
  final bool? autoEnable;

  OrganizationEbsVolumesResult({
    this.autoEnable,
  });

  factory OrganizationEbsVolumesResult.fromJson(Map<String, dynamic> json) {
    return OrganizationEbsVolumesResult(
      autoEnable: json['autoEnable'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final autoEnable = this.autoEnable;
    return {
      if (autoEnable != null) 'autoEnable': autoEnable,
    };
  }
}

/// The current configuration of Kubernetes audit logs as a data source for the
/// organization.
///
/// @nodoc
class OrganizationKubernetesAuditLogsConfigurationResult {
  /// Whether Kubernetes audit logs data source should be auto-enabled for new
  /// members joining the organization.
  final bool autoEnable;

  OrganizationKubernetesAuditLogsConfigurationResult({
    required this.autoEnable,
  });

  factory OrganizationKubernetesAuditLogsConfigurationResult.fromJson(
      Map<String, dynamic> json) {
    return OrganizationKubernetesAuditLogsConfigurationResult(
      autoEnable: (json['autoEnable'] as bool?) ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    final autoEnable = this.autoEnable;
    return {
      'autoEnable': autoEnable,
    };
  }
}

/// Contains information about malware scans associated with GuardDuty Malware
/// Protection for EC2.
///
/// @nodoc
class Scan {
  /// The ID for the account that belongs to the scan.
  final String? accountId;

  /// The unique detector ID of the administrator account that the request is
  /// associated with. If the account is an administrator, the
  /// <code>AdminDetectorId</code> will be the same as the one used for
  /// <code>DetectorId</code>.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the Settings
  /// page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  final String? adminDetectorId;

  /// List of volumes that were attached to the original instance to be scanned.
  final List<VolumeDetail>? attachedVolumes;

  /// The unique ID of the detector that is associated with the request.
  ///
  /// To find the <code>detectorId</code> in the current Region, see the Settings
  /// page in the GuardDuty console, or run the <a
  /// href="https://docs.aws.amazon.com/guardduty/latest/APIReference/API_ListDetectors.html">ListDetectors</a>
  /// API.
  final String? detectorId;

  /// Represents the reason for <code>FAILED</code> scan status.
  final String? failureReason;

  /// Represents the number of files that were scanned.
  final int? fileCount;

  /// Represents the resources that were scanned in the scan entry.
  final ResourceDetails? resourceDetails;

  /// The timestamp of when the scan was finished.
  final DateTime? scanEndTime;

  /// The unique scan ID associated with a scan entry.
  final String? scanId;

  /// Represents the result of the scan.
  final ScanResultDetails? scanResultDetails;

  /// The timestamp of when the scan was triggered.
  final DateTime? scanStartTime;

  /// An enum value representing possible scan statuses.
  final ScanStatus? scanStatus;

  /// Specifies the scan type that invoked the malware scan.
  final ScanType? scanType;

  /// Represents total bytes that were scanned.
  final int? totalBytes;

  /// Specifies the reason why the scan was initiated.
  final TriggerDetails? triggerDetails;

  Scan({
    this.accountId,
    this.adminDetectorId,
    this.attachedVolumes,
    this.detectorId,
    this.failureReason,
    this.fileCount,
    this.resourceDetails,
    this.scanEndTime,
    this.scanId,
    this.scanResultDetails,
    this.scanStartTime,
    this.scanStatus,
    this.scanType,
    this.totalBytes,
    this.triggerDetails,
  });

  factory Scan.fromJson(Map<String, dynamic> json) {
    return Scan(
      accountId: json['accountId'] as String?,
      adminDetectorId: json['adminDetectorId'] as String?,
      attachedVolumes: (json['attachedVolumes'] as List?)
          ?.nonNulls
          .map((e) => VolumeDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
      detectorId: json['detectorId'] as String?,
      failureReason: json['failureReason'] as String?,
      fileCount: json['fileCount'] as int?,
      resourceDetails: json['resourceDetails'] != null
          ? ResourceDetails.fromJson(
              json['resourceDetails'] as Map<String, dynamic>)
          : null,
      scanEndTime: timeStampFromJson(json['scanEndTime']),
      scanId: json['scanId'] as String?,
      scanResultDetails: json['scanResultDetails'] != null
          ? ScanResultDetails.fromJson(
              json['scanResultDetails'] as Map<String, dynamic>)
          : null,
      scanStartTime: timeStampFromJson(json['scanStartTime']),
      scanStatus: (json['scanStatus'] as String?)?.let(ScanStatus.fromString),
      scanType: (json['scanType'] as String?)?.let(ScanType.fromString),
      totalBytes: json['totalBytes'] as int?,
      triggerDetails: json['triggerDetails'] != null
          ? TriggerDetails.fromJson(
              json['triggerDetails'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final accountId = this.accountId;
    final adminDetectorId = this.adminDetectorId;
    final attachedVolumes = this.attachedVolumes;
    final detectorId = this.detectorId;
    final failureReason = this.failureReason;
    final fileCount = this.fileCount;
    final resourceDetails = this.resourceDetails;
    final scanEndTime = this.scanEndTime;
    final scanId = this.scanId;
    final scanResultDetails = this.scanResultDetails;
    final scanStartTime = this.scanStartTime;
    final scanStatus = this.scanStatus;
    final scanType = this.scanType;
    final totalBytes = this.totalBytes;
    final triggerDetails = this.triggerDetails;
    return {
      if (accountId != null) 'accountId': accountId,
      if (adminDetectorId != null) 'adminDetectorId': adminDetectorId,
      if (attachedVolumes != null) 'attachedVolumes': attachedVolumes,
      if (detectorId != null) 'detectorId': detectorId,
      if (failureReason != null) 'failureReason': failureReason,
      if (fileCount != null) 'fileCount': fileCount,
      if (resourceDetails != null) 'resourceDetails': resourceDetails,
      if (scanEndTime != null) 'scanEndTime': unixTimestampToJson(scanEndTime),
      if (scanId != null) 'scanId': scanId,
      if (scanResultDetails != null) 'scanResultDetails': scanResultDetails,
      if (scanStartTime != null)
        'scanStartTime': unixTimestampToJson(scanStartTime),
      if (scanStatus != null) 'scanStatus': scanStatus.value,
      if (scanType != null) 'scanType': scanType.value,
      if (totalBytes != null) 'totalBytes': totalBytes,
      if (triggerDetails != null) 'triggerDetails': triggerDetails,
    };
  }
}

/// @nodoc
class ScanStatus {
  static const running = ScanStatus._('RUNNING');
  static const completed = ScanStatus._('COMPLETED');
  static const failed = ScanStatus._('FAILED');
  static const skipped = ScanStatus._('SKIPPED');

  final String value;

  const ScanStatus._(this.value);

  static const values = [running, completed, failed, skipped];

  static ScanStatus fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ScanStatus._(value));

  @override
  bool operator ==(other) => other is ScanStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Represents the resources that were scanned in the scan entry.
///
/// @nodoc
class ResourceDetails {
  /// Instance ARN that was scanned in the scan entry.
  final String? instanceArn;

  ResourceDetails({
    this.instanceArn,
  });

  factory ResourceDetails.fromJson(Map<String, dynamic> json) {
    return ResourceDetails(
      instanceArn: json['instanceArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final instanceArn = this.instanceArn;
    return {
      if (instanceArn != null) 'instanceArn': instanceArn,
    };
  }
}

/// Represents the result of the scan.
///
/// @nodoc
class ScanResultDetails {
  /// An enum value representing possible scan results.
  final ScanResult? scanResult;

  ScanResultDetails({
    this.scanResult,
  });

  factory ScanResultDetails.fromJson(Map<String, dynamic> json) {
    return ScanResultDetails(
      scanResult: (json['scanResult'] as String?)?.let(ScanResult.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final scanResult = this.scanResult;
    return {
      if (scanResult != null) 'scanResult': scanResult.value,
    };
  }
}

/// @nodoc
class ScanResult {
  static const clean = ScanResult._('CLEAN');
  static const infected = ScanResult._('INFECTED');

  final String value;

  const ScanResult._(this.value);

  static const values = [clean, infected];

  static ScanResult fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ScanResult._(value));

  @override
  bool operator ==(other) => other is ScanResult && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Represents the criteria to be used in the filter for describing scan
/// entries.
///
/// @nodoc
class FilterCriteria {
  /// Represents a condition that when matched will be added to the response of
  /// the operation.
  final List<FilterCriterion>? filterCriterion;

  FilterCriteria({
    this.filterCriterion,
  });

  Map<String, dynamic> toJson() {
    final filterCriterion = this.filterCriterion;
    return {
      if (filterCriterion != null) 'filterCriterion': filterCriterion,
    };
  }
}

/// Represents a condition that when matched will be added to the response of
/// the operation. Irrespective of using any filter criteria, an administrator
/// account can view the scan entries for all of its member accounts. However,
/// each member account can view the scan entries only for their own account.
///
/// @nodoc
class FilterCriterion {
  /// An enum value representing possible scan properties to match with given scan
  /// entries.
  final CriterionKey? criterionKey;

  /// Contains information about the condition.
  final FilterCondition? filterCondition;

  FilterCriterion({
    this.criterionKey,
    this.filterCondition,
  });

  Map<String, dynamic> toJson() {
    final criterionKey = this.criterionKey;
    final filterCondition = this.filterCondition;
    return {
      if (criterionKey != null) 'criterionKey': criterionKey.value,
      if (filterCondition != null) 'filterCondition': filterCondition,
    };
  }
}

/// @nodoc
class CriterionKey {
  static const ec2InstanceArn = CriterionKey._('EC2_INSTANCE_ARN');
  static const scanId = CriterionKey._('SCAN_ID');
  static const accountId = CriterionKey._('ACCOUNT_ID');
  static const guarddutyFindingId = CriterionKey._('GUARDDUTY_FINDING_ID');
  static const scanStartTime = CriterionKey._('SCAN_START_TIME');
  static const scanStatus = CriterionKey._('SCAN_STATUS');
  static const scanType = CriterionKey._('SCAN_TYPE');

  final String value;

  const CriterionKey._(this.value);

  static const values = [
    ec2InstanceArn,
    scanId,
    accountId,
    guarddutyFindingId,
    scanStartTime,
    scanStatus,
    scanType
  ];

  static CriterionKey fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => CriterionKey._(value));

  @override
  bool operator ==(other) => other is CriterionKey && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the account.
///
/// @nodoc
class AccountDetail {
  /// The member account ID.
  final String accountId;

  /// The email address of the member account. The following list includes the
  /// rules for a valid email address:
  ///
  /// <ul>
  /// <li>
  /// The email address must be a minimum of 6 and a maximum of 64 characters
  /// long.
  /// </li>
  /// <li>
  /// All characters must be 7-bit ASCII characters.
  /// </li>
  /// <li>
  /// There must be one and only one @ symbol, which separates the local name from
  /// the domain name.
  /// </li>
  /// <li>
  /// The local name can't contain any of the following characters:
  ///
  /// whitespace, " ' ( ) &lt; &gt; \[ \] : ' , \ | % &amp;
  /// </li>
  /// <li>
  /// The local name can't begin with a dot (.).
  /// </li>
  /// <li>
  /// The domain name can consist of only the characters \[a-z\], \[A-Z\],
  /// \[0-9\], hyphen (-), or dot (.).
  /// </li>
  /// <li>
  /// The domain name can't begin or end with a dot (.) or hyphen (-).
  /// </li>
  /// <li>
  /// The domain name must contain at least one dot.
  /// </li>
  /// </ul>
  final String email;

  AccountDetail({
    required this.accountId,
    required this.email,
  });

  Map<String, dynamic> toJson() {
    final accountId = this.accountId;
    final email = this.email;
    return {
      'accountId': accountId,
      'email': email,
    };
  }
}

/// Specifies the names of the data sources that couldn't be enabled.
///
/// @nodoc
class UnprocessedDataSourcesResult {
  final MalwareProtectionConfigurationResult? malwareProtection;

  UnprocessedDataSourcesResult({
    this.malwareProtection,
  });

  factory UnprocessedDataSourcesResult.fromJson(Map<String, dynamic> json) {
    return UnprocessedDataSourcesResult(
      malwareProtection: json['malwareProtection'] != null
          ? MalwareProtectionConfigurationResult.fromJson(
              json['malwareProtection'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final malwareProtection = this.malwareProtection;
    return {
      if (malwareProtection != null) 'malwareProtection': malwareProtection,
    };
  }
}

/// @nodoc
class AccessDeniedException extends _s.GenericAwsException {
  AccessDeniedException({String? type, String? message})
      : super(type: type, code: 'AccessDeniedException', message: message);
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
class InternalServerErrorException extends _s.GenericAwsException {
  InternalServerErrorException({String? type, String? message})
      : super(
            type: type, code: 'InternalServerErrorException', message: message);
}

/// @nodoc
class ResourceNotFoundException extends _s.GenericAwsException {
  ResourceNotFoundException({String? type, String? message})
      : super(type: type, code: 'ResourceNotFoundException', message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'AccessDeniedException': (type, message) =>
      AccessDeniedException(type: type, message: message),
  'BadRequestException': (type, message) =>
      BadRequestException(type: type, message: message),
  'ConflictException': (type, message) =>
      ConflictException(type: type, message: message),
  'InternalServerErrorException': (type, message) =>
      InternalServerErrorException(type: type, message: message),
  'ResourceNotFoundException': (type, message) =>
      ResourceNotFoundException(type: type, message: message),
};
