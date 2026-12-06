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

import 'v2015_02_01.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// Amazon Elastic File System (Amazon EFS) provides simple, scalable file
/// storage for use with Amazon EC2 Linux and Mac instances in the Amazon Web
/// Services Cloud. With Amazon EFS, storage capacity is elastic, growing and
/// shrinking automatically as you add and remove files, so that your
/// applications have the storage they need, when they need it. For more
/// information, see the <a
/// href="https://docs.aws.amazon.com/efs/latest/ug/api-reference.html">Amazon
/// Elastic File System API Reference</a> and the <a
/// href="https://docs.aws.amazon.com/efs/latest/ug/whatisefs.html">Amazon
/// Elastic File System User Guide</a>.
class Efs {
  final _s.RestJsonProtocol _protocol;
  factory Efs({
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
      endpointPrefix: 'elasticfilesystem',
    );
    return Efs._(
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
  Efs._({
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

  /// Creates an EFS access point. An access point is an application-specific
  /// view into an EFS file system that applies an operating system user and
  /// group, and a file system path, to any file system request made through the
  /// access point. The operating system user and group override any identity
  /// information provided by the NFS client. The file system path is exposed as
  /// the access point's root directory. Applications using the access point can
  /// only access data in the application's own directory and any
  /// subdirectories. A file system can have a maximum of 10,000 access points
  /// unless you request an increase. To learn more, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/efs-access-points.html">Mounting
  /// a file system using EFS access points</a>.
  /// <note>
  /// If multiple requests to create access points on the same file system are
  /// sent in quick succession, and the file system is near the limit of access
  /// points, you may experience a throttling response for these requests. This
  /// is to ensure that the file system does not exceed the stated access point
  /// limit.
  /// </note>
  /// This operation requires permissions for the
  /// <code>elasticfilesystem:CreateAccessPoint</code> action.
  ///
  /// Access points can be tagged on creation. If tags are specified in the
  /// creation action, IAM performs additional authorization on the
  /// <code>elasticfilesystem:TagResource</code> action to verify if users have
  /// permissions to create tags. Therefore, you must grant explicit permissions
  /// to use the <code>elasticfilesystem:TagResource</code> action. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/using-tags-efs.html#supported-iam-actions-tagging.html">Granting
  /// permissions to tag resources during creation</a>.
  ///
  /// May throw [AccessPointAlreadyExists].
  /// May throw [AccessPointLimitExceeded].
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [IncorrectFileSystemLifeCycleState].
  /// May throw [InternalServerError].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [fileSystemId] :
  /// The ID of the EFS file system that the access point provides access to.
  ///
  /// Parameter [clientToken] :
  /// A string of up to 64 ASCII characters that Amazon EFS uses to ensure
  /// idempotent creation.
  ///
  /// Parameter [posixUser] :
  /// The operating system user and group applied to all file system requests
  /// made using the access point.
  ///
  /// Parameter [rootDirectory] :
  /// Specifies the directory on the EFS file system that the access point
  /// exposes as the root directory of your file system to NFS clients using the
  /// access point. The clients using the access point can only access the root
  /// directory and below. If the <code>RootDirectory</code> > <code>Path</code>
  /// specified does not exist, Amazon EFS creates it and applies the
  /// <code>CreationInfo</code> settings when a client connects to an access
  /// point. When specifying a <code>RootDirectory</code>, you must provide the
  /// <code>Path</code>, and the <code>CreationInfo</code>.
  ///
  /// Amazon EFS creates a root directory only if you have provided the
  /// CreationInfo: OwnUid, OwnGID, and permissions for the directory. If you do
  /// not provide this information, Amazon EFS does not create the root
  /// directory. If the root directory does not exist, attempts to mount using
  /// the access point will fail.
  ///
  /// Parameter [tags] :
  /// Creates tags associated with the access point. Each tag is a key-value
  /// pair, each key must be unique. For more information, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html">Tagging
  /// Amazon Web Services resources</a> in the <i>Amazon Web Services General
  /// Reference Guide</i>.
  Future<AccessPointDescription> createAccessPoint({
    required String fileSystemId,
    String? clientToken,
    PosixUser? posixUser,
    RootDirectory? rootDirectory,
    List<Tag>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'FileSystemId': fileSystemId,
      'ClientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (posixUser != null) 'PosixUser': posixUser,
      if (rootDirectory != null) 'RootDirectory': rootDirectory,
      if (tags != null) 'Tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/2015-02-01/access-points',
      exceptionFnMap: _exceptionFns,
    );
    return AccessPointDescription.fromJson(response);
  }

  /// Creates a new, empty file system. The operation requires a creation token
  /// in the request that Amazon EFS uses to ensure idempotent creation (calling
  /// the operation with same creation token has no effect). If a file system
  /// does not currently exist that is owned by the caller's Amazon Web Services
  /// account with the specified creation token, this operation does the
  /// following:
  ///
  /// <ul>
  /// <li>
  /// Creates a new, empty file system. The file system will have an Amazon EFS
  /// assigned ID, and an initial lifecycle state <code>creating</code>.
  /// </li>
  /// <li>
  /// Returns with the description of the created file system.
  /// </li>
  /// </ul>
  /// Otherwise, this operation returns a <code>FileSystemAlreadyExists</code>
  /// error with the ID of the existing file system.
  /// <note>
  /// For basic use cases, you can use a randomly generated UUID for the
  /// creation token.
  /// </note>
  /// The idempotent operation allows you to retry a
  /// <code>CreateFileSystem</code> call without risk of creating an extra file
  /// system. This can happen when an initial call fails in a way that leaves it
  /// uncertain whether or not a file system was actually created. An example
  /// might be that a transport level timeout occurred or your connection was
  /// reset. As long as you use the same creation token, if the initial call had
  /// succeeded in creating a file system, the client can learn of its existence
  /// from the <code>FileSystemAlreadyExists</code> error.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/creating-using-create-fs.html#creating-using-create-fs-part1">Creating
  /// a file system</a> in the <i>Amazon EFS User Guide</i>.
  /// <note>
  /// The <code>CreateFileSystem</code> call returns while the file system's
  /// lifecycle state is still <code>creating</code>. You can check the file
  /// system creation status by calling the <a>DescribeFileSystems</a>
  /// operation, which among other things returns the file system state.
  /// </note>
  /// This operation accepts an optional <code>PerformanceMode</code> parameter
  /// that you choose for your file system. We recommend
  /// <code>generalPurpose</code> <code>PerformanceMode</code> for all file
  /// systems. The <code>maxIO</code> mode is a previous generation performance
  /// type that is designed for highly parallelized workloads that can tolerate
  /// higher latencies than the <code>generalPurpose</code> mode.
  /// <code>MaxIO</code> mode is not supported for One Zone file systems or file
  /// systems that use Elastic throughput.
  ///
  /// The <code>PerformanceMode</code> can't be changed after the file system
  /// has been created. For more information, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/performance.html#performancemodes.html">Amazon
  /// EFS performance modes</a>.
  ///
  /// You can set the throughput mode for the file system using the
  /// <code>ThroughputMode</code> parameter.
  ///
  /// After the file system is fully created, Amazon EFS sets its lifecycle
  /// state to <code>available</code>, at which point you can create one or more
  /// mount targets for the file system in your VPC. For more information, see
  /// <a>CreateMountTarget</a>. You mount your Amazon EFS file system on an EC2
  /// instances in your VPC by using the mount target. For more information, see
  /// <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/how-it-works.html">Amazon
  /// EFS: How it Works</a>.
  ///
  /// This operation requires permissions for the
  /// <code>elasticfilesystem:CreateFileSystem</code> action.
  ///
  /// File systems can be tagged on creation. If tags are specified in the
  /// creation action, IAM performs additional authorization on the
  /// <code>elasticfilesystem:TagResource</code> action to verify if users have
  /// permissions to create tags. Therefore, you must grant explicit permissions
  /// to use the <code>elasticfilesystem:TagResource</code> action. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/using-tags-efs.html#supported-iam-actions-tagging.html">Granting
  /// permissions to tag resources during creation</a>.
  ///
  /// May throw [BadRequest].
  /// May throw [FileSystemAlreadyExists].
  /// May throw [FileSystemLimitExceeded].
  /// May throw [InsufficientThroughputCapacity].
  /// May throw [InternalServerError].
  /// May throw [ThroughputLimitExceeded].
  /// May throw [UnsupportedAvailabilityZone].
  ///
  /// Parameter [availabilityZoneName] :
  /// For One Zone file systems, specify the Amazon Web Services Availability
  /// Zone in which to create the file system. Use the format
  /// <code>us-east-1a</code> to specify the Availability Zone. For more
  /// information about One Zone file systems, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/availability-durability.html#file-system-type">EFS
  /// file system types</a> in the <i>Amazon EFS User Guide</i>.
  /// <note>
  /// One Zone file systems are not available in all Availability Zones in
  /// Amazon Web Services Regions where Amazon EFS is available.
  /// </note>
  ///
  /// Parameter [backup] :
  /// Specifies whether automatic backups are enabled on the file system that
  /// you are creating. Set the value to <code>true</code> to enable automatic
  /// backups. If you are creating a One Zone file system, automatic backups are
  /// enabled by default. For more information, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/awsbackup.html#automatic-backups">Automatic
  /// backups</a> in the <i>Amazon EFS User Guide</i>.
  ///
  /// Default is <code>false</code>. However, if you specify an
  /// <code>AvailabilityZoneName</code>, the default is <code>true</code>.
  /// <note>
  /// Backup is not available in all Amazon Web Services Regions where Amazon
  /// EFS is available.
  /// </note>
  ///
  /// Parameter [creationToken] :
  /// A string of up to 64 ASCII characters. Amazon EFS uses this to ensure
  /// idempotent creation.
  ///
  /// Parameter [encrypted] :
  /// A Boolean value that, if true, creates an encrypted file system. When
  /// creating an encrypted file system, you have the option of specifying an
  /// existing Key Management Service key (KMS key). If you don't specify a KMS
  /// key, then the default KMS key for Amazon EFS,
  /// <code>/aws/elasticfilesystem</code>, is used to protect the encrypted file
  /// system.
  ///
  /// Parameter [kmsKeyId] :
  /// The ID of the KMS key that you want to use to protect the encrypted file
  /// system. This parameter is required only if you want to use a non-default
  /// KMS key. If this parameter is not specified, the default KMS key for
  /// Amazon EFS is used. You can specify a KMS key ID using the following
  /// formats:
  ///
  /// <ul>
  /// <li>
  /// Key ID - A unique identifier of the key, for example
  /// <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>.
  /// </li>
  /// <li>
  /// ARN - An Amazon Resource Name (ARN) for the key, for example
  /// <code>arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>.
  /// </li>
  /// <li>
  /// Key alias - A previously created display name for a key, for example
  /// <code>alias/projectKey1</code>.
  /// </li>
  /// <li>
  /// Key alias ARN - An ARN for a key alias, for example
  /// <code>arn:aws:kms:us-west-2:444455556666:alias/projectKey1</code>.
  /// </li>
  /// </ul>
  /// If you use <code>KmsKeyId</code>, you must set the
  /// <a>CreateFileSystemRequest$Encrypted</a> parameter to true.
  /// <important>
  /// EFS accepts only symmetric KMS keys. You cannot use asymmetric KMS keys
  /// with Amazon EFS file systems.
  /// </important>
  ///
  /// Parameter [performanceMode] :
  /// The performance mode of the file system. We recommend
  /// <code>generalPurpose</code> performance mode for all file systems. File
  /// systems using the <code>maxIO</code> performance mode can scale to higher
  /// levels of aggregate throughput and operations per second with a tradeoff
  /// of slightly higher latencies for most file operations. The performance
  /// mode can't be changed after the file system has been created. The
  /// <code>maxIO</code> mode is not supported on One Zone file systems.
  /// <important>
  /// Due to the higher per-operation latencies with Max I/O, we recommend using
  /// General Purpose performance mode for all file systems.
  /// </important>
  /// Default is <code>generalPurpose</code>.
  ///
  /// Parameter [provisionedThroughputInMibps] :
  /// The throughput, measured in mebibytes per second (MiBps), that you want to
  /// provision for a file system that you're creating. Required if
  /// <code>ThroughputMode</code> is set to <code>provisioned</code>. Valid
  /// values are 1-3414 MiBps, with the upper limit depending on Region. To
  /// increase this limit, contact Amazon Web Services Support. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/limits.html#soft-limits">Amazon
  /// EFS quotas that you can increase</a> in the <i>Amazon EFS User Guide</i>.
  ///
  /// Parameter [tags] :
  /// Use to create one or more tags associated with the file system. Each tag
  /// is a user-defined key-value pair. Name your file system on creation by
  /// including a <code>"Key":"Name","Value":"{value}"</code> key-value pair.
  /// Each key must be unique. For more information, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html">Tagging
  /// Amazon Web Services resources</a> in the <i>Amazon Web Services General
  /// Reference Guide</i>.
  ///
  /// Parameter [throughputMode] :
  /// Specifies the throughput mode for the file system. The mode can be
  /// <code>bursting</code>, <code>provisioned</code>, or <code>elastic</code>.
  /// If you set <code>ThroughputMode</code> to <code>provisioned</code>, you
  /// must also set a value for <code>ProvisionedThroughputInMibps</code>. After
  /// you create the file system, you can decrease your file system's
  /// Provisioned throughput or change between the throughput modes, with
  /// certain time restrictions. For more information, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/performance.html#provisioned-throughput">Specifying
  /// throughput with provisioned mode</a> in the <i>Amazon EFS User Guide</i>.
  ///
  /// Default is <code>bursting</code>.
  Future<FileSystemDescription> createFileSystem({
    String? availabilityZoneName,
    bool? backup,
    String? creationToken,
    bool? encrypted,
    String? kmsKeyId,
    PerformanceMode? performanceMode,
    double? provisionedThroughputInMibps,
    List<Tag>? tags,
    ThroughputMode? throughputMode,
  }) async {
    _s.validateNumRange(
      'provisionedThroughputInMibps',
      provisionedThroughputInMibps,
      1.0,
      1152921504606846976,
    );
    final $payload = <String, dynamic>{
      if (availabilityZoneName != null)
        'AvailabilityZoneName': availabilityZoneName,
      if (backup != null) 'Backup': backup,
      'CreationToken': creationToken ?? _s.generateIdempotencyToken(),
      if (encrypted != null) 'Encrypted': encrypted,
      if (kmsKeyId != null) 'KmsKeyId': kmsKeyId,
      if (performanceMode != null) 'PerformanceMode': performanceMode.value,
      if (provisionedThroughputInMibps != null)
        'ProvisionedThroughputInMibps':
            _s.encodeJsonDouble(provisionedThroughputInMibps),
      if (tags != null) 'Tags': tags,
      if (throughputMode != null) 'ThroughputMode': throughputMode.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/2015-02-01/file-systems',
      exceptionFnMap: _exceptionFns,
    );
    return FileSystemDescription.fromJson(response);
  }

  /// Creates a mount target for a file system. You can then mount the file
  /// system on EC2 instances by using the mount target.
  ///
  /// You can create one mount target in each Availability Zone in your VPC. All
  /// EC2 instances in a VPC within a given Availability Zone share a single
  /// mount target for a given file system. If you have multiple subnets in an
  /// Availability Zone, you create a mount target in one of the subnets. EC2
  /// instances do not need to be in the same subnet as the mount target in
  /// order to access their file system.
  ///
  /// You can create only one mount target for a One Zone file system. You must
  /// create that mount target in the same Availability Zone in which the file
  /// system is located. Use the <code>AvailabilityZoneName</code> and
  /// <code>AvailabiltyZoneId</code> properties in the
  /// <a>DescribeFileSystems</a> response object to get this information. Use
  /// the <code>subnetId</code> associated with the file system's Availability
  /// Zone when creating the mount target.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/how-it-works.html">Amazon
  /// EFS: How it Works</a>.
  ///
  /// To create a mount target for a file system, the file system's lifecycle
  /// state must be <code>available</code>. For more information, see
  /// <a>DescribeFileSystems</a>.
  ///
  /// In the request, provide the following:
  ///
  /// <ul>
  /// <li>
  /// The file system ID for which you are creating the mount target.
  /// </li>
  /// <li>
  /// A subnet ID, which determines the following:
  ///
  /// <ul>
  /// <li>
  /// The VPC in which Amazon EFS creates the mount target
  /// </li>
  /// <li>
  /// The Availability Zone in which Amazon EFS creates the mount target
  /// </li>
  /// <li>
  /// The IP address range from which Amazon EFS selects the IP address of the
  /// mount target (if you don't specify an IP address in the request)
  /// </li>
  /// </ul> </li>
  /// </ul>
  /// After creating the mount target, Amazon EFS returns a response that
  /// includes, a <code>MountTargetId</code> and an <code>IpAddress</code>. You
  /// use this IP address when mounting the file system in an EC2 instance. You
  /// can also use the mount target's DNS name when mounting the file system.
  /// The EC2 instance on which you mount the file system by using the mount
  /// target can resolve the mount target's DNS name to its IP address. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/how-it-works.html#how-it-works-implementation">How
  /// it Works: Implementation Overview</a>.
  ///
  /// Note that you can create mount targets for a file system in only one VPC,
  /// and there can be only one mount target per Availability Zone. That is, if
  /// the file system already has one or more mount targets created for it, the
  /// subnet specified in the request to add another mount target must meet the
  /// following requirements:
  ///
  /// <ul>
  /// <li>
  /// Must belong to the same VPC as the subnets of the existing mount targets
  /// </li>
  /// <li>
  /// Must not be in the same Availability Zone as any of the subnets of the
  /// existing mount targets
  /// </li>
  /// </ul>
  /// If the request satisfies the requirements, Amazon EFS does the following:
  ///
  /// <ul>
  /// <li>
  /// Creates a new mount target in the specified subnet.
  /// </li>
  /// <li>
  /// Also creates a new network interface in the subnet as follows:
  ///
  /// <ul>
  /// <li>
  /// If the request provides an <code>IpAddress</code>, Amazon EFS assigns that
  /// IP address to the network interface. Otherwise, Amazon EFS assigns a free
  /// address in the subnet (in the same way that the Amazon EC2
  /// <code>CreateNetworkInterface</code> call does when a request does not
  /// specify a primary private IP address).
  /// </li>
  /// <li>
  /// If the request provides <code>SecurityGroups</code>, this network
  /// interface is associated with those security groups. Otherwise, it belongs
  /// to the default security group for the subnet's VPC.
  /// </li>
  /// <li>
  /// Assigns the description <code>Mount target <i>fsmt-id</i> for file system
  /// <i>fs-id</i> </code> where <code> <i>fsmt-id</i> </code> is the mount
  /// target ID, and <code> <i>fs-id</i> </code> is the
  /// <code>FileSystemId</code>.
  /// </li>
  /// <li>
  /// Sets the <code>requesterManaged</code> property of the network interface
  /// to <code>true</code>, and the <code>requesterId</code> value to
  /// <code>EFS</code>.
  /// </li>
  /// </ul>
  /// Each Amazon EFS mount target has one corresponding requester-managed EC2
  /// network interface. After the network interface is created, Amazon EFS sets
  /// the <code>NetworkInterfaceId</code> field in the mount target's
  /// description to the network interface ID, and the <code>IpAddress</code>
  /// field to its address. If network interface creation fails, the entire
  /// <code>CreateMountTarget</code> operation fails.
  /// </li>
  /// </ul> <note>
  /// The <code>CreateMountTarget</code> call returns only after creating the
  /// network interface, but while the mount target state is still
  /// <code>creating</code>, you can check the mount target creation status by
  /// calling the <a>DescribeMountTargets</a> operation, which among other
  /// things returns the mount target state.
  /// </note>
  /// We recommend that you create a mount target in each of the Availability
  /// Zones. There are cost considerations for using a file system in an
  /// Availability Zone through a mount target created in another Availability
  /// Zone. For more information, see <a
  /// href="http://aws.amazon.com/efs/pricing/">Amazon EFS pricing</a>. In
  /// addition, by always using a mount target local to the instance's
  /// Availability Zone, you eliminate a partial failure scenario. If the
  /// Availability Zone in which your mount target is created goes down, then
  /// you can't access your file system through that mount target.
  ///
  /// This operation requires permissions for the following action on the file
  /// system:
  ///
  /// <ul>
  /// <li>
  /// <code>elasticfilesystem:CreateMountTarget</code>
  /// </li>
  /// </ul>
  /// This operation also requires permissions for the following Amazon EC2
  /// actions:
  ///
  /// <ul>
  /// <li>
  /// <code>ec2:DescribeSubnets</code>
  /// </li>
  /// <li>
  /// <code>ec2:DescribeNetworkInterfaces</code>
  /// </li>
  /// <li>
  /// <code>ec2:CreateNetworkInterface</code>
  /// </li>
  /// </ul>
  ///
  /// May throw [AvailabilityZonesMismatch].
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [IncorrectFileSystemLifeCycleState].
  /// May throw [InternalServerError].
  /// May throw [IpAddressInUse].
  /// May throw [MountTargetConflict].
  /// May throw [NetworkInterfaceLimitExceeded].
  /// May throw [NoFreeAddressesInSubnet].
  /// May throw [SecurityGroupLimitExceeded].
  /// May throw [SecurityGroupNotFound].
  /// May throw [SubnetNotFound].
  /// May throw [UnsupportedAvailabilityZone].
  ///
  /// Parameter [fileSystemId] :
  /// The ID of the file system for which to create the mount target.
  ///
  /// Parameter [subnetId] :
  /// The ID of the subnet to add the mount target in. For One Zone file
  /// systems, use the subnet that is associated with the file system's
  /// Availability Zone.
  ///
  /// Parameter [ipAddress] :
  /// If the IP address type for the mount target is IPv4, then specify the IPv4
  /// address within the address range of the specified subnet.
  ///
  /// Parameter [ipAddressType] :
  /// Specify the type of IP address of the mount target you are creating.
  /// Options are IPv4, dual stack, or IPv6. If you don’t specify an
  /// IpAddressType, then IPv4 is used.
  ///
  /// <ul>
  /// <li>
  /// IPV4_ONLY – Create mount target with IPv4 only subnet or dual-stack
  /// subnet.
  /// </li>
  /// <li>
  /// DUAL_STACK – Create mount target with dual-stack subnet.
  /// </li>
  /// <li>
  /// IPV6_ONLY – Create mount target with IPv6 only subnet.
  /// </li>
  /// </ul> <note>
  /// Creating IPv6 mount target only ENI in dual-stack subnet is not supported.
  /// </note>
  ///
  /// Parameter [ipv6Address] :
  /// If the IP address type for the mount target is IPv6, then specify the IPv6
  /// address within the address range of the specified subnet.
  ///
  /// Parameter [securityGroups] :
  /// VPC security group IDs, of the form <code>sg-xxxxxxxx</code>. These must
  /// be for the same VPC as the subnet specified. The maximum number of
  /// security groups depends on account quota. For more information, see <a
  /// href="https://docs.aws.amazon.com/vpc/latest/userguide/amazon-vpc-limits.html">Amazon
  /// VPC Quotas</a> in the <i>Amazon VPC User Guide</i> (see the <b>Security
  /// Groups</b> table).
  Future<MountTargetDescription> createMountTarget({
    required String fileSystemId,
    required String subnetId,
    String? ipAddress,
    IpAddressType? ipAddressType,
    String? ipv6Address,
    List<String>? securityGroups,
  }) async {
    final $payload = <String, dynamic>{
      'FileSystemId': fileSystemId,
      'SubnetId': subnetId,
      if (ipAddress != null) 'IpAddress': ipAddress,
      if (ipAddressType != null) 'IpAddressType': ipAddressType.value,
      if (ipv6Address != null) 'Ipv6Address': ipv6Address,
      if (securityGroups != null) 'SecurityGroups': securityGroups,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/2015-02-01/mount-targets',
      exceptionFnMap: _exceptionFns,
    );
    return MountTargetDescription.fromJson(response);
  }

  /// Creates a replication conﬁguration to either a new or existing EFS file
  /// system. For more information, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/efs-replication.html">Amazon
  /// EFS replication</a> in the <i>Amazon EFS User Guide</i>. The replication
  /// configuration specifies the following:
  ///
  /// <ul>
  /// <li>
  /// <b>Source file system</b> – The EFS file system that you want to
  /// replicate.
  /// </li>
  /// <li>
  /// <b>Destination file system</b> – The destination file system to which the
  /// source file system is replicated. There can only be one destination file
  /// system in a replication configuration.
  /// <note>
  /// A file system can be part of only one replication configuration.
  /// </note>
  /// The destination parameters for the replication configuration depend on
  /// whether you are replicating to a new file system or to an existing file
  /// system, and if you are replicating across Amazon Web Services accounts.
  /// See <a>DestinationToCreate</a> for more information.
  /// </li>
  /// </ul>
  /// This operation requires permissions for the
  /// <code>elasticfilesystem:CreateReplicationConfiguration</code> action.
  /// Additionally, other permissions are required depending on how you are
  /// replicating file systems. For more information, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/efs-replication.html#efs-replication-permissions">Required
  /// permissions for replication</a> in the <i>Amazon EFS User Guide</i>.
  ///
  /// May throw [BadRequest].
  /// May throw [ConflictException].
  /// May throw [FileSystemLimitExceeded].
  /// May throw [FileSystemNotFound].
  /// May throw [IncorrectFileSystemLifeCycleState].
  /// May throw [InsufficientThroughputCapacity].
  /// May throw [InternalServerError].
  /// May throw [ReplicationNotFound].
  /// May throw [ThroughputLimitExceeded].
  /// May throw [UnsupportedAvailabilityZone].
  /// May throw [ValidationException].
  ///
  /// Parameter [destinations] :
  /// An array of destination configuration objects. Only one destination
  /// configuration object is supported.
  ///
  /// Parameter [sourceFileSystemId] :
  /// Specifies the Amazon EFS file system that you want to replicate. This file
  /// system cannot already be a source or destination file system in another
  /// replication configuration.
  Future<ReplicationConfigurationDescription> createReplicationConfiguration({
    required List<DestinationToCreate> destinations,
    required String sourceFileSystemId,
  }) async {
    final $payload = <String, dynamic>{
      'Destinations': destinations,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/2015-02-01/file-systems/${Uri.encodeComponent(sourceFileSystemId)}/replication-configuration',
      exceptionFnMap: _exceptionFns,
    );
    return ReplicationConfigurationDescription.fromJson(response);
  }

  /// <note>
  /// DEPRECATED - <code>CreateTags</code> is deprecated and not maintained. To
  /// create tags for EFS resources, use the API action.
  /// </note>
  /// Creates or overwrites tags associated with a file system. Each tag is a
  /// key-value pair. If a tag key specified in the request already exists on
  /// the file system, this operation overwrites its value with the value
  /// provided in the request. If you add the <code>Name</code> tag to your file
  /// system, Amazon EFS returns it in the response to the
  /// <a>DescribeFileSystems</a> operation.
  ///
  /// This operation requires permission for the
  /// <code>elasticfilesystem:CreateTags</code> action.
  ///
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [InternalServerError].
  ///
  /// Parameter [fileSystemId] :
  /// The ID of the file system whose tags you want to modify (String). This
  /// operation modifies the tags only, not the file system.
  ///
  /// Parameter [tags] :
  /// An array of <code>Tag</code> objects to add. Each <code>Tag</code> object
  /// is a key-value pair.
  Future<void> createTags({
    required String fileSystemId,
    required List<Tag> tags,
  }) async {
    final $payload = <String, dynamic>{
      'Tags': tags,
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/2015-02-01/create-tags/${Uri.encodeComponent(fileSystemId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes the specified access point. After deletion is complete, new
  /// clients can no longer connect to the access points. Clients connected to
  /// the access point at the time of deletion will continue to function until
  /// they terminate their connection.
  ///
  /// This operation requires permissions for the
  /// <code>elasticfilesystem:DeleteAccessPoint</code> action.
  ///
  /// May throw [AccessPointNotFound].
  /// May throw [BadRequest].
  /// May throw [InternalServerError].
  ///
  /// Parameter [accessPointId] :
  /// The ID of the access point that you want to delete.
  Future<void> deleteAccessPoint({
    required String accessPointId,
  }) async {
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/2015-02-01/access-points/${Uri.encodeComponent(accessPointId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes a file system, permanently severing access to its contents. Upon
  /// return, the file system no longer exists and you can't access any contents
  /// of the deleted file system.
  ///
  /// You need to manually delete mount targets attached to a file system before
  /// you can delete an EFS file system. This step is performed for you when you
  /// use the Amazon Web Services console to delete a file system.
  /// <note>
  /// You cannot delete a file system that is part of an EFS replication
  /// configuration. You need to delete the replication configuration first.
  /// </note>
  /// You can't delete a file system that is in use. That is, if the file system
  /// has any mount targets, you must first delete them. For more information,
  /// see <a>DescribeMountTargets</a> and <a>DeleteMountTarget</a>.
  /// <note>
  /// The <code>DeleteFileSystem</code> call returns while the file system state
  /// is still <code>deleting</code>. You can check the file system deletion
  /// status by calling the <a>DescribeFileSystems</a> operation, which returns
  /// a list of file systems in your account. If you pass file system ID or
  /// creation token for the deleted file system, the <a>DescribeFileSystems</a>
  /// returns a <code>404 FileSystemNotFound</code> error.
  /// </note>
  /// This operation requires permissions for the
  /// <code>elasticfilesystem:DeleteFileSystem</code> action.
  ///
  /// May throw [BadRequest].
  /// May throw [FileSystemInUse].
  /// May throw [FileSystemNotFound].
  /// May throw [InternalServerError].
  ///
  /// Parameter [fileSystemId] :
  /// The ID of the file system you want to delete.
  Future<void> deleteFileSystem({
    required String fileSystemId,
  }) async {
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/2015-02-01/file-systems/${Uri.encodeComponent(fileSystemId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes the <code>FileSystemPolicy</code> for the specified file system.
  /// The default <code>FileSystemPolicy</code> goes into effect once the
  /// existing policy is deleted. For more information about the default file
  /// system policy, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/res-based-policies-efs.html">Using
  /// Resource-based Policies with EFS</a>.
  ///
  /// This operation requires permissions for the
  /// <code>elasticfilesystem:DeleteFileSystemPolicy</code> action.
  ///
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [IncorrectFileSystemLifeCycleState].
  /// May throw [InternalServerError].
  ///
  /// Parameter [fileSystemId] :
  /// Specifies the EFS file system for which to delete the
  /// <code>FileSystemPolicy</code>.
  Future<void> deleteFileSystemPolicy({
    required String fileSystemId,
  }) async {
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/2015-02-01/file-systems/${Uri.encodeComponent(fileSystemId)}/policy',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes the specified mount target.
  ///
  /// This operation forcibly breaks any mounts of the file system by using the
  /// mount target that is being deleted, which might disrupt instances or
  /// applications using those mounts. To avoid applications getting cut off
  /// abruptly, you might consider unmounting any mounts of the mount target, if
  /// feasible. The operation also deletes the associated network interface.
  /// Uncommitted writes might be lost, but breaking a mount target using this
  /// operation does not corrupt the file system itself. The file system you
  /// created remains. You can mount an EC2 instance in your VPC by using
  /// another mount target.
  ///
  /// This operation requires permissions for the following action on the file
  /// system:
  ///
  /// <ul>
  /// <li>
  /// <code>elasticfilesystem:DeleteMountTarget</code>
  /// </li>
  /// </ul> <note>
  /// The <code>DeleteMountTarget</code> call returns while the mount target
  /// state is still <code>deleting</code>. You can check the mount target
  /// deletion by calling the <a>DescribeMountTargets</a> operation, which
  /// returns a list of mount target descriptions for the given file system.
  /// </note>
  /// The operation also requires permissions for the following Amazon EC2
  /// action on the mount target's network interface:
  ///
  /// <ul>
  /// <li>
  /// <code>ec2:DeleteNetworkInterface</code>
  /// </li>
  /// </ul>
  ///
  /// May throw [BadRequest].
  /// May throw [DependencyTimeout].
  /// May throw [InternalServerError].
  /// May throw [MountTargetNotFound].
  ///
  /// Parameter [mountTargetId] :
  /// The ID of the mount target to delete (String).
  Future<void> deleteMountTarget({
    required String mountTargetId,
  }) async {
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/2015-02-01/mount-targets/${Uri.encodeComponent(mountTargetId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes a replication configuration. Deleting a replication configuration
  /// ends the replication process. After a replication configuration is
  /// deleted, the destination file system becomes <code>Writeable</code> and
  /// its replication overwrite protection is re-enabled. For more information,
  /// see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/delete-replications.html">Delete
  /// a replication configuration</a>.
  ///
  /// This operation requires permissions for the
  /// <code>elasticfilesystem:DeleteReplicationConfiguration</code> action.
  ///
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [InternalServerError].
  /// May throw [ReplicationNotFound].
  ///
  /// Parameter [sourceFileSystemId] :
  /// The ID of the source file system in the replication configuration.
  ///
  /// Parameter [deletionMode] :
  /// When replicating across Amazon Web Services accounts or across Amazon Web
  /// Services Regions, Amazon EFS deletes the replication configuration from
  /// both the source and destination account or Region
  /// (<code>ALL_CONFIGURATIONS</code>) by default. If there's a configuration
  /// or permissions issue that prevents Amazon EFS from deleting the
  /// replication configuration from both sides, you can use the
  /// <code>LOCAL_CONFIGURATION_ONLY</code> mode to delete the replication
  /// configuration from only the local side (the account or Region from which
  /// the delete is performed).
  /// <note>
  /// Only use the <code>LOCAL_CONFIGURATION_ONLY</code> mode in the case that
  /// Amazon EFS is unable to delete the replication configuration in both the
  /// source and destination account or Region. Deleting the local configuration
  /// leaves the configuration in the other account or Region unrecoverable.
  ///
  /// Additionally, do not use this mode for same-account, same-region
  /// replication as doing so results in a BadRequest exception error.
  /// </note>
  Future<void> deleteReplicationConfiguration({
    required String sourceFileSystemId,
    DeletionMode? deletionMode,
  }) async {
    final $query = <String, List<String>>{
      if (deletionMode != null) 'deletionMode': [deletionMode.value],
    };
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/2015-02-01/file-systems/${Uri.encodeComponent(sourceFileSystemId)}/replication-configuration',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
  }

  /// <note>
  /// DEPRECATED - <code>DeleteTags</code> is deprecated and not maintained. To
  /// remove tags from EFS resources, use the API action.
  /// </note>
  /// Deletes the specified tags from a file system. If the
  /// <code>DeleteTags</code> request includes a tag key that doesn't exist,
  /// Amazon EFS ignores it and doesn't cause an error. For more information
  /// about tags and related restrictions, see <a
  /// href="https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/cost-alloc-tags.html">Tag
  /// restrictions</a> in the <i>Billing and Cost Management User Guide</i>.
  ///
  /// This operation requires permissions for the
  /// <code>elasticfilesystem:DeleteTags</code> action.
  ///
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [InternalServerError].
  ///
  /// Parameter [fileSystemId] :
  /// The ID of the file system whose tags you want to delete (String).
  ///
  /// Parameter [tagKeys] :
  /// A list of tag keys to delete.
  Future<void> deleteTags({
    required String fileSystemId,
    required List<String> tagKeys,
  }) async {
    final $payload = <String, dynamic>{
      'TagKeys': tagKeys,
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/2015-02-01/delete-tags/${Uri.encodeComponent(fileSystemId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Returns the description of a specific Amazon EFS access point if the
  /// <code>AccessPointId</code> is provided. If you provide an EFS
  /// <code>FileSystemId</code>, it returns descriptions of all access points
  /// for that file system. You can provide either an <code>AccessPointId</code>
  /// or a <code>FileSystemId</code> in the request, but not both.
  ///
  /// This operation requires permissions for the
  /// <code>elasticfilesystem:DescribeAccessPoints</code> action.
  ///
  /// May throw [AccessPointNotFound].
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [InternalServerError].
  ///
  /// Parameter [accessPointId] :
  /// (Optional) Specifies an EFS access point to describe in the response;
  /// mutually exclusive with <code>FileSystemId</code>.
  ///
  /// Parameter [fileSystemId] :
  /// (Optional) If you provide a <code>FileSystemId</code>, EFS returns all
  /// access points for that file system; mutually exclusive with
  /// <code>AccessPointId</code>.
  ///
  /// Parameter [maxResults] :
  /// (Optional) When retrieving all access points for a file system, you can
  /// optionally specify the <code>MaxItems</code> parameter to limit the number
  /// of objects returned in a response. The default value is 100.
  ///
  /// Parameter [nextToken] :
  /// <code>NextToken</code> is present if the response is paginated. You can
  /// use <code>NextMarker</code> in the subsequent request to fetch the next
  /// page of access point descriptions.
  Future<DescribeAccessPointsResponse> describeAccessPoints({
    String? accessPointId,
    String? fileSystemId,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1152921504606846976,
    );
    final $query = <String, List<String>>{
      if (accessPointId != null) 'AccessPointId': [accessPointId],
      if (fileSystemId != null) 'FileSystemId': [fileSystemId],
      if (maxResults != null) 'MaxResults': [maxResults.toString()],
      if (nextToken != null) 'NextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/2015-02-01/access-points',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return DescribeAccessPointsResponse.fromJson(response);
  }

  /// Returns the account preferences settings for the Amazon Web Services
  /// account associated with the user making the request, in the current Amazon
  /// Web Services Region.
  ///
  /// May throw [InternalServerError].
  ///
  /// Parameter [maxResults] :
  /// (Optional) When retrieving account preferences, you can optionally specify
  /// the <code>MaxItems</code> parameter to limit the number of objects
  /// returned in a response. The default value is 100.
  ///
  /// Parameter [nextToken] :
  /// (Optional) You can use <code>NextToken</code> in a subsequent request to
  /// fetch the next page of Amazon Web Services account preferences if the
  /// response payload was paginated.
  Future<DescribeAccountPreferencesResponse> describeAccountPreferences({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1152921504606846976,
    );
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/2015-02-01/account-preferences',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeAccountPreferencesResponse.fromJson(response);
  }

  /// Returns the backup policy for the specified EFS file system.
  ///
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [InternalServerError].
  /// May throw [PolicyNotFound].
  /// May throw [ValidationException].
  ///
  /// Parameter [fileSystemId] :
  /// Specifies which EFS file system for which to retrieve the
  /// <code>BackupPolicy</code>.
  Future<BackupPolicyDescription> describeBackupPolicy({
    required String fileSystemId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/2015-02-01/file-systems/${Uri.encodeComponent(fileSystemId)}/backup-policy',
      exceptionFnMap: _exceptionFns,
    );
    return BackupPolicyDescription.fromJson(response);
  }

  /// Returns the <code>FileSystemPolicy</code> for the specified EFS file
  /// system.
  ///
  /// This operation requires permissions for the
  /// <code>elasticfilesystem:DescribeFileSystemPolicy</code> action.
  ///
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [InternalServerError].
  /// May throw [PolicyNotFound].
  ///
  /// Parameter [fileSystemId] :
  /// Specifies which EFS file system to retrieve the
  /// <code>FileSystemPolicy</code> for.
  Future<FileSystemPolicyDescription> describeFileSystemPolicy({
    required String fileSystemId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/2015-02-01/file-systems/${Uri.encodeComponent(fileSystemId)}/policy',
      exceptionFnMap: _exceptionFns,
    );
    return FileSystemPolicyDescription.fromJson(response);
  }

  /// Returns the description of a specific Amazon EFS file system if either the
  /// file system <code>CreationToken</code> or the <code>FileSystemId</code> is
  /// provided. Otherwise, it returns descriptions of all file systems owned by
  /// the caller's Amazon Web Services account in the Amazon Web Services Region
  /// of the endpoint that you're calling.
  ///
  /// When retrieving all file system descriptions, you can optionally specify
  /// the <code>MaxItems</code> parameter to limit the number of descriptions in
  /// a response. This number is automatically set to 100. If more file system
  /// descriptions remain, Amazon EFS returns a <code>NextMarker</code>, an
  /// opaque token, in the response. In this case, you should send a subsequent
  /// request with the <code>Marker</code> request parameter set to the value of
  /// <code>NextMarker</code>.
  ///
  /// To retrieve a list of your file system descriptions, this operation is
  /// used in an iterative process, where <code>DescribeFileSystems</code> is
  /// called first without the <code>Marker</code> and then the operation
  /// continues to call it with the <code>Marker</code> parameter set to the
  /// value of the <code>NextMarker</code> from the previous response until the
  /// response has no <code>NextMarker</code>.
  ///
  /// The order of file systems returned in the response of one
  /// <code>DescribeFileSystems</code> call and the order of file systems
  /// returned across the responses of a multi-call iteration is unspecified.
  ///
  /// This operation requires permissions for the
  /// <code>elasticfilesystem:DescribeFileSystems</code> action.
  ///
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [InternalServerError].
  ///
  /// Parameter [creationToken] :
  /// (Optional) Restricts the list to the file system with this creation token
  /// (String). You specify a creation token when you create an Amazon EFS file
  /// system.
  ///
  /// Parameter [fileSystemId] :
  /// (Optional) ID of the file system whose description you want to retrieve
  /// (String).
  ///
  /// Parameter [marker] :
  /// (Optional) Opaque pagination token returned from a previous
  /// <code>DescribeFileSystems</code> operation (String). If present, specifies
  /// to continue the list from where the returning call had left off.
  ///
  /// Parameter [maxItems] :
  /// (Optional) Specifies the maximum number of file systems to return in the
  /// response (integer). This number is automatically set to 100. The response
  /// is paginated at 100 per page if you have more than 100 file systems.
  Future<DescribeFileSystemsResponse> describeFileSystems({
    String? creationToken,
    String? fileSystemId,
    String? marker,
    int? maxItems,
  }) async {
    _s.validateNumRange(
      'maxItems',
      maxItems,
      1,
      1152921504606846976,
    );
    final $query = <String, List<String>>{
      if (creationToken != null) 'CreationToken': [creationToken],
      if (fileSystemId != null) 'FileSystemId': [fileSystemId],
      if (marker != null) 'Marker': [marker],
      if (maxItems != null) 'MaxItems': [maxItems.toString()],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/2015-02-01/file-systems',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return DescribeFileSystemsResponse.fromJson(response);
  }

  /// Returns the current <code>LifecycleConfiguration</code> object for the
  /// specified EFS file system. Lifecycle management uses the
  /// <code>LifecycleConfiguration</code> object to identify when to move files
  /// between storage classes. For a file system without a
  /// <code>LifecycleConfiguration</code> object, the call returns an empty
  /// array in the response.
  ///
  /// This operation requires permissions for the
  /// <code>elasticfilesystem:DescribeLifecycleConfiguration</code> operation.
  ///
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [InternalServerError].
  ///
  /// Parameter [fileSystemId] :
  /// The ID of the file system whose <code>LifecycleConfiguration</code> object
  /// you want to retrieve (String).
  Future<LifecycleConfigurationDescription> describeLifecycleConfiguration({
    required String fileSystemId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/2015-02-01/file-systems/${Uri.encodeComponent(fileSystemId)}/lifecycle-configuration',
      exceptionFnMap: _exceptionFns,
    );
    return LifecycleConfigurationDescription.fromJson(response);
  }

  /// Returns the descriptions of all the current mount targets, or a specific
  /// mount target, for a file system. When requesting all of the current mount
  /// targets, the order of mount targets returned in the response is
  /// unspecified.
  ///
  /// This operation requires permissions for the
  /// <code>elasticfilesystem:DescribeMountTargets</code> action, on either the
  /// file system ID that you specify in <code>FileSystemId</code>, or on the
  /// file system of the mount target that you specify in
  /// <code>MountTargetId</code>.
  ///
  /// May throw [AccessPointNotFound].
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [InternalServerError].
  /// May throw [MountTargetNotFound].
  ///
  /// Parameter [accessPointId] :
  /// (Optional) The ID of the access point whose mount targets that you want to
  /// list. It must be included in your request if a <code>FileSystemId</code>
  /// or <code>MountTargetId</code> is not included in your request. Accepts
  /// either an access point ID or ARN as input.
  ///
  /// Parameter [fileSystemId] :
  /// (Optional) ID of the file system whose mount targets you want to list
  /// (String). It must be included in your request if an
  /// <code>AccessPointId</code> or <code>MountTargetId</code> is not included.
  /// Accepts either a file system ID or ARN as input.
  ///
  /// Parameter [marker] :
  /// (Optional) Opaque pagination token returned from a previous
  /// <code>DescribeMountTargets</code> operation (String). If present, it
  /// specifies to continue the list from where the previous returning call left
  /// off.
  ///
  /// Parameter [maxItems] :
  /// (Optional) Maximum number of mount targets to return in the response.
  /// Currently, this number is automatically set to 10, and other values are
  /// ignored. The response is paginated at 100 per page if you have more than
  /// 100 mount targets.
  ///
  /// Parameter [mountTargetId] :
  /// (Optional) ID of the mount target that you want to have described
  /// (String). It must be included in your request if <code>FileSystemId</code>
  /// is not included. Accepts either a mount target ID or ARN as input.
  Future<DescribeMountTargetsResponse> describeMountTargets({
    String? accessPointId,
    String? fileSystemId,
    String? marker,
    int? maxItems,
    String? mountTargetId,
  }) async {
    _s.validateNumRange(
      'maxItems',
      maxItems,
      1,
      1152921504606846976,
    );
    final $query = <String, List<String>>{
      if (accessPointId != null) 'AccessPointId': [accessPointId],
      if (fileSystemId != null) 'FileSystemId': [fileSystemId],
      if (marker != null) 'Marker': [marker],
      if (maxItems != null) 'MaxItems': [maxItems.toString()],
      if (mountTargetId != null) 'MountTargetId': [mountTargetId],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/2015-02-01/mount-targets',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return DescribeMountTargetsResponse.fromJson(response);
  }

  /// Returns the security groups currently in effect for a mount target. This
  /// operation requires that the network interface of the mount target has been
  /// created and the lifecycle state of the mount target is not
  /// <code>deleted</code>.
  ///
  /// This operation requires permissions for the following actions:
  ///
  /// <ul>
  /// <li>
  /// <code>elasticfilesystem:DescribeMountTargetSecurityGroups</code> action on
  /// the mount target's file system.
  /// </li>
  /// <li>
  /// <code>ec2:DescribeNetworkInterfaceAttribute</code> action on the mount
  /// target's network interface.
  /// </li>
  /// </ul>
  ///
  /// May throw [BadRequest].
  /// May throw [IncorrectMountTargetState].
  /// May throw [InternalServerError].
  /// May throw [MountTargetNotFound].
  ///
  /// Parameter [mountTargetId] :
  /// The ID of the mount target whose security groups you want to retrieve.
  Future<DescribeMountTargetSecurityGroupsResponse>
      describeMountTargetSecurityGroups({
    required String mountTargetId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/2015-02-01/mount-targets/${Uri.encodeComponent(mountTargetId)}/security-groups',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeMountTargetSecurityGroupsResponse.fromJson(response);
  }

  /// Retrieves the replication configuration for a specific file system. If a
  /// file system is not specified, all of the replication configurations for
  /// the Amazon Web Services account in an Amazon Web Services Region are
  /// retrieved.
  ///
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [InternalServerError].
  /// May throw [ReplicationNotFound].
  /// May throw [ValidationException].
  ///
  /// Parameter [fileSystemId] :
  /// You can retrieve the replication configuration for a specific file system
  /// by providing its file system ID. For cross-account,cross-region
  /// replication, an account can only describe the replication configuration
  /// for a file system in its own Region.
  ///
  /// Parameter [maxResults] :
  /// (Optional) To limit the number of objects returned in a response, you can
  /// specify the <code>MaxItems</code> parameter. The default value is 100.
  ///
  /// Parameter [nextToken] :
  /// <code>NextToken</code> is present if the response is paginated. You can
  /// use <code>NextToken</code> in a subsequent request to fetch the next page
  /// of output.
  Future<DescribeReplicationConfigurationsResponse>
      describeReplicationConfigurations({
    String? fileSystemId,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1152921504606846976,
    );
    final $query = <String, List<String>>{
      if (fileSystemId != null) 'FileSystemId': [fileSystemId],
      if (maxResults != null) 'MaxResults': [maxResults.toString()],
      if (nextToken != null) 'NextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/2015-02-01/file-systems/replication-configurations',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return DescribeReplicationConfigurationsResponse.fromJson(response);
  }

  /// <note>
  /// DEPRECATED - The <code>DescribeTags</code> action is deprecated and not
  /// maintained. To view tags associated with EFS resources, use the
  /// <code>ListTagsForResource</code> API action.
  /// </note>
  /// Returns the tags associated with a file system. The order of tags returned
  /// in the response of one <code>DescribeTags</code> call and the order of
  /// tags returned across the responses of a multiple-call iteration (when
  /// using pagination) is unspecified.
  ///
  /// This operation requires permissions for the
  /// <code>elasticfilesystem:DescribeTags</code> action.
  ///
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [InternalServerError].
  ///
  /// Parameter [fileSystemId] :
  /// The ID of the file system whose tag set you want to retrieve.
  ///
  /// Parameter [marker] :
  /// (Optional) An opaque pagination token returned from a previous
  /// <code>DescribeTags</code> operation (String). If present, it specifies to
  /// continue the list from where the previous call left off.
  ///
  /// Parameter [maxItems] :
  /// (Optional) The maximum number of file system tags to return in the
  /// response. Currently, this number is automatically set to 100, and other
  /// values are ignored. The response is paginated at 100 per page if you have
  /// more than 100 tags.
  Future<DescribeTagsResponse> describeTags({
    required String fileSystemId,
    String? marker,
    int? maxItems,
  }) async {
    _s.validateNumRange(
      'maxItems',
      maxItems,
      1,
      1152921504606846976,
    );
    final $query = <String, List<String>>{
      if (marker != null) 'Marker': [marker],
      if (maxItems != null) 'MaxItems': [maxItems.toString()],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/2015-02-01/tags/${Uri.encodeComponent(fileSystemId)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return DescribeTagsResponse.fromJson(response);
  }

  /// Lists all tags for a top-level EFS resource. You must provide the ID of
  /// the resource that you want to retrieve the tags for.
  ///
  /// This operation requires permissions for the
  /// <code>elasticfilesystem:DescribeAccessPoints</code> action.
  ///
  /// May throw [AccessPointNotFound].
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [InternalServerError].
  ///
  /// Parameter [resourceId] :
  /// Specifies the EFS resource you want to retrieve tags for. You can retrieve
  /// tags for EFS file systems and access points using this API endpoint.
  ///
  /// Parameter [maxResults] :
  /// (Optional) Specifies the maximum number of tag objects to return in the
  /// response. The default value is 100.
  ///
  /// Parameter [nextToken] :
  /// (Optional) You can use <code>NextToken</code> in a subsequent request to
  /// fetch the next page of access point descriptions if the response payload
  /// was paginated.
  Future<ListTagsForResourceResponse> listTagsForResource({
    required String resourceId,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1152921504606846976,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'MaxResults': [maxResults.toString()],
      if (nextToken != null) 'NextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/2015-02-01/resource-tags/${Uri.encodeComponent(resourceId)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListTagsForResourceResponse.fromJson(response);
  }

  /// Modifies the set of security groups in effect for a mount target.
  ///
  /// When you create a mount target, Amazon EFS also creates a new network
  /// interface. For more information, see <a>CreateMountTarget</a>. This
  /// operation replaces the security groups in effect for the network interface
  /// associated with a mount target, with the <code>SecurityGroups</code>
  /// provided in the request. This operation requires that the network
  /// interface of the mount target has been created and the lifecycle state of
  /// the mount target is not <code>deleted</code>.
  ///
  /// The operation requires permissions for the following actions:
  ///
  /// <ul>
  /// <li>
  /// <code>elasticfilesystem:ModifyMountTargetSecurityGroups</code> action on
  /// the mount target's file system.
  /// </li>
  /// <li>
  /// <code>ec2:ModifyNetworkInterfaceAttribute</code> action on the mount
  /// target's network interface.
  /// </li>
  /// </ul>
  ///
  /// May throw [BadRequest].
  /// May throw [IncorrectMountTargetState].
  /// May throw [InternalServerError].
  /// May throw [MountTargetNotFound].
  /// May throw [SecurityGroupLimitExceeded].
  /// May throw [SecurityGroupNotFound].
  ///
  /// Parameter [mountTargetId] :
  /// The ID of the mount target whose security groups you want to modify.
  ///
  /// Parameter [securityGroups] :
  /// An array of VPC security group IDs.
  Future<void> modifyMountTargetSecurityGroups({
    required String mountTargetId,
    List<String>? securityGroups,
  }) async {
    final $payload = <String, dynamic>{
      if (securityGroups != null) 'SecurityGroups': securityGroups,
    };
    await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri:
          '/2015-02-01/mount-targets/${Uri.encodeComponent(mountTargetId)}/security-groups',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Use this operation to set the account preference in the current Amazon Web
  /// Services Region to use long 17 character (63 bit) or short 8 character (32
  /// bit) resource IDs for new EFS file system and mount target resources. All
  /// existing resource IDs are not affected by any changes you make. You can
  /// set the ID preference during the opt-in period as EFS transitions to long
  /// resource IDs. For more information, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/manage-efs-resource-ids.html">Managing
  /// Amazon EFS resource IDs</a>.
  /// <note>
  /// Starting in October, 2021, you will receive an error if you try to set the
  /// account preference to use the short 8 character format resource ID.
  /// Contact Amazon Web Services support if you receive an error and must use
  /// short IDs for file system and mount target resources.
  /// </note>
  ///
  /// May throw [BadRequest].
  /// May throw [InternalServerError].
  ///
  /// Parameter [resourceIdType] :
  /// Specifies the EFS resource ID preference to set for the user's Amazon Web
  /// Services account, in the current Amazon Web Services Region, either
  /// <code>LONG_ID</code> (17 characters), or <code>SHORT_ID</code> (8
  /// characters).
  /// <note>
  /// Starting in October, 2021, you will receive an error when setting the
  /// account preference to <code>SHORT_ID</code>. Contact Amazon Web Services
  /// support if you receive an error and must use short IDs for file system and
  /// mount target resources.
  /// </note>
  Future<PutAccountPreferencesResponse> putAccountPreferences({
    required ResourceIdType resourceIdType,
  }) async {
    final $payload = <String, dynamic>{
      'ResourceIdType': resourceIdType.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/2015-02-01/account-preferences',
      exceptionFnMap: _exceptionFns,
    );
    return PutAccountPreferencesResponse.fromJson(response);
  }

  /// Updates the file system's backup policy. Use this action to start or stop
  /// automatic backups of the file system.
  ///
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [IncorrectFileSystemLifeCycleState].
  /// May throw [InternalServerError].
  /// May throw [ValidationException].
  ///
  /// Parameter [backupPolicy] :
  /// The backup policy included in the <code>PutBackupPolicy</code> request.
  ///
  /// Parameter [fileSystemId] :
  /// Specifies which EFS file system to update the backup policy for.
  Future<BackupPolicyDescription> putBackupPolicy({
    required BackupPolicy backupPolicy,
    required String fileSystemId,
  }) async {
    final $payload = <String, dynamic>{
      'BackupPolicy': backupPolicy,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri:
          '/2015-02-01/file-systems/${Uri.encodeComponent(fileSystemId)}/backup-policy',
      exceptionFnMap: _exceptionFns,
    );
    return BackupPolicyDescription.fromJson(response);
  }

  /// Applies an Amazon EFS <code>FileSystemPolicy</code> to an Amazon EFS file
  /// system. A file system policy is an IAM resource-based policy and can
  /// contain multiple policy statements. A file system always has exactly one
  /// file system policy, which can be the default policy or an explicit policy
  /// set or updated using this API operation. EFS file system policies have a
  /// 20,000 character limit. When an explicit policy is set, it overrides the
  /// default policy. For more information about the default file system policy,
  /// see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/iam-access-control-nfs-efs.html#default-filesystempolicy">
  /// Default EFS file system policy</a>.
  /// <note>
  /// EFS file system policies have a 20,000 character limit.
  /// </note>
  /// This operation requires permissions for the
  /// <code>elasticfilesystem:PutFileSystemPolicy</code> action.
  ///
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [IncorrectFileSystemLifeCycleState].
  /// May throw [InternalServerError].
  /// May throw [InvalidPolicyException].
  ///
  /// Parameter [fileSystemId] :
  /// The ID of the EFS file system that you want to create or update the
  /// <code>FileSystemPolicy</code> for.
  ///
  /// Parameter [policy] :
  /// The <code>FileSystemPolicy</code> that you're creating. Accepts a JSON
  /// formatted policy definition. EFS file system policies have a 20,000
  /// character limit. To find out more about the elements that make up a file
  /// system policy, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/security_iam_service-with-iam.html#security_iam_service-with-iam-resource-based-policies">Resource-based
  /// policies within Amazon EFS</a>.
  ///
  /// Parameter [bypassPolicyLockoutSafetyCheck] :
  /// (Optional) A boolean that specifies whether or not to bypass the
  /// <code>FileSystemPolicy</code> lockout safety check. The lockout safety
  /// check determines whether the policy in the request will lock out, or
  /// prevent, the IAM principal that is making the request from making future
  /// <code>PutFileSystemPolicy</code> requests on this file system. Set
  /// <code>BypassPolicyLockoutSafetyCheck</code> to <code>True</code> only when
  /// you intend to prevent the IAM principal that is making the request from
  /// making subsequent <code>PutFileSystemPolicy</code> requests on this file
  /// system. The default value is <code>False</code>.
  Future<FileSystemPolicyDescription> putFileSystemPolicy({
    required String fileSystemId,
    required String policy,
    bool? bypassPolicyLockoutSafetyCheck,
  }) async {
    final $payload = <String, dynamic>{
      'Policy': policy,
      if (bypassPolicyLockoutSafetyCheck != null)
        'BypassPolicyLockoutSafetyCheck': bypassPolicyLockoutSafetyCheck,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri:
          '/2015-02-01/file-systems/${Uri.encodeComponent(fileSystemId)}/policy',
      exceptionFnMap: _exceptionFns,
    );
    return FileSystemPolicyDescription.fromJson(response);
  }

  /// Use this action to manage storage for your file system. A
  /// <code>LifecycleConfiguration</code> consists of one or more
  /// <code>LifecyclePolicy</code> objects that define the following:
  ///
  /// <ul>
  /// <li>
  /// <b> <code>TransitionToIA</code> </b> – When to move files in the file
  /// system from primary storage (Standard storage class) into the Infrequent
  /// Access (IA) storage.
  /// </li>
  /// <li>
  /// <b> <code>TransitionToArchive</code> </b> – When to move files in the file
  /// system from their current storage class (either IA or Standard storage)
  /// into the Archive storage.
  ///
  /// File systems cannot transition into Archive storage before transitioning
  /// into IA storage. Therefore, TransitionToArchive must either not be set or
  /// must be later than TransitionToIA.
  /// <note>
  /// The Archive storage class is available only for file systems that use the
  /// Elastic throughput mode and the General Purpose performance mode.
  /// </note> </li>
  /// </ul>
  /// <ul>
  /// <li>
  /// <b> <code>TransitionToPrimaryStorageClass</code> </b> – Whether to move
  /// files in the file system back to primary storage (Standard storage class)
  /// after they are accessed in IA or Archive storage.
  /// </li>
  /// </ul>
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/lifecycle-management-efs.html">
  /// Managing file system storage</a>.
  ///
  /// Each Amazon EFS file system supports one lifecycle configuration, which
  /// applies to all files in the file system. If a
  /// <code>LifecycleConfiguration</code> object already exists for the
  /// specified file system, a <code>PutLifecycleConfiguration</code> call
  /// modifies the existing configuration. A
  /// <code>PutLifecycleConfiguration</code> call with an empty
  /// <code>LifecyclePolicies</code> array in the request body deletes any
  /// existing <code>LifecycleConfiguration</code>. In the request, specify the
  /// following:
  ///
  /// <ul>
  /// <li>
  /// The ID for the file system for which you are enabling, disabling, or
  /// modifying lifecycle management.
  /// </li>
  /// <li>
  /// A <code>LifecyclePolicies</code> array of <code>LifecyclePolicy</code>
  /// objects that define when to move files to IA storage, to Archive storage,
  /// and back to primary storage.
  /// <note>
  /// Amazon EFS requires that each <code>LifecyclePolicy</code> object have
  /// only have a single transition, so the <code>LifecyclePolicies</code> array
  /// needs to be structured with separate <code>LifecyclePolicy</code> objects.
  /// See the example requests in the following section for more information.
  /// </note> </li>
  /// </ul>
  /// This operation requires permissions for the
  /// <code>elasticfilesystem:PutLifecycleConfiguration</code> operation.
  ///
  /// To apply a <code>LifecycleConfiguration</code> object to an encrypted file
  /// system, you need the same Key Management Service permissions as when you
  /// created the encrypted file system.
  ///
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [IncorrectFileSystemLifeCycleState].
  /// May throw [InternalServerError].
  ///
  /// Parameter [fileSystemId] :
  /// The ID of the file system for which you are creating the
  /// <code>LifecycleConfiguration</code> object (String).
  ///
  /// Parameter [lifecyclePolicies] :
  /// An array of <code>LifecyclePolicy</code> objects that define the file
  /// system's <code>LifecycleConfiguration</code> object. A
  /// <code>LifecycleConfiguration</code> object informs lifecycle management of
  /// the following:
  ///
  /// <ul>
  /// <li>
  /// <b> <code>TransitionToIA</code> </b> – When to move files in the file
  /// system from primary storage (Standard storage class) into the Infrequent
  /// Access (IA) storage.
  /// </li>
  /// <li>
  /// <b> <code>TransitionToArchive</code> </b> – When to move files in the file
  /// system from their current storage class (either IA or Standard storage)
  /// into the Archive storage.
  ///
  /// File systems cannot transition into Archive storage before transitioning
  /// into IA storage. Therefore, TransitionToArchive must either not be set or
  /// must be later than TransitionToIA.
  /// <note>
  /// The Archive storage class is available only for file systems that use the
  /// Elastic throughput mode and the General Purpose performance mode.
  /// </note> </li>
  /// <li>
  /// <b> <code>TransitionToPrimaryStorageClass</code> </b> – Whether to move
  /// files in the file system back to primary storage (Standard storage class)
  /// after they are accessed in IA or Archive storage.
  /// </li>
  /// </ul> <note>
  /// When using the <code>put-lifecycle-configuration</code> CLI command or the
  /// <code>PutLifecycleConfiguration</code> API action, Amazon EFS requires
  /// that each <code>LifecyclePolicy</code> object have only a single
  /// transition. This means that in a request body,
  /// <code>LifecyclePolicies</code> must be structured as an array of
  /// <code>LifecyclePolicy</code> objects, one object for each storage
  /// transition. See the example requests in the following section for more
  /// information.
  /// </note>
  Future<LifecycleConfigurationDescription> putLifecycleConfiguration({
    required String fileSystemId,
    required List<LifecyclePolicy> lifecyclePolicies,
  }) async {
    final $payload = <String, dynamic>{
      'LifecyclePolicies': lifecyclePolicies,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri:
          '/2015-02-01/file-systems/${Uri.encodeComponent(fileSystemId)}/lifecycle-configuration',
      exceptionFnMap: _exceptionFns,
    );
    return LifecycleConfigurationDescription.fromJson(response);
  }

  /// Creates a tag for an EFS resource. You can create tags for EFS file
  /// systems and access points using this API operation.
  ///
  /// This operation requires permissions for the
  /// <code>elasticfilesystem:TagResource</code> action.
  ///
  /// May throw [AccessPointNotFound].
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [InternalServerError].
  ///
  /// Parameter [resourceId] :
  /// The ID specifying the EFS resource that you want to create a tag for.
  ///
  /// Parameter [tags] :
  /// An array of <code>Tag</code> objects to add. Each <code>Tag</code> object
  /// is a key-value pair.
  Future<void> tagResource({
    required String resourceId,
    required List<Tag> tags,
  }) async {
    final $payload = <String, dynamic>{
      'Tags': tags,
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/2015-02-01/resource-tags/${Uri.encodeComponent(resourceId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Removes tags from an EFS resource. You can remove tags from EFS file
  /// systems and access points using this API operation.
  ///
  /// This operation requires permissions for the
  /// <code>elasticfilesystem:UntagResource</code> action.
  ///
  /// May throw [AccessPointNotFound].
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [InternalServerError].
  ///
  /// Parameter [resourceId] :
  /// Specifies the EFS resource that you want to remove tags from.
  ///
  /// Parameter [tagKeys] :
  /// The keys of the key-value tag pairs that you want to remove from the
  /// specified EFS resource.
  Future<void> untagResource({
    required String resourceId,
    required List<String> tagKeys,
  }) async {
    final $query = <String, List<String>>{
      'tagKeys': tagKeys,
    };
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/2015-02-01/resource-tags/${Uri.encodeComponent(resourceId)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Updates the throughput mode or the amount of provisioned throughput of an
  /// existing file system.
  ///
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [IncorrectFileSystemLifeCycleState].
  /// May throw [InsufficientThroughputCapacity].
  /// May throw [InternalServerError].
  /// May throw [ThroughputLimitExceeded].
  /// May throw [TooManyRequests].
  ///
  /// Parameter [fileSystemId] :
  /// The ID of the file system that you want to update.
  ///
  /// Parameter [provisionedThroughputInMibps] :
  /// (Optional) The throughput, measured in mebibytes per second (MiBps), that
  /// you want to provision for a file system that you're creating. Required if
  /// <code>ThroughputMode</code> is set to <code>provisioned</code>. Valid
  /// values are 1-3414 MiBps, with the upper limit depending on Region. To
  /// increase this limit, contact Amazon Web Services Support. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/limits.html#soft-limits">Amazon
  /// EFS quotas that you can increase</a> in the <i>Amazon EFS User Guide</i>.
  ///
  /// Parameter [throughputMode] :
  /// (Optional) Updates the file system's throughput mode. If you're not
  /// updating your throughput mode, you don't need to provide this value in
  /// your request. If you are changing the <code>ThroughputMode</code> to
  /// <code>provisioned</code>, you must also set a value for
  /// <code>ProvisionedThroughputInMibps</code>.
  Future<FileSystemDescription> updateFileSystem({
    required String fileSystemId,
    double? provisionedThroughputInMibps,
    ThroughputMode? throughputMode,
  }) async {
    _s.validateNumRange(
      'provisionedThroughputInMibps',
      provisionedThroughputInMibps,
      1.0,
      1152921504606846976,
    );
    final $payload = <String, dynamic>{
      if (provisionedThroughputInMibps != null)
        'ProvisionedThroughputInMibps':
            _s.encodeJsonDouble(provisionedThroughputInMibps),
      if (throughputMode != null) 'ThroughputMode': throughputMode.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri:
          '/2015-02-01/file-systems/${Uri.encodeComponent(fileSystemId)}',
      exceptionFnMap: _exceptionFns,
    );
    return FileSystemDescription.fromJson(response);
  }

  /// Updates protection on the file system.
  ///
  /// This operation requires permissions for the
  /// <code>elasticfilesystem:UpdateFileSystemProtection</code> action.
  ///
  /// May throw [BadRequest].
  /// May throw [FileSystemNotFound].
  /// May throw [IncorrectFileSystemLifeCycleState].
  /// May throw [InsufficientThroughputCapacity].
  /// May throw [InternalServerError].
  /// May throw [ReplicationAlreadyExists].
  /// May throw [ThroughputLimitExceeded].
  /// May throw [TooManyRequests].
  ///
  /// Parameter [fileSystemId] :
  /// The ID of the file system to update.
  ///
  /// Parameter [replicationOverwriteProtection] :
  /// The status of the file system's replication overwrite protection.
  ///
  /// <ul>
  /// <li>
  /// <code>ENABLED</code> – The file system cannot be used as the destination
  /// file system in a replication configuration. The file system is writeable.
  /// Replication overwrite protection is <code>ENABLED</code> by default.
  /// </li>
  /// <li>
  /// <code>DISABLED</code> – The file system can be used as the destination
  /// file system in a replication configuration. The file system is read-only
  /// and can only be modified by EFS replication.
  /// </li>
  /// <li>
  /// <code>REPLICATING</code> – The file system is being used as the
  /// destination file system in a replication configuration. The file system is
  /// read-only and is only modified only by EFS replication.
  /// </li>
  /// </ul>
  /// If the replication configuration is deleted, the file system's replication
  /// overwrite protection is re-enabled and the file system becomes writeable.
  Future<FileSystemProtectionDescription> updateFileSystemProtection({
    required String fileSystemId,
    ReplicationOverwriteProtection? replicationOverwriteProtection,
  }) async {
    final $payload = <String, dynamic>{
      if (replicationOverwriteProtection != null)
        'ReplicationOverwriteProtection': replicationOverwriteProtection.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri:
          '/2015-02-01/file-systems/${Uri.encodeComponent(fileSystemId)}/protection',
      exceptionFnMap: _exceptionFns,
    );
    return FileSystemProtectionDescription.fromJson(response);
  }
}

/// Provides a description of an EFS file system access point.
///
/// @nodoc
class AccessPointDescription {
  /// The unique Amazon Resource Name (ARN) associated with the access point.
  final String? accessPointArn;

  /// The ID of the access point, assigned by Amazon EFS.
  final String? accessPointId;

  /// The opaque string specified in the request to ensure idempotent creation.
  final String? clientToken;

  /// The ID of the EFS file system that the access point applies to.
  final String? fileSystemId;

  /// Identifies the lifecycle phase of the access point.
  final LifeCycleState? lifeCycleState;

  /// The name of the access point. This is the value of the <code>Name</code>
  /// tag.
  final String? name;

  /// Identifies the Amazon Web Services account that owns the access point
  /// resource.
  final String? ownerId;

  /// The full POSIX identity, including the user ID, group ID, and secondary
  /// group IDs on the access point that is used for all file operations by NFS
  /// clients using the access point.
  final PosixUser? posixUser;

  /// The directory on the EFS file system that the access point exposes as the
  /// root directory to NFS clients using the access point.
  final RootDirectory? rootDirectory;

  /// The tags associated with the access point, presented as an array of Tag
  /// objects.
  final List<Tag>? tags;

  AccessPointDescription({
    this.accessPointArn,
    this.accessPointId,
    this.clientToken,
    this.fileSystemId,
    this.lifeCycleState,
    this.name,
    this.ownerId,
    this.posixUser,
    this.rootDirectory,
    this.tags,
  });

  factory AccessPointDescription.fromJson(Map<String, dynamic> json) {
    return AccessPointDescription(
      accessPointArn: json['AccessPointArn'] as String?,
      accessPointId: json['AccessPointId'] as String?,
      clientToken: json['ClientToken'] as String?,
      fileSystemId: json['FileSystemId'] as String?,
      lifeCycleState:
          (json['LifeCycleState'] as String?)?.let(LifeCycleState.fromString),
      name: json['Name'] as String?,
      ownerId: json['OwnerId'] as String?,
      posixUser: json['PosixUser'] != null
          ? PosixUser.fromJson(json['PosixUser'] as Map<String, dynamic>)
          : null,
      rootDirectory: json['RootDirectory'] != null
          ? RootDirectory.fromJson(
              json['RootDirectory'] as Map<String, dynamic>)
          : null,
      tags: (json['Tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final accessPointArn = this.accessPointArn;
    final accessPointId = this.accessPointId;
    final clientToken = this.clientToken;
    final fileSystemId = this.fileSystemId;
    final lifeCycleState = this.lifeCycleState;
    final name = this.name;
    final ownerId = this.ownerId;
    final posixUser = this.posixUser;
    final rootDirectory = this.rootDirectory;
    final tags = this.tags;
    return {
      if (accessPointArn != null) 'AccessPointArn': accessPointArn,
      if (accessPointId != null) 'AccessPointId': accessPointId,
      if (clientToken != null) 'ClientToken': clientToken,
      if (fileSystemId != null) 'FileSystemId': fileSystemId,
      if (lifeCycleState != null) 'LifeCycleState': lifeCycleState.value,
      if (name != null) 'Name': name,
      if (ownerId != null) 'OwnerId': ownerId,
      if (posixUser != null) 'PosixUser': posixUser,
      if (rootDirectory != null) 'RootDirectory': rootDirectory,
      if (tags != null) 'Tags': tags,
    };
  }
}

/// A description of the file system.
///
/// @nodoc
class FileSystemDescription {
  /// The time that the file system was created, in seconds (since
  /// 1970-01-01T00:00:00Z).
  final DateTime creationTime;

  /// The opaque string specified in the request.
  final String creationToken;

  /// The ID of the file system, assigned by Amazon EFS.
  final String fileSystemId;

  /// The lifecycle phase of the file system.
  final LifeCycleState lifeCycleState;

  /// The current number of mount targets that the file system has. For more
  /// information, see <a>CreateMountTarget</a>.
  final int numberOfMountTargets;

  /// The Amazon Web Services account that created the file system.
  final String ownerId;

  /// The performance mode of the file system.
  final PerformanceMode performanceMode;

  /// The latest known metered size (in bytes) of data stored in the file system,
  /// in its <code>Value</code> field, and the time at which that size was
  /// determined in its <code>Timestamp</code> field. The <code>Timestamp</code>
  /// value is the integer number of seconds since 1970-01-01T00:00:00Z. The
  /// <code>SizeInBytes</code> value doesn't represent the size of a consistent
  /// snapshot of the file system, but it is eventually consistent when there are
  /// no writes to the file system. That is, <code>SizeInBytes</code> represents
  /// actual size only if the file system is not modified for a period longer than
  /// a couple of hours. Otherwise, the value is not the exact size that the file
  /// system was at any point in time.
  final FileSystemSize sizeInBytes;

  /// The tags associated with the file system, presented as an array of
  /// <code>Tag</code> objects.
  final List<Tag> tags;

  /// The unique and consistent identifier of the Availability Zone in which the
  /// file system is located, and is valid only for One Zone file systems. For
  /// example, <code>use1-az1</code> is an Availability Zone ID for the us-east-1
  /// Amazon Web Services Region, and it has the same location in every Amazon Web
  /// Services account.
  final String? availabilityZoneId;

  /// Describes the Amazon Web Services Availability Zone in which the file system
  /// is located, and is valid only for One Zone file systems. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/storage-classes.html">Using
  /// EFS storage classes</a> in the <i>Amazon EFS User Guide</i>.
  final String? availabilityZoneName;

  /// A Boolean value that, if true, indicates that the file system is encrypted.
  final bool? encrypted;

  /// The Amazon Resource Name (ARN) for the EFS file system, in the format
  /// <code>arn:aws:elasticfilesystem:<i>region</i>:<i>account-id</i>:file-system/<i>file-system-id</i>
  /// </code>. Example with sample data:
  /// <code>arn:aws:elasticfilesystem:us-west-2:1111333322228888:file-system/fs-01234567</code>
  final String? fileSystemArn;

  /// Describes the protection on the file system.
  final FileSystemProtectionDescription? fileSystemProtection;

  /// The ID of an KMS key used to protect the encrypted file system.
  final String? kmsKeyId;

  /// You can add tags to a file system, including a <code>Name</code> tag. For
  /// more information, see <a>CreateFileSystem</a>. If the file system has a
  /// <code>Name</code> tag, Amazon EFS returns the value in this field.
  final String? name;

  /// The amount of provisioned throughput, measured in MiBps, for the file
  /// system. Valid for file systems using <code>ThroughputMode</code> set to
  /// <code>provisioned</code>.
  final double? provisionedThroughputInMibps;

  /// Displays the file system's throughput mode. For more information, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/performance.html#throughput-modes">Throughput
  /// modes</a> in the <i>Amazon EFS User Guide</i>.
  final ThroughputMode? throughputMode;

  FileSystemDescription({
    required this.creationTime,
    required this.creationToken,
    required this.fileSystemId,
    required this.lifeCycleState,
    required this.numberOfMountTargets,
    required this.ownerId,
    required this.performanceMode,
    required this.sizeInBytes,
    required this.tags,
    this.availabilityZoneId,
    this.availabilityZoneName,
    this.encrypted,
    this.fileSystemArn,
    this.fileSystemProtection,
    this.kmsKeyId,
    this.name,
    this.provisionedThroughputInMibps,
    this.throughputMode,
  });

  factory FileSystemDescription.fromJson(Map<String, dynamic> json) {
    return FileSystemDescription(
      creationTime: nonNullableTimeStampFromJson(json['CreationTime'] ?? 0),
      creationToken: (json['CreationToken'] as String?) ?? '',
      fileSystemId: (json['FileSystemId'] as String?) ?? '',
      lifeCycleState:
          LifeCycleState.fromString((json['LifeCycleState'] as String?) ?? ''),
      numberOfMountTargets: (json['NumberOfMountTargets'] as int?) ?? 0,
      ownerId: (json['OwnerId'] as String?) ?? '',
      performanceMode: PerformanceMode.fromString(
          (json['PerformanceMode'] as String?) ?? ''),
      sizeInBytes: FileSystemSize.fromJson(
          (json['SizeInBytes'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      tags: ((json['Tags'] as List?) ?? const [])
          .nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
      availabilityZoneId: json['AvailabilityZoneId'] as String?,
      availabilityZoneName: json['AvailabilityZoneName'] as String?,
      encrypted: json['Encrypted'] as bool?,
      fileSystemArn: json['FileSystemArn'] as String?,
      fileSystemProtection: json['FileSystemProtection'] != null
          ? FileSystemProtectionDescription.fromJson(
              json['FileSystemProtection'] as Map<String, dynamic>)
          : null,
      kmsKeyId: json['KmsKeyId'] as String?,
      name: json['Name'] as String?,
      provisionedThroughputInMibps:
          _s.parseJsonDouble(json['ProvisionedThroughputInMibps']),
      throughputMode:
          (json['ThroughputMode'] as String?)?.let(ThroughputMode.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final creationTime = this.creationTime;
    final creationToken = this.creationToken;
    final fileSystemId = this.fileSystemId;
    final lifeCycleState = this.lifeCycleState;
    final numberOfMountTargets = this.numberOfMountTargets;
    final ownerId = this.ownerId;
    final performanceMode = this.performanceMode;
    final sizeInBytes = this.sizeInBytes;
    final tags = this.tags;
    final availabilityZoneId = this.availabilityZoneId;
    final availabilityZoneName = this.availabilityZoneName;
    final encrypted = this.encrypted;
    final fileSystemArn = this.fileSystemArn;
    final fileSystemProtection = this.fileSystemProtection;
    final kmsKeyId = this.kmsKeyId;
    final name = this.name;
    final provisionedThroughputInMibps = this.provisionedThroughputInMibps;
    final throughputMode = this.throughputMode;
    return {
      'CreationTime': unixTimestampToJson(creationTime),
      'CreationToken': creationToken,
      'FileSystemId': fileSystemId,
      'LifeCycleState': lifeCycleState.value,
      'NumberOfMountTargets': numberOfMountTargets,
      'OwnerId': ownerId,
      'PerformanceMode': performanceMode.value,
      'SizeInBytes': sizeInBytes,
      'Tags': tags,
      if (availabilityZoneId != null) 'AvailabilityZoneId': availabilityZoneId,
      if (availabilityZoneName != null)
        'AvailabilityZoneName': availabilityZoneName,
      if (encrypted != null) 'Encrypted': encrypted,
      if (fileSystemArn != null) 'FileSystemArn': fileSystemArn,
      if (fileSystemProtection != null)
        'FileSystemProtection': fileSystemProtection,
      if (kmsKeyId != null) 'KmsKeyId': kmsKeyId,
      if (name != null) 'Name': name,
      if (provisionedThroughputInMibps != null)
        'ProvisionedThroughputInMibps':
            _s.encodeJsonDouble(provisionedThroughputInMibps),
      if (throughputMode != null) 'ThroughputMode': throughputMode.value,
    };
  }
}

/// Provides a description of a mount target.
///
/// @nodoc
class MountTargetDescription {
  /// The ID of the file system for which the mount target is intended.
  final String fileSystemId;

  /// Lifecycle state of the mount target.
  final LifeCycleState lifeCycleState;

  /// System-assigned mount target ID.
  final String mountTargetId;

  /// The ID of the mount target's subnet.
  final String subnetId;

  /// The unique and consistent identifier of the Availability Zone that the mount
  /// target resides in. For example, <code>use1-az1</code> is an AZ ID for the
  /// us-east-1 Region and it has the same location in every Amazon Web Services
  /// account.
  final String? availabilityZoneId;

  /// The name of the Availability Zone in which the mount target is located.
  /// Availability Zones are independently mapped to names for each Amazon Web
  /// Services account. For example, the Availability Zone <code>us-east-1a</code>
  /// for your Amazon Web Services account might not be the same location as
  /// <code>us-east-1a</code> for another Amazon Web Services account.
  final String? availabilityZoneName;

  /// Address at which the file system can be mounted by using the mount target.
  final String? ipAddress;

  /// The IPv6 address for the mount target.
  final String? ipv6Address;

  /// The ID of the network interface that Amazon EFS created when it created the
  /// mount target.
  final String? networkInterfaceId;

  /// Amazon Web Services account ID that owns the resource.
  final String? ownerId;

  /// The virtual private cloud (VPC) ID that the mount target is configured in.
  final String? vpcId;

  MountTargetDescription({
    required this.fileSystemId,
    required this.lifeCycleState,
    required this.mountTargetId,
    required this.subnetId,
    this.availabilityZoneId,
    this.availabilityZoneName,
    this.ipAddress,
    this.ipv6Address,
    this.networkInterfaceId,
    this.ownerId,
    this.vpcId,
  });

  factory MountTargetDescription.fromJson(Map<String, dynamic> json) {
    return MountTargetDescription(
      fileSystemId: (json['FileSystemId'] as String?) ?? '',
      lifeCycleState:
          LifeCycleState.fromString((json['LifeCycleState'] as String?) ?? ''),
      mountTargetId: (json['MountTargetId'] as String?) ?? '',
      subnetId: (json['SubnetId'] as String?) ?? '',
      availabilityZoneId: json['AvailabilityZoneId'] as String?,
      availabilityZoneName: json['AvailabilityZoneName'] as String?,
      ipAddress: json['IpAddress'] as String?,
      ipv6Address: json['Ipv6Address'] as String?,
      networkInterfaceId: json['NetworkInterfaceId'] as String?,
      ownerId: json['OwnerId'] as String?,
      vpcId: json['VpcId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final fileSystemId = this.fileSystemId;
    final lifeCycleState = this.lifeCycleState;
    final mountTargetId = this.mountTargetId;
    final subnetId = this.subnetId;
    final availabilityZoneId = this.availabilityZoneId;
    final availabilityZoneName = this.availabilityZoneName;
    final ipAddress = this.ipAddress;
    final ipv6Address = this.ipv6Address;
    final networkInterfaceId = this.networkInterfaceId;
    final ownerId = this.ownerId;
    final vpcId = this.vpcId;
    return {
      'FileSystemId': fileSystemId,
      'LifeCycleState': lifeCycleState.value,
      'MountTargetId': mountTargetId,
      'SubnetId': subnetId,
      if (availabilityZoneId != null) 'AvailabilityZoneId': availabilityZoneId,
      if (availabilityZoneName != null)
        'AvailabilityZoneName': availabilityZoneName,
      if (ipAddress != null) 'IpAddress': ipAddress,
      if (ipv6Address != null) 'Ipv6Address': ipv6Address,
      if (networkInterfaceId != null) 'NetworkInterfaceId': networkInterfaceId,
      if (ownerId != null) 'OwnerId': ownerId,
      if (vpcId != null) 'VpcId': vpcId,
    };
  }
}

/// Describes the replication configuration for a specific file system.
///
/// @nodoc
class ReplicationConfigurationDescription {
  /// Describes when the replication configuration was created.
  final DateTime creationTime;

  /// An array of destination objects. Only one destination object is supported.
  final List<Destination> destinations;

  /// The Amazon Resource Name (ARN) of the original source EFS file system in the
  /// replication configuration.
  final String originalSourceFileSystemArn;

  /// The Amazon Resource Name (ARN) of the current source file system in the
  /// replication configuration.
  final String sourceFileSystemArn;

  /// The ID of the source Amazon EFS file system that is being replicated.
  final String sourceFileSystemId;

  /// The Amazon Web Services Region in which the source EFS file system is
  /// located.
  final String sourceFileSystemRegion;

  /// ID of the Amazon Web Services account in which the source file system
  /// resides.
  final String? sourceFileSystemOwnerId;

  ReplicationConfigurationDescription({
    required this.creationTime,
    required this.destinations,
    required this.originalSourceFileSystemArn,
    required this.sourceFileSystemArn,
    required this.sourceFileSystemId,
    required this.sourceFileSystemRegion,
    this.sourceFileSystemOwnerId,
  });

  factory ReplicationConfigurationDescription.fromJson(
      Map<String, dynamic> json) {
    return ReplicationConfigurationDescription(
      creationTime: nonNullableTimeStampFromJson(json['CreationTime'] ?? 0),
      destinations: ((json['Destinations'] as List?) ?? const [])
          .nonNulls
          .map((e) => Destination.fromJson(e as Map<String, dynamic>))
          .toList(),
      originalSourceFileSystemArn:
          (json['OriginalSourceFileSystemArn'] as String?) ?? '',
      sourceFileSystemArn: (json['SourceFileSystemArn'] as String?) ?? '',
      sourceFileSystemId: (json['SourceFileSystemId'] as String?) ?? '',
      sourceFileSystemRegion: (json['SourceFileSystemRegion'] as String?) ?? '',
      sourceFileSystemOwnerId: json['SourceFileSystemOwnerId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final creationTime = this.creationTime;
    final destinations = this.destinations;
    final originalSourceFileSystemArn = this.originalSourceFileSystemArn;
    final sourceFileSystemArn = this.sourceFileSystemArn;
    final sourceFileSystemId = this.sourceFileSystemId;
    final sourceFileSystemRegion = this.sourceFileSystemRegion;
    final sourceFileSystemOwnerId = this.sourceFileSystemOwnerId;
    return {
      'CreationTime': unixTimestampToJson(creationTime),
      'Destinations': destinations,
      'OriginalSourceFileSystemArn': originalSourceFileSystemArn,
      'SourceFileSystemArn': sourceFileSystemArn,
      'SourceFileSystemId': sourceFileSystemId,
      'SourceFileSystemRegion': sourceFileSystemRegion,
      if (sourceFileSystemOwnerId != null)
        'SourceFileSystemOwnerId': sourceFileSystemOwnerId,
    };
  }
}

/// @nodoc
class DescribeAccessPointsResponse {
  /// An array of access point descriptions.
  final List<AccessPointDescription>? accessPoints;

  /// Present if there are more access points than returned in the response. You
  /// can use the NextMarker in the subsequent request to fetch the additional
  /// descriptions.
  final String? nextToken;

  DescribeAccessPointsResponse({
    this.accessPoints,
    this.nextToken,
  });

  factory DescribeAccessPointsResponse.fromJson(Map<String, dynamic> json) {
    return DescribeAccessPointsResponse(
      accessPoints: (json['AccessPoints'] as List?)
          ?.nonNulls
          .map(
              (e) => AccessPointDescription.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accessPoints = this.accessPoints;
    final nextToken = this.nextToken;
    return {
      if (accessPoints != null) 'AccessPoints': accessPoints,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeAccountPreferencesResponse {
  /// Present if there are more records than returned in the response. You can use
  /// the <code>NextToken</code> in the subsequent request to fetch the additional
  /// descriptions.
  final String? nextToken;

  /// Describes the resource ID preference setting for the Amazon Web Services
  /// account associated with the user making the request, in the current Amazon
  /// Web Services Region.
  final ResourceIdPreference? resourceIdPreference;

  DescribeAccountPreferencesResponse({
    this.nextToken,
    this.resourceIdPreference,
  });

  factory DescribeAccountPreferencesResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeAccountPreferencesResponse(
      nextToken: json['NextToken'] as String?,
      resourceIdPreference: json['ResourceIdPreference'] != null
          ? ResourceIdPreference.fromJson(
              json['ResourceIdPreference'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final resourceIdPreference = this.resourceIdPreference;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (resourceIdPreference != null)
        'ResourceIdPreference': resourceIdPreference,
    };
  }
}

/// @nodoc
class BackupPolicyDescription {
  /// Describes the file system's backup policy, indicating whether automatic
  /// backups are turned on or off.
  final BackupPolicy? backupPolicy;

  BackupPolicyDescription({
    this.backupPolicy,
  });

  factory BackupPolicyDescription.fromJson(Map<String, dynamic> json) {
    return BackupPolicyDescription(
      backupPolicy: json['BackupPolicy'] != null
          ? BackupPolicy.fromJson(json['BackupPolicy'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final backupPolicy = this.backupPolicy;
    return {
      if (backupPolicy != null) 'BackupPolicy': backupPolicy,
    };
  }
}

/// @nodoc
class FileSystemPolicyDescription {
  /// Specifies the EFS file system to which the <code>FileSystemPolicy</code>
  /// applies.
  final String? fileSystemId;

  /// The JSON formatted <code>FileSystemPolicy</code> for the EFS file system.
  final String? policy;

  FileSystemPolicyDescription({
    this.fileSystemId,
    this.policy,
  });

  factory FileSystemPolicyDescription.fromJson(Map<String, dynamic> json) {
    return FileSystemPolicyDescription(
      fileSystemId: json['FileSystemId'] as String?,
      policy: json['Policy'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final fileSystemId = this.fileSystemId;
    final policy = this.policy;
    return {
      if (fileSystemId != null) 'FileSystemId': fileSystemId,
      if (policy != null) 'Policy': policy,
    };
  }
}

/// @nodoc
class DescribeFileSystemsResponse {
  /// An array of file system descriptions.
  final List<FileSystemDescription>? fileSystems;

  /// Present if provided by caller in the request (String).
  final String? marker;

  /// Present if there are more file systems than returned in the response
  /// (String). You can use the <code>NextMarker</code> in the subsequent request
  /// to fetch the descriptions.
  final String? nextMarker;

  DescribeFileSystemsResponse({
    this.fileSystems,
    this.marker,
    this.nextMarker,
  });

  factory DescribeFileSystemsResponse.fromJson(Map<String, dynamic> json) {
    return DescribeFileSystemsResponse(
      fileSystems: (json['FileSystems'] as List?)
          ?.nonNulls
          .map((e) => FileSystemDescription.fromJson(e as Map<String, dynamic>))
          .toList(),
      marker: json['Marker'] as String?,
      nextMarker: json['NextMarker'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final fileSystems = this.fileSystems;
    final marker = this.marker;
    final nextMarker = this.nextMarker;
    return {
      if (fileSystems != null) 'FileSystems': fileSystems,
      if (marker != null) 'Marker': marker,
      if (nextMarker != null) 'NextMarker': nextMarker,
    };
  }
}

/// @nodoc
class LifecycleConfigurationDescription {
  /// An array of lifecycle management policies. EFS supports a maximum of one
  /// policy per file system.
  final List<LifecyclePolicy>? lifecyclePolicies;

  LifecycleConfigurationDescription({
    this.lifecyclePolicies,
  });

  factory LifecycleConfigurationDescription.fromJson(
      Map<String, dynamic> json) {
    return LifecycleConfigurationDescription(
      lifecyclePolicies: (json['LifecyclePolicies'] as List?)
          ?.nonNulls
          .map((e) => LifecyclePolicy.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final lifecyclePolicies = this.lifecyclePolicies;
    return {
      if (lifecyclePolicies != null) 'LifecyclePolicies': lifecyclePolicies,
    };
  }
}

///
///
/// @nodoc
class DescribeMountTargetsResponse {
  /// If the request included the <code>Marker</code>, the response returns that
  /// value in this field.
  final String? marker;

  /// Returns the file system's mount targets as an array of
  /// <code>MountTargetDescription</code> objects.
  final List<MountTargetDescription>? mountTargets;

  /// If a value is present, there are more mount targets to return. In a
  /// subsequent request, you can provide <code>Marker</code> in your request with
  /// this value to retrieve the next set of mount targets.
  final String? nextMarker;

  DescribeMountTargetsResponse({
    this.marker,
    this.mountTargets,
    this.nextMarker,
  });

  factory DescribeMountTargetsResponse.fromJson(Map<String, dynamic> json) {
    return DescribeMountTargetsResponse(
      marker: json['Marker'] as String?,
      mountTargets: (json['MountTargets'] as List?)
          ?.nonNulls
          .map(
              (e) => MountTargetDescription.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextMarker: json['NextMarker'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final marker = this.marker;
    final mountTargets = this.mountTargets;
    final nextMarker = this.nextMarker;
    return {
      if (marker != null) 'Marker': marker,
      if (mountTargets != null) 'MountTargets': mountTargets,
      if (nextMarker != null) 'NextMarker': nextMarker,
    };
  }
}

/// @nodoc
class DescribeMountTargetSecurityGroupsResponse {
  /// An array of security groups.
  final List<String> securityGroups;

  DescribeMountTargetSecurityGroupsResponse({
    required this.securityGroups,
  });

  factory DescribeMountTargetSecurityGroupsResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeMountTargetSecurityGroupsResponse(
      securityGroups: ((json['SecurityGroups'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final securityGroups = this.securityGroups;
    return {
      'SecurityGroups': securityGroups,
    };
  }
}

/// @nodoc
class DescribeReplicationConfigurationsResponse {
  /// You can use the <code>NextToken</code> from the previous response in a
  /// subsequent request to fetch the additional descriptions.
  final String? nextToken;

  /// The collection of replication configurations that is returned.
  final List<ReplicationConfigurationDescription>? replications;

  DescribeReplicationConfigurationsResponse({
    this.nextToken,
    this.replications,
  });

  factory DescribeReplicationConfigurationsResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeReplicationConfigurationsResponse(
      nextToken: json['NextToken'] as String?,
      replications: (json['Replications'] as List?)
          ?.nonNulls
          .map((e) => ReplicationConfigurationDescription.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final replications = this.replications;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (replications != null) 'Replications': replications,
    };
  }
}

///
///
/// @nodoc
class DescribeTagsResponse {
  /// Returns tags associated with the file system as an array of <code>Tag</code>
  /// objects.
  final List<Tag> tags;

  /// If the request included a <code>Marker</code>, the response returns that
  /// value in this field.
  final String? marker;

  /// If a value is present, there are more tags to return. In a subsequent
  /// request, you can provide the value of <code>NextMarker</code> as the value
  /// of the <code>Marker</code> parameter in your next request to retrieve the
  /// next set of tags.
  final String? nextMarker;

  DescribeTagsResponse({
    required this.tags,
    this.marker,
    this.nextMarker,
  });

  factory DescribeTagsResponse.fromJson(Map<String, dynamic> json) {
    return DescribeTagsResponse(
      tags: ((json['Tags'] as List?) ?? const [])
          .nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
      marker: json['Marker'] as String?,
      nextMarker: json['NextMarker'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final tags = this.tags;
    final marker = this.marker;
    final nextMarker = this.nextMarker;
    return {
      'Tags': tags,
      if (marker != null) 'Marker': marker,
      if (nextMarker != null) 'NextMarker': nextMarker,
    };
  }
}

/// @nodoc
class ListTagsForResourceResponse {
  /// <code>NextToken</code> is present if the response payload is paginated. You
  /// can use <code>NextToken</code> in a subsequent request to fetch the next
  /// page of access point descriptions.
  final String? nextToken;

  /// An array of the tags for the specified EFS resource.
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
class PutAccountPreferencesResponse {
  final ResourceIdPreference? resourceIdPreference;

  PutAccountPreferencesResponse({
    this.resourceIdPreference,
  });

  factory PutAccountPreferencesResponse.fromJson(Map<String, dynamic> json) {
    return PutAccountPreferencesResponse(
      resourceIdPreference: json['ResourceIdPreference'] != null
          ? ResourceIdPreference.fromJson(
              json['ResourceIdPreference'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final resourceIdPreference = this.resourceIdPreference;
    return {
      if (resourceIdPreference != null)
        'ResourceIdPreference': resourceIdPreference,
    };
  }
}

/// Describes the protection on a file system.
///
/// @nodoc
class FileSystemProtectionDescription {
  /// The status of the file system's replication overwrite protection.
  ///
  /// <ul>
  /// <li>
  /// <code>ENABLED</code> – The file system cannot be used as the destination
  /// file system in a replication configuration. The file system is writeable.
  /// Replication overwrite protection is <code>ENABLED</code> by default.
  /// </li>
  /// <li>
  /// <code>DISABLED</code> – The file system can be used as the destination file
  /// system in a replication configuration. The file system is read-only and can
  /// only be modified by EFS replication.
  /// </li>
  /// <li>
  /// <code>REPLICATING</code> – The file system is being used as the destination
  /// file system in a replication configuration. The file system is read-only and
  /// is modified only by EFS replication.
  /// </li>
  /// </ul>
  /// If the replication configuration is deleted, the file system's replication
  /// overwrite protection is re-enabled, the file system becomes writeable.
  final ReplicationOverwriteProtection? replicationOverwriteProtection;

  FileSystemProtectionDescription({
    this.replicationOverwriteProtection,
  });

  factory FileSystemProtectionDescription.fromJson(Map<String, dynamic> json) {
    return FileSystemProtectionDescription(
      replicationOverwriteProtection:
          (json['ReplicationOverwriteProtection'] as String?)
              ?.let(ReplicationOverwriteProtection.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final replicationOverwriteProtection = this.replicationOverwriteProtection;
    return {
      if (replicationOverwriteProtection != null)
        'ReplicationOverwriteProtection': replicationOverwriteProtection.value,
    };
  }
}

/// @nodoc
class ReplicationOverwriteProtection {
  static const enabled = ReplicationOverwriteProtection._('ENABLED');
  static const disabled = ReplicationOverwriteProtection._('DISABLED');
  static const replicating = ReplicationOverwriteProtection._('REPLICATING');

  final String value;

  const ReplicationOverwriteProtection._(this.value);

  static const values = [enabled, disabled, replicating];

  static ReplicationOverwriteProtection fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ReplicationOverwriteProtection._(value));

  @override
  bool operator ==(other) =>
      other is ReplicationOverwriteProtection && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ThroughputMode {
  static const bursting = ThroughputMode._('bursting');
  static const provisioned = ThroughputMode._('provisioned');
  static const elastic = ThroughputMode._('elastic');

  final String value;

  const ThroughputMode._(this.value);

  static const values = [bursting, provisioned, elastic];

  static ThroughputMode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ThroughputMode._(value));

  @override
  bool operator ==(other) => other is ThroughputMode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A tag is a key-value pair. Allowed characters are letters, white space, and
/// numbers that can be represented in UTF-8, and the following
/// characters:<code> + - = . _ : /</code>.
///
/// @nodoc
class Tag {
  /// The tag key (String). The key can't start with <code>aws:</code>.
  final String key;

  /// The value of the tag key.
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

/// Describes a policy used by lifecycle management that specifies when to
/// transition files into and out of storage classes. For more information, see
/// <a
/// href="https://docs.aws.amazon.com/efs/latest/ug/lifecycle-management-efs.html">Managing
/// file system storage</a>.
/// <note>
/// When using the <code>put-lifecycle-configuration</code> CLI command or the
/// <code>PutLifecycleConfiguration</code> API action, Amazon EFS requires that
/// each <code>LifecyclePolicy</code> object have only a single transition. This
/// means that in a request body, <code>LifecyclePolicies</code> must be
/// structured as an array of <code>LifecyclePolicy</code> objects, one object
/// for each transition. For more information, see the request examples in
/// <a>PutLifecycleConfiguration</a>.
/// </note>
///
/// @nodoc
class LifecyclePolicy {
  /// The number of days after files were last accessed in primary storage (the
  /// Standard storage class) at which to move them to Archive storage. Metadata
  /// operations such as listing the contents of a directory don't count as file
  /// access events.
  final TransitionToArchiveRules? transitionToArchive;

  /// The number of days after files were last accessed in primary storage (the
  /// Standard storage class) at which to move them to Infrequent Access (IA)
  /// storage. Metadata operations such as listing the contents of a directory
  /// don't count as file access events.
  final TransitionToIARules? transitionToIA;

  /// Whether to move files back to primary (Standard) storage after they are
  /// accessed in IA or Archive storage. Metadata operations such as listing the
  /// contents of a directory don't count as file access events.
  final TransitionToPrimaryStorageClassRules? transitionToPrimaryStorageClass;

  LifecyclePolicy({
    this.transitionToArchive,
    this.transitionToIA,
    this.transitionToPrimaryStorageClass,
  });

  factory LifecyclePolicy.fromJson(Map<String, dynamic> json) {
    return LifecyclePolicy(
      transitionToArchive: (json['TransitionToArchive'] as String?)
          ?.let(TransitionToArchiveRules.fromString),
      transitionToIA: (json['TransitionToIA'] as String?)
          ?.let(TransitionToIARules.fromString),
      transitionToPrimaryStorageClass:
          (json['TransitionToPrimaryStorageClass'] as String?)
              ?.let(TransitionToPrimaryStorageClassRules.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final transitionToArchive = this.transitionToArchive;
    final transitionToIA = this.transitionToIA;
    final transitionToPrimaryStorageClass =
        this.transitionToPrimaryStorageClass;
    return {
      if (transitionToArchive != null)
        'TransitionToArchive': transitionToArchive.value,
      if (transitionToIA != null) 'TransitionToIA': transitionToIA.value,
      if (transitionToPrimaryStorageClass != null)
        'TransitionToPrimaryStorageClass':
            transitionToPrimaryStorageClass.value,
    };
  }
}

/// @nodoc
class TransitionToIARules {
  static const after_7Days = TransitionToIARules._('AFTER_7_DAYS');
  static const after_14Days = TransitionToIARules._('AFTER_14_DAYS');
  static const after_30Days = TransitionToIARules._('AFTER_30_DAYS');
  static const after_60Days = TransitionToIARules._('AFTER_60_DAYS');
  static const after_90Days = TransitionToIARules._('AFTER_90_DAYS');
  static const after_1Day = TransitionToIARules._('AFTER_1_DAY');
  static const after_180Days = TransitionToIARules._('AFTER_180_DAYS');
  static const after_270Days = TransitionToIARules._('AFTER_270_DAYS');
  static const after_365Days = TransitionToIARules._('AFTER_365_DAYS');

  final String value;

  const TransitionToIARules._(this.value);

  static const values = [
    after_7Days,
    after_14Days,
    after_30Days,
    after_60Days,
    after_90Days,
    after_1Day,
    after_180Days,
    after_270Days,
    after_365Days
  ];

  static TransitionToIARules fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TransitionToIARules._(value));

  @override
  bool operator ==(other) =>
      other is TransitionToIARules && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class TransitionToPrimaryStorageClassRules {
  static const after_1Access =
      TransitionToPrimaryStorageClassRules._('AFTER_1_ACCESS');

  final String value;

  const TransitionToPrimaryStorageClassRules._(this.value);

  static const values = [after_1Access];

  static TransitionToPrimaryStorageClassRules fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TransitionToPrimaryStorageClassRules._(value));

  @override
  bool operator ==(other) =>
      other is TransitionToPrimaryStorageClassRules && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class TransitionToArchiveRules {
  static const after_1Day = TransitionToArchiveRules._('AFTER_1_DAY');
  static const after_7Days = TransitionToArchiveRules._('AFTER_7_DAYS');
  static const after_14Days = TransitionToArchiveRules._('AFTER_14_DAYS');
  static const after_30Days = TransitionToArchiveRules._('AFTER_30_DAYS');
  static const after_60Days = TransitionToArchiveRules._('AFTER_60_DAYS');
  static const after_90Days = TransitionToArchiveRules._('AFTER_90_DAYS');
  static const after_180Days = TransitionToArchiveRules._('AFTER_180_DAYS');
  static const after_270Days = TransitionToArchiveRules._('AFTER_270_DAYS');
  static const after_365Days = TransitionToArchiveRules._('AFTER_365_DAYS');

  final String value;

  const TransitionToArchiveRules._(this.value);

  static const values = [
    after_1Day,
    after_7Days,
    after_14Days,
    after_30Days,
    after_60Days,
    after_90Days,
    after_180Days,
    after_270Days,
    after_365Days
  ];

  static TransitionToArchiveRules fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TransitionToArchiveRules._(value));

  @override
  bool operator ==(other) =>
      other is TransitionToArchiveRules && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The backup policy for the file system used to create automatic daily
/// backups. If status has a value of <code>ENABLED</code>, the file system is
/// being automatically backed up. For more information, see <a
/// href="https://docs.aws.amazon.com/efs/latest/ug/awsbackup.html#automatic-backups">Automatic
/// backups</a>.
///
/// @nodoc
class BackupPolicy {
  /// Describes the status of the file system's backup policy.
  ///
  /// <ul>
  /// <li>
  /// <b> <code>ENABLED</code> </b> – EFS is automatically backing up the file
  /// system.
  /// </li>
  /// <li>
  /// <b> <code>ENABLING</code> </b> – EFS is turning on automatic backups for the
  /// file system.
  /// </li>
  /// <li>
  /// <b> <code>DISABLED</code> </b> – Automatic back ups are turned off for the
  /// file system.
  /// </li>
  /// <li>
  /// <b> <code>DISABLING</code> </b> – EFS is turning off automatic backups for
  /// the file system.
  /// </li>
  /// </ul>
  final Status status;

  BackupPolicy({
    required this.status,
  });

  factory BackupPolicy.fromJson(Map<String, dynamic> json) {
    return BackupPolicy(
      status: Status.fromString((json['Status'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    return {
      'Status': status.value,
    };
  }
}

/// @nodoc
class Status {
  static const enabled = Status._('ENABLED');
  static const enabling = Status._('ENABLING');
  static const disabled = Status._('DISABLED');
  static const disabling = Status._('DISABLING');

  final String value;

  const Status._(this.value);

  static const values = [enabled, enabling, disabled, disabling];

  static Status fromString(String value) =>
      values.firstWhere((e) => e.value == value, orElse: () => Status._(value));

  @override
  bool operator ==(other) => other is Status && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the resource type and its ID preference for the user's Amazon Web
/// Services account, in the current Amazon Web Services Region.
///
/// @nodoc
class ResourceIdPreference {
  /// Identifies the EFS resource ID preference, either <code>LONG_ID</code> (17
  /// characters) or <code>SHORT_ID</code> (8 characters).
  final ResourceIdType? resourceIdType;

  /// Identifies the Amazon EFS resources to which the ID preference setting
  /// applies, <code>FILE_SYSTEM</code> and <code>MOUNT_TARGET</code>.
  final List<Resource>? resources;

  ResourceIdPreference({
    this.resourceIdType,
    this.resources,
  });

  factory ResourceIdPreference.fromJson(Map<String, dynamic> json) {
    return ResourceIdPreference(
      resourceIdType:
          (json['ResourceIdType'] as String?)?.let(ResourceIdType.fromString),
      resources: (json['Resources'] as List?)
          ?.nonNulls
          .map((e) => Resource.fromString((e as String)))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final resourceIdType = this.resourceIdType;
    final resources = this.resources;
    return {
      if (resourceIdType != null) 'ResourceIdType': resourceIdType.value,
      if (resources != null)
        'Resources': resources.map((e) => e.value).toList(),
    };
  }
}

/// A preference indicating a choice to use 63bit/32bit IDs for all applicable
/// resources.
///
/// @nodoc
class ResourceIdType {
  static const longId = ResourceIdType._('LONG_ID');
  static const shortId = ResourceIdType._('SHORT_ID');

  final String value;

  const ResourceIdType._(this.value);

  static const values = [longId, shortId];

  static ResourceIdType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResourceIdType._(value));

  @override
  bool operator ==(other) => other is ResourceIdType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// An EFS resource, for example a file system or a mount target.
///
/// @nodoc
class Resource {
  static const fileSystem = Resource._('FILE_SYSTEM');
  static const mountTarget = Resource._('MOUNT_TARGET');

  final String value;

  const Resource._(this.value);

  static const values = [fileSystem, mountTarget];

  static Resource fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => Resource._(value));

  @override
  bool operator ==(other) => other is Resource && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class DeletionMode {
  static const allConfigurations = DeletionMode._('ALL_CONFIGURATIONS');
  static const localConfigurationOnly =
      DeletionMode._('LOCAL_CONFIGURATION_ONLY');

  final String value;

  const DeletionMode._(this.value);

  static const values = [allConfigurations, localConfigurationOnly];

  static DeletionMode fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => DeletionMode._(value));

  @override
  bool operator ==(other) => other is DeletionMode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the destination file system in the replication configuration.
///
/// @nodoc
class Destination {
  /// The ID of the destination Amazon EFS file system.
  final String fileSystemId;

  /// The Amazon Web Services Region in which the destination file system is
  /// located.
  final String region;

  /// Describes the status of the replication configuration. For more information
  /// about replication status, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/awsbackup.html#restoring-backup-efsmonitoring-replication-status.html">Viewing
  /// replication details</a> in the <i>Amazon EFS User Guide</i>.
  final ReplicationStatus status;

  /// The time when the most recent sync was successfully completed on the
  /// destination file system. Any changes to data on the source file system that
  /// occurred before this time have been successfully replicated to the
  /// destination file system. Any changes that occurred after this time might not
  /// be fully replicated.
  final DateTime? lastReplicatedTimestamp;

  /// ID of the Amazon Web Services account in which the destination file system
  /// resides.
  final String? ownerId;

  /// Amazon Resource Name (ARN) of the IAM role in the source account that allows
  /// Amazon EFS to perform replication on its behalf. This is optional for
  /// same-account replication and required for cross-account replication.
  final String? roleArn;

  /// Message that provides details about the <code>PAUSED</code> or
  /// <code>ERRROR</code> state of the replication destination configuration. For
  /// more information about replication status messages, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/awsbackup.html#restoring-backup-efsmonitoring-replication-status.html">Viewing
  /// replication details</a> in the <i>Amazon EFS User Guide</i>.
  final String? statusMessage;

  Destination({
    required this.fileSystemId,
    required this.region,
    required this.status,
    this.lastReplicatedTimestamp,
    this.ownerId,
    this.roleArn,
    this.statusMessage,
  });

  factory Destination.fromJson(Map<String, dynamic> json) {
    return Destination(
      fileSystemId: (json['FileSystemId'] as String?) ?? '',
      region: (json['Region'] as String?) ?? '',
      status: ReplicationStatus.fromString((json['Status'] as String?) ?? ''),
      lastReplicatedTimestamp:
          timeStampFromJson(json['LastReplicatedTimestamp']),
      ownerId: json['OwnerId'] as String?,
      roleArn: json['RoleArn'] as String?,
      statusMessage: json['StatusMessage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final fileSystemId = this.fileSystemId;
    final region = this.region;
    final status = this.status;
    final lastReplicatedTimestamp = this.lastReplicatedTimestamp;
    final ownerId = this.ownerId;
    final roleArn = this.roleArn;
    final statusMessage = this.statusMessage;
    return {
      'FileSystemId': fileSystemId,
      'Region': region,
      'Status': status.value,
      if (lastReplicatedTimestamp != null)
        'LastReplicatedTimestamp': unixTimestampToJson(lastReplicatedTimestamp),
      if (ownerId != null) 'OwnerId': ownerId,
      if (roleArn != null) 'RoleArn': roleArn,
      if (statusMessage != null) 'StatusMessage': statusMessage,
    };
  }
}

/// @nodoc
class ReplicationStatus {
  static const enabled = ReplicationStatus._('ENABLED');
  static const enabling = ReplicationStatus._('ENABLING');
  static const deleting = ReplicationStatus._('DELETING');
  static const error = ReplicationStatus._('ERROR');
  static const paused = ReplicationStatus._('PAUSED');
  static const pausing = ReplicationStatus._('PAUSING');

  final String value;

  const ReplicationStatus._(this.value);

  static const values = [enabled, enabling, deleting, error, paused, pausing];

  static ReplicationStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ReplicationStatus._(value));

  @override
  bool operator ==(other) => other is ReplicationStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the new or existing destination file system for the replication
/// configuration.
///
/// <ul>
/// <li>
/// If you want to replicate to a new file system, do not specify the File
/// System ID for the destination file system. Amazon EFS creates a new, empty
/// file system. For One Zone storage, specify the Availability Zone to create
/// the file system in. To use an Key Management Service key other than the
/// default KMS key, then specify it. For more information, see <a
/// href="https://docs.aws.amazon.com/efs/latest/ug/create-replication.html">Configuring
/// replication to new Amazon EFS file system</a> in the <i>Amazon EFS User
/// Guide</i>.
/// <note>
/// After the file system is created, you cannot change the KMS key or the
/// performance mode.
/// </note> </li>
/// <li>
/// If you want to replicate to an existing file system that's in the same
/// account as the source file system, then you need to provide the ID or Amazon
/// Resource Name (ARN) of the file system to which to replicate. The file
/// system's replication overwrite protection must be disabled. For more
/// information, see <a
/// href="https://docs.aws.amazon.com/efs/latest/ug/efs-replication#replicate-existing-destination">Replicating
/// to an existing file system</a> in the <i>Amazon EFS User Guide</i>.
/// </li>
/// <li>
/// If you are replicating the file system to a file system that's in a
/// different account than the source file system (cross-account replication),
/// you need to provide the ARN for the file system and the IAM role that allows
/// Amazon EFS to perform replication on the destination account. The file
/// system's replication overwrite protection must be disabled. For more
/// information, see <a
/// href="https://docs.aws.amazon.com/efs/latest/ug/cross-account-replication.html">Replicating
/// across Amazon Web Services accounts</a> in the <i>Amazon EFS User Guide</i>.
/// </li>
/// </ul>
///
/// @nodoc
class DestinationToCreate {
  /// To create a file system that uses One Zone storage, specify the name of the
  /// Availability Zone in which to create the destination file system.
  final String? availabilityZoneName;

  /// The ID or ARN of the file system to use for the destination. For
  /// cross-account replication, this must be an ARN. The file system's
  /// replication overwrite replication must be disabled. If no ID or ARN is
  /// specified, then a new file system is created.
  /// <note>
  /// When you initially configure replication to an existing file system, Amazon
  /// EFS writes data to or removes existing data from the destination file system
  /// to match data in the source file system. If you don't want to change data in
  /// the destination file system, then you should replicate to a new file system
  /// instead. For more information, see <a
  /// href="https://docs.aws.amazon.com/efs/latest/ug/create-replication.html">https://docs.aws.amazon.com/efs/latest/ug/create-replication.html</a>.
  /// </note>
  final String? fileSystemId;

  /// Specify the Key Management Service (KMS) key that you want to use to encrypt
  /// the destination file system. If you do not specify a KMS key, Amazon EFS
  /// uses your default KMS key for Amazon EFS,
  /// <code>/aws/elasticfilesystem</code>. This ID can be in one of the following
  /// formats:
  ///
  /// <ul>
  /// <li>
  /// Key ID - The unique identifier of the key, for example
  /// <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>.
  /// </li>
  /// <li>
  /// ARN - The ARN for the key, for example
  /// <code>arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>.
  /// </li>
  /// <li>
  /// Key alias - A previously created display name for a key, for example
  /// <code>alias/projectKey1</code>.
  /// </li>
  /// <li>
  /// Key alias ARN - The ARN for a key alias, for example
  /// <code>arn:aws:kms:us-west-2:444455556666:alias/projectKey1</code>.
  /// </li>
  /// </ul>
  final String? kmsKeyId;

  /// To create a file system that uses Regional storage, specify the Amazon Web
  /// Services Region in which to create the destination file system. The Region
  /// must be enabled for the Amazon Web Services account that owns the source
  /// file system. For more information, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/rande-manage.html#rande-manage-enable">Managing
  /// Amazon Web Services Regions</a> in the <i>Amazon Web Services General
  /// Reference Reference Guide</i>.
  final String? region;

  /// Amazon Resource Name (ARN) of the IAM role in the source account that allows
  /// Amazon EFS to perform replication on its behalf. This is optional for
  /// same-account replication and required for cross-account replication.
  final String? roleArn;

  DestinationToCreate({
    this.availabilityZoneName,
    this.fileSystemId,
    this.kmsKeyId,
    this.region,
    this.roleArn,
  });

  Map<String, dynamic> toJson() {
    final availabilityZoneName = this.availabilityZoneName;
    final fileSystemId = this.fileSystemId;
    final kmsKeyId = this.kmsKeyId;
    final region = this.region;
    final roleArn = this.roleArn;
    return {
      if (availabilityZoneName != null)
        'AvailabilityZoneName': availabilityZoneName,
      if (fileSystemId != null) 'FileSystemId': fileSystemId,
      if (kmsKeyId != null) 'KmsKeyId': kmsKeyId,
      if (region != null) 'Region': region,
      if (roleArn != null) 'RoleArn': roleArn,
    };
  }
}

/// @nodoc
class LifeCycleState {
  static const creating = LifeCycleState._('creating');
  static const available = LifeCycleState._('available');
  static const updating = LifeCycleState._('updating');
  static const deleting = LifeCycleState._('deleting');
  static const deleted = LifeCycleState._('deleted');
  static const error = LifeCycleState._('error');

  final String value;

  const LifeCycleState._(this.value);

  static const values = [
    creating,
    available,
    updating,
    deleting,
    deleted,
    error
  ];

  static LifeCycleState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => LifeCycleState._(value));

  @override
  bool operator ==(other) => other is LifeCycleState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class IpAddressType {
  static const ipv4Only = IpAddressType._('IPV4_ONLY');
  static const ipv6Only = IpAddressType._('IPV6_ONLY');
  static const dualStack = IpAddressType._('DUAL_STACK');

  final String value;

  const IpAddressType._(this.value);

  static const values = [ipv4Only, ipv6Only, dualStack];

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

/// The latest known metered size (in bytes) of data stored in the file system,
/// in its <code>Value</code> field, and the time at which that size was
/// determined in its <code>Timestamp</code> field. The value doesn't represent
/// the size of a consistent snapshot of the file system, but it is eventually
/// consistent when there are no writes to the file system. That is, the value
/// represents the actual size only if the file system is not modified for a
/// period longer than a couple of hours. Otherwise, the value is not
/// necessarily the exact size the file system was at any instant in time.
///
/// @nodoc
class FileSystemSize {
  /// The latest known metered size (in bytes) of data stored in the file system.
  final int value;

  /// The time at which the size of data, returned in the <code>Value</code>
  /// field, was determined. The value is the integer number of seconds since
  /// 1970-01-01T00:00:00Z.
  final DateTime? timestamp;

  /// The latest known metered size (in bytes) of data stored in the Archive
  /// storage class.
  final int? valueInArchive;

  /// The latest known metered size (in bytes) of data stored in the Infrequent
  /// Access storage class.
  final int? valueInIA;

  /// The latest known metered size (in bytes) of data stored in the Standard
  /// storage class.
  final int? valueInStandard;

  FileSystemSize({
    required this.value,
    this.timestamp,
    this.valueInArchive,
    this.valueInIA,
    this.valueInStandard,
  });

  factory FileSystemSize.fromJson(Map<String, dynamic> json) {
    return FileSystemSize(
      value: (json['Value'] as int?) ?? 0,
      timestamp: timeStampFromJson(json['Timestamp']),
      valueInArchive: json['ValueInArchive'] as int?,
      valueInIA: json['ValueInIA'] as int?,
      valueInStandard: json['ValueInStandard'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final value = this.value;
    final timestamp = this.timestamp;
    final valueInArchive = this.valueInArchive;
    final valueInIA = this.valueInIA;
    final valueInStandard = this.valueInStandard;
    return {
      'Value': value,
      if (timestamp != null) 'Timestamp': unixTimestampToJson(timestamp),
      if (valueInArchive != null) 'ValueInArchive': valueInArchive,
      if (valueInIA != null) 'ValueInIA': valueInIA,
      if (valueInStandard != null) 'ValueInStandard': valueInStandard,
    };
  }
}

/// @nodoc
class PerformanceMode {
  static const generalPurpose = PerformanceMode._('generalPurpose');
  static const maxIO = PerformanceMode._('maxIO');

  final String value;

  const PerformanceMode._(this.value);

  static const values = [generalPurpose, maxIO];

  static PerformanceMode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PerformanceMode._(value));

  @override
  bool operator ==(other) => other is PerformanceMode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The full POSIX identity, including the user ID, group ID, and any secondary
/// group IDs, on the access point that is used for all file system operations
/// performed by NFS clients using the access point.
///
/// @nodoc
class PosixUser {
  /// The POSIX group ID used for all file system operations using this access
  /// point.
  final int gid;

  /// The POSIX user ID used for all file system operations using this access
  /// point.
  final int uid;

  /// Secondary POSIX group IDs used for all file system operations using this
  /// access point.
  final List<int>? secondaryGids;

  PosixUser({
    required this.gid,
    required this.uid,
    this.secondaryGids,
  });

  factory PosixUser.fromJson(Map<String, dynamic> json) {
    return PosixUser(
      gid: (json['Gid'] as int?) ?? 0,
      uid: (json['Uid'] as int?) ?? 0,
      secondaryGids: (json['SecondaryGids'] as List?)
          ?.nonNulls
          .map((e) => e as int)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final gid = this.gid;
    final uid = this.uid;
    final secondaryGids = this.secondaryGids;
    return {
      'Gid': gid,
      'Uid': uid,
      if (secondaryGids != null) 'SecondaryGids': secondaryGids,
    };
  }
}

/// Specifies the directory on the Amazon EFS file system that the access point
/// provides access to. The access point exposes the specified file system path
/// as the root directory of your file system to applications using the access
/// point. NFS clients using the access point can only access data in the access
/// point's <code>RootDirectory</code> and its subdirectories.
///
/// @nodoc
class RootDirectory {
  /// (Optional) Specifies the POSIX IDs and permissions to apply to the access
  /// point's <code>RootDirectory</code>. If the <code>RootDirectory</code> >
  /// <code>Path</code> specified does not exist, EFS creates the root directory
  /// using the <code>CreationInfo</code> settings when a client connects to an
  /// access point. When specifying the <code>CreationInfo</code>, you must
  /// provide values for all properties.
  /// <important>
  /// If you do not provide <code>CreationInfo</code> and the specified
  /// <code>RootDirectory</code> > <code>Path</code> does not exist, attempts to
  /// mount the file system using the access point will fail.
  /// </important>
  final CreationInfo? creationInfo;

  /// Specifies the path on the EFS file system to expose as the root directory to
  /// NFS clients using the access point to access the EFS file system. A path can
  /// have up to four subdirectories. If the specified path does not exist, you
  /// are required to provide the <code>CreationInfo</code>.
  final String? path;

  RootDirectory({
    this.creationInfo,
    this.path,
  });

  factory RootDirectory.fromJson(Map<String, dynamic> json) {
    return RootDirectory(
      creationInfo: json['CreationInfo'] != null
          ? CreationInfo.fromJson(json['CreationInfo'] as Map<String, dynamic>)
          : null,
      path: json['Path'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final creationInfo = this.creationInfo;
    final path = this.path;
    return {
      if (creationInfo != null) 'CreationInfo': creationInfo,
      if (path != null) 'Path': path,
    };
  }
}

/// Required if the <code>RootDirectory</code> > <code>Path</code> specified
/// does not exist. Specifies the POSIX IDs and permissions to apply to the
/// access point's <code>RootDirectory</code> > <code>Path</code>. If the access
/// point root directory does not exist, EFS creates it with these settings when
/// a client connects to the access point. When specifying
/// <code>CreationInfo</code>, you must include values for all properties.
///
/// Amazon EFS creates a root directory only if you have provided the
/// CreationInfo: OwnUid, OwnGID, and permissions for the directory. If you do
/// not provide this information, Amazon EFS does not create the root directory.
/// If the root directory does not exist, attempts to mount using the access
/// point will fail.
/// <important>
/// If you do not provide <code>CreationInfo</code> and the specified
/// <code>RootDirectory</code> does not exist, attempts to mount the file system
/// using the access point will fail.
/// </important>
///
/// @nodoc
class CreationInfo {
  /// Specifies the POSIX group ID to apply to the <code>RootDirectory</code>.
  /// Accepts values from 0 to 2^32 (4294967295).
  final int ownerGid;

  /// Specifies the POSIX user ID to apply to the <code>RootDirectory</code>.
  /// Accepts values from 0 to 2^32 (4294967295).
  final int ownerUid;

  /// Specifies the POSIX permissions to apply to the <code>RootDirectory</code>,
  /// in the format of an octal number representing the file's mode bits.
  final String permissions;

  CreationInfo({
    required this.ownerGid,
    required this.ownerUid,
    required this.permissions,
  });

  factory CreationInfo.fromJson(Map<String, dynamic> json) {
    return CreationInfo(
      ownerGid: (json['OwnerGid'] as int?) ?? 0,
      ownerUid: (json['OwnerUid'] as int?) ?? 0,
      permissions: (json['Permissions'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final ownerGid = this.ownerGid;
    final ownerUid = this.ownerUid;
    final permissions = this.permissions;
    return {
      'OwnerGid': ownerGid,
      'OwnerUid': ownerUid,
      'Permissions': permissions,
    };
  }
}

/// @nodoc
class AccessPointAlreadyExists extends _s.GenericAwsException {
  AccessPointAlreadyExists({String? type, String? message})
      : super(type: type, code: 'AccessPointAlreadyExists', message: message);
}

/// @nodoc
class AccessPointLimitExceeded extends _s.GenericAwsException {
  AccessPointLimitExceeded({String? type, String? message})
      : super(type: type, code: 'AccessPointLimitExceeded', message: message);
}

/// @nodoc
class AccessPointNotFound extends _s.GenericAwsException {
  AccessPointNotFound({String? type, String? message})
      : super(type: type, code: 'AccessPointNotFound', message: message);
}

/// @nodoc
class AvailabilityZonesMismatch extends _s.GenericAwsException {
  AvailabilityZonesMismatch({String? type, String? message})
      : super(type: type, code: 'AvailabilityZonesMismatch', message: message);
}

/// @nodoc
class BadRequest extends _s.GenericAwsException {
  BadRequest({String? type, String? message})
      : super(type: type, code: 'BadRequest', message: message);
}

/// @nodoc
class ConflictException extends _s.GenericAwsException {
  ConflictException({String? type, String? message})
      : super(type: type, code: 'ConflictException', message: message);
}

/// @nodoc
class DependencyTimeout extends _s.GenericAwsException {
  DependencyTimeout({String? type, String? message})
      : super(type: type, code: 'DependencyTimeout', message: message);
}

/// @nodoc
class FileSystemAlreadyExists extends _s.GenericAwsException {
  FileSystemAlreadyExists({String? type, String? message})
      : super(type: type, code: 'FileSystemAlreadyExists', message: message);
}

/// @nodoc
class FileSystemInUse extends _s.GenericAwsException {
  FileSystemInUse({String? type, String? message})
      : super(type: type, code: 'FileSystemInUse', message: message);
}

/// @nodoc
class FileSystemLimitExceeded extends _s.GenericAwsException {
  FileSystemLimitExceeded({String? type, String? message})
      : super(type: type, code: 'FileSystemLimitExceeded', message: message);
}

/// @nodoc
class FileSystemNotFound extends _s.GenericAwsException {
  FileSystemNotFound({String? type, String? message})
      : super(type: type, code: 'FileSystemNotFound', message: message);
}

/// @nodoc
class IncorrectFileSystemLifeCycleState extends _s.GenericAwsException {
  IncorrectFileSystemLifeCycleState({String? type, String? message})
      : super(
            type: type,
            code: 'IncorrectFileSystemLifeCycleState',
            message: message);
}

/// @nodoc
class IncorrectMountTargetState extends _s.GenericAwsException {
  IncorrectMountTargetState({String? type, String? message})
      : super(type: type, code: 'IncorrectMountTargetState', message: message);
}

/// @nodoc
class InsufficientThroughputCapacity extends _s.GenericAwsException {
  InsufficientThroughputCapacity({String? type, String? message})
      : super(
            type: type,
            code: 'InsufficientThroughputCapacity',
            message: message);
}

/// @nodoc
class InternalServerError extends _s.GenericAwsException {
  InternalServerError({String? type, String? message})
      : super(type: type, code: 'InternalServerError', message: message);
}

/// @nodoc
class InvalidPolicyException extends _s.GenericAwsException {
  InvalidPolicyException({String? type, String? message})
      : super(type: type, code: 'InvalidPolicyException', message: message);
}

/// @nodoc
class IpAddressInUse extends _s.GenericAwsException {
  IpAddressInUse({String? type, String? message})
      : super(type: type, code: 'IpAddressInUse', message: message);
}

/// @nodoc
class MountTargetConflict extends _s.GenericAwsException {
  MountTargetConflict({String? type, String? message})
      : super(type: type, code: 'MountTargetConflict', message: message);
}

/// @nodoc
class MountTargetNotFound extends _s.GenericAwsException {
  MountTargetNotFound({String? type, String? message})
      : super(type: type, code: 'MountTargetNotFound', message: message);
}

/// @nodoc
class NetworkInterfaceLimitExceeded extends _s.GenericAwsException {
  NetworkInterfaceLimitExceeded({String? type, String? message})
      : super(
            type: type,
            code: 'NetworkInterfaceLimitExceeded',
            message: message);
}

/// @nodoc
class NoFreeAddressesInSubnet extends _s.GenericAwsException {
  NoFreeAddressesInSubnet({String? type, String? message})
      : super(type: type, code: 'NoFreeAddressesInSubnet', message: message);
}

/// @nodoc
class PolicyNotFound extends _s.GenericAwsException {
  PolicyNotFound({String? type, String? message})
      : super(type: type, code: 'PolicyNotFound', message: message);
}

/// @nodoc
class ReplicationAlreadyExists extends _s.GenericAwsException {
  ReplicationAlreadyExists({String? type, String? message})
      : super(type: type, code: 'ReplicationAlreadyExists', message: message);
}

/// @nodoc
class ReplicationNotFound extends _s.GenericAwsException {
  ReplicationNotFound({String? type, String? message})
      : super(type: type, code: 'ReplicationNotFound', message: message);
}

/// @nodoc
class SecurityGroupLimitExceeded extends _s.GenericAwsException {
  SecurityGroupLimitExceeded({String? type, String? message})
      : super(type: type, code: 'SecurityGroupLimitExceeded', message: message);
}

/// @nodoc
class SecurityGroupNotFound extends _s.GenericAwsException {
  SecurityGroupNotFound({String? type, String? message})
      : super(type: type, code: 'SecurityGroupNotFound', message: message);
}

/// @nodoc
class SubnetNotFound extends _s.GenericAwsException {
  SubnetNotFound({String? type, String? message})
      : super(type: type, code: 'SubnetNotFound', message: message);
}

/// @nodoc
class ThrottlingException extends _s.GenericAwsException {
  ThrottlingException({String? type, String? message})
      : super(type: type, code: 'ThrottlingException', message: message);
}

/// @nodoc
class ThroughputLimitExceeded extends _s.GenericAwsException {
  ThroughputLimitExceeded({String? type, String? message})
      : super(type: type, code: 'ThroughputLimitExceeded', message: message);
}

/// @nodoc
class TooManyRequests extends _s.GenericAwsException {
  TooManyRequests({String? type, String? message})
      : super(type: type, code: 'TooManyRequests', message: message);
}

/// @nodoc
class UnsupportedAvailabilityZone extends _s.GenericAwsException {
  UnsupportedAvailabilityZone({String? type, String? message})
      : super(
            type: type, code: 'UnsupportedAvailabilityZone', message: message);
}

/// @nodoc
class ValidationException extends _s.GenericAwsException {
  ValidationException({String? type, String? message})
      : super(type: type, code: 'ValidationException', message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'AccessPointAlreadyExists': (type, message) =>
      AccessPointAlreadyExists(type: type, message: message),
  'AccessPointLimitExceeded': (type, message) =>
      AccessPointLimitExceeded(type: type, message: message),
  'AccessPointNotFound': (type, message) =>
      AccessPointNotFound(type: type, message: message),
  'AvailabilityZonesMismatch': (type, message) =>
      AvailabilityZonesMismatch(type: type, message: message),
  'BadRequest': (type, message) => BadRequest(type: type, message: message),
  'ConflictException': (type, message) =>
      ConflictException(type: type, message: message),
  'DependencyTimeout': (type, message) =>
      DependencyTimeout(type: type, message: message),
  'FileSystemAlreadyExists': (type, message) =>
      FileSystemAlreadyExists(type: type, message: message),
  'FileSystemInUse': (type, message) =>
      FileSystemInUse(type: type, message: message),
  'FileSystemLimitExceeded': (type, message) =>
      FileSystemLimitExceeded(type: type, message: message),
  'FileSystemNotFound': (type, message) =>
      FileSystemNotFound(type: type, message: message),
  'IncorrectFileSystemLifeCycleState': (type, message) =>
      IncorrectFileSystemLifeCycleState(type: type, message: message),
  'IncorrectMountTargetState': (type, message) =>
      IncorrectMountTargetState(type: type, message: message),
  'InsufficientThroughputCapacity': (type, message) =>
      InsufficientThroughputCapacity(type: type, message: message),
  'InternalServerError': (type, message) =>
      InternalServerError(type: type, message: message),
  'InvalidPolicyException': (type, message) =>
      InvalidPolicyException(type: type, message: message),
  'IpAddressInUse': (type, message) =>
      IpAddressInUse(type: type, message: message),
  'MountTargetConflict': (type, message) =>
      MountTargetConflict(type: type, message: message),
  'MountTargetNotFound': (type, message) =>
      MountTargetNotFound(type: type, message: message),
  'NetworkInterfaceLimitExceeded': (type, message) =>
      NetworkInterfaceLimitExceeded(type: type, message: message),
  'NoFreeAddressesInSubnet': (type, message) =>
      NoFreeAddressesInSubnet(type: type, message: message),
  'PolicyNotFound': (type, message) =>
      PolicyNotFound(type: type, message: message),
  'ReplicationAlreadyExists': (type, message) =>
      ReplicationAlreadyExists(type: type, message: message),
  'ReplicationNotFound': (type, message) =>
      ReplicationNotFound(type: type, message: message),
  'SecurityGroupLimitExceeded': (type, message) =>
      SecurityGroupLimitExceeded(type: type, message: message),
  'SecurityGroupNotFound': (type, message) =>
      SecurityGroupNotFound(type: type, message: message),
  'SubnetNotFound': (type, message) =>
      SubnetNotFound(type: type, message: message),
  'ThrottlingException': (type, message) =>
      ThrottlingException(type: type, message: message),
  'ThroughputLimitExceeded': (type, message) =>
      ThroughputLimitExceeded(type: type, message: message),
  'TooManyRequests': (type, message) =>
      TooManyRequests(type: type, message: message),
  'UnsupportedAvailabilityZone': (type, message) =>
      UnsupportedAvailabilityZone(type: type, message: message),
  'ValidationException': (type, message) =>
      ValidationException(type: type, message: message),
};
