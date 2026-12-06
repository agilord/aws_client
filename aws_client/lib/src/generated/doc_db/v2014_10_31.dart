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

import 'v2014_10_31.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// Amazon DocumentDB is a fast, reliable, and fully managed database service.
/// Amazon DocumentDB makes it easy to set up, operate, and scale
/// MongoDB-compatible databases in the cloud. With Amazon DocumentDB, you can
/// run the same application code and use the same drivers and tools that you
/// use with MongoDB.
class DocDB {
  final _s.QueryProtocol _protocol;
  factory DocDB({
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
      endpointPrefix: 'rds',
    );
    return DocDB._(
      protocol: _s.QueryProtocol(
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
  DocDB._({
    required _s.QueryProtocol protocol,
  }) : _protocol = protocol;

  /// Closes the internal HTTP client if none was provided at creation.
  /// If a client was passed as a constructor argument, this becomes a noop.
  ///
  /// It's important to close all clients when it's done being used; failing to
  /// do so can cause the Dart process to hang.
  void close() {
    _protocol.close();
  }

  /// Adds a source identifier to an existing event notification subscription.
  ///
  /// May throw [SourceNotFoundFault].
  /// May throw [SubscriptionNotFoundFault].
  ///
  /// Parameter [sourceIdentifier] :
  /// The identifier of the event source to be added:
  ///
  /// <ul>
  /// <li>
  /// If the source type is an instance, a <code>DBInstanceIdentifier</code>
  /// must be provided.
  /// </li>
  /// <li>
  /// If the source type is a security group, a <code>DBSecurityGroupName</code>
  /// must be provided.
  /// </li>
  /// <li>
  /// If the source type is a parameter group, a
  /// <code>DBParameterGroupName</code> must be provided.
  /// </li>
  /// <li>
  /// If the source type is a snapshot, a <code>DBSnapshotIdentifier</code> must
  /// be provided.
  /// </li>
  /// </ul>
  ///
  /// Parameter [subscriptionName] :
  /// The name of the Amazon DocumentDB event notification subscription that you
  /// want to add a source identifier to.
  Future<AddSourceIdentifierToSubscriptionResult>
      addSourceIdentifierToSubscription({
    required String sourceIdentifier,
    required String subscriptionName,
  }) async {
    final $request = <String, String>{
      'SourceIdentifier': sourceIdentifier,
      'SubscriptionName': subscriptionName,
    };
    final $result = await _protocol.send(
      $request,
      action: 'AddSourceIdentifierToSubscription',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'AddSourceIdentifierToSubscriptionResult',
    );
    return AddSourceIdentifierToSubscriptionResult.fromXml($result);
  }

  /// Adds metadata tags to an Amazon DocumentDB resource. You can use these
  /// tags with cost allocation reporting to track costs that are associated
  /// with Amazon DocumentDB resources or in a <code>Condition</code> statement
  /// in an Identity and Access Management (IAM) policy for Amazon DocumentDB.
  ///
  /// May throw [DBClusterNotFoundFault].
  /// May throw [DBInstanceNotFoundFault].
  /// May throw [DBSnapshotNotFoundFault].
  ///
  /// Parameter [resourceName] :
  /// The Amazon DocumentDB resource that the tags are added to. This value is
  /// an Amazon Resource Name .
  ///
  /// Parameter [tags] :
  /// The tags to be assigned to the Amazon DocumentDB resource.
  Future<void> addTagsToResource({
    required String resourceName,
    required List<Tag> tags,
  }) async {
    final $request = <String, String>{
      'ResourceName': resourceName,
      if (tags.isEmpty)
        'Tags': ''
      else
        for (var i1 = 0; i1 < tags.length; i1++)
          for (var e3 in tags[i1].toQueryMap().entries)
            'Tags.Tag.${i1 + 1}.${e3.key}': e3.value,
    };
    await _protocol.send(
      $request,
      action: 'AddTagsToResource',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Applies a pending maintenance action to a resource (for example, to an
  /// Amazon DocumentDB instance).
  ///
  /// May throw [InvalidDBClusterStateFault].
  /// May throw [InvalidDBInstanceStateFault].
  /// May throw [ResourceNotFoundFault].
  ///
  /// Parameter [applyAction] :
  /// The pending maintenance action to apply to this resource.
  ///
  /// Valid values: <code>system-update</code>, <code>db-upgrade</code>
  ///
  /// Parameter [optInType] :
  /// A value that specifies the type of opt-in request or undoes an opt-in
  /// request. An opt-in request of type <code>immediate</code> can't be undone.
  ///
  /// Valid values:
  ///
  /// <ul>
  /// <li>
  /// <code>immediate</code> - Apply the maintenance action immediately.
  /// </li>
  /// <li>
  /// <code>next-maintenance</code> - Apply the maintenance action during the
  /// next maintenance window for the resource.
  /// </li>
  /// <li>
  /// <code>undo-opt-in</code> - Cancel any existing
  /// <code>next-maintenance</code> opt-in requests.
  /// </li>
  /// </ul>
  ///
  /// Parameter [resourceIdentifier] :
  /// The Amazon Resource Name (ARN) of the resource that the pending
  /// maintenance action applies to.
  Future<ApplyPendingMaintenanceActionResult> applyPendingMaintenanceAction({
    required String applyAction,
    required String optInType,
    required String resourceIdentifier,
  }) async {
    final $request = <String, String>{
      'ApplyAction': applyAction,
      'OptInType': optInType,
      'ResourceIdentifier': resourceIdentifier,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ApplyPendingMaintenanceAction',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ApplyPendingMaintenanceActionResult',
    );
    return ApplyPendingMaintenanceActionResult.fromXml($result);
  }

  /// Copies the specified cluster parameter group.
  ///
  /// May throw [DBParameterGroupAlreadyExistsFault].
  /// May throw [DBParameterGroupNotFoundFault].
  /// May throw [DBParameterGroupQuotaExceededFault].
  ///
  /// Parameter [sourceDBClusterParameterGroupIdentifier] :
  /// The identifier or Amazon Resource Name (ARN) for the source cluster
  /// parameter group.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must specify a valid cluster parameter group.
  /// </li>
  /// <li>
  /// If the source cluster parameter group is in the same Amazon Web Services
  /// Region as the copy, specify a valid parameter group identifier; for
  /// example, <code>my-db-cluster-param-group</code>, or a valid ARN.
  /// </li>
  /// <li>
  /// If the source parameter group is in a different Amazon Web Services Region
  /// than the copy, specify a valid cluster parameter group ARN; for example,
  /// <code>arn:aws:rds:us-east-1:123456789012:sample-cluster:sample-parameter-group</code>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [targetDBClusterParameterGroupDescription] :
  /// A description for the copied cluster parameter group.
  ///
  /// Parameter [targetDBClusterParameterGroupIdentifier] :
  /// The identifier for the copied cluster parameter group.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Cannot be null, empty, or blank.
  /// </li>
  /// <li>
  /// Must contain from 1 to 255 letters, numbers, or hyphens.
  /// </li>
  /// <li>
  /// The first character must be a letter.
  /// </li>
  /// <li>
  /// Cannot end with a hyphen or contain two consecutive hyphens.
  /// </li>
  /// </ul>
  /// Example: <code>my-cluster-param-group1</code>
  ///
  /// Parameter [tags] :
  /// The tags that are to be assigned to the parameter group.
  Future<CopyDBClusterParameterGroupResult> copyDBClusterParameterGroup({
    required String sourceDBClusterParameterGroupIdentifier,
    required String targetDBClusterParameterGroupDescription,
    required String targetDBClusterParameterGroupIdentifier,
    List<Tag>? tags,
  }) async {
    final $request = <String, String>{
      'SourceDBClusterParameterGroupIdentifier':
          sourceDBClusterParameterGroupIdentifier,
      'TargetDBClusterParameterGroupDescription':
          targetDBClusterParameterGroupDescription,
      'TargetDBClusterParameterGroupIdentifier':
          targetDBClusterParameterGroupIdentifier,
      if (tags != null)
        if (tags.isEmpty)
          'Tags': ''
        else
          for (var i1 = 0; i1 < tags.length; i1++)
            for (var e3 in tags[i1].toQueryMap().entries)
              'Tags.Tag.${i1 + 1}.${e3.key}': e3.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'CopyDBClusterParameterGroup',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'CopyDBClusterParameterGroupResult',
    );
    return CopyDBClusterParameterGroupResult.fromXml($result);
  }

  /// Copies a snapshot of a cluster.
  ///
  /// To copy a cluster snapshot from a shared manual cluster snapshot,
  /// <code>SourceDBClusterSnapshotIdentifier</code> must be the Amazon Resource
  /// Name (ARN) of the shared cluster snapshot. You can only copy a shared DB
  /// cluster snapshot, whether encrypted or not, in the same Amazon Web
  /// Services Region.
  ///
  /// To cancel the copy operation after it is in progress, delete the target
  /// cluster snapshot identified by
  /// <code>TargetDBClusterSnapshotIdentifier</code> while that cluster snapshot
  /// is in the <i>copying</i> status.
  ///
  /// May throw [DBClusterSnapshotAlreadyExistsFault].
  /// May throw [DBClusterSnapshotNotFoundFault].
  /// May throw [InvalidDBClusterSnapshotStateFault].
  /// May throw [InvalidDBClusterStateFault].
  /// May throw [KMSKeyNotAccessibleFault].
  /// May throw [SnapshotQuotaExceededFault].
  ///
  /// Parameter [sourceDBClusterSnapshotIdentifier] :
  /// The identifier of the cluster snapshot to copy. This parameter is not case
  /// sensitive.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must specify a valid cluster snapshot in the <i>available</i> state.
  /// </li>
  /// <li>
  /// If the source cluster snapshot is in the same Amazon Web Services Region
  /// as the copy, specify a valid snapshot identifier.
  /// </li>
  /// <li>
  /// If the source cluster snapshot is in a different Amazon Web Services
  /// Region or owned by another Amazon Web Services account, specify the
  /// snapshot ARN.
  /// </li>
  /// </ul>
  /// Example: <code>my-cluster-snapshot1</code>
  ///
  /// Parameter [targetDBClusterSnapshotIdentifier] :
  /// The identifier of the new cluster snapshot to create from the source
  /// cluster snapshot. This parameter is not case sensitive.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must contain from 1 to 63 letters, numbers, or hyphens.
  /// </li>
  /// <li>
  /// The first character must be a letter.
  /// </li>
  /// <li>
  /// Cannot end with a hyphen or contain two consecutive hyphens.
  /// </li>
  /// </ul>
  /// Example: <code>my-cluster-snapshot2</code>
  ///
  /// Parameter [copyTags] :
  /// Set to <code>true</code> to copy all tags from the source cluster snapshot
  /// to the target cluster snapshot, and otherwise <code>false</code>. The
  /// default is <code>false</code>.
  ///
  /// Parameter [kmsKeyId] :
  /// The KMS key ID for an encrypted cluster snapshot. The KMS key ID is the
  /// Amazon Resource Name (ARN), KMS key identifier, or the KMS key alias for
  /// the KMS encryption key.
  ///
  /// If you copy an encrypted cluster snapshot from your Amazon Web Services
  /// account, you can specify a value for <code>KmsKeyId</code> to encrypt the
  /// copy with a new KMS encryption key. If you don't specify a value for
  /// <code>KmsKeyId</code>, then the copy of the cluster snapshot is encrypted
  /// with the same KMS key as the source cluster snapshot.
  ///
  /// If you copy an encrypted cluster snapshot that is shared from another
  /// Amazon Web Services account, then you must specify a value for
  /// <code>KmsKeyId</code>.
  ///
  /// To copy an encrypted cluster snapshot to another Amazon Web Services
  /// Region, set <code>KmsKeyId</code> to the KMS key ID that you want to use
  /// to encrypt the copy of the cluster snapshot in the destination Region. KMS
  /// encryption keys are specific to the Amazon Web Services Region that they
  /// are created in, and you can't use encryption keys from one Amazon Web
  /// Services Region in another Amazon Web Services Region.
  ///
  /// If you copy an unencrypted cluster snapshot and specify a value for the
  /// <code>KmsKeyId</code> parameter, an error is returned.
  ///
  /// Parameter [preSignedUrl] :
  /// The URL that contains a Signature Version 4 signed request for
  /// the<code>CopyDBClusterSnapshot</code> API action in the Amazon Web
  /// Services Region that contains the source cluster snapshot to copy. You
  /// must use the <code>PreSignedUrl</code> parameter when copying a cluster
  /// snapshot from another Amazon Web Services Region.
  ///
  /// If you are using an Amazon Web Services SDK tool or the CLI, you can
  /// specify <code>SourceRegion</code> (or <code>--source-region</code> for the
  /// CLI) instead of specifying <code>PreSignedUrl</code> manually. Specifying
  /// <code>SourceRegion</code> autogenerates a pre-signed URL that is a valid
  /// request for the operation that can be executed in the source Amazon Web
  /// Services Region.
  ///
  /// The presigned URL must be a valid request for the
  /// <code>CopyDBClusterSnapshot</code> API action that can be executed in the
  /// source Amazon Web Services Region that contains the cluster snapshot to be
  /// copied. The presigned URL request must contain the following parameter
  /// values:
  ///
  /// <ul>
  /// <li>
  /// <code>SourceRegion</code> - The ID of the region that contains the
  /// snapshot to be copied.
  /// </li>
  /// <li>
  /// <code>SourceDBClusterSnapshotIdentifier</code> - The identifier for the
  /// the encrypted cluster snapshot to be copied. This identifier must be in
  /// the Amazon Resource Name (ARN) format for the source Amazon Web Services
  /// Region. For example, if you are copying an encrypted cluster snapshot from
  /// the us-east-1 Amazon Web Services Region, then your
  /// <code>SourceDBClusterSnapshotIdentifier</code> looks something like the
  /// following:
  /// <code>arn:aws:rds:us-east-1:12345678012:sample-cluster:sample-cluster-snapshot</code>.
  /// </li>
  /// <li>
  /// <code>TargetDBClusterSnapshotIdentifier</code> - The identifier for the
  /// new cluster snapshot to be created. This parameter isn't case sensitive.
  /// </li>
  /// </ul>
  ///
  /// Parameter [tags] :
  /// The tags to be assigned to the cluster snapshot.
  Future<CopyDBClusterSnapshotResult> copyDBClusterSnapshot({
    required String sourceDBClusterSnapshotIdentifier,
    required String targetDBClusterSnapshotIdentifier,
    bool? copyTags,
    String? kmsKeyId,
    String? preSignedUrl,
    List<Tag>? tags,
  }) async {
    final $request = <String, String>{
      'SourceDBClusterSnapshotIdentifier': sourceDBClusterSnapshotIdentifier,
      'TargetDBClusterSnapshotIdentifier': targetDBClusterSnapshotIdentifier,
      if (copyTags != null) 'CopyTags': copyTags.toString(),
      if (kmsKeyId != null) 'KmsKeyId': kmsKeyId,
      if (preSignedUrl != null) 'PreSignedUrl': preSignedUrl,
      if (tags != null)
        if (tags.isEmpty)
          'Tags': ''
        else
          for (var i1 = 0; i1 < tags.length; i1++)
            for (var e3 in tags[i1].toQueryMap().entries)
              'Tags.Tag.${i1 + 1}.${e3.key}': e3.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'CopyDBClusterSnapshot',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'CopyDBClusterSnapshotResult',
    );
    return CopyDBClusterSnapshotResult.fromXml($result);
  }

  /// Creates a new Amazon DocumentDB cluster.
  ///
  /// May throw [DBClusterAlreadyExistsFault].
  /// May throw [DBClusterNotFoundFault].
  /// May throw [DBClusterParameterGroupNotFoundFault].
  /// May throw [DBClusterQuotaExceededFault].
  /// May throw [DBInstanceNotFoundFault].
  /// May throw [DBSubnetGroupDoesNotCoverEnoughAZs].
  /// May throw [DBSubnetGroupNotFoundFault].
  /// May throw [GlobalClusterNotFoundFault].
  /// May throw [InsufficientStorageClusterCapacityFault].
  /// May throw [InvalidDBClusterStateFault].
  /// May throw [InvalidDBInstanceStateFault].
  /// May throw [InvalidDBSubnetGroupStateFault].
  /// May throw [InvalidGlobalClusterStateFault].
  /// May throw [InvalidSubnet].
  /// May throw [InvalidVPCNetworkStateFault].
  /// May throw [KMSKeyNotAccessibleFault].
  /// May throw [NetworkTypeNotSupported].
  /// May throw [StorageQuotaExceededFault].
  ///
  /// Parameter [dBClusterIdentifier] :
  /// The cluster identifier. This parameter is stored as a lowercase string.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must contain from 1 to 63 letters, numbers, or hyphens.
  /// </li>
  /// <li>
  /// The first character must be a letter.
  /// </li>
  /// <li>
  /// Cannot end with a hyphen or contain two consecutive hyphens.
  /// </li>
  /// </ul>
  /// Example: <code>my-cluster</code>
  ///
  /// Parameter [engine] :
  /// The name of the database engine to be used for this cluster.
  ///
  /// Valid values: <code>docdb</code>
  ///
  /// Parameter [availabilityZones] :
  /// A list of Amazon EC2 Availability Zones that instances in the cluster can
  /// be created in.
  ///
  /// Parameter [backupRetentionPeriod] :
  /// The number of days for which automated backups are retained. You must
  /// specify a minimum value of 1.
  ///
  /// Default: 1
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must be a value from 1 to 35.
  /// </li>
  /// </ul>
  ///
  /// Parameter [dBClusterParameterGroupName] :
  /// The name of the cluster parameter group to associate with this cluster.
  ///
  /// Parameter [dBSubnetGroupName] :
  /// A subnet group to associate with this cluster.
  ///
  /// Constraints: Must match the name of an existing
  /// <code>DBSubnetGroup</code>. Must not be default.
  ///
  /// Example: <code>mySubnetgroup</code>
  ///
  /// Parameter [deletionProtection] :
  /// Specifies whether this cluster can be deleted. If
  /// <code>DeletionProtection</code> is enabled, the cluster cannot be deleted
  /// unless it is modified and <code>DeletionProtection</code> is disabled.
  /// <code>DeletionProtection</code> protects clusters from being accidentally
  /// deleted.
  ///
  /// Parameter [enableCloudwatchLogsExports] :
  /// A list of log types that need to be enabled for exporting to Amazon
  /// CloudWatch Logs. You can enable audit logs or profiler logs. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/event-auditing.html">
  /// Auditing Amazon DocumentDB Events</a> and <a
  /// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/profiling.html">
  /// Profiling Amazon DocumentDB Operations</a>.
  ///
  /// Parameter [engineVersion] :
  /// The version number of the database engine to use. The
  /// <code>--engine-version</code> will default to the latest major engine
  /// version. For production workloads, we recommend explicitly declaring this
  /// parameter with the intended major engine version.
  ///
  /// Parameter [globalClusterIdentifier] :
  /// The cluster identifier of the new global cluster.
  ///
  /// Parameter [kmsKeyId] :
  /// The KMS key identifier for an encrypted cluster.
  ///
  /// The KMS key identifier is the Amazon Resource Name (ARN) for the KMS
  /// encryption key. If you are creating a cluster using the same Amazon Web
  /// Services account that owns the KMS encryption key that is used to encrypt
  /// the new cluster, you can use the KMS key alias instead of the ARN for the
  /// KMS encryption key.
  ///
  /// If an encryption key is not specified in <code>KmsKeyId</code>:
  ///
  /// <ul>
  /// <li>
  /// If the <code>StorageEncrypted</code> parameter is <code>true</code>,
  /// Amazon DocumentDB uses your default encryption key.
  /// </li>
  /// </ul>
  /// KMS creates the default encryption key for your Amazon Web Services
  /// account. Your Amazon Web Services account has a different default
  /// encryption key for each Amazon Web Services Regions.
  ///
  /// Parameter [manageMasterUserPassword] :
  /// Specifies whether to manage the master user password with Amazon Web
  /// Services Secrets Manager.
  ///
  /// Constraint: You can't manage the master user password with Amazon Web
  /// Services Secrets Manager if <code>MasterUserPassword</code> is specified.
  ///
  /// Parameter [masterUserPassword] :
  /// The password for the master database user. This password can contain any
  /// printable ASCII character except forward slash (/), double quote ("), or
  /// the "at" symbol (@).
  ///
  /// Constraints: Must contain from 8 to 100 characters.
  ///
  /// Parameter [masterUserSecretKmsKeyId] :
  /// The Amazon Web Services KMS key identifier to encrypt a secret that is
  /// automatically generated and managed in Amazon Web Services Secrets
  /// Manager. This setting is valid only if the master user password is managed
  /// by Amazon DocumentDB in Amazon Web Services Secrets Manager for the DB
  /// cluster.
  ///
  /// The Amazon Web Services KMS key identifier is the key ARN, key ID, alias
  /// ARN, or alias name for the KMS key. To use a KMS key in a different Amazon
  /// Web Services account, specify the key ARN or alias ARN.
  ///
  /// If you don't specify <code>MasterUserSecretKmsKeyId</code>, then the
  /// <code>aws/secretsmanager</code> KMS key is used to encrypt the secret. If
  /// the secret is in a different Amazon Web Services account, then you can't
  /// use the <code>aws/secretsmanager</code> KMS key to encrypt the secret, and
  /// you must use a customer managed KMS key.
  ///
  /// There is a default KMS key for your Amazon Web Services account. Your
  /// Amazon Web Services account has a different default KMS key for each
  /// Amazon Web Services Region.
  ///
  /// Parameter [masterUsername] :
  /// The name of the master user for the cluster.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must be from 1 to 63 letters or numbers.
  /// </li>
  /// <li>
  /// The first character must be a letter.
  /// </li>
  /// <li>
  /// Cannot be a reserved word for the chosen database engine.
  /// </li>
  /// </ul>
  ///
  /// Parameter [networkType] :
  /// The network type of the cluster.
  ///
  /// The network type is determined by the <code>DBSubnetGroup</code> specified
  /// for the cluster. A <code>DBSubnetGroup</code> can support only the IPv4
  /// protocol or the IPv4 and the IPv6 protocols (<code>DUAL</code>).
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/vpc-clusters.html">DocumentDB
  /// clusters in a VPC</a> in the Amazon DocumentDB Developer Guide.
  ///
  /// Valid Values: <code>IPV4</code> | <code>DUAL</code>
  ///
  /// Parameter [port] :
  /// The port number on which the instances in the cluster accept connections.
  ///
  /// Parameter [preSignedUrl] :
  /// Not currently supported.
  ///
  /// Parameter [preferredBackupWindow] :
  /// The daily time range during which automated backups are created if
  /// automated backups are enabled using the <code>BackupRetentionPeriod</code>
  /// parameter.
  ///
  /// The default is a 30-minute window selected at random from an 8-hour block
  /// of time for each Amazon Web Services Region.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must be in the format <code>hh24:mi-hh24:mi</code>.
  /// </li>
  /// <li>
  /// Must be in Universal Coordinated Time (UTC).
  /// </li>
  /// <li>
  /// Must not conflict with the preferred maintenance window.
  /// </li>
  /// <li>
  /// Must be at least 30 minutes.
  /// </li>
  /// </ul>
  ///
  /// Parameter [preferredMaintenanceWindow] :
  /// The weekly time range during which system maintenance can occur, in
  /// Universal Coordinated Time (UTC).
  ///
  /// Format: <code>ddd:hh24:mi-ddd:hh24:mi</code>
  ///
  /// The default is a 30-minute window selected at random from an 8-hour block
  /// of time for each Amazon Web Services Region, occurring on a random day of
  /// the week.
  ///
  /// Valid days: Mon, Tue, Wed, Thu, Fri, Sat, Sun
  ///
  /// Constraints: Minimum 30-minute window.
  ///
  /// Parameter [serverlessV2ScalingConfiguration] :
  /// Contains the scaling configuration of an Amazon DocumentDB Serverless
  /// cluster.
  ///
  /// Parameter [storageEncrypted] :
  /// Specifies whether the cluster is encrypted.
  ///
  /// Parameter [storageType] :
  /// The storage type to associate with the DB cluster.
  ///
  /// For information on storage types for Amazon DocumentDB clusters, see
  /// Cluster storage configurations in the <i>Amazon DocumentDB Developer
  /// Guide</i>.
  ///
  /// Valid values for storage type - <code>standard | iopt1</code>
  ///
  /// Default value is <code>standard </code>
  /// <note>
  /// When you create an Amazon DocumentDB cluster with the storage type set to
  /// <code>iopt1</code>, the storage type is returned in the response. The
  /// storage type isn't returned when you set it to <code>standard</code>.
  /// </note>
  ///
  /// Parameter [tags] :
  /// The tags to be assigned to the cluster.
  ///
  /// Parameter [vpcSecurityGroupIds] :
  /// A list of EC2 VPC security groups to associate with this cluster.
  Future<CreateDBClusterResult> createDBCluster({
    required String dBClusterIdentifier,
    required String engine,
    List<String>? availabilityZones,
    int? backupRetentionPeriod,
    String? dBClusterParameterGroupName,
    String? dBSubnetGroupName,
    bool? deletionProtection,
    List<String>? enableCloudwatchLogsExports,
    String? engineVersion,
    String? globalClusterIdentifier,
    String? kmsKeyId,
    bool? manageMasterUserPassword,
    String? masterUserPassword,
    String? masterUserSecretKmsKeyId,
    String? masterUsername,
    String? networkType,
    int? port,
    String? preSignedUrl,
    String? preferredBackupWindow,
    String? preferredMaintenanceWindow,
    ServerlessV2ScalingConfiguration? serverlessV2ScalingConfiguration,
    bool? storageEncrypted,
    String? storageType,
    List<Tag>? tags,
    List<String>? vpcSecurityGroupIds,
  }) async {
    final $request = <String, String>{
      'DBClusterIdentifier': dBClusterIdentifier,
      'Engine': engine,
      if (availabilityZones != null)
        if (availabilityZones.isEmpty)
          'AvailabilityZones': ''
        else
          for (var i1 = 0; i1 < availabilityZones.length; i1++)
            'AvailabilityZones.AvailabilityZone.${i1 + 1}':
                availabilityZones[i1],
      if (backupRetentionPeriod != null)
        'BackupRetentionPeriod': backupRetentionPeriod.toString(),
      if (dBClusterParameterGroupName != null)
        'DBClusterParameterGroupName': dBClusterParameterGroupName,
      if (dBSubnetGroupName != null) 'DBSubnetGroupName': dBSubnetGroupName,
      if (deletionProtection != null)
        'DeletionProtection': deletionProtection.toString(),
      if (enableCloudwatchLogsExports != null)
        if (enableCloudwatchLogsExports.isEmpty)
          'EnableCloudwatchLogsExports': ''
        else
          for (var i1 = 0; i1 < enableCloudwatchLogsExports.length; i1++)
            'EnableCloudwatchLogsExports.member.${i1 + 1}':
                enableCloudwatchLogsExports[i1],
      if (engineVersion != null) 'EngineVersion': engineVersion,
      if (globalClusterIdentifier != null)
        'GlobalClusterIdentifier': globalClusterIdentifier,
      if (kmsKeyId != null) 'KmsKeyId': kmsKeyId,
      if (manageMasterUserPassword != null)
        'ManageMasterUserPassword': manageMasterUserPassword.toString(),
      if (masterUserPassword != null) 'MasterUserPassword': masterUserPassword,
      if (masterUserSecretKmsKeyId != null)
        'MasterUserSecretKmsKeyId': masterUserSecretKmsKeyId,
      if (masterUsername != null) 'MasterUsername': masterUsername,
      if (networkType != null) 'NetworkType': networkType,
      if (port != null) 'Port': port.toString(),
      if (preSignedUrl != null) 'PreSignedUrl': preSignedUrl,
      if (preferredBackupWindow != null)
        'PreferredBackupWindow': preferredBackupWindow,
      if (preferredMaintenanceWindow != null)
        'PreferredMaintenanceWindow': preferredMaintenanceWindow,
      if (serverlessV2ScalingConfiguration != null)
        for (var e1 in serverlessV2ScalingConfiguration.toQueryMap().entries)
          'ServerlessV2ScalingConfiguration.${e1.key}': e1.value,
      if (storageEncrypted != null)
        'StorageEncrypted': storageEncrypted.toString(),
      if (storageType != null) 'StorageType': storageType,
      if (tags != null)
        if (tags.isEmpty)
          'Tags': ''
        else
          for (var i1 = 0; i1 < tags.length; i1++)
            for (var e3 in tags[i1].toQueryMap().entries)
              'Tags.Tag.${i1 + 1}.${e3.key}': e3.value,
      if (vpcSecurityGroupIds != null)
        if (vpcSecurityGroupIds.isEmpty)
          'VpcSecurityGroupIds': ''
        else
          for (var i1 = 0; i1 < vpcSecurityGroupIds.length; i1++)
            'VpcSecurityGroupIds.VpcSecurityGroupId.${i1 + 1}':
                vpcSecurityGroupIds[i1],
    };
    final $result = await _protocol.send(
      $request,
      action: 'CreateDBCluster',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'CreateDBClusterResult',
    );
    return CreateDBClusterResult.fromXml($result);
  }

  /// Creates a new cluster parameter group.
  ///
  /// Parameters in a cluster parameter group apply to all of the instances in a
  /// cluster.
  ///
  /// A cluster parameter group is initially created with the default parameters
  /// for the database engine used by instances in the cluster. In Amazon
  /// DocumentDB, you cannot make modifications directly to the
  /// <code>default.docdb3.6</code> cluster parameter group. If your Amazon
  /// DocumentDB cluster is using the default cluster parameter group and you
  /// want to modify a value in it, you must first <a
  /// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/cluster_parameter_group-create.html">
  /// create a new parameter group</a> or <a
  /// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/cluster_parameter_group-copy.html">
  /// copy an existing parameter group</a>, modify it, and then apply the
  /// modified parameter group to your cluster. For the new cluster parameter
  /// group and associated settings to take effect, you must then reboot the
  /// instances in the cluster without failover. For more information, see <a
  /// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/cluster_parameter_group-modify.html">
  /// Modifying Amazon DocumentDB Cluster Parameter Groups</a>.
  ///
  /// May throw [DBParameterGroupAlreadyExistsFault].
  /// May throw [DBParameterGroupQuotaExceededFault].
  ///
  /// Parameter [dBClusterParameterGroupName] :
  /// The name of the cluster parameter group.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must not match the name of an existing
  /// <code>DBClusterParameterGroup</code>.
  /// </li>
  /// </ul> <note>
  /// This value is stored as a lowercase string.
  /// </note>
  ///
  /// Parameter [dBParameterGroupFamily] :
  /// The cluster parameter group family name.
  ///
  /// Parameter [description] :
  /// The description for the cluster parameter group.
  ///
  /// Parameter [tags] :
  /// The tags to be assigned to the cluster parameter group.
  Future<CreateDBClusterParameterGroupResult> createDBClusterParameterGroup({
    required String dBClusterParameterGroupName,
    required String dBParameterGroupFamily,
    required String description,
    List<Tag>? tags,
  }) async {
    final $request = <String, String>{
      'DBClusterParameterGroupName': dBClusterParameterGroupName,
      'DBParameterGroupFamily': dBParameterGroupFamily,
      'Description': description,
      if (tags != null)
        if (tags.isEmpty)
          'Tags': ''
        else
          for (var i1 = 0; i1 < tags.length; i1++)
            for (var e3 in tags[i1].toQueryMap().entries)
              'Tags.Tag.${i1 + 1}.${e3.key}': e3.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'CreateDBClusterParameterGroup',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'CreateDBClusterParameterGroupResult',
    );
    return CreateDBClusterParameterGroupResult.fromXml($result);
  }

  /// Creates a snapshot of a cluster.
  ///
  /// May throw [DBClusterNotFoundFault].
  /// May throw [DBClusterSnapshotAlreadyExistsFault].
  /// May throw [InvalidDBClusterSnapshotStateFault].
  /// May throw [InvalidDBClusterStateFault].
  /// May throw [SnapshotQuotaExceededFault].
  ///
  /// Parameter [dBClusterIdentifier] :
  /// The identifier of the cluster to create a snapshot for. This parameter is
  /// not case sensitive.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must match the identifier of an existing <code>DBCluster</code>.
  /// </li>
  /// </ul>
  /// Example: <code>my-cluster</code>
  ///
  /// Parameter [dBClusterSnapshotIdentifier] :
  /// The identifier of the cluster snapshot. This parameter is stored as a
  /// lowercase string.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must contain from 1 to 63 letters, numbers, or hyphens.
  /// </li>
  /// <li>
  /// The first character must be a letter.
  /// </li>
  /// <li>
  /// Cannot end with a hyphen or contain two consecutive hyphens.
  /// </li>
  /// </ul>
  /// Example: <code>my-cluster-snapshot1</code>
  ///
  /// Parameter [tags] :
  /// The tags to be assigned to the cluster snapshot.
  Future<CreateDBClusterSnapshotResult> createDBClusterSnapshot({
    required String dBClusterIdentifier,
    required String dBClusterSnapshotIdentifier,
    List<Tag>? tags,
  }) async {
    final $request = <String, String>{
      'DBClusterIdentifier': dBClusterIdentifier,
      'DBClusterSnapshotIdentifier': dBClusterSnapshotIdentifier,
      if (tags != null)
        if (tags.isEmpty)
          'Tags': ''
        else
          for (var i1 = 0; i1 < tags.length; i1++)
            for (var e3 in tags[i1].toQueryMap().entries)
              'Tags.Tag.${i1 + 1}.${e3.key}': e3.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'CreateDBClusterSnapshot',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'CreateDBClusterSnapshotResult',
    );
    return CreateDBClusterSnapshotResult.fromXml($result);
  }

  /// Creates a new instance.
  ///
  /// May throw [AuthorizationNotFoundFault].
  /// May throw [DBClusterNotFoundFault].
  /// May throw [DBInstanceAlreadyExistsFault].
  /// May throw [DBParameterGroupNotFoundFault].
  /// May throw [DBSecurityGroupNotFoundFault].
  /// May throw [DBSubnetGroupDoesNotCoverEnoughAZs].
  /// May throw [DBSubnetGroupNotFoundFault].
  /// May throw [InstanceQuotaExceededFault].
  /// May throw [InsufficientDBInstanceCapacityFault].
  /// May throw [InvalidDBClusterStateFault].
  /// May throw [InvalidSubnet].
  /// May throw [InvalidVPCNetworkStateFault].
  /// May throw [KMSKeyNotAccessibleFault].
  /// May throw [StorageQuotaExceededFault].
  /// May throw [StorageTypeNotSupportedFault].
  ///
  /// Parameter [dBClusterIdentifier] :
  /// The identifier of the cluster that the instance will belong to.
  ///
  /// Parameter [dBInstanceClass] :
  /// The compute and memory capacity of the instance; for example,
  /// <code>db.r5.large</code>.
  ///
  /// Parameter [dBInstanceIdentifier] :
  /// The instance identifier. This parameter is stored as a lowercase string.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must contain from 1 to 63 letters, numbers, or hyphens.
  /// </li>
  /// <li>
  /// The first character must be a letter.
  /// </li>
  /// <li>
  /// Cannot end with a hyphen or contain two consecutive hyphens.
  /// </li>
  /// </ul>
  /// Example: <code>mydbinstance</code>
  ///
  /// Parameter [engine] :
  /// The name of the database engine to be used for this instance.
  ///
  /// Valid value: <code>docdb</code>
  ///
  /// Parameter [autoMinorVersionUpgrade] :
  /// This parameter does not apply to Amazon DocumentDB. Amazon DocumentDB does
  /// not perform minor version upgrades regardless of the value set.
  ///
  /// Default: <code>false</code>
  ///
  /// Parameter [availabilityZone] :
  /// The Amazon EC2 Availability Zone that the instance is created in.
  ///
  /// Default: A random, system-chosen Availability Zone in the endpoint's
  /// Amazon Web Services Region.
  ///
  /// Example: <code>us-east-1d</code>
  ///
  /// Parameter [cACertificateIdentifier] :
  /// The CA certificate identifier to use for the DB instance's server
  /// certificate.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/ca_cert_rotation.html">Updating
  /// Your Amazon DocumentDB TLS Certificates</a> and <a
  /// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/security.encryption.ssl.html">
  /// Encrypting Data in Transit</a> in the <i>Amazon DocumentDB Developer
  /// Guide</i>.
  ///
  /// Parameter [copyTagsToSnapshot] :
  /// A value that indicates whether to copy tags from the DB instance to
  /// snapshots of the DB instance. By default, tags are not copied.
  ///
  /// Parameter [enablePerformanceInsights] :
  /// A value that indicates whether to enable Performance Insights for the DB
  /// Instance. For more information, see <a
  /// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/performance-insights.html">Using
  /// Amazon Performance Insights</a>.
  ///
  /// Parameter [performanceInsightsKMSKeyId] :
  /// The KMS key identifier for encryption of Performance Insights data.
  ///
  /// The KMS key identifier is the key ARN, key ID, alias ARN, or alias name
  /// for the KMS key.
  ///
  /// If you do not specify a value for PerformanceInsightsKMSKeyId, then Amazon
  /// DocumentDB uses your default KMS key. There is a default KMS key for your
  /// Amazon Web Services account. Your Amazon Web Services account has a
  /// different default KMS key for each Amazon Web Services region.
  ///
  /// Parameter [preferredMaintenanceWindow] :
  /// The time range each week during which system maintenance can occur, in
  /// Universal Coordinated Time (UTC).
  ///
  /// Format: <code>ddd:hh24:mi-ddd:hh24:mi</code>
  ///
  /// The default is a 30-minute window selected at random from an 8-hour block
  /// of time for each Amazon Web Services Region, occurring on a random day of
  /// the week.
  ///
  /// Valid days: Mon, Tue, Wed, Thu, Fri, Sat, Sun
  ///
  /// Constraints: Minimum 30-minute window.
  ///
  /// Parameter [promotionTier] :
  /// A value that specifies the order in which an Amazon DocumentDB replica is
  /// promoted to the primary instance after a failure of the existing primary
  /// instance.
  ///
  /// Default: 1
  ///
  /// Valid values: 0-15
  ///
  /// Parameter [tags] :
  /// The tags to be assigned to the instance. You can assign up to 10 tags to
  /// an instance.
  Future<CreateDBInstanceResult> createDBInstance({
    required String dBClusterIdentifier,
    required String dBInstanceClass,
    required String dBInstanceIdentifier,
    required String engine,
    bool? autoMinorVersionUpgrade,
    String? availabilityZone,
    String? cACertificateIdentifier,
    bool? copyTagsToSnapshot,
    bool? enablePerformanceInsights,
    String? performanceInsightsKMSKeyId,
    String? preferredMaintenanceWindow,
    int? promotionTier,
    List<Tag>? tags,
  }) async {
    final $request = <String, String>{
      'DBClusterIdentifier': dBClusterIdentifier,
      'DBInstanceClass': dBInstanceClass,
      'DBInstanceIdentifier': dBInstanceIdentifier,
      'Engine': engine,
      if (autoMinorVersionUpgrade != null)
        'AutoMinorVersionUpgrade': autoMinorVersionUpgrade.toString(),
      if (availabilityZone != null) 'AvailabilityZone': availabilityZone,
      if (cACertificateIdentifier != null)
        'CACertificateIdentifier': cACertificateIdentifier,
      if (copyTagsToSnapshot != null)
        'CopyTagsToSnapshot': copyTagsToSnapshot.toString(),
      if (enablePerformanceInsights != null)
        'EnablePerformanceInsights': enablePerformanceInsights.toString(),
      if (performanceInsightsKMSKeyId != null)
        'PerformanceInsightsKMSKeyId': performanceInsightsKMSKeyId,
      if (preferredMaintenanceWindow != null)
        'PreferredMaintenanceWindow': preferredMaintenanceWindow,
      if (promotionTier != null) 'PromotionTier': promotionTier.toString(),
      if (tags != null)
        if (tags.isEmpty)
          'Tags': ''
        else
          for (var i1 = 0; i1 < tags.length; i1++)
            for (var e3 in tags[i1].toQueryMap().entries)
              'Tags.Tag.${i1 + 1}.${e3.key}': e3.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'CreateDBInstance',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'CreateDBInstanceResult',
    );
    return CreateDBInstanceResult.fromXml($result);
  }

  /// Creates a new subnet group. subnet groups must contain at least one subnet
  /// in at least two Availability Zones in the Amazon Web Services Region.
  ///
  /// May throw [DBSubnetGroupAlreadyExistsFault].
  /// May throw [DBSubnetGroupDoesNotCoverEnoughAZs].
  /// May throw [DBSubnetGroupQuotaExceededFault].
  /// May throw [DBSubnetQuotaExceededFault].
  /// May throw [InvalidSubnet].
  ///
  /// Parameter [dBSubnetGroupDescription] :
  /// The description for the subnet group.
  ///
  /// Parameter [dBSubnetGroupName] :
  /// The name for the subnet group. This value is stored as a lowercase string.
  ///
  /// Constraints: Must contain no more than 255 letters, numbers, periods,
  /// underscores, spaces, or hyphens. Must not be default.
  ///
  /// Example: <code>mySubnetgroup</code>
  ///
  /// Parameter [subnetIds] :
  /// The Amazon EC2 subnet IDs for the subnet group.
  ///
  /// Parameter [tags] :
  /// The tags to be assigned to the subnet group.
  Future<CreateDBSubnetGroupResult> createDBSubnetGroup({
    required String dBSubnetGroupDescription,
    required String dBSubnetGroupName,
    required List<String> subnetIds,
    List<Tag>? tags,
  }) async {
    final $request = <String, String>{
      'DBSubnetGroupDescription': dBSubnetGroupDescription,
      'DBSubnetGroupName': dBSubnetGroupName,
      if (subnetIds.isEmpty)
        'SubnetIds': ''
      else
        for (var i1 = 0; i1 < subnetIds.length; i1++)
          'SubnetIds.SubnetIdentifier.${i1 + 1}': subnetIds[i1],
      if (tags != null)
        if (tags.isEmpty)
          'Tags': ''
        else
          for (var i1 = 0; i1 < tags.length; i1++)
            for (var e3 in tags[i1].toQueryMap().entries)
              'Tags.Tag.${i1 + 1}.${e3.key}': e3.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'CreateDBSubnetGroup',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'CreateDBSubnetGroupResult',
    );
    return CreateDBSubnetGroupResult.fromXml($result);
  }

  /// Creates an Amazon DocumentDB event notification subscription. This action
  /// requires a topic Amazon Resource Name (ARN) created by using the Amazon
  /// DocumentDB console, the Amazon SNS console, or the Amazon SNS API. To
  /// obtain an ARN with Amazon SNS, you must create a topic in Amazon SNS and
  /// subscribe to the topic. The ARN is displayed in the Amazon SNS console.
  ///
  /// You can specify the type of source (<code>SourceType</code>) that you want
  /// to be notified of. You can also provide a list of Amazon DocumentDB
  /// sources (<code>SourceIds</code>) that trigger the events, and you can
  /// provide a list of event categories (<code>EventCategories</code>) for
  /// events that you want to be notified of. For example, you can specify
  /// <code>SourceType = db-instance</code>, <code>SourceIds = mydbinstance1,
  /// mydbinstance2</code> and <code>EventCategories = Availability,
  /// Backup</code>.
  ///
  /// If you specify both the <code>SourceType</code> and <code>SourceIds</code>
  /// (such as <code>SourceType = db-instance</code> and <code>SourceIdentifier
  /// = myDBInstance1</code>), you are notified of all the
  /// <code>db-instance</code> events for the specified source. If you specify a
  /// <code>SourceType</code> but do not specify a
  /// <code>SourceIdentifier</code>, you receive notice of the events for that
  /// source type for all your Amazon DocumentDB sources. If you do not specify
  /// either the <code>SourceType</code> or the <code>SourceIdentifier</code>,
  /// you are notified of events generated from all Amazon DocumentDB sources
  /// belonging to your customer account.
  ///
  /// May throw [EventSubscriptionQuotaExceededFault].
  /// May throw [SNSInvalidTopicFault].
  /// May throw [SNSNoAuthorizationFault].
  /// May throw [SNSTopicArnNotFoundFault].
  /// May throw [SourceNotFoundFault].
  /// May throw [SubscriptionAlreadyExistFault].
  /// May throw [SubscriptionCategoryNotFoundFault].
  ///
  /// Parameter [snsTopicArn] :
  /// The Amazon Resource Name (ARN) of the SNS topic created for event
  /// notification. Amazon SNS creates the ARN when you create a topic and
  /// subscribe to it.
  ///
  /// Parameter [subscriptionName] :
  /// The name of the subscription.
  ///
  /// Constraints: The name must be fewer than 255 characters.
  ///
  /// Parameter [enabled] :
  /// A Boolean value; set to <code>true</code> to activate the subscription,
  /// set to <code>false</code> to create the subscription but not active it.
  ///
  /// Parameter [eventCategories] :
  /// A list of event categories for a <code>SourceType</code> that you want to
  /// subscribe to.
  ///
  /// Parameter [sourceIds] :
  /// The list of identifiers of the event sources for which events are
  /// returned. If not specified, then all sources are included in the response.
  /// An identifier must begin with a letter and must contain only ASCII
  /// letters, digits, and hyphens; it can't end with a hyphen or contain two
  /// consecutive hyphens.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// If <code>SourceIds</code> are provided, <code>SourceType</code> must also
  /// be provided.
  /// </li>
  /// <li>
  /// If the source type is an instance, a <code>DBInstanceIdentifier</code>
  /// must be provided.
  /// </li>
  /// <li>
  /// If the source type is a security group, a <code>DBSecurityGroupName</code>
  /// must be provided.
  /// </li>
  /// <li>
  /// If the source type is a parameter group, a
  /// <code>DBParameterGroupName</code> must be provided.
  /// </li>
  /// <li>
  /// If the source type is a snapshot, a <code>DBSnapshotIdentifier</code> must
  /// be provided.
  /// </li>
  /// </ul>
  ///
  /// Parameter [sourceType] :
  /// The type of source that is generating the events. For example, if you want
  /// to be notified of events generated by an instance, you would set this
  /// parameter to <code>db-instance</code>. If this value is not specified, all
  /// events are returned.
  ///
  /// Valid values: <code>db-instance</code>, <code>db-cluster</code>,
  /// <code>db-parameter-group</code>, <code>db-security-group</code>,
  /// <code>db-cluster-snapshot</code>
  ///
  /// Parameter [tags] :
  /// The tags to be assigned to the event subscription.
  Future<CreateEventSubscriptionResult> createEventSubscription({
    required String snsTopicArn,
    required String subscriptionName,
    bool? enabled,
    List<String>? eventCategories,
    List<String>? sourceIds,
    String? sourceType,
    List<Tag>? tags,
  }) async {
    final $request = <String, String>{
      'SnsTopicArn': snsTopicArn,
      'SubscriptionName': subscriptionName,
      if (enabled != null) 'Enabled': enabled.toString(),
      if (eventCategories != null)
        if (eventCategories.isEmpty)
          'EventCategories': ''
        else
          for (var i1 = 0; i1 < eventCategories.length; i1++)
            'EventCategories.EventCategory.${i1 + 1}': eventCategories[i1],
      if (sourceIds != null)
        if (sourceIds.isEmpty)
          'SourceIds': ''
        else
          for (var i1 = 0; i1 < sourceIds.length; i1++)
            'SourceIds.SourceId.${i1 + 1}': sourceIds[i1],
      if (sourceType != null) 'SourceType': sourceType,
      if (tags != null)
        if (tags.isEmpty)
          'Tags': ''
        else
          for (var i1 = 0; i1 < tags.length; i1++)
            for (var e3 in tags[i1].toQueryMap().entries)
              'Tags.Tag.${i1 + 1}.${e3.key}': e3.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'CreateEventSubscription',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'CreateEventSubscriptionResult',
    );
    return CreateEventSubscriptionResult.fromXml($result);
  }

  /// Creates an Amazon DocumentDB global cluster that can span multiple
  /// multiple Amazon Web Services Regions. The global cluster contains one
  /// primary cluster with read-write capability, and up-to 10 read-only
  /// secondary clusters. Global clusters uses storage-based fast replication
  /// across regions with latencies less than one second, using dedicated
  /// infrastructure with no impact to your workload’s performance.
  ///
  ///
  ///
  /// You can create a global cluster that is initially empty, and then add a
  /// primary and a secondary to it. Or you can specify an existing cluster
  /// during the create operation, and this cluster becomes the primary of the
  /// global cluster.
  /// <note>
  /// This action only applies to Amazon DocumentDB clusters.
  /// </note>
  ///
  /// May throw [DBClusterNotFoundFault].
  /// May throw [GlobalClusterAlreadyExistsFault].
  /// May throw [GlobalClusterQuotaExceededFault].
  /// May throw [InvalidDBClusterStateFault].
  ///
  /// Parameter [globalClusterIdentifier] :
  /// The cluster identifier of the new global cluster.
  ///
  /// Parameter [databaseName] :
  /// The name for your database of up to 64 alpha-numeric characters. If you do
  /// not provide a name, Amazon DocumentDB will not create a database in the
  /// global cluster you are creating.
  ///
  /// Parameter [deletionProtection] :
  /// The deletion protection setting for the new global cluster. The global
  /// cluster can't be deleted when deletion protection is enabled.
  ///
  /// Parameter [engine] :
  /// The name of the database engine to be used for this cluster.
  ///
  /// Parameter [engineVersion] :
  /// The engine version of the global cluster.
  ///
  /// Parameter [sourceDBClusterIdentifier] :
  /// The Amazon Resource Name (ARN) to use as the primary cluster of the global
  /// cluster. This parameter is optional.
  ///
  /// Parameter [storageEncrypted] :
  /// The storage encryption setting for the new global cluster.
  Future<CreateGlobalClusterResult> createGlobalCluster({
    required String globalClusterIdentifier,
    String? databaseName,
    bool? deletionProtection,
    String? engine,
    String? engineVersion,
    String? sourceDBClusterIdentifier,
    bool? storageEncrypted,
  }) async {
    final $request = <String, String>{
      'GlobalClusterIdentifier': globalClusterIdentifier,
      if (databaseName != null) 'DatabaseName': databaseName,
      if (deletionProtection != null)
        'DeletionProtection': deletionProtection.toString(),
      if (engine != null) 'Engine': engine,
      if (engineVersion != null) 'EngineVersion': engineVersion,
      if (sourceDBClusterIdentifier != null)
        'SourceDBClusterIdentifier': sourceDBClusterIdentifier,
      if (storageEncrypted != null)
        'StorageEncrypted': storageEncrypted.toString(),
    };
    final $result = await _protocol.send(
      $request,
      action: 'CreateGlobalCluster',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'CreateGlobalClusterResult',
    );
    return CreateGlobalClusterResult.fromXml($result);
  }

  /// Deletes a previously provisioned cluster. When you delete a cluster, all
  /// automated backups for that cluster are deleted and can't be recovered.
  /// Manual DB cluster snapshots of the specified cluster are not deleted.
  ///
  ///
  ///
  /// May throw [DBClusterNotFoundFault].
  /// May throw [DBClusterSnapshotAlreadyExistsFault].
  /// May throw [InvalidDBClusterSnapshotStateFault].
  /// May throw [InvalidDBClusterStateFault].
  /// May throw [SnapshotQuotaExceededFault].
  ///
  /// Parameter [dBClusterIdentifier] :
  /// The cluster identifier for the cluster to be deleted. This parameter isn't
  /// case sensitive.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must match an existing <code>DBClusterIdentifier</code>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [finalDBSnapshotIdentifier] :
  /// The cluster snapshot identifier of the new cluster snapshot created when
  /// <code>SkipFinalSnapshot</code> is set to <code>false</code>.
  /// <note>
  /// Specifying this parameter and also setting the
  /// <code>SkipFinalShapshot</code> parameter to <code>true</code> results in
  /// an error.
  /// </note>
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must be from 1 to 255 letters, numbers, or hyphens.
  /// </li>
  /// <li>
  /// The first character must be a letter.
  /// </li>
  /// <li>
  /// Cannot end with a hyphen or contain two consecutive hyphens.
  /// </li>
  /// </ul>
  ///
  /// Parameter [skipFinalSnapshot] :
  /// Determines whether a final cluster snapshot is created before the cluster
  /// is deleted. If <code>true</code> is specified, no cluster snapshot is
  /// created. If <code>false</code> is specified, a cluster snapshot is created
  /// before the DB cluster is deleted.
  /// <note>
  /// If <code>SkipFinalSnapshot</code> is <code>false</code>, you must specify
  /// a <code>FinalDBSnapshotIdentifier</code> parameter.
  /// </note>
  /// Default: <code>false</code>
  Future<DeleteDBClusterResult> deleteDBCluster({
    required String dBClusterIdentifier,
    String? finalDBSnapshotIdentifier,
    bool? skipFinalSnapshot,
  }) async {
    final $request = <String, String>{
      'DBClusterIdentifier': dBClusterIdentifier,
      if (finalDBSnapshotIdentifier != null)
        'FinalDBSnapshotIdentifier': finalDBSnapshotIdentifier,
      if (skipFinalSnapshot != null)
        'SkipFinalSnapshot': skipFinalSnapshot.toString(),
    };
    final $result = await _protocol.send(
      $request,
      action: 'DeleteDBCluster',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DeleteDBClusterResult',
    );
    return DeleteDBClusterResult.fromXml($result);
  }

  /// Deletes a specified cluster parameter group. The cluster parameter group
  /// to be deleted can't be associated with any clusters.
  ///
  /// May throw [DBParameterGroupNotFoundFault].
  /// May throw [InvalidDBParameterGroupStateFault].
  ///
  /// Parameter [dBClusterParameterGroupName] :
  /// The name of the cluster parameter group.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must be the name of an existing cluster parameter group.
  /// </li>
  /// <li>
  /// You can't delete a default cluster parameter group.
  /// </li>
  /// <li>
  /// Cannot be associated with any clusters.
  /// </li>
  /// </ul>
  Future<void> deleteDBClusterParameterGroup({
    required String dBClusterParameterGroupName,
  }) async {
    final $request = <String, String>{
      'DBClusterParameterGroupName': dBClusterParameterGroupName,
    };
    await _protocol.send(
      $request,
      action: 'DeleteDBClusterParameterGroup',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes a cluster snapshot. If the snapshot is being copied, the copy
  /// operation is terminated.
  /// <note>
  /// The cluster snapshot must be in the <code>available</code> state to be
  /// deleted.
  /// </note>
  ///
  /// May throw [DBClusterSnapshotNotFoundFault].
  /// May throw [InvalidDBClusterSnapshotStateFault].
  ///
  /// Parameter [dBClusterSnapshotIdentifier] :
  /// The identifier of the cluster snapshot to delete.
  ///
  /// Constraints: Must be the name of an existing cluster snapshot in the
  /// <code>available</code> state.
  Future<DeleteDBClusterSnapshotResult> deleteDBClusterSnapshot({
    required String dBClusterSnapshotIdentifier,
  }) async {
    final $request = <String, String>{
      'DBClusterSnapshotIdentifier': dBClusterSnapshotIdentifier,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DeleteDBClusterSnapshot',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DeleteDBClusterSnapshotResult',
    );
    return DeleteDBClusterSnapshotResult.fromXml($result);
  }

  /// Deletes a previously provisioned instance.
  ///
  /// May throw [DBInstanceNotFoundFault].
  /// May throw [DBSnapshotAlreadyExistsFault].
  /// May throw [InvalidDBClusterStateFault].
  /// May throw [InvalidDBInstanceStateFault].
  /// May throw [SnapshotQuotaExceededFault].
  ///
  /// Parameter [dBInstanceIdentifier] :
  /// The instance identifier for the instance to be deleted. This parameter
  /// isn't case sensitive.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must match the name of an existing instance.
  /// </li>
  /// </ul>
  Future<DeleteDBInstanceResult> deleteDBInstance({
    required String dBInstanceIdentifier,
  }) async {
    final $request = <String, String>{
      'DBInstanceIdentifier': dBInstanceIdentifier,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DeleteDBInstance',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DeleteDBInstanceResult',
    );
    return DeleteDBInstanceResult.fromXml($result);
  }

  /// Deletes a subnet group.
  /// <note>
  /// The specified database subnet group must not be associated with any DB
  /// instances.
  /// </note>
  ///
  /// May throw [DBSubnetGroupNotFoundFault].
  /// May throw [InvalidDBSubnetGroupStateFault].
  /// May throw [InvalidDBSubnetStateFault].
  ///
  /// Parameter [dBSubnetGroupName] :
  /// The name of the database subnet group to delete.
  /// <note>
  /// You can't delete the default subnet group.
  /// </note>
  /// Constraints:
  ///
  /// Must match the name of an existing <code>DBSubnetGroup</code>. Must not be
  /// default.
  ///
  /// Example: <code>mySubnetgroup</code>
  Future<void> deleteDBSubnetGroup({
    required String dBSubnetGroupName,
  }) async {
    final $request = <String, String>{
      'DBSubnetGroupName': dBSubnetGroupName,
    };
    await _protocol.send(
      $request,
      action: 'DeleteDBSubnetGroup',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes an Amazon DocumentDB event notification subscription.
  ///
  /// May throw [InvalidEventSubscriptionStateFault].
  /// May throw [SubscriptionNotFoundFault].
  ///
  /// Parameter [subscriptionName] :
  /// The name of the Amazon DocumentDB event notification subscription that you
  /// want to delete.
  Future<DeleteEventSubscriptionResult> deleteEventSubscription({
    required String subscriptionName,
  }) async {
    final $request = <String, String>{
      'SubscriptionName': subscriptionName,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DeleteEventSubscription',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DeleteEventSubscriptionResult',
    );
    return DeleteEventSubscriptionResult.fromXml($result);
  }

  /// Deletes a global cluster. The primary and secondary clusters must already
  /// be detached or deleted before attempting to delete a global cluster.
  /// <note>
  /// This action only applies to Amazon DocumentDB clusters.
  /// </note>
  ///
  /// May throw [GlobalClusterNotFoundFault].
  /// May throw [InvalidGlobalClusterStateFault].
  ///
  /// Parameter [globalClusterIdentifier] :
  /// The cluster identifier of the global cluster being deleted.
  Future<DeleteGlobalClusterResult> deleteGlobalCluster({
    required String globalClusterIdentifier,
  }) async {
    final $request = <String, String>{
      'GlobalClusterIdentifier': globalClusterIdentifier,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DeleteGlobalCluster',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DeleteGlobalClusterResult',
    );
    return DeleteGlobalClusterResult.fromXml($result);
  }

  /// Returns a list of certificate authority (CA) certificates provided by
  /// Amazon DocumentDB for this Amazon Web Services account.
  ///
  /// May throw [CertificateNotFoundFault].
  ///
  /// Parameter [certificateIdentifier] :
  /// The user-supplied certificate identifier. If this parameter is specified,
  /// information for only the specified certificate is returned. If this
  /// parameter is omitted, a list of up to <code>MaxRecords</code> certificates
  /// is returned. This parameter is not case sensitive.
  ///
  /// Constraints
  ///
  /// <ul>
  /// <li>
  /// Must match an existing <code>CertificateIdentifier</code>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [filters] :
  /// This parameter is not currently supported.
  ///
  /// Parameter [marker] :
  /// An optional pagination token provided by a previous
  /// <code>DescribeCertificates</code> request. If this parameter is specified,
  /// the response includes only records beyond the marker, up to the value
  /// specified by <code>MaxRecords</code>.
  ///
  /// Parameter [maxRecords] :
  /// The maximum number of records to include in the response. If more records
  /// exist than the specified <code>MaxRecords</code> value, a pagination token
  /// called a marker is included in the response so that the remaining results
  /// can be retrieved.
  ///
  /// Default: 100
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Minimum: 20
  /// </li>
  /// <li>
  /// Maximum: 100
  /// </li>
  /// </ul>
  Future<CertificateMessage> describeCertificates({
    String? certificateIdentifier,
    List<Filter>? filters,
    String? marker,
    int? maxRecords,
  }) async {
    final $request = <String, String>{
      if (certificateIdentifier != null)
        'CertificateIdentifier': certificateIdentifier,
      if (filters != null)
        if (filters.isEmpty)
          'Filters': ''
        else
          for (var i1 = 0; i1 < filters.length; i1++)
            for (var e3 in filters[i1].toQueryMap().entries)
              'Filters.Filter.${i1 + 1}.${e3.key}': e3.value,
      if (marker != null) 'Marker': marker,
      if (maxRecords != null) 'MaxRecords': maxRecords.toString(),
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeCertificates',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeCertificatesResult',
    );
    return CertificateMessage.fromXml($result);
  }

  /// Returns a list of <code>DBClusterParameterGroup</code> descriptions. If a
  /// <code>DBClusterParameterGroupName</code> parameter is specified, the list
  /// contains only the description of the specified cluster parameter group.
  ///
  /// May throw [DBParameterGroupNotFoundFault].
  ///
  /// Parameter [dBClusterParameterGroupName] :
  /// The name of a specific cluster parameter group to return details for.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// If provided, must match the name of an existing
  /// <code>DBClusterParameterGroup</code>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [filters] :
  /// This parameter is not currently supported.
  ///
  /// Parameter [marker] :
  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  ///
  /// Parameter [maxRecords] :
  /// The maximum number of records to include in the response. If more records
  /// exist than the specified <code>MaxRecords</code> value, a pagination token
  /// (marker) is included in the response so that the remaining results can be
  /// retrieved.
  ///
  /// Default: 100
  ///
  /// Constraints: Minimum 20, maximum 100.
  Future<DBClusterParameterGroupsMessage> describeDBClusterParameterGroups({
    String? dBClusterParameterGroupName,
    List<Filter>? filters,
    String? marker,
    int? maxRecords,
  }) async {
    final $request = <String, String>{
      if (dBClusterParameterGroupName != null)
        'DBClusterParameterGroupName': dBClusterParameterGroupName,
      if (filters != null)
        if (filters.isEmpty)
          'Filters': ''
        else
          for (var i1 = 0; i1 < filters.length; i1++)
            for (var e3 in filters[i1].toQueryMap().entries)
              'Filters.Filter.${i1 + 1}.${e3.key}': e3.value,
      if (marker != null) 'Marker': marker,
      if (maxRecords != null) 'MaxRecords': maxRecords.toString(),
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeDBClusterParameterGroups',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeDBClusterParameterGroupsResult',
    );
    return DBClusterParameterGroupsMessage.fromXml($result);
  }

  /// Returns the detailed parameter list for a particular cluster parameter
  /// group.
  ///
  /// May throw [DBParameterGroupNotFoundFault].
  ///
  /// Parameter [dBClusterParameterGroupName] :
  /// The name of a specific cluster parameter group to return parameter details
  /// for.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// If provided, must match the name of an existing
  /// <code>DBClusterParameterGroup</code>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [filters] :
  /// This parameter is not currently supported.
  ///
  /// Parameter [marker] :
  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  ///
  /// Parameter [maxRecords] :
  /// The maximum number of records to include in the response. If more records
  /// exist than the specified <code>MaxRecords</code> value, a pagination token
  /// (marker) is included in the response so that the remaining results can be
  /// retrieved.
  ///
  /// Default: 100
  ///
  /// Constraints: Minimum 20, maximum 100.
  ///
  /// Parameter [source] :
  /// A value that indicates to return only parameters for a specific source.
  /// Parameter sources can be <code>engine</code>, <code>service</code>, or
  /// <code>customer</code>.
  Future<DBClusterParameterGroupDetails> describeDBClusterParameters({
    required String dBClusterParameterGroupName,
    List<Filter>? filters,
    String? marker,
    int? maxRecords,
    String? source,
  }) async {
    final $request = <String, String>{
      'DBClusterParameterGroupName': dBClusterParameterGroupName,
      if (filters != null)
        if (filters.isEmpty)
          'Filters': ''
        else
          for (var i1 = 0; i1 < filters.length; i1++)
            for (var e3 in filters[i1].toQueryMap().entries)
              'Filters.Filter.${i1 + 1}.${e3.key}': e3.value,
      if (marker != null) 'Marker': marker,
      if (maxRecords != null) 'MaxRecords': maxRecords.toString(),
      if (source != null) 'Source': source,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeDBClusterParameters',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeDBClusterParametersResult',
    );
    return DBClusterParameterGroupDetails.fromXml($result);
  }

  /// Returns information about provisioned Amazon DocumentDB clusters. This API
  /// operation supports pagination. For certain management features such as
  /// cluster and instance lifecycle management, Amazon DocumentDB leverages
  /// operational technology that is shared with Amazon RDS and Amazon Neptune.
  /// Use the <code>filterName=engine,Values=docdb</code> filter parameter to
  /// return only Amazon DocumentDB clusters.
  ///
  /// May throw [DBClusterNotFoundFault].
  ///
  /// Parameter [dBClusterIdentifier] :
  /// The user-provided cluster identifier. If this parameter is specified,
  /// information from only the specific cluster is returned. This parameter
  /// isn't case sensitive.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// If provided, must match an existing <code>DBClusterIdentifier</code>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [filters] :
  /// A filter that specifies one or more clusters to describe.
  ///
  /// Supported filters:
  ///
  /// <ul>
  /// <li>
  /// <code>db-cluster-id</code> - Accepts cluster identifiers and cluster
  /// Amazon Resource Names (ARNs). The results list only includes information
  /// about the clusters identified by these ARNs.
  /// </li>
  /// </ul>
  ///
  /// Parameter [marker] :
  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  ///
  /// Parameter [maxRecords] :
  /// The maximum number of records to include in the response. If more records
  /// exist than the specified <code>MaxRecords</code> value, a pagination token
  /// (marker) is included in the response so that the remaining results can be
  /// retrieved.
  ///
  /// Default: 100
  ///
  /// Constraints: Minimum 20, maximum 100.
  Future<DBClusterMessage> describeDBClusters({
    String? dBClusterIdentifier,
    List<Filter>? filters,
    String? marker,
    int? maxRecords,
  }) async {
    final $request = <String, String>{
      if (dBClusterIdentifier != null)
        'DBClusterIdentifier': dBClusterIdentifier,
      if (filters != null)
        if (filters.isEmpty)
          'Filters': ''
        else
          for (var i1 = 0; i1 < filters.length; i1++)
            for (var e3 in filters[i1].toQueryMap().entries)
              'Filters.Filter.${i1 + 1}.${e3.key}': e3.value,
      if (marker != null) 'Marker': marker,
      if (maxRecords != null) 'MaxRecords': maxRecords.toString(),
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeDBClusters',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeDBClustersResult',
    );
    return DBClusterMessage.fromXml($result);
  }

  /// Returns a list of cluster snapshot attribute names and values for a manual
  /// DB cluster snapshot.
  ///
  /// When you share snapshots with other Amazon Web Services accounts,
  /// <code>DescribeDBClusterSnapshotAttributes</code> returns the
  /// <code>restore</code> attribute and a list of IDs for the Amazon Web
  /// Services accounts that are authorized to copy or restore the manual
  /// cluster snapshot. If <code>all</code> is included in the list of values
  /// for the <code>restore</code> attribute, then the manual cluster snapshot
  /// is public and can be copied or restored by all Amazon Web Services
  /// accounts.
  ///
  /// May throw [DBClusterSnapshotNotFoundFault].
  ///
  /// Parameter [dBClusterSnapshotIdentifier] :
  /// The identifier for the cluster snapshot to describe the attributes for.
  Future<DescribeDBClusterSnapshotAttributesResult>
      describeDBClusterSnapshotAttributes({
    required String dBClusterSnapshotIdentifier,
  }) async {
    final $request = <String, String>{
      'DBClusterSnapshotIdentifier': dBClusterSnapshotIdentifier,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeDBClusterSnapshotAttributes',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeDBClusterSnapshotAttributesResult',
    );
    return DescribeDBClusterSnapshotAttributesResult.fromXml($result);
  }

  /// Returns information about cluster snapshots. This API operation supports
  /// pagination.
  ///
  /// May throw [DBClusterSnapshotNotFoundFault].
  ///
  /// Parameter [dBClusterIdentifier] :
  /// The ID of the cluster to retrieve the list of cluster snapshots for. This
  /// parameter can't be used with the <code>DBClusterSnapshotIdentifier</code>
  /// parameter. This parameter is not case sensitive.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// If provided, must match the identifier of an existing
  /// <code>DBCluster</code>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [dBClusterSnapshotIdentifier] :
  /// A specific cluster snapshot identifier to describe. This parameter can't
  /// be used with the <code>DBClusterIdentifier</code> parameter. This value is
  /// stored as a lowercase string.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// If provided, must match the identifier of an existing
  /// <code>DBClusterSnapshot</code>.
  /// </li>
  /// <li>
  /// If this identifier is for an automated snapshot, the
  /// <code>SnapshotType</code> parameter must also be specified.
  /// </li>
  /// </ul>
  ///
  /// Parameter [filters] :
  /// This parameter is not currently supported.
  ///
  /// Parameter [includePublic] :
  /// Set to <code>true</code> to include manual cluster snapshots that are
  /// public and can be copied or restored by any Amazon Web Services account,
  /// and otherwise <code>false</code>. The default is <code>false</code>.
  ///
  /// Parameter [includeShared] :
  /// Set to <code>true</code> to include shared manual cluster snapshots from
  /// other Amazon Web Services accounts that this Amazon Web Services account
  /// has been given permission to copy or restore, and otherwise
  /// <code>false</code>. The default is <code>false</code>.
  ///
  /// Parameter [marker] :
  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  ///
  /// Parameter [maxRecords] :
  /// The maximum number of records to include in the response. If more records
  /// exist than the specified <code>MaxRecords</code> value, a pagination token
  /// (marker) is included in the response so that the remaining results can be
  /// retrieved.
  ///
  /// Default: 100
  ///
  /// Constraints: Minimum 20, maximum 100.
  ///
  /// Parameter [snapshotType] :
  /// The type of cluster snapshots to be returned. You can specify one of the
  /// following values:
  ///
  /// <ul>
  /// <li>
  /// <code>automated</code> - Return all cluster snapshots that Amazon
  /// DocumentDB has automatically created for your Amazon Web Services account.
  /// </li>
  /// <li>
  /// <code>manual</code> - Return all cluster snapshots that you have manually
  /// created for your Amazon Web Services account.
  /// </li>
  /// <li>
  /// <code>shared</code> - Return all manual cluster snapshots that have been
  /// shared to your Amazon Web Services account.
  /// </li>
  /// <li>
  /// <code>public</code> - Return all cluster snapshots that have been marked
  /// as public.
  /// </li>
  /// </ul>
  /// If you don't specify a <code>SnapshotType</code> value, then both
  /// automated and manual cluster snapshots are returned. You can include
  /// shared cluster snapshots with these results by setting the
  /// <code>IncludeShared</code> parameter to <code>true</code>. You can include
  /// public cluster snapshots with these results by setting
  /// the<code>IncludePublic</code> parameter to <code>true</code>.
  ///
  /// The <code>IncludeShared</code> and <code>IncludePublic</code> parameters
  /// don't apply for <code>SnapshotType</code> values of <code>manual</code> or
  /// <code>automated</code>. The <code>IncludePublic</code> parameter doesn't
  /// apply when <code>SnapshotType</code> is set to <code>shared</code>. The
  /// <code>IncludeShared</code> parameter doesn't apply when
  /// <code>SnapshotType</code> is set to <code>public</code>.
  Future<DBClusterSnapshotMessage> describeDBClusterSnapshots({
    String? dBClusterIdentifier,
    String? dBClusterSnapshotIdentifier,
    List<Filter>? filters,
    bool? includePublic,
    bool? includeShared,
    String? marker,
    int? maxRecords,
    String? snapshotType,
  }) async {
    final $request = <String, String>{
      if (dBClusterIdentifier != null)
        'DBClusterIdentifier': dBClusterIdentifier,
      if (dBClusterSnapshotIdentifier != null)
        'DBClusterSnapshotIdentifier': dBClusterSnapshotIdentifier,
      if (filters != null)
        if (filters.isEmpty)
          'Filters': ''
        else
          for (var i1 = 0; i1 < filters.length; i1++)
            for (var e3 in filters[i1].toQueryMap().entries)
              'Filters.Filter.${i1 + 1}.${e3.key}': e3.value,
      if (includePublic != null) 'IncludePublic': includePublic.toString(),
      if (includeShared != null) 'IncludeShared': includeShared.toString(),
      if (marker != null) 'Marker': marker,
      if (maxRecords != null) 'MaxRecords': maxRecords.toString(),
      if (snapshotType != null) 'SnapshotType': snapshotType,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeDBClusterSnapshots',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeDBClusterSnapshotsResult',
    );
    return DBClusterSnapshotMessage.fromXml($result);
  }

  /// Returns a list of the available engines.
  ///
  /// Parameter [dBParameterGroupFamily] :
  /// The name of a specific parameter group family to return details for.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// If provided, must match an existing <code>DBParameterGroupFamily</code>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [defaultOnly] :
  /// Indicates that only the default version of the specified engine or engine
  /// and major version combination is returned.
  ///
  /// Parameter [engine] :
  /// The database engine to return.
  ///
  /// Parameter [engineVersion] :
  /// The database engine version to return.
  ///
  /// Example: <code>3.6.0</code>
  ///
  /// Parameter [filters] :
  /// This parameter is not currently supported.
  ///
  /// Parameter [listSupportedCharacterSets] :
  /// If this parameter is specified and the requested engine supports the
  /// <code>CharacterSetName</code> parameter for <code>CreateDBInstance</code>,
  /// the response includes a list of supported character sets for each engine
  /// version.
  ///
  /// Parameter [listSupportedTimezones] :
  /// If this parameter is specified and the requested engine supports the
  /// <code>TimeZone</code> parameter for <code>CreateDBInstance</code>, the
  /// response includes a list of supported time zones for each engine version.
  ///
  /// Parameter [marker] :
  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  ///
  /// Parameter [maxRecords] :
  /// The maximum number of records to include in the response. If more records
  /// exist than the specified <code>MaxRecords</code> value, a pagination token
  /// (marker) is included in the response so that the remaining results can be
  /// retrieved.
  ///
  /// Default: 100
  ///
  /// Constraints: Minimum 20, maximum 100.
  Future<DBEngineVersionMessage> describeDBEngineVersions({
    String? dBParameterGroupFamily,
    bool? defaultOnly,
    String? engine,
    String? engineVersion,
    List<Filter>? filters,
    bool? listSupportedCharacterSets,
    bool? listSupportedTimezones,
    String? marker,
    int? maxRecords,
  }) async {
    final $request = <String, String>{
      if (dBParameterGroupFamily != null)
        'DBParameterGroupFamily': dBParameterGroupFamily,
      if (defaultOnly != null) 'DefaultOnly': defaultOnly.toString(),
      if (engine != null) 'Engine': engine,
      if (engineVersion != null) 'EngineVersion': engineVersion,
      if (filters != null)
        if (filters.isEmpty)
          'Filters': ''
        else
          for (var i1 = 0; i1 < filters.length; i1++)
            for (var e3 in filters[i1].toQueryMap().entries)
              'Filters.Filter.${i1 + 1}.${e3.key}': e3.value,
      if (listSupportedCharacterSets != null)
        'ListSupportedCharacterSets': listSupportedCharacterSets.toString(),
      if (listSupportedTimezones != null)
        'ListSupportedTimezones': listSupportedTimezones.toString(),
      if (marker != null) 'Marker': marker,
      if (maxRecords != null) 'MaxRecords': maxRecords.toString(),
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeDBEngineVersions',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeDBEngineVersionsResult',
    );
    return DBEngineVersionMessage.fromXml($result);
  }

  /// Returns information about provisioned Amazon DocumentDB instances. This
  /// API supports pagination.
  ///
  /// May throw [DBInstanceNotFoundFault].
  ///
  /// Parameter [dBInstanceIdentifier] :
  /// The user-provided instance identifier. If this parameter is specified,
  /// information from only the specific instance is returned. This parameter
  /// isn't case sensitive.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// If provided, must match the identifier of an existing
  /// <code>DBInstance</code>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [filters] :
  /// A filter that specifies one or more instances to describe.
  ///
  /// Supported filters:
  ///
  /// <ul>
  /// <li>
  /// <code>db-cluster-id</code> - Accepts cluster identifiers and cluster
  /// Amazon Resource Names (ARNs). The results list includes only the
  /// information about the instances that are associated with the clusters that
  /// are identified by these ARNs.
  /// </li>
  /// <li>
  /// <code>db-instance-id</code> - Accepts instance identifiers and instance
  /// ARNs. The results list includes only the information about the instances
  /// that are identified by these ARNs.
  /// </li>
  /// </ul>
  ///
  /// Parameter [marker] :
  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  ///
  /// Parameter [maxRecords] :
  /// The maximum number of records to include in the response. If more records
  /// exist than the specified <code>MaxRecords</code> value, a pagination token
  /// (marker) is included in the response so that the remaining results can be
  /// retrieved.
  ///
  /// Default: 100
  ///
  /// Constraints: Minimum 20, maximum 100.
  Future<DBInstanceMessage> describeDBInstances({
    String? dBInstanceIdentifier,
    List<Filter>? filters,
    String? marker,
    int? maxRecords,
  }) async {
    final $request = <String, String>{
      if (dBInstanceIdentifier != null)
        'DBInstanceIdentifier': dBInstanceIdentifier,
      if (filters != null)
        if (filters.isEmpty)
          'Filters': ''
        else
          for (var i1 = 0; i1 < filters.length; i1++)
            for (var e3 in filters[i1].toQueryMap().entries)
              'Filters.Filter.${i1 + 1}.${e3.key}': e3.value,
      if (marker != null) 'Marker': marker,
      if (maxRecords != null) 'MaxRecords': maxRecords.toString(),
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeDBInstances',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeDBInstancesResult',
    );
    return DBInstanceMessage.fromXml($result);
  }

  /// Returns a list of <code>DBSubnetGroup</code> descriptions. If a
  /// <code>DBSubnetGroupName</code> is specified, the list will contain only
  /// the descriptions of the specified <code>DBSubnetGroup</code>.
  ///
  /// May throw [DBSubnetGroupNotFoundFault].
  ///
  /// Parameter [dBSubnetGroupName] :
  /// The name of the subnet group to return details for.
  ///
  /// Parameter [filters] :
  /// This parameter is not currently supported.
  ///
  /// Parameter [marker] :
  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  ///
  /// Parameter [maxRecords] :
  /// The maximum number of records to include in the response. If more records
  /// exist than the specified <code>MaxRecords</code> value, a pagination token
  /// (marker) is included in the response so that the remaining results can be
  /// retrieved.
  ///
  /// Default: 100
  ///
  /// Constraints: Minimum 20, maximum 100.
  Future<DBSubnetGroupMessage> describeDBSubnetGroups({
    String? dBSubnetGroupName,
    List<Filter>? filters,
    String? marker,
    int? maxRecords,
  }) async {
    final $request = <String, String>{
      if (dBSubnetGroupName != null) 'DBSubnetGroupName': dBSubnetGroupName,
      if (filters != null)
        if (filters.isEmpty)
          'Filters': ''
        else
          for (var i1 = 0; i1 < filters.length; i1++)
            for (var e3 in filters[i1].toQueryMap().entries)
              'Filters.Filter.${i1 + 1}.${e3.key}': e3.value,
      if (marker != null) 'Marker': marker,
      if (maxRecords != null) 'MaxRecords': maxRecords.toString(),
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeDBSubnetGroups',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeDBSubnetGroupsResult',
    );
    return DBSubnetGroupMessage.fromXml($result);
  }

  /// Returns the default engine and system parameter information for the
  /// cluster database engine.
  ///
  /// Parameter [dBParameterGroupFamily] :
  /// The name of the cluster parameter group family to return the engine
  /// parameter information for.
  ///
  /// Parameter [filters] :
  /// This parameter is not currently supported.
  ///
  /// Parameter [marker] :
  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  ///
  /// Parameter [maxRecords] :
  /// The maximum number of records to include in the response. If more records
  /// exist than the specified <code>MaxRecords</code> value, a pagination token
  /// (marker) is included in the response so that the remaining results can be
  /// retrieved.
  ///
  /// Default: 100
  ///
  /// Constraints: Minimum 20, maximum 100.
  Future<DescribeEngineDefaultClusterParametersResult>
      describeEngineDefaultClusterParameters({
    required String dBParameterGroupFamily,
    List<Filter>? filters,
    String? marker,
    int? maxRecords,
  }) async {
    final $request = <String, String>{
      'DBParameterGroupFamily': dBParameterGroupFamily,
      if (filters != null)
        if (filters.isEmpty)
          'Filters': ''
        else
          for (var i1 = 0; i1 < filters.length; i1++)
            for (var e3 in filters[i1].toQueryMap().entries)
              'Filters.Filter.${i1 + 1}.${e3.key}': e3.value,
      if (marker != null) 'Marker': marker,
      if (maxRecords != null) 'MaxRecords': maxRecords.toString(),
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeEngineDefaultClusterParameters',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeEngineDefaultClusterParametersResult',
    );
    return DescribeEngineDefaultClusterParametersResult.fromXml($result);
  }

  /// Displays a list of categories for all event source types, or, if
  /// specified, for a specified source type.
  ///
  /// Parameter [filters] :
  /// This parameter is not currently supported.
  ///
  /// Parameter [sourceType] :
  /// The type of source that is generating the events.
  ///
  /// Valid values: <code>db-instance</code>, <code>db-parameter-group</code>,
  /// <code>db-security-group</code>
  Future<EventCategoriesMessage> describeEventCategories({
    List<Filter>? filters,
    String? sourceType,
  }) async {
    final $request = <String, String>{
      if (filters != null)
        if (filters.isEmpty)
          'Filters': ''
        else
          for (var i1 = 0; i1 < filters.length; i1++)
            for (var e3 in filters[i1].toQueryMap().entries)
              'Filters.Filter.${i1 + 1}.${e3.key}': e3.value,
      if (sourceType != null) 'SourceType': sourceType,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeEventCategories',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeEventCategoriesResult',
    );
    return EventCategoriesMessage.fromXml($result);
  }

  /// Returns events related to instances, security groups, snapshots, and DB
  /// parameter groups for the past 14 days. You can obtain events specific to a
  /// particular DB instance, security group, snapshot, or parameter group by
  /// providing the name as a parameter. By default, the events of the past hour
  /// are returned.
  ///
  /// Parameter [duration] :
  /// The number of minutes to retrieve events for.
  ///
  /// Default: 60
  ///
  /// Parameter [endTime] :
  /// The end of the time interval for which to retrieve events, specified in
  /// ISO 8601 format.
  ///
  /// Example: 2009-07-08T18:00Z
  ///
  /// Parameter [eventCategories] :
  /// A list of event categories that trigger notifications for an event
  /// notification subscription.
  ///
  /// Parameter [filters] :
  /// This parameter is not currently supported.
  ///
  /// Parameter [marker] :
  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  ///
  /// Parameter [maxRecords] :
  /// The maximum number of records to include in the response. If more records
  /// exist than the specified <code>MaxRecords</code> value, a pagination token
  /// (marker) is included in the response so that the remaining results can be
  /// retrieved.
  ///
  /// Default: 100
  ///
  /// Constraints: Minimum 20, maximum 100.
  ///
  /// Parameter [sourceIdentifier] :
  /// The identifier of the event source for which events are returned. If not
  /// specified, then all sources are included in the response.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// If <code>SourceIdentifier</code> is provided, <code>SourceType</code> must
  /// also be provided.
  /// </li>
  /// <li>
  /// If the source type is <code>DBInstance</code>, a
  /// <code>DBInstanceIdentifier</code> must be provided.
  /// </li>
  /// <li>
  /// If the source type is <code>DBSecurityGroup</code>, a
  /// <code>DBSecurityGroupName</code> must be provided.
  /// </li>
  /// <li>
  /// If the source type is <code>DBParameterGroup</code>, a
  /// <code>DBParameterGroupName</code> must be provided.
  /// </li>
  /// <li>
  /// If the source type is <code>DBSnapshot</code>, a
  /// <code>DBSnapshotIdentifier</code> must be provided.
  /// </li>
  /// <li>
  /// Cannot end with a hyphen or contain two consecutive hyphens.
  /// </li>
  /// </ul>
  ///
  /// Parameter [sourceType] :
  /// The event source to retrieve events for. If no value is specified, all
  /// events are returned.
  ///
  /// Parameter [startTime] :
  /// The beginning of the time interval to retrieve events for, specified in
  /// ISO 8601 format.
  ///
  /// Example: 2009-07-08T18:00Z
  Future<EventsMessage> describeEvents({
    int? duration,
    DateTime? endTime,
    List<String>? eventCategories,
    List<Filter>? filters,
    String? marker,
    int? maxRecords,
    String? sourceIdentifier,
    SourceType? sourceType,
    DateTime? startTime,
  }) async {
    final $request = <String, String>{
      if (duration != null) 'Duration': duration.toString(),
      if (endTime != null) 'EndTime': _s.iso8601ToJson(endTime),
      if (eventCategories != null)
        if (eventCategories.isEmpty)
          'EventCategories': ''
        else
          for (var i1 = 0; i1 < eventCategories.length; i1++)
            'EventCategories.EventCategory.${i1 + 1}': eventCategories[i1],
      if (filters != null)
        if (filters.isEmpty)
          'Filters': ''
        else
          for (var i1 = 0; i1 < filters.length; i1++)
            for (var e3 in filters[i1].toQueryMap().entries)
              'Filters.Filter.${i1 + 1}.${e3.key}': e3.value,
      if (marker != null) 'Marker': marker,
      if (maxRecords != null) 'MaxRecords': maxRecords.toString(),
      if (sourceIdentifier != null) 'SourceIdentifier': sourceIdentifier,
      if (sourceType != null) 'SourceType': sourceType.value,
      if (startTime != null) 'StartTime': _s.iso8601ToJson(startTime),
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeEvents',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeEventsResult',
    );
    return EventsMessage.fromXml($result);
  }

  /// Lists all the subscription descriptions for a customer account. The
  /// description for a subscription includes <code>SubscriptionName</code>,
  /// <code>SNSTopicARN</code>, <code>CustomerID</code>,
  /// <code>SourceType</code>, <code>SourceID</code>, <code>CreationTime</code>,
  /// and <code>Status</code>.
  ///
  /// If you specify a <code>SubscriptionName</code>, lists the description for
  /// that subscription.
  ///
  /// May throw [SubscriptionNotFoundFault].
  ///
  /// Parameter [filters] :
  /// This parameter is not currently supported.
  ///
  /// Parameter [marker] :
  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  ///
  /// Parameter [maxRecords] :
  /// The maximum number of records to include in the response. If more records
  /// exist than the specified <code>MaxRecords</code> value, a pagination token
  /// (marker) is included in the response so that the remaining results can be
  /// retrieved.
  ///
  /// Default: 100
  ///
  /// Constraints: Minimum 20, maximum 100.
  ///
  /// Parameter [subscriptionName] :
  /// The name of the Amazon DocumentDB event notification subscription that you
  /// want to describe.
  Future<EventSubscriptionsMessage> describeEventSubscriptions({
    List<Filter>? filters,
    String? marker,
    int? maxRecords,
    String? subscriptionName,
  }) async {
    final $request = <String, String>{
      if (filters != null)
        if (filters.isEmpty)
          'Filters': ''
        else
          for (var i1 = 0; i1 < filters.length; i1++)
            for (var e3 in filters[i1].toQueryMap().entries)
              'Filters.Filter.${i1 + 1}.${e3.key}': e3.value,
      if (marker != null) 'Marker': marker,
      if (maxRecords != null) 'MaxRecords': maxRecords.toString(),
      if (subscriptionName != null) 'SubscriptionName': subscriptionName,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeEventSubscriptions',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeEventSubscriptionsResult',
    );
    return EventSubscriptionsMessage.fromXml($result);
  }

  /// Returns information about Amazon DocumentDB global clusters. This API
  /// supports pagination.
  /// <note>
  /// This action only applies to Amazon DocumentDB clusters.
  /// </note>
  ///
  /// May throw [GlobalClusterNotFoundFault].
  ///
  /// Parameter [filters] :
  /// A filter that specifies one or more global DB clusters to describe.
  ///
  /// Supported filters: <code>db-cluster-id</code> accepts cluster identifiers
  /// and cluster Amazon Resource Names (ARNs). The results list will only
  /// include information about the clusters identified by these ARNs.
  ///
  /// Parameter [globalClusterIdentifier] :
  /// The user-supplied cluster identifier. If this parameter is specified,
  /// information from only the specific cluster is returned. This parameter
  /// isn't case-sensitive.
  ///
  /// Parameter [marker] :
  /// An optional pagination token provided by a previous
  /// <code>DescribeGlobalClusters</code> request. If this parameter is
  /// specified, the response includes only records beyond the marker, up to the
  /// value specified by <code>MaxRecords</code>.
  ///
  /// Parameter [maxRecords] :
  /// The maximum number of records to include in the response. If more records
  /// exist than the specified <code>MaxRecords</code> value, a pagination token
  /// called a marker is included in the response so that you can retrieve the
  /// remaining results.
  Future<GlobalClustersMessage> describeGlobalClusters({
    List<Filter>? filters,
    String? globalClusterIdentifier,
    String? marker,
    int? maxRecords,
  }) async {
    final $request = <String, String>{
      if (filters != null)
        if (filters.isEmpty)
          'Filters': ''
        else
          for (var i1 = 0; i1 < filters.length; i1++)
            for (var e3 in filters[i1].toQueryMap().entries)
              'Filters.Filter.${i1 + 1}.${e3.key}': e3.value,
      if (globalClusterIdentifier != null)
        'GlobalClusterIdentifier': globalClusterIdentifier,
      if (marker != null) 'Marker': marker,
      if (maxRecords != null) 'MaxRecords': maxRecords.toString(),
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeGlobalClusters',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeGlobalClustersResult',
    );
    return GlobalClustersMessage.fromXml($result);
  }

  /// Returns a list of orderable instance options for the specified engine.
  ///
  /// Parameter [engine] :
  /// The name of the engine to retrieve instance options for.
  ///
  /// Parameter [dBInstanceClass] :
  /// The instance class filter value. Specify this parameter to show only the
  /// available offerings that match the specified instance class.
  ///
  /// Parameter [engineVersion] :
  /// The engine version filter value. Specify this parameter to show only the
  /// available offerings that match the specified engine version.
  ///
  /// Parameter [filters] :
  /// This parameter is not currently supported.
  ///
  /// Parameter [licenseModel] :
  /// The license model filter value. Specify this parameter to show only the
  /// available offerings that match the specified license model.
  ///
  /// Parameter [marker] :
  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  ///
  /// Parameter [maxRecords] :
  /// The maximum number of records to include in the response. If more records
  /// exist than the specified <code>MaxRecords</code> value, a pagination token
  /// (marker) is included in the response so that the remaining results can be
  /// retrieved.
  ///
  /// Default: 100
  ///
  /// Constraints: Minimum 20, maximum 100.
  ///
  /// Parameter [vpc] :
  /// The virtual private cloud (VPC) filter value. Specify this parameter to
  /// show only the available VPC or non-VPC offerings.
  Future<OrderableDBInstanceOptionsMessage> describeOrderableDBInstanceOptions({
    required String engine,
    String? dBInstanceClass,
    String? engineVersion,
    List<Filter>? filters,
    String? licenseModel,
    String? marker,
    int? maxRecords,
    bool? vpc,
  }) async {
    final $request = <String, String>{
      'Engine': engine,
      if (dBInstanceClass != null) 'DBInstanceClass': dBInstanceClass,
      if (engineVersion != null) 'EngineVersion': engineVersion,
      if (filters != null)
        if (filters.isEmpty)
          'Filters': ''
        else
          for (var i1 = 0; i1 < filters.length; i1++)
            for (var e3 in filters[i1].toQueryMap().entries)
              'Filters.Filter.${i1 + 1}.${e3.key}': e3.value,
      if (licenseModel != null) 'LicenseModel': licenseModel,
      if (marker != null) 'Marker': marker,
      if (maxRecords != null) 'MaxRecords': maxRecords.toString(),
      if (vpc != null) 'Vpc': vpc.toString(),
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribeOrderableDBInstanceOptions',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribeOrderableDBInstanceOptionsResult',
    );
    return OrderableDBInstanceOptionsMessage.fromXml($result);
  }

  /// Returns a list of resources (for example, instances) that have at least
  /// one pending maintenance action.
  ///
  /// May throw [ResourceNotFoundFault].
  ///
  /// Parameter [filters] :
  /// A filter that specifies one or more resources to return pending
  /// maintenance actions for.
  ///
  /// Supported filters:
  ///
  /// <ul>
  /// <li>
  /// <code>db-cluster-id</code> - Accepts cluster identifiers and cluster
  /// Amazon Resource Names (ARNs). The results list includes only pending
  /// maintenance actions for the clusters identified by these ARNs.
  /// </li>
  /// <li>
  /// <code>db-instance-id</code> - Accepts instance identifiers and instance
  /// ARNs. The results list includes only pending maintenance actions for the
  /// DB instances identified by these ARNs.
  /// </li>
  /// </ul>
  ///
  /// Parameter [marker] :
  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  ///
  /// Parameter [maxRecords] :
  /// The maximum number of records to include in the response. If more records
  /// exist than the specified <code>MaxRecords</code> value, a pagination token
  /// (marker) is included in the response so that the remaining results can be
  /// retrieved.
  ///
  /// Default: 100
  ///
  /// Constraints: Minimum 20, maximum 100.
  ///
  /// Parameter [resourceIdentifier] :
  /// The ARN of a resource to return pending maintenance actions for.
  Future<PendingMaintenanceActionsMessage> describePendingMaintenanceActions({
    List<Filter>? filters,
    String? marker,
    int? maxRecords,
    String? resourceIdentifier,
  }) async {
    final $request = <String, String>{
      if (filters != null)
        if (filters.isEmpty)
          'Filters': ''
        else
          for (var i1 = 0; i1 < filters.length; i1++)
            for (var e3 in filters[i1].toQueryMap().entries)
              'Filters.Filter.${i1 + 1}.${e3.key}': e3.value,
      if (marker != null) 'Marker': marker,
      if (maxRecords != null) 'MaxRecords': maxRecords.toString(),
      if (resourceIdentifier != null) 'ResourceIdentifier': resourceIdentifier,
    };
    final $result = await _protocol.send(
      $request,
      action: 'DescribePendingMaintenanceActions',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'DescribePendingMaintenanceActionsResult',
    );
    return PendingMaintenanceActionsMessage.fromXml($result);
  }

  /// Forces a failover for a cluster.
  ///
  /// A failover for a cluster promotes one of the Amazon DocumentDB replicas
  /// (read-only instances) in the cluster to be the primary instance (the
  /// cluster writer).
  ///
  /// If the primary instance fails, Amazon DocumentDB automatically fails over
  /// to an Amazon DocumentDB replica, if one exists. You can force a failover
  /// when you want to simulate a failure of a primary instance for testing.
  ///
  /// May throw [DBClusterNotFoundFault].
  /// May throw [InvalidDBClusterStateFault].
  /// May throw [InvalidDBInstanceStateFault].
  ///
  /// Parameter [dBClusterIdentifier] :
  /// A cluster identifier to force a failover for. This parameter is not case
  /// sensitive.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must match the identifier of an existing <code>DBCluster</code>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [targetDBInstanceIdentifier] :
  /// The name of the instance to promote to the primary instance.
  ///
  /// You must specify the instance identifier for an Amazon DocumentDB replica
  /// in the cluster. For example, <code>mydbcluster-replica1</code>.
  Future<FailoverDBClusterResult> failoverDBCluster({
    String? dBClusterIdentifier,
    String? targetDBInstanceIdentifier,
  }) async {
    final $request = <String, String>{
      if (dBClusterIdentifier != null)
        'DBClusterIdentifier': dBClusterIdentifier,
      if (targetDBInstanceIdentifier != null)
        'TargetDBInstanceIdentifier': targetDBInstanceIdentifier,
    };
    final $result = await _protocol.send(
      $request,
      action: 'FailoverDBCluster',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'FailoverDBClusterResult',
    );
    return FailoverDBClusterResult.fromXml($result);
  }

  /// Promotes the specified secondary DB cluster to be the primary DB cluster
  /// in the global cluster when failing over a global cluster occurs.
  ///
  /// Use this operation to respond to an unplanned event, such as a regional
  /// disaster in the primary region. Failing over can result in a loss of write
  /// transaction data that wasn't replicated to the chosen secondary before the
  /// failover event occurred. However, the recovery process that promotes a DB
  /// instance on the chosen seconday DB cluster to be the primary writer DB
  /// instance guarantees that the data is in a transactionally consistent
  /// state.
  ///
  /// May throw [DBClusterNotFoundFault].
  /// May throw [GlobalClusterNotFoundFault].
  /// May throw [InvalidDBClusterStateFault].
  /// May throw [InvalidGlobalClusterStateFault].
  ///
  /// Parameter [globalClusterIdentifier] :
  /// The identifier of the Amazon DocumentDB global cluster to apply this
  /// operation. The identifier is the unique key assigned by the user when the
  /// cluster is created. In other words, it's the name of the global cluster.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must match the identifier of an existing global cluster.
  /// </li>
  /// <li>
  /// Minimum length of 1. Maximum length of 255.
  /// </li>
  /// </ul>
  /// Pattern: <code>\[A-Za-z\]\[0-9A-Za-z-:._\]*</code>
  ///
  /// Parameter [targetDbClusterIdentifier] :
  /// The identifier of the secondary Amazon DocumentDB cluster that you want to
  /// promote to the primary for the global cluster. Use the Amazon Resource
  /// Name (ARN) for the identifier so that Amazon DocumentDB can locate the
  /// cluster in its Amazon Web Services region.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must match the identifier of an existing secondary cluster.
  /// </li>
  /// <li>
  /// Minimum length of 1. Maximum length of 255.
  /// </li>
  /// </ul>
  /// Pattern: <code>\[A-Za-z\]\[0-9A-Za-z-:._\]*</code>
  ///
  /// Parameter [allowDataLoss] :
  /// Specifies whether to allow data loss for this global cluster operation.
  /// Allowing data loss triggers a global failover operation.
  ///
  /// If you don't specify <code>AllowDataLoss</code>, the global cluster
  /// operation defaults to a switchover.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Can't be specified together with the <code>Switchover</code> parameter.
  /// </li>
  /// </ul>
  ///
  /// Parameter [switchover] :
  /// Specifies whether to switch over this global database cluster.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Can't be specified together with the <code>AllowDataLoss</code> parameter.
  /// </li>
  /// </ul>
  Future<FailoverGlobalClusterResult> failoverGlobalCluster({
    required String globalClusterIdentifier,
    required String targetDbClusterIdentifier,
    bool? allowDataLoss,
    bool? switchover,
  }) async {
    final $request = <String, String>{
      'GlobalClusterIdentifier': globalClusterIdentifier,
      'TargetDbClusterIdentifier': targetDbClusterIdentifier,
      if (allowDataLoss != null) 'AllowDataLoss': allowDataLoss.toString(),
      if (switchover != null) 'Switchover': switchover.toString(),
    };
    final $result = await _protocol.send(
      $request,
      action: 'FailoverGlobalCluster',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'FailoverGlobalClusterResult',
    );
    return FailoverGlobalClusterResult.fromXml($result);
  }

  /// Lists all tags on an Amazon DocumentDB resource.
  ///
  /// May throw [DBClusterNotFoundFault].
  /// May throw [DBInstanceNotFoundFault].
  /// May throw [DBSnapshotNotFoundFault].
  ///
  /// Parameter [resourceName] :
  /// The Amazon DocumentDB resource with tags to be listed. This value is an
  /// Amazon Resource Name (ARN).
  ///
  /// Parameter [filters] :
  /// This parameter is not currently supported.
  Future<TagListMessage> listTagsForResource({
    required String resourceName,
    List<Filter>? filters,
  }) async {
    final $request = <String, String>{
      'ResourceName': resourceName,
      if (filters != null)
        if (filters.isEmpty)
          'Filters': ''
        else
          for (var i1 = 0; i1 < filters.length; i1++)
            for (var e3 in filters[i1].toQueryMap().entries)
              'Filters.Filter.${i1 + 1}.${e3.key}': e3.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ListTagsForResource',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ListTagsForResourceResult',
    );
    return TagListMessage.fromXml($result);
  }

  /// Modifies a setting for an Amazon DocumentDB cluster. You can change one or
  /// more database configuration parameters by specifying these parameters and
  /// the new values in the request.
  ///
  /// May throw [DBClusterAlreadyExistsFault].
  /// May throw [DBClusterNotFoundFault].
  /// May throw [DBClusterParameterGroupNotFoundFault].
  /// May throw [DBSubnetGroupNotFoundFault].
  /// May throw [InvalidDBClusterStateFault].
  /// May throw [InvalidDBInstanceStateFault].
  /// May throw [InvalidDBSecurityGroupStateFault].
  /// May throw [InvalidDBSubnetGroupStateFault].
  /// May throw [InvalidSubnet].
  /// May throw [InvalidVPCNetworkStateFault].
  /// May throw [NetworkTypeNotSupported].
  /// May throw [StorageQuotaExceededFault].
  ///
  /// Parameter [dBClusterIdentifier] :
  /// The cluster identifier for the cluster that is being modified. This
  /// parameter is not case sensitive.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must match the identifier of an existing <code>DBCluster</code>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [allowMajorVersionUpgrade] :
  /// A value that indicates whether major version upgrades are allowed.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// You must allow major version upgrades when specifying a value for the
  /// <code>EngineVersion</code> parameter that is a different major version
  /// than the cluster's current version.
  /// </li>
  /// <li>
  /// Since some parameters are version specific, changing them requires
  /// executing a new <code>ModifyDBCluster</code> API call after the in-place
  /// MVU completes.
  /// </li>
  /// </ul> <note>
  /// Performing an MVU directly impacts the following parameters:
  ///
  /// <ul>
  /// <li>
  /// <code>MasterUserPassword</code>
  /// </li>
  /// <li>
  /// <code>NewDBClusterIdentifier</code>
  /// </li>
  /// <li>
  /// <code>VpcSecurityGroupIds</code>
  /// </li>
  /// <li>
  /// <code>Port</code>
  /// </li>
  /// </ul> </note>
  ///
  /// Parameter [applyImmediately] :
  /// A value that specifies whether the changes in this request and any pending
  /// changes are asynchronously applied as soon as possible, regardless of the
  /// <code>PreferredMaintenanceWindow</code> setting for the cluster. If this
  /// parameter is set to <code>false</code>, changes to the cluster are applied
  /// during the next maintenance window.
  ///
  /// The <code>ApplyImmediately</code> parameter affects only the
  /// <code>NewDBClusterIdentifier</code> and <code>MasterUserPassword</code>
  /// values. If you set this parameter value to <code>false</code>, the changes
  /// to the <code>NewDBClusterIdentifier</code> and
  /// <code>MasterUserPassword</code> values are applied during the next
  /// maintenance window. All other changes are applied immediately, regardless
  /// of the value of the <code>ApplyImmediately</code> parameter.
  ///
  /// Default: <code>false</code>
  ///
  /// Parameter [backupRetentionPeriod] :
  /// The number of days for which automated backups are retained. You must
  /// specify a minimum value of 1.
  ///
  /// Default: 1
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must be a value from 1 to 35.
  /// </li>
  /// </ul>
  ///
  /// Parameter [cloudwatchLogsExportConfiguration] :
  /// The configuration setting for the log types to be enabled for export to
  /// Amazon CloudWatch Logs for a specific instance or cluster. The
  /// <code>EnableLogTypes</code> and <code>DisableLogTypes</code> arrays
  /// determine which logs are exported (or not exported) to CloudWatch Logs.
  ///
  /// Parameter [dBClusterParameterGroupName] :
  /// The name of the cluster parameter group to use for the cluster.
  ///
  /// Parameter [deletionProtection] :
  /// Specifies whether this cluster can be deleted. If
  /// <code>DeletionProtection</code> is enabled, the cluster cannot be deleted
  /// unless it is modified and <code>DeletionProtection</code> is disabled.
  /// <code>DeletionProtection</code> protects clusters from being accidentally
  /// deleted.
  ///
  /// Parameter [engineVersion] :
  /// The version number of the database engine to which you want to upgrade.
  /// Changing this parameter results in an outage. The change is applied during
  /// the next maintenance window unless <code>ApplyImmediately</code> is
  /// enabled.
  ///
  /// To list all of the available engine versions for Amazon DocumentDB use the
  /// following command:
  ///
  /// <code>aws docdb describe-db-engine-versions --engine docdb --query
  /// "DBEngineVersions\[\].EngineVersion"</code>
  ///
  /// Parameter [manageMasterUserPassword] :
  /// Specifies whether to manage the master user password with Amazon Web
  /// Services Secrets Manager. If the cluster doesn't manage the master user
  /// password with Amazon Web Services Secrets Manager, you can turn on this
  /// management. In this case, you can't specify
  /// <code>MasterUserPassword</code>. If the cluster already manages the master
  /// user password with Amazon Web Services Secrets Manager, and you specify
  /// that the master user password is not managed with Amazon Web Services
  /// Secrets Manager, then you must specify <code>MasterUserPassword</code>. In
  /// this case, Amazon DocumentDB deletes the secret and uses the new password
  /// for the master user specified by <code>MasterUserPassword</code>.
  ///
  /// Parameter [masterUserPassword] :
  /// The password for the master database user. This password can contain any
  /// printable ASCII character except forward slash (/), double quote ("), or
  /// the "at" symbol (@).
  ///
  /// Constraints: Must contain from 8 to 100 characters.
  ///
  /// Parameter [masterUserSecretKmsKeyId] :
  /// The Amazon Web Services KMS key identifier to encrypt a secret that is
  /// automatically generated and managed in Amazon Web Services Secrets
  /// Manager.
  ///
  /// This setting is valid only if both of the following conditions are met:
  ///
  /// <ul>
  /// <li>
  /// The cluster doesn't manage the master user password in Amazon Web Services
  /// Secrets Manager. If the cluster already manages the master user password
  /// in Amazon Web Services Secrets Manager, you can't change the KMS key that
  /// is used to encrypt the secret.
  /// </li>
  /// <li>
  /// You are enabling <code>ManageMasterUserPassword</code> to manage the
  /// master user password in Amazon Web Services Secrets Manager. If you are
  /// turning on <code>ManageMasterUserPassword</code> and don't specify
  /// <code>MasterUserSecretKmsKeyId</code>, then the
  /// <code>aws/secretsmanager</code> KMS key is used to encrypt the secret. If
  /// the secret is in a different Amazon Web Services account, then you can't
  /// use the <code>aws/secretsmanager</code> KMS key to encrypt the secret, and
  /// you must use a customer managed KMS key.
  /// </li>
  /// </ul>
  /// The Amazon Web Services KMS key identifier is the key ARN, key ID, alias
  /// ARN, or alias name for the KMS key. To use a KMS key in a different Amazon
  /// Web Services account, specify the key ARN or alias ARN.
  ///
  /// There is a default KMS key for your Amazon Web Services account. Your
  /// Amazon Web Services account has a different default KMS key for each
  /// Amazon Web Services Region.
  ///
  /// Parameter [networkType] :
  /// The network type of the cluster.
  ///
  /// The network type is determined by the <code>DBSubnetGroup</code> specified
  /// for the cluster. A <code>DBSubnetGroup</code> can support only the IPv4
  /// protocol or the IPv4 and the IPv6 protocols (<code>DUAL</code>).
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/vpc-clusters.html">DocumentDB
  /// clusters in a VPC</a> in the Amazon DocumentDB Developer Guide.
  ///
  /// Valid Values: <code>IPV4</code> | <code>DUAL</code>
  ///
  /// Parameter [newDBClusterIdentifier] :
  /// The new cluster identifier for the cluster when renaming a cluster. This
  /// value is stored as a lowercase string.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must contain from 1 to 63 letters, numbers, or hyphens.
  /// </li>
  /// <li>
  /// The first character must be a letter.
  /// </li>
  /// <li>
  /// Cannot end with a hyphen or contain two consecutive hyphens.
  /// </li>
  /// </ul>
  /// Example: <code>my-cluster2</code>
  ///
  /// Parameter [port] :
  /// The port number on which the cluster accepts connections.
  ///
  /// Constraints: Must be a value from <code>1150</code> to <code>65535</code>.
  ///
  /// Default: The same port as the original cluster.
  ///
  /// Parameter [preferredBackupWindow] :
  /// The daily time range during which automated backups are created if
  /// automated backups are enabled, using the
  /// <code>BackupRetentionPeriod</code> parameter.
  ///
  /// The default is a 30-minute window selected at random from an 8-hour block
  /// of time for each Amazon Web Services Region.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must be in the format <code>hh24:mi-hh24:mi</code>.
  /// </li>
  /// <li>
  /// Must be in Universal Coordinated Time (UTC).
  /// </li>
  /// <li>
  /// Must not conflict with the preferred maintenance window.
  /// </li>
  /// <li>
  /// Must be at least 30 minutes.
  /// </li>
  /// </ul>
  ///
  /// Parameter [preferredMaintenanceWindow] :
  /// The weekly time range during which system maintenance can occur, in
  /// Universal Coordinated Time (UTC).
  ///
  /// Format: <code>ddd:hh24:mi-ddd:hh24:mi</code>
  ///
  /// The default is a 30-minute window selected at random from an 8-hour block
  /// of time for each Amazon Web Services Region, occurring on a random day of
  /// the week.
  ///
  /// Valid days: Mon, Tue, Wed, Thu, Fri, Sat, Sun
  ///
  /// Constraints: Minimum 30-minute window.
  ///
  /// Parameter [rotateMasterUserPassword] :
  /// Specifies whether to rotate the secret managed by Amazon Web Services
  /// Secrets Manager for the master user password.
  ///
  /// This setting is valid only if the master user password is managed by
  /// Amazon DocumentDB in Amazon Web Services Secrets Manager for the cluster.
  /// The secret value contains the updated password.
  ///
  /// Constraint: You must apply the change immediately when rotating the master
  /// user password.
  ///
  /// Parameter [serverlessV2ScalingConfiguration] :
  /// Contains the scaling configuration of an Amazon DocumentDB Serverless
  /// cluster.
  ///
  /// Parameter [storageType] :
  /// The storage type to associate with the DB cluster.
  ///
  /// For information on storage types for Amazon DocumentDB clusters, see
  /// Cluster storage configurations in the <i>Amazon DocumentDB Developer
  /// Guide</i>.
  ///
  /// Valid values for storage type - <code>standard | iopt1</code>
  ///
  /// Default value is <code>standard </code>
  ///
  /// Parameter [vpcSecurityGroupIds] :
  /// A list of virtual private cloud (VPC) security groups that the cluster
  /// will belong to.
  Future<ModifyDBClusterResult> modifyDBCluster({
    required String dBClusterIdentifier,
    bool? allowMajorVersionUpgrade,
    bool? applyImmediately,
    int? backupRetentionPeriod,
    CloudwatchLogsExportConfiguration? cloudwatchLogsExportConfiguration,
    String? dBClusterParameterGroupName,
    bool? deletionProtection,
    String? engineVersion,
    bool? manageMasterUserPassword,
    String? masterUserPassword,
    String? masterUserSecretKmsKeyId,
    String? networkType,
    String? newDBClusterIdentifier,
    int? port,
    String? preferredBackupWindow,
    String? preferredMaintenanceWindow,
    bool? rotateMasterUserPassword,
    ServerlessV2ScalingConfiguration? serverlessV2ScalingConfiguration,
    String? storageType,
    List<String>? vpcSecurityGroupIds,
  }) async {
    final $request = <String, String>{
      'DBClusterIdentifier': dBClusterIdentifier,
      if (allowMajorVersionUpgrade != null)
        'AllowMajorVersionUpgrade': allowMajorVersionUpgrade.toString(),
      if (applyImmediately != null)
        'ApplyImmediately': applyImmediately.toString(),
      if (backupRetentionPeriod != null)
        'BackupRetentionPeriod': backupRetentionPeriod.toString(),
      if (cloudwatchLogsExportConfiguration != null)
        for (var e1 in cloudwatchLogsExportConfiguration.toQueryMap().entries)
          'CloudwatchLogsExportConfiguration.${e1.key}': e1.value,
      if (dBClusterParameterGroupName != null)
        'DBClusterParameterGroupName': dBClusterParameterGroupName,
      if (deletionProtection != null)
        'DeletionProtection': deletionProtection.toString(),
      if (engineVersion != null) 'EngineVersion': engineVersion,
      if (manageMasterUserPassword != null)
        'ManageMasterUserPassword': manageMasterUserPassword.toString(),
      if (masterUserPassword != null) 'MasterUserPassword': masterUserPassword,
      if (masterUserSecretKmsKeyId != null)
        'MasterUserSecretKmsKeyId': masterUserSecretKmsKeyId,
      if (networkType != null) 'NetworkType': networkType,
      if (newDBClusterIdentifier != null)
        'NewDBClusterIdentifier': newDBClusterIdentifier,
      if (port != null) 'Port': port.toString(),
      if (preferredBackupWindow != null)
        'PreferredBackupWindow': preferredBackupWindow,
      if (preferredMaintenanceWindow != null)
        'PreferredMaintenanceWindow': preferredMaintenanceWindow,
      if (rotateMasterUserPassword != null)
        'RotateMasterUserPassword': rotateMasterUserPassword.toString(),
      if (serverlessV2ScalingConfiguration != null)
        for (var e1 in serverlessV2ScalingConfiguration.toQueryMap().entries)
          'ServerlessV2ScalingConfiguration.${e1.key}': e1.value,
      if (storageType != null) 'StorageType': storageType,
      if (vpcSecurityGroupIds != null)
        if (vpcSecurityGroupIds.isEmpty)
          'VpcSecurityGroupIds': ''
        else
          for (var i1 = 0; i1 < vpcSecurityGroupIds.length; i1++)
            'VpcSecurityGroupIds.VpcSecurityGroupId.${i1 + 1}':
                vpcSecurityGroupIds[i1],
    };
    final $result = await _protocol.send(
      $request,
      action: 'ModifyDBCluster',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ModifyDBClusterResult',
    );
    return ModifyDBClusterResult.fromXml($result);
  }

  /// Modifies the parameters of a cluster parameter group. To modify more than
  /// one parameter, submit a list of the following: <code>ParameterName</code>,
  /// <code>ParameterValue</code>, and <code>ApplyMethod</code>. A maximum of 20
  /// parameters can be modified in a single request.
  /// <note>
  /// Changes to dynamic parameters are applied immediately. Changes to static
  /// parameters require a reboot or maintenance window before the change can
  /// take effect.
  /// </note> <important>
  /// After you create a cluster parameter group, you should wait at least 5
  /// minutes before creating your first cluster that uses that cluster
  /// parameter group as the default parameter group. This allows Amazon
  /// DocumentDB to fully complete the create action before the parameter group
  /// is used as the default for a new cluster. This step is especially
  /// important for parameters that are critical when creating the default
  /// database for a cluster, such as the character set for the default database
  /// defined by the <code>character_set_database</code> parameter.
  /// </important>
  ///
  /// May throw [DBParameterGroupNotFoundFault].
  /// May throw [InvalidDBParameterGroupStateFault].
  ///
  /// Parameter [dBClusterParameterGroupName] :
  /// The name of the cluster parameter group to modify.
  ///
  /// Parameter [parameters] :
  /// A list of parameters in the cluster parameter group to modify.
  Future<DBClusterParameterGroupNameMessage> modifyDBClusterParameterGroup({
    required String dBClusterParameterGroupName,
    required List<Parameter> parameters,
  }) async {
    final $request = <String, String>{
      'DBClusterParameterGroupName': dBClusterParameterGroupName,
      if (parameters.isEmpty)
        'Parameters': ''
      else
        for (var i1 = 0; i1 < parameters.length; i1++)
          for (var e3 in parameters[i1].toQueryMap().entries)
            'Parameters.Parameter.${i1 + 1}.${e3.key}': e3.value,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ModifyDBClusterParameterGroup',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ModifyDBClusterParameterGroupResult',
    );
    return DBClusterParameterGroupNameMessage.fromXml($result);
  }

  /// Adds an attribute and values to, or removes an attribute and values from,
  /// a manual cluster snapshot.
  ///
  /// To share a manual cluster snapshot with other Amazon Web Services
  /// accounts, specify <code>restore</code> as the <code>AttributeName</code>,
  /// and use the <code>ValuesToAdd</code> parameter to add a list of IDs of the
  /// Amazon Web Services accounts that are authorized to restore the manual
  /// cluster snapshot. Use the value <code>all</code> to make the manual
  /// cluster snapshot public, which means that it can be copied or restored by
  /// all Amazon Web Services accounts. Do not add the <code>all</code> value
  /// for any manual cluster snapshots that contain private information that you
  /// don't want available to all Amazon Web Services accounts. If a manual
  /// cluster snapshot is encrypted, it can be shared, but only by specifying a
  /// list of authorized Amazon Web Services account IDs for the
  /// <code>ValuesToAdd</code> parameter. You can't use <code>all</code> as a
  /// value for that parameter in this case.
  ///
  /// May throw [DBClusterSnapshotNotFoundFault].
  /// May throw [InvalidDBClusterSnapshotStateFault].
  /// May throw [SharedSnapshotQuotaExceededFault].
  ///
  /// Parameter [attributeName] :
  /// The name of the cluster snapshot attribute to modify.
  ///
  /// To manage authorization for other Amazon Web Services accounts to copy or
  /// restore a manual cluster snapshot, set this value to <code>restore</code>.
  ///
  /// Parameter [dBClusterSnapshotIdentifier] :
  /// The identifier for the cluster snapshot to modify the attributes for.
  ///
  /// Parameter [valuesToAdd] :
  /// A list of cluster snapshot attributes to add to the attribute specified by
  /// <code>AttributeName</code>.
  ///
  /// To authorize other Amazon Web Services accounts to copy or restore a
  /// manual cluster snapshot, set this list to include one or more Amazon Web
  /// Services account IDs. To make the manual cluster snapshot restorable by
  /// any Amazon Web Services account, set it to <code>all</code>. Do not add
  /// the <code>all</code> value for any manual cluster snapshots that contain
  /// private information that you don't want to be available to all Amazon Web
  /// Services accounts.
  ///
  /// Parameter [valuesToRemove] :
  /// A list of cluster snapshot attributes to remove from the attribute
  /// specified by <code>AttributeName</code>.
  ///
  /// To remove authorization for other Amazon Web Services accounts to copy or
  /// restore a manual cluster snapshot, set this list to include one or more
  /// Amazon Web Services account identifiers. To remove authorization for any
  /// Amazon Web Services account to copy or restore the cluster snapshot, set
  /// it to <code>all</code> . If you specify <code>all</code>, an Amazon Web
  /// Services account whose account ID is explicitly added to the
  /// <code>restore</code> attribute can still copy or restore a manual cluster
  /// snapshot.
  Future<ModifyDBClusterSnapshotAttributeResult>
      modifyDBClusterSnapshotAttribute({
    required String attributeName,
    required String dBClusterSnapshotIdentifier,
    List<String>? valuesToAdd,
    List<String>? valuesToRemove,
  }) async {
    final $request = <String, String>{
      'AttributeName': attributeName,
      'DBClusterSnapshotIdentifier': dBClusterSnapshotIdentifier,
      if (valuesToAdd != null)
        if (valuesToAdd.isEmpty)
          'ValuesToAdd': ''
        else
          for (var i1 = 0; i1 < valuesToAdd.length; i1++)
            'ValuesToAdd.AttributeValue.${i1 + 1}': valuesToAdd[i1],
      if (valuesToRemove != null)
        if (valuesToRemove.isEmpty)
          'ValuesToRemove': ''
        else
          for (var i1 = 0; i1 < valuesToRemove.length; i1++)
            'ValuesToRemove.AttributeValue.${i1 + 1}': valuesToRemove[i1],
    };
    final $result = await _protocol.send(
      $request,
      action: 'ModifyDBClusterSnapshotAttribute',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ModifyDBClusterSnapshotAttributeResult',
    );
    return ModifyDBClusterSnapshotAttributeResult.fromXml($result);
  }

  /// Modifies settings for an instance. You can change one or more database
  /// configuration parameters by specifying these parameters and the new values
  /// in the request.
  ///
  /// May throw [AuthorizationNotFoundFault].
  /// May throw [CertificateNotFoundFault].
  /// May throw [DBInstanceAlreadyExistsFault].
  /// May throw [DBInstanceNotFoundFault].
  /// May throw [DBParameterGroupNotFoundFault].
  /// May throw [DBSecurityGroupNotFoundFault].
  /// May throw [DBUpgradeDependencyFailureFault].
  /// May throw [InsufficientDBInstanceCapacityFault].
  /// May throw [InvalidDBInstanceStateFault].
  /// May throw [InvalidDBSecurityGroupStateFault].
  /// May throw [InvalidVPCNetworkStateFault].
  /// May throw [StorageQuotaExceededFault].
  /// May throw [StorageTypeNotSupportedFault].
  ///
  /// Parameter [dBInstanceIdentifier] :
  /// The instance identifier. This value is stored as a lowercase string.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must match the identifier of an existing <code>DBInstance</code>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [applyImmediately] :
  /// Specifies whether the modifications in this request and any pending
  /// modifications are asynchronously applied as soon as possible, regardless
  /// of the <code>PreferredMaintenanceWindow</code> setting for the instance.
  ///
  /// If this parameter is set to <code>false</code>, changes to the instance
  /// are applied during the next maintenance window. Some parameter changes can
  /// cause an outage and are applied on the next reboot.
  ///
  /// Default: <code>false</code>
  ///
  /// Parameter [autoMinorVersionUpgrade] :
  /// This parameter does not apply to Amazon DocumentDB. Amazon DocumentDB does
  /// not perform minor version upgrades regardless of the value set.
  ///
  /// Parameter [cACertificateIdentifier] :
  /// Indicates the certificate that needs to be associated with the instance.
  ///
  /// Parameter [certificateRotationRestart] :
  /// Specifies whether the DB instance is restarted when you rotate your
  /// SSL/TLS certificate.
  ///
  /// By default, the DB instance is restarted when you rotate your SSL/TLS
  /// certificate. The certificate is not updated until the DB instance is
  /// restarted.
  /// <important>
  /// Set this parameter only if you are <i>not</i> using SSL/TLS to connect to
  /// the DB instance.
  /// </important>
  /// If you are using SSL/TLS to connect to the DB instance, see <a
  /// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/ca_cert_rotation.html">Updating
  /// Your Amazon DocumentDB TLS Certificates</a> and <a
  /// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/security.encryption.ssl.html">
  /// Encrypting Data in Transit</a> in the <i>Amazon DocumentDB Developer
  /// Guide</i>.
  ///
  /// Parameter [copyTagsToSnapshot] :
  /// A value that indicates whether to copy all tags from the DB instance to
  /// snapshots of the DB instance. By default, tags are not copied.
  ///
  /// Parameter [dBInstanceClass] :
  /// The new compute and memory capacity of the instance; for example,
  /// <code>db.r5.large</code>. Not all instance classes are available in all
  /// Amazon Web Services Regions.
  ///
  /// If you modify the instance class, an outage occurs during the change. The
  /// change is applied during the next maintenance window, unless
  /// <code>ApplyImmediately</code> is specified as <code>true</code> for this
  /// request.
  ///
  /// Default: Uses existing setting.
  ///
  /// Parameter [enablePerformanceInsights] :
  /// A value that indicates whether to enable Performance Insights for the DB
  /// Instance. For more information, see <a
  /// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/performance-insights.html">Using
  /// Amazon Performance Insights</a>.
  ///
  /// Parameter [newDBInstanceIdentifier] :
  /// The new instance identifier for the instance when renaming an instance.
  /// When you change the instance identifier, an instance reboot occurs
  /// immediately if you set <code>Apply Immediately</code> to
  /// <code>true</code>. It occurs during the next maintenance window if you set
  /// <code>Apply Immediately</code> to <code>false</code>. This value is stored
  /// as a lowercase string.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must contain from 1 to 63 letters, numbers, or hyphens.
  /// </li>
  /// <li>
  /// The first character must be a letter.
  /// </li>
  /// <li>
  /// Cannot end with a hyphen or contain two consecutive hyphens.
  /// </li>
  /// </ul>
  /// Example: <code>mydbinstance</code>
  ///
  /// Parameter [performanceInsightsKMSKeyId] :
  /// The KMS key identifier for encryption of Performance Insights data.
  ///
  /// The KMS key identifier is the key ARN, key ID, alias ARN, or alias name
  /// for the KMS key.
  ///
  /// If you do not specify a value for PerformanceInsightsKMSKeyId, then Amazon
  /// DocumentDB uses your default KMS key. There is a default KMS key for your
  /// Amazon Web Services account. Your Amazon Web Services account has a
  /// different default KMS key for each Amazon Web Services region.
  ///
  /// Parameter [preferredMaintenanceWindow] :
  /// The weekly time range (in UTC) during which system maintenance can occur,
  /// which might result in an outage. Changing this parameter doesn't result in
  /// an outage except in the following situation, and the change is
  /// asynchronously applied as soon as possible. If there are pending actions
  /// that cause a reboot, and the maintenance window is changed to include the
  /// current time, changing this parameter causes a reboot of the instance. If
  /// you are moving this window to the current time, there must be at least 30
  /// minutes between the current time and end of the window to ensure that
  /// pending changes are applied.
  ///
  /// Default: Uses existing setting.
  ///
  /// Format: <code>ddd:hh24:mi-ddd:hh24:mi</code>
  ///
  /// Valid days: Mon, Tue, Wed, Thu, Fri, Sat, Sun
  ///
  /// Constraints: Must be at least 30 minutes.
  ///
  /// Parameter [promotionTier] :
  /// A value that specifies the order in which an Amazon DocumentDB replica is
  /// promoted to the primary instance after a failure of the existing primary
  /// instance.
  ///
  /// Default: 1
  ///
  /// Valid values: 0-15
  Future<ModifyDBInstanceResult> modifyDBInstance({
    required String dBInstanceIdentifier,
    bool? applyImmediately,
    bool? autoMinorVersionUpgrade,
    String? cACertificateIdentifier,
    bool? certificateRotationRestart,
    bool? copyTagsToSnapshot,
    String? dBInstanceClass,
    bool? enablePerformanceInsights,
    String? newDBInstanceIdentifier,
    String? performanceInsightsKMSKeyId,
    String? preferredMaintenanceWindow,
    int? promotionTier,
  }) async {
    final $request = <String, String>{
      'DBInstanceIdentifier': dBInstanceIdentifier,
      if (applyImmediately != null)
        'ApplyImmediately': applyImmediately.toString(),
      if (autoMinorVersionUpgrade != null)
        'AutoMinorVersionUpgrade': autoMinorVersionUpgrade.toString(),
      if (cACertificateIdentifier != null)
        'CACertificateIdentifier': cACertificateIdentifier,
      if (certificateRotationRestart != null)
        'CertificateRotationRestart': certificateRotationRestart.toString(),
      if (copyTagsToSnapshot != null)
        'CopyTagsToSnapshot': copyTagsToSnapshot.toString(),
      if (dBInstanceClass != null) 'DBInstanceClass': dBInstanceClass,
      if (enablePerformanceInsights != null)
        'EnablePerformanceInsights': enablePerformanceInsights.toString(),
      if (newDBInstanceIdentifier != null)
        'NewDBInstanceIdentifier': newDBInstanceIdentifier,
      if (performanceInsightsKMSKeyId != null)
        'PerformanceInsightsKMSKeyId': performanceInsightsKMSKeyId,
      if (preferredMaintenanceWindow != null)
        'PreferredMaintenanceWindow': preferredMaintenanceWindow,
      if (promotionTier != null) 'PromotionTier': promotionTier.toString(),
    };
    final $result = await _protocol.send(
      $request,
      action: 'ModifyDBInstance',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ModifyDBInstanceResult',
    );
    return ModifyDBInstanceResult.fromXml($result);
  }

  /// Modifies an existing subnet group. subnet groups must contain at least one
  /// subnet in at least two Availability Zones in the Amazon Web Services
  /// Region.
  ///
  /// May throw [DBSubnetGroupDoesNotCoverEnoughAZs].
  /// May throw [DBSubnetGroupNotFoundFault].
  /// May throw [DBSubnetQuotaExceededFault].
  /// May throw [InvalidSubnet].
  /// May throw [SubnetAlreadyInUse].
  ///
  /// Parameter [dBSubnetGroupName] :
  /// The name for the subnet group. This value is stored as a lowercase string.
  /// You can't modify the default subnet group.
  ///
  /// Constraints: Must match the name of an existing
  /// <code>DBSubnetGroup</code>. Must not be default.
  ///
  /// Example: <code>mySubnetgroup</code>
  ///
  /// Parameter [subnetIds] :
  /// The Amazon EC2 subnet IDs for the subnet group.
  ///
  /// Parameter [dBSubnetGroupDescription] :
  /// The description for the subnet group.
  Future<ModifyDBSubnetGroupResult> modifyDBSubnetGroup({
    required String dBSubnetGroupName,
    required List<String> subnetIds,
    String? dBSubnetGroupDescription,
  }) async {
    final $request = <String, String>{
      'DBSubnetGroupName': dBSubnetGroupName,
      if (subnetIds.isEmpty)
        'SubnetIds': ''
      else
        for (var i1 = 0; i1 < subnetIds.length; i1++)
          'SubnetIds.SubnetIdentifier.${i1 + 1}': subnetIds[i1],
      if (dBSubnetGroupDescription != null)
        'DBSubnetGroupDescription': dBSubnetGroupDescription,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ModifyDBSubnetGroup',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ModifyDBSubnetGroupResult',
    );
    return ModifyDBSubnetGroupResult.fromXml($result);
  }

  /// Modifies an existing Amazon DocumentDB event notification subscription.
  ///
  /// May throw [EventSubscriptionQuotaExceededFault].
  /// May throw [SNSInvalidTopicFault].
  /// May throw [SNSNoAuthorizationFault].
  /// May throw [SNSTopicArnNotFoundFault].
  /// May throw [SubscriptionCategoryNotFoundFault].
  /// May throw [SubscriptionNotFoundFault].
  ///
  /// Parameter [subscriptionName] :
  /// The name of the Amazon DocumentDB event notification subscription.
  ///
  /// Parameter [enabled] :
  /// A Boolean value; set to <code>true</code> to activate the subscription.
  ///
  /// Parameter [eventCategories] :
  /// A list of event categories for a <code>SourceType</code> that you want to
  /// subscribe to.
  ///
  /// Parameter [snsTopicArn] :
  /// The Amazon Resource Name (ARN) of the SNS topic created for event
  /// notification. The ARN is created by Amazon SNS when you create a topic and
  /// subscribe to it.
  ///
  /// Parameter [sourceType] :
  /// The type of source that is generating the events. For example, if you want
  /// to be notified of events generated by an instance, set this parameter to
  /// <code>db-instance</code>. If this value is not specified, all events are
  /// returned.
  ///
  /// Valid values: <code>db-instance</code>, <code>db-parameter-group</code>,
  /// <code>db-security-group</code>
  Future<ModifyEventSubscriptionResult> modifyEventSubscription({
    required String subscriptionName,
    bool? enabled,
    List<String>? eventCategories,
    String? snsTopicArn,
    String? sourceType,
  }) async {
    final $request = <String, String>{
      'SubscriptionName': subscriptionName,
      if (enabled != null) 'Enabled': enabled.toString(),
      if (eventCategories != null)
        if (eventCategories.isEmpty)
          'EventCategories': ''
        else
          for (var i1 = 0; i1 < eventCategories.length; i1++)
            'EventCategories.EventCategory.${i1 + 1}': eventCategories[i1],
      if (snsTopicArn != null) 'SnsTopicArn': snsTopicArn,
      if (sourceType != null) 'SourceType': sourceType,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ModifyEventSubscription',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ModifyEventSubscriptionResult',
    );
    return ModifyEventSubscriptionResult.fromXml($result);
  }

  /// Modify a setting for an Amazon DocumentDB global cluster. You can change
  /// one or more configuration parameters (for example: deletion protection),
  /// or the global cluster identifier by specifying these parameters and the
  /// new values in the request.
  /// <note>
  /// This action only applies to Amazon DocumentDB clusters.
  /// </note>
  ///
  /// May throw [GlobalClusterNotFoundFault].
  /// May throw [InvalidGlobalClusterStateFault].
  ///
  /// Parameter [globalClusterIdentifier] :
  /// The identifier for the global cluster being modified. This parameter isn't
  /// case-sensitive.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must match the identifier of an existing global cluster.
  /// </li>
  /// </ul>
  ///
  /// Parameter [deletionProtection] :
  /// Indicates if the global cluster has deletion protection enabled. The
  /// global cluster can't be deleted when deletion protection is enabled.
  ///
  /// Parameter [newGlobalClusterIdentifier] :
  /// The new identifier for a global cluster when you modify a global cluster.
  /// This value is stored as a lowercase string.
  ///
  /// <ul>
  /// <li>
  /// Must contain from 1 to 63 letters, numbers, or hyphens
  ///
  /// The first character must be a letter
  ///
  /// Can't end with a hyphen or contain two consecutive hyphens
  /// </li>
  /// </ul>
  /// Example: <code>my-cluster2</code>
  Future<ModifyGlobalClusterResult> modifyGlobalCluster({
    required String globalClusterIdentifier,
    bool? deletionProtection,
    String? newGlobalClusterIdentifier,
  }) async {
    final $request = <String, String>{
      'GlobalClusterIdentifier': globalClusterIdentifier,
      if (deletionProtection != null)
        'DeletionProtection': deletionProtection.toString(),
      if (newGlobalClusterIdentifier != null)
        'NewGlobalClusterIdentifier': newGlobalClusterIdentifier,
    };
    final $result = await _protocol.send(
      $request,
      action: 'ModifyGlobalCluster',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ModifyGlobalClusterResult',
    );
    return ModifyGlobalClusterResult.fromXml($result);
  }

  /// You might need to reboot your instance, usually for maintenance reasons.
  /// For example, if you make certain changes, or if you change the cluster
  /// parameter group that is associated with the instance, you must reboot the
  /// instance for the changes to take effect.
  ///
  /// Rebooting an instance restarts the database engine service. Rebooting an
  /// instance results in a momentary outage, during which the instance status
  /// is set to <i>rebooting</i>.
  ///
  /// May throw [DBInstanceNotFoundFault].
  /// May throw [InvalidDBInstanceStateFault].
  ///
  /// Parameter [dBInstanceIdentifier] :
  /// The instance identifier. This parameter is stored as a lowercase string.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must match the identifier of an existing <code>DBInstance</code>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [forceFailover] :
  /// When <code>true</code>, the reboot is conducted through a Multi-AZ
  /// failover.
  ///
  /// Constraint: You can't specify <code>true</code> if the instance is not
  /// configured for Multi-AZ.
  Future<RebootDBInstanceResult> rebootDBInstance({
    required String dBInstanceIdentifier,
    bool? forceFailover,
  }) async {
    final $request = <String, String>{
      'DBInstanceIdentifier': dBInstanceIdentifier,
      if (forceFailover != null) 'ForceFailover': forceFailover.toString(),
    };
    final $result = await _protocol.send(
      $request,
      action: 'RebootDBInstance',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'RebootDBInstanceResult',
    );
    return RebootDBInstanceResult.fromXml($result);
  }

  /// Detaches an Amazon DocumentDB secondary cluster from a global cluster. The
  /// cluster becomes a standalone cluster with read-write capability instead of
  /// being read-only and receiving data from a primary in a different region.
  /// <note>
  /// This action only applies to Amazon DocumentDB clusters.
  /// </note>
  ///
  /// May throw [DBClusterNotFoundFault].
  /// May throw [GlobalClusterNotFoundFault].
  /// May throw [InvalidGlobalClusterStateFault].
  ///
  /// Parameter [dbClusterIdentifier] :
  /// The Amazon Resource Name (ARN) identifying the cluster that was detached
  /// from the Amazon DocumentDB global cluster.
  ///
  /// Parameter [globalClusterIdentifier] :
  /// The cluster identifier to detach from the Amazon DocumentDB global
  /// cluster.
  Future<RemoveFromGlobalClusterResult> removeFromGlobalCluster({
    required String dbClusterIdentifier,
    required String globalClusterIdentifier,
  }) async {
    final $request = <String, String>{
      'DbClusterIdentifier': dbClusterIdentifier,
      'GlobalClusterIdentifier': globalClusterIdentifier,
    };
    final $result = await _protocol.send(
      $request,
      action: 'RemoveFromGlobalCluster',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'RemoveFromGlobalClusterResult',
    );
    return RemoveFromGlobalClusterResult.fromXml($result);
  }

  /// Removes a source identifier from an existing Amazon DocumentDB event
  /// notification subscription.
  ///
  /// May throw [SourceNotFoundFault].
  /// May throw [SubscriptionNotFoundFault].
  ///
  /// Parameter [sourceIdentifier] :
  /// The source identifier to be removed from the subscription, such as the
  /// instance identifier for an instance, or the name of a security group.
  ///
  /// Parameter [subscriptionName] :
  /// The name of the Amazon DocumentDB event notification subscription that you
  /// want to remove a source identifier from.
  Future<RemoveSourceIdentifierFromSubscriptionResult>
      removeSourceIdentifierFromSubscription({
    required String sourceIdentifier,
    required String subscriptionName,
  }) async {
    final $request = <String, String>{
      'SourceIdentifier': sourceIdentifier,
      'SubscriptionName': subscriptionName,
    };
    final $result = await _protocol.send(
      $request,
      action: 'RemoveSourceIdentifierFromSubscription',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'RemoveSourceIdentifierFromSubscriptionResult',
    );
    return RemoveSourceIdentifierFromSubscriptionResult.fromXml($result);
  }

  /// Removes metadata tags from an Amazon DocumentDB resource.
  ///
  /// May throw [DBClusterNotFoundFault].
  /// May throw [DBInstanceNotFoundFault].
  /// May throw [DBSnapshotNotFoundFault].
  ///
  /// Parameter [resourceName] :
  /// The Amazon DocumentDB resource that the tags are removed from. This value
  /// is an Amazon Resource Name (ARN).
  ///
  /// Parameter [tagKeys] :
  /// The tag key (name) of the tag to be removed.
  Future<void> removeTagsFromResource({
    required String resourceName,
    required List<String> tagKeys,
  }) async {
    final $request = <String, String>{
      'ResourceName': resourceName,
      if (tagKeys.isEmpty)
        'TagKeys': ''
      else
        for (var i1 = 0; i1 < tagKeys.length; i1++)
          'TagKeys.member.${i1 + 1}': tagKeys[i1],
    };
    await _protocol.send(
      $request,
      action: 'RemoveTagsFromResource',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Modifies the parameters of a cluster parameter group to the default value.
  /// To reset specific parameters, submit a list of the following:
  /// <code>ParameterName</code> and <code>ApplyMethod</code>. To reset the
  /// entire cluster parameter group, specify the
  /// <code>DBClusterParameterGroupName</code> and
  /// <code>ResetAllParameters</code> parameters.
  ///
  /// When you reset the entire group, dynamic parameters are updated
  /// immediately and static parameters are set to <code>pending-reboot</code>
  /// to take effect on the next DB instance reboot.
  ///
  /// May throw [DBParameterGroupNotFoundFault].
  /// May throw [InvalidDBParameterGroupStateFault].
  ///
  /// Parameter [dBClusterParameterGroupName] :
  /// The name of the cluster parameter group to reset.
  ///
  /// Parameter [parameters] :
  /// A list of parameter names in the cluster parameter group to reset to the
  /// default values. You can't use this parameter if the
  /// <code>ResetAllParameters</code> parameter is set to <code>true</code>.
  ///
  /// Parameter [resetAllParameters] :
  /// A value that is set to <code>true</code> to reset all parameters in the
  /// cluster parameter group to their default values, and <code>false</code>
  /// otherwise. You can't use this parameter if there is a list of parameter
  /// names specified for the <code>Parameters</code> parameter.
  Future<DBClusterParameterGroupNameMessage> resetDBClusterParameterGroup({
    required String dBClusterParameterGroupName,
    List<Parameter>? parameters,
    bool? resetAllParameters,
  }) async {
    final $request = <String, String>{
      'DBClusterParameterGroupName': dBClusterParameterGroupName,
      if (parameters != null)
        if (parameters.isEmpty)
          'Parameters': ''
        else
          for (var i1 = 0; i1 < parameters.length; i1++)
            for (var e3 in parameters[i1].toQueryMap().entries)
              'Parameters.Parameter.${i1 + 1}.${e3.key}': e3.value,
      if (resetAllParameters != null)
        'ResetAllParameters': resetAllParameters.toString(),
    };
    final $result = await _protocol.send(
      $request,
      action: 'ResetDBClusterParameterGroup',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'ResetDBClusterParameterGroupResult',
    );
    return DBClusterParameterGroupNameMessage.fromXml($result);
  }

  /// Creates a new cluster from a snapshot or cluster snapshot.
  ///
  /// If a snapshot is specified, the target cluster is created from the source
  /// DB snapshot with a default configuration and default security group.
  ///
  /// If a cluster snapshot is specified, the target cluster is created from the
  /// source cluster restore point with the same configuration as the original
  /// source DB cluster, except that the new cluster is created with the default
  /// security group.
  ///
  /// May throw [DBClusterAlreadyExistsFault].
  /// May throw [DBClusterQuotaExceededFault].
  /// May throw [DBClusterSnapshotNotFoundFault].
  /// May throw [DBSnapshotNotFoundFault].
  /// May throw [DBSubnetGroupNotFoundFault].
  /// May throw [InsufficientDBClusterCapacityFault].
  /// May throw [InsufficientStorageClusterCapacityFault].
  /// May throw [InvalidDBClusterSnapshotStateFault].
  /// May throw [InvalidDBSnapshotStateFault].
  /// May throw [InvalidRestoreFault].
  /// May throw [InvalidSubnet].
  /// May throw [InvalidVPCNetworkStateFault].
  /// May throw [KMSKeyNotAccessibleFault].
  /// May throw [NetworkTypeNotSupported].
  /// May throw [StorageQuotaExceededFault].
  ///
  /// Parameter [dBClusterIdentifier] :
  /// The name of the cluster to create from the snapshot or cluster snapshot.
  /// This parameter isn't case sensitive.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must contain from 1 to 63 letters, numbers, or hyphens.
  /// </li>
  /// <li>
  /// The first character must be a letter.
  /// </li>
  /// <li>
  /// Cannot end with a hyphen or contain two consecutive hyphens.
  /// </li>
  /// </ul>
  /// Example: <code>my-snapshot-id</code>
  ///
  /// Parameter [engine] :
  /// The database engine to use for the new cluster.
  ///
  /// Default: The same as source.
  ///
  /// Constraint: Must be compatible with the engine of the source.
  ///
  /// Parameter [snapshotIdentifier] :
  /// The identifier for the snapshot or cluster snapshot to restore from.
  ///
  /// You can use either the name or the Amazon Resource Name (ARN) to specify a
  /// cluster snapshot. However, you can use only the ARN to specify a snapshot.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must match the identifier of an existing snapshot.
  /// </li>
  /// </ul>
  ///
  /// Parameter [availabilityZones] :
  /// Provides the list of Amazon EC2 Availability Zones that instances in the
  /// restored DB cluster can be created in.
  ///
  /// Parameter [dBClusterParameterGroupName] :
  /// The name of the DB cluster parameter group to associate with this DB
  /// cluster.
  ///
  /// <i>Type:</i> String. <i>Required:</i> No.
  ///
  /// If this argument is omitted, the default DB cluster parameter group is
  /// used. If supplied, must match the name of an existing default DB cluster
  /// parameter group. The string must consist of from 1 to 255 letters, numbers
  /// or hyphens. Its first character must be a letter, and it cannot end with a
  /// hyphen or contain two consecutive hyphens.
  ///
  /// Parameter [dBSubnetGroupName] :
  /// The name of the subnet group to use for the new cluster.
  ///
  /// Constraints: If provided, must match the name of an existing
  /// <code>DBSubnetGroup</code>.
  ///
  /// Example: <code>mySubnetgroup</code>
  ///
  /// Parameter [deletionProtection] :
  /// Specifies whether this cluster can be deleted. If
  /// <code>DeletionProtection</code> is enabled, the cluster cannot be deleted
  /// unless it is modified and <code>DeletionProtection</code> is disabled.
  /// <code>DeletionProtection</code> protects clusters from being accidentally
  /// deleted.
  ///
  /// Parameter [enableCloudwatchLogsExports] :
  /// A list of log types that must be enabled for exporting to Amazon
  /// CloudWatch Logs.
  ///
  /// Parameter [engineVersion] :
  /// The version of the database engine to use for the new cluster.
  ///
  /// Parameter [kmsKeyId] :
  /// The KMS key identifier to use when restoring an encrypted cluster from a
  /// DB snapshot or cluster snapshot.
  ///
  /// The KMS key identifier is the Amazon Resource Name (ARN) for the KMS
  /// encryption key. If you are restoring a cluster with the same Amazon Web
  /// Services account that owns the KMS encryption key used to encrypt the new
  /// cluster, then you can use the KMS key alias instead of the ARN for the KMS
  /// encryption key.
  ///
  /// If you do not specify a value for the <code>KmsKeyId</code> parameter,
  /// then the following occurs:
  ///
  /// <ul>
  /// <li>
  /// If the snapshot or cluster snapshot in <code>SnapshotIdentifier</code> is
  /// encrypted, then the restored cluster is encrypted using the KMS key that
  /// was used to encrypt the snapshot or the cluster snapshot.
  /// </li>
  /// <li>
  /// If the snapshot or the cluster snapshot in <code>SnapshotIdentifier</code>
  /// is not encrypted, then the restored DB cluster is not encrypted.
  /// </li>
  /// </ul>
  ///
  /// Parameter [networkType] :
  /// The network type of the cluster.
  ///
  /// The network type is determined by the <code>DBSubnetGroup</code> specified
  /// for the cluster. A <code>DBSubnetGroup</code> can support only the IPv4
  /// protocol or the IPv4 and the IPv6 protocols (<code>DUAL</code>).
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/vpc-clusters.html">DocumentDB
  /// clusters in a VPC</a> in the Amazon DocumentDB Developer Guide.
  ///
  /// Valid Values: <code>IPV4</code> | <code>DUAL</code>
  ///
  /// Parameter [port] :
  /// The port number on which the new cluster accepts connections.
  ///
  /// Constraints: Must be a value from <code>1150</code> to <code>65535</code>.
  ///
  /// Default: The same port as the original cluster.
  ///
  /// Parameter [serverlessV2ScalingConfiguration] :
  /// Contains the scaling configuration of an Amazon DocumentDB Serverless
  /// cluster.
  ///
  /// Parameter [storageType] :
  /// The storage type to associate with the DB cluster.
  ///
  /// For information on storage types for Amazon DocumentDB clusters, see
  /// Cluster storage configurations in the <i>Amazon DocumentDB Developer
  /// Guide</i>.
  ///
  /// Valid values for storage type - <code>standard | iopt1</code>
  ///
  /// Default value is <code>standard </code>
  ///
  /// Parameter [tags] :
  /// The tags to be assigned to the restored cluster.
  ///
  /// Parameter [vpcSecurityGroupIds] :
  /// A list of virtual private cloud (VPC) security groups that the new cluster
  /// will belong to.
  Future<RestoreDBClusterFromSnapshotResult> restoreDBClusterFromSnapshot({
    required String dBClusterIdentifier,
    required String engine,
    required String snapshotIdentifier,
    List<String>? availabilityZones,
    String? dBClusterParameterGroupName,
    String? dBSubnetGroupName,
    bool? deletionProtection,
    List<String>? enableCloudwatchLogsExports,
    String? engineVersion,
    String? kmsKeyId,
    String? networkType,
    int? port,
    ServerlessV2ScalingConfiguration? serverlessV2ScalingConfiguration,
    String? storageType,
    List<Tag>? tags,
    List<String>? vpcSecurityGroupIds,
  }) async {
    final $request = <String, String>{
      'DBClusterIdentifier': dBClusterIdentifier,
      'Engine': engine,
      'SnapshotIdentifier': snapshotIdentifier,
      if (availabilityZones != null)
        if (availabilityZones.isEmpty)
          'AvailabilityZones': ''
        else
          for (var i1 = 0; i1 < availabilityZones.length; i1++)
            'AvailabilityZones.AvailabilityZone.${i1 + 1}':
                availabilityZones[i1],
      if (dBClusterParameterGroupName != null)
        'DBClusterParameterGroupName': dBClusterParameterGroupName,
      if (dBSubnetGroupName != null) 'DBSubnetGroupName': dBSubnetGroupName,
      if (deletionProtection != null)
        'DeletionProtection': deletionProtection.toString(),
      if (enableCloudwatchLogsExports != null)
        if (enableCloudwatchLogsExports.isEmpty)
          'EnableCloudwatchLogsExports': ''
        else
          for (var i1 = 0; i1 < enableCloudwatchLogsExports.length; i1++)
            'EnableCloudwatchLogsExports.member.${i1 + 1}':
                enableCloudwatchLogsExports[i1],
      if (engineVersion != null) 'EngineVersion': engineVersion,
      if (kmsKeyId != null) 'KmsKeyId': kmsKeyId,
      if (networkType != null) 'NetworkType': networkType,
      if (port != null) 'Port': port.toString(),
      if (serverlessV2ScalingConfiguration != null)
        for (var e1 in serverlessV2ScalingConfiguration.toQueryMap().entries)
          'ServerlessV2ScalingConfiguration.${e1.key}': e1.value,
      if (storageType != null) 'StorageType': storageType,
      if (tags != null)
        if (tags.isEmpty)
          'Tags': ''
        else
          for (var i1 = 0; i1 < tags.length; i1++)
            for (var e3 in tags[i1].toQueryMap().entries)
              'Tags.Tag.${i1 + 1}.${e3.key}': e3.value,
      if (vpcSecurityGroupIds != null)
        if (vpcSecurityGroupIds.isEmpty)
          'VpcSecurityGroupIds': ''
        else
          for (var i1 = 0; i1 < vpcSecurityGroupIds.length; i1++)
            'VpcSecurityGroupIds.VpcSecurityGroupId.${i1 + 1}':
                vpcSecurityGroupIds[i1],
    };
    final $result = await _protocol.send(
      $request,
      action: 'RestoreDBClusterFromSnapshot',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'RestoreDBClusterFromSnapshotResult',
    );
    return RestoreDBClusterFromSnapshotResult.fromXml($result);
  }

  /// Restores a cluster to an arbitrary point in time. Users can restore to any
  /// point in time before <code>LatestRestorableTime</code> for up to
  /// <code>BackupRetentionPeriod</code> days. The target cluster is created
  /// from the source cluster with the same configuration as the original
  /// cluster, except that the new cluster is created with the default security
  /// group.
  ///
  /// May throw [DBClusterAlreadyExistsFault].
  /// May throw [DBClusterNotFoundFault].
  /// May throw [DBClusterQuotaExceededFault].
  /// May throw [DBClusterSnapshotNotFoundFault].
  /// May throw [DBSubnetGroupNotFoundFault].
  /// May throw [InsufficientDBClusterCapacityFault].
  /// May throw [InsufficientStorageClusterCapacityFault].
  /// May throw [InvalidDBClusterSnapshotStateFault].
  /// May throw [InvalidDBClusterStateFault].
  /// May throw [InvalidDBSnapshotStateFault].
  /// May throw [InvalidRestoreFault].
  /// May throw [InvalidSubnet].
  /// May throw [InvalidVPCNetworkStateFault].
  /// May throw [KMSKeyNotAccessibleFault].
  /// May throw [NetworkTypeNotSupported].
  /// May throw [StorageQuotaExceededFault].
  ///
  /// Parameter [dBClusterIdentifier] :
  /// The name of the new cluster to be created.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must contain from 1 to 63 letters, numbers, or hyphens.
  /// </li>
  /// <li>
  /// The first character must be a letter.
  /// </li>
  /// <li>
  /// Cannot end with a hyphen or contain two consecutive hyphens.
  /// </li>
  /// </ul>
  ///
  /// Parameter [sourceDBClusterIdentifier] :
  /// The identifier of the source cluster from which to restore.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must match the identifier of an existing <code>DBCluster</code>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [dBSubnetGroupName] :
  /// The subnet group name to use for the new cluster.
  ///
  /// Constraints: If provided, must match the name of an existing
  /// <code>DBSubnetGroup</code>.
  ///
  /// Example: <code>mySubnetgroup</code>
  ///
  /// Parameter [deletionProtection] :
  /// Specifies whether this cluster can be deleted. If
  /// <code>DeletionProtection</code> is enabled, the cluster cannot be deleted
  /// unless it is modified and <code>DeletionProtection</code> is disabled.
  /// <code>DeletionProtection</code> protects clusters from being accidentally
  /// deleted.
  ///
  /// Parameter [enableCloudwatchLogsExports] :
  /// A list of log types that must be enabled for exporting to Amazon
  /// CloudWatch Logs.
  ///
  /// Parameter [kmsKeyId] :
  /// The KMS key identifier to use when restoring an encrypted cluster from an
  /// encrypted cluster.
  ///
  /// The KMS key identifier is the Amazon Resource Name (ARN) for the KMS
  /// encryption key. If you are restoring a cluster with the same Amazon Web
  /// Services account that owns the KMS encryption key used to encrypt the new
  /// cluster, then you can use the KMS key alias instead of the ARN for the KMS
  /// encryption key.
  ///
  /// You can restore to a new cluster and encrypt the new cluster with an KMS
  /// key that is different from the KMS key used to encrypt the source cluster.
  /// The new DB cluster is encrypted with the KMS key identified by the
  /// <code>KmsKeyId</code> parameter.
  ///
  /// If you do not specify a value for the <code>KmsKeyId</code> parameter,
  /// then the following occurs:
  ///
  /// <ul>
  /// <li>
  /// If the cluster is encrypted, then the restored cluster is encrypted using
  /// the KMS key that was used to encrypt the source cluster.
  /// </li>
  /// <li>
  /// If the cluster is not encrypted, then the restored cluster is not
  /// encrypted.
  /// </li>
  /// </ul>
  /// If <code>DBClusterIdentifier</code> refers to a cluster that is not
  /// encrypted, then the restore request is rejected.
  ///
  /// Parameter [networkType] :
  /// The network type of the cluster.
  ///
  /// The network type is determined by the <code>DBSubnetGroup</code> specified
  /// for the cluster. A <code>DBSubnetGroup</code> can support only the IPv4
  /// protocol or the IPv4 and the IPv6 protocols (<code>DUAL</code>).
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/vpc-clusters.html">DocumentDB
  /// clusters in a VPC</a> in the Amazon DocumentDB Developer Guide.
  ///
  /// Valid Values: <code>IPV4</code> | <code>DUAL</code>
  ///
  /// Parameter [port] :
  /// The port number on which the new cluster accepts connections.
  ///
  /// Constraints: Must be a value from <code>1150</code> to <code>65535</code>.
  ///
  /// Default: The default port for the engine.
  ///
  /// Parameter [restoreToTime] :
  /// The date and time to restore the cluster to.
  ///
  /// Valid values: A time in Universal Coordinated Time (UTC) format.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must be before the latest restorable time for the instance.
  /// </li>
  /// <li>
  /// Must be specified if the <code>UseLatestRestorableTime</code> parameter is
  /// not provided.
  /// </li>
  /// <li>
  /// Cannot be specified if the <code>UseLatestRestorableTime</code> parameter
  /// is <code>true</code>.
  /// </li>
  /// <li>
  /// Cannot be specified if the <code>RestoreType</code> parameter is
  /// <code>copy-on-write</code>.
  /// </li>
  /// </ul>
  /// Example: <code>2015-03-07T23:45:00Z</code>
  ///
  /// Parameter [restoreType] :
  /// The type of restore to be performed. You can specify one of the following
  /// values:
  ///
  /// <ul>
  /// <li>
  /// <code>full-copy</code> - The new DB cluster is restored as a full copy of
  /// the source DB cluster.
  /// </li>
  /// <li>
  /// <code>copy-on-write</code> - The new DB cluster is restored as a clone of
  /// the source DB cluster.
  /// </li>
  /// </ul>
  /// Constraints: You can't specify <code>copy-on-write</code> if the engine
  /// version of the source DB cluster is earlier than 1.11.
  ///
  /// If you don't specify a <code>RestoreType</code> value, then the new DB
  /// cluster is restored as a full copy of the source DB cluster.
  ///
  /// Parameter [serverlessV2ScalingConfiguration] :
  /// Contains the scaling configuration of an Amazon DocumentDB Serverless
  /// cluster.
  ///
  /// Parameter [storageType] :
  /// The storage type to associate with the DB cluster.
  ///
  /// For information on storage types for Amazon DocumentDB clusters, see
  /// Cluster storage configurations in the <i>Amazon DocumentDB Developer
  /// Guide</i>.
  ///
  /// Valid values for storage type - <code>standard | iopt1</code>
  ///
  /// Default value is <code>standard </code>
  ///
  /// Parameter [tags] :
  /// The tags to be assigned to the restored cluster.
  ///
  /// Parameter [useLatestRestorableTime] :
  /// A value that is set to <code>true</code> to restore the cluster to the
  /// latest restorable backup time, and <code>false</code> otherwise.
  ///
  /// Default: <code>false</code>
  ///
  /// Constraints: Cannot be specified if the <code>RestoreToTime</code>
  /// parameter is provided.
  ///
  /// Parameter [vpcSecurityGroupIds] :
  /// A list of VPC security groups that the new cluster belongs to.
  Future<RestoreDBClusterToPointInTimeResult> restoreDBClusterToPointInTime({
    required String dBClusterIdentifier,
    required String sourceDBClusterIdentifier,
    String? dBSubnetGroupName,
    bool? deletionProtection,
    List<String>? enableCloudwatchLogsExports,
    String? kmsKeyId,
    String? networkType,
    int? port,
    DateTime? restoreToTime,
    String? restoreType,
    ServerlessV2ScalingConfiguration? serverlessV2ScalingConfiguration,
    String? storageType,
    List<Tag>? tags,
    bool? useLatestRestorableTime,
    List<String>? vpcSecurityGroupIds,
  }) async {
    final $request = <String, String>{
      'DBClusterIdentifier': dBClusterIdentifier,
      'SourceDBClusterIdentifier': sourceDBClusterIdentifier,
      if (dBSubnetGroupName != null) 'DBSubnetGroupName': dBSubnetGroupName,
      if (deletionProtection != null)
        'DeletionProtection': deletionProtection.toString(),
      if (enableCloudwatchLogsExports != null)
        if (enableCloudwatchLogsExports.isEmpty)
          'EnableCloudwatchLogsExports': ''
        else
          for (var i1 = 0; i1 < enableCloudwatchLogsExports.length; i1++)
            'EnableCloudwatchLogsExports.member.${i1 + 1}':
                enableCloudwatchLogsExports[i1],
      if (kmsKeyId != null) 'KmsKeyId': kmsKeyId,
      if (networkType != null) 'NetworkType': networkType,
      if (port != null) 'Port': port.toString(),
      if (restoreToTime != null)
        'RestoreToTime': _s.iso8601ToJson(restoreToTime),
      if (restoreType != null) 'RestoreType': restoreType,
      if (serverlessV2ScalingConfiguration != null)
        for (var e1 in serverlessV2ScalingConfiguration.toQueryMap().entries)
          'ServerlessV2ScalingConfiguration.${e1.key}': e1.value,
      if (storageType != null) 'StorageType': storageType,
      if (tags != null)
        if (tags.isEmpty)
          'Tags': ''
        else
          for (var i1 = 0; i1 < tags.length; i1++)
            for (var e3 in tags[i1].toQueryMap().entries)
              'Tags.Tag.${i1 + 1}.${e3.key}': e3.value,
      if (useLatestRestorableTime != null)
        'UseLatestRestorableTime': useLatestRestorableTime.toString(),
      if (vpcSecurityGroupIds != null)
        if (vpcSecurityGroupIds.isEmpty)
          'VpcSecurityGroupIds': ''
        else
          for (var i1 = 0; i1 < vpcSecurityGroupIds.length; i1++)
            'VpcSecurityGroupIds.VpcSecurityGroupId.${i1 + 1}':
                vpcSecurityGroupIds[i1],
    };
    final $result = await _protocol.send(
      $request,
      action: 'RestoreDBClusterToPointInTime',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'RestoreDBClusterToPointInTimeResult',
    );
    return RestoreDBClusterToPointInTimeResult.fromXml($result);
  }

  /// Restarts the stopped cluster that is specified by
  /// <code>DBClusterIdentifier</code>. For more information, see <a
  /// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/db-cluster-stop-start.html">Stopping
  /// and Starting an Amazon DocumentDB Cluster</a>.
  ///
  /// May throw [DBClusterNotFoundFault].
  /// May throw [InvalidDBClusterStateFault].
  /// May throw [InvalidDBInstanceStateFault].
  ///
  /// Parameter [dBClusterIdentifier] :
  /// The identifier of the cluster to restart. Example:
  /// <code>docdb-2019-05-28-15-24-52</code>
  Future<StartDBClusterResult> startDBCluster({
    required String dBClusterIdentifier,
  }) async {
    final $request = <String, String>{
      'DBClusterIdentifier': dBClusterIdentifier,
    };
    final $result = await _protocol.send(
      $request,
      action: 'StartDBCluster',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'StartDBClusterResult',
    );
    return StartDBClusterResult.fromXml($result);
  }

  /// Stops the running cluster that is specified by
  /// <code>DBClusterIdentifier</code>. The cluster must be in the
  /// <i>available</i> state. For more information, see <a
  /// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/db-cluster-stop-start.html">Stopping
  /// and Starting an Amazon DocumentDB Cluster</a>.
  ///
  /// May throw [DBClusterNotFoundFault].
  /// May throw [InvalidDBClusterStateFault].
  /// May throw [InvalidDBInstanceStateFault].
  ///
  /// Parameter [dBClusterIdentifier] :
  /// The identifier of the cluster to stop. Example:
  /// <code>docdb-2019-05-28-15-24-52</code>
  Future<StopDBClusterResult> stopDBCluster({
    required String dBClusterIdentifier,
  }) async {
    final $request = <String, String>{
      'DBClusterIdentifier': dBClusterIdentifier,
    };
    final $result = await _protocol.send(
      $request,
      action: 'StopDBCluster',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'StopDBClusterResult',
    );
    return StopDBClusterResult.fromXml($result);
  }

  /// Switches over the specified secondary Amazon DocumentDB cluster to be the
  /// new primary Amazon DocumentDB cluster in the global database cluster.
  ///
  /// May throw [DBClusterNotFoundFault].
  /// May throw [GlobalClusterNotFoundFault].
  /// May throw [InvalidDBClusterStateFault].
  /// May throw [InvalidGlobalClusterStateFault].
  ///
  /// Parameter [globalClusterIdentifier] :
  /// The identifier of the Amazon DocumentDB global database cluster to switch
  /// over. The identifier is the unique key assigned by the user when the
  /// cluster is created. In other words, it's the name of the global cluster.
  /// This parameter isn’t case-sensitive.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must match the identifier of an existing global cluster (Amazon DocumentDB
  /// global database).
  /// </li>
  /// <li>
  /// Minimum length of 1. Maximum length of 255.
  /// </li>
  /// </ul>
  /// Pattern: <code>\[A-Za-z\]\[0-9A-Za-z-:._\]*</code>
  ///
  /// Parameter [targetDbClusterIdentifier] :
  /// The identifier of the secondary Amazon DocumentDB cluster to promote to
  /// the new primary for the global database cluster. Use the Amazon Resource
  /// Name (ARN) for the identifier so that Amazon DocumentDB can locate the
  /// cluster in its Amazon Web Services region.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must match the identifier of an existing secondary cluster.
  /// </li>
  /// <li>
  /// Minimum length of 1. Maximum length of 255.
  /// </li>
  /// </ul>
  /// Pattern: <code>\[A-Za-z\]\[0-9A-Za-z-:._\]*</code>
  Future<SwitchoverGlobalClusterResult> switchoverGlobalCluster({
    required String globalClusterIdentifier,
    required String targetDbClusterIdentifier,
  }) async {
    final $request = <String, String>{
      'GlobalClusterIdentifier': globalClusterIdentifier,
      'TargetDbClusterIdentifier': targetDbClusterIdentifier,
    };
    final $result = await _protocol.send(
      $request,
      action: 'SwitchoverGlobalCluster',
      version: '2014-10-31',
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      resultWrapper: 'SwitchoverGlobalClusterResult',
    );
    return SwitchoverGlobalClusterResult.fromXml($result);
  }
}

/// @nodoc
class AddSourceIdentifierToSubscriptionResult {
  final EventSubscription? eventSubscription;

  AddSourceIdentifierToSubscriptionResult({
    this.eventSubscription,
  });
  factory AddSourceIdentifierToSubscriptionResult.fromXml(_s.XmlElement elem) {
    return AddSourceIdentifierToSubscriptionResult(
      eventSubscription: _s
          .extractXmlChild(elem, 'EventSubscription')
          ?.let(EventSubscription.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final eventSubscription = this.eventSubscription;
    return {
      if (eventSubscription != null) 'EventSubscription': eventSubscription,
    };
  }
}

/// @nodoc
class ApplyPendingMaintenanceActionResult {
  final ResourcePendingMaintenanceActions? resourcePendingMaintenanceActions;

  ApplyPendingMaintenanceActionResult({
    this.resourcePendingMaintenanceActions,
  });
  factory ApplyPendingMaintenanceActionResult.fromXml(_s.XmlElement elem) {
    return ApplyPendingMaintenanceActionResult(
      resourcePendingMaintenanceActions: _s
          .extractXmlChild(elem, 'ResourcePendingMaintenanceActions')
          ?.let(ResourcePendingMaintenanceActions.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final resourcePendingMaintenanceActions =
        this.resourcePendingMaintenanceActions;
    return {
      if (resourcePendingMaintenanceActions != null)
        'ResourcePendingMaintenanceActions': resourcePendingMaintenanceActions,
    };
  }
}

/// @nodoc
class CopyDBClusterParameterGroupResult {
  final DBClusterParameterGroup? dBClusterParameterGroup;

  CopyDBClusterParameterGroupResult({
    this.dBClusterParameterGroup,
  });
  factory CopyDBClusterParameterGroupResult.fromXml(_s.XmlElement elem) {
    return CopyDBClusterParameterGroupResult(
      dBClusterParameterGroup: _s
          .extractXmlChild(elem, 'DBClusterParameterGroup')
          ?.let(DBClusterParameterGroup.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final dBClusterParameterGroup = this.dBClusterParameterGroup;
    return {
      if (dBClusterParameterGroup != null)
        'DBClusterParameterGroup': dBClusterParameterGroup,
    };
  }
}

/// @nodoc
class CopyDBClusterSnapshotResult {
  final DBClusterSnapshot? dBClusterSnapshot;

  CopyDBClusterSnapshotResult({
    this.dBClusterSnapshot,
  });
  factory CopyDBClusterSnapshotResult.fromXml(_s.XmlElement elem) {
    return CopyDBClusterSnapshotResult(
      dBClusterSnapshot: _s
          .extractXmlChild(elem, 'DBClusterSnapshot')
          ?.let(DBClusterSnapshot.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final dBClusterSnapshot = this.dBClusterSnapshot;
    return {
      if (dBClusterSnapshot != null) 'DBClusterSnapshot': dBClusterSnapshot,
    };
  }
}

/// @nodoc
class CreateDBClusterResult {
  final DBCluster? dBCluster;

  CreateDBClusterResult({
    this.dBCluster,
  });
  factory CreateDBClusterResult.fromXml(_s.XmlElement elem) {
    return CreateDBClusterResult(
      dBCluster: _s.extractXmlChild(elem, 'DBCluster')?.let(DBCluster.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final dBCluster = this.dBCluster;
    return {
      if (dBCluster != null) 'DBCluster': dBCluster,
    };
  }
}

/// @nodoc
class CreateDBClusterParameterGroupResult {
  final DBClusterParameterGroup? dBClusterParameterGroup;

  CreateDBClusterParameterGroupResult({
    this.dBClusterParameterGroup,
  });
  factory CreateDBClusterParameterGroupResult.fromXml(_s.XmlElement elem) {
    return CreateDBClusterParameterGroupResult(
      dBClusterParameterGroup: _s
          .extractXmlChild(elem, 'DBClusterParameterGroup')
          ?.let(DBClusterParameterGroup.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final dBClusterParameterGroup = this.dBClusterParameterGroup;
    return {
      if (dBClusterParameterGroup != null)
        'DBClusterParameterGroup': dBClusterParameterGroup,
    };
  }
}

/// @nodoc
class CreateDBClusterSnapshotResult {
  final DBClusterSnapshot? dBClusterSnapshot;

  CreateDBClusterSnapshotResult({
    this.dBClusterSnapshot,
  });
  factory CreateDBClusterSnapshotResult.fromXml(_s.XmlElement elem) {
    return CreateDBClusterSnapshotResult(
      dBClusterSnapshot: _s
          .extractXmlChild(elem, 'DBClusterSnapshot')
          ?.let(DBClusterSnapshot.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final dBClusterSnapshot = this.dBClusterSnapshot;
    return {
      if (dBClusterSnapshot != null) 'DBClusterSnapshot': dBClusterSnapshot,
    };
  }
}

/// @nodoc
class CreateDBInstanceResult {
  final DBInstance? dBInstance;

  CreateDBInstanceResult({
    this.dBInstance,
  });
  factory CreateDBInstanceResult.fromXml(_s.XmlElement elem) {
    return CreateDBInstanceResult(
      dBInstance:
          _s.extractXmlChild(elem, 'DBInstance')?.let(DBInstance.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final dBInstance = this.dBInstance;
    return {
      if (dBInstance != null) 'DBInstance': dBInstance,
    };
  }
}

/// @nodoc
class CreateDBSubnetGroupResult {
  final DBSubnetGroup? dBSubnetGroup;

  CreateDBSubnetGroupResult({
    this.dBSubnetGroup,
  });
  factory CreateDBSubnetGroupResult.fromXml(_s.XmlElement elem) {
    return CreateDBSubnetGroupResult(
      dBSubnetGroup:
          _s.extractXmlChild(elem, 'DBSubnetGroup')?.let(DBSubnetGroup.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final dBSubnetGroup = this.dBSubnetGroup;
    return {
      if (dBSubnetGroup != null) 'DBSubnetGroup': dBSubnetGroup,
    };
  }
}

/// @nodoc
class CreateEventSubscriptionResult {
  final EventSubscription? eventSubscription;

  CreateEventSubscriptionResult({
    this.eventSubscription,
  });
  factory CreateEventSubscriptionResult.fromXml(_s.XmlElement elem) {
    return CreateEventSubscriptionResult(
      eventSubscription: _s
          .extractXmlChild(elem, 'EventSubscription')
          ?.let(EventSubscription.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final eventSubscription = this.eventSubscription;
    return {
      if (eventSubscription != null) 'EventSubscription': eventSubscription,
    };
  }
}

/// @nodoc
class CreateGlobalClusterResult {
  final GlobalCluster? globalCluster;

  CreateGlobalClusterResult({
    this.globalCluster,
  });
  factory CreateGlobalClusterResult.fromXml(_s.XmlElement elem) {
    return CreateGlobalClusterResult(
      globalCluster:
          _s.extractXmlChild(elem, 'GlobalCluster')?.let(GlobalCluster.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final globalCluster = this.globalCluster;
    return {
      if (globalCluster != null) 'GlobalCluster': globalCluster,
    };
  }
}

/// @nodoc
class DeleteDBClusterResult {
  final DBCluster? dBCluster;

  DeleteDBClusterResult({
    this.dBCluster,
  });
  factory DeleteDBClusterResult.fromXml(_s.XmlElement elem) {
    return DeleteDBClusterResult(
      dBCluster: _s.extractXmlChild(elem, 'DBCluster')?.let(DBCluster.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final dBCluster = this.dBCluster;
    return {
      if (dBCluster != null) 'DBCluster': dBCluster,
    };
  }
}

/// @nodoc
class DeleteDBClusterSnapshotResult {
  final DBClusterSnapshot? dBClusterSnapshot;

  DeleteDBClusterSnapshotResult({
    this.dBClusterSnapshot,
  });
  factory DeleteDBClusterSnapshotResult.fromXml(_s.XmlElement elem) {
    return DeleteDBClusterSnapshotResult(
      dBClusterSnapshot: _s
          .extractXmlChild(elem, 'DBClusterSnapshot')
          ?.let(DBClusterSnapshot.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final dBClusterSnapshot = this.dBClusterSnapshot;
    return {
      if (dBClusterSnapshot != null) 'DBClusterSnapshot': dBClusterSnapshot,
    };
  }
}

/// @nodoc
class DeleteDBInstanceResult {
  final DBInstance? dBInstance;

  DeleteDBInstanceResult({
    this.dBInstance,
  });
  factory DeleteDBInstanceResult.fromXml(_s.XmlElement elem) {
    return DeleteDBInstanceResult(
      dBInstance:
          _s.extractXmlChild(elem, 'DBInstance')?.let(DBInstance.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final dBInstance = this.dBInstance;
    return {
      if (dBInstance != null) 'DBInstance': dBInstance,
    };
  }
}

/// @nodoc
class DeleteEventSubscriptionResult {
  final EventSubscription? eventSubscription;

  DeleteEventSubscriptionResult({
    this.eventSubscription,
  });
  factory DeleteEventSubscriptionResult.fromXml(_s.XmlElement elem) {
    return DeleteEventSubscriptionResult(
      eventSubscription: _s
          .extractXmlChild(elem, 'EventSubscription')
          ?.let(EventSubscription.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final eventSubscription = this.eventSubscription;
    return {
      if (eventSubscription != null) 'EventSubscription': eventSubscription,
    };
  }
}

/// @nodoc
class DeleteGlobalClusterResult {
  final GlobalCluster? globalCluster;

  DeleteGlobalClusterResult({
    this.globalCluster,
  });
  factory DeleteGlobalClusterResult.fromXml(_s.XmlElement elem) {
    return DeleteGlobalClusterResult(
      globalCluster:
          _s.extractXmlChild(elem, 'GlobalCluster')?.let(GlobalCluster.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final globalCluster = this.globalCluster;
    return {
      if (globalCluster != null) 'GlobalCluster': globalCluster,
    };
  }
}

/// @nodoc
class CertificateMessage {
  /// A list of certificates for this Amazon Web Services account.
  final List<Certificate>? certificates;

  /// An optional pagination token provided if the number of records retrieved is
  /// greater than <code>MaxRecords</code>. If this parameter is specified, the
  /// marker specifies the next record in the list. Including the value of
  /// <code>Marker</code> in the next call to <code>DescribeCertificates</code>
  /// results in the next page of certificates.
  final String? marker;

  CertificateMessage({
    this.certificates,
    this.marker,
  });
  factory CertificateMessage.fromXml(_s.XmlElement elem) {
    return CertificateMessage(
      certificates: _s.extractXmlChild(elem, 'Certificates')?.let((elem) =>
          elem.findElements('Certificate').map(Certificate.fromXml).toList()),
      marker: _s.extractXmlStringValue(elem, 'Marker'),
    );
  }

  Map<String, dynamic> toJson() {
    final certificates = this.certificates;
    final marker = this.marker;
    return {
      if (certificates != null) 'Certificates': certificates,
      if (marker != null) 'Marker': marker,
    };
  }
}

/// Represents the output of <a>DBClusterParameterGroups</a>.
///
/// @nodoc
class DBClusterParameterGroupsMessage {
  /// A list of cluster parameter groups.
  final List<DBClusterParameterGroup>? dBClusterParameterGroups;

  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  final String? marker;

  DBClusterParameterGroupsMessage({
    this.dBClusterParameterGroups,
    this.marker,
  });
  factory DBClusterParameterGroupsMessage.fromXml(_s.XmlElement elem) {
    return DBClusterParameterGroupsMessage(
      dBClusterParameterGroups: _s
          .extractXmlChild(elem, 'DBClusterParameterGroups')
          ?.let((elem) => elem
              .findElements('DBClusterParameterGroup')
              .map(DBClusterParameterGroup.fromXml)
              .toList()),
      marker: _s.extractXmlStringValue(elem, 'Marker'),
    );
  }

  Map<String, dynamic> toJson() {
    final dBClusterParameterGroups = this.dBClusterParameterGroups;
    final marker = this.marker;
    return {
      if (dBClusterParameterGroups != null)
        'DBClusterParameterGroups': dBClusterParameterGroups,
      if (marker != null) 'Marker': marker,
    };
  }
}

/// Represents the output of <a>DBClusterParameterGroup</a>.
///
/// @nodoc
class DBClusterParameterGroupDetails {
  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  final String? marker;

  /// Provides a list of parameters for the cluster parameter group.
  final List<Parameter>? parameters;

  DBClusterParameterGroupDetails({
    this.marker,
    this.parameters,
  });
  factory DBClusterParameterGroupDetails.fromXml(_s.XmlElement elem) {
    return DBClusterParameterGroupDetails(
      marker: _s.extractXmlStringValue(elem, 'Marker'),
      parameters: _s.extractXmlChild(elem, 'Parameters')?.let((elem) =>
          elem.findElements('Parameter').map(Parameter.fromXml).toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final marker = this.marker;
    final parameters = this.parameters;
    return {
      if (marker != null) 'Marker': marker,
      if (parameters != null) 'Parameters': parameters,
    };
  }
}

/// Represents the output of <a>DescribeDBClusters</a>.
///
/// @nodoc
class DBClusterMessage {
  /// A list of clusters.
  final List<DBCluster>? dBClusters;

  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  final String? marker;

  DBClusterMessage({
    this.dBClusters,
    this.marker,
  });
  factory DBClusterMessage.fromXml(_s.XmlElement elem) {
    return DBClusterMessage(
      dBClusters: _s.extractXmlChild(elem, 'DBClusters')?.let((elem) =>
          elem.findElements('DBCluster').map(DBCluster.fromXml).toList()),
      marker: _s.extractXmlStringValue(elem, 'Marker'),
    );
  }

  Map<String, dynamic> toJson() {
    final dBClusters = this.dBClusters;
    final marker = this.marker;
    return {
      if (dBClusters != null) 'DBClusters': dBClusters,
      if (marker != null) 'Marker': marker,
    };
  }
}

/// @nodoc
class DescribeDBClusterSnapshotAttributesResult {
  final DBClusterSnapshotAttributesResult? dBClusterSnapshotAttributesResult;

  DescribeDBClusterSnapshotAttributesResult({
    this.dBClusterSnapshotAttributesResult,
  });
  factory DescribeDBClusterSnapshotAttributesResult.fromXml(
      _s.XmlElement elem) {
    return DescribeDBClusterSnapshotAttributesResult(
      dBClusterSnapshotAttributesResult: _s
          .extractXmlChild(elem, 'DBClusterSnapshotAttributesResult')
          ?.let(DBClusterSnapshotAttributesResult.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final dBClusterSnapshotAttributesResult =
        this.dBClusterSnapshotAttributesResult;
    return {
      if (dBClusterSnapshotAttributesResult != null)
        'DBClusterSnapshotAttributesResult': dBClusterSnapshotAttributesResult,
    };
  }
}

/// Represents the output of <a>DescribeDBClusterSnapshots</a>.
///
/// @nodoc
class DBClusterSnapshotMessage {
  /// Provides a list of cluster snapshots.
  final List<DBClusterSnapshot>? dBClusterSnapshots;

  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  final String? marker;

  DBClusterSnapshotMessage({
    this.dBClusterSnapshots,
    this.marker,
  });
  factory DBClusterSnapshotMessage.fromXml(_s.XmlElement elem) {
    return DBClusterSnapshotMessage(
      dBClusterSnapshots: _s.extractXmlChild(elem, 'DBClusterSnapshots')?.let(
          (elem) => elem
              .findElements('DBClusterSnapshot')
              .map(DBClusterSnapshot.fromXml)
              .toList()),
      marker: _s.extractXmlStringValue(elem, 'Marker'),
    );
  }

  Map<String, dynamic> toJson() {
    final dBClusterSnapshots = this.dBClusterSnapshots;
    final marker = this.marker;
    return {
      if (dBClusterSnapshots != null) 'DBClusterSnapshots': dBClusterSnapshots,
      if (marker != null) 'Marker': marker,
    };
  }
}

/// Represents the output of <a>DescribeDBEngineVersions</a>.
///
/// @nodoc
class DBEngineVersionMessage {
  /// Detailed information about one or more engine versions.
  final List<DBEngineVersion>? dBEngineVersions;

  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  final String? marker;

  DBEngineVersionMessage({
    this.dBEngineVersions,
    this.marker,
  });
  factory DBEngineVersionMessage.fromXml(_s.XmlElement elem) {
    return DBEngineVersionMessage(
      dBEngineVersions: _s.extractXmlChild(elem, 'DBEngineVersions')?.let(
          (elem) => elem
              .findElements('DBEngineVersion')
              .map(DBEngineVersion.fromXml)
              .toList()),
      marker: _s.extractXmlStringValue(elem, 'Marker'),
    );
  }

  Map<String, dynamic> toJson() {
    final dBEngineVersions = this.dBEngineVersions;
    final marker = this.marker;
    return {
      if (dBEngineVersions != null) 'DBEngineVersions': dBEngineVersions,
      if (marker != null) 'Marker': marker,
    };
  }
}

/// Represents the output of <a>DescribeDBInstances</a>.
///
/// @nodoc
class DBInstanceMessage {
  /// Detailed information about one or more instances.
  final List<DBInstance>? dBInstances;

  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  final String? marker;

  DBInstanceMessage({
    this.dBInstances,
    this.marker,
  });
  factory DBInstanceMessage.fromXml(_s.XmlElement elem) {
    return DBInstanceMessage(
      dBInstances: _s.extractXmlChild(elem, 'DBInstances')?.let((elem) =>
          elem.findElements('DBInstance').map(DBInstance.fromXml).toList()),
      marker: _s.extractXmlStringValue(elem, 'Marker'),
    );
  }

  Map<String, dynamic> toJson() {
    final dBInstances = this.dBInstances;
    final marker = this.marker;
    return {
      if (dBInstances != null) 'DBInstances': dBInstances,
      if (marker != null) 'Marker': marker,
    };
  }
}

/// Represents the output of <a>DescribeDBSubnetGroups</a>.
///
/// @nodoc
class DBSubnetGroupMessage {
  /// Detailed information about one or more subnet groups.
  final List<DBSubnetGroup>? dBSubnetGroups;

  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  final String? marker;

  DBSubnetGroupMessage({
    this.dBSubnetGroups,
    this.marker,
  });
  factory DBSubnetGroupMessage.fromXml(_s.XmlElement elem) {
    return DBSubnetGroupMessage(
      dBSubnetGroups: _s.extractXmlChild(elem, 'DBSubnetGroups')?.let((elem) =>
          elem
              .findElements('DBSubnetGroup')
              .map(DBSubnetGroup.fromXml)
              .toList()),
      marker: _s.extractXmlStringValue(elem, 'Marker'),
    );
  }

  Map<String, dynamic> toJson() {
    final dBSubnetGroups = this.dBSubnetGroups;
    final marker = this.marker;
    return {
      if (dBSubnetGroups != null) 'DBSubnetGroups': dBSubnetGroups,
      if (marker != null) 'Marker': marker,
    };
  }
}

/// @nodoc
class DescribeEngineDefaultClusterParametersResult {
  final EngineDefaults? engineDefaults;

  DescribeEngineDefaultClusterParametersResult({
    this.engineDefaults,
  });
  factory DescribeEngineDefaultClusterParametersResult.fromXml(
      _s.XmlElement elem) {
    return DescribeEngineDefaultClusterParametersResult(
      engineDefaults: _s
          .extractXmlChild(elem, 'EngineDefaults')
          ?.let(EngineDefaults.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final engineDefaults = this.engineDefaults;
    return {
      if (engineDefaults != null) 'EngineDefaults': engineDefaults,
    };
  }
}

/// Represents the output of <a>DescribeEventCategories</a>.
///
/// @nodoc
class EventCategoriesMessage {
  /// A list of event category maps.
  final List<EventCategoriesMap>? eventCategoriesMapList;

  EventCategoriesMessage({
    this.eventCategoriesMapList,
  });
  factory EventCategoriesMessage.fromXml(_s.XmlElement elem) {
    return EventCategoriesMessage(
      eventCategoriesMapList: _s
          .extractXmlChild(elem, 'EventCategoriesMapList')
          ?.let((elem) => elem
              .findElements('EventCategoriesMap')
              .map(EventCategoriesMap.fromXml)
              .toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final eventCategoriesMapList = this.eventCategoriesMapList;
    return {
      if (eventCategoriesMapList != null)
        'EventCategoriesMapList': eventCategoriesMapList,
    };
  }
}

/// Represents the output of <a>DescribeEvents</a>.
///
/// @nodoc
class EventsMessage {
  /// Detailed information about one or more events.
  final List<Event>? events;

  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  final String? marker;

  EventsMessage({
    this.events,
    this.marker,
  });
  factory EventsMessage.fromXml(_s.XmlElement elem) {
    return EventsMessage(
      events: _s.extractXmlChild(elem, 'Events')?.let(
          (elem) => elem.findElements('Event').map(Event.fromXml).toList()),
      marker: _s.extractXmlStringValue(elem, 'Marker'),
    );
  }

  Map<String, dynamic> toJson() {
    final events = this.events;
    final marker = this.marker;
    return {
      if (events != null) 'Events': events,
      if (marker != null) 'Marker': marker,
    };
  }
}

/// Represents the output of <a>DescribeEventSubscriptions</a>.
///
/// @nodoc
class EventSubscriptionsMessage {
  /// A list of event subscriptions.
  final List<EventSubscription>? eventSubscriptionsList;

  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  final String? marker;

  EventSubscriptionsMessage({
    this.eventSubscriptionsList,
    this.marker,
  });
  factory EventSubscriptionsMessage.fromXml(_s.XmlElement elem) {
    return EventSubscriptionsMessage(
      eventSubscriptionsList: _s
          .extractXmlChild(elem, 'EventSubscriptionsList')
          ?.let((elem) => elem
              .findElements('EventSubscription')
              .map(EventSubscription.fromXml)
              .toList()),
      marker: _s.extractXmlStringValue(elem, 'Marker'),
    );
  }

  Map<String, dynamic> toJson() {
    final eventSubscriptionsList = this.eventSubscriptionsList;
    final marker = this.marker;
    return {
      if (eventSubscriptionsList != null)
        'EventSubscriptionsList': eventSubscriptionsList,
      if (marker != null) 'Marker': marker,
    };
  }
}

/// @nodoc
class GlobalClustersMessage {
  ///
  final List<GlobalCluster>? globalClusters;

  ///
  final String? marker;

  GlobalClustersMessage({
    this.globalClusters,
    this.marker,
  });
  factory GlobalClustersMessage.fromXml(_s.XmlElement elem) {
    return GlobalClustersMessage(
      globalClusters: _s.extractXmlChild(elem, 'GlobalClusters')?.let((elem) =>
          elem
              .findElements('GlobalClusterMember')
              .map(GlobalCluster.fromXml)
              .toList()),
      marker: _s.extractXmlStringValue(elem, 'Marker'),
    );
  }

  Map<String, dynamic> toJson() {
    final globalClusters = this.globalClusters;
    final marker = this.marker;
    return {
      if (globalClusters != null) 'GlobalClusters': globalClusters,
      if (marker != null) 'Marker': marker,
    };
  }
}

/// Represents the output of <a>DescribeOrderableDBInstanceOptions</a>.
///
/// @nodoc
class OrderableDBInstanceOptionsMessage {
  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  final String? marker;

  /// The options that are available for a particular orderable instance.
  final List<OrderableDBInstanceOption>? orderableDBInstanceOptions;

  OrderableDBInstanceOptionsMessage({
    this.marker,
    this.orderableDBInstanceOptions,
  });
  factory OrderableDBInstanceOptionsMessage.fromXml(_s.XmlElement elem) {
    return OrderableDBInstanceOptionsMessage(
      marker: _s.extractXmlStringValue(elem, 'Marker'),
      orderableDBInstanceOptions: _s
          .extractXmlChild(elem, 'OrderableDBInstanceOptions')
          ?.let((elem) => elem
              .findElements('OrderableDBInstanceOption')
              .map(OrderableDBInstanceOption.fromXml)
              .toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final marker = this.marker;
    final orderableDBInstanceOptions = this.orderableDBInstanceOptions;
    return {
      if (marker != null) 'Marker': marker,
      if (orderableDBInstanceOptions != null)
        'OrderableDBInstanceOptions': orderableDBInstanceOptions,
    };
  }
}

/// Represents the output of <a>DescribePendingMaintenanceActions</a>.
///
/// @nodoc
class PendingMaintenanceActionsMessage {
  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  final String? marker;

  /// The maintenance actions to be applied.
  final List<ResourcePendingMaintenanceActions>? pendingMaintenanceActions;

  PendingMaintenanceActionsMessage({
    this.marker,
    this.pendingMaintenanceActions,
  });
  factory PendingMaintenanceActionsMessage.fromXml(_s.XmlElement elem) {
    return PendingMaintenanceActionsMessage(
      marker: _s.extractXmlStringValue(elem, 'Marker'),
      pendingMaintenanceActions: _s
          .extractXmlChild(elem, 'PendingMaintenanceActions')
          ?.let((elem) => elem
              .findElements('ResourcePendingMaintenanceActions')
              .map(ResourcePendingMaintenanceActions.fromXml)
              .toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final marker = this.marker;
    final pendingMaintenanceActions = this.pendingMaintenanceActions;
    return {
      if (marker != null) 'Marker': marker,
      if (pendingMaintenanceActions != null)
        'PendingMaintenanceActions': pendingMaintenanceActions,
    };
  }
}

/// @nodoc
class FailoverDBClusterResult {
  final DBCluster? dBCluster;

  FailoverDBClusterResult({
    this.dBCluster,
  });
  factory FailoverDBClusterResult.fromXml(_s.XmlElement elem) {
    return FailoverDBClusterResult(
      dBCluster: _s.extractXmlChild(elem, 'DBCluster')?.let(DBCluster.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final dBCluster = this.dBCluster;
    return {
      if (dBCluster != null) 'DBCluster': dBCluster,
    };
  }
}

/// @nodoc
class FailoverGlobalClusterResult {
  final GlobalCluster? globalCluster;

  FailoverGlobalClusterResult({
    this.globalCluster,
  });
  factory FailoverGlobalClusterResult.fromXml(_s.XmlElement elem) {
    return FailoverGlobalClusterResult(
      globalCluster:
          _s.extractXmlChild(elem, 'GlobalCluster')?.let(GlobalCluster.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final globalCluster = this.globalCluster;
    return {
      if (globalCluster != null) 'GlobalCluster': globalCluster,
    };
  }
}

/// Represents the output of <a>ListTagsForResource</a>.
///
/// @nodoc
class TagListMessage {
  /// A list of one or more tags.
  final List<Tag>? tagList;

  TagListMessage({
    this.tagList,
  });
  factory TagListMessage.fromXml(_s.XmlElement elem) {
    return TagListMessage(
      tagList: _s
          .extractXmlChild(elem, 'TagList')
          ?.let((elem) => elem.findElements('Tag').map(Tag.fromXml).toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final tagList = this.tagList;
    return {
      if (tagList != null) 'TagList': tagList,
    };
  }
}

/// @nodoc
class ModifyDBClusterResult {
  final DBCluster? dBCluster;

  ModifyDBClusterResult({
    this.dBCluster,
  });
  factory ModifyDBClusterResult.fromXml(_s.XmlElement elem) {
    return ModifyDBClusterResult(
      dBCluster: _s.extractXmlChild(elem, 'DBCluster')?.let(DBCluster.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final dBCluster = this.dBCluster;
    return {
      if (dBCluster != null) 'DBCluster': dBCluster,
    };
  }
}

/// Contains the name of a cluster parameter group.
///
/// @nodoc
class DBClusterParameterGroupNameMessage {
  /// The name of a cluster parameter group.
  ///
  /// Constraints:
  ///
  /// <ul>
  /// <li>
  /// Must be from 1 to 255 letters or numbers.
  /// </li>
  /// <li>
  /// The first character must be a letter.
  /// </li>
  /// <li>
  /// Cannot end with a hyphen or contain two consecutive hyphens.
  /// </li>
  /// </ul> <note>
  /// This value is stored as a lowercase string.
  /// </note>
  final String? dBClusterParameterGroupName;

  DBClusterParameterGroupNameMessage({
    this.dBClusterParameterGroupName,
  });
  factory DBClusterParameterGroupNameMessage.fromXml(_s.XmlElement elem) {
    return DBClusterParameterGroupNameMessage(
      dBClusterParameterGroupName:
          _s.extractXmlStringValue(elem, 'DBClusterParameterGroupName'),
    );
  }

  Map<String, dynamic> toJson() {
    final dBClusterParameterGroupName = this.dBClusterParameterGroupName;
    return {
      if (dBClusterParameterGroupName != null)
        'DBClusterParameterGroupName': dBClusterParameterGroupName,
    };
  }
}

/// @nodoc
class ModifyDBClusterSnapshotAttributeResult {
  final DBClusterSnapshotAttributesResult? dBClusterSnapshotAttributesResult;

  ModifyDBClusterSnapshotAttributeResult({
    this.dBClusterSnapshotAttributesResult,
  });
  factory ModifyDBClusterSnapshotAttributeResult.fromXml(_s.XmlElement elem) {
    return ModifyDBClusterSnapshotAttributeResult(
      dBClusterSnapshotAttributesResult: _s
          .extractXmlChild(elem, 'DBClusterSnapshotAttributesResult')
          ?.let(DBClusterSnapshotAttributesResult.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final dBClusterSnapshotAttributesResult =
        this.dBClusterSnapshotAttributesResult;
    return {
      if (dBClusterSnapshotAttributesResult != null)
        'DBClusterSnapshotAttributesResult': dBClusterSnapshotAttributesResult,
    };
  }
}

/// @nodoc
class ModifyDBInstanceResult {
  final DBInstance? dBInstance;

  ModifyDBInstanceResult({
    this.dBInstance,
  });
  factory ModifyDBInstanceResult.fromXml(_s.XmlElement elem) {
    return ModifyDBInstanceResult(
      dBInstance:
          _s.extractXmlChild(elem, 'DBInstance')?.let(DBInstance.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final dBInstance = this.dBInstance;
    return {
      if (dBInstance != null) 'DBInstance': dBInstance,
    };
  }
}

/// @nodoc
class ModifyDBSubnetGroupResult {
  final DBSubnetGroup? dBSubnetGroup;

  ModifyDBSubnetGroupResult({
    this.dBSubnetGroup,
  });
  factory ModifyDBSubnetGroupResult.fromXml(_s.XmlElement elem) {
    return ModifyDBSubnetGroupResult(
      dBSubnetGroup:
          _s.extractXmlChild(elem, 'DBSubnetGroup')?.let(DBSubnetGroup.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final dBSubnetGroup = this.dBSubnetGroup;
    return {
      if (dBSubnetGroup != null) 'DBSubnetGroup': dBSubnetGroup,
    };
  }
}

/// @nodoc
class ModifyEventSubscriptionResult {
  final EventSubscription? eventSubscription;

  ModifyEventSubscriptionResult({
    this.eventSubscription,
  });
  factory ModifyEventSubscriptionResult.fromXml(_s.XmlElement elem) {
    return ModifyEventSubscriptionResult(
      eventSubscription: _s
          .extractXmlChild(elem, 'EventSubscription')
          ?.let(EventSubscription.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final eventSubscription = this.eventSubscription;
    return {
      if (eventSubscription != null) 'EventSubscription': eventSubscription,
    };
  }
}

/// @nodoc
class ModifyGlobalClusterResult {
  final GlobalCluster? globalCluster;

  ModifyGlobalClusterResult({
    this.globalCluster,
  });
  factory ModifyGlobalClusterResult.fromXml(_s.XmlElement elem) {
    return ModifyGlobalClusterResult(
      globalCluster:
          _s.extractXmlChild(elem, 'GlobalCluster')?.let(GlobalCluster.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final globalCluster = this.globalCluster;
    return {
      if (globalCluster != null) 'GlobalCluster': globalCluster,
    };
  }
}

/// @nodoc
class RebootDBInstanceResult {
  final DBInstance? dBInstance;

  RebootDBInstanceResult({
    this.dBInstance,
  });
  factory RebootDBInstanceResult.fromXml(_s.XmlElement elem) {
    return RebootDBInstanceResult(
      dBInstance:
          _s.extractXmlChild(elem, 'DBInstance')?.let(DBInstance.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final dBInstance = this.dBInstance;
    return {
      if (dBInstance != null) 'DBInstance': dBInstance,
    };
  }
}

/// @nodoc
class RemoveFromGlobalClusterResult {
  final GlobalCluster? globalCluster;

  RemoveFromGlobalClusterResult({
    this.globalCluster,
  });
  factory RemoveFromGlobalClusterResult.fromXml(_s.XmlElement elem) {
    return RemoveFromGlobalClusterResult(
      globalCluster:
          _s.extractXmlChild(elem, 'GlobalCluster')?.let(GlobalCluster.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final globalCluster = this.globalCluster;
    return {
      if (globalCluster != null) 'GlobalCluster': globalCluster,
    };
  }
}

/// @nodoc
class RemoveSourceIdentifierFromSubscriptionResult {
  final EventSubscription? eventSubscription;

  RemoveSourceIdentifierFromSubscriptionResult({
    this.eventSubscription,
  });
  factory RemoveSourceIdentifierFromSubscriptionResult.fromXml(
      _s.XmlElement elem) {
    return RemoveSourceIdentifierFromSubscriptionResult(
      eventSubscription: _s
          .extractXmlChild(elem, 'EventSubscription')
          ?.let(EventSubscription.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final eventSubscription = this.eventSubscription;
    return {
      if (eventSubscription != null) 'EventSubscription': eventSubscription,
    };
  }
}

/// @nodoc
class RestoreDBClusterFromSnapshotResult {
  final DBCluster? dBCluster;

  RestoreDBClusterFromSnapshotResult({
    this.dBCluster,
  });
  factory RestoreDBClusterFromSnapshotResult.fromXml(_s.XmlElement elem) {
    return RestoreDBClusterFromSnapshotResult(
      dBCluster: _s.extractXmlChild(elem, 'DBCluster')?.let(DBCluster.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final dBCluster = this.dBCluster;
    return {
      if (dBCluster != null) 'DBCluster': dBCluster,
    };
  }
}

/// @nodoc
class RestoreDBClusterToPointInTimeResult {
  final DBCluster? dBCluster;

  RestoreDBClusterToPointInTimeResult({
    this.dBCluster,
  });
  factory RestoreDBClusterToPointInTimeResult.fromXml(_s.XmlElement elem) {
    return RestoreDBClusterToPointInTimeResult(
      dBCluster: _s.extractXmlChild(elem, 'DBCluster')?.let(DBCluster.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final dBCluster = this.dBCluster;
    return {
      if (dBCluster != null) 'DBCluster': dBCluster,
    };
  }
}

/// @nodoc
class StartDBClusterResult {
  final DBCluster? dBCluster;

  StartDBClusterResult({
    this.dBCluster,
  });
  factory StartDBClusterResult.fromXml(_s.XmlElement elem) {
    return StartDBClusterResult(
      dBCluster: _s.extractXmlChild(elem, 'DBCluster')?.let(DBCluster.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final dBCluster = this.dBCluster;
    return {
      if (dBCluster != null) 'DBCluster': dBCluster,
    };
  }
}

/// @nodoc
class StopDBClusterResult {
  final DBCluster? dBCluster;

  StopDBClusterResult({
    this.dBCluster,
  });
  factory StopDBClusterResult.fromXml(_s.XmlElement elem) {
    return StopDBClusterResult(
      dBCluster: _s.extractXmlChild(elem, 'DBCluster')?.let(DBCluster.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final dBCluster = this.dBCluster;
    return {
      if (dBCluster != null) 'DBCluster': dBCluster,
    };
  }
}

/// @nodoc
class SwitchoverGlobalClusterResult {
  final GlobalCluster? globalCluster;

  SwitchoverGlobalClusterResult({
    this.globalCluster,
  });
  factory SwitchoverGlobalClusterResult.fromXml(_s.XmlElement elem) {
    return SwitchoverGlobalClusterResult(
      globalCluster:
          _s.extractXmlChild(elem, 'GlobalCluster')?.let(GlobalCluster.fromXml),
    );
  }

  Map<String, dynamic> toJson() {
    final globalCluster = this.globalCluster;
    return {
      if (globalCluster != null) 'GlobalCluster': globalCluster,
    };
  }
}

/// A data type representing an Amazon DocumentDB global cluster.
///
/// @nodoc
class GlobalCluster {
  /// The default database name within the new global cluster.
  final String? databaseName;

  /// The deletion protection setting for the new global cluster.
  final bool? deletionProtection;

  /// The Amazon DocumentDB database engine used by the global cluster.
  final String? engine;

  /// Indicates the database engine version.
  final String? engineVersion;

  /// A data object containing all properties for the current state of an
  /// in-process or pending switchover or failover process for this global
  /// cluster. This object is empty unless the
  /// <code>SwitchoverGlobalCluster</code> or <code>FailoverGlobalCluster</code>
  /// operation was called on this global cluster.
  final FailoverState? failoverState;

  /// The Amazon Resource Name (ARN) for the global cluster.
  final String? globalClusterArn;

  /// Contains a user-supplied global cluster identifier. This identifier is the
  /// unique key that identifies a global cluster.
  final String? globalClusterIdentifier;

  /// The list of cluster IDs for secondary clusters within the global cluster.
  /// Currently limited to one item.
  final List<GlobalClusterMember>? globalClusterMembers;

  /// The Amazon Web Services RegionRegion-unique, immutable identifier for the
  /// global database cluster. This identifier is found in CloudTrail log entries
  /// whenever the KMS customer master key (CMK) for the cluster is accessed.
  final String? globalClusterResourceId;

  /// Specifies the current state of this global cluster.
  final String? status;

  /// The storage encryption setting for the global cluster.
  final bool? storageEncrypted;

  /// A list of global cluster tags.
  final List<Tag>? tagList;

  GlobalCluster({
    this.databaseName,
    this.deletionProtection,
    this.engine,
    this.engineVersion,
    this.failoverState,
    this.globalClusterArn,
    this.globalClusterIdentifier,
    this.globalClusterMembers,
    this.globalClusterResourceId,
    this.status,
    this.storageEncrypted,
    this.tagList,
  });
  factory GlobalCluster.fromXml(_s.XmlElement elem) {
    return GlobalCluster(
      databaseName: _s.extractXmlStringValue(elem, 'DatabaseName'),
      deletionProtection: _s.extractXmlBoolValue(elem, 'DeletionProtection'),
      engine: _s.extractXmlStringValue(elem, 'Engine'),
      engineVersion: _s.extractXmlStringValue(elem, 'EngineVersion'),
      failoverState:
          _s.extractXmlChild(elem, 'FailoverState')?.let(FailoverState.fromXml),
      globalClusterArn: _s.extractXmlStringValue(elem, 'GlobalClusterArn'),
      globalClusterIdentifier:
          _s.extractXmlStringValue(elem, 'GlobalClusterIdentifier'),
      globalClusterMembers: _s
          .extractXmlChild(elem, 'GlobalClusterMembers')
          ?.let((elem) => elem
              .findElements('GlobalClusterMember')
              .map(GlobalClusterMember.fromXml)
              .toList()),
      globalClusterResourceId:
          _s.extractXmlStringValue(elem, 'GlobalClusterResourceId'),
      status: _s.extractXmlStringValue(elem, 'Status'),
      storageEncrypted: _s.extractXmlBoolValue(elem, 'StorageEncrypted'),
      tagList: _s
          .extractXmlChild(elem, 'TagList')
          ?.let((elem) => elem.findElements('Tag').map(Tag.fromXml).toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final databaseName = this.databaseName;
    final deletionProtection = this.deletionProtection;
    final engine = this.engine;
    final engineVersion = this.engineVersion;
    final failoverState = this.failoverState;
    final globalClusterArn = this.globalClusterArn;
    final globalClusterIdentifier = this.globalClusterIdentifier;
    final globalClusterMembers = this.globalClusterMembers;
    final globalClusterResourceId = this.globalClusterResourceId;
    final status = this.status;
    final storageEncrypted = this.storageEncrypted;
    final tagList = this.tagList;
    return {
      if (databaseName != null) 'DatabaseName': databaseName,
      if (deletionProtection != null) 'DeletionProtection': deletionProtection,
      if (engine != null) 'Engine': engine,
      if (engineVersion != null) 'EngineVersion': engineVersion,
      if (failoverState != null) 'FailoverState': failoverState,
      if (globalClusterArn != null) 'GlobalClusterArn': globalClusterArn,
      if (globalClusterIdentifier != null)
        'GlobalClusterIdentifier': globalClusterIdentifier,
      if (globalClusterMembers != null)
        'GlobalClusterMembers': globalClusterMembers,
      if (globalClusterResourceId != null)
        'GlobalClusterResourceId': globalClusterResourceId,
      if (status != null) 'Status': status,
      if (storageEncrypted != null) 'StorageEncrypted': storageEncrypted,
      if (tagList != null) 'TagList': tagList,
    };
  }
}

/// Contains the state of scheduled or in-process operations on an Amazon
/// DocumentDB global cluster. This data type is empty unless a switchover or
/// failover operation is scheduled or is in progress on the global cluster.
///
/// @nodoc
class FailoverState {
  /// The Amazon Resource Name (ARN) of the Amazon DocumentDB cluster that is
  /// currently being demoted, and which is associated with this state.
  final String? fromDbClusterArn;

  /// Indicates whether the operation is a global switchover or a global failover.
  /// If data loss is allowed, then the operation is a global failover. Otherwise,
  /// it's a switchover.
  final bool? isDataLossAllowed;

  /// The current status of the global cluster. Possible values are as follows:
  ///
  /// <ul>
  /// <li>
  /// <b>pending</b> – The service received a request to switch over or fail over
  /// the global cluster. The global cluster's primary cluster and the specified
  /// secondary cluster are being verified before the operation starts.
  /// </li>
  /// <li>
  /// <b>failing-over</b> – The chosen secondary cluster is being promoted to
  /// become the new primary cluster to fail over the global cluster.
  /// </li>
  /// <li>
  /// <b>cancelling</b> – The request to switch over or fail over the global
  /// cluster was cancelled and the primary cluster and the selected secondary
  /// cluster are returning to their previous states.
  /// </li>
  /// </ul>
  final FailoverStatus? status;

  /// The Amazon Resource Name (ARN) of the Amazon DocumentDB cluster that is
  /// currently being promoted, and which is associated with this state.
  final String? toDbClusterArn;

  FailoverState({
    this.fromDbClusterArn,
    this.isDataLossAllowed,
    this.status,
    this.toDbClusterArn,
  });
  factory FailoverState.fromXml(_s.XmlElement elem) {
    return FailoverState(
      fromDbClusterArn: _s.extractXmlStringValue(elem, 'FromDbClusterArn'),
      isDataLossAllowed: _s.extractXmlBoolValue(elem, 'IsDataLossAllowed'),
      status: _s
          .extractXmlStringValue(elem, 'Status')
          ?.let(FailoverStatus.fromString),
      toDbClusterArn: _s.extractXmlStringValue(elem, 'ToDbClusterArn'),
    );
  }

  Map<String, dynamic> toJson() {
    final fromDbClusterArn = this.fromDbClusterArn;
    final isDataLossAllowed = this.isDataLossAllowed;
    final status = this.status;
    final toDbClusterArn = this.toDbClusterArn;
    return {
      if (fromDbClusterArn != null) 'FromDbClusterArn': fromDbClusterArn,
      if (isDataLossAllowed != null) 'IsDataLossAllowed': isDataLossAllowed,
      if (status != null) 'Status': status.value,
      if (toDbClusterArn != null) 'ToDbClusterArn': toDbClusterArn,
    };
  }
}

/// Metadata assigned to an Amazon DocumentDB resource consisting of a key-value
/// pair.
///
/// @nodoc
class Tag {
  /// The required name of the tag. The string value can be from 1 to 128 Unicode
  /// characters in length and can't be prefixed with "<code>aws:</code>" or
  /// "<code>rds:</code>". The string can contain only the set of Unicode letters,
  /// digits, white space, '_', '.', '/', '=', '+', '-' (Java regex:
  /// "^(\[\\p{L}\\p{Z}\\p{N}_.:/=+\\-\]*)$").
  final String? key;

  /// The optional value of the tag. The string value can be from 1 to 256 Unicode
  /// characters in length and can't be prefixed with "<code>aws:</code>" or
  /// "<code>rds:</code>". The string can contain only the set of Unicode letters,
  /// digits, white space, '_', '.', '/', '=', '+', '-' (Java regex:
  /// "^(\[\\p{L}\\p{Z}\\p{N}_.:/=+\\-\]*)$").
  final String? value;

  Tag({
    this.key,
    this.value,
  });
  factory Tag.fromXml(_s.XmlElement elem) {
    return Tag(
      key: _s.extractXmlStringValue(elem, 'Key'),
      value: _s.extractXmlStringValue(elem, 'Value'),
    );
  }

  Map<String, dynamic> toJson() {
    final key = this.key;
    final value = this.value;
    return {
      if (key != null) 'Key': key,
      if (value != null) 'Value': value,
    };
  }

  Map<String, String> toQueryMap() {
    final key = this.key;
    final value = this.value;
    return {
      if (key != null) 'Key': key,
      if (value != null) 'Value': value,
    };
  }
}

/// @nodoc
class FailoverStatus {
  static const pending = FailoverStatus._('pending');
  static const failingOver = FailoverStatus._('failing-over');
  static const cancelling = FailoverStatus._('cancelling');

  final String value;

  const FailoverStatus._(this.value);

  static const values = [pending, failingOver, cancelling];

  static FailoverStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => FailoverStatus._(value));

  @override
  bool operator ==(other) => other is FailoverStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A data structure with information about any primary and secondary clusters
/// associated with an Amazon DocumentDB global clusters.
///
/// @nodoc
class GlobalClusterMember {
  /// The Amazon Resource Name (ARN) for each Amazon DocumentDB cluster.
  final String? dBClusterArn;

  /// Specifies whether the Amazon DocumentDB cluster is the primary cluster (that
  /// is, has read-write capability) for the Amazon DocumentDB global cluster with
  /// which it is associated.
  final bool? isWriter;

  /// The Amazon Resource Name (ARN) for each read-only secondary cluster
  /// associated with the Amazon DocumentDB global cluster.
  final List<String>? readers;

  /// The status of synchronization of each Amazon DocumentDB cluster in the
  /// global cluster.
  final GlobalClusterMemberSynchronizationStatus? synchronizationStatus;

  GlobalClusterMember({
    this.dBClusterArn,
    this.isWriter,
    this.readers,
    this.synchronizationStatus,
  });
  factory GlobalClusterMember.fromXml(_s.XmlElement elem) {
    return GlobalClusterMember(
      dBClusterArn: _s.extractXmlStringValue(elem, 'DBClusterArn'),
      isWriter: _s.extractXmlBoolValue(elem, 'IsWriter'),
      readers: _s
          .extractXmlChild(elem, 'Readers')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
      synchronizationStatus: _s
          .extractXmlStringValue(elem, 'SynchronizationStatus')
          ?.let(GlobalClusterMemberSynchronizationStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final dBClusterArn = this.dBClusterArn;
    final isWriter = this.isWriter;
    final readers = this.readers;
    final synchronizationStatus = this.synchronizationStatus;
    return {
      if (dBClusterArn != null) 'DBClusterArn': dBClusterArn,
      if (isWriter != null) 'IsWriter': isWriter,
      if (readers != null) 'Readers': readers,
      if (synchronizationStatus != null)
        'SynchronizationStatus': synchronizationStatus.value,
    };
  }
}

/// @nodoc
class GlobalClusterMemberSynchronizationStatus {
  static const connected =
      GlobalClusterMemberSynchronizationStatus._('connected');
  static const pendingResync =
      GlobalClusterMemberSynchronizationStatus._('pending-resync');

  final String value;

  const GlobalClusterMemberSynchronizationStatus._(this.value);

  static const values = [connected, pendingResync];

  static GlobalClusterMemberSynchronizationStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => GlobalClusterMemberSynchronizationStatus._(value));

  @override
  bool operator ==(other) =>
      other is GlobalClusterMemberSynchronizationStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Detailed information about a cluster.
///
/// @nodoc
class DBCluster {
  /// Provides a list of the Identity and Access Management (IAM) roles that are
  /// associated with the cluster. (IAM) roles that are associated with a cluster
  /// grant permission for the cluster to access other Amazon Web Services
  /// services on your behalf.
  final List<DBClusterRole>? associatedRoles;

  /// Provides the list of Amazon EC2 Availability Zones that instances in the
  /// cluster can be created in.
  final List<String>? availabilityZones;

  /// Specifies the number of days for which automatic snapshots are retained.
  final int? backupRetentionPeriod;

  /// Identifies the clone group to which the DB cluster is associated.
  final String? cloneGroupId;

  /// Specifies the time when the cluster was created, in Universal Coordinated
  /// Time (UTC).
  final DateTime? clusterCreateTime;

  /// The Amazon Resource Name (ARN) for the cluster.
  final String? dBClusterArn;

  /// Contains a user-supplied cluster identifier. This identifier is the unique
  /// key that identifies a cluster.
  final String? dBClusterIdentifier;

  /// Provides the list of instances that make up the cluster.
  final List<DBClusterMember>? dBClusterMembers;

  /// Specifies the name of the cluster parameter group for the cluster.
  final String? dBClusterParameterGroup;

  /// Specifies information on the subnet group that is associated with the
  /// cluster, including the name, description, and subnets in the subnet group.
  final String? dBSubnetGroup;

  /// The Amazon Web Services Region-unique, immutable identifier for the cluster.
  /// This identifier is found in CloudTrail log entries whenever the KMS key for
  /// the cluster is accessed.
  final String? dbClusterResourceId;

  /// Specifies whether this cluster can be deleted. If
  /// <code>DeletionProtection</code> is enabled, the cluster cannot be deleted
  /// unless it is modified and <code>DeletionProtection</code> is disabled.
  /// <code>DeletionProtection</code> protects clusters from being accidentally
  /// deleted.
  final bool? deletionProtection;

  /// The earliest time to which a database can be restored with point-in-time
  /// restore.
  final DateTime? earliestRestorableTime;

  /// A list of log types that this cluster is configured to export to Amazon
  /// CloudWatch Logs.
  final List<String>? enabledCloudwatchLogsExports;

  /// Specifies the connection endpoint for the primary instance of the cluster.
  final String? endpoint;

  /// Provides the name of the database engine to be used for this cluster.
  final String? engine;

  /// Indicates the database engine version.
  final String? engineVersion;

  /// Specifies the ID that Amazon Route 53 assigns when you create a hosted zone.
  final String? hostedZoneId;

  /// The next time you can modify the Amazon DocumentDB cluster to use the iopt1
  /// storage type.
  final DateTime? iOOptimizedNextAllowedModificationTime;

  /// If <code>StorageEncrypted</code> is <code>true</code>, the KMS key
  /// identifier for the encrypted cluster.
  final String? kmsKeyId;

  /// Specifies the latest time to which a database can be restored with
  /// point-in-time restore.
  final DateTime? latestRestorableTime;

  /// The secret managed by Amazon DocumentDB in Amazon Web Services Secrets
  /// Manager for the master user password.
  final ClusterMasterUserSecret? masterUserSecret;

  /// Contains the master user name for the cluster.
  final String? masterUsername;

  /// Specifies whether the cluster has instances in multiple Availability Zones.
  final bool? multiAZ;

  /// The network type of the cluster.
  ///
  /// The network type is determined by the <code>DBSubnetGroup</code> specified
  /// for the cluster. A <code>DBSubnetGroup</code> can support only the IPv4
  /// protocol or the IPv4 and the IPv6 protocols (<code>DUAL</code>).
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/vpc-clusters.html">DocumentDB
  /// clusters in a VPC</a> in the Amazon DocumentDB Developer Guide.
  ///
  /// Valid Values: <code>IPV4</code> | <code>DUAL</code>
  final String? networkType;

  /// Specifies the progress of the operation as a percentage.
  final String? percentProgress;

  /// Specifies the port that the database engine is listening on.
  final int? port;

  /// Specifies the daily time range during which automated backups are created if
  /// automated backups are enabled, as determined by the
  /// <code>BackupRetentionPeriod</code>.
  final String? preferredBackupWindow;

  /// Specifies the weekly time range during which system maintenance can occur,
  /// in Universal Coordinated Time (UTC).
  final String? preferredMaintenanceWindow;

  /// Contains one or more identifiers of the secondary clusters that are
  /// associated with this cluster.
  final List<String>? readReplicaIdentifiers;

  /// The reader endpoint for the cluster. The reader endpoint for a cluster load
  /// balances connections across the Amazon DocumentDB replicas that are
  /// available in a cluster. As clients request new connections to the reader
  /// endpoint, Amazon DocumentDB distributes the connection requests among the
  /// Amazon DocumentDB replicas in the cluster. This functionality can help
  /// balance your read workload across multiple Amazon DocumentDB replicas in
  /// your cluster.
  ///
  /// If a failover occurs, and the Amazon DocumentDB replica that you are
  /// connected to is promoted to be the primary instance, your connection is
  /// dropped. To continue sending your read workload to other Amazon DocumentDB
  /// replicas in the cluster, you can then reconnect to the reader endpoint.
  final String? readerEndpoint;

  /// Contains the identifier of the source cluster if this cluster is a secondary
  /// cluster.
  final String? replicationSourceIdentifier;

  /// The scaling configuration of an Amazon DocumentDB Serverless cluster.
  final ServerlessV2ScalingConfigurationInfo? serverlessV2ScalingConfiguration;

  /// Specifies the current state of this cluster.
  final String? status;

  /// Specifies whether the cluster is encrypted.
  final bool? storageEncrypted;

  /// Storage type associated with your cluster
  ///
  /// For information on storage types for Amazon DocumentDB clusters, see Cluster
  /// storage configurations in the <i>Amazon DocumentDB Developer Guide</i>.
  ///
  /// Valid values for storage type - <code>standard | iopt1</code>
  ///
  /// Default value is <code>standard </code>
  final String? storageType;

  /// Provides a list of virtual private cloud (VPC) security groups that the
  /// cluster belongs to.
  final List<VpcSecurityGroupMembership>? vpcSecurityGroups;

  DBCluster({
    this.associatedRoles,
    this.availabilityZones,
    this.backupRetentionPeriod,
    this.cloneGroupId,
    this.clusterCreateTime,
    this.dBClusterArn,
    this.dBClusterIdentifier,
    this.dBClusterMembers,
    this.dBClusterParameterGroup,
    this.dBSubnetGroup,
    this.dbClusterResourceId,
    this.deletionProtection,
    this.earliestRestorableTime,
    this.enabledCloudwatchLogsExports,
    this.endpoint,
    this.engine,
    this.engineVersion,
    this.hostedZoneId,
    this.iOOptimizedNextAllowedModificationTime,
    this.kmsKeyId,
    this.latestRestorableTime,
    this.masterUserSecret,
    this.masterUsername,
    this.multiAZ,
    this.networkType,
    this.percentProgress,
    this.port,
    this.preferredBackupWindow,
    this.preferredMaintenanceWindow,
    this.readReplicaIdentifiers,
    this.readerEndpoint,
    this.replicationSourceIdentifier,
    this.serverlessV2ScalingConfiguration,
    this.status,
    this.storageEncrypted,
    this.storageType,
    this.vpcSecurityGroups,
  });
  factory DBCluster.fromXml(_s.XmlElement elem) {
    return DBCluster(
      associatedRoles: _s.extractXmlChild(elem, 'AssociatedRoles')?.let(
          (elem) => elem
              .findElements('DBClusterRole')
              .map(DBClusterRole.fromXml)
              .toList()),
      availabilityZones: _s.extractXmlChild(elem, 'AvailabilityZones')?.let(
          (elem) => _s.extractXmlStringListValues(elem, 'AvailabilityZone')),
      backupRetentionPeriod:
          _s.extractXmlIntValue(elem, 'BackupRetentionPeriod'),
      cloneGroupId: _s.extractXmlStringValue(elem, 'CloneGroupId'),
      clusterCreateTime: _s.extractXmlDateTimeValue(elem, 'ClusterCreateTime'),
      dBClusterArn: _s.extractXmlStringValue(elem, 'DBClusterArn'),
      dBClusterIdentifier:
          _s.extractXmlStringValue(elem, 'DBClusterIdentifier'),
      dBClusterMembers: _s.extractXmlChild(elem, 'DBClusterMembers')?.let(
          (elem) => elem
              .findElements('DBClusterMember')
              .map(DBClusterMember.fromXml)
              .toList()),
      dBClusterParameterGroup:
          _s.extractXmlStringValue(elem, 'DBClusterParameterGroup'),
      dBSubnetGroup: _s.extractXmlStringValue(elem, 'DBSubnetGroup'),
      dbClusterResourceId:
          _s.extractXmlStringValue(elem, 'DbClusterResourceId'),
      deletionProtection: _s.extractXmlBoolValue(elem, 'DeletionProtection'),
      earliestRestorableTime:
          _s.extractXmlDateTimeValue(elem, 'EarliestRestorableTime'),
      enabledCloudwatchLogsExports: _s
          .extractXmlChild(elem, 'EnabledCloudwatchLogsExports')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
      endpoint: _s.extractXmlStringValue(elem, 'Endpoint'),
      engine: _s.extractXmlStringValue(elem, 'Engine'),
      engineVersion: _s.extractXmlStringValue(elem, 'EngineVersion'),
      hostedZoneId: _s.extractXmlStringValue(elem, 'HostedZoneId'),
      iOOptimizedNextAllowedModificationTime: _s.extractXmlDateTimeValue(
          elem, 'IOOptimizedNextAllowedModificationTime'),
      kmsKeyId: _s.extractXmlStringValue(elem, 'KmsKeyId'),
      latestRestorableTime:
          _s.extractXmlDateTimeValue(elem, 'LatestRestorableTime'),
      masterUserSecret: _s
          .extractXmlChild(elem, 'MasterUserSecret')
          ?.let(ClusterMasterUserSecret.fromXml),
      masterUsername: _s.extractXmlStringValue(elem, 'MasterUsername'),
      multiAZ: _s.extractXmlBoolValue(elem, 'MultiAZ'),
      networkType: _s.extractXmlStringValue(elem, 'NetworkType'),
      percentProgress: _s.extractXmlStringValue(elem, 'PercentProgress'),
      port: _s.extractXmlIntValue(elem, 'Port'),
      preferredBackupWindow:
          _s.extractXmlStringValue(elem, 'PreferredBackupWindow'),
      preferredMaintenanceWindow:
          _s.extractXmlStringValue(elem, 'PreferredMaintenanceWindow'),
      readReplicaIdentifiers: _s
          .extractXmlChild(elem, 'ReadReplicaIdentifiers')
          ?.let((elem) =>
              _s.extractXmlStringListValues(elem, 'ReadReplicaIdentifier')),
      readerEndpoint: _s.extractXmlStringValue(elem, 'ReaderEndpoint'),
      replicationSourceIdentifier:
          _s.extractXmlStringValue(elem, 'ReplicationSourceIdentifier'),
      serverlessV2ScalingConfiguration: _s
          .extractXmlChild(elem, 'ServerlessV2ScalingConfiguration')
          ?.let(ServerlessV2ScalingConfigurationInfo.fromXml),
      status: _s.extractXmlStringValue(elem, 'Status'),
      storageEncrypted: _s.extractXmlBoolValue(elem, 'StorageEncrypted'),
      storageType: _s.extractXmlStringValue(elem, 'StorageType'),
      vpcSecurityGroups: _s.extractXmlChild(elem, 'VpcSecurityGroups')?.let(
          (elem) => elem
              .findElements('VpcSecurityGroupMembership')
              .map(VpcSecurityGroupMembership.fromXml)
              .toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final associatedRoles = this.associatedRoles;
    final availabilityZones = this.availabilityZones;
    final backupRetentionPeriod = this.backupRetentionPeriod;
    final cloneGroupId = this.cloneGroupId;
    final clusterCreateTime = this.clusterCreateTime;
    final dBClusterArn = this.dBClusterArn;
    final dBClusterIdentifier = this.dBClusterIdentifier;
    final dBClusterMembers = this.dBClusterMembers;
    final dBClusterParameterGroup = this.dBClusterParameterGroup;
    final dBSubnetGroup = this.dBSubnetGroup;
    final dbClusterResourceId = this.dbClusterResourceId;
    final deletionProtection = this.deletionProtection;
    final earliestRestorableTime = this.earliestRestorableTime;
    final enabledCloudwatchLogsExports = this.enabledCloudwatchLogsExports;
    final endpoint = this.endpoint;
    final engine = this.engine;
    final engineVersion = this.engineVersion;
    final hostedZoneId = this.hostedZoneId;
    final iOOptimizedNextAllowedModificationTime =
        this.iOOptimizedNextAllowedModificationTime;
    final kmsKeyId = this.kmsKeyId;
    final latestRestorableTime = this.latestRestorableTime;
    final masterUserSecret = this.masterUserSecret;
    final masterUsername = this.masterUsername;
    final multiAZ = this.multiAZ;
    final networkType = this.networkType;
    final percentProgress = this.percentProgress;
    final port = this.port;
    final preferredBackupWindow = this.preferredBackupWindow;
    final preferredMaintenanceWindow = this.preferredMaintenanceWindow;
    final readReplicaIdentifiers = this.readReplicaIdentifiers;
    final readerEndpoint = this.readerEndpoint;
    final replicationSourceIdentifier = this.replicationSourceIdentifier;
    final serverlessV2ScalingConfiguration =
        this.serverlessV2ScalingConfiguration;
    final status = this.status;
    final storageEncrypted = this.storageEncrypted;
    final storageType = this.storageType;
    final vpcSecurityGroups = this.vpcSecurityGroups;
    return {
      if (associatedRoles != null) 'AssociatedRoles': associatedRoles,
      if (availabilityZones != null) 'AvailabilityZones': availabilityZones,
      if (backupRetentionPeriod != null)
        'BackupRetentionPeriod': backupRetentionPeriod,
      if (cloneGroupId != null) 'CloneGroupId': cloneGroupId,
      if (clusterCreateTime != null)
        'ClusterCreateTime': iso8601ToJson(clusterCreateTime),
      if (dBClusterArn != null) 'DBClusterArn': dBClusterArn,
      if (dBClusterIdentifier != null)
        'DBClusterIdentifier': dBClusterIdentifier,
      if (dBClusterMembers != null) 'DBClusterMembers': dBClusterMembers,
      if (dBClusterParameterGroup != null)
        'DBClusterParameterGroup': dBClusterParameterGroup,
      if (dBSubnetGroup != null) 'DBSubnetGroup': dBSubnetGroup,
      if (dbClusterResourceId != null)
        'DbClusterResourceId': dbClusterResourceId,
      if (deletionProtection != null) 'DeletionProtection': deletionProtection,
      if (earliestRestorableTime != null)
        'EarliestRestorableTime': iso8601ToJson(earliestRestorableTime),
      if (enabledCloudwatchLogsExports != null)
        'EnabledCloudwatchLogsExports': enabledCloudwatchLogsExports,
      if (endpoint != null) 'Endpoint': endpoint,
      if (engine != null) 'Engine': engine,
      if (engineVersion != null) 'EngineVersion': engineVersion,
      if (hostedZoneId != null) 'HostedZoneId': hostedZoneId,
      if (iOOptimizedNextAllowedModificationTime != null)
        'IOOptimizedNextAllowedModificationTime':
            iso8601ToJson(iOOptimizedNextAllowedModificationTime),
      if (kmsKeyId != null) 'KmsKeyId': kmsKeyId,
      if (latestRestorableTime != null)
        'LatestRestorableTime': iso8601ToJson(latestRestorableTime),
      if (masterUserSecret != null) 'MasterUserSecret': masterUserSecret,
      if (masterUsername != null) 'MasterUsername': masterUsername,
      if (multiAZ != null) 'MultiAZ': multiAZ,
      if (networkType != null) 'NetworkType': networkType,
      if (percentProgress != null) 'PercentProgress': percentProgress,
      if (port != null) 'Port': port,
      if (preferredBackupWindow != null)
        'PreferredBackupWindow': preferredBackupWindow,
      if (preferredMaintenanceWindow != null)
        'PreferredMaintenanceWindow': preferredMaintenanceWindow,
      if (readReplicaIdentifiers != null)
        'ReadReplicaIdentifiers': readReplicaIdentifiers,
      if (readerEndpoint != null) 'ReaderEndpoint': readerEndpoint,
      if (replicationSourceIdentifier != null)
        'ReplicationSourceIdentifier': replicationSourceIdentifier,
      if (serverlessV2ScalingConfiguration != null)
        'ServerlessV2ScalingConfiguration': serverlessV2ScalingConfiguration,
      if (status != null) 'Status': status,
      if (storageEncrypted != null) 'StorageEncrypted': storageEncrypted,
      if (storageType != null) 'StorageType': storageType,
      if (vpcSecurityGroups != null) 'VpcSecurityGroups': vpcSecurityGroups,
    };
  }
}

/// Retrieves the scaling configuration for an Amazon DocumentDB Serverless
/// cluster.
///
/// @nodoc
class ServerlessV2ScalingConfigurationInfo {
  /// The maximum number of Amazon DocumentDB capacity units (DCUs) for an
  /// instance in an Amazon DocumentDB Serverless cluster. You can specify DCU
  /// values in half-step increments, such as 32, 32.5, 33, and so on.
  final double? maxCapacity;

  /// The minimum number of Amazon DocumentDB capacity units (DCUs) for an
  /// instance in an Amazon DocumentDB Serverless cluster. You can specify DCU
  /// values in half-step increments, such as 8, 8.5, 9, and so on.
  final double? minCapacity;

  ServerlessV2ScalingConfigurationInfo({
    this.maxCapacity,
    this.minCapacity,
  });
  factory ServerlessV2ScalingConfigurationInfo.fromXml(_s.XmlElement elem) {
    return ServerlessV2ScalingConfigurationInfo(
      maxCapacity: _s.extractXmlDoubleValue(elem, 'MaxCapacity'),
      minCapacity: _s.extractXmlDoubleValue(elem, 'MinCapacity'),
    );
  }

  Map<String, dynamic> toJson() {
    final maxCapacity = this.maxCapacity;
    final minCapacity = this.minCapacity;
    return {
      if (maxCapacity != null) 'MaxCapacity': _s.encodeJsonDouble(maxCapacity),
      if (minCapacity != null) 'MinCapacity': _s.encodeJsonDouble(minCapacity),
    };
  }
}

/// Contains the secret managed by Amazon DocumentDB in Amazon Web Services
/// Secrets Manager for the master user password.
///
/// @nodoc
class ClusterMasterUserSecret {
  /// The Amazon Web Services KMS key identifier that is used to encrypt the
  /// secret.
  final String? kmsKeyId;

  /// The Amazon Resource Name (ARN) of the secret.
  final String? secretArn;

  /// The status of the secret.
  ///
  /// The possible status values include the following:
  ///
  /// <ul>
  /// <li>
  /// creating - The secret is being created.
  /// </li>
  /// <li>
  /// active - The secret is available for normal use and rotation.
  /// </li>
  /// <li>
  /// rotating - The secret is being rotated.
  /// </li>
  /// <li>
  /// impaired - The secret can be used to access database credentials, but it
  /// can't be rotated. A secret might have this status if, for example,
  /// permissions are changed so that Amazon DocumentDB can no longer access
  /// either the secret or the KMS key for the secret.
  ///
  /// When a secret has this status, you can correct the condition that caused the
  /// status. Alternatively, modify the instance to turn off automatic management
  /// of database credentials, and then modify the instance again to turn on
  /// automatic management of database credentials.
  /// </li>
  /// </ul>
  final String? secretStatus;

  ClusterMasterUserSecret({
    this.kmsKeyId,
    this.secretArn,
    this.secretStatus,
  });
  factory ClusterMasterUserSecret.fromXml(_s.XmlElement elem) {
    return ClusterMasterUserSecret(
      kmsKeyId: _s.extractXmlStringValue(elem, 'KmsKeyId'),
      secretArn: _s.extractXmlStringValue(elem, 'SecretArn'),
      secretStatus: _s.extractXmlStringValue(elem, 'SecretStatus'),
    );
  }

  Map<String, dynamic> toJson() {
    final kmsKeyId = this.kmsKeyId;
    final secretArn = this.secretArn;
    final secretStatus = this.secretStatus;
    return {
      if (kmsKeyId != null) 'KmsKeyId': kmsKeyId,
      if (secretArn != null) 'SecretArn': secretArn,
      if (secretStatus != null) 'SecretStatus': secretStatus,
    };
  }
}

/// Describes an Identity and Access Management (IAM) role that is associated
/// with a cluster.
///
/// @nodoc
class DBClusterRole {
  /// The Amazon Resource Name (ARN) of the IAMrole that is associated with the DB
  /// cluster.
  final String? roleArn;

  /// Describes the state of association between the IAMrole and the cluster. The
  /// <code>Status</code> property returns one of the following values:
  ///
  /// <ul>
  /// <li>
  /// <code>ACTIVE</code> - The IAMrole ARN is associated with the cluster and can
  /// be used to access other Amazon Web Services services on your behalf.
  /// </li>
  /// <li>
  /// <code>PENDING</code> - The IAMrole ARN is being associated with the cluster.
  /// </li>
  /// <li>
  /// <code>INVALID</code> - The IAMrole ARN is associated with the cluster, but
  /// the cluster cannot assume the IAMrole to access other Amazon Web Services
  /// services on your behalf.
  /// </li>
  /// </ul>
  final String? status;

  DBClusterRole({
    this.roleArn,
    this.status,
  });
  factory DBClusterRole.fromXml(_s.XmlElement elem) {
    return DBClusterRole(
      roleArn: _s.extractXmlStringValue(elem, 'RoleArn'),
      status: _s.extractXmlStringValue(elem, 'Status'),
    );
  }

  Map<String, dynamic> toJson() {
    final roleArn = this.roleArn;
    final status = this.status;
    return {
      if (roleArn != null) 'RoleArn': roleArn,
      if (status != null) 'Status': status,
    };
  }
}

/// Used as a response element for queries on virtual private cloud (VPC)
/// security group membership.
///
/// @nodoc
class VpcSecurityGroupMembership {
  /// The status of the VPC security group.
  final String? status;

  /// The name of the VPC security group.
  final String? vpcSecurityGroupId;

  VpcSecurityGroupMembership({
    this.status,
    this.vpcSecurityGroupId,
  });
  factory VpcSecurityGroupMembership.fromXml(_s.XmlElement elem) {
    return VpcSecurityGroupMembership(
      status: _s.extractXmlStringValue(elem, 'Status'),
      vpcSecurityGroupId: _s.extractXmlStringValue(elem, 'VpcSecurityGroupId'),
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    final vpcSecurityGroupId = this.vpcSecurityGroupId;
    return {
      if (status != null) 'Status': status,
      if (vpcSecurityGroupId != null) 'VpcSecurityGroupId': vpcSecurityGroupId,
    };
  }
}

/// Contains information about an instance that is part of a cluster.
///
/// @nodoc
class DBClusterMember {
  /// Specifies the status of the cluster parameter group for this member of the
  /// DB cluster.
  final String? dBClusterParameterGroupStatus;

  /// Specifies the instance identifier for this member of the cluster.
  final String? dBInstanceIdentifier;

  /// A value that is <code>true</code> if the cluster member is the primary
  /// instance for the cluster and <code>false</code> otherwise.
  final bool? isClusterWriter;

  /// A value that specifies the order in which an Amazon DocumentDB replica is
  /// promoted to the primary instance after a failure of the existing primary
  /// instance.
  final int? promotionTier;

  DBClusterMember({
    this.dBClusterParameterGroupStatus,
    this.dBInstanceIdentifier,
    this.isClusterWriter,
    this.promotionTier,
  });
  factory DBClusterMember.fromXml(_s.XmlElement elem) {
    return DBClusterMember(
      dBClusterParameterGroupStatus:
          _s.extractXmlStringValue(elem, 'DBClusterParameterGroupStatus'),
      dBInstanceIdentifier:
          _s.extractXmlStringValue(elem, 'DBInstanceIdentifier'),
      isClusterWriter: _s.extractXmlBoolValue(elem, 'IsClusterWriter'),
      promotionTier: _s.extractXmlIntValue(elem, 'PromotionTier'),
    );
  }

  Map<String, dynamic> toJson() {
    final dBClusterParameterGroupStatus = this.dBClusterParameterGroupStatus;
    final dBInstanceIdentifier = this.dBInstanceIdentifier;
    final isClusterWriter = this.isClusterWriter;
    final promotionTier = this.promotionTier;
    return {
      if (dBClusterParameterGroupStatus != null)
        'DBClusterParameterGroupStatus': dBClusterParameterGroupStatus,
      if (dBInstanceIdentifier != null)
        'DBInstanceIdentifier': dBInstanceIdentifier,
      if (isClusterWriter != null) 'IsClusterWriter': isClusterWriter,
      if (promotionTier != null) 'PromotionTier': promotionTier,
    };
  }
}

/// Sets the scaling configuration of an Amazon DocumentDB Serverless cluster.
///
/// @nodoc
class ServerlessV2ScalingConfiguration {
  /// The maximum number of Amazon DocumentDB capacity units (DCUs) for an
  /// instance in an Amazon DocumentDB Serverless cluster. You can specify DCU
  /// values in half-step increments, such as 32, 32.5, 33, and so on.
  final double? maxCapacity;

  /// The minimum number of Amazon DocumentDB capacity units (DCUs) for an
  /// instance in an Amazon DocumentDB Serverless cluster. You can specify DCU
  /// values in half-step increments, such as 8, 8.5, 9, and so on.
  final double? minCapacity;

  ServerlessV2ScalingConfiguration({
    this.maxCapacity,
    this.minCapacity,
  });

  Map<String, dynamic> toJson() {
    final maxCapacity = this.maxCapacity;
    final minCapacity = this.minCapacity;
    return {
      if (maxCapacity != null) 'MaxCapacity': _s.encodeJsonDouble(maxCapacity),
      if (minCapacity != null) 'MinCapacity': _s.encodeJsonDouble(minCapacity),
    };
  }

  Map<String, String> toQueryMap() {
    final maxCapacity = this.maxCapacity;
    final minCapacity = this.minCapacity;
    return {
      if (maxCapacity != null) 'MaxCapacity': maxCapacity.toString(),
      if (minCapacity != null) 'MinCapacity': minCapacity.toString(),
    };
  }
}

/// Detailed information about an individual parameter.
///
/// @nodoc
class Parameter {
  /// Specifies the valid range of values for the parameter.
  final String? allowedValues;

  /// Indicates when to apply parameter updates.
  final ApplyMethod? applyMethod;

  /// Specifies the engine-specific parameters type.
  final String? applyType;

  /// Specifies the valid data type for the parameter.
  final String? dataType;

  /// Provides a description of the parameter.
  final String? description;

  /// Indicates whether (<code>true</code>) or not (<code>false</code>) the
  /// parameter can be modified. Some parameters have security or operational
  /// implications that prevent them from being changed.
  final bool? isModifiable;

  /// The earliest engine version to which the parameter can apply.
  final String? minimumEngineVersion;

  /// Specifies the name of the parameter.
  final String? parameterName;

  /// Specifies the value of the parameter. Must be one or more of the cluster
  /// parameter's <code>AllowedValues</code> in CSV format:
  ///
  /// Valid values are:
  ///
  /// <ul>
  /// <li>
  /// <code>enabled</code>: The cluster accepts secure connections using TLS
  /// version 1.0 through 1.3.
  /// </li>
  /// <li>
  /// <code>disabled</code>: The cluster does not accept secure connections using
  /// TLS.
  /// </li>
  /// <li>
  /// <code>fips-140-3</code>: The cluster only accepts secure connections per the
  /// requirements of the Federal Information Processing Standards (FIPS)
  /// publication 140-3. Only supported starting with Amazon DocumentDB 5.0
  /// (engine version 3.0.3727) clusters in these regions: ca-central-1,
  /// us-west-2, us-east-1, us-east-2, us-gov-east-1, us-gov-west-1.
  /// </li>
  /// <li>
  /// <code>tls1.2+</code>: The cluster accepts secure connections using TLS
  /// version 1.2 and above. Only supported starting with Amazon DocumentDB 4.0
  /// (engine version 2.0.10980) and Amazon DocumentDB 5.0 (engine version
  /// 3.0.11051).
  /// </li>
  /// <li>
  /// <code>tls1.3+</code>: The cluster accepts secure connections using TLS
  /// version 1.3 and above. Only supported starting with Amazon DocumentDB 4.0
  /// (engine version 2.0.10980) and Amazon DocumentDB 5.0 (engine version
  /// 3.0.11051).
  /// </li>
  /// </ul>
  final String? parameterValue;

  /// Indicates the source of the parameter value.
  final String? source;

  Parameter({
    this.allowedValues,
    this.applyMethod,
    this.applyType,
    this.dataType,
    this.description,
    this.isModifiable,
    this.minimumEngineVersion,
    this.parameterName,
    this.parameterValue,
    this.source,
  });
  factory Parameter.fromXml(_s.XmlElement elem) {
    return Parameter(
      allowedValues: _s.extractXmlStringValue(elem, 'AllowedValues'),
      applyMethod: _s
          .extractXmlStringValue(elem, 'ApplyMethod')
          ?.let(ApplyMethod.fromString),
      applyType: _s.extractXmlStringValue(elem, 'ApplyType'),
      dataType: _s.extractXmlStringValue(elem, 'DataType'),
      description: _s.extractXmlStringValue(elem, 'Description'),
      isModifiable: _s.extractXmlBoolValue(elem, 'IsModifiable'),
      minimumEngineVersion:
          _s.extractXmlStringValue(elem, 'MinimumEngineVersion'),
      parameterName: _s.extractXmlStringValue(elem, 'ParameterName'),
      parameterValue: _s.extractXmlStringValue(elem, 'ParameterValue'),
      source: _s.extractXmlStringValue(elem, 'Source'),
    );
  }

  Map<String, dynamic> toJson() {
    final allowedValues = this.allowedValues;
    final applyMethod = this.applyMethod;
    final applyType = this.applyType;
    final dataType = this.dataType;
    final description = this.description;
    final isModifiable = this.isModifiable;
    final minimumEngineVersion = this.minimumEngineVersion;
    final parameterName = this.parameterName;
    final parameterValue = this.parameterValue;
    final source = this.source;
    return {
      if (allowedValues != null) 'AllowedValues': allowedValues,
      if (applyMethod != null) 'ApplyMethod': applyMethod.value,
      if (applyType != null) 'ApplyType': applyType,
      if (dataType != null) 'DataType': dataType,
      if (description != null) 'Description': description,
      if (isModifiable != null) 'IsModifiable': isModifiable,
      if (minimumEngineVersion != null)
        'MinimumEngineVersion': minimumEngineVersion,
      if (parameterName != null) 'ParameterName': parameterName,
      if (parameterValue != null) 'ParameterValue': parameterValue,
      if (source != null) 'Source': source,
    };
  }

  Map<String, String> toQueryMap() {
    final allowedValues = this.allowedValues;
    final applyMethod = this.applyMethod;
    final applyType = this.applyType;
    final dataType = this.dataType;
    final description = this.description;
    final isModifiable = this.isModifiable;
    final minimumEngineVersion = this.minimumEngineVersion;
    final parameterName = this.parameterName;
    final parameterValue = this.parameterValue;
    final source = this.source;
    return {
      if (allowedValues != null) 'AllowedValues': allowedValues,
      if (applyMethod != null) 'ApplyMethod': applyMethod.value,
      if (applyType != null) 'ApplyType': applyType,
      if (dataType != null) 'DataType': dataType,
      if (description != null) 'Description': description,
      if (isModifiable != null) 'IsModifiable': isModifiable.toString(),
      if (minimumEngineVersion != null)
        'MinimumEngineVersion': minimumEngineVersion,
      if (parameterName != null) 'ParameterName': parameterName,
      if (parameterValue != null) 'ParameterValue': parameterValue,
      if (source != null) 'Source': source,
    };
  }
}

/// @nodoc
class ApplyMethod {
  static const immediate = ApplyMethod._('immediate');
  static const pendingReboot = ApplyMethod._('pending-reboot');

  final String value;

  const ApplyMethod._(this.value);

  static const values = [immediate, pendingReboot];

  static ApplyMethod fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ApplyMethod._(value));

  @override
  bool operator ==(other) => other is ApplyMethod && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Detailed information about an event to which you have subscribed.
///
/// @nodoc
class EventSubscription {
  /// The Amazon DocumentDB event notification subscription ID.
  final String? custSubscriptionId;

  /// The Amazon Web Services customer account that is associated with the Amazon
  /// DocumentDB event notification subscription.
  final String? customerAwsId;

  /// A Boolean value indicating whether the subscription is enabled. A value of
  /// <code>true</code> indicates that the subscription is enabled.
  final bool? enabled;

  /// A list of event categories for the Amazon DocumentDB event notification
  /// subscription.
  final List<String>? eventCategoriesList;

  /// The Amazon Resource Name (ARN) for the event subscription.
  final String? eventSubscriptionArn;

  /// The topic ARN of the Amazon DocumentDB event notification subscription.
  final String? snsTopicArn;

  /// A list of source IDs for the Amazon DocumentDB event notification
  /// subscription.
  final List<String>? sourceIdsList;

  /// The source type for the Amazon DocumentDB event notification subscription.
  final String? sourceType;

  /// The status of the Amazon DocumentDB event notification subscription.
  ///
  /// Constraints:
  ///
  /// Can be one of the following: <code>creating</code>, <code>modifying</code>,
  /// <code>deleting</code>, <code>active</code>, <code>no-permission</code>,
  /// <code>topic-not-exist</code>
  ///
  /// The <code>no-permission</code> status indicates that Amazon DocumentDB no
  /// longer has permission to post to the SNS topic. The
  /// <code>topic-not-exist</code> status indicates that the topic was deleted
  /// after the subscription was created.
  final String? status;

  /// The time at which the Amazon DocumentDB event notification subscription was
  /// created.
  final String? subscriptionCreationTime;

  EventSubscription({
    this.custSubscriptionId,
    this.customerAwsId,
    this.enabled,
    this.eventCategoriesList,
    this.eventSubscriptionArn,
    this.snsTopicArn,
    this.sourceIdsList,
    this.sourceType,
    this.status,
    this.subscriptionCreationTime,
  });
  factory EventSubscription.fromXml(_s.XmlElement elem) {
    return EventSubscription(
      custSubscriptionId: _s.extractXmlStringValue(elem, 'CustSubscriptionId'),
      customerAwsId: _s.extractXmlStringValue(elem, 'CustomerAwsId'),
      enabled: _s.extractXmlBoolValue(elem, 'Enabled'),
      eventCategoriesList: _s
          .extractXmlChild(elem, 'EventCategoriesList')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'EventCategory')),
      eventSubscriptionArn:
          _s.extractXmlStringValue(elem, 'EventSubscriptionArn'),
      snsTopicArn: _s.extractXmlStringValue(elem, 'SnsTopicArn'),
      sourceIdsList: _s
          .extractXmlChild(elem, 'SourceIdsList')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'SourceId')),
      sourceType: _s.extractXmlStringValue(elem, 'SourceType'),
      status: _s.extractXmlStringValue(elem, 'Status'),
      subscriptionCreationTime:
          _s.extractXmlStringValue(elem, 'SubscriptionCreationTime'),
    );
  }

  Map<String, dynamic> toJson() {
    final custSubscriptionId = this.custSubscriptionId;
    final customerAwsId = this.customerAwsId;
    final enabled = this.enabled;
    final eventCategoriesList = this.eventCategoriesList;
    final eventSubscriptionArn = this.eventSubscriptionArn;
    final snsTopicArn = this.snsTopicArn;
    final sourceIdsList = this.sourceIdsList;
    final sourceType = this.sourceType;
    final status = this.status;
    final subscriptionCreationTime = this.subscriptionCreationTime;
    return {
      if (custSubscriptionId != null) 'CustSubscriptionId': custSubscriptionId,
      if (customerAwsId != null) 'CustomerAwsId': customerAwsId,
      if (enabled != null) 'Enabled': enabled,
      if (eventCategoriesList != null)
        'EventCategoriesList': eventCategoriesList,
      if (eventSubscriptionArn != null)
        'EventSubscriptionArn': eventSubscriptionArn,
      if (snsTopicArn != null) 'SnsTopicArn': snsTopicArn,
      if (sourceIdsList != null) 'SourceIdsList': sourceIdsList,
      if (sourceType != null) 'SourceType': sourceType,
      if (status != null) 'Status': status,
      if (subscriptionCreationTime != null)
        'SubscriptionCreationTime': subscriptionCreationTime,
    };
  }
}

/// Detailed information about an instance.
///
/// @nodoc
class DBInstance {
  /// Does not apply. This parameter does not apply to Amazon DocumentDB. Amazon
  /// DocumentDB does not perform minor version upgrades regardless of the value
  /// set.
  final bool? autoMinorVersionUpgrade;

  /// Specifies the name of the Availability Zone that the instance is located in.
  final String? availabilityZone;

  /// Specifies the number of days for which automatic snapshots are retained.
  final int? backupRetentionPeriod;

  /// The identifier of the CA certificate for this DB instance.
  final String? cACertificateIdentifier;

  /// The details of the DB instance's server certificate.
  final CertificateDetails? certificateDetails;

  /// A value that indicates whether to copy tags from the DB instance to
  /// snapshots of the DB instance. By default, tags are not copied.
  final bool? copyTagsToSnapshot;

  /// Contains the name of the cluster that the instance is a member of if the
  /// instance is a member of a cluster.
  final String? dBClusterIdentifier;

  /// The Amazon Resource Name (ARN) for the instance.
  final String? dBInstanceArn;

  /// Contains the name of the compute and memory capacity class of the instance.
  final String? dBInstanceClass;

  /// Contains a user-provided database identifier. This identifier is the unique
  /// key that identifies an instance.
  final String? dBInstanceIdentifier;

  /// Specifies the current state of this database.
  final String? dBInstanceStatus;

  /// Specifies information on the subnet group that is associated with the
  /// instance, including the name, description, and subnets in the subnet group.
  final DBSubnetGroup? dBSubnetGroup;

  /// The Amazon Web Services Region-unique, immutable identifier for the
  /// instance. This identifier is found in CloudTrail log entries whenever the
  /// KMS key for the instance is accessed.
  final String? dbiResourceId;

  /// A list of log types that this instance is configured to export to CloudWatch
  /// Logs.
  final List<String>? enabledCloudwatchLogsExports;

  /// Specifies the connection endpoint.
  final Endpoint? endpoint;

  /// Provides the name of the database engine to be used for this instance.
  final String? engine;

  /// Indicates the database engine version.
  final String? engineVersion;

  /// Provides the date and time that the instance was created.
  final DateTime? instanceCreateTime;

  /// If <code>StorageEncrypted</code> is <code>true</code>, the KMS key
  /// identifier for the encrypted instance.
  final String? kmsKeyId;

  /// Specifies the latest time to which a database can be restored with
  /// point-in-time restore.
  final DateTime? latestRestorableTime;

  /// Specifies that changes to the instance are pending. This element is included
  /// only when changes are pending. Specific changes are identified by
  /// subelements.
  final PendingModifiedValues? pendingModifiedValues;

  /// Set to <code>true</code> if Amazon RDS Performance Insights is enabled for
  /// the DB instance, and otherwise <code>false</code>.
  final bool? performanceInsightsEnabled;

  /// The KMS key identifier for encryption of Performance Insights data. The KMS
  /// key ID is the Amazon Resource Name (ARN), KMS key identifier, or the KMS key
  /// alias for the KMS encryption key.
  final String? performanceInsightsKMSKeyId;

  /// Specifies the daily time range during which automated backups are created if
  /// automated backups are enabled, as determined by the
  /// <code>BackupRetentionPeriod</code>.
  final String? preferredBackupWindow;

  /// Specifies the weekly time range during which system maintenance can occur,
  /// in Universal Coordinated Time (UTC).
  final String? preferredMaintenanceWindow;

  /// A value that specifies the order in which an Amazon DocumentDB replica is
  /// promoted to the primary instance after a failure of the existing primary
  /// instance.
  final int? promotionTier;

  /// Not supported. Amazon DocumentDB does not currently support public
  /// endpoints. The value of <code>PubliclyAccessible</code> is always
  /// <code>false</code>.
  final bool? publiclyAccessible;

  /// The status of a read replica. If the instance is not a read replica, this is
  /// blank.
  final List<DBInstanceStatusInfo>? statusInfos;

  /// Specifies whether or not the instance is encrypted.
  final bool? storageEncrypted;

  /// Provides a list of VPC security group elements that the instance belongs to.
  final List<VpcSecurityGroupMembership>? vpcSecurityGroups;

  DBInstance({
    this.autoMinorVersionUpgrade,
    this.availabilityZone,
    this.backupRetentionPeriod,
    this.cACertificateIdentifier,
    this.certificateDetails,
    this.copyTagsToSnapshot,
    this.dBClusterIdentifier,
    this.dBInstanceArn,
    this.dBInstanceClass,
    this.dBInstanceIdentifier,
    this.dBInstanceStatus,
    this.dBSubnetGroup,
    this.dbiResourceId,
    this.enabledCloudwatchLogsExports,
    this.endpoint,
    this.engine,
    this.engineVersion,
    this.instanceCreateTime,
    this.kmsKeyId,
    this.latestRestorableTime,
    this.pendingModifiedValues,
    this.performanceInsightsEnabled,
    this.performanceInsightsKMSKeyId,
    this.preferredBackupWindow,
    this.preferredMaintenanceWindow,
    this.promotionTier,
    this.publiclyAccessible,
    this.statusInfos,
    this.storageEncrypted,
    this.vpcSecurityGroups,
  });
  factory DBInstance.fromXml(_s.XmlElement elem) {
    return DBInstance(
      autoMinorVersionUpgrade:
          _s.extractXmlBoolValue(elem, 'AutoMinorVersionUpgrade'),
      availabilityZone: _s.extractXmlStringValue(elem, 'AvailabilityZone'),
      backupRetentionPeriod:
          _s.extractXmlIntValue(elem, 'BackupRetentionPeriod'),
      cACertificateIdentifier:
          _s.extractXmlStringValue(elem, 'CACertificateIdentifier'),
      certificateDetails: _s
          .extractXmlChild(elem, 'CertificateDetails')
          ?.let(CertificateDetails.fromXml),
      copyTagsToSnapshot: _s.extractXmlBoolValue(elem, 'CopyTagsToSnapshot'),
      dBClusterIdentifier:
          _s.extractXmlStringValue(elem, 'DBClusterIdentifier'),
      dBInstanceArn: _s.extractXmlStringValue(elem, 'DBInstanceArn'),
      dBInstanceClass: _s.extractXmlStringValue(elem, 'DBInstanceClass'),
      dBInstanceIdentifier:
          _s.extractXmlStringValue(elem, 'DBInstanceIdentifier'),
      dBInstanceStatus: _s.extractXmlStringValue(elem, 'DBInstanceStatus'),
      dBSubnetGroup:
          _s.extractXmlChild(elem, 'DBSubnetGroup')?.let(DBSubnetGroup.fromXml),
      dbiResourceId: _s.extractXmlStringValue(elem, 'DbiResourceId'),
      enabledCloudwatchLogsExports: _s
          .extractXmlChild(elem, 'EnabledCloudwatchLogsExports')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
      endpoint: _s.extractXmlChild(elem, 'Endpoint')?.let(Endpoint.fromXml),
      engine: _s.extractXmlStringValue(elem, 'Engine'),
      engineVersion: _s.extractXmlStringValue(elem, 'EngineVersion'),
      instanceCreateTime:
          _s.extractXmlDateTimeValue(elem, 'InstanceCreateTime'),
      kmsKeyId: _s.extractXmlStringValue(elem, 'KmsKeyId'),
      latestRestorableTime:
          _s.extractXmlDateTimeValue(elem, 'LatestRestorableTime'),
      pendingModifiedValues: _s
          .extractXmlChild(elem, 'PendingModifiedValues')
          ?.let(PendingModifiedValues.fromXml),
      performanceInsightsEnabled:
          _s.extractXmlBoolValue(elem, 'PerformanceInsightsEnabled'),
      performanceInsightsKMSKeyId:
          _s.extractXmlStringValue(elem, 'PerformanceInsightsKMSKeyId'),
      preferredBackupWindow:
          _s.extractXmlStringValue(elem, 'PreferredBackupWindow'),
      preferredMaintenanceWindow:
          _s.extractXmlStringValue(elem, 'PreferredMaintenanceWindow'),
      promotionTier: _s.extractXmlIntValue(elem, 'PromotionTier'),
      publiclyAccessible: _s.extractXmlBoolValue(elem, 'PubliclyAccessible'),
      statusInfos: _s.extractXmlChild(elem, 'StatusInfos')?.let((elem) => elem
          .findElements('DBInstanceStatusInfo')
          .map(DBInstanceStatusInfo.fromXml)
          .toList()),
      storageEncrypted: _s.extractXmlBoolValue(elem, 'StorageEncrypted'),
      vpcSecurityGroups: _s.extractXmlChild(elem, 'VpcSecurityGroups')?.let(
          (elem) => elem
              .findElements('VpcSecurityGroupMembership')
              .map(VpcSecurityGroupMembership.fromXml)
              .toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final autoMinorVersionUpgrade = this.autoMinorVersionUpgrade;
    final availabilityZone = this.availabilityZone;
    final backupRetentionPeriod = this.backupRetentionPeriod;
    final cACertificateIdentifier = this.cACertificateIdentifier;
    final certificateDetails = this.certificateDetails;
    final copyTagsToSnapshot = this.copyTagsToSnapshot;
    final dBClusterIdentifier = this.dBClusterIdentifier;
    final dBInstanceArn = this.dBInstanceArn;
    final dBInstanceClass = this.dBInstanceClass;
    final dBInstanceIdentifier = this.dBInstanceIdentifier;
    final dBInstanceStatus = this.dBInstanceStatus;
    final dBSubnetGroup = this.dBSubnetGroup;
    final dbiResourceId = this.dbiResourceId;
    final enabledCloudwatchLogsExports = this.enabledCloudwatchLogsExports;
    final endpoint = this.endpoint;
    final engine = this.engine;
    final engineVersion = this.engineVersion;
    final instanceCreateTime = this.instanceCreateTime;
    final kmsKeyId = this.kmsKeyId;
    final latestRestorableTime = this.latestRestorableTime;
    final pendingModifiedValues = this.pendingModifiedValues;
    final performanceInsightsEnabled = this.performanceInsightsEnabled;
    final performanceInsightsKMSKeyId = this.performanceInsightsKMSKeyId;
    final preferredBackupWindow = this.preferredBackupWindow;
    final preferredMaintenanceWindow = this.preferredMaintenanceWindow;
    final promotionTier = this.promotionTier;
    final publiclyAccessible = this.publiclyAccessible;
    final statusInfos = this.statusInfos;
    final storageEncrypted = this.storageEncrypted;
    final vpcSecurityGroups = this.vpcSecurityGroups;
    return {
      if (autoMinorVersionUpgrade != null)
        'AutoMinorVersionUpgrade': autoMinorVersionUpgrade,
      if (availabilityZone != null) 'AvailabilityZone': availabilityZone,
      if (backupRetentionPeriod != null)
        'BackupRetentionPeriod': backupRetentionPeriod,
      if (cACertificateIdentifier != null)
        'CACertificateIdentifier': cACertificateIdentifier,
      if (certificateDetails != null) 'CertificateDetails': certificateDetails,
      if (copyTagsToSnapshot != null) 'CopyTagsToSnapshot': copyTagsToSnapshot,
      if (dBClusterIdentifier != null)
        'DBClusterIdentifier': dBClusterIdentifier,
      if (dBInstanceArn != null) 'DBInstanceArn': dBInstanceArn,
      if (dBInstanceClass != null) 'DBInstanceClass': dBInstanceClass,
      if (dBInstanceIdentifier != null)
        'DBInstanceIdentifier': dBInstanceIdentifier,
      if (dBInstanceStatus != null) 'DBInstanceStatus': dBInstanceStatus,
      if (dBSubnetGroup != null) 'DBSubnetGroup': dBSubnetGroup,
      if (dbiResourceId != null) 'DbiResourceId': dbiResourceId,
      if (enabledCloudwatchLogsExports != null)
        'EnabledCloudwatchLogsExports': enabledCloudwatchLogsExports,
      if (endpoint != null) 'Endpoint': endpoint,
      if (engine != null) 'Engine': engine,
      if (engineVersion != null) 'EngineVersion': engineVersion,
      if (instanceCreateTime != null)
        'InstanceCreateTime': iso8601ToJson(instanceCreateTime),
      if (kmsKeyId != null) 'KmsKeyId': kmsKeyId,
      if (latestRestorableTime != null)
        'LatestRestorableTime': iso8601ToJson(latestRestorableTime),
      if (pendingModifiedValues != null)
        'PendingModifiedValues': pendingModifiedValues,
      if (performanceInsightsEnabled != null)
        'PerformanceInsightsEnabled': performanceInsightsEnabled,
      if (performanceInsightsKMSKeyId != null)
        'PerformanceInsightsKMSKeyId': performanceInsightsKMSKeyId,
      if (preferredBackupWindow != null)
        'PreferredBackupWindow': preferredBackupWindow,
      if (preferredMaintenanceWindow != null)
        'PreferredMaintenanceWindow': preferredMaintenanceWindow,
      if (promotionTier != null) 'PromotionTier': promotionTier,
      if (publiclyAccessible != null) 'PubliclyAccessible': publiclyAccessible,
      if (statusInfos != null) 'StatusInfos': statusInfos,
      if (storageEncrypted != null) 'StorageEncrypted': storageEncrypted,
      if (vpcSecurityGroups != null) 'VpcSecurityGroups': vpcSecurityGroups,
    };
  }
}

/// Network information for accessing a cluster or instance. Client programs
/// must specify a valid endpoint to access these Amazon DocumentDB resources.
///
/// @nodoc
class Endpoint {
  /// Specifies the DNS address of the instance.
  final String? address;

  /// Specifies the ID that Amazon Route 53 assigns when you create a hosted zone.
  final String? hostedZoneId;

  /// Specifies the port that the database engine is listening on.
  final int? port;

  Endpoint({
    this.address,
    this.hostedZoneId,
    this.port,
  });
  factory Endpoint.fromXml(_s.XmlElement elem) {
    return Endpoint(
      address: _s.extractXmlStringValue(elem, 'Address'),
      hostedZoneId: _s.extractXmlStringValue(elem, 'HostedZoneId'),
      port: _s.extractXmlIntValue(elem, 'Port'),
    );
  }

  Map<String, dynamic> toJson() {
    final address = this.address;
    final hostedZoneId = this.hostedZoneId;
    final port = this.port;
    return {
      if (address != null) 'Address': address,
      if (hostedZoneId != null) 'HostedZoneId': hostedZoneId,
      if (port != null) 'Port': port,
    };
  }
}

/// Detailed information about a subnet group.
///
/// @nodoc
class DBSubnetGroup {
  /// The Amazon Resource Name (ARN) for the DB subnet group.
  final String? dBSubnetGroupArn;

  /// Provides the description of the subnet group.
  final String? dBSubnetGroupDescription;

  /// The name of the subnet group.
  final String? dBSubnetGroupName;

  /// Provides the status of the subnet group.
  final String? subnetGroupStatus;

  /// Detailed information about one or more subnets within a subnet group.
  final List<Subnet>? subnets;

  /// The network type of the DB subnet group.
  ///
  /// Valid Values: <code>IPV4</code> | <code>DUAL</code>
  ///
  /// A <code>DBSubnetGroup</code> can support only the IPv4 protocol or the IPv4
  /// and the IPv6 protocols (DUAL).
  final List<String>? supportedNetworkTypes;

  /// Provides the virtual private cloud (VPC) ID of the subnet group.
  final String? vpcId;

  DBSubnetGroup({
    this.dBSubnetGroupArn,
    this.dBSubnetGroupDescription,
    this.dBSubnetGroupName,
    this.subnetGroupStatus,
    this.subnets,
    this.supportedNetworkTypes,
    this.vpcId,
  });
  factory DBSubnetGroup.fromXml(_s.XmlElement elem) {
    return DBSubnetGroup(
      dBSubnetGroupArn: _s.extractXmlStringValue(elem, 'DBSubnetGroupArn'),
      dBSubnetGroupDescription:
          _s.extractXmlStringValue(elem, 'DBSubnetGroupDescription'),
      dBSubnetGroupName: _s.extractXmlStringValue(elem, 'DBSubnetGroupName'),
      subnetGroupStatus: _s.extractXmlStringValue(elem, 'SubnetGroupStatus'),
      subnets: _s.extractXmlChild(elem, 'Subnets')?.let(
          (elem) => elem.findElements('Subnet').map(Subnet.fromXml).toList()),
      supportedNetworkTypes: _s
          .extractXmlChild(elem, 'SupportedNetworkTypes')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
      vpcId: _s.extractXmlStringValue(elem, 'VpcId'),
    );
  }

  Map<String, dynamic> toJson() {
    final dBSubnetGroupArn = this.dBSubnetGroupArn;
    final dBSubnetGroupDescription = this.dBSubnetGroupDescription;
    final dBSubnetGroupName = this.dBSubnetGroupName;
    final subnetGroupStatus = this.subnetGroupStatus;
    final subnets = this.subnets;
    final supportedNetworkTypes = this.supportedNetworkTypes;
    final vpcId = this.vpcId;
    return {
      if (dBSubnetGroupArn != null) 'DBSubnetGroupArn': dBSubnetGroupArn,
      if (dBSubnetGroupDescription != null)
        'DBSubnetGroupDescription': dBSubnetGroupDescription,
      if (dBSubnetGroupName != null) 'DBSubnetGroupName': dBSubnetGroupName,
      if (subnetGroupStatus != null) 'SubnetGroupStatus': subnetGroupStatus,
      if (subnets != null) 'Subnets': subnets,
      if (supportedNetworkTypes != null)
        'SupportedNetworkTypes': supportedNetworkTypes,
      if (vpcId != null) 'VpcId': vpcId,
    };
  }
}

/// One or more modified settings for an instance. These modified settings have
/// been requested, but haven't been applied yet.
///
/// @nodoc
class PendingModifiedValues {
  /// Contains the new <code>AllocatedStorage</code> size for then instance that
  /// will be applied or is currently being applied.
  final int? allocatedStorage;

  /// Specifies the pending number of days for which automated backups are
  /// retained.
  final int? backupRetentionPeriod;

  /// Specifies the identifier of the certificate authority (CA) certificate for
  /// the DB instance.
  final String? cACertificateIdentifier;

  /// Contains the new <code>DBInstanceClass</code> for the instance that will be
  /// applied or is currently being applied.
  final String? dBInstanceClass;

  /// Contains the new <code>DBInstanceIdentifier</code> for the instance that
  /// will be applied or is currently being applied.
  final String? dBInstanceIdentifier;

  /// The new subnet group for the instance.
  final String? dBSubnetGroupName;

  /// Indicates the database engine version.
  final String? engineVersion;

  /// Specifies the new Provisioned IOPS value for the instance that will be
  /// applied or is currently being applied.
  final int? iops;

  /// The license model for the instance.
  ///
  /// Valid values: <code>license-included</code>,
  /// <code>bring-your-own-license</code>, <code>general-public-license</code>
  final String? licenseModel;

  /// Contains the pending or currently in-progress change of the master
  /// credentials for the instance.
  final String? masterUserPassword;

  /// Indicates that the Single-AZ instance is to change to a Multi-AZ deployment.
  final bool? multiAZ;

  /// A list of the log types whose configuration is still pending. These log
  /// types are in the process of being activated or deactivated.
  final PendingCloudwatchLogsExports? pendingCloudwatchLogsExports;

  /// Specifies the pending port for the instance.
  final int? port;

  /// Specifies the storage type to be associated with the instance.
  final String? storageType;

  PendingModifiedValues({
    this.allocatedStorage,
    this.backupRetentionPeriod,
    this.cACertificateIdentifier,
    this.dBInstanceClass,
    this.dBInstanceIdentifier,
    this.dBSubnetGroupName,
    this.engineVersion,
    this.iops,
    this.licenseModel,
    this.masterUserPassword,
    this.multiAZ,
    this.pendingCloudwatchLogsExports,
    this.port,
    this.storageType,
  });
  factory PendingModifiedValues.fromXml(_s.XmlElement elem) {
    return PendingModifiedValues(
      allocatedStorage: _s.extractXmlIntValue(elem, 'AllocatedStorage'),
      backupRetentionPeriod:
          _s.extractXmlIntValue(elem, 'BackupRetentionPeriod'),
      cACertificateIdentifier:
          _s.extractXmlStringValue(elem, 'CACertificateIdentifier'),
      dBInstanceClass: _s.extractXmlStringValue(elem, 'DBInstanceClass'),
      dBInstanceIdentifier:
          _s.extractXmlStringValue(elem, 'DBInstanceIdentifier'),
      dBSubnetGroupName: _s.extractXmlStringValue(elem, 'DBSubnetGroupName'),
      engineVersion: _s.extractXmlStringValue(elem, 'EngineVersion'),
      iops: _s.extractXmlIntValue(elem, 'Iops'),
      licenseModel: _s.extractXmlStringValue(elem, 'LicenseModel'),
      masterUserPassword: _s.extractXmlStringValue(elem, 'MasterUserPassword'),
      multiAZ: _s.extractXmlBoolValue(elem, 'MultiAZ'),
      pendingCloudwatchLogsExports: _s
          .extractXmlChild(elem, 'PendingCloudwatchLogsExports')
          ?.let(PendingCloudwatchLogsExports.fromXml),
      port: _s.extractXmlIntValue(elem, 'Port'),
      storageType: _s.extractXmlStringValue(elem, 'StorageType'),
    );
  }

  Map<String, dynamic> toJson() {
    final allocatedStorage = this.allocatedStorage;
    final backupRetentionPeriod = this.backupRetentionPeriod;
    final cACertificateIdentifier = this.cACertificateIdentifier;
    final dBInstanceClass = this.dBInstanceClass;
    final dBInstanceIdentifier = this.dBInstanceIdentifier;
    final dBSubnetGroupName = this.dBSubnetGroupName;
    final engineVersion = this.engineVersion;
    final iops = this.iops;
    final licenseModel = this.licenseModel;
    final masterUserPassword = this.masterUserPassword;
    final multiAZ = this.multiAZ;
    final pendingCloudwatchLogsExports = this.pendingCloudwatchLogsExports;
    final port = this.port;
    final storageType = this.storageType;
    return {
      if (allocatedStorage != null) 'AllocatedStorage': allocatedStorage,
      if (backupRetentionPeriod != null)
        'BackupRetentionPeriod': backupRetentionPeriod,
      if (cACertificateIdentifier != null)
        'CACertificateIdentifier': cACertificateIdentifier,
      if (dBInstanceClass != null) 'DBInstanceClass': dBInstanceClass,
      if (dBInstanceIdentifier != null)
        'DBInstanceIdentifier': dBInstanceIdentifier,
      if (dBSubnetGroupName != null) 'DBSubnetGroupName': dBSubnetGroupName,
      if (engineVersion != null) 'EngineVersion': engineVersion,
      if (iops != null) 'Iops': iops,
      if (licenseModel != null) 'LicenseModel': licenseModel,
      if (masterUserPassword != null) 'MasterUserPassword': masterUserPassword,
      if (multiAZ != null) 'MultiAZ': multiAZ,
      if (pendingCloudwatchLogsExports != null)
        'PendingCloudwatchLogsExports': pendingCloudwatchLogsExports,
      if (port != null) 'Port': port,
      if (storageType != null) 'StorageType': storageType,
    };
  }
}

/// Returns the details of the DB instance’s server certificate.
///
/// For more information, see <a
/// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/ca_cert_rotation.html">Updating
/// Your Amazon DocumentDB TLS Certificates</a> and <a
/// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/security.encryption.ssl.html">
/// Encrypting Data in Transit</a> in the <i>Amazon DocumentDB Developer
/// Guide</i>.
///
/// @nodoc
class CertificateDetails {
  /// The CA identifier of the CA certificate used for the DB instance's server
  /// certificate.
  final String? cAIdentifier;

  /// The expiration date of the DB instance’s server certificate.
  final DateTime? validTill;

  CertificateDetails({
    this.cAIdentifier,
    this.validTill,
  });
  factory CertificateDetails.fromXml(_s.XmlElement elem) {
    return CertificateDetails(
      cAIdentifier: _s.extractXmlStringValue(elem, 'CAIdentifier'),
      validTill: _s.extractXmlDateTimeValue(elem, 'ValidTill'),
    );
  }

  Map<String, dynamic> toJson() {
    final cAIdentifier = this.cAIdentifier;
    final validTill = this.validTill;
    return {
      if (cAIdentifier != null) 'CAIdentifier': cAIdentifier,
      if (validTill != null) 'ValidTill': iso8601ToJson(validTill),
    };
  }
}

/// Provides a list of status information for an instance.
///
/// @nodoc
class DBInstanceStatusInfo {
  /// Details of the error if there is an error for the instance. If the instance
  /// is not in an error state, this value is blank.
  final String? message;

  /// A Boolean value that is <code>true</code> if the instance is operating
  /// normally, or <code>false</code> if the instance is in an error state.
  final bool? normal;

  /// Status of the instance. For a <code>StatusType</code> of read replica, the
  /// values can be <code>replicating</code>, error, <code>stopped</code>, or
  /// <code>terminated</code>.
  final String? status;

  /// This value is currently "<code>read replication</code>."
  final String? statusType;

  DBInstanceStatusInfo({
    this.message,
    this.normal,
    this.status,
    this.statusType,
  });
  factory DBInstanceStatusInfo.fromXml(_s.XmlElement elem) {
    return DBInstanceStatusInfo(
      message: _s.extractXmlStringValue(elem, 'Message'),
      normal: _s.extractXmlBoolValue(elem, 'Normal'),
      status: _s.extractXmlStringValue(elem, 'Status'),
      statusType: _s.extractXmlStringValue(elem, 'StatusType'),
    );
  }

  Map<String, dynamic> toJson() {
    final message = this.message;
    final normal = this.normal;
    final status = this.status;
    final statusType = this.statusType;
    return {
      if (message != null) 'Message': message,
      if (normal != null) 'Normal': normal,
      if (status != null) 'Status': status,
      if (statusType != null) 'StatusType': statusType,
    };
  }
}

/// A list of the log types whose configuration is still pending. These log
/// types are in the process of being activated or deactivated.
///
/// @nodoc
class PendingCloudwatchLogsExports {
  /// Log types that are in the process of being enabled. After they are enabled,
  /// these log types are exported to Amazon CloudWatch Logs.
  final List<String>? logTypesToDisable;

  /// Log types that are in the process of being deactivated. After they are
  /// deactivated, these log types aren't exported to CloudWatch Logs.
  final List<String>? logTypesToEnable;

  PendingCloudwatchLogsExports({
    this.logTypesToDisable,
    this.logTypesToEnable,
  });
  factory PendingCloudwatchLogsExports.fromXml(_s.XmlElement elem) {
    return PendingCloudwatchLogsExports(
      logTypesToDisable: _s
          .extractXmlChild(elem, 'LogTypesToDisable')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
      logTypesToEnable: _s
          .extractXmlChild(elem, 'LogTypesToEnable')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
    );
  }

  Map<String, dynamic> toJson() {
    final logTypesToDisable = this.logTypesToDisable;
    final logTypesToEnable = this.logTypesToEnable;
    return {
      if (logTypesToDisable != null) 'LogTypesToDisable': logTypesToDisable,
      if (logTypesToEnable != null) 'LogTypesToEnable': logTypesToEnable,
    };
  }
}

/// Detailed information about a subnet.
///
/// @nodoc
class Subnet {
  /// Specifies the Availability Zone for the subnet.
  final AvailabilityZone? subnetAvailabilityZone;

  /// Specifies the identifier of the subnet.
  final String? subnetIdentifier;

  /// Specifies the status of the subnet.
  final String? subnetStatus;

  Subnet({
    this.subnetAvailabilityZone,
    this.subnetIdentifier,
    this.subnetStatus,
  });
  factory Subnet.fromXml(_s.XmlElement elem) {
    return Subnet(
      subnetAvailabilityZone: _s
          .extractXmlChild(elem, 'SubnetAvailabilityZone')
          ?.let(AvailabilityZone.fromXml),
      subnetIdentifier: _s.extractXmlStringValue(elem, 'SubnetIdentifier'),
      subnetStatus: _s.extractXmlStringValue(elem, 'SubnetStatus'),
    );
  }

  Map<String, dynamic> toJson() {
    final subnetAvailabilityZone = this.subnetAvailabilityZone;
    final subnetIdentifier = this.subnetIdentifier;
    final subnetStatus = this.subnetStatus;
    return {
      if (subnetAvailabilityZone != null)
        'SubnetAvailabilityZone': subnetAvailabilityZone,
      if (subnetIdentifier != null) 'SubnetIdentifier': subnetIdentifier,
      if (subnetStatus != null) 'SubnetStatus': subnetStatus,
    };
  }
}

/// Information about an Availability Zone.
///
/// @nodoc
class AvailabilityZone {
  /// The name of the Availability Zone.
  final String? name;

  AvailabilityZone({
    this.name,
  });
  factory AvailabilityZone.fromXml(_s.XmlElement elem) {
    return AvailabilityZone(
      name: _s.extractXmlStringValue(elem, 'Name'),
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    return {
      if (name != null) 'Name': name,
    };
  }
}

/// Detailed information about the attributes that are associated with a cluster
/// snapshot.
///
/// @nodoc
class DBClusterSnapshotAttributesResult {
  /// The list of attributes and values for the cluster snapshot.
  final List<DBClusterSnapshotAttribute>? dBClusterSnapshotAttributes;

  /// The identifier of the cluster snapshot that the attributes apply to.
  final String? dBClusterSnapshotIdentifier;

  DBClusterSnapshotAttributesResult({
    this.dBClusterSnapshotAttributes,
    this.dBClusterSnapshotIdentifier,
  });
  factory DBClusterSnapshotAttributesResult.fromXml(_s.XmlElement elem) {
    return DBClusterSnapshotAttributesResult(
      dBClusterSnapshotAttributes: _s
          .extractXmlChild(elem, 'DBClusterSnapshotAttributes')
          ?.let((elem) => elem
              .findElements('DBClusterSnapshotAttribute')
              .map(DBClusterSnapshotAttribute.fromXml)
              .toList()),
      dBClusterSnapshotIdentifier:
          _s.extractXmlStringValue(elem, 'DBClusterSnapshotIdentifier'),
    );
  }

  Map<String, dynamic> toJson() {
    final dBClusterSnapshotAttributes = this.dBClusterSnapshotAttributes;
    final dBClusterSnapshotIdentifier = this.dBClusterSnapshotIdentifier;
    return {
      if (dBClusterSnapshotAttributes != null)
        'DBClusterSnapshotAttributes': dBClusterSnapshotAttributes,
      if (dBClusterSnapshotIdentifier != null)
        'DBClusterSnapshotIdentifier': dBClusterSnapshotIdentifier,
    };
  }
}

/// Contains the name and values of a manual cluster snapshot attribute.
///
/// Manual cluster snapshot attributes are used to authorize other Amazon Web
/// Services accounts to restore a manual cluster snapshot.
///
/// @nodoc
class DBClusterSnapshotAttribute {
  /// The name of the manual cluster snapshot attribute.
  ///
  /// The attribute named <code>restore</code> refers to the list of Amazon Web
  /// Services accounts that have permission to copy or restore the manual cluster
  /// snapshot.
  final String? attributeName;

  /// The values for the manual cluster snapshot attribute.
  ///
  /// If the <code>AttributeName</code> field is set to <code>restore</code>, then
  /// this element returns a list of IDs of the Amazon Web Services accounts that
  /// are authorized to copy or restore the manual cluster snapshot. If a value of
  /// <code>all</code> is in the list, then the manual cluster snapshot is public
  /// and available for any Amazon Web Services account to copy or restore.
  final List<String>? attributeValues;

  DBClusterSnapshotAttribute({
    this.attributeName,
    this.attributeValues,
  });
  factory DBClusterSnapshotAttribute.fromXml(_s.XmlElement elem) {
    return DBClusterSnapshotAttribute(
      attributeName: _s.extractXmlStringValue(elem, 'AttributeName'),
      attributeValues: _s.extractXmlChild(elem, 'AttributeValues')?.let(
          (elem) => _s.extractXmlStringListValues(elem, 'AttributeValue')),
    );
  }

  Map<String, dynamic> toJson() {
    final attributeName = this.attributeName;
    final attributeValues = this.attributeValues;
    return {
      if (attributeName != null) 'AttributeName': attributeName,
      if (attributeValues != null) 'AttributeValues': attributeValues,
    };
  }
}

/// The configuration setting for the log types to be enabled for export to
/// Amazon CloudWatch Logs for a specific instance or cluster.
///
/// The <code>EnableLogTypes</code> and <code>DisableLogTypes</code> arrays
/// determine which logs are exported (or not exported) to CloudWatch Logs. The
/// values within these arrays depend on the engine that is being used.
///
/// @nodoc
class CloudwatchLogsExportConfiguration {
  /// The list of log types to disable.
  final List<String>? disableLogTypes;

  /// The list of log types to enable.
  final List<String>? enableLogTypes;

  CloudwatchLogsExportConfiguration({
    this.disableLogTypes,
    this.enableLogTypes,
  });

  Map<String, dynamic> toJson() {
    final disableLogTypes = this.disableLogTypes;
    final enableLogTypes = this.enableLogTypes;
    return {
      if (disableLogTypes != null) 'DisableLogTypes': disableLogTypes,
      if (enableLogTypes != null) 'EnableLogTypes': enableLogTypes,
    };
  }

  Map<String, String> toQueryMap() {
    final disableLogTypes = this.disableLogTypes;
    final enableLogTypes = this.enableLogTypes;
    return {
      if (disableLogTypes != null)
        if (disableLogTypes.isEmpty)
          'DisableLogTypes': ''
        else
          for (var i1 = 0; i1 < disableLogTypes.length; i1++)
            'DisableLogTypes.member.${i1 + 1}': disableLogTypes[i1],
      if (enableLogTypes != null)
        if (enableLogTypes.isEmpty)
          'EnableLogTypes': ''
        else
          for (var i1 = 0; i1 < enableLogTypes.length; i1++)
            'EnableLogTypes.member.${i1 + 1}': enableLogTypes[i1],
    };
  }
}

/// A named set of filter values, used to return a more specific list of
/// results. You can use a filter to match a set of resources by specific
/// criteria, such as IDs.
///
/// Wildcards are not supported in filters.
///
/// @nodoc
class Filter {
  /// The name of the filter. Filter names are case sensitive.
  final String name;

  /// One or more filter values. Filter values are case sensitive.
  final List<String> values;

  Filter({
    required this.name,
    required this.values,
  });

  Map<String, dynamic> toJson() {
    final name = this.name;
    final values = this.values;
    return {
      'Name': name,
      'Values': values,
    };
  }

  Map<String, String> toQueryMap() {
    final name = this.name;
    final values = this.values;
    return {
      'Name': name,
      if (values.isEmpty)
        'Value': ''
      else
        for (var i1 = 0; i1 < values.length; i1++)
          'Value.Value.${i1 + 1}': values[i1],
    };
  }
}

/// Represents the output of <a>ApplyPendingMaintenanceAction</a>.
///
/// @nodoc
class ResourcePendingMaintenanceActions {
  /// A list that provides details about the pending maintenance actions for the
  /// resource.
  final List<PendingMaintenanceAction>? pendingMaintenanceActionDetails;

  /// The Amazon Resource Name (ARN) of the resource that has pending maintenance
  /// actions.
  final String? resourceIdentifier;

  ResourcePendingMaintenanceActions({
    this.pendingMaintenanceActionDetails,
    this.resourceIdentifier,
  });
  factory ResourcePendingMaintenanceActions.fromXml(_s.XmlElement elem) {
    return ResourcePendingMaintenanceActions(
      pendingMaintenanceActionDetails: _s
          .extractXmlChild(elem, 'PendingMaintenanceActionDetails')
          ?.let((elem) => elem
              .findElements('PendingMaintenanceAction')
              .map(PendingMaintenanceAction.fromXml)
              .toList()),
      resourceIdentifier: _s.extractXmlStringValue(elem, 'ResourceIdentifier'),
    );
  }

  Map<String, dynamic> toJson() {
    final pendingMaintenanceActionDetails =
        this.pendingMaintenanceActionDetails;
    final resourceIdentifier = this.resourceIdentifier;
    return {
      if (pendingMaintenanceActionDetails != null)
        'PendingMaintenanceActionDetails': pendingMaintenanceActionDetails,
      if (resourceIdentifier != null) 'ResourceIdentifier': resourceIdentifier,
    };
  }
}

/// Provides information about a pending maintenance action for a resource.
///
/// @nodoc
class PendingMaintenanceAction {
  /// The type of pending maintenance action that is available for the resource.
  final String? action;

  /// The date of the maintenance window when the action is applied. The
  /// maintenance action is applied to the resource during its first maintenance
  /// window after this date. If this date is specified, any
  /// <code>next-maintenance</code> opt-in requests are ignored.
  final DateTime? autoAppliedAfterDate;

  /// The effective date when the pending maintenance action is applied to the
  /// resource.
  final DateTime? currentApplyDate;

  /// A description providing more detail about the maintenance action.
  final String? description;

  /// The date when the maintenance action is automatically applied. The
  /// maintenance action is applied to the resource on this date regardless of the
  /// maintenance window for the resource. If this date is specified, any
  /// <code>immediate</code> opt-in requests are ignored.
  final DateTime? forcedApplyDate;

  /// Indicates the type of opt-in request that has been received for the
  /// resource.
  final String? optInStatus;

  PendingMaintenanceAction({
    this.action,
    this.autoAppliedAfterDate,
    this.currentApplyDate,
    this.description,
    this.forcedApplyDate,
    this.optInStatus,
  });
  factory PendingMaintenanceAction.fromXml(_s.XmlElement elem) {
    return PendingMaintenanceAction(
      action: _s.extractXmlStringValue(elem, 'Action'),
      autoAppliedAfterDate:
          _s.extractXmlDateTimeValue(elem, 'AutoAppliedAfterDate'),
      currentApplyDate: _s.extractXmlDateTimeValue(elem, 'CurrentApplyDate'),
      description: _s.extractXmlStringValue(elem, 'Description'),
      forcedApplyDate: _s.extractXmlDateTimeValue(elem, 'ForcedApplyDate'),
      optInStatus: _s.extractXmlStringValue(elem, 'OptInStatus'),
    );
  }

  Map<String, dynamic> toJson() {
    final action = this.action;
    final autoAppliedAfterDate = this.autoAppliedAfterDate;
    final currentApplyDate = this.currentApplyDate;
    final description = this.description;
    final forcedApplyDate = this.forcedApplyDate;
    final optInStatus = this.optInStatus;
    return {
      if (action != null) 'Action': action,
      if (autoAppliedAfterDate != null)
        'AutoAppliedAfterDate': iso8601ToJson(autoAppliedAfterDate),
      if (currentApplyDate != null)
        'CurrentApplyDate': iso8601ToJson(currentApplyDate),
      if (description != null) 'Description': description,
      if (forcedApplyDate != null)
        'ForcedApplyDate': iso8601ToJson(forcedApplyDate),
      if (optInStatus != null) 'OptInStatus': optInStatus,
    };
  }
}

/// The options that are available for an instance.
///
/// @nodoc
class OrderableDBInstanceOption {
  /// A list of Availability Zones for an instance.
  final List<AvailabilityZone>? availabilityZones;

  /// The instance class for an instance.
  final String? dBInstanceClass;

  /// The engine type of an instance.
  final String? engine;

  /// The engine version of an instance.
  final String? engineVersion;

  /// The license model for an instance.
  final String? licenseModel;

  /// The storage type to associate with the DB cluster
  final String? storageType;

  /// Indicates whether an instance is in a virtual private cloud (VPC).
  final bool? vpc;

  OrderableDBInstanceOption({
    this.availabilityZones,
    this.dBInstanceClass,
    this.engine,
    this.engineVersion,
    this.licenseModel,
    this.storageType,
    this.vpc,
  });
  factory OrderableDBInstanceOption.fromXml(_s.XmlElement elem) {
    return OrderableDBInstanceOption(
      availabilityZones: _s.extractXmlChild(elem, 'AvailabilityZones')?.let(
          (elem) => elem
              .findElements('AvailabilityZone')
              .map(AvailabilityZone.fromXml)
              .toList()),
      dBInstanceClass: _s.extractXmlStringValue(elem, 'DBInstanceClass'),
      engine: _s.extractXmlStringValue(elem, 'Engine'),
      engineVersion: _s.extractXmlStringValue(elem, 'EngineVersion'),
      licenseModel: _s.extractXmlStringValue(elem, 'LicenseModel'),
      storageType: _s.extractXmlStringValue(elem, 'StorageType'),
      vpc: _s.extractXmlBoolValue(elem, 'Vpc'),
    );
  }

  Map<String, dynamic> toJson() {
    final availabilityZones = this.availabilityZones;
    final dBInstanceClass = this.dBInstanceClass;
    final engine = this.engine;
    final engineVersion = this.engineVersion;
    final licenseModel = this.licenseModel;
    final storageType = this.storageType;
    final vpc = this.vpc;
    return {
      if (availabilityZones != null) 'AvailabilityZones': availabilityZones,
      if (dBInstanceClass != null) 'DBInstanceClass': dBInstanceClass,
      if (engine != null) 'Engine': engine,
      if (engineVersion != null) 'EngineVersion': engineVersion,
      if (licenseModel != null) 'LicenseModel': licenseModel,
      if (storageType != null) 'StorageType': storageType,
      if (vpc != null) 'Vpc': vpc,
    };
  }
}

/// Detailed information about an event.
///
/// @nodoc
class Event {
  /// Specifies the date and time of the event.
  final DateTime? date;

  /// Specifies the category for the event.
  final List<String>? eventCategories;

  /// Provides the text of this event.
  final String? message;

  /// The Amazon Resource Name (ARN) for the event.
  final String? sourceArn;

  /// Provides the identifier for the source of the event.
  final String? sourceIdentifier;

  /// Specifies the source type for this event.
  final SourceType? sourceType;

  Event({
    this.date,
    this.eventCategories,
    this.message,
    this.sourceArn,
    this.sourceIdentifier,
    this.sourceType,
  });
  factory Event.fromXml(_s.XmlElement elem) {
    return Event(
      date: _s.extractXmlDateTimeValue(elem, 'Date'),
      eventCategories: _s
          .extractXmlChild(elem, 'EventCategories')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'EventCategory')),
      message: _s.extractXmlStringValue(elem, 'Message'),
      sourceArn: _s.extractXmlStringValue(elem, 'SourceArn'),
      sourceIdentifier: _s.extractXmlStringValue(elem, 'SourceIdentifier'),
      sourceType: _s
          .extractXmlStringValue(elem, 'SourceType')
          ?.let(SourceType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final date = this.date;
    final eventCategories = this.eventCategories;
    final message = this.message;
    final sourceArn = this.sourceArn;
    final sourceIdentifier = this.sourceIdentifier;
    final sourceType = this.sourceType;
    return {
      if (date != null) 'Date': iso8601ToJson(date),
      if (eventCategories != null) 'EventCategories': eventCategories,
      if (message != null) 'Message': message,
      if (sourceArn != null) 'SourceArn': sourceArn,
      if (sourceIdentifier != null) 'SourceIdentifier': sourceIdentifier,
      if (sourceType != null) 'SourceType': sourceType.value,
    };
  }
}

/// @nodoc
class SourceType {
  static const dbInstance = SourceType._('db-instance');
  static const dbParameterGroup = SourceType._('db-parameter-group');
  static const dbSecurityGroup = SourceType._('db-security-group');
  static const dbSnapshot = SourceType._('db-snapshot');
  static const dbCluster = SourceType._('db-cluster');
  static const dbClusterSnapshot = SourceType._('db-cluster-snapshot');

  final String value;

  const SourceType._(this.value);

  static const values = [
    dbInstance,
    dbParameterGroup,
    dbSecurityGroup,
    dbSnapshot,
    dbCluster,
    dbClusterSnapshot
  ];

  static SourceType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => SourceType._(value));

  @override
  bool operator ==(other) => other is SourceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// An event source type, accompanied by one or more event category names.
///
/// @nodoc
class EventCategoriesMap {
  /// The event categories for the specified source type.
  final List<String>? eventCategories;

  /// The source type that the returned categories belong to.
  final String? sourceType;

  EventCategoriesMap({
    this.eventCategories,
    this.sourceType,
  });
  factory EventCategoriesMap.fromXml(_s.XmlElement elem) {
    return EventCategoriesMap(
      eventCategories: _s
          .extractXmlChild(elem, 'EventCategories')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'EventCategory')),
      sourceType: _s.extractXmlStringValue(elem, 'SourceType'),
    );
  }

  Map<String, dynamic> toJson() {
    final eventCategories = this.eventCategories;
    final sourceType = this.sourceType;
    return {
      if (eventCategories != null) 'EventCategories': eventCategories,
      if (sourceType != null) 'SourceType': sourceType,
    };
  }
}

/// Contains the result of a successful invocation of the
/// <code>DescribeEngineDefaultClusterParameters</code> operation.
///
/// @nodoc
class EngineDefaults {
  /// The name of the cluster parameter group family to return the engine
  /// parameter information for.
  final String? dBParameterGroupFamily;

  /// An optional pagination token provided by a previous request. If this
  /// parameter is specified, the response includes only records beyond the
  /// marker, up to the value specified by <code>MaxRecords</code>.
  final String? marker;

  /// The parameters of a particular cluster parameter group family.
  final List<Parameter>? parameters;

  EngineDefaults({
    this.dBParameterGroupFamily,
    this.marker,
    this.parameters,
  });
  factory EngineDefaults.fromXml(_s.XmlElement elem) {
    return EngineDefaults(
      dBParameterGroupFamily:
          _s.extractXmlStringValue(elem, 'DBParameterGroupFamily'),
      marker: _s.extractXmlStringValue(elem, 'Marker'),
      parameters: _s.extractXmlChild(elem, 'Parameters')?.let((elem) =>
          elem.findElements('Parameter').map(Parameter.fromXml).toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final dBParameterGroupFamily = this.dBParameterGroupFamily;
    final marker = this.marker;
    final parameters = this.parameters;
    return {
      if (dBParameterGroupFamily != null)
        'DBParameterGroupFamily': dBParameterGroupFamily,
      if (marker != null) 'Marker': marker,
      if (parameters != null) 'Parameters': parameters,
    };
  }
}

/// Detailed information about an engine version.
///
/// @nodoc
class DBEngineVersion {
  /// The description of the database engine.
  final String? dBEngineDescription;

  /// The description of the database engine version.
  final String? dBEngineVersionDescription;

  /// The name of the parameter group family for the database engine.
  final String? dBParameterGroupFamily;

  /// The name of the database engine.
  final String? engine;

  /// The version number of the database engine.
  final String? engineVersion;

  /// The types of logs that the database engine has available for export to
  /// Amazon CloudWatch Logs.
  final List<String>? exportableLogTypes;

  /// Specifies any Amazon DocumentDB Serverless properties or limits that differ
  /// between Amazon DocumentDB engine versions. You can test the values of this
  /// attribute when deciding which Amazon DocumentDB version to use in a new or
  /// upgraded cluster. You can also retrieve the version of an existing cluster
  /// and check whether that version supports certain Amazon DocumentDB Serverless
  /// features before you attempt to use those features.
  final ServerlessV2FeaturesSupport? serverlessV2FeaturesSupport;

  /// A list of the supported CA certificate identifiers.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/ca_cert_rotation.html">Updating
  /// Your Amazon DocumentDB TLS Certificates</a> and <a
  /// href="https://docs.aws.amazon.com/documentdb/latest/developerguide/security.encryption.ssl.html">
  /// Encrypting Data in Transit</a> in the <i>Amazon DocumentDB Developer
  /// Guide</i>.
  final List<String>? supportedCACertificateIdentifiers;

  /// Indicates whether the engine version supports rotating the server
  /// certificate without rebooting the DB instance.
  final bool? supportsCertificateRotationWithoutRestart;

  /// A value that indicates whether the engine version supports exporting the log
  /// types specified by <code>ExportableLogTypes</code> to CloudWatch Logs.
  final bool? supportsLogExportsToCloudwatchLogs;

  /// A list of engine versions that this database engine version can be upgraded
  /// to.
  final List<UpgradeTarget>? validUpgradeTarget;

  DBEngineVersion({
    this.dBEngineDescription,
    this.dBEngineVersionDescription,
    this.dBParameterGroupFamily,
    this.engine,
    this.engineVersion,
    this.exportableLogTypes,
    this.serverlessV2FeaturesSupport,
    this.supportedCACertificateIdentifiers,
    this.supportsCertificateRotationWithoutRestart,
    this.supportsLogExportsToCloudwatchLogs,
    this.validUpgradeTarget,
  });
  factory DBEngineVersion.fromXml(_s.XmlElement elem) {
    return DBEngineVersion(
      dBEngineDescription:
          _s.extractXmlStringValue(elem, 'DBEngineDescription'),
      dBEngineVersionDescription:
          _s.extractXmlStringValue(elem, 'DBEngineVersionDescription'),
      dBParameterGroupFamily:
          _s.extractXmlStringValue(elem, 'DBParameterGroupFamily'),
      engine: _s.extractXmlStringValue(elem, 'Engine'),
      engineVersion: _s.extractXmlStringValue(elem, 'EngineVersion'),
      exportableLogTypes: _s
          .extractXmlChild(elem, 'ExportableLogTypes')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
      serverlessV2FeaturesSupport: _s
          .extractXmlChild(elem, 'ServerlessV2FeaturesSupport')
          ?.let(ServerlessV2FeaturesSupport.fromXml),
      supportedCACertificateIdentifiers: _s
          .extractXmlChild(elem, 'SupportedCACertificateIdentifiers')
          ?.let((elem) => _s.extractXmlStringListValues(elem, 'member')),
      supportsCertificateRotationWithoutRestart: _s.extractXmlBoolValue(
          elem, 'SupportsCertificateRotationWithoutRestart'),
      supportsLogExportsToCloudwatchLogs:
          _s.extractXmlBoolValue(elem, 'SupportsLogExportsToCloudwatchLogs'),
      validUpgradeTarget: _s.extractXmlChild(elem, 'ValidUpgradeTarget')?.let(
          (elem) => elem
              .findElements('UpgradeTarget')
              .map(UpgradeTarget.fromXml)
              .toList()),
    );
  }

  Map<String, dynamic> toJson() {
    final dBEngineDescription = this.dBEngineDescription;
    final dBEngineVersionDescription = this.dBEngineVersionDescription;
    final dBParameterGroupFamily = this.dBParameterGroupFamily;
    final engine = this.engine;
    final engineVersion = this.engineVersion;
    final exportableLogTypes = this.exportableLogTypes;
    final serverlessV2FeaturesSupport = this.serverlessV2FeaturesSupport;
    final supportedCACertificateIdentifiers =
        this.supportedCACertificateIdentifiers;
    final supportsCertificateRotationWithoutRestart =
        this.supportsCertificateRotationWithoutRestart;
    final supportsLogExportsToCloudwatchLogs =
        this.supportsLogExportsToCloudwatchLogs;
    final validUpgradeTarget = this.validUpgradeTarget;
    return {
      if (dBEngineDescription != null)
        'DBEngineDescription': dBEngineDescription,
      if (dBEngineVersionDescription != null)
        'DBEngineVersionDescription': dBEngineVersionDescription,
      if (dBParameterGroupFamily != null)
        'DBParameterGroupFamily': dBParameterGroupFamily,
      if (engine != null) 'Engine': engine,
      if (engineVersion != null) 'EngineVersion': engineVersion,
      if (exportableLogTypes != null) 'ExportableLogTypes': exportableLogTypes,
      if (serverlessV2FeaturesSupport != null)
        'ServerlessV2FeaturesSupport': serverlessV2FeaturesSupport,
      if (supportedCACertificateIdentifiers != null)
        'SupportedCACertificateIdentifiers': supportedCACertificateIdentifiers,
      if (supportsCertificateRotationWithoutRestart != null)
        'SupportsCertificateRotationWithoutRestart':
            supportsCertificateRotationWithoutRestart,
      if (supportsLogExportsToCloudwatchLogs != null)
        'SupportsLogExportsToCloudwatchLogs':
            supportsLogExportsToCloudwatchLogs,
      if (validUpgradeTarget != null) 'ValidUpgradeTarget': validUpgradeTarget,
    };
  }
}

/// Specifies any Amazon DocumentDB Serverless properties or limits that differ
/// between Amazon DocumentDB engine versions. You can test the values of this
/// attribute when deciding which Amazon DocumentDB version to use in a new or
/// upgraded cluster. You can also retrieve the version of an existing cluster
/// and check whether that version supports certain Amazon DocumentDB Serverless
/// features before you attempt to use those features.
///
/// @nodoc
class ServerlessV2FeaturesSupport {
  /// The maximum number of Amazon DocumentDB capacity units (DCUs) for an
  /// instance in an Amazon DocumentDB Serverless cluster. You can specify DCU
  /// values in half-step increments, such as 32, 32.5, 33, and so on.
  final double? maxCapacity;

  /// The minimum number of Amazon DocumentDB capacity units (DCUs) for an
  /// instance in an Amazon DocumentDB Serverless cluster. You can specify DCU
  /// values in half-step increments, such as 8, 8.5, 9, and so on.
  final double? minCapacity;

  ServerlessV2FeaturesSupport({
    this.maxCapacity,
    this.minCapacity,
  });
  factory ServerlessV2FeaturesSupport.fromXml(_s.XmlElement elem) {
    return ServerlessV2FeaturesSupport(
      maxCapacity: _s.extractXmlDoubleValue(elem, 'MaxCapacity'),
      minCapacity: _s.extractXmlDoubleValue(elem, 'MinCapacity'),
    );
  }

  Map<String, dynamic> toJson() {
    final maxCapacity = this.maxCapacity;
    final minCapacity = this.minCapacity;
    return {
      if (maxCapacity != null) 'MaxCapacity': _s.encodeJsonDouble(maxCapacity),
      if (minCapacity != null) 'MinCapacity': _s.encodeJsonDouble(minCapacity),
    };
  }
}

/// The version of the database engine that an instance can be upgraded to.
///
/// @nodoc
class UpgradeTarget {
  /// A value that indicates whether the target version is applied to any source
  /// DB instances that have <code>AutoMinorVersionUpgrade</code> set to
  /// <code>true</code>.
  final bool? autoUpgrade;

  /// The version of the database engine that an instance can be upgraded to.
  final String? description;

  /// The name of the upgrade target database engine.
  final String? engine;

  /// The version number of the upgrade target database engine.
  final String? engineVersion;

  /// A value that indicates whether a database engine is upgraded to a major
  /// version.
  final bool? isMajorVersionUpgrade;

  UpgradeTarget({
    this.autoUpgrade,
    this.description,
    this.engine,
    this.engineVersion,
    this.isMajorVersionUpgrade,
  });
  factory UpgradeTarget.fromXml(_s.XmlElement elem) {
    return UpgradeTarget(
      autoUpgrade: _s.extractXmlBoolValue(elem, 'AutoUpgrade'),
      description: _s.extractXmlStringValue(elem, 'Description'),
      engine: _s.extractXmlStringValue(elem, 'Engine'),
      engineVersion: _s.extractXmlStringValue(elem, 'EngineVersion'),
      isMajorVersionUpgrade:
          _s.extractXmlBoolValue(elem, 'IsMajorVersionUpgrade'),
    );
  }

  Map<String, dynamic> toJson() {
    final autoUpgrade = this.autoUpgrade;
    final description = this.description;
    final engine = this.engine;
    final engineVersion = this.engineVersion;
    final isMajorVersionUpgrade = this.isMajorVersionUpgrade;
    return {
      if (autoUpgrade != null) 'AutoUpgrade': autoUpgrade,
      if (description != null) 'Description': description,
      if (engine != null) 'Engine': engine,
      if (engineVersion != null) 'EngineVersion': engineVersion,
      if (isMajorVersionUpgrade != null)
        'IsMajorVersionUpgrade': isMajorVersionUpgrade,
    };
  }
}

/// Detailed information about a cluster snapshot.
///
/// @nodoc
class DBClusterSnapshot {
  /// Provides the list of Amazon EC2 Availability Zones that instances in the
  /// cluster snapshot can be restored in.
  final List<String>? availabilityZones;

  /// Specifies the time when the cluster was created, in Universal Coordinated
  /// Time (UTC).
  final DateTime? clusterCreateTime;

  /// Specifies the cluster identifier of the cluster that this cluster snapshot
  /// was created from.
  final String? dBClusterIdentifier;

  /// The Amazon Resource Name (ARN) for the cluster snapshot.
  final String? dBClusterSnapshotArn;

  /// Specifies the identifier for the cluster snapshot.
  final String? dBClusterSnapshotIdentifier;

  /// Specifies the name of the database engine.
  final String? engine;

  /// Provides the version of the database engine for this cluster snapshot.
  final String? engineVersion;

  /// If <code>StorageEncrypted</code> is <code>true</code>, the KMS key
  /// identifier for the encrypted cluster snapshot.
  final String? kmsKeyId;

  /// Provides the master user name for the cluster snapshot.
  final String? masterUsername;

  /// Specifies the percentage of the estimated data that has been transferred.
  final int? percentProgress;

  /// Specifies the port that the cluster was listening on at the time of the
  /// snapshot.
  final int? port;

  /// Provides the time when the snapshot was taken, in UTC.
  final DateTime? snapshotCreateTime;

  /// Provides the type of the cluster snapshot.
  final String? snapshotType;

  /// If the cluster snapshot was copied from a source cluster snapshot, the ARN
  /// for the source cluster snapshot; otherwise, a null value.
  final String? sourceDBClusterSnapshotArn;

  /// Specifies the status of this cluster snapshot.
  final String? status;

  /// Specifies whether the cluster snapshot is encrypted.
  final bool? storageEncrypted;

  /// Storage type associated with your cluster snapshot
  ///
  /// For information on storage types for Amazon DocumentDB clusters, see Cluster
  /// storage configurations in the <i>Amazon DocumentDB Developer Guide</i>.
  ///
  /// Valid values for storage type - <code>standard | iopt1</code>
  ///
  /// Default value is <code>standard </code>
  final String? storageType;

  /// Provides the virtual private cloud (VPC) ID that is associated with the
  /// cluster snapshot.
  final String? vpcId;

  DBClusterSnapshot({
    this.availabilityZones,
    this.clusterCreateTime,
    this.dBClusterIdentifier,
    this.dBClusterSnapshotArn,
    this.dBClusterSnapshotIdentifier,
    this.engine,
    this.engineVersion,
    this.kmsKeyId,
    this.masterUsername,
    this.percentProgress,
    this.port,
    this.snapshotCreateTime,
    this.snapshotType,
    this.sourceDBClusterSnapshotArn,
    this.status,
    this.storageEncrypted,
    this.storageType,
    this.vpcId,
  });
  factory DBClusterSnapshot.fromXml(_s.XmlElement elem) {
    return DBClusterSnapshot(
      availabilityZones: _s.extractXmlChild(elem, 'AvailabilityZones')?.let(
          (elem) => _s.extractXmlStringListValues(elem, 'AvailabilityZone')),
      clusterCreateTime: _s.extractXmlDateTimeValue(elem, 'ClusterCreateTime'),
      dBClusterIdentifier:
          _s.extractXmlStringValue(elem, 'DBClusterIdentifier'),
      dBClusterSnapshotArn:
          _s.extractXmlStringValue(elem, 'DBClusterSnapshotArn'),
      dBClusterSnapshotIdentifier:
          _s.extractXmlStringValue(elem, 'DBClusterSnapshotIdentifier'),
      engine: _s.extractXmlStringValue(elem, 'Engine'),
      engineVersion: _s.extractXmlStringValue(elem, 'EngineVersion'),
      kmsKeyId: _s.extractXmlStringValue(elem, 'KmsKeyId'),
      masterUsername: _s.extractXmlStringValue(elem, 'MasterUsername'),
      percentProgress: _s.extractXmlIntValue(elem, 'PercentProgress'),
      port: _s.extractXmlIntValue(elem, 'Port'),
      snapshotCreateTime:
          _s.extractXmlDateTimeValue(elem, 'SnapshotCreateTime'),
      snapshotType: _s.extractXmlStringValue(elem, 'SnapshotType'),
      sourceDBClusterSnapshotArn:
          _s.extractXmlStringValue(elem, 'SourceDBClusterSnapshotArn'),
      status: _s.extractXmlStringValue(elem, 'Status'),
      storageEncrypted: _s.extractXmlBoolValue(elem, 'StorageEncrypted'),
      storageType: _s.extractXmlStringValue(elem, 'StorageType'),
      vpcId: _s.extractXmlStringValue(elem, 'VpcId'),
    );
  }

  Map<String, dynamic> toJson() {
    final availabilityZones = this.availabilityZones;
    final clusterCreateTime = this.clusterCreateTime;
    final dBClusterIdentifier = this.dBClusterIdentifier;
    final dBClusterSnapshotArn = this.dBClusterSnapshotArn;
    final dBClusterSnapshotIdentifier = this.dBClusterSnapshotIdentifier;
    final engine = this.engine;
    final engineVersion = this.engineVersion;
    final kmsKeyId = this.kmsKeyId;
    final masterUsername = this.masterUsername;
    final percentProgress = this.percentProgress;
    final port = this.port;
    final snapshotCreateTime = this.snapshotCreateTime;
    final snapshotType = this.snapshotType;
    final sourceDBClusterSnapshotArn = this.sourceDBClusterSnapshotArn;
    final status = this.status;
    final storageEncrypted = this.storageEncrypted;
    final storageType = this.storageType;
    final vpcId = this.vpcId;
    return {
      if (availabilityZones != null) 'AvailabilityZones': availabilityZones,
      if (clusterCreateTime != null)
        'ClusterCreateTime': iso8601ToJson(clusterCreateTime),
      if (dBClusterIdentifier != null)
        'DBClusterIdentifier': dBClusterIdentifier,
      if (dBClusterSnapshotArn != null)
        'DBClusterSnapshotArn': dBClusterSnapshotArn,
      if (dBClusterSnapshotIdentifier != null)
        'DBClusterSnapshotIdentifier': dBClusterSnapshotIdentifier,
      if (engine != null) 'Engine': engine,
      if (engineVersion != null) 'EngineVersion': engineVersion,
      if (kmsKeyId != null) 'KmsKeyId': kmsKeyId,
      if (masterUsername != null) 'MasterUsername': masterUsername,
      if (percentProgress != null) 'PercentProgress': percentProgress,
      if (port != null) 'Port': port,
      if (snapshotCreateTime != null)
        'SnapshotCreateTime': iso8601ToJson(snapshotCreateTime),
      if (snapshotType != null) 'SnapshotType': snapshotType,
      if (sourceDBClusterSnapshotArn != null)
        'SourceDBClusterSnapshotArn': sourceDBClusterSnapshotArn,
      if (status != null) 'Status': status,
      if (storageEncrypted != null) 'StorageEncrypted': storageEncrypted,
      if (storageType != null) 'StorageType': storageType,
      if (vpcId != null) 'VpcId': vpcId,
    };
  }
}

/// Detailed information about a cluster parameter group.
///
/// @nodoc
class DBClusterParameterGroup {
  /// The Amazon Resource Name (ARN) for the cluster parameter group.
  final String? dBClusterParameterGroupArn;

  /// Provides the name of the cluster parameter group.
  final String? dBClusterParameterGroupName;

  /// Provides the name of the parameter group family that this cluster parameter
  /// group is compatible with.
  final String? dBParameterGroupFamily;

  /// Provides the customer-specified description for this cluster parameter
  /// group.
  final String? description;

  DBClusterParameterGroup({
    this.dBClusterParameterGroupArn,
    this.dBClusterParameterGroupName,
    this.dBParameterGroupFamily,
    this.description,
  });
  factory DBClusterParameterGroup.fromXml(_s.XmlElement elem) {
    return DBClusterParameterGroup(
      dBClusterParameterGroupArn:
          _s.extractXmlStringValue(elem, 'DBClusterParameterGroupArn'),
      dBClusterParameterGroupName:
          _s.extractXmlStringValue(elem, 'DBClusterParameterGroupName'),
      dBParameterGroupFamily:
          _s.extractXmlStringValue(elem, 'DBParameterGroupFamily'),
      description: _s.extractXmlStringValue(elem, 'Description'),
    );
  }

  Map<String, dynamic> toJson() {
    final dBClusterParameterGroupArn = this.dBClusterParameterGroupArn;
    final dBClusterParameterGroupName = this.dBClusterParameterGroupName;
    final dBParameterGroupFamily = this.dBParameterGroupFamily;
    final description = this.description;
    return {
      if (dBClusterParameterGroupArn != null)
        'DBClusterParameterGroupArn': dBClusterParameterGroupArn,
      if (dBClusterParameterGroupName != null)
        'DBClusterParameterGroupName': dBClusterParameterGroupName,
      if (dBParameterGroupFamily != null)
        'DBParameterGroupFamily': dBParameterGroupFamily,
      if (description != null) 'Description': description,
    };
  }
}

/// A certificate authority (CA) certificate for an Amazon Web Services account.
///
/// @nodoc
class Certificate {
  /// The Amazon Resource Name (ARN) for the certificate.
  ///
  /// Example: <code>arn:aws:rds:us-east-1::cert:rds-ca-2019</code>
  final String? certificateArn;

  /// The unique key that identifies a certificate.
  ///
  /// Example: <code>rds-ca-2019</code>
  final String? certificateIdentifier;

  /// The type of the certificate.
  ///
  /// Example: <code>CA</code>
  final String? certificateType;

  /// The thumbprint of the certificate.
  final String? thumbprint;

  /// The starting date-time from which the certificate is valid.
  ///
  /// Example: <code>2019-07-31T17:57:09Z</code>
  final DateTime? validFrom;

  /// The date-time after which the certificate is no longer valid.
  ///
  /// Example: <code>2024-07-31T17:57:09Z</code>
  final DateTime? validTill;

  Certificate({
    this.certificateArn,
    this.certificateIdentifier,
    this.certificateType,
    this.thumbprint,
    this.validFrom,
    this.validTill,
  });
  factory Certificate.fromXml(_s.XmlElement elem) {
    return Certificate(
      certificateArn: _s.extractXmlStringValue(elem, 'CertificateArn'),
      certificateIdentifier:
          _s.extractXmlStringValue(elem, 'CertificateIdentifier'),
      certificateType: _s.extractXmlStringValue(elem, 'CertificateType'),
      thumbprint: _s.extractXmlStringValue(elem, 'Thumbprint'),
      validFrom: _s.extractXmlDateTimeValue(elem, 'ValidFrom'),
      validTill: _s.extractXmlDateTimeValue(elem, 'ValidTill'),
    );
  }

  Map<String, dynamic> toJson() {
    final certificateArn = this.certificateArn;
    final certificateIdentifier = this.certificateIdentifier;
    final certificateType = this.certificateType;
    final thumbprint = this.thumbprint;
    final validFrom = this.validFrom;
    final validTill = this.validTill;
    return {
      if (certificateArn != null) 'CertificateArn': certificateArn,
      if (certificateIdentifier != null)
        'CertificateIdentifier': certificateIdentifier,
      if (certificateType != null) 'CertificateType': certificateType,
      if (thumbprint != null) 'Thumbprint': thumbprint,
      if (validFrom != null) 'ValidFrom': iso8601ToJson(validFrom),
      if (validTill != null) 'ValidTill': iso8601ToJson(validTill),
    };
  }
}

/// @nodoc
class AuthorizationNotFoundFault extends _s.GenericAwsException {
  AuthorizationNotFoundFault({String? type, String? message})
      : super(type: type, code: 'AuthorizationNotFoundFault', message: message);
}

/// @nodoc
class CertificateNotFoundFault extends _s.GenericAwsException {
  CertificateNotFoundFault({String? type, String? message})
      : super(type: type, code: 'CertificateNotFoundFault', message: message);
}

/// @nodoc
class DBClusterAlreadyExistsFault extends _s.GenericAwsException {
  DBClusterAlreadyExistsFault({String? type, String? message})
      : super(
            type: type, code: 'DBClusterAlreadyExistsFault', message: message);
}

/// @nodoc
class DBClusterNotFoundFault extends _s.GenericAwsException {
  DBClusterNotFoundFault({String? type, String? message})
      : super(type: type, code: 'DBClusterNotFoundFault', message: message);
}

/// @nodoc
class DBClusterParameterGroupNotFoundFault extends _s.GenericAwsException {
  DBClusterParameterGroupNotFoundFault({String? type, String? message})
      : super(
            type: type,
            code: 'DBClusterParameterGroupNotFoundFault',
            message: message);
}

/// @nodoc
class DBClusterQuotaExceededFault extends _s.GenericAwsException {
  DBClusterQuotaExceededFault({String? type, String? message})
      : super(
            type: type, code: 'DBClusterQuotaExceededFault', message: message);
}

/// @nodoc
class DBClusterSnapshotAlreadyExistsFault extends _s.GenericAwsException {
  DBClusterSnapshotAlreadyExistsFault({String? type, String? message})
      : super(
            type: type,
            code: 'DBClusterSnapshotAlreadyExistsFault',
            message: message);
}

/// @nodoc
class DBClusterSnapshotNotFoundFault extends _s.GenericAwsException {
  DBClusterSnapshotNotFoundFault({String? type, String? message})
      : super(
            type: type,
            code: 'DBClusterSnapshotNotFoundFault',
            message: message);
}

/// @nodoc
class DBInstanceAlreadyExistsFault extends _s.GenericAwsException {
  DBInstanceAlreadyExistsFault({String? type, String? message})
      : super(
            type: type, code: 'DBInstanceAlreadyExistsFault', message: message);
}

/// @nodoc
class DBInstanceNotFoundFault extends _s.GenericAwsException {
  DBInstanceNotFoundFault({String? type, String? message})
      : super(type: type, code: 'DBInstanceNotFoundFault', message: message);
}

/// @nodoc
class DBParameterGroupAlreadyExistsFault extends _s.GenericAwsException {
  DBParameterGroupAlreadyExistsFault({String? type, String? message})
      : super(
            type: type,
            code: 'DBParameterGroupAlreadyExistsFault',
            message: message);
}

/// @nodoc
class DBParameterGroupNotFoundFault extends _s.GenericAwsException {
  DBParameterGroupNotFoundFault({String? type, String? message})
      : super(
            type: type,
            code: 'DBParameterGroupNotFoundFault',
            message: message);
}

/// @nodoc
class DBParameterGroupQuotaExceededFault extends _s.GenericAwsException {
  DBParameterGroupQuotaExceededFault({String? type, String? message})
      : super(
            type: type,
            code: 'DBParameterGroupQuotaExceededFault',
            message: message);
}

/// @nodoc
class DBSecurityGroupNotFoundFault extends _s.GenericAwsException {
  DBSecurityGroupNotFoundFault({String? type, String? message})
      : super(
            type: type, code: 'DBSecurityGroupNotFoundFault', message: message);
}

/// @nodoc
class DBSnapshotAlreadyExistsFault extends _s.GenericAwsException {
  DBSnapshotAlreadyExistsFault({String? type, String? message})
      : super(
            type: type, code: 'DBSnapshotAlreadyExistsFault', message: message);
}

/// @nodoc
class DBSnapshotNotFoundFault extends _s.GenericAwsException {
  DBSnapshotNotFoundFault({String? type, String? message})
      : super(type: type, code: 'DBSnapshotNotFoundFault', message: message);
}

/// @nodoc
class DBSubnetGroupAlreadyExistsFault extends _s.GenericAwsException {
  DBSubnetGroupAlreadyExistsFault({String? type, String? message})
      : super(
            type: type,
            code: 'DBSubnetGroupAlreadyExistsFault',
            message: message);
}

/// @nodoc
class DBSubnetGroupDoesNotCoverEnoughAZs extends _s.GenericAwsException {
  DBSubnetGroupDoesNotCoverEnoughAZs({String? type, String? message})
      : super(
            type: type,
            code: 'DBSubnetGroupDoesNotCoverEnoughAZs',
            message: message);
}

/// @nodoc
class DBSubnetGroupNotFoundFault extends _s.GenericAwsException {
  DBSubnetGroupNotFoundFault({String? type, String? message})
      : super(type: type, code: 'DBSubnetGroupNotFoundFault', message: message);
}

/// @nodoc
class DBSubnetGroupQuotaExceededFault extends _s.GenericAwsException {
  DBSubnetGroupQuotaExceededFault({String? type, String? message})
      : super(
            type: type,
            code: 'DBSubnetGroupQuotaExceededFault',
            message: message);
}

/// @nodoc
class DBSubnetQuotaExceededFault extends _s.GenericAwsException {
  DBSubnetQuotaExceededFault({String? type, String? message})
      : super(type: type, code: 'DBSubnetQuotaExceededFault', message: message);
}

/// @nodoc
class DBUpgradeDependencyFailureFault extends _s.GenericAwsException {
  DBUpgradeDependencyFailureFault({String? type, String? message})
      : super(
            type: type,
            code: 'DBUpgradeDependencyFailureFault',
            message: message);
}

/// @nodoc
class EventSubscriptionQuotaExceededFault extends _s.GenericAwsException {
  EventSubscriptionQuotaExceededFault({String? type, String? message})
      : super(
            type: type,
            code: 'EventSubscriptionQuotaExceededFault',
            message: message);
}

/// @nodoc
class GlobalClusterAlreadyExistsFault extends _s.GenericAwsException {
  GlobalClusterAlreadyExistsFault({String? type, String? message})
      : super(
            type: type,
            code: 'GlobalClusterAlreadyExistsFault',
            message: message);
}

/// @nodoc
class GlobalClusterNotFoundFault extends _s.GenericAwsException {
  GlobalClusterNotFoundFault({String? type, String? message})
      : super(type: type, code: 'GlobalClusterNotFoundFault', message: message);
}

/// @nodoc
class GlobalClusterQuotaExceededFault extends _s.GenericAwsException {
  GlobalClusterQuotaExceededFault({String? type, String? message})
      : super(
            type: type,
            code: 'GlobalClusterQuotaExceededFault',
            message: message);
}

/// @nodoc
class InstanceQuotaExceededFault extends _s.GenericAwsException {
  InstanceQuotaExceededFault({String? type, String? message})
      : super(type: type, code: 'InstanceQuotaExceededFault', message: message);
}

/// @nodoc
class InsufficientDBClusterCapacityFault extends _s.GenericAwsException {
  InsufficientDBClusterCapacityFault({String? type, String? message})
      : super(
            type: type,
            code: 'InsufficientDBClusterCapacityFault',
            message: message);
}

/// @nodoc
class InsufficientDBInstanceCapacityFault extends _s.GenericAwsException {
  InsufficientDBInstanceCapacityFault({String? type, String? message})
      : super(
            type: type,
            code: 'InsufficientDBInstanceCapacityFault',
            message: message);
}

/// @nodoc
class InsufficientStorageClusterCapacityFault extends _s.GenericAwsException {
  InsufficientStorageClusterCapacityFault({String? type, String? message})
      : super(
            type: type,
            code: 'InsufficientStorageClusterCapacityFault',
            message: message);
}

/// @nodoc
class InvalidDBClusterSnapshotStateFault extends _s.GenericAwsException {
  InvalidDBClusterSnapshotStateFault({String? type, String? message})
      : super(
            type: type,
            code: 'InvalidDBClusterSnapshotStateFault',
            message: message);
}

/// @nodoc
class InvalidDBClusterStateFault extends _s.GenericAwsException {
  InvalidDBClusterStateFault({String? type, String? message})
      : super(type: type, code: 'InvalidDBClusterStateFault', message: message);
}

/// @nodoc
class InvalidDBInstanceStateFault extends _s.GenericAwsException {
  InvalidDBInstanceStateFault({String? type, String? message})
      : super(
            type: type, code: 'InvalidDBInstanceStateFault', message: message);
}

/// @nodoc
class InvalidDBParameterGroupStateFault extends _s.GenericAwsException {
  InvalidDBParameterGroupStateFault({String? type, String? message})
      : super(
            type: type,
            code: 'InvalidDBParameterGroupStateFault',
            message: message);
}

/// @nodoc
class InvalidDBSecurityGroupStateFault extends _s.GenericAwsException {
  InvalidDBSecurityGroupStateFault({String? type, String? message})
      : super(
            type: type,
            code: 'InvalidDBSecurityGroupStateFault',
            message: message);
}

/// @nodoc
class InvalidDBSnapshotStateFault extends _s.GenericAwsException {
  InvalidDBSnapshotStateFault({String? type, String? message})
      : super(
            type: type, code: 'InvalidDBSnapshotStateFault', message: message);
}

/// @nodoc
class InvalidDBSubnetGroupStateFault extends _s.GenericAwsException {
  InvalidDBSubnetGroupStateFault({String? type, String? message})
      : super(
            type: type,
            code: 'InvalidDBSubnetGroupStateFault',
            message: message);
}

/// @nodoc
class InvalidDBSubnetStateFault extends _s.GenericAwsException {
  InvalidDBSubnetStateFault({String? type, String? message})
      : super(type: type, code: 'InvalidDBSubnetStateFault', message: message);
}

/// @nodoc
class InvalidEventSubscriptionStateFault extends _s.GenericAwsException {
  InvalidEventSubscriptionStateFault({String? type, String? message})
      : super(
            type: type,
            code: 'InvalidEventSubscriptionStateFault',
            message: message);
}

/// @nodoc
class InvalidGlobalClusterStateFault extends _s.GenericAwsException {
  InvalidGlobalClusterStateFault({String? type, String? message})
      : super(
            type: type,
            code: 'InvalidGlobalClusterStateFault',
            message: message);
}

/// @nodoc
class InvalidRestoreFault extends _s.GenericAwsException {
  InvalidRestoreFault({String? type, String? message})
      : super(type: type, code: 'InvalidRestoreFault', message: message);
}

/// @nodoc
class InvalidSubnet extends _s.GenericAwsException {
  InvalidSubnet({String? type, String? message})
      : super(type: type, code: 'InvalidSubnet', message: message);
}

/// @nodoc
class InvalidVPCNetworkStateFault extends _s.GenericAwsException {
  InvalidVPCNetworkStateFault({String? type, String? message})
      : super(
            type: type, code: 'InvalidVPCNetworkStateFault', message: message);
}

/// @nodoc
class KMSKeyNotAccessibleFault extends _s.GenericAwsException {
  KMSKeyNotAccessibleFault({String? type, String? message})
      : super(type: type, code: 'KMSKeyNotAccessibleFault', message: message);
}

/// @nodoc
class NetworkTypeNotSupported extends _s.GenericAwsException {
  NetworkTypeNotSupported({String? type, String? message})
      : super(type: type, code: 'NetworkTypeNotSupported', message: message);
}

/// @nodoc
class ResourceNotFoundFault extends _s.GenericAwsException {
  ResourceNotFoundFault({String? type, String? message})
      : super(type: type, code: 'ResourceNotFoundFault', message: message);
}

/// @nodoc
class SNSInvalidTopicFault extends _s.GenericAwsException {
  SNSInvalidTopicFault({String? type, String? message})
      : super(type: type, code: 'SNSInvalidTopicFault', message: message);
}

/// @nodoc
class SNSNoAuthorizationFault extends _s.GenericAwsException {
  SNSNoAuthorizationFault({String? type, String? message})
      : super(type: type, code: 'SNSNoAuthorizationFault', message: message);
}

/// @nodoc
class SNSTopicArnNotFoundFault extends _s.GenericAwsException {
  SNSTopicArnNotFoundFault({String? type, String? message})
      : super(type: type, code: 'SNSTopicArnNotFoundFault', message: message);
}

/// @nodoc
class SharedSnapshotQuotaExceededFault extends _s.GenericAwsException {
  SharedSnapshotQuotaExceededFault({String? type, String? message})
      : super(
            type: type,
            code: 'SharedSnapshotQuotaExceededFault',
            message: message);
}

/// @nodoc
class SnapshotQuotaExceededFault extends _s.GenericAwsException {
  SnapshotQuotaExceededFault({String? type, String? message})
      : super(type: type, code: 'SnapshotQuotaExceededFault', message: message);
}

/// @nodoc
class SourceNotFoundFault extends _s.GenericAwsException {
  SourceNotFoundFault({String? type, String? message})
      : super(type: type, code: 'SourceNotFoundFault', message: message);
}

/// @nodoc
class StorageQuotaExceededFault extends _s.GenericAwsException {
  StorageQuotaExceededFault({String? type, String? message})
      : super(type: type, code: 'StorageQuotaExceededFault', message: message);
}

/// @nodoc
class StorageTypeNotSupportedFault extends _s.GenericAwsException {
  StorageTypeNotSupportedFault({String? type, String? message})
      : super(
            type: type, code: 'StorageTypeNotSupportedFault', message: message);
}

/// @nodoc
class SubnetAlreadyInUse extends _s.GenericAwsException {
  SubnetAlreadyInUse({String? type, String? message})
      : super(type: type, code: 'SubnetAlreadyInUse', message: message);
}

/// @nodoc
class SubscriptionAlreadyExistFault extends _s.GenericAwsException {
  SubscriptionAlreadyExistFault({String? type, String? message})
      : super(
            type: type,
            code: 'SubscriptionAlreadyExistFault',
            message: message);
}

/// @nodoc
class SubscriptionCategoryNotFoundFault extends _s.GenericAwsException {
  SubscriptionCategoryNotFoundFault({String? type, String? message})
      : super(
            type: type,
            code: 'SubscriptionCategoryNotFoundFault',
            message: message);
}

/// @nodoc
class SubscriptionNotFoundFault extends _s.GenericAwsException {
  SubscriptionNotFoundFault({String? type, String? message})
      : super(type: type, code: 'SubscriptionNotFoundFault', message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'AuthorizationNotFoundFault': (type, message) =>
      AuthorizationNotFoundFault(type: type, message: message),
  'CertificateNotFoundFault': (type, message) =>
      CertificateNotFoundFault(type: type, message: message),
  'DBClusterAlreadyExistsFault': (type, message) =>
      DBClusterAlreadyExistsFault(type: type, message: message),
  'DBClusterNotFoundFault': (type, message) =>
      DBClusterNotFoundFault(type: type, message: message),
  'DBClusterParameterGroupNotFoundFault': (type, message) =>
      DBClusterParameterGroupNotFoundFault(type: type, message: message),
  'DBClusterQuotaExceededFault': (type, message) =>
      DBClusterQuotaExceededFault(type: type, message: message),
  'DBClusterSnapshotAlreadyExistsFault': (type, message) =>
      DBClusterSnapshotAlreadyExistsFault(type: type, message: message),
  'DBClusterSnapshotNotFoundFault': (type, message) =>
      DBClusterSnapshotNotFoundFault(type: type, message: message),
  'DBInstanceAlreadyExistsFault': (type, message) =>
      DBInstanceAlreadyExistsFault(type: type, message: message),
  'DBInstanceNotFoundFault': (type, message) =>
      DBInstanceNotFoundFault(type: type, message: message),
  'DBParameterGroupAlreadyExistsFault': (type, message) =>
      DBParameterGroupAlreadyExistsFault(type: type, message: message),
  'DBParameterGroupNotFoundFault': (type, message) =>
      DBParameterGroupNotFoundFault(type: type, message: message),
  'DBParameterGroupQuotaExceededFault': (type, message) =>
      DBParameterGroupQuotaExceededFault(type: type, message: message),
  'DBSecurityGroupNotFoundFault': (type, message) =>
      DBSecurityGroupNotFoundFault(type: type, message: message),
  'DBSnapshotAlreadyExistsFault': (type, message) =>
      DBSnapshotAlreadyExistsFault(type: type, message: message),
  'DBSnapshotNotFoundFault': (type, message) =>
      DBSnapshotNotFoundFault(type: type, message: message),
  'DBSubnetGroupAlreadyExistsFault': (type, message) =>
      DBSubnetGroupAlreadyExistsFault(type: type, message: message),
  'DBSubnetGroupDoesNotCoverEnoughAZs': (type, message) =>
      DBSubnetGroupDoesNotCoverEnoughAZs(type: type, message: message),
  'DBSubnetGroupNotFoundFault': (type, message) =>
      DBSubnetGroupNotFoundFault(type: type, message: message),
  'DBSubnetGroupQuotaExceededFault': (type, message) =>
      DBSubnetGroupQuotaExceededFault(type: type, message: message),
  'DBSubnetQuotaExceededFault': (type, message) =>
      DBSubnetQuotaExceededFault(type: type, message: message),
  'DBUpgradeDependencyFailureFault': (type, message) =>
      DBUpgradeDependencyFailureFault(type: type, message: message),
  'EventSubscriptionQuotaExceededFault': (type, message) =>
      EventSubscriptionQuotaExceededFault(type: type, message: message),
  'GlobalClusterAlreadyExistsFault': (type, message) =>
      GlobalClusterAlreadyExistsFault(type: type, message: message),
  'GlobalClusterNotFoundFault': (type, message) =>
      GlobalClusterNotFoundFault(type: type, message: message),
  'GlobalClusterQuotaExceededFault': (type, message) =>
      GlobalClusterQuotaExceededFault(type: type, message: message),
  'InstanceQuotaExceededFault': (type, message) =>
      InstanceQuotaExceededFault(type: type, message: message),
  'InsufficientDBClusterCapacityFault': (type, message) =>
      InsufficientDBClusterCapacityFault(type: type, message: message),
  'InsufficientDBInstanceCapacityFault': (type, message) =>
      InsufficientDBInstanceCapacityFault(type: type, message: message),
  'InsufficientStorageClusterCapacityFault': (type, message) =>
      InsufficientStorageClusterCapacityFault(type: type, message: message),
  'InvalidDBClusterSnapshotStateFault': (type, message) =>
      InvalidDBClusterSnapshotStateFault(type: type, message: message),
  'InvalidDBClusterStateFault': (type, message) =>
      InvalidDBClusterStateFault(type: type, message: message),
  'InvalidDBInstanceStateFault': (type, message) =>
      InvalidDBInstanceStateFault(type: type, message: message),
  'InvalidDBParameterGroupStateFault': (type, message) =>
      InvalidDBParameterGroupStateFault(type: type, message: message),
  'InvalidDBSecurityGroupStateFault': (type, message) =>
      InvalidDBSecurityGroupStateFault(type: type, message: message),
  'InvalidDBSnapshotStateFault': (type, message) =>
      InvalidDBSnapshotStateFault(type: type, message: message),
  'InvalidDBSubnetGroupStateFault': (type, message) =>
      InvalidDBSubnetGroupStateFault(type: type, message: message),
  'InvalidDBSubnetStateFault': (type, message) =>
      InvalidDBSubnetStateFault(type: type, message: message),
  'InvalidEventSubscriptionStateFault': (type, message) =>
      InvalidEventSubscriptionStateFault(type: type, message: message),
  'InvalidGlobalClusterStateFault': (type, message) =>
      InvalidGlobalClusterStateFault(type: type, message: message),
  'InvalidRestoreFault': (type, message) =>
      InvalidRestoreFault(type: type, message: message),
  'InvalidSubnet': (type, message) =>
      InvalidSubnet(type: type, message: message),
  'InvalidVPCNetworkStateFault': (type, message) =>
      InvalidVPCNetworkStateFault(type: type, message: message),
  'KMSKeyNotAccessibleFault': (type, message) =>
      KMSKeyNotAccessibleFault(type: type, message: message),
  'NetworkTypeNotSupported': (type, message) =>
      NetworkTypeNotSupported(type: type, message: message),
  'ResourceNotFoundFault': (type, message) =>
      ResourceNotFoundFault(type: type, message: message),
  'SNSInvalidTopicFault': (type, message) =>
      SNSInvalidTopicFault(type: type, message: message),
  'SNSNoAuthorizationFault': (type, message) =>
      SNSNoAuthorizationFault(type: type, message: message),
  'SNSTopicArnNotFoundFault': (type, message) =>
      SNSTopicArnNotFoundFault(type: type, message: message),
  'SharedSnapshotQuotaExceededFault': (type, message) =>
      SharedSnapshotQuotaExceededFault(type: type, message: message),
  'SnapshotQuotaExceededFault': (type, message) =>
      SnapshotQuotaExceededFault(type: type, message: message),
  'SourceNotFoundFault': (type, message) =>
      SourceNotFoundFault(type: type, message: message),
  'StorageQuotaExceededFault': (type, message) =>
      StorageQuotaExceededFault(type: type, message: message),
  'StorageTypeNotSupportedFault': (type, message) =>
      StorageTypeNotSupportedFault(type: type, message: message),
  'SubnetAlreadyInUse': (type, message) =>
      SubnetAlreadyInUse(type: type, message: message),
  'SubscriptionAlreadyExistFault': (type, message) =>
      SubscriptionAlreadyExistFault(type: type, message: message),
  'SubscriptionCategoryNotFoundFault': (type, message) =>
      SubscriptionCategoryNotFoundFault(type: type, message: message),
  'SubscriptionNotFoundFault': (type, message) =>
      SubscriptionNotFoundFault(type: type, message: message),
};
